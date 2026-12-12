import Std

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国义务教育法》办法»

/- 原文
第四条　儿童从年满六周岁起，接受九年义务教育。视力残疾、听力语言残疾、智力残疾的适龄儿童、少年，接受九年义务教育的入学年龄可适当延缓。义务教育阶段普通学校随班就读、普通学校附设特殊教育班和特殊教育学校招生的起始年龄，由县级人民政府教育行政部门确定。
-/

/- 第一款起始年龄与特殊情形。儿童满六周岁起接受九年义务教育，法定三类残疾的适龄儿童少年可适当延缓入学。 -/
def reachedOrdinaryEntryAge (age : Nat) : Bool :=
  decide (6 ≤ age)

def mayDelayEntry (schoolAge visual hearingLanguage intellectual : Bool) : Bool :=
  schoolAge && (visual || hearingLanguage || intellectual)

theorem eligibleChildMayQualifyForDelay :
    reachedOrdinaryEntryAge 6 = true ∧
    mayDelayEntry true true false false = true := by decide

example : reachedOrdinaryEntryAge 5 = false := by decide
example : reachedOrdinaryEntryAge 7 = true := by decide
example : mayDelayEntry true false true false = true := by decide
example : mayDelayEntry true false false false = false := by decide

/- 原文
第五条　各级人民政府应当保障适龄儿童、少年在户籍所在地免试就近入学。义务教育阶段学校不得以任何名义、采取任何形式的选拔性考试录取新生，不得拒收本招生区域范围内或者由教育行政部门统筹安排的符合入学条件的适龄儿童、少年入学。
-/

/- 学校不得拒收的条件。义务教育阶段学校不得拒收符合入学条件且在招生区域内或由教育行政部门统筹安排的适龄儿童少年。 -/
def refusalProhibited (schoolAge entryEligible localArea departmentPlacement : Bool) : Bool :=
  schoolAge && entryEligible && (localArea || departmentPlacement)

theorem placementProtectsEligibleChildOutsideArea :
    refusalProhibited true true false true = true := by decide

example : refusalProhibited true true true false = true := by decide
example : refusalProhibited true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国义务教育法》办法»
