import Std

/- 《北京市安全生产条例》
国家库镜像公布日 2022-05-25，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市安全生产条例»

/- 原文 · 第五十八条
第五十八条　生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未按照本条例第十九条或者第二十条规定，设置安全生产管理机构或者配备安全生产管理人员的；
（二）未按照本条例第二十二条规定，对从业人员进行安全生产教育和培训的。
-/

/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount58 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 9999999, amount58 1 10000000, amount58 1 20000000, amount58 1 20000001) =
    (false, true, true, false) := by decide
example : (amount58 2 1999999, amount58 2 2000000, amount58 2 5000000, amount58 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　生产经营单位违反本条例第三十六条第二款规定，未投保安全生产责任保险的，责令限期改正，处五万元以上十万元以下的罚款；逾期未改正的，处十万元以上二十万元以下的罚款。
-/

/-- 1 号「五万元以上十万元以下的罚款」、2 号「十万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount59 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 4999999, amount59 1 5000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide
example : (amount59 2 9999999, amount59 2 10000000, amount59 2 20000000, amount59 2 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十条
第六十条　生产经营单位违反本条例第三十七条第一款规定，未履行告知义务的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
-/

/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount60 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 9999999, amount60 1 10000000, amount60 1 20000000, amount60 1 20000001) =
    (false, true, true, false) := by decide
example : (amount60 2 1999999, amount60 2 2000000, amount60 2 5000000, amount60 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十二条
第六十二条　生产经营单位违反本条例第四十七条第二款规定，未执行本市危险化学品禁止、限制、控制措施的，责令改正；拒不改正的，处二万元以上十万元以下的罚款。
-/

/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 1999999, amount62 1 2000000, amount62 1 10000000, amount62 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市安全生产条例»


/- 《北京市安全生产条例》
北京市人民代表大会常务委员会 · 索引公布日 2022-05-25，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
-/

namespace LocalLaw.«北京市».«本级».«北京市安全生产条例».Extra16

/- 原文
第十六条　生产经营单位设置的专职安全生产分管负责人或者安全总监协助主要负责人履行安全生产管理职责。
-/

/- 安全管理辅助责任。专职安全生产分管负责人或安全总监应协助主要负责人履行安全生产管理职责 -/
def designatedSafetyLeadAssistance (productionOrBusinessUnit fullTimeSafetySupervisor safetyDirector assistsPrincipalOfficer : Bool) : Bool :=
  productionOrBusinessUnit && (fullTimeSafetySupervisor || safetyDirector) && assistsPrincipalOfficer

theorem designatedSafetyLeadAssistanceBoundary :
    designatedSafetyLeadAssistance true true true true = true ∧ designatedSafetyLeadAssistance true true true false = false := by decide

example : designatedSafetyLeadAssistance true true true true = true := by decide
example : designatedSafetyLeadAssistance true true true false = false := by decide

/- 原文
第二十八条　生产经营单位进行爆破、吊装、动火、临时用电以及国家规定的其他危险作业，应当严格遵守安全生产法关于危险作业管理的规定，以及有关操作规程和安全措施。
-/

/- 危险作业的法定管理义务。生产经营单位开展法定危险作业时遵守安全生产法危险作业管理规定和相关合规要求 -/
def hazardousWorkStatutoryCompliance (productionOrBusinessUnit listedHazardousWork followsStatutoryHazardousWorkManagement : Bool) : Bool :=
  productionOrBusinessUnit && listedHazardousWork && followsStatutoryHazardousWorkManagement

theorem hazardousWorkStatutoryComplianceBoundary :
    hazardousWorkStatutoryCompliance true true true = true ∧ hazardousWorkStatutoryCompliance true true false = false := by decide

example : hazardousWorkStatutoryCompliance true true true = true := by decide
example : hazardousWorkStatutoryCompliance true true false = false := by decide

/- 原文
第四十六条　本市鼓励对危险化学品实行专门储存、统一配送、集中销售，推动危险化学品集中管理体系建设，加强教育、卫生、体育、科技等行业领域危险化学品使用安全管理，鼓励生产经营单位通过本市危险化学品信息平台开展危险化学品交易活动，实现危险化学品全过程可追溯。
-/

/- 行业安全治理与交易可追溯的行政政策。鼓励集中管理及通过市信息平台开展交易以实现可追溯 -/
def hazardousChemicalTraceabilityPolicy (coveredChemicalManagement centralizedAdministration municipalTransactionPlatform traceability : Bool) : Bool :=
  coveredChemicalManagement && (centralizedAdministration || (municipalTransactionPlatform && traceability))

theorem hazardousChemicalTraceabilityPolicyBoundary :
    hazardousChemicalTraceabilityPolicy true true true true = true ∧ hazardousChemicalTraceabilityPolicy false true true true = false := by decide

example : hazardousChemicalTraceabilityPolicy true true true true = true := by decide
example : hazardousChemicalTraceabilityPolicy false true true true = false := by decide

/- 原文
第六十四条　对未履行安全生产主体责任的生产经营单位，除依法实施行政处罚外，负有安全生产监督管理职责的部门可以对生产经营单位的主要负责人进行约谈。
-/

/- 未履行主体责任时约谈权限。生产经营单位未履行安全生产主体责任，有安全监管职责部门可约谈其主要负责人 -/
def productionSafetyAccountabilityInterview (competentSafetyAuthority productionOrBusinessUnit fulfilledPrimarySafetyDuty principalOfficer : Bool) : Bool :=
  competentSafetyAuthority && productionOrBusinessUnit && !fulfilledPrimarySafetyDuty && principalOfficer

theorem productionSafetyAccountabilityInterviewBoundary :
    productionSafetyAccountabilityInterview true true false true = true ∧ productionSafetyAccountabilityInterview true true true true = false := by decide

example : productionSafetyAccountabilityInterview true true false true = true := by decide
example : productionSafetyAccountabilityInterview true true true true = false := by decide

/- 原文
第六十五条　本条例所称的小型、微型企业，按照国家有关中小企业划型标准执行。
-/

/- 小微企业划型准据。本条例所称小型微型企业按国家中小企业划型标准执行 -/
def nationalSmallMicroEnterpriseStandard (enterpriseClassification smallEnterprise microEnterprise nationalClassificationStandard : Bool) : Bool :=
  enterpriseClassification && (smallEnterprise || microEnterprise) && nationalClassificationStandard

theorem nationalSmallMicroEnterpriseStandardBoundary :
    nationalSmallMicroEnterpriseStandard true true true true = true ∧ nationalSmallMicroEnterpriseStandard true true true false = false := by decide

example : nationalSmallMicroEnterpriseStandard true true true true = true := by decide
example : nationalSmallMicroEnterpriseStandard true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市安全生产条例».Extra16
