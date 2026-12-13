import Std

/- 《阜阳市优化营商环境条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市优化营商环境条例»

/- 原文
第二十七条　建立健全市、县、乡、村四级政务服务体系，推动政务服务向基层延伸。政务服务体系应当标准化、规范化、便利化，实行同一政务服务事项全市同一办理标准、线上线下同一服务标准。
政务服务事项（包括垂直管理部门事项）以及关联的公用事业服务事项、行政事业性收费、税费减免等依申请办理的事项，除对场地、保密有特殊要求的外，应当全部进驻政务服务中心集中办理。
有关单位应当赋予派驻人员充分的行政审批权限，实现受理、审批、办结一站式服务。
-/

/- 第二款。列入第二款范围的依申请办理事项，除有特殊场地要求或者特殊保密要求外，须进驻政务服务中心。 -/
def requiresServiceCenter (inScope onApplication siteException secrecyException : Bool) : Bool :=
  inScope && onApplication && !siteException && !secrecyException

theorem specialRequirementsExcludeMandatoryEntry
    (inScope onApplication siteException secrecyException : Bool)
    (h : siteException = true ∨ secrecyException = true) :
    requiresServiceCenter inScope onApplication siteException secrecyException = false := by
  rcases h with h | h
  · simp [requiresServiceCenter, h]
  · simp [requiresServiceCenter, h]

example : requiresServiceCenter true true false false = true := by decide
example : requiresServiceCenter true true false true = false := by decide

/- 原文
第三十九条　市、县（市、区）人民政府应当健全惠企政策直达机制，按照谁制定、谁落实的原则，依托皖企通等平台，及时发布解读各类惠企政策，合理设置并公开申请条件，简化申报手续，实现政策动态管理、服务精确推送、政策及时兑现、数据辅助决策等。
建立惠企政策免申即享制度，市、县（市、区）人民政府及有关部门应当及时公布免申即享清单，对符合条件的企业免予申报、直接享受政策。
-/

/- 第二款。主管机关须及时公布免申即享清单，并对符合条件的企业免予申报、直接兑现相应政策。 -/
def meetsDirectBenefitDuties
    (publishedOnTime eligible applicationWaived directBenefit : Bool) : Bool :=
  publishedOnTime && (!eligible || (applicationWaived && directBenefit))

theorem applicationRequirementDefeatsDirectBenefitCompliance
    (publishedOnTime directBenefit : Bool) :
    meetsDirectBenefitDuties publishedOnTime true false directBenefit = false := by
  simp [meetsDirectBenefitDuties]

example : meetsDirectBenefitDuties true true true true = true := by decide
example : meetsDirectBenefitDuties true true false true = false := by decide

/- 原文
第四十七条　建立营商环境投诉维权机制，任何单位和个人均可以通过12345政务服务便民热线、创优营商环境为企服务平台等，对营商环境方面的问题进行投诉举报。接到举报的有关部门应当依法处理，及时将处理情况告知举报人，并对举报人信息予以保密。
-/

/- 举报处理义务。有关部门接到举报后须依法处理、及时告知处理情况并保护举报人信息。 -/
def meetsBusinessReportDuties (received handledLawfully informedOnTime keptConfidential : Bool) :
    Bool :=
  !received || (handledLawfully && informedOnTime && keptConfidential)

theorem reportProcessingStillRequiresConfidentiality
    (handledLawfully informedOnTime : Bool)
    (h : meetsBusinessReportDuties true handledLawfully informedOnTime false = true) :
    False := by
  simp [meetsBusinessReportDuties] at h

example : meetsBusinessReportDuties true true true true = true := by decide
example : meetsBusinessReportDuties true true true false = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市优化营商环境条例»


/- 《阜阳市优化营商环境条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市优化营商环境条例».Extra33

/- 原文
第三十三条　执行统一的测绘测量技术标准和成果形式，分阶段整合规划、土地、房产、绿化、人防、消防等测绘测量事项，实现同一阶段一次委托、成果共享，避免对同一标的物重复测绘测量。
-/

/- 分阶段整合测绘测量事项。统一技术标准和成果形式，分阶段整合有关事项；每个阶段委托一次并共享成果，且避免同一标的物重复测绘测量。对有测绘测量任务的单一阶段检验委托次数，另检验方案是否安排重复测量。 -/
def integratedSurveyStage (uniformTechnicalStandards uniformDeliverableFormat
    integratedByStage : Bool) (commissions : Nat)
    (resultsShared repeatsSurveyOfSameObject : Bool) : Bool :=
  uniformTechnicalStandards && uniformDeliverableFormat && integratedByStage &&
    (commissions == 1) && resultsShared && !repeatsSurveyOfSameObject

theorem twoCommissionsInStageFail (standards format integrated shared repeated : Bool) :
    integratedSurveyStage standards format integrated 2 shared repeated = false := by
  cases standards <;> cases format <;> cases integrated <;> rfl

example : integratedSurveyStage true true true 1 true false = true := by decide
example : integratedSurveyStage true true true 1 true true = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市优化营商环境条例».Extra33
