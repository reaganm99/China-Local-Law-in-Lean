import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第六十八条（节选）　市、县（区）各有关部门履行下列职责：（一）城管执法主管部门负责查处物业管理区域内擅自改变建筑物、构筑物以及其他设施的用途、形式、色彩或者材质，擅自改变住宅外立面、在非承重墙上开门窗，私搭乱建，违规饲养家畜家禽，占用和损坏绿地，私自张贴广告等违法违规行为；（二）民政主管部门发挥指导城乡社区治理体系和能力建设职能作用，负责物业管理纳入社区治理相关政策的研究，指导物业管理委员会的组建，指导居（村）民委员会开展相关工作；
按共同前提逐项核对前两项归属
-/
def check_a896823fe225_68 : Rule :=
  ⟨"市、县（区）各有关部门履行下列职责", .member, "城管执法主管部门负责查处物业管理区域内擅自改变建筑物、构筑物以及其他设施的用途、形式、色彩或者材质，擅自改变住宅外立面、在非承重墙上开门窗，私搭乱建，违规饲养家畜家禽，占用和损坏绿地，私自张贴广告等违法违规行为", "民政主管部门发挥指导城乡社区治理体系和能力建设职能作用，负责物业管理纳入社区治理相关政策的研究，指导物业管理委员会的组建，指导居（村）民委员会开展相关工作"⟩
theorem rule_a896823fe225_68 (e : Evidence) (i : Position) :
    review check_a896823fe225_68 e i = .listed ↔
    e.applies check_a896823fe225_68 i (words check_a896823fe225_68 i) = .yes ∧
    e.fact check_a896823fe225_68 i (words check_a896823fe225_68 i) = .yes :=
  positive_iff check_a896823fe225_68 e i
example : tests check_a896823fe225_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十三条（节选）　任何单位和个人不得在电力电缆线路保护区内从事下列行为：（一）在地下电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒有害化学物品，兴建建筑物、构筑物或者种植树木、竹子，擅自开挖、钻探、打桩、取土，擅自在电缆通道敷设、搭挂其他管线，在设有安全警示标志的电缆通道上面焚烧物品；（二）在海底电缆保护区内抛锚、拖锚；
按共同前提逐项核对前两项归属
-/
def check_c52397c7c526_13 : Rule :=
  ⟨"任何单位和个人不得在电力电缆线路保护区内从事下列行为", .member, "在地下电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒有害化学物品，兴建建筑物、构筑物或者种植树木、竹子，擅自开挖、钻探、打桩、取土，擅自在电缆通道敷设、搭挂其他管线，在设有安全警示标志的电缆通道上面焚烧物品", "在海底电缆保护区内抛锚、拖锚"⟩
theorem rule_c52397c7c526_13 (e : Evidence) (i : Position) :
    review check_c52397c7c526_13 e i = .listed ↔
    e.applies check_c52397c7c526_13 i (words check_c52397c7c526_13 i) = .yes ∧
    e.fact check_c52397c7c526_13 i (words check_c52397c7c526_13 i) = .yes :=
  positive_iff check_c52397c7c526_13 e i
example : tests check_c52397c7c526_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
