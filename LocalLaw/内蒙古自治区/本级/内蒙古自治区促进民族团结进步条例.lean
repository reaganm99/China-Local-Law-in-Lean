import Std

/- 《内蒙古自治区促进民族团结进步条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-01-30，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进民族团结进步条例»

/- 原文
第二十五条　发展民族传统体育项目，办好那达慕等传统体育盛会。自治区人民政府每四年举办一届少数民族传统体育运动会，盟行政公署、设区的市人民政府应当根据实际定期举办少数民族体育活动和赛事。
-/

/- 自治区人民政府举办少数民族传统体育运动会的频次。自治区人民政府每四年举办一届少数民族传统体育运动会。 -/
def regionalGamesPeriod (years : Nat) : Bool :=
  years == 4

theorem regionalGamesPeriodIsFour (years : Nat) :
    regionalGamesPeriod years = true → years = 4 := by
  intro matchesPeriod
  exact beq_iff_eq.mp matchesPeriod

example : regionalGamesPeriod 4 = true := rfl
example : regionalGamesPeriod 3 = false := rfl

/- 原文
第三十九条　支持各类企业将促进民族团结进步融入企业管理和企业文化建设，开展民族团结进步模范企业创建，履行下列社会责任：
（一）积极接纳各族群众就业，维护各族职工合法权益；
（二）配置产业、开展社会服务时应当充分考虑当地各族群众利益；
（三）开展扶贫助困、捐资助学、建桥修路等社会公益活动，帮助解决民生问题，促进民族团结、维护社会稳定。
-/

/- 企业在配置产业或开展社会服务时对当地各族群众利益的考虑。配置产业、开展社会服务时应充分考虑当地各族群众利益。 -/
def enterpriseLocalInterestsCondition (allocatesIndustry providesSocialServices considersLocalInterests : Bool) : Bool :=
  !(allocatesIndustry || providesSocialServices) || considersLocalInterests

theorem socialServicesRequireLocalInterestsConsideration (allocatesIndustry considersLocalInterests : Bool) :
    enterpriseLocalInterestsCondition allocatesIndustry true considersLocalInterests = considersLocalInterests := by
  cases allocatesIndustry <;> rfl

example : enterpriseLocalInterestsCondition true false true = true := rfl
example : enterpriseLocalInterestsCondition true false false = false := rfl
example : enterpriseLocalInterestsCondition false false false = true := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进民族团结进步条例»
