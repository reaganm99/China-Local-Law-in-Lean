import Std

/- 《梅州市客家菜传承发展促进条例》
梅州市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市客家菜传承发展促进条例»

/- 原文
第一条　为了在本市传承和发展客家菜制作技艺，弘扬客家优秀传统饮食文化，拓宽就业创业渠道，促进客家菜产业高质量发展，推动乡村振兴，擦亮梅州"中国客家菜之乡"品牌，根据有关法律法规，结合本市实际，制定本条例。
-/

/- 制定目的。立法目的包括传承发展客家菜制作技艺和弘扬客家优秀传统饮食文化。 -/
def includesCulinaryHeritageGoals (transmitsCulinarySkills promotesFoodCulture : Bool) : Bool :=
  transmitsCulinarySkills && promotesFoodCulture

theorem includesCulinaryHeritageGoals_when_both_goals_present :
    includesCulinaryHeritageGoals true true = true := by decide

example : includesCulinaryHeritageGoals true true = true := by decide
example : includesCulinaryHeritageGoals false true = false := by decide

/- 原文
第十七条　市、县级人民政府人力资源社会保障主管部门可以采取线上线下培训、名厨名师下乡等形式开展客家菜"粤菜师傅"培训，支持和引导城乡居民就业创业。
市、县级人民政府以及工会、餐饮行业协会等应当建立健全客家菜"粤菜师傅"成长激励机制，定期举办各级各类客家菜厨艺技能比赛，增强从业人员职业荣誉感和认同感，营造全社会尊重从业人员的氛围。
鼓励客家菜"粤菜师傅"培训与"南粤家政"、"广东技工"培训相结合，增强人才职业技能储备。
-/

/- 客家菜师傅激励与比赛。市、县级人民政府以及工会和餐饮行业协会等应建立健全成长激励机制并定期举办厨艺技能比赛。 -/
def providesIncentivesAndCompetitions (hasGrowthIncentives holdsRegularCompetitions : Bool) : Bool :=
  hasGrowthIncentives && holdsRegularCompetitions

theorem providesIncentivesAndCompetitions_when_both_duties_met :
    providesIncentivesAndCompetitions true true = true := by decide

example : providesIncentivesAndCompetitions true true = true := by decide
example : providesIncentivesAndCompetitions true false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市客家菜传承发展促进条例»
