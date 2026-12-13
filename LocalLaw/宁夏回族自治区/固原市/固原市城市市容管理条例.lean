import Std

/- 《固原市城市市容管理条例》
固原市人民代表大会常务委员会 · 索引公布日 2022-11-16，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市城市市容管理条例»

/- 原文
第三条　城市市容管理工作实行分级负责、专业管理、公众参与、社会监督的原则。
-/

/- 管理原则。四项明示原则依次是分级负责、专业管理、公众参与及社会监督。 -/
def appearancePrincipleRule (principle : Nat) : Bool :=
  principle == 1 || principle == 2 || principle == 3 || principle == 4

theorem AppearancePrinciple : appearancePrincipleRule 3 && appearancePrincipleRule 4 = true := by decide

example : appearancePrincipleRule 1 = true := by decide
example : appearancePrincipleRule 5 = false := by decide

/- 原文
第十条　建（构）筑物外立面或者顶部安装空调室外机、排气扇（管）、防盗窗(网)、遮阳（雨）篷、太阳能热水器等设施，应当规范设置、保证安全、保持整洁。
-/

/- 设施设置要求。外立面和顶部适用设施应规范设置且安全整洁。 -/
def appearanceInstallationRequirementsRule (regular safe clean : Bool) : Bool :=
  regular && safe && clean

theorem AppearanceInstallationRequirements : appearanceInstallationRequirementsRule true true false = false := by decide

example : appearanceInstallationRequirementsRule true true true = true := by decide
example : appearanceInstallationRequirementsRule false true true = false := by decide

/- 原文
第二十七条　违反本条例规定，有下列情形之一的，由市、县（区）人民政府确定的市容管理部门依据职权责令限期改正，给予警告；逾期拒不改正的，处以罚款：
1.  在临街建（构）筑物外立面或者顶部安装空调室外机、排气扇（管）、防盗窗(网)、遮阳（雨）篷、太阳能热水器等设施不符合城市管理规定的，处以二十元至二百元的罚款；
2.  在临街建（构）筑物的阳台外、门窗外堆放、吊挂有碍城市容貌物品的，处以二十元至五十元的罚款；
3.  在建（构）筑物及其他设施以及树木上张贴、涂写、刻画的，处以一百元至一千元的罚款；情节严重的，处以五百元至二千元的罚款。
-/

/- 逾期拒不改正时的罚款。第二项罚款区间为二十至五十元。 -/
def appearanceHangingFineRule (refusesAfterDeadline : Bool) (yuan : Nat) : Bool :=
  refusesAfterDeadline && decide (20 ≤ yuan ∧ yuan ≤ 50)

theorem AppearanceHangingFine : appearanceHangingFineRule true 50 = true ∧ appearanceHangingFineRule true 51 = false := by decide

example : appearanceHangingFineRule true 20 = true := by decide
example : appearanceHangingFineRule false 50 = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市城市市容管理条例»
