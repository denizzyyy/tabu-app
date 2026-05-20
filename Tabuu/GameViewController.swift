//
//  GameViewController.swift
//  Tabuu
//
//  Created by Deniz Yuca on 19.05.2026.
//

import UIKit

struct TabuCard {
    let word: String
    let forbidden: [String] }

class GameViewController: UIViewController {
    
    
    @IBOutlet weak var forbiddenLabel: UILabel!
    @IBOutlet weak var wordLabel: UILabel!
    @IBOutlet weak var timerLabel: UILabel!
    @IBOutlet weak var passButton: UIButton!
    @IBOutlet weak var correctButton: UIButton!
    
    var cards: [TabuCard] = [
            TabuCard(word: "ELMA", forbidden: ["Meyve", "Kırmızı", "Ağaç", "Yeşil", "Armut"]),
            TabuCard(word: "ARABA", forbidden: ["Motor", "Tekerlek", "Yol", "Sürücü", "Trafik"]),
            TabuCard(word: "DENIZ", forbidden: ["Su", "Mavi", "Balık", "Kumsal", "Dalga"]),
            TabuCard(word: "FUTBOL", forbidden: ["Top", "Saha", "Gol", "Kaleci", "Maç"]),
            TabuCard(word: "UÇAK", forbidden: ["Kanat", "Pilot", "Hava", "Havalimanı", "Uçmak"]),
            TabuCard(word: "KİTAP", forbidden: ["Okumak", "Sayfa", "Yazar", "Kütüphane", "Roman"]),
            TabuCard(word: "TELEFON", forbidden: ["Aramak", "Ekran", "Mesaj", "Şarj", "Numara"]),
            TabuCard(word: "EKMEK", forbidden: ["Un", "Fırın", "Yemek", "Buğday", "Tost"]),
            TabuCard(word: "KÖPEK", forbidden: ["Havlamak", "Kemik", "Tasma", "Kedi", "Patı"]),
            TabuCard(word: "GÜNEŞ", forbidden: ["Sıcak", "Işık", "Yıldız", "Sarı", "Gündüz"])
        ]
        
        var currentIndex = 0
        var score = 0
        var timer: Timer?
        var timeLeft = 60
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        cards.shuffle()
                setupUI()
                showCard()
                startTimer()

        // Do any additional setup after loading the view.
    }
    // MARK: - Setup
      func setupUI() {
          correctButton.backgroundColor = .systemGreen
          correctButton.setTitleColor(.white, for: .normal)
          correctButton.layer.cornerRadius = 12
          
          passButton.backgroundColor = .systemRed
          passButton.setTitleColor(.white, for: .normal)
          passButton.layer.cornerRadius = 12
          
          wordLabel.font = UIFont.boldSystemFont(ofSize: 36)
          wordLabel.textAlignment = .center
          
          forbiddenLabel.numberOfLines = 0
          forbiddenLabel.textAlignment = .center
          forbiddenLabel.font = UIFont.systemFont(ofSize: 16)
          forbiddenLabel.textColor = .red
      }
      
    func showCard() {
        guard currentIndex < cards.count else {
            endGame()
            return
        }
        
        let card = cards[currentIndex]
        
        // Yeni içeriği ayarla ama önce ekran dışında başlat
        let originalCenter = wordLabel.center
        wordLabel.alpha = 0
        forbiddenLabel.alpha = 0
        wordLabel.center.x += view.frame.width
        forbiddenLabel.center.x += view.frame.width
        
        wordLabel.text = card.word
        forbiddenLabel.text = card.forbidden.joined(separator: "\n")
        
        // Sağdan içeri kayarak gel
        UIView.animate(withDuration: 0.3) {
            self.wordLabel.alpha = 1
            self.forbiddenLabel.alpha = 1
            self.wordLabel.center = originalCenter
            self.forbiddenLabel.center.x = self.view.center.x
        }
    }
      
      func startTimer() {
          timerLabel.text = "\(timeLeft)"
          timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
      }
      
      @objc func updateTimer() {
          timeLeft -= 1
          timerLabel.text = "\(timeLeft)"
          if timeLeft == 0 {
              endGame()
          }
      }
      
      func endGame() {
          timer?.invalidate()
          let alert = UIAlertController(title: "Süre Doldu!", message: "Skorunuz: \(score)", preferredStyle: .alert)
          alert.addAction(UIAlertAction(title: "Tamam", style: .default, handler: { _ in
              self.dismiss(animated: true)
          }))
          present(alert, animated: true)
      }
    
    @IBAction func correctTapped(_ sender: Any) {
        score += 1
                currentIndex += 1
                showCard()
    }
    
    @IBAction func passTapped(_ sender: Any) {
        currentIndex += 1
               showCard()
    }
    
}
