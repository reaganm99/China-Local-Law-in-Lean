import Std

/- 《大连市安全生产条例》
大连市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市安全生产条例»

/- 原文
第四十七条　市及区（市）县人民政府负有安全生产监督管理职责的部门重点对以下生产经营单位进行监督检查：
（一）危险物品生产、经营、储存、使用单位以及其他高危行业、领域的生产经营单位；
（二）存在重大危险源、重大事故隐患以及事故风险较高的生产经营单位；
（三）有安全生产不良记录以及被举报、投诉的生产经营单位；
（四）近三年内曾发生较大以上生产安全事故的生产经营单位；
（五）其他纳入国家和省、市重点监管调度范围的生产经营单位。
-/

/- 第三项及第五项重点监督检查对象。按不良记录、举报、投诉或列入其他重点监管调度范围判断这两项是否触发 -/
def listedPriorityInspection (adverseRecord reported complained scheduled : Bool) : Bool :=
  adverseRecord || reported || complained || scheduled

theorem complaintTriggersPriorityInspection (adverseRecord reported scheduled : Bool) :
    listedPriorityInspection adverseRecord reported true scheduled = true := by
  cases adverseRecord <;> cases reported <;> cases scheduled <;> decide

example : listedPriorityInspection false false false true = true := by decide
example : listedPriorityInspection false false false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市安全生产条例»
