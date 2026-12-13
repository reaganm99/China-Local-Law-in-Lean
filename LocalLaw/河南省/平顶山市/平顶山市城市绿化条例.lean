import Std

/- 《平顶山市城市绿化条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市城市绿化条例»

/- 原文
第十三条　绿地建设责任按照下列规定确定：
（一）居住区以外的公园绿地、广场绿地、道路绿地，由城市绿化行政主管部门负责；
（二）防护绿地、生产绿地，由城市绿化行政主管部门或者有关单位负责；
（三）附属绿地（道路绿地除外）、居住区内的绿地，由开发建设管理单位负责；
（四）铁路、公路、河渠、湖泊管理范围内的绿地，由有关主管部门（单位）负责；
（五）架空电力线路走廊用地范围内的绿地，由建设用地使用权人负责。
前款规定以外的绿地，建设责任不明确的，由县级以上人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定。
-/

/- 第一款第一和第三项的公园绿地。居住区外公园绿地由绿化主管部门负责建设，居住区内绿地由开发建设管理单位负责建设 -/
def parkConstructionDutyRule (withinResidentialArea : Bool) := if withinResidentialArea then "开发建设管理单位" else "城市绿化行政主管部门"
theorem parkConstructionDuty  : parkConstructionDutyRule true = "开发建设管理单位" := rfl
example : parkConstructionDutyRule false = "城市绿化行政主管部门" := by decide
example : parkConstructionDutyRule true ≠ "城市绿化行政主管部门" := by decide

/- 原文
第二十条　在城市规划区内，凡应当绿化而没有绿化的裸露地面，由所在地县（市）、区人民政府明确责任单位，限期绿化。
-/

/- 规划区内裸露地面。规划区内应绿化而未绿化的裸露地面，由当地县（市）、区政府明确责任单位并限期绿化 -/
def bareGroundGreeningRule (insidePlanningArea exposed shouldBeGreen : Bool) := insidePlanningArea && exposed && shouldBeGreen
theorem bareGroundGreening (shouldBeGreen : Bool) : bareGroundGreeningRule true true shouldBeGreen = shouldBeGreen := by simp [bareGroundGreeningRule]
example : bareGroundGreeningRule true true true = true := by decide
example : bareGroundGreeningRule false true true = false := by decide

/- 原文
第二十四条　城市绿化的保护和管理按照下列规定分工负责：
（一）政府投资或者政府投资占主导地位的城市绿地，由城市绿化行政主管部门或者其委托的单位负责；
（二）铁路、公路、河渠、湖泊用地范围内的绿地，由有关主管部门（单位）负责；
（三）单位附属绿地，由本单位负责；
（四）居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地街道办事处或者乡（镇）人民政府协调确定；
（五）建设工程范围内保留的树木，在建设期间由建设单位负责；
（六）古树名木以及古树后续资源，由城市绿化行政主管部门按照实际情况分株制定复壮管护方案，落实管护责任人。
前款规定以外的绿地，以及管护责任不清或者有争议的，由城市绿化行政主管部门确定责任人。
-/

/- 第四项的居住区绿地。实行物业管理的由业主或其委托的物业服务企业负责，未实行的由所在地街道或乡镇协调确定 -/
def residentialGreenMaintenanceRule (managedByPropertyService : Bool) := if managedByPropertyService then "业主或其委托的物业服务企业" else "所在地街道办事处或者乡镇人民政府协调确定"
theorem residentialGreenMaintenance  : residentialGreenMaintenanceRule false = "所在地街道办事处或者乡镇人民政府协调确定" := rfl
example : residentialGreenMaintenanceRule true = "业主或其委托的物业服务企业" := by decide
example : residentialGreenMaintenanceRule false ≠ "业主或其委托的物业服务企业" := by decide

/- 原文
第三十四条　禁止下列损害城市绿化及其设施的行为：
（一）在公园绿地内采摘植物花果枝叶、剥损树皮、折采种条等损害绿化的；
（二）利用树木作为支撑物或者固定物、在树木上悬挂广告牌、钉钉、结绳晾晒、架设电线、包裹树木等损害城市树木的；
（三）在树旁和绿地内倾倒垃圾、污水，堆放杂物，种植其他作物或者取土的；
（四）在公园绿地内擅自驶入或者停放非作业机动车辆的；
（五）污染、损坏建筑小品及游艺、休息、浇灌、照明等设施的；
（六）损毁绿篱、花坛、草坪的；
（七）在绿地内擅自设置户外广告、搭建构筑物的；
（八）在公园绿地（居住区内的公园绿地除外）内擅自设置经营性设施和项目的；
（九）其他损害城市绿化及其设施的行为。
-/

/- 第八项的经营性设施和项目。在居住区外的公园绿地中不得擅自设置经营性设施和项目 -/
def unauthorizedParkBusinessRule (park withinResidentialArea unauthorizedInstallation : Bool) := park && !withinResidentialArea && unauthorizedInstallation
theorem unauthorizedParkBusiness (unauthorizedInstallation : Bool) : unauthorizedParkBusinessRule true false unauthorizedInstallation = unauthorizedInstallation := by simp [unauthorizedParkBusinessRule]
example : unauthorizedParkBusinessRule true false true = true := by decide
example : unauthorizedParkBusinessRule true true true = false := by decide

/- 原文
第三十六条　城市绿化行政主管部门应建立健全有害植物疫情预警预报防控体系，定期向社会发布植物疫情监测预报，制定绿化防灾应急预案。
建设单位和个人在进行绿化时不得采用带有检疫性有害生物或者危险性有害生物的植物。对绿化植物进行有害生物防治，应当遵守有关法律、法规的规定，禁止使用明令禁止的农药，推广无公害防治措施，防止环境污染，保障生态安全。
城市绿化行政主管部门在城市树木发生病虫害时，应当及时督促、组织城市绿地管护责任人除治；在园林绿化、树木种植、养护、病虫害防治等方面，向社会或者管护责任人提供技术支持和咨询服务。
-/

/- 第一款的行政公开和预案。绿化主管部门定期向社会发布监测预报并制定绿化防灾应急预案 -/
def greeningAdministrationRule (regularPublicForecast emergencyPlanAdopted : Bool) := regularPublicForecast && emergencyPlanAdopted
theorem greeningAdministration (regularPublicForecast : Bool) : greeningAdministrationRule regularPublicForecast false = false := by simp [greeningAdministrationRule]
example : greeningAdministrationRule true true = true := by decide
example : greeningAdministrationRule false true = false := by decide

/- 原文
第四十六条　依照本条例规定按面积处以罚款的，不足一平方米的按照一平方米计算。
-/

/- 面积计罚下限。使用百分之一平方米作为计量单位，计算面积低于一平方米时按一平方米计算 -/
def minimumFineAreaRule (hundredths : Nat) := max 100 hundredths
theorem minimumFineArea (hundredths : Nat) (below : hundredths < 100) : minimumFineAreaRule hundredths = 100 := Nat.max_eq_left (Nat.le_of_lt below)
example : minimumFineAreaRule 99 = 100 := by decide
example : minimumFineAreaRule 100 = 100 := by decide
example : minimumFineAreaRule 101 = 101 := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市城市绿化条例»
