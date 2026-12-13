import LocalLaw.ActionRows
import LocalLaw.AssignedOffices
import LocalLaw.Authorizations
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.ConsequenceChecks
import LocalLaw.DutyEvidence
import LocalLaw.Limits
import LocalLaw.MixedConduct
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Restrictions
import Std

/-!
《江西省人口与计划生育条例》 · 2021年9月29日第四次修正
https://www.quannan.gov.cn/qnxxxgk/wsjkxx/202501/ae41a9684125499799de1b202db63d5f.shtml

第31条（产假和护理假）　符合法律、行政法规和本条例规定结婚、生育的夫妻，增加产假 90 日，男方享有护理假 30 日。

假定结婚和生育资格已确认。仅分项比较本条增加的产假和给予男方的护理假。
120 人日是用于检验的假设合计值，本条没有规定共享假期，也不决定两人的休假日期是否重合。
修正沿革参见 https://jxx.nc.gov.cn/jxxrmzf/lvyjf/202111/e43649d25728462d8a295ce5d5ab8678.shtml
-/

namespace LocalLaw.«江西省».«婚育假期»

/- 原文 · 第三十一条（节选，增加产假及护理假）
第三十一条　……增加产假九十日，并给予男方护理假三十日;……
-/
def meets (extraMaternity nursing : Nat) : Prop :=
  90 ≤ extraMaternity ∧ 30 ≤ nursing

theorem allocation_iff (m n : Nat) (h : m + n = 120) :
    meets m n ↔ m = 90 ∧ n = 30 := by
  unfold meets
  omega

example : meets 90 30 ∧ ¬ meets 91 29 := by unfold meets; decide

end LocalLaw.«江西省».«婚育假期»

/-!
补译采用上述登记版本的条次和内容。归档旧版仅供版本对照。
复核页 https://www.quannan.gov.cn/qnxxxgk/wsjkxx/202501/ae41a9684125499799de1b202db63d5f.shtml
节选中省略号标记未引录范围。分支条件由调用者据事实提供，未出现的条件、例外和裁量另核。
-/

namespace LocalLaw.«江西省».Rev1

/- 原文 · 登记版本节选
第一条　为了优化人口结构，提高人口素质，实现人口与经济、社会、资源、环境的协调发展，推行计划生育……维护公民合法权益，促进家庭幸福与社会和谐，根据《中华人民共和国人口与计划生育法》以及其他有关法律、行政法规的规定，结合本省实际，制定本条……
-/
-- 立法目的中结构优化、素质提升、长期均衡与权益保护
def branch_cc5568450941_1 (structureImproved populationQuality balancedLongTerm protectedInterests : Bool) : Bool :=
  structureImproved && (populationQuality && (balancedLongTerm && protectedInterests))

theorem rule_cc5568450941_1 (structureImproved populationQuality balancedLongTerm protectedInterests : Bool) :
    branch_cc5568450941_1 structureImproved populationQuality balancedLongTerm protectedInterests = true ↔
      structureImproved = true ∧ (populationQuality = true ∧ (balancedLongTerm = true ∧ protectedInterests = true)) := by
  simp [branch_cc5568450941_1]
example : branch_cc5568450941_1 true true true true = true := by decide
example : branch_cc5568450941_1 false true true true = false := by decide
example : branch_cc5568450941_1 true false true true = false := by decide
example : branch_cc5568450941_1 true true false true = false := by decide
example : branch_cc5568450941_1 true true true false = false := by decide

end LocalLaw.«江西省».Rev1

namespace LocalLaw.«江西省».Rev2
open LocalLaw.Conformity

/- 原文 · 登记版本节选
第二条　户籍或者居住在本省行政区域内的中国公民、本省行政区域内的机关、社会团体、企业事业单位和其他组织，应当遵守本条例。
-/
-- 仅核对节选中的遵守执行核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_2 : Rule := ⟨"户籍或者居住在本省行政区域内的中国公民、本省行政区域内的机关、社会团体、企业事业单位和其他组织，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cc5568450941_2 (e : Evidence) :
    review check_cc5568450941_2 e = .unmet ↔ gap check_cc5568450941_2 e :=
  gap_iff check_cc5568450941_2 e
example : tests check_cc5568450941_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.«江西省».Rev2

namespace LocalLaw.«江西省».Rev3

/- 原文 · 登记版本节选
第三条　实行计划生育是国家的基本国策。公民有合法生育的权利，也有依法实行计划生育的义务。夫妻双方在实行计划生育中负有共同的责任。公民实行计划生育的合法权益受法律保护。提倡……
-/
-- 夫妻双方共同负担计划生育责任，两方纳入同一责任关系
def branch_cc5568450941_3 (spouseA spouseB sharedResponsibility : Bool) : Bool :=
  spouseA && (spouseB && sharedResponsibility)

theorem rule_cc5568450941_3 (spouseA spouseB sharedResponsibility : Bool) :
    branch_cc5568450941_3 spouseA spouseB sharedResponsibility = true ↔
      spouseA = true ∧ (spouseB = true ∧ sharedResponsibility = true) := by
  simp [branch_cc5568450941_3]
example : branch_cc5568450941_3 true true true = true := by decide
example : branch_cc5568450941_3 false true true = false := by decide
example : branch_cc5568450941_3 true false true = false := by decide
example : branch_cc5568450941_3 true true false = false := by decide

end LocalLaw.«江西省».Rev3

namespace LocalLaw.«江西省».Rev4
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第四条　开展人口与计划生育工作，应当坚持与发展经济、帮助群众勤劳致富、建设文明幸福家庭相结合，坚持与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合。……
-/
-- 仅核对节选中的核对同一事项的多项行动记录。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_4 : Rule :=
  ⟨"开展人口与计划生育工作，应当", ["坚持与发展经济、帮助群众勤劳致富、建设文明幸福家庭相结合", "坚持与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合"]⟩
theorem rule_cc5568450941_4 (e : Evidence) :
    (review check_cc5568450941_4 e = .supported ↔
      check_cc5568450941_4.actions ≠ [] ∧ e.scope check_cc5568450941_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cc5568450941_4.actions, e.action s = .yes) ∧
    (review check_cc5568450941_4 e = .gap ↔
      check_cc5568450941_4.actions ≠ [] ∧ e.scope check_cc5568450941_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cc5568450941_4.actions, e.action s = .no) :=
  outcomes check_cc5568450941_4 e
example : tests check_cc5568450941_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.«江西省».Rev4

namespace LocalLaw.«江西省».Rev5
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第五条　各级人民政府及其工作人员在推行人口与计划生育工作中应当依法行政，文明执法，不得侵犯公民的合法权益。……
-/
-- 仅核对节选中的对应履行行为与禁止行为。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_5 : Rule :=
  ⟨"各级人民政府及其工作人员在推行人口与计划生育工作中", "依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_cc5568450941_5 (e : Evidence) :
    (review check_cc5568450941_5 e = .bothMet ↔
      e.scope check_cc5568450941_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cc5568450941_5.required = .yes ∧ e.occurred check_cc5568450941_5.forbidden = .no) ∧
    (review check_cc5568450941_5 e = .bothFailed ↔
      e.scope check_cc5568450941_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cc5568450941_5.required = .no ∧ e.occurred check_cc5568450941_5.forbidden = .yes) :=
  outcomes check_cc5568450941_5 e
