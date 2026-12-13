import Std

/- 《金华市企业科技创新促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
-/

namespace LocalLaw.«浙江省».«金华市».«金华市企业科技创新促进条例»

/- 原文
第十四条　企事业单位、高等学校、科研机构可以与科技人员书面约定科技成果的归属、使用权、收益分配等，法律、行政法规另有规定的除外。
鼓励企业以分红、股权期权激励等形式与企业科技人才分享创新收益。
-/

/- 第一款书面约定及例外。主体及相对人符合列举范围时，以书面作出约定；法律、行政法规另有规定的除外 -/
def canAgreeByArticle14 (eligibleUnit technologyPersonnel written otherProvision : Bool) : Bool :=
  eligibleUnit && technologyPersonnel && written && !otherProvision

theorem otherProvisionExcludesAgreement (unit personnel written : Bool) :
    canAgreeByArticle14 unit personnel written true = false := by
  simp [canAgreeByArticle14]

example : canAgreeByArticle14 true true true false = true := by decide
example : canAgreeByArticle14 true true false false = false := by decide

/- 原文
第二十条　全市财政科技投入应当高于省科技创新发展五年规划要求的全省财政科技投入年均增长水平。财政性科技资金应当向重点产业、关键核心技术领域倾斜。
市人民政府设立自然科学基金，与省自然科学基金设立区域联合基金，支持开展前沿基础研究和应用基础研究。
-/

/- 首句财政科技投入比较。将全市财政科技投入水平和省五年规划要求的全省年均增长水平按同一尺度表示，要求严格高于 -/
def meetsInvestmentRequirement (cityLevel benchmark : Int) : Prop :=
  benchmark < cityLevel

theorem atOrBelowBenchmarkFailsRequirement (cityLevel benchmark : Int)
    (h : cityLevel ≤ benchmark) : ¬ meetsInvestmentRequirement cityLevel benchmark := by
  unfold meetsInvestmentRequirement
  omega

example : meetsInvestmentRequirement 51 50 := by
  unfold meetsInvestmentRequirement
  decide
example : ¬ meetsInvestmentRequirement 50 50 := by
  unfold meetsInvestmentRequirement
  decide

end LocalLaw.«浙江省».«金华市».«金华市企业科技创新促进条例»


/- 《金华市企业科技创新促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
-/

namespace LocalLaw.«浙江省».«金华市».«金华市企业科技创新促进条例».Extra26

/- 原文
第二十六条　对严重违反科学技术活动管理规范的组织和个人，按照规定记入科研诚信严重失信行为数据库，并在科技项目申报、政府采购、财政资金支持、表彰奖励等方面依法依规实施联合惩戒。
-/

/- 全文。严重违反科技活动管理规范的组织和个人按规定记入科研诚信严重失信数据库，并在所列方面依法依规实施联合惩戒。 -/
def seriousIntegrityEntry26 (organization individual seriousViolation : Bool) : Bool :=
  (organization || individual) && seriousViolation

def jointDiscipline26 (entry lawful coveredField : Bool) : Bool :=
  entry && lawful && coveredField

theorem seriousOrganizationEntry26 : seriousIntegrityEntry26 true false true = true := rfl
example : seriousIntegrityEntry26 false true true = true := rfl
example : seriousIntegrityEntry26 true false false = false := rfl
example : jointDiscipline26 true true true = true := rfl
example : jointDiscipline26 true false true = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市企业科技创新促进条例».Extra26
