import Std

/- 《天津市实施《中华人民共和国人民防空法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国人民防空法》办法»

/- 原文
第七条　市和区人民政府应当把人民防空经费列入本级财政预算，并根据人民防空建设需要和国民经济发展水平增长，进行相应调整。
依法承担人民防空任务的组织，应当按照国家和本市的有关规定负担相应的人民防空费用。
人民防空主管部门对人民防空经费，必须专款专用，并接受财政和审计部门的监督。
-/

/- 第七条第三款经费使用和监督。人民防空主管部门应将人民防空经费专款专用，并接受财政部门和审计部门监督。 -/
def meetsFundControls
    (dedicatedUse fiscalOversight auditOversight : Bool) : Bool :=
  dedicatedUse && fiscalOversight && auditOversight

theorem missingAuditOversightFails (dedicatedUse fiscalOversight : Bool) :
    meetsFundControls dedicatedUse fiscalOversight false = false := by
  simp [meetsFundControls]

example : meetsFundControls true true true = true := by decide
example : meetsFundControls true true false = false := by decide
example : meetsFundControls false true true = false := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国人民防空法》办法»
