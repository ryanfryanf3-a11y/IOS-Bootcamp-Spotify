//
//  ContentView.swift
//  SpotifyApp
//
//  Created by Ryan Ferguson on 2/10/26.
//

import SwiftUI

struct ContentView: View {
    private var timeString: String {
        let totalSeconds = Int(time.rounded())
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        
        return String(format: "%d:%02d", minutes, seconds)
    }
    private var timeString2: String {
        let totalSeconds = 210 - Int(time.rounded())
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        
        return String(format: "%d:%02d", minutes, seconds)
    }
    @State private var time: Double = 0
    @State var above60: Bool = false
    @State var above120: Bool = false
    @State var above180: Bool = false
    
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [Color.pink, Color.purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            Text("Transcend").offset(y:-370).foregroundStyle(.white).font(.system(size: 15, weight: .bold))
            Text("Hummingbird (Metro Boomin").offset(x:-20,y:100).foregroundStyle(.white).font(.system(size: 23, weight: .bold))
            Text("Metro Boomin, James Blake").offset(x:-80,y:130).foregroundStyle(.white).font(.system(size: 15, weight: .light))
            Image(systemName: "ellipsis").offset(x:165,y:-370).foregroundStyle(.white)
            Image(systemName:"suit.heart").font(.system(size:23)).offset(x:165,y:100).foregroundStyle(.white)
            Image("SpotifyCover").resizable().cornerRadius(8).offset(y:-150)
                .frame(width:350,height:350)
            Image(systemName:"chevron.down").offset(x:-165,y:-370).foregroundStyle(.white)
            Image(systemName:"iphone.homebutton.circle.fill").offset(x:-160,y:340).foregroundStyle(.white).font(.system(size:22))
            Image(systemName:"square.and.arrow.up").offset(x:122,y:340).foregroundStyle(.white).font(.system(size:22))
            Image(systemName:"list.bullet.below.rectangle").offset(x:175,y:340).foregroundStyle(.white).font(.system(size:22))
            HStack{
                Image(systemName:"shuffle").offset(x:-60).font(.system(size:26))
                Image(systemName:"backward.end.fill").offset(x:-25)
                Image(systemName:"play.circle.fill").font(.system(size:50))
                Image(systemName:"forward.end.fill").offset(x:25)
                Image(systemName:"repeat").offset(x:60).font(.system(size:26))
            }.font(.system(size:33)).offset(y:270).foregroundStyle(.white)
            VStack{
                Slider(value: $time, in: 0...210).accentColor(.white).onChange(of: time) { newValue in
                    above60 = newValue >= 60
                }
                HStack{
                    Text(timeString)
                            .foregroundStyle(.white)
                            .offset(x: -155)
                    Text(timeString2)
                            .foregroundStyle(.white)
                            .offset(x: 155)
                }
            }.offset(y:200)
        }
    }
}

#Preview {
    ContentView()
}
