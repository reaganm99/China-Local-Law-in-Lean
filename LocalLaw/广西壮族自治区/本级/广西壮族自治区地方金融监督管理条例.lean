import Std

/- 《广西壮族自治区地方金融监督管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-09-22，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区地方金融监督管理条例»

/- 原文
第二十六条　任何单位和个人对于地方金融组织的违法违规行为，有权向地方金融监督管理部门和有关部门投诉和举报。
地方金融监督管理部门和有关部门应当公开受理投诉举报的联系方式，依法及时处理接到的投诉举报，并对举报人信息和举报内容严格保密。
对实名举报并提供相关证据的，地方金融监督管理部门和有关部门应当将处理结果告知举报人。
-/

/- 第三款。实名举报且提供相关证据时，有关部门应告知举报人处理结果。 -/
def complaintNoticeTrigger (named relevantEvidence : Bool) : Bool :=
  named && relevantEvidence

theorem withoutEvidenceNoNoticeTrigger (named : Bool) :
    complaintNoticeTrigger named false = false := by
  simp [complaintNoticeTrigger]

example : complaintNoticeTrigger true true = true := by decide
example : complaintNoticeTrigger false true = false := by decide

/- 原文
第四十一条　违反本条例第十条第二款规定，地方金融组织在提供金融产品和服务时，未以通俗易懂的语言、文字或者图表向金融消费者和投资者真实、准确、完整地披露可能影响其决策的信息并充分提示风险，或者有虚假记载、误导性陈述、重大遗漏的，由自治区人民政府地方金融监督管理部门责令限期改正；逾期不改正的，责令停业整顿，并处十万元以上四十万元以下的罚款。
-/

/- 逾期不改正的罚款。条文所述披露违规经责令限期改正而逾期不改正时，并处罚款十万元以上四十万元以下。 -/
def lateDisclosureFine (disclosureViolation ignoredCorrectionDeadline : Bool)
    (yuan : Nat) : Prop :=
  disclosureViolation = true ∧ ignoredCorrectionDeadline = true ∧
    100000 ≤ yuan ∧ yuan ≤ 400000

theorem fineHasLowerBound {violation late : Bool} {yuan : Nat}
    (h : lateDisclosureFine violation late yuan) : 100000 ≤ yuan :=
  h.2.2.1

example : lateDisclosureFine true true 400000 := by
  unfold lateDisclosureFine
  decide

example : ¬ lateDisclosureFine true true 400001 := by
  unfold lateDisclosureFine
  decide

example : ¬ lateDisclosureFine true false 100000 := by
  unfold lateDisclosureFine
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区地方金融监督管理条例»
