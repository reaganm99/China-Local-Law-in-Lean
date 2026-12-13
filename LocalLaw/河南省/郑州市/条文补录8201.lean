import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十二条（节选）　乘客需要出市区或夜间去偏僻地区的，应当出示足以证明身份的证件，
条件与行为同案核对
-/
def check_ab3eb89e0c19_22 : Rule :=
  ⟨"乘客需要出市区或夜间去偏僻地区", .condition, .duty, "出示足以证明身份的证件"⟩
theorem rule_ab3eb89e0c19_22 (e : Evidence) :
    review check_ab3eb89e0c19_22 e = present check_ab3eb89e0c19_22.mode ↔ matched check_ab3eb89e0c19_22 e :=
  present_iff check_ab3eb89e0c19_22 e
example : tests check_ab3eb89e0c19_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十二条（节选）　市政工程管理执法人员执行检查公务时，应当向被检查者出示检查证件，
参照事件与行动次序核对
-/
def check_dacd27a390c5_52 : Rule :=
  ⟨"市政工程管理执法人员执行检查公务", .during, .duty, "向被检查者出示检查证件"⟩
theorem rule_dacd27a390c5_52 (e : Evidence) :
    review check_dacd27a390c5_52 e = present check_dacd27a390c5_52.mode ↔ matched check_dacd27a390c5_52 e :=
  present_iff check_dacd27a390c5_52 e
example : tests check_dacd27a390c5_52 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第十一条（节选）　建设单位在建设工程开工前，应当持施工合同到建设工程安全监督管理机构确认安全生产文明施工措施费用总额，
参照事件与行动次序核对
-/
def check_679eae8673c3_11 : Rule :=
  ⟨"建设单位在建设工程开工", .before, .duty, "持施工合同到建设工程安全监督管理机构确认安全生产文明施工措施费用总额"⟩
theorem rule_679eae8673c3_11 (e : Evidence) :
    review check_679eae8673c3_11 e = present check_679eae8673c3_11.mode ↔ matched check_679eae8673c3_11 e :=
  present_iff check_679eae8673c3_11 e
example : tests check_679eae8673c3_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement
