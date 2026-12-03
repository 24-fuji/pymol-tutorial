# fig3a_template.pml
# Template for the 08 final exercise
# Fill in the "write your commands here" part of each question to complete the Q1-Q8 scenes.
# Run: @fig3a_template.pml on the PyMOL command line (or pymol fig3a_template.pml in the terminal)

reinitialize
fetch 2a65 2qju
bg_color white

# ===== Q1: Overall structure =====
hide everything
# write your commands here

scene Q1, store

# ===== Q2: Show ions =====
hide everything
# write your commands here

scene Q2, store

# ===== Q3: Show residues =====
hide everything
# write your commands here

scene Q3, store

# ===== Q4: Measure distance =====
hide everything
# write your commands here

scene Q4, store

# ===== Q5: Select neighbors =====
hide everything
# write your commands here

scene Q5, store

# ===== Q6: Align =====
hide everything
# write your commands here

scene Q6, store

# ===== Q7: Map B-factor =====
hide everything
# write your commands here

scene Q7, store

# ===== Q8: Electrostatics =====
hide everything
# write your commands here

scene Q8, store

# ===== Export images =====
# When all 8 scenes are complete, remove the "#" at the start of the following lines and run the script
# scene Q1, animate=0
# png fig3a_q1.png, width=1200, height=1200, dpi=300, ray=1
# scene Q2, animate=0
# png fig3a_q2.png, width=1200, height=1200, dpi=300, ray=1
# scene Q3, animate=0
# png fig3a_q3.png, width=1200, height=1200, dpi=300, ray=1
# scene Q4, animate=0
# png fig3a_q4.png, width=1200, height=1200, dpi=300, ray=1
# scene Q5, animate=0
# png fig3a_q5.png, width=1200, height=1200, dpi=300, ray=1
# scene Q6, animate=0
# png fig3a_q6.png, width=1200, height=1200, dpi=300, ray=1
# scene Q7, animate=0
# png fig3a_q7.png, width=1200, height=1200, dpi=300, ray=1
# scene Q8, animate=0
# png fig3a_q8.png, width=1200, height=1200, dpi=300, ray=1

# ===== Save the session =====
save fig3a.pse
