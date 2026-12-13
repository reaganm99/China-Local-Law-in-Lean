import Std

/- 《武汉市蔬菜农药残留监督管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2021-02-25，施行日 2021-02-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市蔬菜农药残留监督管理条例»

/- 原文
第八条　禁止在本市销售和在蔬菜生产中使用甲胺磷、对硫磷(1605)、甲基对硫磷(甲基1605)、久效磷、磷胺、甲拌磷(3911)、克百威(呋喃丹)、涕灭威(铁灭克)、马拉硫磷、氧化乐果、毒死蜱、三唑磷等高毒、高残留农药及其混配剂。
禁止在本市销售和在蔬菜生产中使用的其他农药品种，由市农业行政主管部门根据国家公布的农药毒性标准确定并公布。
-/

/- 禁令与公布职责。法定禁用农药禁止在本市销售或用于蔬菜生产，其他品种由市农业主管部门按国家毒性标准确定并公布。 -/
def pesticideBanScope8 (listedOrLawfullyDesignated pesticideSaleInCity useInVegetableProduction : Bool) : Bool := listedOrLawfullyDesignated && (pesticideSaleInCity || useInVegetableProduction)
theorem pesticideBanScope8Positive : pesticideBanScope8 true false true = true := rfl
example : pesticideBanScope8 true false true = true := rfl
example : pesticideBanScope8 false true true = false := rfl
def additionalDesignation8 (cityAgricultureAuthority nationalToxicityStandard publiclyAnnounced : Bool) : Bool :=
  cityAgricultureAuthority && nationalToxicityStandard && publiclyAnnounced
example : additionalDesignation8 true true true = true := rfl
example : additionalDesignation8 true true false = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市蔬菜农药残留监督管理条例»