example : tests check_cc5568450941_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.«江西省».Rev5

namespace LocalLaw.«江西省».Rev6
open LocalLaw.Reach

/- 原文 · 登记版本节选
第六条　各级人民政府应当将人口与计划生育事业费纳入本级财政预算，并逐步增加投入，保证人口与计划生育工作的正常开展。……
-/
-- 仅核对节选中的各级职责。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_6 : Rule := ⟨.localLevels, "各级人民政府", "将人口与计划生育事业费纳入本级财政预算，并逐步增加投入，保证人口与计划生育工作的正常开展", false⟩
theorem rule_cc5568450941_6 (xs : List Entry) :
    review check_cc5568450941_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc5568450941_6 x :=
  witness _ _
example : tests check_cc5568450941_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«江西省».Rev6

namespace LocalLaw.«江西省».Rev7
open LocalLaw.Participation

/- 原文 · 登记版本节选
第七条　工会、共青团、妇联和计划生育协会等社会团体、企业事业单位、其他组织和公民应当协助人民政府开展人口与计划生育工作。
-/
-- 仅核对节选中的协助职责核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_7 : Rule := ⟨"工会、共青团、妇联和计划生育协会等社会团体、企业事业单位、其他组织和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_cc5568450941_7 (e : Evidence) :
    review check_cc5568450941_7 e = .met ↔ fulfilled check_cc5568450941_7 e :=
  met_iff check_cc5568450941_7 e
example : tests check_cc5568450941_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.«江西省».Rev7

namespace LocalLaw.«江西省».Rev8

/- 原文 · 登记版本节选
第八条　实行生育登记服务制度。生育子女的夫妻……到夫妻一方户籍所在地或者经常居住地的乡镇人民政府……享受免费基本项目的计划生育技术服务，接受生殖保健服务……
-/
-- 生育子女夫妻分娩前后可通过网上系统登记，现场办理另核
def branch_cc5568450941_8 (coupleChildbirth beforeDelivery afterDelivery onlineSystem : Bool) : Bool :=
  coupleChildbirth && ((beforeDelivery || afterDelivery) && onlineSystem)

theorem rule_cc5568450941_8 (coupleChildbirth beforeDelivery afterDelivery onlineSystem : Bool) :
    branch_cc5568450941_8 coupleChildbirth beforeDelivery afterDelivery onlineSystem = true ↔
      coupleChildbirth = true ∧ ((beforeDelivery = true ∨ afterDelivery = true) ∧ onlineSystem = true) := by
  simp [branch_cc5568450941_8]
example : branch_cc5568450941_8 true false true true = true := by decide
example : branch_cc5568450941_8 false false true true = false := by decide
example : branch_cc5568450941_8 true true false true = true := by decide
example : branch_cc5568450941_8 true false false true = false := by decide
example : branch_cc5568450941_8 true false true false = false := by decide

end LocalLaw.«江西省».Rev8

namespace LocalLaw.«江西省».Rev9

/- 原文 · 登记版本节选
第九条　已生育三个子女的夫妻，有子女死亡或者……经鉴定为残疾的，可以……再生育。依法收养子女的夫妻或者再婚夫妻，可以生育三个子女……
-/
-- 已育三个子女且有子女死亡或经鉴定残疾的等额再生育资格，第三条条件由外部核实
def branch_cc5568450941_9 (threeChildren death assessedDisability articleThree : Bool) : Bool :=
  threeChildren && ((death || assessedDisability) && articleThree)

theorem rule_cc5568450941_9 (threeChildren death assessedDisability articleThree : Bool) :
    branch_cc5568450941_9 threeChildren death assessedDisability articleThree = true ↔
      threeChildren = true ∧ ((death = true ∨ assessedDisability = true) ∧ articleThree = true) := by
  simp [branch_cc5568450941_9]
example : branch_cc5568450941_9 true false true true = true := by decide
example : branch_cc5568450941_9 false false true true = false := by decide
example : branch_cc5568450941_9 true true false true = true := by decide
example : branch_cc5568450941_9 true false false true = false := by decide
example : branch_cc5568450941_9 true false true false = false := by decide

end LocalLaw.«江西省».Rev9

namespace LocalLaw.«江西省».Rev10

/- 原文 · 登记版本节选
第十条　……机构应当开展产前筛查和产前诊断工作，预防或者减少出生缺陷发生，提高出生婴儿健康水平……对产前诊断胎儿患有严重遗传性疾病或者严重缺陷的孕妇，应当提出终止妊娠的医学建议。县级以上人民政府卫生……
-/
-- 经县级以上卫生健康部门许可的机构开展两项产前服务的职责
def branch_cc5568450941_10 (medicalInstitution authorizedByHealth prenatalScreening prenatalDiagnosis : Bool) : Bool :=
  medicalInstitution && (authorizedByHealth && (prenatalScreening && prenatalDiagnosis))

theorem rule_cc5568450941_10 (medicalInstitution authorizedByHealth prenatalScreening prenatalDiagnosis : Bool) :
    branch_cc5568450941_10 medicalInstitution authorizedByHealth prenatalScreening prenatalDiagnosis = true ↔
      medicalInstitution = true ∧ (authorizedByHealth = true ∧ (prenatalScreening = true ∧ prenatalDiagnosis = true)) := by
  simp [branch_cc5568450941_10]
example : branch_cc5568450941_10 true true true true = true := by decide
example : branch_cc5568450941_10 false true true true = false := by decide
example : branch_cc5568450941_10 true false true true = false := by decide
example : branch_cc5568450941_10 true true false true = false := by decide
example : branch_cc5568450941_10 true true true false = false := by decide

end LocalLaw.«江西省».Rev10

namespace LocalLaw.«江西省».Rev11

/- 原文 · 登记版本节选
第十一条　禁止任何单位和个人采取技术手段对胎儿进行性别鉴定。但是，对怀疑胎儿可能为伴性遗传病等其他疾病，医学上确有需要进行性别鉴定的，由县级以上人民政府卫生……主管部门批准，到省人民政府卫生……
-/
-- 性别鉴定一般禁止的例外须同时满足疾病疑虑、医学必要、指定机构证明、主管部门批准和指定实施机构要求
def branch_cc5568450941_11 (suspectedDisease medicallyNeeded designatedCertificate healthApproval provincialDesignee : Bool) : Bool :=
  suspectedDisease && (medicallyNeeded && (designatedCertificate && (healthApproval && provincialDesignee)))

theorem rule_cc5568450941_11 (suspectedDisease medicallyNeeded designatedCertificate healthApproval provincialDesignee : Bool) :
    branch_cc5568450941_11 suspectedDisease medicallyNeeded designatedCertificate healthApproval provincialDesignee = true ↔
      suspectedDisease = true ∧ (medicallyNeeded = true ∧ (designatedCertificate = true ∧ (healthApproval = true ∧ provincialDesignee = true))) := by
  simp [branch_cc5568450941_11]
