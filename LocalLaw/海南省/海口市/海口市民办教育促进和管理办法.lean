import Std

/- 《海口市民办教育促进和管理办法》
海口市人民代表大会常务委员会 · 索引公布日 2006-10-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
-/

namespace LocalLaw.«海南省».«海口市».«海口市民办教育促进和管理办法»

/- 原文
第二条　本市行政区域内，国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办中小学、幼儿园、中等职业技术学校、职业资格培训和职业技能培训等学校及其他文化教育机构的活动，适用本办法。
-/

/- 适用范围。本市内由国家机构以外的社会组织或个人用非国家财政性经费面向社会举办文化教育机构。 -/
inductive Organizer where
  | nonStateOrganization | individual | stateAgency
  deriving DecidableEq

def applies (inCity nonStateFunding openToPublic culturalOrEducational : Bool)
    (organizer : Organizer) : Bool :=
  inCity && nonStateFunding && openToPublic && culturalOrEducational &&
    (organizer == .nonStateOrganization || organizer == .individual)

theorem stateFundingPrecludesCoverage (inCity openToPublic culturalOrEducational : Bool)
    (organizer : Organizer) :
    applies inCity false openToPublic culturalOrEducational organizer = false := by
  simp [applies]

example : applies true true true true .individual = true := by decide
example : applies true true true true .stateAgency = false := by decide

end LocalLaw.«海南省».«海口市».«海口市民办教育促进和管理办法»
