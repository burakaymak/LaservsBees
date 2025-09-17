//
//  GameScene.swift
//  GunvsBee
//
//  Created by Burak Kaymak on 15.09.2025.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    
    var bullet = SKSpriteNode()
    var enemy = SKSpriteNode()
    var man = SKSpriteNode()
    var originalPosition : CGPoint?
    var manOriginalPosition : CGPoint?
    var scoreLabel = SKLabelNode()
    var score = 0
    var highscore = 0
    var timer = Timer()
    var second = 15
    var highScoreLabel = SKLabelNode()
    var countdownLabel = SKLabelNode()
    let bulletLayer = SKNode()
    
  
    enum ColliderType : UInt32 {
        case Bullet = 1
        case Enemy = 2
    }
   
    
    override func didMove(to view: SKView) {
        
        self.physicsWorld.contactDelegate = self
        
        //highscore check
        let storedhighScore = UserDefaults.standard.object(forKey: "highscore")
                
        if storedhighScore == nil 
        {
            highscore = 0
            highScoreLabel.text = "Highscore : \(highscore)"
        }
        
        if let newScore = storedhighScore as? Int {
            highscore = newScore
            highScoreLabel.text = "Highscore : \(highscore)"
        }
        
        bulletLayer.name = "bulletLayer"
        addChild(bulletLayer)
        
        man = childNode(withName: "man") as! SKSpriteNode
        let manTexture = SKTexture(imageNamed: "man")
        man.physicsBody = SKPhysicsBody(circleOfRadius: manTexture.size().height / 3)
        man.physicsBody?.isDynamic = false
        man.physicsBody?.affectedByGravity = false
        manOriginalPosition = man.position
        
        bullet = childNode(withName: "bullet") as! SKSpriteNode
        let bulletTexture = SKTexture(imageNamed: "bullet")
        bullet.physicsBody = SKPhysicsBody(circleOfRadius: bulletTexture.size().height/9)
        bullet.physicsBody?.affectedByGravity = false
        bullet.physicsBody?.isDynamic = true
        bullet.physicsBody?.velocity = CGVector(dx: 0, dy: 0)
        originalPosition = bullet.position
        bullet.physicsBody?.categoryBitMask = ColliderType.Bullet.rawValue
        bullet.physicsBody?.contactTestBitMask = ColliderType.Enemy.rawValue
        bullet.physicsBody?.collisionBitMask = 0
        
        enemy = childNode(withName: "enemy") as! SKSpriteNode
        let enemyTexture = SKTexture(imageNamed: "enemy")
        enemy.physicsBody = SKPhysicsBody(circleOfRadius: enemyTexture.size().height / 9)
        enemy.physicsBody?.affectedByGravity = false
        enemy.physicsBody?.isDynamic = false
        enemy.physicsBody?.categoryBitMask = ColliderType.Enemy.rawValue
        enemy.physicsBody?.contactTestBitMask = ColliderType.Bullet.rawValue
        enemy.physicsBody?.collisionBitMask = 0
        
        scoreLabel.fontName = "Chalkduster"
        scoreLabel.fontSize = 50
        scoreLabel.fontColor = .black
        scoreLabel.text = "0"
        scoreLabel.position = CGPoint(x: 0, y: 0 + self.frame.height / 4)
        scoreLabel.zPosition = 2
        addChild(scoreLabel)
        
        countdownLabel.fontName = "Chalkduster"
        countdownLabel.fontSize = 30
        countdownLabel.fontColor = .black
        countdownLabel.text = "Time : 15"
        countdownLabel.position = CGPoint(x: 0, y: 0 + self.frame.height / 8)
        countdownLabel.zPosition = 2
        addChild(countdownLabel)
        
        highScoreLabel.fontName = "Chalkduster"
        highScoreLabel.fontSize = 20
        highScoreLabel.fontColor = .black
        highScoreLabel.position = CGPoint(x: 0, y: 0 + self.frame.height / 3)
        highScoreLabel.zPosition = 2
        highScoreLabel.text = "Highscore: \(highscore)"
        addChild(highScoreLabel)
        
        
        
        let retryButton = SKLabelNode(text: "Retry")
        retryButton.name = "retryButton" // touches began içerisinde tıklandığını konrol etmek için.
        retryButton.fontSize = 40
        retryButton.fontColor = .red
        retryButton.fontName = "Chalkduster"
        retryButton.position = CGPoint(x: 0, y: 0)
        retryButton.zPosition = 4
        retryButton.isHidden = true
        addChild(retryButton)
        
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(countDown), userInfo: nil, repeats: true)
        
    }

    
    func touchDown(atPoint pos : CGPoint) {
      
    }
    
    func touchMoved(toPoint pos : CGPoint) {
       
    }
    
    func touchUp(atPoint pos : CGPoint) {
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        if let touch = touches.first 
        {
            
            let touchLocation = touch.location(in: self)
            
            
            let node = atPoint(touchLocation)
           
            
            if node.name == "retryButton"
            {
                restartGame()
                return
            }
            
            
                let dx = touchLocation.x - originalPosition!.x
                let dy = touchLocation.y - originalPosition!.y
                let direction = CGVector(dx: dx, dy: dy)
                let way = sqrt(dx*dx + dy*dy)
                if way == 0 {return}
                let normalized = CGVector(dx: direction.dx / way, dy: direction.dy / way)
                let speed : CGFloat = 1500.0
                let velocity = CGVector(dx: normalized.dx * speed, dy: normalized.dy * speed)
                
                let newBullet = SKSpriteNode(imageNamed: "bullet")
                newBullet.name = "newBullet"
                newBullet.position = originalPosition!
                newBullet.zPosition = 0
                newBullet.zRotation = atan2(dy, dx) - CGFloat.pi/2 // Dokunma yönüne göre döndür
                newBullet.size = bullet.size
                newBullet.physicsBody = SKPhysicsBody(circleOfRadius: newBullet.size.height / 9)
                newBullet.physicsBody?.affectedByGravity = false
                newBullet.physicsBody?.isDynamic = true
                newBullet.physicsBody?.velocity = velocity
                
                // Çarpışma ayarları
                newBullet.physicsBody?.categoryBitMask = ColliderType.Bullet.rawValue
                newBullet.physicsBody?.contactTestBitMask = ColliderType.Enemy.rawValue
                newBullet.physicsBody?.collisionBitMask = 0
                        
                bulletLayer.addChild(newBullet)
     
            
            
        }
        
    }
    
    func didBegin(_ contact: SKPhysicsContact) {
        
        let bodyA = contact.bodyA
        let bodyB = contact.bodyB
        
        if (bodyA.categoryBitMask == ColliderType.Bullet.rawValue && bodyB.categoryBitMask == ColliderType.Enemy.rawValue) || (bodyA.categoryBitMask == ColliderType.Enemy.rawValue && bodyB.categoryBitMask == ColliderType.Bullet.rawValue) 
        {
            if bodyA.categoryBitMask == ColliderType.Enemy.rawValue 
            {
                bodyA.node?.removeFromParent()
                bodyB.node?.removeFromParent()
                score += 1
                scoreLabel.text = String(score)
                spawnEnemy()
            }
            
            else if bodyB.categoryBitMask == ColliderType.Enemy.rawValue
            {
                bodyB.node?.removeFromParent()
                bodyA.node?.removeFromParent()
                score += 1
                scoreLabel.text = String(score)
                spawnEnemy()
            }
            
            if score > highscore
            {
                highscore = score
                highScoreLabel.text = "Highscore: \(highscore)"
            }
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
       
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        
    }
    
    
    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
        
       
        
    }
    
    @objc func countDown(){
        
        if second > 0
        {
            second -= 1
            countdownLabel.text = "Time : \(second)"
        }
        
        else
        {
            timer.invalidate()
            
            
            man.removeFromParent()
            enemy.removeFromParent()
            bullet.removeFromParent()
            bulletLayer.removeAllChildren()
            
            if let retryButton = childNode(withName: "retryButton") as? SKLabelNode {
                retryButton.isHidden = false
            }
            
            
            self.isPaused = true
            countdownLabel.text = "Game Over!"
            
            //Highscore
            if self.score > self.highscore
            {
                self.highscore = self.score
                highScoreLabel.text = "Highscore : \(self.highscore)"
                UserDefaults.standard.setValue(self.highscore, forKey: "highscore")
            }
            
           
           
        }

        
        
        
    }
    
    func spawnEnemy() {
        let enemyTexture = SKTexture(imageNamed: "enemy")
        let newEnemy = SKSpriteNode(texture: enemyTexture)
        newEnemy.name = "enemy"

        // Ekran sınırları içinde rastgele konum seçelim
        let randomX = CGFloat.random(in: -self.size.width/3 ... self.size.width/3)
        let randomY = CGFloat.random(in: -self.size.height/3 ... self.size.height/9)
        newEnemy.position = CGPoint(x: randomX, y: randomY)

        newEnemy.size = enemy.size
        newEnemy.zPosition = 1
        newEnemy.physicsBody = SKPhysicsBody(circleOfRadius: enemyTexture.size().height / 9)
        newEnemy.physicsBody?.affectedByGravity = false
        newEnemy.physicsBody?.isDynamic = false
        newEnemy.physicsBody?.categoryBitMask = ColliderType.Enemy.rawValue
        newEnemy.physicsBody?.contactTestBitMask = ColliderType.Bullet.rawValue
        newEnemy.physicsBody?.collisionBitMask = 0

        addChild(newEnemy)
        enemy = newEnemy
    }
    
    func restartGame() {
        
        self.isPaused = false
        
        if let retryButton = childNode(withName: "retryButton") as? SKLabelNode {
             retryButton.isHidden = true
         }
        
        score = 0
        scoreLabel.text = "0"
        second = 15
        countdownLabel.text = "Time : \(second)"
        
        spawnEnemy()
        
        let manTexture = SKTexture(imageNamed: "man")
        man = SKSpriteNode(texture: manTexture)
        man.name = "man"
        man.position = manOriginalPosition!
        man.zPosition = 2
        man.physicsBody = SKPhysicsBody(circleOfRadius: manTexture.size().height / 3)
        man.physicsBody?.isDynamic = false
        man.physicsBody?.affectedByGravity = false
        addChild(man)
        
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(countDown), userInfo: nil, repeats: true)
        
    }

    
}
