import Std

/- 《上海市母婴保健条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285c95af1bd5
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
-/

namespace LocalLaw.«上海市».«本级».«上海市母婴保健条例»

/- 原文
第四十三条　本市成立上海市母婴保健医学技术鉴定委员会。
市母婴保健医学技术鉴定委员会依法对医疗保健机构作出的有异议的婚前医学检查、遗传病诊断和产前诊断结果进行医学技术鉴定。
-/

/- 鉴定权限和受理范围。市母婴保健鉴定委员会依法受理医疗保健机构作出的法定有异议结果。 -/
def maternalChildDisputedResult43 (municipalAssessmentCommittee medicalInstitutionResult contested premaritalCheck geneticDiagnosis prenatalDiagnosis : Bool) : Bool := municipalAssessmentCommittee && medicalInstitutionResult && contested && (premaritalCheck || geneticDiagnosis || prenatalDiagnosis)
theorem maternalChildDisputedResult43Positive : maternalChildDisputedResult43 true true true false false true = true := rfl
example : maternalChildDisputedResult43 true true true false false true = true := rfl
example : maternalChildDisputedResult43 true true false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市母婴保健条例»
