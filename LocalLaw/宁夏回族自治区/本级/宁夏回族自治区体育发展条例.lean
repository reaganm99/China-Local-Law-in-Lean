import Std

/- 《宁夏回族自治区体育发展条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区体育发展条例»

/- 原文
第十九条　学校应当坚持健康第一的教育理念，建立健康知识、基本运动技能与专项运动技能相结合的体育教学模式，提高体育教学质量。
学校必须按照国家有关规定，开齐开足体育课，确保体育课时不被占用，将校内开展的学生课外体育活动纳入教学计划，与体育课教学内容相衔接，保障中小学生每天综合体育活动时间不低于二小时。
幼儿园应当开展适合学前儿童身心特点的体育活动，培养体育兴趣爱好，保证体育活动时间和质量。
-/

/- 中小学生每日综合体育活动时间。最低时长按分钟计为120分钟。 -/
def meetsDailyActivityMinimum (minutes : Nat) : Prop := 120 ≤ minutes

theorem dailyActivityBoundary :
    meetsDailyActivityMinimum 120 ∧ ¬ meetsDailyActivityMinimum 119 := by
  unfold meetsDailyActivityMinimum
  decide

example : meetsDailyActivityMinimum 150 := by
  unfold meetsDailyActivityMinimum
  decide
example : ¬ meetsDailyActivityMinimum 90 := by
  unfold meetsDailyActivityMinimum
  decide

/- 原文
第二十二条　县级以上人民政府教育、体育行政部门应当整合各级各类青少年体育赛事，建立分学段、跨区域的青少年体育赛事体系，组织开展校内、校际、跨区域体育比赛。
学校应当每学年至少举办一次全校性的体育运动会。自治区每三年举办一次学生运动会。县（市、区）每年至少举办一次学生运动会。
-/

/- 学校与县（市、区）学生体育赛事。学校每学年至少办一次全校运动会，县（市、区）每年至少办一次学生运动会。 -/
def meetsLocalSchoolGamesMinimum (wholeSchoolGamesPerSchoolYear countyGamesPerYear : Nat) : Prop :=
  1 ≤ wholeSchoolGamesPerSchoolYear ∧ 1 ≤ countyGamesPerYear

theorem localSchoolGamesMinimum (schoolGames countyGames : Nat)
    (h : meetsLocalSchoolGamesMinimum schoolGames countyGames) :
    1 ≤ countyGames ∧ 1 ≤ schoolGames :=
  ⟨h.2, h.1⟩

example : meetsLocalSchoolGamesMinimum 2 1 := by
  unfold meetsLocalSchoolGamesMinimum
  decide
example : ¬ meetsLocalSchoolGamesMinimum 0 3 := by
  unfold meetsLocalSchoolGamesMinimum
  decide
example : ¬ meetsLocalSchoolGamesMinimum 3 0 := by
  unfold meetsLocalSchoolGamesMinimum
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区体育发展条例»
