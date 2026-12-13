import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十九条（节选）　向市人民代表大会或者常务委员会提出的地方性法规案，由提案人组织起草地方性法规草案。
办理事项与权限核对
-/
def check_ceb1fe453721_19 : Rule :=
  ⟨"向市人民代表大会或者常务委员会提出的地方性法规案，", "提案人组织", none, "起草地方性法规草案", false⟩
theorem rule_ceb1fe453721_19 (e : Evidence) :
    review check_ceb1fe453721_19 e = seen check_ceb1fe453721_19 ↔
    e.scope check_ceb1fe453721_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ceb1fe453721_19.principal = .yes ∧ e.competent check_ceb1fe453721_19.principal check_ceb1fe453721_19.act = .yes ∧
    partnerStatus check_ceb1fe453721_19 e = .yes ∧ e.recorded check_ceb1fe453721_19.act = .yes :=
  seen_iff check_ceb1fe453721_19 e
example : tests check_ceb1fe453721_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十二条（节选）　辽宁省人民代表大会常务委员会批准地方性法规并附修改意见的，由常务委员会按照修改意见修改后公布地方性法规。
办理事项与权限核对
-/
def check_ceb1fe453721_72 : Rule :=
  ⟨"辽宁省人民代表大会常务委员会批准地方性法规并附修改意见的，", "常务委员会", none, "按照修改意见修改后公布地方性法规", false⟩
theorem rule_ceb1fe453721_72 (e : Evidence) :
    review check_ceb1fe453721_72 e = seen check_ceb1fe453721_72 ↔
    e.scope check_ceb1fe453721_72.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ceb1fe453721_72.principal = .yes ∧ e.competent check_ceb1fe453721_72.principal check_ceb1fe453721_72.act = .yes ∧
    partnerStatus check_ceb1fe453721_72 e = .yes ∧ e.recorded check_ceb1fe453721_72.act = .yes :=
  seen_iff check_ceb1fe453721_72 e
example : tests check_ceb1fe453721_72 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十五条（节选）　会议推选主席团常务主席后，由主席团常务主席主持。
办理事项与权限核对
-/
def check_62d3c5eccecc_15 : Rule :=
  ⟨"会议推选主席团常务主席后，", "主席团常务主席", none, "主持", false⟩
theorem rule_62d3c5eccecc_15 (e : Evidence) :
    review check_62d3c5eccecc_15 e = seen check_62d3c5eccecc_15 ↔
    e.scope check_62d3c5eccecc_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_62d3c5eccecc_15.principal = .yes ∧ e.competent check_62d3c5eccecc_15.principal check_62d3c5eccecc_15.act = .yes ∧
    partnerStatus check_62d3c5eccecc_15 e = .yes ∧ e.recorded check_62d3c5eccecc_15.act = .yes :=
  seen_iff check_62d3c5eccecc_15 e
example : tests check_62d3c5eccecc_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十三条（节选）　市管河道日常管护除市水行政主管部门直接负责的外，按照属地管理原则，由县水行政主管部门负责。
办理事项与权限核对
-/
def check_094012389146_13 : Rule :=
  ⟨"市管河道日常管护除市水行政主管部门直接负责的外，按照属地管理原则，", "县水行政主管部门", none, "负责", false⟩
theorem rule_094012389146_13 (e : Evidence) :
    review check_094012389146_13 e = seen check_094012389146_13 ↔
    e.scope check_094012389146_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_094012389146_13.principal = .yes ∧ e.competent check_094012389146_13.principal check_094012389146_13.act = .yes ∧
    partnerStatus check_094012389146_13 e = .yes ∧ e.recorded check_094012389146_13.act = .yes :=
  seen_iff check_094012389146_13 e
example : tests check_094012389146_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
