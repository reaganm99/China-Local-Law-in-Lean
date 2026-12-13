import Std

/- 《漯河市城市生活垃圾分类管理条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市城市生活垃圾分类管理条例»

/- 原文
第三条　城市生活垃圾分类坚持政府推动、全民参与，统筹推进、科学实施，因地制宜、简便易行的原则，实现城市生活垃圾减量化、资源化和无害化。
-/

/- 城市生活垃圾分类目标。目标包含减量化、资源化和无害化 -/
def rule3 (reduction recovery harmlessness : Bool) : Bool := reduction && recovery && harmlessness

theorem wasteGoalsComplete : rule3 true true true = true := by rfl

example : rule3 true true true = true := by decide
example : rule3 true false true = false := by decide

/- 原文
第十六条　城市生活垃圾按照以下标准进行分类：
（一）可回收物，是指适宜回收和资源化利用的生活垃圾，包括纸张、塑料、金属、玻璃制品、织物等。
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括电池、灯管、药品、杀虫剂、温度计、化妆品、油漆及其容器等。
（三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等。
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾之外的生活垃圾。
国家城市生活垃圾分类标准调整的，从其规定。
-/

/- 其他垃圾定义。前三类均不属于时归入其他垃圾 -/
def rule16 (recyclable hazardous kitchen : Bool) : Bool := !(recyclable || hazardous || kitchen)

theorem recyclableNotOther (h k : Bool) : rule16 true h k = false := by rfl

example : rule16 false false false = true := by decide
example : rule16 true false false = false := by decide

/- 原文
第十九条　城市生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）聘请物业服务人的住宅小区，物业服务人为管理责任人；实行自行管理的住宅小区，业主委员会为管理责任人；未聘请物业服务人且未成立业主委员会的住宅小区，所在地的村（居）民委员会为管理责任人；
（二）国家机关、企业事业单位、社会团体等单位的办公或者生产经营场所，本单位为管理责任人；
（三）商场、市场、住宿、餐饮服务等经营场所，经营管理单位为管理责任人；
（四）火车站、长途客运站、公交场站、停车场、广场、景区、公园、公共绿地、公共厕所等公共场所，经营管理单位为管理责任人；
（五）建设工程的施工现场，施工单位为管理责任人；
（六）城市道路、公路、桥梁、河道、湖泊、地下通道等，管理单位为管理责任人。
按照前款规定不能确定管理责任人的，由所在地乡镇人民政府或者街道办事处确定。
-/

/- 责任人兜底确定。按场所等既定规则无法确定时，由所在地乡镇政府或街道办确定 -/
def rule19 (determined : Bool) : Bool := !determined

theorem assignedManagerNeedsNoFallback : rule19 true = false := by rfl

example : rule19 false = true := by decide
example : rule19 true = false := by decide

/- 原文
第四十一条　漯河经济技术开发区、漯河市城乡一体化示范区、漯河西城区现代服务业开发区管委会根据市人民政府授权，依照本条例负责辖区内生活垃圾分类管理工作。
-/

/- 三类开发区及示范区管委会。市政府授权且属于辖区时，管委会承担生活垃圾分类管理 -/
def rule41 (authorized inDistrict : Bool) : Bool := authorized && inDistrict

theorem authorizedWasteManagement : rule41 true true = true := by rfl

example : rule41 true true = true := by decide
example : rule41 false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市城市生活垃圾分类管理条例»
