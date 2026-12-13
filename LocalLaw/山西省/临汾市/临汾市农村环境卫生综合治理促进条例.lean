import Std

/- 《临汾市农村环境卫生综合治理促进条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市农村环境卫生综合治理促进条例»

/- 原文
第二十四条　任何单位和个人不得在非指定地点随意倾倒、抛洒或者堆放生活垃圾，不得将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物向指定场所以外的农村地区转移、倾倒、填埋或者跨行政区域倾倒、填埋，不得擅自关闭、拆除、迁移农村生活垃圾收集、转运、处置设施、场所或者改变其使用性质和内部结构。
-/

/- 生活垃圾非指定地点。仅建模首款分句所列随意倾倒、抛洒或堆放生活垃圾的禁止条件 -/
def prohibitedHouseholdDisposal (designated dumping scattering piling : Bool) : Bool :=
  !designated && (dumping || scattering || piling)

theorem scatteringAtUndesignatedSite (dumping piling : Bool) :
    prohibitedHouseholdDisposal false dumping true piling = true := by
  cases dumping <;> rfl

example : prohibitedHouseholdDisposal false false false true = true := rfl
example : prohibitedHouseholdDisposal true true false false = false := rfl

/- 原文
第四十六条　村民委员会、学校、卫生室等公共场所应当设有醒目的卫生健康教育宣传栏和禁止吸烟标志。
-/

/- 公共场所的宣传栏和标志。以醒目的卫生健康教育宣传栏和禁止吸烟标志为公共场所的两项要求 -/
def satisfiesPublicSiteDisplayRule (publicSite prominentEducationBoard noSmokingSign : Bool) :
    Bool :=
  !publicSite || (prominentEducationBoard && noSmokingSign)

theorem publicSiteNeedsNoSmokingSign (prominentEducationBoard : Bool) :
    satisfiesPublicSiteDisplayRule true prominentEducationBoard false = false := by
  cases prominentEducationBoard <;> rfl

example : satisfiesPublicSiteDisplayRule true true true = true := rfl
example : satisfiesPublicSiteDisplayRule true false true = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市农村环境卫生综合治理促进条例»
