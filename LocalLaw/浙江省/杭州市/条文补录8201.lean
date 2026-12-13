import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十七条（节选）　在城市、镇规划区内依法拥有国有土地使用权的建设单位或者个人，其现状用地性质与土地使用权证登记的用途以及规划用地性质相符，且用地范围与土地使用权证登记范围一致的，可以持有关部门批准、核准或者备案文件、土地权属证明及原规划批准文件向市、县（市）人民政府城乡规划主管部门提出改建或者翻建现有建筑物、构筑物的申请，
条件与行为同案核对
-/
def check_6e1d1f706004_27 : Rule :=
  ⟨"在城市、镇规划区内依法拥有国有土地使用权的建设单位或者个人，其现状用地性质与土地使用权证登记的用途以及规划用地性质相符，且用地范围与土地使用权证登记范围一致", .condition, .option, "持有关部门批准、核准或者备案文件、土地权属证明及原规划批准文件向市、县（市）人民政府城乡规划主管部门提出改建或者翻建现有建筑物、构筑物的申请"⟩
theorem rule_6e1d1f706004_27 (e : Evidence) :
    review check_6e1d1f706004_27 e = present check_6e1d1f706004_27.mode ↔ matched check_6e1d1f706004_27 e :=
  present_iff check_6e1d1f706004_27 e
example : tests check_6e1d1f706004_27 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
