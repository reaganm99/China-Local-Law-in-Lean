import Std

/- 《松原市海绵城市建设管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
-/

namespace LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例»

/- 原文
第二十四条　禁止对市政道路、市政园林绿地、市政排水设施中的海绵城市设施实施下列危害行为：
（一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
（二）向海绵城市设施排放、倾倒危险废物；
（三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
（四）其他危害海绵城市设施的行为。
-/

/- 三类市政设施中的海绵城市设施。在市政道路、市政园林绿地和市政排水设施中，禁止损毁、穿凿海绵城市设施，禁止擅自拆卸、移动或占压。 -/
inductive SpongeLocation where
  | municipalRoad | municipalGreenSpace | municipalDrainage | other

inductive SpongeFacilityAction where
  | damage | pierce | dismantle | move | occupy

def spongeFacilityActionProhibited
    (location : SpongeLocation) (action : SpongeFacilityAction) (unauthorized : Bool) : Bool :=
  match location with
  | .other => false
  | .municipalRoad | .municipalGreenSpace | .municipalDrainage =>
    match action with
    | .damage | .pierce => true
    | .dismantle | .move | .occupy => unauthorized

theorem listed_sponge_actions_distinguish_authorization (unauthorized : Bool) :
    spongeFacilityActionProhibited .municipalRoad .damage unauthorized = true ∧
    spongeFacilityActionProhibited .municipalGreenSpace .pierce unauthorized = true ∧
    spongeFacilityActionProhibited .municipalDrainage .move unauthorized = unauthorized :=
  ⟨rfl, rfl, rfl⟩

example : spongeFacilityActionProhibited .municipalDrainage .occupy true = true := rfl
example : spongeFacilityActionProhibited .municipalRoad .dismantle false = false := rfl

end LocalLaw.«吉林省».«松原市».«松原市海绵城市建设管理条例»
