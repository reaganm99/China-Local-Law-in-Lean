import Std

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2010-12-03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国残疾人保障法》办法»

/- 原文
第十九条　各级人民政府应当加强特殊教育师资力量培训和特殊教育信息化建设，推进特殊教育课程改革和创新，提高特殊教育的质量和水平。
师范院校应当有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资。
特殊教育教师和经考试合格后从事残疾人手语翻译的残疾人工作者，享受特殊教育津贴。从事特殊教育满十五年并在特殊教育岗位退休的，其特殊教育津贴继续保留。
-/

/- 退休后保留特殊教育津贴。从事特殊教育满十五年且在特殊教育岗位退休的，继续保留特殊教育津贴。 -/
def retainsSpecialEducationAllowance (years : Nat) (retiredInSpecialEducationPost : Bool) : Prop :=
  15 ≤ years ∧ retiredInSpecialEducationPost = true

theorem allowanceRetentionRequiresBothConditions (years : Nat) (post : Bool)
    (h : retainsSpecialEducationAllowance years post) : 15 ≤ years ∧ post = true := by
  exact h

example : retainsSpecialEducationAllowance 15 true := by
  unfold retainsSpecialEducationAllowance
  decide
example : ¬ retainsSpecialEducationAllowance 14 true := by
  unfold retainsSpecialEducationAllowance
  decide
example : ¬ retainsSpecialEducationAllowance 20 false := by
  unfold retainsSpecialEducationAllowance
  decide

/- 原文
第二十二条　用人单位应当按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业，安置残疾人未达到比例的应当缴纳残疾人就业保障金。具体实施办法由自治区人民政府制定。
-/

/- 用人单位残疾人就业比例。安置残疾人就业低于在职职工总数百分之一点五的单位应缴纳残疾人就业保障金。 -/
def employmentFundDue (employees placed : Nat) : Prop :=
  200 * placed < 3 * employees

theorem employmentFundNotDueAtQuota (employees placed : Nat)
    (h : 200 * placed = 3 * employees) : ¬ employmentFundDue employees placed := by
  unfold employmentFundDue
  rw [h]
  exact Nat.lt_irrefl _

example : employmentFundDue 200 2 := by unfold employmentFundDue; decide
example : ¬ employmentFundDue 200 3 := by unfold employmentFundDue; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国残疾人保障法》办法»
