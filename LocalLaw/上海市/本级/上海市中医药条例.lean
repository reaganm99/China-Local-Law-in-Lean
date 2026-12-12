import Std

/- 《上海市中医药条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-03-24，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
-/

namespace LocalLaw.«上海市».«上海市中医药条例»

/- 原文
第十三条　市、区人民政府应当将中医医疗机构建设纳入医疗机构设置等卫生健康相关规划，根据区域功能、人口分布、健康服务需求等因素，举办数量相当、规模适宜的中医医疗机构。各区行政区域内政府举办的独立的中医类医院不少于一所。
合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药管理部门的意见。
-/

/- 第十三条第一款的区内最低数量要求。独立、政府举办的中医类医院按区计数，每区至少一所 -/
def meetsDistrictHospitalMinimum (eligibleHospitals : Nat) : Prop :=
  1 ≤ eligibleHospitals

theorem minimumDistrictHospitalsPreserved (count added : Nat)
    (h : meetsDistrictHospitalMinimum count) :
    meetsDistrictHospitalMinimum (count + added) := by
  exact Nat.le_trans h (Nat.le_add_right count added)

example : meetsDistrictHospitalMinimum 1 := by
  unfold meetsDistrictHospitalMinimum
  decide

example : ¬ meetsDistrictHospitalMinimum 0 := by
  unfold meetsDistrictHospitalMinimum
  decide

end LocalLaw.«上海市».«上海市中医药条例»
