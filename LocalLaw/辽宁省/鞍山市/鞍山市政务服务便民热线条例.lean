import Std

/- 《鞍山市政务服务便民热线条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2025-12-17，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例»

/- 原文
第十三条　热线诉求办理实行工单运行管理制度。热线工作人员应当认真听取诉求人陈述，使用规范用语耐心解答，引导诉求人明确诉求内容，全面、准确记录诉求提出时间、诉求事项、联系方式、保密事项等要素，形成诉求工单，并为诉求人查询办理进度和办理结果提供便利。
对热线工作人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为，诉求人有权投诉举报。
-/

/- 热线诉求工单列明的记录要素。聚焦条文明列的四项，工单记录包括诉求提出时间、诉求事项、联系方式和保密事项。 -/
def listedWorkOrderFieldsComplete (time matter contact confidentiality : Bool) : Bool :=
  time && matter && contact && confidentiality

theorem missingContactPreventsCompleteRecord (time matter confidentiality : Bool) :
    listedWorkOrderFieldsComplete time matter false confidentiality = false := by
  simp [listedWorkOrderFieldsComplete]

example : listedWorkOrderFieldsComplete true true true true = true := by decide
example : listedWorkOrderFieldsComplete true true false true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市政务服务便民热线条例»
