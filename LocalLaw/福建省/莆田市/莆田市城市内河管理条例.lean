import Std

/- 《莆田市城市内河管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市城市内河管理条例»

/- 原文
第一条　为了加强城市内河管理，改善城市水生态环境，发挥城市内河排水、防洪防涝、休闲景观等综合效益，推进木兰溪流域保护和生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。改善城市水生态环境、发挥排水防洪防涝和休闲景观等效益 -/
inductive RiverBenefit where
  | drainage | floodPrevention | recreationLandscape | navigation

def explicitlyListedBenefit : RiverBenefit → Bool
  | .drainage | .floodPrevention | .recreationLandscape => true
  | .navigation => false

theorem listedDrainageAndFloodBenefits :
    explicitlyListedBenefit .drainage = true ∧ explicitlyListedBenefit .floodPrevention = true :=
  ⟨rfl, rfl⟩

example : explicitlyListedBenefit .recreationLandscape = true := rfl
example : explicitlyListedBenefit .navigation = false := rfl

end LocalLaw.«福建省».«莆田市».«莆田市城市内河管理条例»
