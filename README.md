Chase Mattin

Owen Wysotski

Zach Smith

Introduction to Computer Graphics

October 28, 2026

# Neon Corridor Project Progression
### Links
Project Proposal: https://docs.google.com/document/d/1nY8wNJjN0V3iCF9_hjmiiyZWqwSkvFXlV2LUC_ktMDI/edit?tab=t.0

Project Progression Reflection: https://docs.google.com/document/d/1ZLY-dAUMpGcXDongo00kzRv0cSQDzoidylNby9VjsXA/edit?tab=t.0

Final Reflection: https://docs.google.com/document/d/1FfelJckQTWipXAXJjr5P_Qqu9yWzREeAKJg5fD_AckY/edit?usp=sharing

Project Progression Video Report: https://youtu.be/NJyrY1ymPZ8

Final Video Report: https://youtu.be/3E5jZoCQYQI

The textures for the PBR materials used in this project were sourced from: https://ambientcg.com/
The PBR materials from the barstool were configured in Adobe Substance Painter
Everything else was made by us!

## Base
### Dynamic Game Objects
![App Screenshot](unnamed(1).png) 

The barstools in the scene are physics bodies. They are dynamic in that they can be moved by colliding with the player and other physics bodies.
### Playable Character
The playable character is a capsule with a first person camera. The camera is controlled with mouse movement and the player is controlled with WASD or arrow keys.

### Game Objects
![App Screenshot](unnamed(2).png)

Neon Corridor includes custom 3D meshes for the doors, the lights, and the hallway itself. Each of these is a separate mesh object in the engine. The sleek metallic doors and neon lights suit the game’s cyberpunk theme.

There’s also this very mysterious button. This is also a custom model. What does it do?
![App Screenshot](unnamed(3).png)

### Win/Lose Condition
![Alt Text](explodeworld.gif)

Oh…that’s what it does. Since Neon Corridor is a walking simulator, we originally didn’t see the need for a true Win/Lose condition. We added this button to meet the requirement, but if it isn’t necessary for the final project, it likely won’t make it in.
Visual Style
The aesthetic is cyberpunk-inspired and is relatively realistic. This suits the scene as it mirrors the planned style for our year-long game, which has a serious, gritty tone. The meshes, colours, and textures are designed to be grounded in their lighting and proportions.
## Illumination
### Simple Diffuse
![App Screenshot](unnamed(4).png)
![App Screenshot](unnamed(5).png)

We implemented diffuse lighting using Godot’s visual shaders. We used the equations learned in class to replicate the effect. This greatly improves the realism of the lighting in our scene and especially gives depth to rougher objects that don’t have much shine to them.
### Diffuse + Ambient
![App Screenshot](unnamed(6).png)

Godot’s shader language doesn’t have any functions that would allow us to calculate ambient light manually. The only way to use ambient light is to add render mode flags that are applied at compile time, so it was a challenge to work around this. Our solution was to compile two separate shaders both with and without ambient light enabled, and swap between the two shaders when toggled. Although this is an indoor space, it benefits from ambient lighting since the walls are so close together. With a room packed this tightly with light sources, it makes sense that the room would have some ambient light bouncing around. This also helps to make the room appear well-lit.
### Specular
![App Screenshot](unnamed(7).png)
![App Screenshot](unnamed(8).png)

This adds some much-needed reflectiveness to the game objects that would generally be expected to be glossy. This includes the barstools’ fake leather seats and metal bases, as well as the door handles.
### Diffuse Wrap
![App Screenshot](unnamed(9).png)
![App Screenshot](unnamed(10).png)

To implement diffuse wrapping, we did some research to find out how to modify the diffuse formula from class to add a wrap coefficient, and adjusted the simple diffuse shader. This effect allows the diffuse light to wrap around an object past the terminator line. This adds to the realism we are going for and fits this scene much better because it simulates the light that comes from different angles due to the many light sources.
### Emission
![App Screenshot](unnamed(11).png)

