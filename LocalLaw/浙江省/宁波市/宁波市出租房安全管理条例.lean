import Std

/- 《宁波市出租房安全管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市出租房安全管理条例»

/- 原文
第二十四条　居住出租房应当符合必要的居住空间标准。其中出租房属于商品房的，除未成年人外，人均租住房屋建筑面积不得低于十平方米；属于商品房外的其他出租房的，除未成年人外，人均租住房屋使用面积不得低于四平方米。
区（县、市）人民政府可以结合本地实际，另行规定用于出租的农村自建房人均最低居住面积或者每居室最多居住人数。
-/

/- 第一款居住面积门槛。未成年人不计入人均标准的适用对象；商品房按建筑面积，其余按使用面积。指标以平方米整数示例。 -/
def rentalAreaMeetsStandard (minor commercial : Bool) (gross usable : Nat) : Bool :=
  minor || (if commercial then decide (10 ≤ gross) else decide (4 ≤ usable))

theorem commercialAreaBoundary (usable : Nat) :
    rentalAreaMeetsStandard false true 10 usable = true ∧
    rentalAreaMeetsStandard false true 9 usable = false := by
  exact ⟨rfl, rfl⟩

example : rentalAreaMeetsStandard false false 20 4 = true := by decide
example : rentalAreaMeetsStandard false false 20 3 = false := by decide
example : rentalAreaMeetsStandard true true 0 0 = true := by decide

/- 原文
第三十三条　公安、消防救援、住房和城乡建设、应急管理等部门和镇（乡）人民政府、街道办事处应当将出租房相关安全隐患整改、处置信息录入基层智治系统。有关部门在安全检查中发现应当由其他部门处置的安全隐患的，应当通过基层智治系统送交其他部门处置。
有关部门接到送交的安全隐患信息，应当依法处置，并通过基层智治系统及时反馈处置情况。
-/

/- 部门之间送交事项与反馈的行政程序。检查发现属于其他部门处置的事项应通过基层智治系统送交，接收部门应依法处置并及时通过系统反馈。 -/
def administrativeReferralComplete (inspectionFound otherDepartment sent handled timelyFeedback : Bool) : Bool :=
  !(inspectionFound && otherDepartment) || (sent && handled && timelyFeedback)

theorem referralRequiresDispositionAndFeedback (sent handled timelyFeedback : Bool)
    (h : administrativeReferralComplete true true sent handled timelyFeedback = true) :
    sent = true ∧ handled = true ∧ timelyFeedback = true := by
  cases sent <;> cases handled <;> cases timelyFeedback <;>
    simp_all [administrativeReferralComplete]

example : administrativeReferralComplete true true true true true = true := by decide
example : administrativeReferralComplete true true true true false = false := by decide
example : administrativeReferralComplete true false false false false = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市出租房安全管理条例»
