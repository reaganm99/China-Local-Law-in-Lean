import Std

/- 《上海市地方金融监督管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-04-10，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
-/

namespace LocalLaw.«上海市».«本级».«上海市地方金融监督管理条例»

/- 原文
第二十五条　市地方金融监管部门应当在官方网站、"一网通办"等政务平台，公布地方金融组织设立、变更、终止和业务范围、行业运行监测等信息。
-/

/- 全文。市金融监管机关通过政务平台公开地方金融组织及行业运行相关信息。 -/
def financialRegulatorDisclosure25 (cityFinancialRegulator officialGovernmentPlatform establishment change termination businessScope marketMonitoring : Bool) : Bool := cityFinancialRegulator && officialGovernmentPlatform && (establishment || change || termination || businessScope || marketMonitoring)
theorem financialRegulatorDisclosure25Positive : financialRegulatorDisclosure25 true true false false false true false = true := rfl
example : financialRegulatorDisclosure25 true true false false false true false = true := rfl
example : financialRegulatorDisclosure25 true false false false false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市地方金融监督管理条例»
