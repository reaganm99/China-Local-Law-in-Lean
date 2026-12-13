import Std

/- 《汕头市专利保护和促进条例》
汕头市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市专利保护和促进条例»

/- 原文
第二十九条　市、区（县)人民政府应当加强对专利人才的培养和引进，鼓励教育机构、社会机构提供专利相关知识培训，为专利人才培养提供社会服务。
-/

/- 专利人才的培养和引进。市、区、县人民政府承担加强培养和引进的义务，教育机构和社会机构属于提供相关知识培训与人才培养服务的鼓励对象。 -/
inductive Article29Actor where
  | municipalGovernment | districtGovernment | countyGovernment
  | educationalInstitution | socialInstitution | other

def article29MustStrengthenTrainingAndRecruitment : Article29Actor → Bool
  | .municipalGovernment | .districtGovernment | .countyGovernment => true
  | _ => false

def article29EncouragedTrainingAndSupport : Article29Actor → Bool
  | .educationalInstitution | .socialInstitution => true
  | _ => false

theorem article29MunicipalAndCountyDuties :
    article29MustStrengthenTrainingAndRecruitment .municipalGovernment = true ∧
    article29MustStrengthenTrainingAndRecruitment .countyGovernment = true := ⟨rfl, rfl⟩

example : article29EncouragedTrainingAndSupport .educationalInstitution = true := rfl
example : article29MustStrengthenTrainingAndRecruitment .socialInstitution = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市专利保护和促进条例»
