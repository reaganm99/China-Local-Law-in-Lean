import Std

/- 《芜湖市爱国卫生条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2024-08-14，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市爱国卫生条例»

/- 原文
第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康芜湖建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。该条例兼有加强爱国卫生工作、提高人民健康水平和推进健康芜湖建设的目的。 -/
def article1 (patrioticHealth publicHealth healthyWuhu : Bool) : Bool :=
  patrioticHealth && publicHealth && healthyWuhu
theorem healthyWuhuObjectiveRequired (p q : Bool) : article1 p q false = false := by simp [article1]
example : article1 true true true = true := by decide
example : article1 true true false = false := by decide

/- 原文
第十五条　市、县（市）区人民政府应当根据本地情况，决定在城市的特定区域禁止家畜家禽活体交易，并向社会公告。
-/

/- 特定区域禁售决定及公告。市、县级市或区人民政府依本地情况作出特定城市区域禁售决定并公告。 -/
def article15 (decidedForLocalConditions publiclyAnnounced : Bool) : Bool :=
  decidedForLocalConditions && publiclyAnnounced
theorem noticeRequired (left right : Bool) (valid : article15 left right = true) : right = true := by by_cases test : right <;> simp [article15, test] at *
example : article15 true true = true := by decide
example : article15 true false = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市爱国卫生条例»
