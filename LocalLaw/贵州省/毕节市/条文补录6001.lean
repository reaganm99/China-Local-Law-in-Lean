import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十一条（节选）　编制风景名胜区规划应当公告，并征求专家和公众意见。
同案两步履行核对
-/
def check_8682d7e20e7c_11 : Rule :=
  ⟨"编制风景名胜区规划应当", "公告", "并", "征求专家和公众意见", .must⟩
theorem rule_8682d7e20e7c_11 (e : Evidence) :
    review check_8682d7e20e7c_11 e = .met ↔ complete check_8682d7e20e7c_11 e :=
  met_iff check_8682d7e20e7c_11 e
example : tests check_8682d7e20e7c_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第四条（节选）　餐厨垃圾管理应当遵循政府主导、社会参与、集中处置、综合利用的原则，推动实现餐厨垃圾无害化、资源化、减量化。
并列行动分别核对
-/
def check_b7b60aeb3e06_4 : Rule :=
  ⟨"餐厨垃圾管理应当", "遵循政府主导、社会参与、集中处置、综合利用的原则", "", "推动实现餐厨垃圾无害化、资源化、减量化", .must⟩
theorem rule_b7b60aeb3e06_4 (e : Evidence) :
    review check_b7b60aeb3e06_4 e = .met ↔ complete check_b7b60aeb3e06_4 e :=
  met_iff check_b7b60aeb3e06_4 e
example : tests check_b7b60aeb3e06_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