example : branch_cc5568450941_11 true true true true true = true := by decide
example : branch_cc5568450941_11 false true true true true = false := by decide
example : branch_cc5568450941_11 true false true true true = false := by decide
example : branch_cc5568450941_11 true true false true true = false := by decide
example : branch_cc5568450941_11 true true true false true = false := by decide
example : branch_cc5568450941_11 true true true true false = false := by decide

end LocalLaw.«江西省».Rev11

namespace LocalLaw.«江西省».Rev12

/- 原文 · 登记版本节选
第十二条　禁止非医学需要的性别选择性引产……禁止任何单位和个人组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠手术。省卫生……药品监督主管部门应当分别制定针对运用有关技术手段进行胎儿性别鉴定、人工终止妊娠手术、终止妊娠药品的管理制度，并定期组织检……
-/
-- 组织或介绍孕妇实施所列非医学需要行为的禁止范围
def branch_cc5568450941_12 (nonMedical organizer intermediary sexIdentification sexSelectiveTermination : Bool) : Bool :=
  nonMedical && ((organizer || intermediary) && (sexIdentification || sexSelectiveTermination))

theorem rule_cc5568450941_12 (nonMedical organizer intermediary sexIdentification sexSelectiveTermination : Bool) :
    branch_cc5568450941_12 nonMedical organizer intermediary sexIdentification sexSelectiveTermination = true ↔
      nonMedical = true ∧ ((organizer = true ∨ intermediary = true) ∧ (sexIdentification = true ∨ sexSelectiveTermination = true)) := by
  simp [branch_cc5568450941_12]
example : branch_cc5568450941_12 true false true false true = true := by decide
example : branch_cc5568450941_12 false false true false true = false := by decide
example : branch_cc5568450941_12 true true false false true = true := by decide
example : branch_cc5568450941_12 true false false false true = false := by decide
example : branch_cc5568450941_12 true false true true false = true := by decide
example : branch_cc5568450941_12 true false true false false = false := by decide

end LocalLaw.«江西省».Rev12

namespace LocalLaw.«江西省».Rev13
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十三条　……各级人民政府应当创造条件，保障公民知情选择安全、有效、适宜的避孕节育措施。……
-/
-- 仅核对节选中的各级职责。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_13 : Rule := ⟨.localLevels, "各级人民政府", "创造条件，保障公民知情选择安全、有效、适宜的避孕节育措施", false⟩
theorem rule_cc5568450941_13 (xs : List Entry) :
    review check_cc5568450941_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc5568450941_13 x :=
  witness _ _
example : tests check_cc5568450941_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«江西省».Rev13

namespace LocalLaw.«江西省».Rev14

/- 原文 · 登记版本节选
第十四条　……主管部门负责计划生育技术服务、优生管理和指导工作……医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊……
-/
-- 卫生健康主管部门对所列两项工作承担管理和指导职责
def branch_cc5568450941_14 (healthAuthority serviceManagement serviceGuidance eugenicsManagement eugenicsGuidance : Bool) : Bool :=
  healthAuthority && (serviceManagement && (serviceGuidance && (eugenicsManagement && eugenicsGuidance)))

theorem rule_cc5568450941_14 (healthAuthority serviceManagement serviceGuidance eugenicsManagement eugenicsGuidance : Bool) :
    branch_cc5568450941_14 healthAuthority serviceManagement serviceGuidance eugenicsManagement eugenicsGuidance = true ↔
      healthAuthority = true ∧ (serviceManagement = true ∧ (serviceGuidance = true ∧ (eugenicsManagement = true ∧ eugenicsGuidance = true))) := by
  simp [branch_cc5568450941_14]
example : branch_cc5568450941_14 true true true true true = true := by decide
example : branch_cc5568450941_14 false true true true true = false := by decide
example : branch_cc5568450941_14 true false true true true = false := by decide
example : branch_cc5568450941_14 true true false true true = false := by decide
example : branch_cc5568450941_14 true true true false true = false := by decide
example : branch_cc5568450941_14 true true true true false = false := by decide

end LocalLaw.«江西省».Rev14

namespace LocalLaw.«江西省».Rev15

/- 原文 · 登记版本节选
第十五条　各级财政应当保证国家规定免费的计划生育技术服务项目所需费用，但已……生育保险的国家工作人员、事业单位和各类企业职工除外。免费提供的技术服务范围包括……一般避孕药具、环孕检、放置和取出宫内节育器、绝育手术、人工终止妊娠手术。国家工作人员、事业单位和各类企业职工的计划生育医疗……
-/
-- 各级财政保障国家免费服务费用，排除已参加生育保险的三类列明人员
def branch_cc5568450941_15 (stateFreeItem maternityInsured stateWorker institutionStaff enterpriseEmployee : Bool) : Bool :=
  stateFreeItem && (!maternityInsured || (!stateWorker && (!institutionStaff && !enterpriseEmployee)))

theorem rule_cc5568450941_15 (stateFreeItem maternityInsured stateWorker institutionStaff enterpriseEmployee : Bool) :
    branch_cc5568450941_15 stateFreeItem maternityInsured stateWorker institutionStaff enterpriseEmployee = true ↔
      stateFreeItem = true ∧ (maternityInsured = false ∨ (stateWorker = false ∧ (institutionStaff = false ∧ enterpriseEmployee = false))) := by
  simp [branch_cc5568450941_15]
example : branch_cc5568450941_15 true false false false false = true := by decide
example : branch_cc5568450941_15 false false false false false = false := by decide
example : branch_cc5568450941_15 true false false false true = true := by decide
example : branch_cc5568450941_15 true true false false true = false := by decide
example : branch_cc5568450941_15 true true false false false = true := by decide
example : branch_cc5568450941_15 true true true false false = false := by decide
example : branch_cc5568450941_15 true true false true false = false := by decide

end LocalLaw.«江西省».Rev15

namespace LocalLaw.«江西省».Rev16
open LocalLaw.Restrictions

/- 原文 · 登记版本节选
第十六条　……禁止销售国家免费提供的计划生育避孕药具。
-/
-- 仅核对节选中的直接禁止行为。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_16 : Rule := ⟨.direct, "", "", "销售国家免费提供的计划生育避孕药具"⟩
theorem rule_cc5568450941_16 (e : Evidence) :
    review check_cc5568450941_16 e = .conflict ↔ conflictFacts check_cc5568450941_16 e :=
  conflict_iff check_cc5568450941_16 e
example : tests check_cc5568450941_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.«江西省».Rev16

namespace LocalLaw.«江西省».Rev17

