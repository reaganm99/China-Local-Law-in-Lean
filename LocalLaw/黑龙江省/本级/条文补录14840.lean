import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十九条（节选）　人民法院在送达人身安全保护令时，应当向被申请人解释说明，
参照事件与行动次序核对
-/
def check_b1f945b5241f_29 : Rule :=
  ⟨"人民法院在送达人身安全保护令", .during, .duty, "向被申请人解释说明"⟩
theorem rule_b1f945b5241f_29 (e : Evidence) :
    review check_b1f945b5241f_29 e = present check_b1f945b5241f_29.mode ↔ matched check_b1f945b5241f_29 e :=
  present_iff check_b1f945b5241f_29 e
example : tests check_b1f945b5241f_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十三条（节选）　保护范围内的现有土地没有划归国有文物保护用地的，应当维持现有土地使用状况；
条件与行为同案核对
-/
def check_65200513a5f1_23 : Rule :=
  ⟨"保护范围内的现有土地没有划归国有文物保护用地", .condition, .duty, "维持现有土地使用状况"⟩
theorem rule_65200513a5f1_23 (e : Evidence) :
    review check_65200513a5f1_23 e = present check_65200513a5f1_23.mode ↔ matched check_65200513a5f1_23 e :=
  present_iff check_65200513a5f1_23 e
example : tests check_65200513a5f1_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十八条（节选）　对行政复议决定不服的，可以依法提起行政诉讼。
条件与行为同案核对
-/
def check_fe251720b6fc_48 : Rule :=
  ⟨"对行政复议决定不服", .condition, .option, "依法提起行政诉讼"⟩
theorem rule_fe251720b6fc_48 (e : Evidence) :
    review check_fe251720b6fc_48 e = present check_fe251720b6fc_48.mode ↔ matched check_fe251720b6fc_48 e :=
  present_iff check_fe251720b6fc_48 e
example : tests check_fe251720b6fc_48 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
