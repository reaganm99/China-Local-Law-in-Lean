import Std

/- 《宁波市经营燃放烟花爆竹安全管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定»

/- 原文
第七条　机关、团体、企事业单位和其他组织，应当开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
中小学校应当对学生进行文明、安全燃放烟花爆竹的教育。
广播、电视、报刊等新闻媒体，应当做好烟花爆竹安全管理的公益性宣传教育工作。
基层群众性自治组织应当协助有关部门做好经营、燃放烟花爆竹的安全管理工作，及时向有关部门报告烟花爆竹安全隐患。
-/

/- 第七条前三款宣传教育。按组织、中小学校、新闻媒体三类主体分别建模一般宣传教育、学生教育和公益宣传教育，主体可以兼具多个身份。 -/
structure PublicityDuties where
  generalEducation : Bool
  studentEducation : Bool
  publicInterestEducation : Bool
  deriving DecidableEq

def publicityDuties (isOrganization isPrimaryOrSecondarySchool isNewsMedia : Bool) :
    PublicityDuties :=
  ⟨isOrganization, isPrimaryOrSecondarySchool, isNewsMedia⟩

theorem mediaOrganizationKeepsBothDuties (isPrimaryOrSecondarySchool : Bool) :
    publicityDuties true isPrimaryOrSecondarySchool true =
      ⟨true, isPrimaryOrSecondarySchool, true⟩ := rfl

example : (publicityDuties true false true).publicInterestEducation = true := by decide
example : (publicityDuties true false true).studentEducation = false := by decide
example : (publicityDuties true true false).studentEducation = true := by decide

/- 原文
第十六条　违反本规定受到行政处罚，依照《浙江省公共信用信息管理条例》规定属于不良信息的，应当记入有关单位、个人信用档案。
-/

/- 第十六条行政处罚信用记录。违反本规定受到行政处罚且依法属于不良信息的，须记入有关单位、个人信用档案。 -/
def mustRecordInCreditFile (violation penalized adverseUnderCreditRules : Bool) : Bool :=
  violation && penalized && adverseUnderCreditRules

theorem creditEntryRequiresPenaltyAndClassification (violation penalized adverseUnderCreditRules : Bool)
    (recordRequired : mustRecordInCreditFile violation penalized adverseUnderCreditRules = true) :
    penalized = true ∧ adverseUnderCreditRules = true := by
  simp [mustRecordInCreditFile, Bool.and_eq_true] at recordRequired
  exact ⟨recordRequired.1.2, recordRequired.2⟩

example : mustRecordInCreditFile true true true = true := by decide
example : mustRecordInCreditFile true true false = false := by decide
example : mustRecordInCreditFile true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定»
