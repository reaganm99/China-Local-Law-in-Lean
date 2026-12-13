import Std

/- 《北京市种子条例》
国家库镜像公布日 2022-01-10，施行日 2022-04-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市种子条例»

/- 原文 · 第五十一条
第五十一条　违反本条例第十二条第二款规定，未经批准擅自采集或者采伐列入市级目录的天然种质资源的，由农业农村或者园林绿化部门责令停止违法行为，没收种质资源和违法所得，处三千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
-/

/-- 1 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 299999, amount51 1 300000, amount51 1 3000000, amount51 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十三条
第五十三条　违反本条例第三十四条第一款规定，利用互联网等信息网络经营种子的种子经营者未在首页显著位置持续公示种子生产经营许可证或者备案信息的，由市场监督管理部门责令限期改正，可以处两千元以上一万元以下罚款；电子商务平台经营者对平台内种子经营者未依法采取必要措施的，由市场监督管理部门责令限期改正，可以处二万元以上十万元以下罚款。
违反本条例第三十四条第二款规定，电子商务平台经营者未核验、登记平台内种子经营者有关信息或者未建立经营者档案的，由市场监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下罚款。
-/

/-- 1 号「两千元以上一万元以下罚款」、2 号「二万元以上十万元以下罚款」、3 号「二万元以上十万元以下罚款」、4 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount53 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount53 3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount53 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 199999, amount53 1 200000, amount53 1 1000000, amount53 1 1000001) =
    (false, true, true, false) := by decide
example : (amount53 2 1999999, amount53 2 2000000, amount53 2 10000000, amount53 2 10000001) =
    (false, true, true, false) := by decide
example : (amount53 3 1999999, amount53 3 2000000, amount53 3 10000000, amount53 3 10000001) =
    (false, true, true, false) := by decide
example : (amount53 4 9999999, amount53 4 10000000, amount53 4 50000000, amount53 4 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市种子条例»


/- 《北京市种子条例》
北京市人民代表大会 · 索引公布日 2022-01-10，施行日 2022-04-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
-/

namespace LocalLaw.«北京市».«本级».«北京市种子条例».Extra18

/- 原文
第十八条　育种创新应当围绕提高自主创新能力，坚持市场导向、企业主体、产学研用结合。
-/

/- 育种创新组织原则。提高自主创新能力，坚持市场导向、企业主体和产学研用结合 -/
def breedingInnovationPolicyFramework (independentInnovation marketOrientation enterprisePrimary crossSectorCollaboration : Bool) : Bool :=
  independentInnovation && marketOrientation && enterprisePrimary && crossSectorCollaboration

theorem breedingInnovationPolicyFrameworkBoundary :
    breedingInnovationPolicyFramework true true true true = true ∧ breedingInnovationPolicyFramework true true true false = false := by decide

example : breedingInnovationPolicyFramework true true true true = true := by decide
example : breedingInnovationPolicyFramework true true true false = false := by decide

/- 原文
第二十条　支持科研机构、高等院校重点开展育种的基础性、前沿性研究和应用技术研究以及生物育种技术研究，支持常规农作物、林木育种等研究，提高育种基础创新能力。
-/

/- 科研机构和高校的研究支持政策。支持科研机构高校开展所列农业林木育种研究 -/
def publicBreedingResearchSupport (researchInstitute university basicResearch frontierResearch appliedResearch conventionalCropOrTreeResearch : Bool) : Bool :=
  (researchInstitute || university) && (basicResearch || frontierResearch || appliedResearch || conventionalCropOrTreeResearch)

theorem publicBreedingResearchSupportBoundary :
    publicBreedingResearchSupport true true true true true true = true ∧ publicBreedingResearchSupport false false true true true true = false := by decide

example : publicBreedingResearchSupport true true true true true true = true := by decide
example : publicBreedingResearchSupport false false true true true true = false := by decide

/- 原文
第二十一条　支持种子企业通过组建创新联盟、产学研用创新联合体和共设研发基金、共建实验室等方式，与科研机构、高等院校在育种关键共性技术创新、优异基因挖掘、新种质创制、新品种培育等方面开展创新合作。
-/

/- 种子企业和科研机构高校协作。支持种企通过创新组织、研发基金和实验室等与科研机构、高校协作 -/
def seedResearchCollaborationSupport (seedEnterprise researchInstitute university alliance jointOrganization sharedResearchFund sharedLaboratory : Bool) : Bool :=
  seedEnterprise && (researchInstitute || university) && (alliance || jointOrganization || sharedResearchFund || sharedLaboratory)

theorem seedResearchCollaborationSupportBoundary :
    seedResearchCollaborationSupport true true true true true true true = true ∧ seedResearchCollaborationSupport false true true true true true true = false := by decide

example : seedResearchCollaborationSupport true true true true true true true = true := by decide
example : seedResearchCollaborationSupport false true true true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市种子条例».Extra18