/- 原文 · 登记版本节选
第十七条　经依法鉴定属计划生育手术引起并发症的，由县级以上人民政府卫生……健康主管部门指定的医疗……机构进行治疗，治疗费按照节育手术费支付办法处理……
-/
-- 依法鉴定的相关并发症交指定机构治疗并按所引办法处理费用
def branch_cc5568450941_17 (assessedComplication linkedToProcedure designatedProvider statutoryPayment : Bool) : Bool :=
  assessedComplication && (linkedToProcedure && (designatedProvider && statutoryPayment))

theorem rule_cc5568450941_17 (assessedComplication linkedToProcedure designatedProvider statutoryPayment : Bool) :
    branch_cc5568450941_17 assessedComplication linkedToProcedure designatedProvider statutoryPayment = true ↔
      assessedComplication = true ∧ (linkedToProcedure = true ∧ (designatedProvider = true ∧ statutoryPayment = true)) := by
  simp [branch_cc5568450941_17]
example : branch_cc5568450941_17 true true true true = true := by decide
example : branch_cc5568450941_17 false true true true = false := by decide
example : branch_cc5568450941_17 true false true true = false := by decide
example : branch_cc5568450941_17 true true false true = false := by decide
example : branch_cc5568450941_17 true true true false = false := by decide

end LocalLaw.«江西省».Rev17

namespace LocalLaw.«江西省».Rev18
open LocalLaw.Reach

/- 原文 · 登记版本节选
第十八条　……县级以上人民政府应当根据上级人民政府制定的人口发展规划和本行政区域的实际，制定本行政区域的人口发展规划，将其纳入国民经济和社会发展计划，同时根据人口发展规划制定人口与计划生育实施方案并组织实施。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_18 : Rule := ⟨.countyUp, "县级以上人民政府", "根据上级人民政府制定的人口发展规划和本行政区域的实际，制定本行政区域的人口发展规划，将其纳入国民经济和社会发展计划，同时根据人口发展规划制定人口与计划生育实施方案并组织实施", false⟩
theorem rule_cc5568450941_18 (xs : List Entry) :
    review check_cc5568450941_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc5568450941_18 x :=
  witness _ _
example : tests check_cc5568450941_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«江西省».Rev18

namespace LocalLaw.«江西省».Rev19

/- 原文 · 登记版本节选
第十九条　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作……(二)在当地人民政府领导下，负责实施人口与计划生育实施方案的日常工作，开展经常性的宣传教育、综……
-/
-- 县级以上卫生健康部门属地职责包括计划生育和相关人口工作
def branch_cc5568450941_19 (countyHealth ownTerritory familyPlanning relatedPopulationWork : Bool) : Bool :=
  countyHealth && (ownTerritory && (familyPlanning || relatedPopulationWork))

theorem rule_cc5568450941_19 (countyHealth ownTerritory familyPlanning relatedPopulationWork : Bool) :
    branch_cc5568450941_19 countyHealth ownTerritory familyPlanning relatedPopulationWork = true ↔
      countyHealth = true ∧ (ownTerritory = true ∧ (familyPlanning = true ∨ relatedPopulationWork = true)) := by
  simp [branch_cc5568450941_19]
example : branch_cc5568450941_19 true true false true = true := by decide
example : branch_cc5568450941_19 false true false true = false := by decide
example : branch_cc5568450941_19 true false false true = false := by decide
example : branch_cc5568450941_19 true true true false = true := by decide
example : branch_cc5568450941_19 true true false false = false := by decide

end LocalLaw.«江西省».Rev19

namespace LocalLaw.«江西省».Rev20
open LocalLaw.Reach

/- 原文 · 登记版本节选
第二十条　县级以上人民政府应当建立人口与计划生育工作协调制度。……
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_20 : Rule := ⟨.countyUp, "县级以上人民政府", "建立人口与计划生育工作协调制度", false⟩
theorem rule_cc5568450941_20 (xs : List Entry) :
    review check_cc5568450941_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc5568450941_20 x :=
  witness _ _
example : tests check_cc5568450941_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«江西省».Rev20

namespace LocalLaw.«江西省».Rev21

/- 原文 · 登记版本节选
第二十一条　实行人口与计划生育情况通报制度。县级以上人民政府公安机关应当在每月初将新生儿户籍登记资料通报同级卫生……主管部门。县级以上人民政府民政部门应当在每月初将婚姻登记和收养登记相关资料通报同级卫生……
-/
-- 县级以上公安机关月初向同级卫生健康部门通报新生儿登记资料
def branch_cc5568450941_21 (countyPolice monthStart newbornRegistration peerHealth : Bool) : Bool :=
  countyPolice && (monthStart && (newbornRegistration && peerHealth))

theorem rule_cc5568450941_21 (countyPolice monthStart newbornRegistration peerHealth : Bool) :
    branch_cc5568450941_21 countyPolice monthStart newbornRegistration peerHealth = true ↔
      countyPolice = true ∧ (monthStart = true ∧ (newbornRegistration = true ∧ peerHealth = true)) := by
  simp [branch_cc5568450941_21]
example : branch_cc5568450941_21 true true true true = true := by decide
example : branch_cc5568450941_21 false true true true = false := by decide
example : branch_cc5568450941_21 true false true true = false := by decide
example : branch_cc5568450941_21 true true false true = false := by decide
example : branch_cc5568450941_21 true true true false = false := by decide

end LocalLaw.«江西省».Rev21

namespace LocalLaw.«江西省».Rev22

/- 原文 · 登记版本节选
第二十二条　……机构住院分娩实行实名登记制度。产妇分娩所在医疗……机构应当在每季度末将产妇姓名等相关情况向当地……卫生健康主管部门报告……
-/
-- 分娩机构季度末向当地卫生健康部门报告产妇姓名等规定信息
def branch_cc5568450941_22 (deliveryFacility quarterEnd requiredDetails localHealth : Bool) : Bool :=
  deliveryFacility && (quarterEnd && (requiredDetails && localHealth))

theorem rule_cc5568450941_22 (deliveryFacility quarterEnd requiredDetails localHealth : Bool) :
    branch_cc5568450941_22 deliveryFacility quarterEnd requiredDetails localHealth = true ↔
      deliveryFacility = true ∧ (quarterEnd = true ∧ (requiredDetails = true ∧ localHealth = true)) := by
  simp [branch_cc5568450941_22]
example : branch_cc5568450941_22 true true true true = true := by decide
example : branch_cc5568450941_22 false true true true = false := by decide
example : branch_cc5568450941_22 true false true true = false := by decide
example : branch_cc5568450941_22 true true false true = false := by decide
example : branch_cc5568450941_22 true true true false = false := by decide

end LocalLaw.«江西省».Rev22

namespace LocalLaw.«江西省».Rev23
open LocalLaw.OfficeRemits

/- 原文 · 登记版本节选
第二十三条　乡(镇)人民政府、街道办事处负责管理本辖区的人口与计划生育工作，设立人口和计划生育工作机构并配备专职计划生育工作人员。
-/
-- 仅核对节选中的机构身份与职责记录。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_23 : Rule :=
  ⟨"乡(镇)人民政府、街道办事处", "管理本辖区的人口与计划生育工作，设立人口和计划生育工作机构并配备专职计划生育工作人员", .responsible⟩
