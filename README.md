<h1 align="center">Fauna</h1>

<p align="center"><b>121 species you can drop into your game today, each grown from measurements: bones, muscles, skin, fur, feathers and movement.</b></p>

<p align="center"><img src="docs/media/moving.webp" alt="Twelve animals moving side by side: an elephant walks, a macaw flies, an orca and a turtle swim, an ostrich, a giraffe and a hare run, a monarch flutters, a bear walks, a king penguin waddles, a manta glides and a rattlesnake winds" width="100%"></p>

<p align="center"><i>These are the files you get, playing in a web browser. Nobody modelled or animated them.<br>Each one is grown by Rust code and taught to move by <a href="https://github.com/xirtus/instinct">Instinct</a>.</i></p>

---

There are no 3D models in this repository. A giraffe here is a plan: how long its bones are, how much muscle lies on them, where its spots run. The code grows that plan into a body, and the body walks.

So you can take a finished animal in a minute, or change the plan and get one that never existed.

## Take an animal

**Download it.** The [latest release](https://github.com/xirtus/fauna/releases/latest) has one `.glb` file for every finished animal, with skin, bones, eyes and movements in it. Blender, Godot, Unity, Unreal and three.js can all read glTF files, some with an importer.

**Or grow it yourself.** You need [Rust](https://rustup.rs) and nothing else:

```sh
git clone https://github.com/xirtus/fauna && cd fauna
cargo run --release -p foreplay-fauna --example zoo                    # who is here
cargo run --release -p foreplay-fauna --example zoo -- giraffe orca    # giraffe.glb, orca.glb
cargo run --release -p foreplay-fauna --example zoo -- horse seed=5    # another horse, in another colour
cargo run --release -p foreplay-fauna --example zoo -- all out=animals # every one of them
```

Add `detail=0.5` for a lighter four-legged animal, or `locks=0` to leave out the long fur.

**Or let it live in your own program:**

```toml
[dependencies]
foreplay-fauna = { git = "https://github.com/xirtus/fauna" }
```

```rust
use foreplay_fauna::{Intent, Plan, Vec2, Walker};

let plan = Plan::giraffe(7);                    // another seed is another giraffe
let body = plan.grow(0.03);                     // one skinned mesh, details down to 3 cm
let mut giraffe = Walker::new(&plan, [0.0; 3].into(), 0.0);

// every frame
let hill = |at: Vec2| 0.4 * (at.x * 0.2).sin();   // your ground
giraffe.step(dt, &Intent::go(1.4), hill);         // it picks its gait and plants every foot
let skin = body.posed(&giraffe.pose());           // where every corner of the skin is now
```

A walking animal in a program does more than its file can. It feels the ground under each foot, looks about, grazes, drinks, lies down, and its muscles swell as they pull. `cargo run --release -p foreplay-fauna --example meet` runs the lines above.

## Meet some of them

These are portraits, drawn by the small path tracer in this repository from the same plans.

<table>
<tr>
<td width="33%"><img src="docs/media/elephant.jpg" alt="A savanna elephant"></td>
<td width="33%"><img src="docs/media/macaw.jpg" alt="A scarlet macaw"></td>
<td width="33%"><img src="docs/media/gorilla.jpg" alt="The face of a mountain gorilla"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/king-angelfish.jpg" alt="King angelfish on a reef"></td>
<td width="33%"><img src="docs/media/giraffe.jpg" alt="The head of a Masai giraffe"></td>
<td width="33%"><img src="docs/media/owl.jpg" alt="A great horned owl"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/turtle.jpg" alt="A green turtle over sea grass"></td>
<td width="33%"><img src="docs/media/jumping-spider.jpg" alt="A bold jumping spider on a leaf"></td>
<td width="33%"><img src="docs/media/mandrill.jpg" alt="A mandrill"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/hummingbird.jpg" alt="A ruby-throated hummingbird at a flower"></td>
<td width="33%"><img src="docs/media/alligator.jpg" alt="The head of an American alligator"></td>
<td width="33%"><img src="docs/media/flamingo.jpg" alt="An American flamingo"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/snow-hare.jpg" alt="A snowshoe hare in winter"></td>
<td width="33%"><img src="docs/media/sally-lightfoot.jpg" alt="A Sally Lightfoot crab on wet rock"></td>
<td width="33%"><img src="docs/media/eagle.jpg" alt="A golden eagle"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/squirrel.jpg" alt="An American red squirrel"></td>
<td width="33%"><img src="docs/media/octopus.jpg" alt="The eye of a giant Pacific octopus"></td>
<td width="33%"><img src="docs/media/hippo.jpg" alt="A hippopotamus in shallow water"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/monarch.jpg" alt="A monarch on a coneflower"></td>
<td width="33%"><img src="docs/media/spanish-shawl.jpg" alt="A Spanish shawl, a purple and orange sea slug"></td>
<td width="33%"><img src="docs/media/cobra.jpg" alt="A spectacled cobra with its hood spread"></td>
</tr>
<tr>
<td width="33%"><img src="docs/media/king-penguins.jpg" alt="A king penguin"></td>
<td width="33%"><img src="docs/media/hermit-crab.jpg" alt="A hermit crab in a striped shell"></td>
<td width="33%"><img src="docs/media/dorado.jpg" alt="Dorado in open water"></td>
</tr>
</table>

## Not hollow

Most game animals are a painted shell. These have an inside, laid out from the same plan as the skin, with each part where that kind of animal has it.

<p align="center"><img src="docs/media/orca-layers.webp" alt="The same orca three times: in its skin, then its muscles, then its skeleton and organs" width="100%"></p>

<table>
<tr>
<td width="50%"><img src="docs/media/gorilla-muscles.jpg" alt="The muscles of a gorilla"></td>
<td width="50%"><img src="docs/media/gorilla-organs.jpg" alt="The skeleton and organs of a gorilla"></td>
</tr>
<tr>
<td><b>Gorilla, muscles.</b> Its bones and muscles grow from the scan that Genny's people use, reshaped to a gorilla's.</td>
<td><b>Gorilla, bones and organs.</b></td>
</tr>
<tr>
<td width="50%"><img src="docs/media/muscles-ostrich.jpg" alt="The muscles of an ostrich"></td>
<td width="50%"><img src="docs/media/inside-ostrich.jpg" alt="The skeleton and organs of an ostrich"></td>
</tr>
<tr>
<td><b>Ostrich, muscles.</b> All the power sits high on the thigh, so the long shank stays light.</td>
<td><b>Ostrich, inside.</b></td>
</tr>
<tr>
<td width="50%"><img src="docs/media/muscles-great-white.jpg" alt="The muscles of a great white shark"></td>
<td width="50%"><img src="docs/media/inside-rattlesnake.jpg" alt="A rattlesnake opened along its whole length"></td>
</tr>
<tr>
<td><b>Great white shark.</b> Folded sheets of muscle from gills to tail.</td>
<td><b>Rattlesnake.</b> Everything is long: lung, liver and gut lie one behind the other.</td>
</tr>
<tr>
<td width="50%"><img src="docs/media/inside-bee.jpg" alt="A honey bee cut open on a flower"></td>
<td width="50%"><img src="docs/media/inside-toucan.jpg" alt="A toucan with its bill cut open"></td>
</tr>
<tr>
<td><b>Honey bee.</b> The chest is packed with flight muscle, the hind body holds the honey stomach.</td>
<td><b>Keel-billed toucan.</b> Its great bill is a light foam of bone.</td>
</tr>
</table>

The orca carries a cushion of fat in its forehead, which aims its clicks. To open an animal yourself:

```sh
cargo run --release -p foreplay-fauna --example portrait -- orca.png orca-inside 800 16
```

The four-legged animals have 40 to 44 named muscles on each side. In a game a muscle gets thicker as it gets shorter, and it tenses when the leg pushes.

## Everyone who is ready

<p align="center"><img src="docs/media/land.jpg" alt="Animals of the land, each with its name" width="100%"></p>
<p align="center"><img src="docs/media/air.jpg" alt="Birds, each with its name" width="100%"></p>
<p align="center"><img src="docs/media/sea.jpg" alt="Whales, sharks, rays and other animals of the open sea, each with its name" width="100%"></p>
<p align="center"><img src="docs/media/fish.jpg" alt="Bony fish, each with its name" width="100%"></p>
<p align="center"><img src="docs/media/shore.jpg" alt="Seals, penguins, crabs, stars and other animals of the shore, each with its name" width="100%"></p>
<p align="center"><img src="docs/media/small.jpg" alt="Snakes, spiders, butterflies and a bee, each with its name" width="100%"></p>

### Still growing

Some are in the code already, but we are not happy with their shape yet: wolf, fox, coyote, hyena, deer, elk, lion, tiger, leopard, mountain lion, lynx, bobcat, house cat, six breeds of dog, cow, pig, wild boar, bison, buffalo, camel, gazelle and anglerfish. The list prints them as "still being worked on". Octopus and squid look finished, but their skin bends in ways a `.glb` file can't hold, so they only live in Rust. Each one joins the pictures above when it is ready.

Three things are plainer in the files than the rest: apes, monkeys and spiders come in one stance because they can't walk yet, snakes wind in a simple wave that isn't measured from real ones, and the hummingbird beats its wings five times slower than life so that you can see it.

## How an animal is grown

1. **Measure.** Bone lengths and body weights from published studies, faces from points marked on many photographs of living animals.
2. **Bones first.** Where a free scan of the real skull exists, the head is built around it.
3. **Flesh, then weigh it.** The body has to weigh what the real animal weighs before it gets its coat.
4. **Coat.** Every lock of fur and every feather grows from the skin in its own length and direction.
5. **Movement.** Gaits, wing beats and tail strokes follow studies and films of real animals.

The [Fauna guide](docs/fauna/guide/README.md) tells it step by step, mistakes included, and [the wolf's paper](docs/fauna/wolf/README.md) follows one head through twenty-one versions.

## Fauna and Genny

[Genny](https://github.com/xirtus/genny) grows people. Fauna grows animals. They share the way they are built: bones first, muscles that keep their volume, the same movement system and the same eyes. A mammal here has the same named bones and muscles from mouse to elephant.

That is on purpose. We want to morph one species into another, and in the end a person into an animal, all the way from the bones out. That does not work yet. Breeds and kinds that share a plan, like the dogs, can already be mixed.

## The whole stack

Each of these does one thing well. They were made to work together, and they meet in Foreplay.

| | What it makes | |
| --- | --- | --- |
| **[Foreplay](https://github.com/xirtus/Foreplay)** | The game engine where all of these meet | **Start here** for a whole game |
| **[Genny](https://github.com/xirtus/genny)** | People, from bones to skin | Fauna's sibling |
| **[Fauna](https://github.com/xirtus/fauna)** | Animals, from bones to fur and feathers | You are here |
| **[Uvea](https://github.com/xirtus/uvea)** | Eyes for people and animals, grown and lit by real optics | Every animal's eyes |
| **[Flora](https://github.com/xirtus/flora)** | Trees, plants and forests | Where the animals live |
| **[Instinct](https://github.com/xirtus/instinct)** | How bodies move: walking, swimming, flying, faces | Moves every animal here |
| **[Eris](https://github.com/xirtus/eris)** | What people and animals want, and what they decide to do | Makes a lion hunt |
| **[MapSynth](https://github.com/xirtus/mapsynth)** | Materials grown from math, no photo textures | Bark, soil, rock |
| **[Tessera](https://github.com/xirtus/Tessera)** | A million small things, each at the detail you can see | Moss, leaves, stones |
| **[Iguazu](https://github.com/xirtus/iguazu)** | Particles that touch the world and stay where they land | Dust, spray, sparks |
| **[Neptune](https://github.com/xirtus/neptune)** | Water: oceans, rivers and waterfalls | Something to swim in |
| **[RockForge](https://github.com/xirtus/rockforge)** | Rocks that split, weather and crack | Something to stand on |
| **[Miss Daisy](https://github.com/xirtus/missdaisy)** | Cars, suspension and driving | Something to run from |

If you want an animal in your game, you are in the right place. If you want it to hunt through a forest, leave tracks in wet sand and startle when you step on a twig, start with [Foreplay](https://github.com/xirtus/Foreplay).

## Thank you

This would not exist without people who measure, scan and photograph animals and then give their work away. We are proud to build on it.

| Free data | How it helped |
| --- | --- |
| [iNaturalist](https://www.inaturalist.org) and its observers | Most faces were solved from photographs of wild animals that people shared there |
| [CT scans of 413 canid and 18 felid skulls](https://doi.org/10.6084/m9.figshare.c.7296568.v1), Czeibert and others 2024, CC0 | Gave our wolf, fox and lynx their real skulls |
| [Digimouse](https://neuroimage.usc.edu/neuro/Digimouse), Dogdas and others 2007 | A whole mouse in CT, down to its leg bones |
| [Giraffe skull](https://www.artec3d.com/3d-models/giraffe-skull) by Artec 3D, CC BY | Our giraffe's head is built around it |
| [AVONET](https://doi.org/10.1111/ele.13898), Tobias and others 2022, CC BY | Bill, wing, tail and leg of our birds |
| [BodyParts3D](https://lifesciencedb.jp/bp3d/), © The Database Center for Life Science, CC BY 4.0 | The scanned bones, muscles and organs inside our apes and monkeys, and inside Genny's people |
| [Yale Peabody Museum](https://www.gbif.org/occurrence/1039103235) and [UC Santa Barbara](https://www.gbif.org/occurrence/4506648867), CC0 | Two pinned butterflies whose wing veins we measured |

The [guide](docs/fauna/guide/README.md#made-possible-by-free-data) names every scan and study, says how it helped and how to cite it. No photograph and no animal scan is in this repository. Data that came from others and is part of the code is listed in [NOTICE](NOTICE).

## Where to change things

The animals are edited in one place, [Foreplay](https://github.com/xirtus/Foreplay/tree/master/crates/foreplay-fauna). Every few hours a workflow looks for changes there, tests them and brings them here, so `crates/` and `docs/fauna/` are always a copy. Please send changes to animals to Foreplay, and changes to this page here.

The code is free under the [MPL-2.0](LICENSE): you can use it in any project, closed ones too, and share the changes you make to these files. Some data in `crates/foreplay-people` has its own free licence, named in [NOTICE](NOTICE).
