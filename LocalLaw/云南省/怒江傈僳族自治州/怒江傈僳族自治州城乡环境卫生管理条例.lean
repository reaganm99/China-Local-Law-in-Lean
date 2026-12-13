import Std

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
怒江傈僳族自治州人民代表大会常务委员会 · 索引公布日 2019-10-31，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州城乡环境卫生管理条例»

/- 原文
第二十八条　违反本条例第十三条第一款规定的，由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，并可以处5000元以上3万元以下罚款；违反第二款规定的，处5000元以上5万元以下罚款。
-/

/- 第二十八条。区分第十三条第一款服务义务与第二款沿途丢弃遗撒禁止义务，建模各自罚款是否必处及其区间 -/
inductive Art28Violation where
  | serviceDuties
  | dumpingInTransit

def art28FineAllowed (violation : Art28Violation) (fineYuan : Option Nat) : Bool :=
  match violation, fineYuan with
  | .serviceDuties, none => true
  | .serviceDuties, some amount => decide (5000 ≤ amount ∧ amount ≤ 30000)
  | .dumpingInTransit, none => false
  | .dumpingInTransit, some amount => decide (5000 ≤ amount ∧ amount ≤ 50000)

theorem art28_optional_and_mandatory_fine :
    art28FineAllowed .serviceDuties (some 30000) = true ∧
    art28FineAllowed .dumpingInTransit (some 30000) = true ∧
    art28FineAllowed .serviceDuties none = true ∧
    art28FineAllowed .dumpingInTransit none = false := by decide

example : art28FineAllowed .dumpingInTransit (some 50000) = true := by decide
example : art28FineAllowed .serviceDuties (some 50000) = false := by decide

/- 原文
第三十一条　违反本条例第十七条规定的，由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，并处1万元以上10万元以下罚款；拒不改正的，责令停工整治。
-/

/- 第三十一条。违反第十七条时须责令限期改正并处一万元以上十万元以下罚款，拒不改正时还须责令停工整治 -/
def art31MeasuresMet (orderedTimelyCorrection refusedCorrection orderedWorkStoppage : Bool)
    (fineYuan : Nat) : Bool :=
  orderedTimelyCorrection && decide (10000 ≤ fineYuan ∧ fineYuan ≤ 100000) &&
    (!refusedCorrection || orderedWorkStoppage)

theorem art31_refusal_requires_stop_order (orderedTimelyCorrection : Bool) (fineYuan : Nat) :
    art31MeasuresMet orderedTimelyCorrection true false fineYuan = false := by
  simp [art31MeasuresMet]

example : art31MeasuresMet true true true 10000 = true := by decide
example : art31MeasuresMet true true false 10000 = false := by decide
example : art31MeasuresMet true false false 100001 = false := by decide

end LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州城乡环境卫生管理条例»


/- 《怒江傈僳族自治州城乡环境卫生管理条例》
怒江傈僳族自治州人民代表大会常务委员会 · 索引公布日 2019-10-31，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州城乡环境卫生管理条例».Extra3

/- 原文
第三条　城乡环境卫生管理工作坚持统一领导、分级负责、部门配合、属地管理、公众参与、社会监督的原则。
-/

/- 全文。城乡环境卫生管理同时贯彻统一领导、分级负责、部门配合、属地管理、公众参与及社会监督。 -/
def sanitationGovernance3 (unifiedLeadership levelResponsibility departmentalCooperation territorialManagement publicParticipation publicOversight : Bool) : Bool := unifiedLeadership && levelResponsibility && departmentalCooperation && territorialManagement && publicParticipation && publicOversight
theorem sanitationGovernance3Positive : sanitationGovernance3 true true true true true true = true := rfl
example : sanitationGovernance3 true true true true true true = true := rfl
example : sanitationGovernance3 true true true true true false = false := rfl

end LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州城乡环境卫生管理条例».Extra3