theorem rule_cc5568450941_23 (e : Evidence) :
    review check_cc5568450941_23 e = finding check_cc5568450941_23.role true ↔ e.sameCase = true ∧
    e.identity check_cc5568450941_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc5568450941_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc5568450941_23.office check_cc5568450941_23.remit = .yes :=
  seen_iff check_cc5568450941_23 e
example : tests check_cc5568450941_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.«江西省».Rev23

namespace LocalLaw.«江西省».Rev24
open LocalLaw.QualifiedEvents

/- 原文 · 登记版本节选
第二十四条　村(居)民委员会应当依法做好人口与计划生育工作，……
-/
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_24 : Rule :=
  ⟨"村(居)民委员会", .duty, (some "依法"), "做好", "人口与计划生育工作"⟩
theorem rule_cc5568450941_24 (e : Evidence) :
    review check_cc5568450941_24 e = .fulfilled ∨ review check_cc5568450941_24 e = .exercised ∨
      review check_cc5568450941_24 e = .prohibited ↔ occurred check_cc5568450941_24 e :=
  event_iff check_cc5568450941_24 e
example : tests check_cc5568450941_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.«江西省».Rev24

namespace LocalLaw.«江西省».Rev25
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第二十五条　……城市人口与计划生育工作应当依托社区、面向家庭，广泛开展计划生育综合服务。
-/
-- 仅核对节选中的应为事项正反记录核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_25 : Rule :=
  ⟨"城市人口与计划生育工作", .duty, "依托社区、面向家庭，广泛开展计划生育综合服务"⟩
theorem rule_cc5568450941_25 (e : Evidence) :
    (review check_cc5568450941_25 e = present check_cc5568450941_25.mode ↔ eligible check_cc5568450941_25 e ∧
      e.confirms check_cc5568450941_25.conduct = .yes ∧ e.refutes check_cc5568450941_25.conduct = .no) ∧
    (review check_cc5568450941_25 e = absent check_cc5568450941_25.mode ↔ eligible check_cc5568450941_25 e ∧
      e.confirms check_cc5568450941_25.conduct = .no ∧ e.refutes check_cc5568450941_25.conduct = .yes) ∧
    (review check_cc5568450941_25 e = .conflict ↔ eligible check_cc5568450941_25 e ∧
      e.confirms check_cc5568450941_25.conduct = .yes ∧ e.refutes check_cc5568450941_25.conduct = .yes) :=
  outcomes check_cc5568450941_25 e
example : tests check_cc5568450941_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.«江西省».Rev25

namespace LocalLaw.«江西省».Rev26

/- 原文 · 登记版本节选
第二十六条　本省行政区域内的机关、社会团体、企业事业单位和其他组织负有做好本单位人口与计划生育工作的责任，保证奖惩与优待等措施的落实……
-/
-- 省内列明组织做好本单位工作并落实奖惩和优待措施
def branch_cc5568450941_26 (inProvince coveredOrganization inhouseWork rewardsPenalties preferentialMeasures : Bool) : Bool :=
  inProvince && (coveredOrganization && (inhouseWork && (rewardsPenalties && preferentialMeasures)))

theorem rule_cc5568450941_26 (inProvince coveredOrganization inhouseWork rewardsPenalties preferentialMeasures : Bool) :
    branch_cc5568450941_26 inProvince coveredOrganization inhouseWork rewardsPenalties preferentialMeasures = true ↔
      inProvince = true ∧ (coveredOrganization = true ∧ (inhouseWork = true ∧ (rewardsPenalties = true ∧ preferentialMeasures = true))) := by
  simp [branch_cc5568450941_26]
example : branch_cc5568450941_26 true true true true true = true := by decide
example : branch_cc5568450941_26 false true true true true = false := by decide
example : branch_cc5568450941_26 true false true true true = false := by decide
example : branch_cc5568450941_26 true true false true true = false := by decide
example : branch_cc5568450941_26 true true true false true = false := by decide
example : branch_cc5568450941_26 true true true true false = false := by decide

end LocalLaw.«江西省».Rev26

namespace LocalLaw.«江西省».Rev27

/- 原文 · 登记版本节选
第二十七条　……部门应当组织开展人口与计划生育宣传教育工作。大众传媒应当开展人口与计划生育的社会公益性宣传……
-/
-- 列明部门组织人口与计划生育宣传教育
def branch_cc5568450941_27 (namedDepartments populationOutreach planningEducation : Bool) : Bool :=
  namedDepartments && (populationOutreach && planningEducation)

theorem rule_cc5568450941_27 (namedDepartments populationOutreach planningEducation : Bool) :
    branch_cc5568450941_27 namedDepartments populationOutreach planningEducation = true ↔
      namedDepartments = true ∧ (populationOutreach = true ∧ planningEducation = true) := by
  simp [branch_cc5568450941_27]
example : branch_cc5568450941_27 true true true = true := by decide
example : branch_cc5568450941_27 false true true = false := by decide
example : branch_cc5568450941_27 true false true = false := by decide
example : branch_cc5568450941_27 true true false = false := by decide

end LocalLaw.«江西省».Rev27

namespace LocalLaw.«江西省».Rev28
open LocalLaw.Qualifiers

/- 原文 · 登记版本节选
第二十八条　人口与计划生育统计工作必须严格执行统计法律、法规的规定，……
-/
-- 仅核对节选中的办理程度核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_28 : Rule := ⟨"人口与计划生育统计工作", .quality, "严格", "执行统计法律、法规的规定"⟩
theorem rule_cc5568450941_28 (e : Evidence) :
    review check_cc5568450941_28 e = .met ↔ fulfilled check_cc5568450941_28 e :=
  met_iff check_cc5568450941_28 e
example : tests check_cc5568450941_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.«江西省».Rev28

namespace LocalLaw.«江西省».Rev29
open LocalLaw.NamedOffices

/- 原文 · 登记版本节选
第二十九条　流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同管理，以现居住地管理为主。
-/
-- 仅核对节选中的指定主体共同办理的核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_29 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地的人民政府", "共同管理，以现居住地管理为主", .coordination⟩
theorem rule_cc5568450941_29 (e : Evidence) :
    completed check_cc5568450941_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc5568450941_29.scope = .yes ∧
    e.identity check_cc5568450941_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc5568450941_29.office check_cc5568450941_29.task = .yes ∧
    e.recorded check_cc5568450941_29.office check_cc5568450941_29.task = .yes ∧ routeCheck check_cc5568450941_29.route e = .yes :=
  completed_iff check_cc5568450941_29 e
example : tests check_cc5568450941_29 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.«江西省».Rev29

namespace LocalLaw.«江西省».Rev30
open LocalLaw.Conditional

/- 原文 · 登记版本节选
第三十条　县级以上人民政府及有关部门制定相关惠民政策时，应当优先考虑计划生育家庭。
-/
-- 仅核对节选中的阶段义务。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_30 : Clause := .duty "县级以上人民政府及有关部门制定相关惠民政策时" "" "优先考虑计划生育家庭"
theorem rule_cc5568450941_30 (f : Key → Fact) :
    evaluate check_cc5568450941_30 f = .opposed ↔ Opposed check_cc5568450941_30 f :=
  opposed_iff _ _
