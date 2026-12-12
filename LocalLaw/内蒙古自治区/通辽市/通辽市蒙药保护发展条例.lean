import Std

/- 《通辽市蒙药保护发展条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙药保护发展条例»

/- 原文
第四条　蒙医药是中医药的重要组成部分。
蒙药保护发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持标准化、市场化，传承精华、守正创新，发挥蒙药的特色优势，为全民健康服务。
-/

/- 蒙药保护发展方针。仅建模坚持标准化、市场化这两项并列方针。 -/
def policyPairSatisfied (standardization marketization : Bool) : Bool :=
  standardization && marketization

theorem standardization_without_marketization_insufficient :
    policyPairSatisfied true false = false := rfl

example : policyPairSatisfied true true = true := rfl
example : policyPairSatisfied false true = false := rfl

/- 原文
第五条　市、旗县级人民政府应当将蒙药事业纳入国民经济和社会发展规划，制定和落实扶持政策，改革蒙药体制机制，设立蒙药专项经费并列入财政预算，建立部门联席会议制度，打造市域蒙药全产业链，推进蒙药标准化、体系化和信息化建设。
-/

/- 市、旗县级人民政府的蒙药专项经费。专项经费须设立并列入财政预算；仅核查经费事项。 -/
def specialFundingSatisfied (established budgeted : Bool) : Bool :=
  established && budgeted

theorem earmark_without_budget_insufficient :
    specialFundingSatisfied true false = false := rfl

example : specialFundingSatisfied true true = true := rfl
example : specialFundingSatisfied false true = false := rfl

/- 原文
第十二条　蒙药的包装和说明应当以国家通用语言文字为基本的用语用字。
-/

/- 蒙药的包装和说明。包装与说明均以国家通用语言文字为基本用语用字；基本用语由事实输入。 -/
def basicLanguageSatisfied (packageUsesNational instructionsUseNational : Bool) : Bool :=
  packageUsesNational && instructionsUseNational

theorem package_alone_insufficient :
    basicLanguageSatisfied true false = false := rfl

example : basicLanguageSatisfied true true = true := rfl
example : basicLanguageSatisfied false true = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙药保护发展条例»
