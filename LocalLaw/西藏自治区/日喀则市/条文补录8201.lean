import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十二条（节选）　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_f515d6b96ae2_32 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_f515d6b96ae2_32 (e : Evidence) :
    review check_f515d6b96ae2_32 e = present check_f515d6b96ae2_32.mode ↔ matched check_f515d6b96ae2_32 e :=
  present_iff check_f515d6b96ae2_32 e
example : tests check_f515d6b96ae2_32 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十八条（节选）　城镇供水企业工作人员在抄表、检测、维护设备、收缴水费等需入户作业时，应当持证上岗，
参照事件与行动次序核对
-/
def check_ce05725505c1_28 : Rule :=
  ⟨"城镇供水企业工作人员在抄表、检测、维护设备、收缴水费等需入户作业", .during, .duty, "持证上岗"⟩
theorem rule_ce05725505c1_28 (e : Evidence) :
    review check_ce05725505c1_28 e = present check_ce05725505c1_28.mode ↔ matched check_ce05725505c1_28 e :=
  present_iff check_ce05725505c1_28 e
example : tests check_ce05725505c1_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