example : probes check_cc5568450941_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.«江西省».Rev30

namespace LocalLaw.«江西省».Rev32

/- 原文 · 登记版本节选
第三十二条　国家工作人员、事业单位和各类企业职工接受……机构的证明，可按照下列规定休假，假期工资、奖金照发，福利待遇不变……(一)放置宫内节育器的，休假三日，七日内不安排重体力劳动……
-/
-- 列明职工凭医疗卫生机构证明休假期间工资奖金照发且福利不变，假期长度另核
def branch_cc5568450941_32 (eligibleEmployee coveredProcedure providerProof wages bonuses welfare : Bool) : Bool :=
  eligibleEmployee && (coveredProcedure && (providerProof && (wages && (bonuses && welfare))))

theorem rule_cc5568450941_32 (eligibleEmployee coveredProcedure providerProof wages bonuses welfare : Bool) :
    branch_cc5568450941_32 eligibleEmployee coveredProcedure providerProof wages bonuses welfare = true ↔
      eligibleEmployee = true ∧ (coveredProcedure = true ∧ (providerProof = true ∧ (wages = true ∧ (bonuses = true ∧ welfare = true)))) := by
  simp [branch_cc5568450941_32]
example : branch_cc5568450941_32 true true true true true true = true := by decide
example : branch_cc5568450941_32 false true true true true true = false := by decide
example : branch_cc5568450941_32 true false true true true true = false := by decide
example : branch_cc5568450941_32 true true false true true true = false := by decide
example : branch_cc5568450941_32 true true true false true true = false := by decide
example : branch_cc5568450941_32 true true true true false true = false := by decide
example : branch_cc5568450941_32 true true true true true false = false := by decide

end LocalLaw.«江西省».Rev32

namespace LocalLaw.«江西省».Rev33

/- 原文 · 登记版本节选
第三十三条　县级以上人民政府……教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担……
-/
-- 县级以上政府减轻家庭负担所列财政、教育、住房、就业支持
def branch_cc5568450941_33 (countyGovernment financial education housing employment : Bool) : Bool :=
  countyGovernment && (financial && (education && (housing && employment)))

theorem rule_cc5568450941_33 (countyGovernment financial education housing employment : Bool) :
    branch_cc5568450941_33 countyGovernment financial education housing employment = true ↔
      countyGovernment = true ∧ (financial = true ∧ (education = true ∧ (housing = true ∧ employment = true))) := by
  simp [branch_cc5568450941_33]
example : branch_cc5568450941_33 true true true true true = true := by decide
example : branch_cc5568450941_33 false true true true true = false := by decide
example : branch_cc5568450941_33 true false true true true = false := by decide
example : branch_cc5568450941_33 true true false true true = false := by decide
example : branch_cc5568450941_33 true true true false true = false := by decide
example : branch_cc5568450941_33 true true true true false = false := by decide

end LocalLaw.«江西省».Rev33

namespace LocalLaw.«江西省».Rev34

/- 原文 · 登记版本节选
第三十四条　县级以上人民政府应当根据……当地实际情况……综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系……
-/
-- 县级以上政府结合当地实际将照护纳入规划并推动普惠托育
def branch_cc5568450941_34 (countyGovernment localContext childcareInPlan inclusiveService : Bool) : Bool :=
  countyGovernment && (localContext && (childcareInPlan && inclusiveService))

theorem rule_cc5568450941_34 (countyGovernment localContext childcareInPlan inclusiveService : Bool) :
    branch_cc5568450941_34 countyGovernment localContext childcareInPlan inclusiveService = true ↔
      countyGovernment = true ∧ (localContext = true ∧ (childcareInPlan = true ∧ inclusiveService = true)) := by
  simp [branch_cc5568450941_34]
example : branch_cc5568450941_34 true true true true = true := by decide
example : branch_cc5568450941_34 false true true true = false := by decide
example : branch_cc5568450941_34 true false true true = false := by decide
example : branch_cc5568450941_34 true true false true = false := by decide
example : branch_cc5568450941_34 true true true false = false := by decide

end LocalLaw.«江西省».Rev34

namespace LocalLaw.«江西省».Rev35

/- 原文 · 登记版本节选
第三十五条　……服务设施及配套安全设施……不少于十个托位的标准……服务设施及配套安全设施……
-/
-- 居住区按标准配建照护及安全设施，新增托位比例另核
def branch_cc5568450941_35 (residentialArea standardChildcare safetyFacilities : Bool) : Bool :=
  residentialArea && (standardChildcare && safetyFacilities)

theorem rule_cc5568450941_35 (residentialArea standardChildcare safetyFacilities : Bool) :
    branch_cc5568450941_35 residentialArea standardChildcare safetyFacilities = true ↔
      residentialArea = true ∧ (standardChildcare = true ∧ safetyFacilities = true) := by
  simp [branch_cc5568450941_35]
example : branch_cc5568450941_35 true true true = true := by decide
example : branch_cc5568450941_35 false true true = false := by decide
example : branch_cc5568450941_35 true false true = false := by decide
example : branch_cc5568450941_35 true true false = false := by decide

end LocalLaw.«江西省».Rev35

namespace LocalLaw.«江西省».Rev36
open LocalLaw.CitedRequirements

/- 原文 · 登记版本节选
第三十六条　……农村居民中的独生子女父母或者生育两个女孩的父母，按照国家规定由人民政府发给奖励扶助金。……
-/
-- 仅核对节选中的单类引用要求核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_36 : Rule :=
  ⟨"农村居民中的独生子女父母或者生育两个女孩的父母，", "按照国家规定", .national, none, "由人民政府发给奖励扶助金"⟩
theorem rule_cc5568450941_36 (e : Evidence) :
    review check_cc5568450941_36 e = .conforms ↔ aligned check_cc5568450941_36 e :=
  aligned_iff check_cc5568450941_36 e
example : tests check_cc5568450941_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.«江西省».Rev36

namespace LocalLaw.«江西省».Rev37

/- 原文 · 登记版本节选
第三十七条　在国家提倡一对夫妻生育一个子女期间，只生育一个子女……患病住院的，其子女所在单位应当……的护理假。护理假期间……
-/
-- 独生子女政策期间只育一孩的夫妻因病住院，由子女单位每年给适当护理假
def branch_cc5568450941_37 (oneChildPeriod oneChildOnly illnessHospitalization childEmployer annualCareLeave : Bool) : Bool :=
  oneChildPeriod && (oneChildOnly && (illnessHospitalization && (childEmployer && annualCareLeave)))

theorem rule_cc5568450941_37 (oneChildPeriod oneChildOnly illnessHospitalization childEmployer annualCareLeave : Bool) :
    branch_cc5568450941_37 oneChildPeriod oneChildOnly illnessHospitalization childEmployer annualCareLeave = true ↔
      oneChildPeriod = true ∧ (oneChildOnly = true ∧ (illnessHospitalization = true ∧ (childEmployer = true ∧ annualCareLeave = true))) := by
  simp [branch_cc5568450941_37]
