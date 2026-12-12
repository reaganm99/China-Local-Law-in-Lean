import Std

/- 《宁夏回族自治区土地管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-11-04，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区土地管理条例»

/- 原文
第八条　经依法批准的国土空间规划应当严格执行，任何组织和个人不得擅自修改。因国家重大战略调整、重大项目建设或者行政区划调整等确需修改规划的，经原规划审批机关同意后，按照法定程序进行修改。
-/

/- 经依法批准的国土空间规划的修改。确需修改经依法批准的国土空间规划时，应先经原规划审批机关同意，再按法定程序修改。 -/
def article8AmendmentConditions (necessary priorOriginalConsent statutoryProcedure : Bool) : Bool :=
  necessary && priorOriginalConsent && statutoryProcedure

theorem amendment_requires_original_authority_consent (necessary statutoryProcedure : Bool) :
    article8AmendmentConditions necessary false statutoryProcedure = false := by
  simp [article8AmendmentConditions]

example : article8AmendmentConditions true true true = true := by decide
example : article8AmendmentConditions true true false = false := by decide

/- 原文
第三十七条　因公共利益需要依法对农民集体所有土地实施征收的，实施征收的人民政府应当发布拟征收土地预公告。
征收土地预公告应当包括征收范围、征收目的、开展土地现状调查以及相关工作安排等内容。征收土地预公告应当采用有利于社会公众知晓的方式，在拟征收土地所在的乡（镇）和村、村民小组范围内发布，预公告时间不少于十个工作日。
预公告发布后，任何单位和个人不得在拟征地范围内抢栽抢建。违反规定的，对抢栽抢建的部分不予补偿。
-/

/- 集体土地征收预公告的期限、发布与内容。征收预公告应列明征收范围、目的、调查和相关安排，以便公众知晓的方式在相关乡镇、村、村民小组范围发布，且不少于十个工作日。 -/
def article37NoticeRequirements (workingDays : Nat)
    (hasRequiredContent publicAccessible township village villagersGroup : Bool) : Prop :=
  10 ≤ workingDays ∧ hasRequiredContent = true ∧ publicAccessible = true ∧
    township = true ∧ village = true ∧ villagersGroup = true

theorem notice_has_minimum_duration (days : Nat) (content access township village group : Bool)
    (h : article37NoticeRequirements days content access township village group) : 10 ≤ days :=
  h.1

example : article37NoticeRequirements 10 true true true true true := by
  unfold article37NoticeRequirements
  decide
example : ¬ article37NoticeRequirements 9 true true true true true := by
  unfold article37NoticeRequirements
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区土地管理条例»
