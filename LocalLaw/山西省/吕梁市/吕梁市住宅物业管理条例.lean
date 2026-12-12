import Std

/- 《吕梁市住宅物业管理条例》
国家库镜像公布日 2024-11-27，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
物业服务人对第一款第四项、第五项所列信息每年至少公示一次，公示期不得少于 60 天。
-/

namespace LocalLaw.«山西省».«吕梁市».«年度公示期限»

/- 原文 · 第三十八条（全文）
第三十八条　物业服务人应当在物业服务区域的显著位置公示下列信息：
（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
（四）由物业服务人经营、管理的物业共有部分、共用设施设备的经营与收益情况；
（五）住宅专项维修资金的使用情况；
（六）其他依照法律、法规和物业服务合同、管理规约应当公布的信息。
前款第一项至第三项信息应当长期公示并及时更新；第四项、第五项信息应当每年至少公示一次，公示时间不得少于六十日。
-/

/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (60 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 60 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 59) = false := by decide
example : meetsRequirement (some 60) = true := by decide

end LocalLaw.«山西省».«吕梁市».«年度公示期限»
