import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Shapes 1.12

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

  Shape{
      id:myshape
      width: parent.width
      height: parent.height

      ShapePath{
          strokeColor: "black"
          strokeWidth: 2
          fillColor: "red"

          startX: 50
          startY: 50


          PathLine{ x:300 ; y:50}
          PathLine{ x:300 ; y:300}
          PathLine{x:50;y:300}
          PathLine{x:50;y:50}

      }
  }

  Rectangle{
      id:circle
      width: 20
      height: 20
      radius: height/2
      color: "black"
      x:50
      y:50
  }

  Path{
     id: mypath
     startX: 50
     startY: 50
     PathLine{ x:300 ; y:50}
     PathLine{ x:300 ; y:300}
     PathLine{x:50;y:300}
     PathLine{x:50;y:50}
  }

  PathAnimation{
      id:mypathanimation
      target: circle
      path: mypath
      duration: 2000
      loops: Animation.Infinite
      running: true
  }


}
