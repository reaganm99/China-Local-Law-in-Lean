import Std

/- 《西宁市城市地下综合管廊管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2024-12-16，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市城市地下综合管廊管理条例»

/- 原文
第二十七条　在管廊安全控制区内从事深基坑开挖、降水、爆破、桩基施工、地下挖掘、顶进及灌浆作业或者其他可能影响管廊安全活动的，建设单位或者管理单位应当事先向市城乡建设部门报告，进行事前安全评估，对涉及的管廊及可能影响的管线应当进行监测，并采取安全保护措施。
-/

/- 事先报告义务的适用范围。在管廊安全控制区内从事本条所涉活动时，建设单位或管理单位须事先向市城乡建设部门报告 -/
inductive Article27Actor where
  | constructionUnit
  | managementUnit
  | other

def article27PriorReportRequired (actor : Article27Actor)
    (inControlZone coveredActivity : Bool) : Bool :=
  match actor with
  | .constructionUnit | .managementUnit => inControlZone && coveredActivity
  | .other => false

theorem article27_management_unit_must_report :
    article27PriorReportRequired .managementUnit true true = true := rfl

example : article27PriorReportRequired .constructionUnit true true = true := rfl
example : article27PriorReportRequired .managementUnit false true = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市城市地下综合管廊管理条例»
