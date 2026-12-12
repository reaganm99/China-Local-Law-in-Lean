import Std

/- 《南通市消防条例》
南通市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
-/

namespace LocalLaw.«江苏省».«南通市».«南通市消防条例»

/- 原文
第十一条　有固定生产经营场所的餐饮、购物、住宿、娱乐、休闲健身、医疗、教学、生产加工等个体工商户，应当依法履行单位消防安全职责，明确专职或者兼职消防安全员，按照相关标准配置消防设施、器材，设置消防安全标志，并定期检验、维护，保持完好有效。
符合消防安全重点单位界定标准的个体工商户，应当依法履行消防安全重点单位的消防安全职责，承担单位法律责任。
-/

/- 个体工商户消防职责。区分固定场所个体工商户的安全员安排与符合重点单位标准者的额外消防职责。 -/
def mustDesignateOfficer (individualBusiness fixedSite : Bool) : Bool :=
  individualBusiness && fixedSite

def owesKeyUnitDuties (individualBusiness meetsKeyUnitStandard : Bool) : Bool :=
  individualBusiness && meetsKeyUnitStandard

theorem fixed_site_and_key_standard_trigger_both :
    mustDesignateOfficer true true = true ∧ owesKeyUnitDuties true true = true :=
  ⟨rfl, rfl⟩

example : mustDesignateOfficer true false = false := rfl
example : owesKeyUnitDuties true false = false := rfl

/- 原文
第二十九条　市、县级人民政府应当将智慧消防纳入智慧城市总体布局，统一规划、建设和管理。
推动大数据、物联网等现代信息技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用，加强信息共享，提升火灾预防、扑救和应急救援水平。
消防救援部门可以按照相关规定通过现代信息技术开展消防监督检查，对消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定以及演练等消防管理情况进行非现场监管。
-/

/- 智慧城市规划与消防治理。提取市、县级人民政府将智慧消防纳入智慧城市总体布局并统一规划、建设、管理的义务。 -/
inductive SmartFireAuthority where
  | cityGovernment
  | countyLevelGovernment
  | other

def owesSmartFireIntegration : SmartFireAuthority → Bool
  | .cityGovernment | .countyLevelGovernment => true
  | .other => false

theorem city_and_county_owe_smart_fire_integration :
    owesSmartFireIntegration .cityGovernment = true ∧
      owesSmartFireIntegration .countyLevelGovernment = true :=
  ⟨rfl, rfl⟩

example : owesSmartFireIntegration .countyLevelGovernment = true := rfl
example : owesSmartFireIntegration .other = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市消防条例»
