import Std

/- 《合肥市防震减灾条例》
合肥市人民代表大会常务委员会 · 施行日 2015-11-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市防震减灾条例»

/- 原文
第一条　为了防御和减轻地震灾害，保护人民群众生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》、《安徽省防震减灾条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。防震减灾、保护生命财产、促进经济社会可持续发展 -/
def purpose (prevention safety sustainability : Bool) : Bool :=
  prevention && safety && sustainability
theorem purposeRequiresProtection (prevention sustainability : Bool) :
    purpose prevention false sustainability = false := by
  cases prevention <;> rfl
example : purpose true true true = true := by decide
example : purpose true false true = false := by decide

/- 原文
第九条　每年５月为全市防震减灾宣传、演练月。
-/

/- 宣传演练月。每年五月为全市宣传和演练月 -/
def awarenessMonth (month : Nat) : Bool := month == 5
theorem mayIsAwarenessMonth : awarenessMonth 5 = true := rfl
example : awarenessMonth 5 = true := by decide
example : awarenessMonth 6 = false := by decide

/- 原文
第三十六条　市、县（市）区、乡镇人民政府及其有关部门、街道办事处、社区、村（居）民委员会，应当根据省人民政府发布的地震预报意见，立即启动地震应急预案，并依据职责及时采取下列应急措施：
（一）加强技术监控，及时报告、通报震情变化，传达相关信息；
（二）督促地震灾害紧急救援队伍、各类专业救援队伍及相关人员进入待命状态，督促落实抢险救灾各项物资准备工作；
（三）责成交通、通信、水利、排水、供水、供电、供气、供油、供热等以及次生灾害源的生产、经营、科研单位采取紧急防护措施；
（四）宣传地震应急知识和避险技能；
（五）维护社会秩序；
（六）其他应急措施。
-/

/- 启动预案及震情报告。适用机关和组织根据省政府地震预报意见立即启动预案，并按职责及时报告震情变化 -/
def forecastResponse (forecast reportDuty launched reported : Bool) : Bool :=
  !forecast || (launched && (!reportDuty || reported))
theorem reportsRemainRequired :
    forecastResponse true true true false = false := rfl
example : forecastResponse true true true true = true := by decide
example : forecastResponse true false false true = false := by decide

/- 原文
第三十七条　地震灾害发生后，市、县（市）区、乡镇人民政府应当根据地震应急预案和应急救援工作的实际需要做好下列工作：
（一）架设临时通信线路和设备，保障指挥、联络信息畅通；
（二）组织抢修交通、通信、水利、排水、供水、供电、供气、供油、供热、广播电视等基础设施；
（三）组织撤离危险地区居民，抢救受灾人员，实施紧急医疗救护，协调伤员转移、接收与救治；
（四）启用应急避难场所，设置临时避难场所、救济物品供应点和简易、临时居住场所，及时转移和安置受灾人员，加强卫生防疫，防止疫情延生，保障饮用水和饮食安全，做好心理疏导，妥善安排受灾群众生活；
（五）做好次生灾害的排查与监测预警，防范地震可能引发的火灾、水灾、爆炸，以及剧毒、强腐蚀性、放射性物质大量泄漏等次生灾害；
（六）及时、准确传达震情、灾情和抗震救灾信息，组织有关单位和人员开展自救、互救，调配志愿者队伍和有专长的公民有序参加抗震救灾活动，组织、协调社会力量提供援助；
（七）加强警戒和治安管理，预防和打击各种违法犯罪行为，维护社会稳定；
（八）其他工作。
-/

/- 灾后临时通信和基础设施抢修。灾后有关政府按预案和实际需要保障临时通信并抢修基础设施 -/
def infrastructureResponse (disaster commNeeded repairNeeded commReady repairsOrganized : Bool) : Bool :=
  !disaster || ((!commNeeded || commReady) && (!repairNeeded || repairsOrganized))
theorem repairRemainsRequired :
    infrastructureResponse true true true true false = false := rfl
example : infrastructureResponse true true true true true = true := by decide
example : infrastructureResponse true true false false true = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市防震减灾条例»
