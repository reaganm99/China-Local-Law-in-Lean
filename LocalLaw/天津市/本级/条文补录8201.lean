import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第二十九条（节选）　司法鉴定人进行鉴定时，应当遵守和采用该专业领域的国家标准，
参照事件与行动次序核对
-/
def check_ee98dc9bc782_29 : Rule :=
  ⟨"司法鉴定人进行鉴定", .during, .duty, "遵守和采用该专业领域的国家标准"⟩
theorem rule_ee98dc9bc782_29 (e : Evidence) :
    review check_ee98dc9bc782_29 e = present check_ee98dc9bc782_29.mode ↔ matched check_ee98dc9bc782_29 e :=
  present_iff check_ee98dc9bc782_29 e
example : tests check_ee98dc9bc782_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第六条（节选）　编制区、县总体规划、控制性详细规划时，应当与电力空间布局规划有效衔接，
参照事件与行动次序核对
-/
def check_42d4e63e4bc2_6 : Rule :=
  ⟨"编制区、县总体规划、控制性详细规划", .during, .duty, "与电力空间布局规划有效衔接"⟩
theorem rule_42d4e63e4bc2_6 (e : Evidence) :
    review check_42d4e63e4bc2_6 e = present check_42d4e63e4bc2_6.mode ↔ matched check_42d4e63e4bc2_6 e :=
  present_iff check_42d4e63e4bc2_6 e
example : tests check_42d4e63e4bc2_6 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第五十条（节选）　交通运输主管部门在实施道路运输监督检查过程中，依法对没有道路运输证又无法当场提供其他有效证明的车辆予以暂扣的，应当妥善保管，
条件与行为同案核对
-/
def check_b31ded5f9ff3_50 : Rule :=
  ⟨"交通运输主管部门在实施道路运输监督检查过程中，依法对没有道路运输证又无法当场提供其他有效证明的车辆予以暂扣", .condition, .duty, "妥善保管"⟩
theorem rule_b31ded5f9ff3_50 (e : Evidence) :
    review check_b31ded5f9ff3_50 e = present check_b31ded5f9ff3_50.mode ↔ matched check_b31ded5f9ff3_50 e :=
  present_iff check_b31ded5f9ff3_50 e
example : tests check_b31ded5f9ff3_50 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