example : branch_cc5568450941_37 true true true true true = true := by decide
example : branch_cc5568450941_37 false true true true true = false := by decide
example : branch_cc5568450941_37 true false true true true = false := by decide
example : branch_cc5568450941_37 true true false true true = false := by decide
example : branch_cc5568450941_37 true true true false true = false := by decide
example : branch_cc5568450941_37 true true true true false = false := by decide

end LocalLaw.«江西省».Rev37

namespace LocalLaw.«江西省».Rev38

/- 原文 · 登记版本节选
第三十八条　在国家提倡一对夫妻生育一个子女期间，农村获得《独生子女父母光荣证》的夫妻和双女户家庭，享受下列优待……(一)优先列为重点扶持对象，在……(二)在劳务输出时优先推荐其家庭劳动力……
-/
-- 政策期间农村领证夫妻和农村双女户两类优待对象
def branch_cc5568450941_38 (policyPeriod rural certifiedCouple twoDaughterHousehold : Bool) : Bool :=
  policyPeriod && (rural && (certifiedCouple || twoDaughterHousehold))

theorem rule_cc5568450941_38 (policyPeriod rural certifiedCouple twoDaughterHousehold : Bool) :
    branch_cc5568450941_38 policyPeriod rural certifiedCouple twoDaughterHousehold = true ↔
      policyPeriod = true ∧ (rural = true ∧ (certifiedCouple = true ∨ twoDaughterHousehold = true)) := by
  simp [branch_cc5568450941_38]
example : branch_cc5568450941_38 true true false true = true := by decide
example : branch_cc5568450941_38 false true false true = false := by decide
example : branch_cc5568450941_38 true false false true = false := by decide
example : branch_cc5568450941_38 true true true false = true := by decide
example : branch_cc5568450941_38 true true false false = false := by decide

end LocalLaw.«江西省».Rev38

namespace LocalLaw.«江西省».Rev39
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第三十九条　提倡和鼓励男方到农村的女方家庭结婚落户，女方所在地应当准予落户。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_39 : Rule :=
  ⟨"提倡和鼓励男方到农村的女方家庭结婚落户，女方所在地", .subject, "应当准予落户"⟩
theorem rule_cc5568450941_39 (e : Evidence) :
    review check_cc5568450941_39 e = .supports ↔ e.scope check_cc5568450941_39.lead = .yes ∧
      e.subject check_cc5568450941_39.lead = .yes ∧ frameMatches check_cc5568450941_39 e = .yes ∧ e.excepted = .no ∧
      found check_cc5568450941_39 e true = true ∧ found check_cc5568450941_39 e false = false :=
  support_iff check_cc5568450941_39 e
example : tests check_cc5568450941_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«江西省».Rev39

namespace LocalLaw.«江西省».Rev40

/- 原文 · 登记版本节选
第四十条　……社会福利、社会救助等……社会保障制度，促进人口与计划生育工作……独女户、二女绝育户解决生活困难……
-/
-- 农村独女户、二女绝育户生活困难的社会救助分支
def branch_cc5568450941_40 (rural onlyDaughter twoDaughtersSterilized socialAssistance : Bool) : Bool :=
  rural && ((onlyDaughter || twoDaughtersSterilized) && socialAssistance)

theorem rule_cc5568450941_40 (rural onlyDaughter twoDaughtersSterilized socialAssistance : Bool) :
    branch_cc5568450941_40 rural onlyDaughter twoDaughtersSterilized socialAssistance = true ↔
      rural = true ∧ ((onlyDaughter = true ∨ twoDaughtersSterilized = true) ∧ socialAssistance = true) := by
  simp [branch_cc5568450941_40]
example : branch_cc5568450941_40 true false true true = true := by decide
example : branch_cc5568450941_40 false false true true = false := by decide
example : branch_cc5568450941_40 true true false true = true := by decide
example : branch_cc5568450941_40 true false false true = false := by decide
example : branch_cc5568450941_40 true false true false = false := by decide

end LocalLaw.«江西省».Rev40

namespace LocalLaw.«江西省».Rev41

/- 原文 · 登记版本节选
第四十一条　在国家提倡一对夫妻生育一个子女期间，获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡，其父母不再生育或者收养子女的，应当按照国家和省有关规定获得扶助……
-/
-- 政策期间领证夫妻的独生子女发生意外伤残或死亡后，父母不再生育收养的扶助资格
def branch_cc5568450941_41 (policyCertificate accidentalDisability death noFurtherBirth noAdoption : Bool) : Bool :=
  policyCertificate && ((accidentalDisability || death) && (noFurtherBirth && noAdoption))

theorem rule_cc5568450941_41 (policyCertificate accidentalDisability death noFurtherBirth noAdoption : Bool) :
    branch_cc5568450941_41 policyCertificate accidentalDisability death noFurtherBirth noAdoption = true ↔
      policyCertificate = true ∧ ((accidentalDisability = true ∨ death = true) ∧ (noFurtherBirth = true ∧ noAdoption = true)) := by
  simp [branch_cc5568450941_41]
example : branch_cc5568450941_41 true false true true true = true := by decide
example : branch_cc5568450941_41 false false true true true = false := by decide
example : branch_cc5568450941_41 true true false true true = true := by decide
example : branch_cc5568450941_41 true false false true true = false := by decide
example : branch_cc5568450941_41 true false true false true = false := by decide
example : branch_cc5568450941_41 true false true true false = false := by decide

end LocalLaw.«江西省».Rev41

namespace LocalLaw.«江西省».Rev42
open LocalLaw.AssignedOffices

/- 原文 · 登记版本节选
第四十二条　对模范实行计划生育单位和人口与计划生育工作成绩显著的单位和个人，应当给予表彰、奖励，具体办法由省人民政府另行制定。……
-/
-- 仅核对节选中的明示承办与办理环节。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_42 : Rule :=
  ⟨"对模范实行计划生育单位和人口与计划生育工作成绩显著的单位和个人，应当给予表彰、奖励，具体办法", false, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_cc5568450941_42 (e : Evidence) :
    review check_cc5568450941_42 e = .matched ↔ confirmed check_cc5568450941_42 e :=
  matched_iff check_cc5568450941_42 e
example : tests check_cc5568450941_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.«江西省».Rev42

namespace LocalLaw.«江西省».Rev43
open LocalLaw.Authorizations

/- 原文 · 登记版本节选
第四十三条　县级以上人民政府可以设立人口与计划生育奖励专项经费，用于对实行计划生育公民的奖励和社会保障。……
-/
-- 仅核对节选中的许可条件与完整事项。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_43 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "设立人口与计划生育奖励专项经费，用于对实行计划生育公民的奖励和社会保障"⟩
theorem rule_cc5568450941_43 (e : Evidence) :
    review check_cc5568450941_43 e = .allowed ↔ established check_cc5568450941_43 e :=
  established_iff check_cc5568450941_43 e
