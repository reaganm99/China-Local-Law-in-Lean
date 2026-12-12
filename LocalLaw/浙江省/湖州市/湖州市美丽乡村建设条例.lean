import Std

/- 《湖州市美丽乡村建设条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市美丽乡村建设条例»

/- 原文
第六条　村民委员会协助、配合乡（镇）人民政府、街道办事处开展美丽乡村建设工作，依法办理本村的公共事务和公益事业，保障村民的知情权、参与权、表达权、监督权。
村民应当依法和按照村规民约履行义务，共享本村的美丽乡村建设成果。
-/

/- 村民委员会保障村民权利。知情、参与、表达、监督四项均纳入保障 -/
def protectsVillageRights (informed participation expression oversight : Bool) : Bool :=
  informed && participation && expression && oversight

theorem missingOversightFails (informed participation expression : Bool) :
    protectsVillageRights informed participation expression false = false := by
  simp [protectsVillageRights]

example : protectsVillageRights true true true true = true := by decide
example : protectsVillageRights true false true true = false := by decide

/- 原文
第四十一条　支持村民委员会建立道德激励约束制度，倡导文明行为，引导村民移风易俗。
村民委员会应当利用文化礼堂、村史馆等载体，开展身边好人、新时代新农民等文明评比活动，发挥新乡贤作用，弘扬优良家训、家规和家风，教育和引导村民践行社会主义核心价值观。
-/

/- 村民委员会文明评比活动。利用文化礼堂、村史馆等载体开展文明评比 -/
inductive AssessmentVenue where
  | culturalHall | villageHistoryHall | otherSuitable | unavailable

def holdsCivicAssessment (venue : AssessmentVenue) (holdsAssessment : Bool) : Bool :=
  match venue with
  | .unavailable => false
  | _ => holdsAssessment

theorem villageHistoryHallSupportsAssessment :
    holdsCivicAssessment .villageHistoryHall true = true := rfl

example : holdsCivicAssessment .otherSuitable true = true := by decide
example : holdsCivicAssessment .culturalHall false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市美丽乡村建设条例»
