import Std

/- 《贵港市鹏山保护条例》
贵港市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市鹏山保护条例»

/- 原文
第二十三条　严格保护鹏山保护范围内与重大历史事件、重要历史人物有关，并具有纪念和教育意义或者具有史料价值的史迹、实物、代表性建筑。
-/

/- 保护范围内历史遗存的保护条件。严格保护有关重大历史事件或重要历史人物，且具有纪念和教育意义或史料价值的史迹、实物及代表性建筑。 -/
def article23StrictProtection
    (inside coveredObject majorEvent importantPerson commemorative educational historicalRecord : Bool) : Bool :=
  inside && coveredObject && (majorEvent || importantPerson) &&
    ((commemorative && educational) || historicalRecord)

theorem article23_historical_records_suffice (commemorative educational : Bool) :
    article23StrictProtection true true false true commemorative educational true = true := by
  simp [article23StrictProtection]

example : article23StrictProtection true true true false true true false = true := rfl
example : article23StrictProtection true true true false true false false = false := rfl

/- 原文
第二十八条　在鹏山保护范围内从事旅游经营活动的，应当具备相应的安全生产条件，建立健全安全生产保护制度和应急预案，完善安全防护设施，危险区域应当设置警示标志。
-/

/- 旅游经营者行政义务。将安全生产条件、制度、应急预案、防护设施及危险区域标志作为独立合规条件。 -/
def article28RequirementsMet
    (inScopeTourism conditions system emergencyPlan facilities dangerous warning : Bool) : Bool :=
  !inScopeTourism || (conditions && system && emergencyPlan && facilities && (!dangerous || warning))

theorem article28_danger_requires_warning (conditions system emergencyPlan facilities : Bool) :
    article28RequirementsMet true conditions system emergencyPlan facilities true false = false := by
  simp [article28RequirementsMet]

example : article28RequirementsMet true true true true true true true = true := rfl
example : article28RequirementsMet true true true true true true false = false := rfl

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市鹏山保护条例»
