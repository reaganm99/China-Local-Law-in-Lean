import Std

/- 《廊坊市农村人居环境治理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市农村人居环境治理条例»

/- 原文
第十条　乡（镇）人民政府、街道办事处、村民委员会开展农村生活垃圾源头减量、分类投放和可再生资源回收利用等宣传教育和落实工作，合理确定垃圾收集点的数量、位置及收集时间、路线等内容。
村民应当将农村生活垃圾分类投放至指定地点或者指定收集容器、设施。
-/

/- 村民农村生活垃圾投放义务。垃圾须分类，并投放至指定地点或者指定收集容器、设施 -/
def householdWasteCompliant (sorted designatedLocation designatedReceptacle : Bool) : Bool :=
  sorted && (designatedLocation || designatedReceptacle)

theorem unsortedWasteFails (designatedLocation designatedReceptacle : Bool) :
    householdWasteCompliant false designatedLocation designatedReceptacle = false := by
  rfl

example : householdWasteCompliant true false true = true := by decide
example : householdWasteCompliant true false false = false := by decide

/- 原文
第二十条　县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处应当合理规划建设公共卫生厕所，并满足卫生、安全、私密性的基本要求，配置必要的照明采光、通风除臭、防蝇防蚊、清洁消毒等设施设备。
-/

/- 农村公共卫生厕所的基础条件和列举设施。同时检查卫生、安全、私密性，以及条文列举的必要配套设施 -/
def publicToiletFeaturesCompliant
    (hygiene safety privacy lighting ventilation insectControl cleaning : Bool) : Bool :=
  hygiene && safety && privacy && lighting && ventilation && insectControl && cleaning

theorem missingPrivacyFails (hygiene safety lighting ventilation insectControl cleaning : Bool) :
    publicToiletFeaturesCompliant hygiene safety false lighting ventilation insectControl
      cleaning = false := by
  cases hygiene <;> cases safety <;> rfl

example : publicToiletFeaturesCompliant true true true true true true true = true := by decide
example : publicToiletFeaturesCompliant true true true true false true true = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市农村人居环境治理条例»
