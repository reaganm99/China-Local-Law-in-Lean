import Std

/- 《襄阳市文明行为促进条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例»

/- 原文
第四十条　因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加相关社会服务的，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法减轻或者免除对违法行为人的罚款处罚。
-/

/- 违反文明行为促进条例的罚款。应受罚款且自愿参加相关社会服务时，执法部门可安排服务，并按完成情况依法减免罚款。 -/
def mayArrangeService (fineDue voluntary : Bool) : Bool :=
  fineDue && voluntary

theorem noArrangementWithoutConsent : mayArrangeService true false = false := by decide

example : mayArrangeService true true = true := by decide
example : mayArrangeService false true = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例»
