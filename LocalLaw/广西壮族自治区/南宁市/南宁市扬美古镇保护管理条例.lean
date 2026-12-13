import Std

/- 《南宁市扬美古镇保护管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市扬美古镇保护管理条例»

/- 原文
第十七条　江南区人民政府应当划定古镇保护范围内禁止或者限制燃放烟花爆竹的区域、时段，并向社会公布。
在古镇保护范围内，不得储存烟花爆竹。
在禁止燃放烟花爆竹的区域内，不得销售、燃放烟花爆竹。
-/

/- 江南区人民政府划定区域和时段并向社会公布的职责。保护范围内的禁止或限制燃放安排须划定区域、时段并公布 -/
def designationDutyMet (areasDesignated periodsDesignated publiclyAnnounced : Bool) : Bool :=
  areasDesignated && periodsDesignated && publiclyAnnounced

theorem unpublishedDesignationIncomplete (areas periods : Bool) :
    designationDutyMet areas periods false = false := by
  cases areas <;> cases periods <;> rfl

example : designationDutyMet true true true = true := rfl
example : designationDutyMet true false true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市扬美古镇保护管理条例»
