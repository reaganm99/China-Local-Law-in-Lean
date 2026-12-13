import Std

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281850555902
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第八条　县级以上人民政府及其有关部门对在国家通用语言文字工作中做出突出贡献的组织和个人，应当予以表彰、奖励。
-/

/- 突出贡献表彰奖励。县级以上人民政府及其有关部门应当表彰奖励在国家通用语言文字工作中做出突出贡献的组织和个人。 -/
inductive AwardAuthority where
  | government | relevantDepartment | other

def awardRequired (authority : AwardAuthority) (countyOrAbove outstanding : Bool) : Bool :=
  match authority with
  | .government | .relevantDepartment => countyOrAbove && outstanding
  | .other => false

theorem relevantDepartmentAward (countyOrAbove outstanding : Bool) :
    awardRequired .relevantDepartment countyOrAbove outstanding = true ↔
    countyOrAbove = true ∧ outstanding = true := by
  cases countyOrAbove <;> cases outstanding <;> decide

example : awardRequired .relevantDepartment true true = true := by decide
example : awardRequired .government true false = false := by decide
example : awardRequired .other true true = false := by decide

/- 原文
第十五条　国家机关工作人员、教师、高等学校和中等职业学校的学生、编辑、记者、中文字幕制作人员、校对人员及誊印、印章、牌匾、广告制作业文案工作人员的汉字应用水平，应当达到国家规定的等级标准。
-/

/- 院校学生的汉字应用等级。就学生身份分支建模，高等学校和中等职业学校学生的汉字应用水平应当达到国家规定的等级标准。 -/
inductive StudentSchool where
  | higherEducation | secondaryVocational | other

def studentMeetsLevelRule (school : StudentSchool) (meetsNationalLevel : Bool) : Bool :=
  match school with
  | .higherEducation | .secondaryVocational => meetsNationalLevel
  | .other => true

theorem nationalLevelSufficesForStudent (school : StudentSchool) :
    studentMeetsLevelRule school true = true := by
  cases school <;> decide

example : studentMeetsLevelRule .secondaryVocational true = true := by decide
example : studentMeetsLevelRule .higherEducation false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国国家通用语言文字法》办法»
