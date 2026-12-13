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


/- 《通辽市蒙药保护发展条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙药保护发展条例».Extra11

/- 原文
第十一条　市、旗县级人民政府发展改革、财政、工业和信息化、医疗保障、教育、民族事务、人力资源和社会保障、林业和草原、商务等有关部门，按照各自职责，协同做好蒙药保护发展相关工作。
-/

/- 市及旗县有关部门协同职责。相关部门依据各自职责协同做好蒙药保护发展 -/
def mongolianMedicineAgencyCooperation (municipalOrBannerCountyDepartment listedDepartment withinOwnDuties cooperativeWork : Bool) : Bool :=
  municipalOrBannerCountyDepartment && listedDepartment && withinOwnDuties && cooperativeWork

theorem mongolianMedicineAgencyCooperationBoundary :
    mongolianMedicineAgencyCooperation true true true true = true ∧ mongolianMedicineAgencyCooperation true true true false = false := by decide

example : mongolianMedicineAgencyCooperation true true true true = true := by decide
example : mongolianMedicineAgencyCooperation true true true false = false := by decide

/- 原文
第十三条　鼓励蒙药生产企业和医疗机构研制蒙药新药和临床新制剂，改进蒙药及制剂剂型，明确蒙药及制剂成分、药理药效、毒性、不良反应，申请蒙药纳入国家基本药物目录和国家医疗保险目录，申报蒙药非物质文化遗产代表性项目、代表性传承人。
-/

/- 列明行政申请的鼓励。鼓励蒙药生产企业与医疗机构申请列目和申报非遗项目传承人 -/
def mongolianMedicineHeritageApplication (producer medicalInstitution essentialMedicineListing insuranceListing heritageProjectOrInheritorApplication : Bool) : Bool :=
  (producer || medicalInstitution) && (essentialMedicineListing || insuranceListing || heritageProjectOrInheritorApplication)

theorem mongolianMedicineHeritageApplicationBoundary :
    mongolianMedicineHeritageApplication true true true true true = true ∧ mongolianMedicineHeritageApplication false false true true true = false := by decide

example : mongolianMedicineHeritageApplication true true true true true = true := by decide
example : mongolianMedicineHeritageApplication false false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙药保护发展条例».Extra11
