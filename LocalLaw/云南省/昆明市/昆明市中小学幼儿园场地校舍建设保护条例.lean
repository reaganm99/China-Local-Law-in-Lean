import Std

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d2de191219
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市中小学幼儿园场地校舍建设保护条例»

/- 原文
第二条　本条例所称中小学、幼儿园，包括国家、企业事业单位、社会团体、其他社会组织、公民个人以及中外合作依法举办的全日制普通中学、小学、幼儿园、中等职业学校和特殊教育学校。
-/

/- 学校与幼儿园定义。法定类别的全日制学校或幼儿园须依法举办 -/
def coveredSchoolDefinition (fullTimeListedType lawfullyEstablished : Bool) : Bool :=
  fullTimeListedType && lawfullyEstablished

theorem coveredSchoolDefinitionRequiresFulltimelistedtype (fullTimeListedType lawfullyEstablished : Bool)
    (h : coveredSchoolDefinition fullTimeListedType lawfullyEstablished = true) : fullTimeListedType = true := by
  simp [coveredSchoolDefinition, Bool.and_eq_true] at h
  exact h.1

example : coveredSchoolDefinition true true = true := by decide
example : coveredSchoolDefinition true false = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市中小学幼儿园场地校舍建设保护条例»