Emissive textures in godot require color values that extend past the value of 1, as well as settings in the scene’s WorldEnvironment node to be changed to be able to display bloom. Without these, this project would just be called “Corridor”. The emission effect makes the light fixtures look like they’re actually glowing and emitting light. This effect heavily contributes to the scene’s cyberpunk feel.
### All Effects Enabled
![App Screenshot](unnamed(12).png)


## Colour Grading
### Warm Lookup Table
![App Screenshot](warm.png)

This is the first colour grade applied to the scene. The Lookup Table was made in Photoshop by putting a warm colour filter over the original scene, cranking up the hue and saturation values, and exporting the image as a Lookup Table.
### Cool Lookup Table
![App Screenshot](cool.png)

This Lookup Table was made in Photoshop again by putting a cool colour filter over the original scene, turning down the hue and saturation values, and exporting the image as a Lookup Table. These colour grades were added to Godot by putting the png files into the WorldEnvironment’s Color Correction.
### Custom Lookup Table (Monochrome)
![App Screenshot](mono.png)

This Lookup Table was made by adding a monochrome filter, turning down the hue value, turning up the saturation, and exporting the image as a Lookup Table.
## Shaders and Effects
### X-Ray
![App Screenshot](unnamed(13).png)
![App Screenshot](unnamed(14).png)


To create this effect, you must add a new shader to the object as an added overlay, and invert its depth test so that the only part of it that renders is the part that is behind other objects. You need to also set proper stencil references, so that the multiple meshes that make up the barstools don’t get blocked by each other. Then, you return a single color for every pixel rendered this way. This effect makes the coloured silhouette of specific objects visible through other objects. In the future, this will contribute to the project by helping the player find interactables that may be too understated to find easily.
### Rim Lighting
![App Screenshot](unnamed(15).png)
![App Screenshot](unnamed(16).png)

This rim lighting effect was again created by adapting the calculations shown in class to work inside of godot’s own shader language. This is used in this case to highlight interactable objects when the camera is looking at them directly. This gives players some much-needed feedback to help them identify which objects are actually dynamic.
### Normal Mapping
![App Screenshot](unnamed(17).png)
![Alt Text](normals.gif)

This effect was applied to the barstool model in Substance Painter and exported as a png. This makes the mesh itself appear more detailed without increasing its actual polygon count. This is especially effective since it is applied to a moving object, allowing these false details to react dynamically to the environment’s lighting.
### Metallicity and Roughness Mapping
![App Screenshot](unnamed(18).png)
![App Screenshot](unnamed(19).png)

Our implementation of metallic and roughness mapping both differ from the one in class, because it also multiplies the sampled value by a float. This means that the same shader can both be applied to objects with and without metallic and roughness maps, while still being able to modify their metallic and roughness values for all surfaces, or even modify the values from the maps. Again, this effect was also applied to the barstool model in Substance Painter. Metallicity and roughness mapping allows for precise control of these attributes beyond a slider or a simple algorithm. These make the object look more realistic, which contributes to our overall goal of realism.
### Ferrofluid Effect
![App Screenshot](unnamed(20).png)
<img width="566" height="473" alt="image" src="https://github.com/user-attachments/assets/0f8e62ff-8a4c-45b6-8b98-6429cb27512a" />


This effect works by taking the mesh's vertex posisitions and multiplying them by time (with a different coefficient for their x, y, and z values). Then, it takes the resulting vector and applies it as the UV for a noise texture. We take one channel from the noise texture to make it a scalar, then run it through Godot's SmoothStep node.
The SmoothStep node returns 0 when the the input is below edge0 (0.55) and 1 when the input is above edge1 (0.8). The SmoothStep node is what turns the noise into the exaggerated spikes in the resulting effect. The final result is achieved my multiplying the original vertex positions by the result from SmoothStep.
Additional parameters such as AnimationSpeed, SpikeSharpness, SpikeHeight, BaseRadius, and PoleDensity are factored in throughout the shader in order to make it customizable in engine. These are just floats that are used as modifiers between steps of the calculation. They are relatively self-explanatory and are not fundamental to the final effect.