example : tests check_cc5568450941_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.«江西省».Rev43

namespace LocalLaw.«江西省».Rev44
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第四十四条　……一万元以上三万元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_cc5568450941_44 := inBand 1000000 3000000
theorem rule_cc5568450941_44 (fen : Nat) :
    check_cc5568450941_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cc5568450941_44 999999, check_cc5568450941_44 1000000, check_cc5568450941_44 3000000, check_cc5568450941_44 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«江西省».Rev44

namespace LocalLaw.«江西省».Rev45
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第四十五条　……一万元以上两万元以下罚款……
-/
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_cc5568450941_45 := inBand 1000000 2000000
theorem rule_cc5568450941_45 (fen : Nat) :
    check_cc5568450941_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_cc5568450941_45 999999, check_cc5568450941_45 1000000, check_cc5568450941_45 2000000, check_cc5568450941_45 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.«江西省».Rev45

namespace LocalLaw.«江西省».Rev46
open LocalLaw.Limits

/- 原文 · 登记版本节选
第四十六条　……两倍以上五倍以下罚款……
-/
-- 仅核对节选中的倍数罚款。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_46 := scaledBand 2 5
theorem rule_cc5568450941_46 (base paid : Nat) :
    check_cc5568450941_46 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_cc5568450941_46 101 201, check_cc5568450941_46 101 202, check_cc5568450941_46 101 505, check_cc5568450941_46 101 506, check_cc5568450941_46 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.«江西省».Rev46

namespace LocalLaw.«江西省».Rev47

/- 原文 · 登记版本节选
第四十七条　违反本条例规定，不履行协助计划生育管理义务的部门或者单位，由人民政府责令改正，并予以通报批评……对直接负责的主管人员和其他直接责任人员依法给予处分……
-/
-- 部门或单位未履行协助义务时由政府责改并通报批评
def branch_cc5568450941_47 (department unit assistanceBreach ordersCorrection publicCriticism : Bool) : Bool :=
  (department || unit) && (assistanceBreach && (ordersCorrection && publicCriticism))

theorem rule_cc5568450941_47 (department unit assistanceBreach ordersCorrection publicCriticism : Bool) :
    branch_cc5568450941_47 department unit assistanceBreach ordersCorrection publicCriticism = true ↔
      (department = true ∨ unit = true) ∧ (assistanceBreach = true ∧ (ordersCorrection = true ∧ publicCriticism = true)) := by
  simp [branch_cc5568450941_47]
example : branch_cc5568450941_47 true false true true true = true := by decide
example : branch_cc5568450941_47 false false true true true = false := by decide
example : branch_cc5568450941_47 false true true true true = true := by decide
example : branch_cc5568450941_47 false true false true true = false := by decide
example : branch_cc5568450941_47 false true true false true = false := by decide
example : branch_cc5568450941_47 false true true true false = false := by decide

end LocalLaw.«江西省».Rev47

namespace LocalLaw.«江西省».Rev48

/- 原文 · 登记版本节选
第四十八条　经依法鉴定因施行计划生育手术造成身体伤害系施行手术单位过错所致，受术者的治疗费由施行手术的单位承担，施行手术的单位还应当依法承担相应的民事责任……构成医疗事故的，按照国家有关医疗事故处理的规定执行……
-/
-- 经依法鉴定伤害因施术单位过错造成时该单位承担治疗费，其他责任另核
def branch_cc5568450941_48 (lawfulAssessment proceduralInjury providerFault providerPays : Bool) : Bool :=
  lawfulAssessment && (proceduralInjury && (providerFault && providerPays))

theorem rule_cc5568450941_48 (lawfulAssessment proceduralInjury providerFault providerPays : Bool) :
    branch_cc5568450941_48 lawfulAssessment proceduralInjury providerFault providerPays = true ↔
      lawfulAssessment = true ∧ (proceduralInjury = true ∧ (providerFault = true ∧ providerPays = true)) := by
  simp [branch_cc5568450941_48]
example : branch_cc5568450941_48 true true true true = true := by decide
example : branch_cc5568450941_48 false true true true = false := by decide
example : branch_cc5568450941_48 true false true true = false := by decide
example : branch_cc5568450941_48 true true false true = false := by decide
example : branch_cc5568450941_48 true true true false = false := by decide

end LocalLaw.«江西省».Rev48

namespace LocalLaw.«江西省».Rev49

/- 原文 · 登记版本节选
第四十九条　计划生育工作人员有下列情形之一的，由其所在单位或者上级主管……有违法所得的，没收违法所得:……对举报人口与计划生育工作中弄虚作假、徇私舞弊等行为的……
-/
-- 工作人员有列明情形且有违法所得时没收所得，处分另核
def branch_cc5568450941_49 (planningStaff listedMisconduct illegalProceeds confiscation : Bool) : Bool :=
  planningStaff && (listedMisconduct && (illegalProceeds && confiscation))

theorem rule_cc5568450941_49 (planningStaff listedMisconduct illegalProceeds confiscation : Bool) :
    branch_cc5568450941_49 planningStaff listedMisconduct illegalProceeds confiscation = true ↔
      planningStaff = true ∧ (listedMisconduct = true ∧ (illegalProceeds = true ∧ confiscation = true)) := by
  simp [branch_cc5568450941_49]
example : branch_cc5568450941_49 true true true true = true := by decide
example : branch_cc5568450941_49 false true true true = false := by decide
example : branch_cc5568450941_49 true false true true = false := by decide
example : branch_cc5568450941_49 true true false true = false := by decide
example : branch_cc5568450941_49 true true true false = false := by decide

end LocalLaw.«江西省».Rev49

namespace LocalLaw.«江西省».Rev50
open LocalLaw.ConsequenceChecks

/- 原文 · 登记版本节选
第五十条　违反本条例规定构成犯罪的，依法追究刑事责任。
-/
-- 仅核对节选中的追责前提及认定核对。适用前提、是否属于例外及其他款项另核。
def check_cc5568450941_50 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cc5568450941_50 (e : Evidence) :
    inspectCase check_cc5568450941_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc5568450941_50.situation = .yes ∧ e.responseScope check_cc5568450941_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc5568450941_50.branch e = .yes ∧
    e.record check_cc5568450941_50.branch check_cc5568450941_50.response = .yes :=
  documented_iff check_cc5568450941_50 e
example : tests check_cc5568450941_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.«江西省».Rev50

namespace LocalLaw.«江西省».Rev51
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第五十一条　本条例自2009年5月1日起施行。
-/
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_cc5568450941_51 := reached 20090501
theorem rule_cc5568450941_51 (d : Nat) (h : check_cc5568450941_51 d) (later : Nat) (le : d ≤ later) :
    check_cc5568450941_51 later := reached_later h le
example : ¬ check_cc5568450941_51 20090430 ∧ check_cc5568450941_51 20090501 := by
  unfold check_cc5568450941_51 reached
  decide

end LocalLaw.«江西省».Rev51
