import Std

/- 《上海市检验检测条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
-/

namespace LocalLaw.«上海市».«本级».«上海市检验检测条例»

/- 原文
第二十七条　检验检测机构申请以计量认证为前置条件的资质许可的，资质许可部门应当依法采信计量认证结果，对相同内容不再重复考核，但发现检验检测机构不再符合计量认证规定的除外。
前款所称计量认证，是指根据《中华人民共和国计量法》及其实施细则的规定，对检验检测机构的基本条件和技术能力是否符合法定要求实施的资质许可。
-/

/- 全文。资质部门依法采信计量认证结果且同一内容不重复考核，发现不再合规者除外。 -/
def testingCertificationReuse27 (testingInstitution qualifyingApplication prerequisiteCertification sameContent noLongerQualified : Bool) : Bool := testingInstitution && qualifyingApplication && prerequisiteCertification && sameContent && !noLongerQualified
theorem testingCertificationReuse27Positive : testingCertificationReuse27 true true true true false = true := rfl
example : testingCertificationReuse27 true true true true false = true := rfl
example : testingCertificationReuse27 true true true true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市检验检测条例»
