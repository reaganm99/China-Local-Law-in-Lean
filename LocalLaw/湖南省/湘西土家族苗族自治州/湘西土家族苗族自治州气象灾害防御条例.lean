import Std

/- 《湘西土家族苗族自治州气象灾害防御条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2019-01-21，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州气象灾害防御条例»

/- 原文
第十四条　【气候可行性论证】编制城乡规划、实施与气候条件密切相关的重点工程项目，应当按照国家强制性评估的要求进行气候可行性论证。
应当进行气候可行性论证的工程项目范围，由州气象主管机构会同相关部门按照有关法律法规和本州行政区域的气象灾害的实际情况确定，并向社会公布。
-/

/- 气候可行性论证。编制城乡规划或者实施与气候条件密切相关的重点工程项目，应按照国家强制性评估要求进行气候可行性论证。 -/
def requiresClimateAssessment (urbanRuralPlanning keyProject climateRelated : Bool) : Bool :=
  urbanRuralPlanning || (keyProject && climateRelated)

theorem climateRelatedKeyProjectRequiresAssessment (planning : Bool) :
    requiresClimateAssessment planning true true = true := by
  cases planning <;> decide

example : requiresClimateAssessment true false false = true := by decide
example : requiresClimateAssessment false true false = false := by decide
example : requiresClimateAssessment false false true = false := by decide

/- 原文
第三十二条　【气象信息传播法律责任】违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，
给予警告，可以处五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
（二）广播、电视、报纸、电信等媒体未按照要求播发、刊登灾害性天气警报和气象灾
害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
-/

/- 气象信息传播处罚及裁量上限。擅自发布有关警报或预警信号、媒体未按要求播发或刊登、传播虚假或非法渠道获取的相关信息，任一行为均可触发气象主管机构的罚款裁量，罚款上限为五万元。 -/
def weatherInformationFineAllowed
    (unauthorizedRelease mediaBreach improperInformation : Bool) (yuan : Nat) : Bool :=
  (unauthorizedRelease || mediaBreach || improperInformation) && decide (yuan ≤ 50000)

theorem unauthorizedReleaseFineBound (yuan : Nat) :
    weatherInformationFineAllowed true false false yuan = true ↔ yuan ≤ 50000 := by
  simp [weatherInformationFineAllowed]

example : weatherInformationFineAllowed false true false 50000 = true := by decide
example : weatherInformationFineAllowed true false false 50001 = false := by decide
example : weatherInformationFineAllowed false false false 100 = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州气象灾害防御条例»


/- 《湘西土家族苗族自治州气象灾害防御条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2019-01-21，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州气象灾害防御条例».Extra35

/- 原文
第三十五条　【实施日期】本条例自2019年3月1日起施行。
-/

/- 施行日。本条例自2019年3月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def weatherArticleInEffectFrom35 (date : Nat) : Bool := decide (20190301 ≤ date)
theorem weatherStart35 : weatherArticleInEffectFrom35 20190301 = true := by decide
example : weatherArticleInEffectFrom35 20190302 = true := by decide
example : weatherArticleInEffectFrom35 20190228 = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州气象灾害防御条例».Extra35
