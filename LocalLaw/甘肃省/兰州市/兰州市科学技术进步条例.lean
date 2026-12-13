import Std

/- 《兰州市科学技术进步条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市科学技术进步条例»

/- 原文
第十八条　市人民政府通过设立专利补助资金等方式鼓励本市组织、个人申报国内外专利。
市人民政府通过设立资助专利技术产业化项目等方式鼓励专利技术的实施。
-/

/- 市人民政府鼓励专利申报与实施的明示措施。专利补助资金面向本市组织和个人的国内外专利申报；专利技术产业化项目资助用于鼓励专利技术实施。 -/
inductive PatentActivity where
  | domesticApplication (localApplicant : Bool)
  | foreignApplication (localApplicant : Bool)
  | implementation

inductive PatentSupportMeasure where
  | applicationSubsidy
  | industrializationProjectFunding

def expresslyEncouragedByMeasure : PatentSupportMeasure → PatentActivity → Bool
  | .applicationSubsidy, .domesticApplication localApplicant => localApplicant
  | .applicationSubsidy, .foreignApplication localApplicant => localApplicant
  | .industrializationProjectFunding, .implementation => true
  | _, _ => false

theorem localIndividualForeignApplicationCovered :
    expresslyEncouragedByMeasure .applicationSubsidy (.foreignApplication true) = true := by decide

example : expresslyEncouragedByMeasure .industrializationProjectFunding .implementation = true := by decide
example : expresslyEncouragedByMeasure .applicationSubsidy (.domesticApplication true) = true := by decide
example : expresslyEncouragedByMeasure .applicationSubsidy (.foreignApplication false) = false := by decide
example : expresslyEncouragedByMeasure .industrializationProjectFunding (.domesticApplication true) = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市科学技术进步条例»
