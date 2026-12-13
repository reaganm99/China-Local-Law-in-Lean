import Std

/- 《宿州市文明行为促进条例》
宿州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市文明行为促进条例»

/- 原文
第十二条　公民应当维护公共秩序，并自觉遵守下列规定：
（一）注重礼节礼仪，庄严庄重参加升国旗、奏唱国歌等仪式；
（二）衣着整洁得体，除抢险救灾等特殊情形外，不袒胸赤膊；
（三）使用文明礼貌用语，不争吵谩骂，不大声喧哗，在医院、学校、图书馆、博物馆、展览馆、影剧院等公共场所保持安静，在英雄烈士纪念设施保护范围内保持庄严、肃穆；
（四）购买商品、等候服务依次排队，乘用电梯先出后进；
（五）乘坐公共交通工具遵守乘车规则，礼让老、幼、病、残、孕，不强占他人座位、踩踏座椅和嬉戏打闹；
（六）在规定地点有序停放机动车、非机动车，不占用盲道，不阻碍或者设置障碍影响他人使用公共停车设施；
（七）不违反规定从事施工、健身、娱乐等产生环境噪声的活动；
（八）携犬出户用束犬绳（链）牵引，主动避让行人和车辆，即时清除犬只粪便；
（九）遇有重大疫情、重大自然灾害等突发事件，服从所在地人民政府、村（居）民委员会等有关单位指挥和安排，配合人民政府采取的应急处置措施；
（十）法律、法规的其他规定。
-/

/- 第二项。公共秩序中的赤膊限制设有抢险救灾等特殊情形例外 -/
def bareChestViolation (baresChest specialSituation : Bool) : Bool :=
  baresChest && !specialSituation

theorem bareChestRestriction (baresChest specialSituation : Bool)
    (exceptionApplies : specialSituation = true) :
    bareChestViolation baresChest specialSituation = false := by
  simp [bareChestViolation, exceptionApplies]

example : bareChestViolation true false = true := by decide
example : bareChestViolation true true = false := by decide

/- 原文
第二十一条　物业服务企业或者其他管理人应当维护城市社区秩序，并自觉遵守下列规定：
（一）保持道路、楼梯、电梯等业主共有区域清洁；
（二）维持疏散通道、安全出口、消防车通道畅通；
（三）对随意倾倒垃圾、在电梯和楼梯间内张贴广告、电动车违规停放、充电等不文明行为及时予以劝阻、制止，劝阻、制止无效的，及时向有关部门报告；
（四）法律、法规及物业服务合同的其他规定、约定。
-/

/- 第三项的随意倾倒垃圾报告义务。对随意倾倒垃圾劝阻、制止无效的应及时报告 -/
def dumpingReportRequired
    (managesProperty indiscriminateDumping interventionIneffective : Bool) : Bool :=
  managesProperty && indiscriminateDumping && interventionIneffective

theorem effectiveInterventionPrecludesReport (managesProperty indiscriminateDumping : Bool) :
    dumpingReportRequired managesProperty indiscriminateDumping false = false := by
  simp [dumpingReportRequired]

example : dumpingReportRequired true true true = true := by decide
example : dumpingReportRequired true true false = false := by decide

end LocalLaw.«安徽省».«宿州市».«宿州市文明行为促进条例»
