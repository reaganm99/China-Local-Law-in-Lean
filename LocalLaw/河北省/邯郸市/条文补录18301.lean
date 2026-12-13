import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第八条（节选）　在文物保护单位的建设控制地带内新建建筑物，其设计方案须根据文物保护单位的级别，事先报同级文物行政管理部门同意，再报规划行政管理部门审批。
单字义务词与主语或事项与履行记录
-/
def check_57bc783eebab_8 : Rule :=
  ⟨"在文物保护单位的建设控制地带内新建建筑物，其设计方案", .subject, "须根据文物保护单位的级别，事先报同级文物行政管理部门同意，再报规划行政管理部门审批"⟩
theorem rule_57bc783eebab_8 (e : Evidence) :
    review check_57bc783eebab_8 e = .supports ↔ e.scope check_57bc783eebab_8.lead = .yes ∧
      e.subject check_57bc783eebab_8.lead = .yes ∧ frameMatches check_57bc783eebab_8 e = .yes ∧ e.excepted = .no ∧
      found check_57bc783eebab_8 e true = true ∧ found check_57bc783eebab_8 e false = false :=
  support_iff check_57bc783eebab_8 e
example : tests check_57bc783eebab_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十四条（节选）　治理水土流失，应坚持因地制宜，以小流域为单元，山、水、林、田、路全面规划，工程措施、生物措施和蓄水保土耕作措施综合治理。
单字义务词与主语或事项与履行记录
-/
def check_77b68d9072af_14 : Rule :=
  ⟨"治理水土流失，", .subject, "应坚持因地制宜，以小流域为单元，山、水、林、田、路全面规划，工程措施、生物措施和蓄水保土耕作措施综合治理"⟩
theorem rule_77b68d9072af_14 (e : Evidence) :
    review check_77b68d9072af_14 e = .supports ↔ e.scope check_77b68d9072af_14.lead = .yes ∧
      e.subject check_77b68d9072af_14.lead = .yes ∧ frameMatches check_77b68d9072af_14 e = .yes ∧ e.excepted = .no ∧
      found check_77b68d9072af_14 e true = true ∧ found check_77b68d9072af_14 e false = false :=
  support_iff check_77b68d9072af_14 e
example : tests check_77b68d9072af_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
