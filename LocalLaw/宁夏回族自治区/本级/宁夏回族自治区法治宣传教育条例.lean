import Std

/- 《宁夏回族自治区法治宣传教育条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法治宣传教育条例»

/- 原文
第十三条　国家机关、社会团体、企业事业单位和其他组织应当建立健全法治宣传教育工作机构，落实‘谁执法谁普法、谁管理谁普法、谁服务谁普法’的普法责任制，结合执法管理和服务工作进行法治宣传教育，并面向社会开展普法。
国家机关应当制定普法责任清单，明确宣传的法律法规、预期目标、措施方法、责任人员等内容。普法责任清单应当向社会公布，受社会监督。
-/

/- 国家机关普法责任清单。清单应明确法律法规、预期目标、措施方法、责任人员，并向社会公布、受社会监督。 -/
def publicityListCompliant
    (laws goals methods responsibleStaff published publicOversight : Bool) : Prop :=
  laws = true ∧ goals = true ∧ methods = true ∧ responsibleStaff = true ∧
    published = true ∧ publicOversight = true

theorem publicityListRequirements
    (laws goals methods responsibleStaff published publicOversight : Bool)
    (h : publicityListCompliant laws goals methods responsibleStaff published publicOversight) :
    responsibleStaff = true ∧ published = true :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

example : publicityListCompliant true true true true true true := by
  unfold publicityListCompliant
  decide

example : ¬ publicityListCompliant true true true true false true := by
  unfold publicityListCompliant
  decide

/- 原文
第二十四条　行政执法人员应当经法律知识考试或者考核合格后，方可授予执法资格；考试、考核由有关主管部门组织实施。
-/

/- 行政执法人员执法资格授予。授予资格前须通过主管部门组织的法律知识考试或考核。 -/
def grantCompliesWithLegalKnowledgeRule
    (granted passedExam passedAssessment : Bool) : Prop :=
  granted = true → passedExam = true ∨ passedAssessment = true

theorem noGrantWithoutPassing (granted : Bool)
    (h : grantCompliesWithLegalKnowledgeRule granted false false) :
    granted = false := by
  cases granted <;> simp_all [grantCompliesWithLegalKnowledgeRule]

example : grantCompliesWithLegalKnowledgeRule true false true := by
  unfold grantCompliesWithLegalKnowledgeRule
  decide

example : ¬ grantCompliesWithLegalKnowledgeRule true false false := by
  unfold grantCompliesWithLegalKnowledgeRule
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法治宣传教育条例»
