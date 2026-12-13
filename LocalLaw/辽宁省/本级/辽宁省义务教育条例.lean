import Std

/- 《辽宁省义务教育条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612800402f418b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省义务教育条例»

/- 原文
第二十九条　任何组织和个人不得违反国家教育行政部门规定的审批程序，擅自要求学校开设地方课程和专题教育课，不得组织学生购买未列入地方课程和专题教育课的有关书籍和资料。
-/

/- 学校课程审批及学生资料采购。要求开设地方课程或专题教育课须遵守审批程序，组织学生购买相关书籍资料须以列入课程为前提。 -/
def curriculumProhibition (requestsCourse followsProcedure organizesPurchase listedMaterial : Bool) : Bool :=
  (requestsCourse && !followsProcedure) || (organizesPurchase && !listedMaterial)

theorem unapprovedRequestAndUnlistedPurchaseProhibited (listed : Bool) :
    curriculumProhibition true false true listed = true := by
  rfl

example : curriculumProhibition false false true false = true := by decide
example : curriculumProhibition true true true true = false := by decide

/- 原文
第三十六条　省、市、县人民政府设立义务教育均衡发展专项资金，主要用于支持农村学校改善办学条件和城市薄弱学校改造。
依法征收的城市教育费附加和地方教育费，应当主要用于改善义务教育阶段办学条件。
-/

/- 政府专项资金及教育费安排。省市县政府设立专项资金，主要支持农村学校改善和城市薄弱学校改造。依法征收的两类教育费主要用于改善义务教育阶段办学条件。 -/
def fundingArrangement (fundEstablished targetsDesignatedSchools feesLawfullyCollected feesImproveCompulsorySchools : Bool) : Prop :=
  fundEstablished = true ∧ targetsDesignatedSchools = true ∧
    (feesLawfullyCollected = true → feesImproveCompulsorySchools = true)

theorem lawfulEducationFeesImproveCompulsorySchoolConditions
    {fund targets collected improves : Bool}
    (arrangement : fundingArrangement fund targets collected improves)
    (lawful : collected = true) : improves = true :=
  arrangement.2.2 lawful

example : fundingArrangement true true true true := by
  unfold fundingArrangement
  decide
example : ¬ fundingArrangement true true true false := by
  unfold fundingArrangement
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省义务教育条例»
