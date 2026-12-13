import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十三条（节选）　国家重大基础设施、重大民生保障项目建设等确需占用河湖岸线，或者在保护区内实施污染治理、生态保护修复治理项目，建设生态景观、农业水利设施，以及跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线等设施，或者临时占用河湖岸线的，应当依法办理有关手续，
条件与行为同案核对
-/
def check_bb2e60a752e5_23 : Rule :=
  ⟨"国家重大基础设施、重大民生保障项目建设等确需占用河湖岸线，或者在保护区内实施污染治理、生态保护修复治理项目，建设生态景观、农业水利设施，以及跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线等设施，或者临时占用河湖岸线", .condition, .duty, "依法办理有关手续"⟩
theorem rule_bb2e60a752e5_23 (e : Evidence) :
    review check_bb2e60a752e5_23 e = present check_bb2e60a752e5_23.mode ↔ matched check_bb2e60a752e5_23 e :=
  present_iff check_bb2e60a752e5_23 e
example : tests check_bb2e60a752e5_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
