import Std

/- 《朝阳市文明行为促进条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市文明行为促进条例»

/- 原文
第二十三条　单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关单位及其工作人员履行职责情况进行监督。
市、县（市）区人民政府应当设立投诉举报平台，公开投诉举报方式，及时受理和查处不文明行为，并将处理结果向投诉、举报人反馈。
公安、城市管理行政执法等行政主管部门应当在住宅小区信息栏等显著位置公布投诉举报电话，及时受理查处违规养犬、乱涂写、乱刻画、噪音扰民等违法违规行为。
-/

/- 市、县（市）区政府的不文明行为投诉举报平台。仅编码第二款。设立平台和公开方式之外，还须及时受理查处并向投诉举报人反馈。 -/
def complaintProcedureComplete (platform published timely feedback : Bool) : Bool :=
  platform && published && timely && feedback

theorem feedbackRequired (platform published timely : Bool) :
    complaintProcedureComplete platform published timely false = false := by
  simp [complaintProcedureComplete]

example : complaintProcedureComplete true true true true = true := rfl
example : complaintProcedureComplete true true true false = false := rfl

/- 原文
第二十四条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，教育、公安、城市管理行政执法、生态环境等行政主管部门可以对可能产生噪声影响的活动，作出时间和区域的限制性规定，并提前向社会公告。
公共场所管理者应当合理规定娱乐、健身等活动的区域、时段、音量。
居民委员会指导业主委员会、物业服务企业、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求，由业主共同遵守。
-/

/- 特殊活动期间对可能产生噪声影响的活动作出限制。仅编码第一款主管部门的时间和区域限制，合规程序含提前向社会公告。 -/
def specialRestrictionCompliant (specialEvent potentialNoise limitsTime limitsArea announcedBefore : Bool) : Bool :=
  specialEvent && potentialNoise && limitsTime && limitsArea && announcedBefore

theorem advanceNoticeRequired (specialEvent potentialNoise limitsTime limitsArea : Bool) :
    specialRestrictionCompliant specialEvent potentialNoise limitsTime limitsArea false = false := by
  simp [specialRestrictionCompliant]

example : specialRestrictionCompliant true true true true true = true := rfl
example : specialRestrictionCompliant false true true true true = false := rfl

end LocalLaw.«辽宁省».«朝阳市».«朝阳市文明行为促进条例»
