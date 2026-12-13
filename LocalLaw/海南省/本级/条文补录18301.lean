import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第六条（节选）　医疗保健机构从事婚前医学检查、产前诊断中产前筛查、助产技术、结扎手术、终止妊娠手术的人员，须经县级卫生健康主管部门考核，并取得相应的母婴保健技术考核合格证书。
单字义务词与主语或事项与履行记录
-/
def check_f3c812443516_6 : Rule :=
  ⟨"医疗保健机构从事婚前医学检查、产前诊断中产前筛查、助产技术、结扎手术、终止妊娠手术的人员，", .subject, "须经县级卫生健康主管部门考核，并取得相应的母婴保健技术考核合格证书"⟩
theorem rule_f3c812443516_6 (e : Evidence) :
    review check_f3c812443516_6 e = .supports ↔ e.scope check_f3c812443516_6.lead = .yes ∧
      e.subject check_f3c812443516_6.lead = .yes ∧ frameMatches check_f3c812443516_6 e = .yes ∧ e.excepted = .no ∧
      found check_f3c812443516_6 e true = true ∧ found check_f3c812443516_6 e false = false :=
  support_iff check_f3c812443516_6 e
example : tests check_f3c812443516_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第八条（节选）　以国家机关、社会团体、企业事业组织的名义组织或参加集会、游行、示威的，须经本单位负责人签署同意并加盖单位公章，签署同意的负责人即为集会、游行、示威的负责人。
单字义务词与前件与履行记录
-/
def check_b0ec215c7918_8 : Rule :=
  ⟨"以国家机关、社会团体、企业事业组织的名义组织或参加集会、游行、示威的，", .condition, "须经本单位负责人签署同意并加盖单位公章，签署同意的负责人即为集会、游行、示威的负责人"⟩
theorem rule_b0ec215c7918_8 (e : Evidence) :
    review check_b0ec215c7918_8 e = .supports ↔ e.scope check_b0ec215c7918_8.lead = .yes ∧
      e.subject check_b0ec215c7918_8.lead = .yes ∧ frameMatches check_b0ec215c7918_8 e = .yes ∧ e.excepted = .no ∧
      found check_b0ec215c7918_8 e true = true ∧ found check_b0ec215c7918_8 e false = false :=
  support_iff check_b0ec215c7918_8 e
example : tests check_b0ec215c7918_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
