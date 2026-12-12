import Std

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区历史文化名城街区和历史建筑保护条例»

/- 原文
第二十条　历史建筑的所有权人或者使用人，应当合理利用历史建筑，不得损毁历史建筑或者擅自改变历史建筑的造型、高度、体量、色调，实施清洁、维修活动必须保持其原貌。
对历史建筑进行维修、装修，应当制定设计、施工方案，报城市、县人民政府住房城乡建设主管部门审查同意后，方可实施。
因禁止拆除、改扩建历史建筑，直接影响产权所有人利益的，城市、县人民政府应对产权所有人另行安置，原历史建筑由城市、县人民政府作价收回，归国家所有。
-/

/- 历史建筑维修、装修。设计方案、施工方案及城市或县人民政府住房城乡建设主管部门审查同意均须具备 -/
def RepairPrerequisites (design construction housingApproval : Bool) : Bool :=
  design && construction && housingApproval

theorem repairRequiresDesign (construction housingApproval : Bool) :
    RepairPrerequisites false construction housingApproval = false := by
  rfl

example : RepairPrerequisites true true true = true := by decide
example : RepairPrerequisites true false true = false := by decide
example : RepairPrerequisites true true false = false := by decide

/- 原文
第二十八条　违反本条例第十一条第二款规定的，由城市、县人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
-/

/- 违反保护标志禁令且逾期未改正的罚款。单位罚款一万至五万元，个人罚款一千至一万元，上下限均含；须违反第十一条第二款且逾期未改正 -/
def MarkerFineFits (violation overdueUncorrected isUnit : Bool) (yuan : Nat) : Prop :=
  violation = true ∧ overdueUncorrected = true ∧
    (if isUnit then 10000 ≤ yuan ∧ yuan ≤ 50000 else 1000 ≤ yuan ∧ yuan ≤ 10000)

theorem nineThousandDistinguishesFineRanges :
    MarkerFineFits true true false 9000 ∧ ¬ MarkerFineFits true true true 9000 := by
  unfold MarkerFineFits
  decide

example : MarkerFineFits true true true 50000 := by unfold MarkerFineFits; decide
example : ¬ MarkerFineFits true false false 1000 := by unfold MarkerFineFits; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区历史文化名城街区和历史建筑保护条例»
