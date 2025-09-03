package FramePackage;

import javax.swing.JFrame;

public class frame {

	public static void main(String[] args) {
		
		JFrame frame = new JFrame();
		
		
		frame.setTitle("HI"); // sets title of frame
		frame.isResizable(false); // prevent frame from being resized
		frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE); // exits out of the application
		frame.setSize(500,500); // set size of window
		frame.setVisible(true); // //make frame visible
		
	}
}