### Static orb Vertex Shader
<img width="648" height="437" alt="image" src="https://github.com/user-attachments/assets/9f66e7ee-8fca-439d-affc-181f1c4b4fe7" />
<img width="680" height="322" alt="image" src="https://github.com/user-attachments/assets/57199696-5795-448f-b371-2cc5a514278d" />

This effect uses a scrolling noise texture to add offsets to the vertex positions of the orb. This functions similarly to the wave vertex shader, but in order to make it work in all directions, it applies the offset in the direction of the surface's normals, meaning it can work on any model. This effect is a great addition because the movement and uniqueness draws the player's attention, clearly letting them know that it is an important object for them to collect. It also stays consistent with the theme of mesmerizing and mysterious objects in a liminal space.

### Godot Particles
<img width="350" height="398" alt="image" src="https://github.com/user-attachments/assets/56c99267-d740-47bb-ad59-be70377f2e6f" />
Godot's particle system was used to make this particle effect. Unfortunately, Godot does not have as robust of a particle system as unity does, but it still has all the features necessary to make an effect like this. The meshes of these particle even have an emissive shader on them to draw attention and make this orb look more like TV static due to the glow. 

### Outline Shader
<img width="574" height="501" alt="image" src="https://github.com/user-attachments/assets/4d0b54d9-0fb6-4c9c-bf25-0d99f585538f" />

This effect was created using a stencil shader to make a smaller mesh render in front of a larger one. This effect goes one step further, however. Normally, just changing the order in which these two meshes render would cause the larger mesh to be seen through transparent textures, so for this effect, we made sure that it doesn't render wherever the inner mesh does. This outline is great for highlighting important interactable objects such as this orb.

### Lava lamp Shaders

<img width="424" height="406" alt="image" src="https://github.com/user-attachments/assets/2c2cadd3-a5a3-48c5-b9dc-fdda98543f63" />

This lava lamp uses a combination of two unique shaders, the first being this wavy vertex shader:

<img width="695" height="370" alt="image" src="https://github.com/user-attachments/assets/96913791-c51b-4bc0-b2a9-ce610bddbed1" />

It functions by offsetting the vertex positions of the mesh by the sin of the time value. This ensures a smooth wave across the whole thing, making the blobs of wax in the lava lamp appear moving and malleable. One other thing it adds is an offset amount, that adds to the time value. This ensures that the waves of each blob of wax start at a different point in the cycle, and don't appear in sync, creating a more natural looking effect. It also adds metallic, roughness, and specular values into the fragment section of the visual shader, allowing it to reflect light just like a piece of wax does in a lava lamp.

The other shader used for this lava lamp was the transparent glass shader. Godot makes this easy: materials have the option to change the transparency setting to "alpha". Then, just by changing the A value of the colour, the material becomes semi-transparent. This also allows the metallicity and roughness of the material to be edited without losing the transparent glass-like effect. In order to make it seem more like glass, we kept the metallicity high and the roughness low.

### Texture Mapping
<img width="662" height="479" alt="image" src="https://github.com/user-attachments/assets/51283b78-eddf-4450-a7c3-0911c655416e" />
<img width="872" height="603" alt="image" src="https://github.com/user-attachments/assets/bee1f257-88ff-44f7-bf2e-25cc2a7736a0" />

<img width="1280" height="800" alt="image" src="https://github.com/user-attachments/assets/ce1722fb-438f-40d5-a63f-e9587ebf2216" />

Similar to how we applied textures to the barstool in our submission for the progression report, we also applied textures to pretty much every static object in the scene. The walls, doors, door handles, floors, ceilings, and furniture all use PBR textures sourced from ambientcg.com. Since we had already created a general-purpose shader previously, no changes to the actual shaders were necessary. Simply drop the color, normal, metallicity and rougness maps into their respective slots. In order for these to work properly, we had to be precise with UV mapping and texel density while creating the models. This was especially important for having the textures tile seamlessly.

