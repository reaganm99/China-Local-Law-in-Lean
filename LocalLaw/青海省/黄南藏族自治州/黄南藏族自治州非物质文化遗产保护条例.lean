import Std

/- 《黄南藏族自治州非物质文化遗产保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州非物质文化遗产保护条例»

/- 原文
第十一条　境外组织或者个人在自治州行政区域内进行非物质文化遗产调查，应当经省人民政府文化和旅游主管部门批准，并自调查结束之日起三十日内，向省人民政府文化和旅游主管部门提交调查报告和调查中取得的实物图片、资料复制件。
境外组织在自治州行政区域内进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
-/

/- 境外主体在自治州行政区域内进行非物质文化遗产调查。须经省级文化和旅游主管部门批准并在调查结束后三十日内向该部门提交报告和规定材料，境外组织另须与境内非物质文化遗产学术研究机构合作。 -/
def overseasSurveyCompliant (isOrganization provincialApproval reportToProvince
    objectImages documentCopies domesticResearchPartner : Bool) (elapsedDays : Nat) : Bool :=
  provincialApproval && reportToProvince && objectImages && documentCopies &&
    decide (elapsedDays ≤ 30) && (!isOrganization || domesticResearchPartner)

theorem overseasSurveyRequirements {isOrganization approval report images copies partner : Bool}
    {days : Nat}
    (h : overseasSurveyCompliant isOrganization approval report images copies partner days = true) :
    approval = true ∧ report = true ∧ images = true ∧ copies = true ∧
      days ≤ 30 ∧ (isOrganization = true → partner = true) := by
  simp only [overseasSurveyCompliant, Bool.and_eq_true] at h
  rcases h with ⟨⟨⟨⟨⟨approved, reported⟩, pictured⟩, copied⟩, timely⟩, cooperation⟩
  refine ⟨approved, reported, pictured, copied, of_decide_eq_true timely, ?_⟩
  intro organization
  simpa [organization] using cooperation

example : overseasSurveyCompliant true true true true true true 30 = true := by decide
example : overseasSurveyCompliant true true true true true false 30 = false := by decide
example : overseasSurveyCompliant false true true true true false 31 = false := by decide

/- 原文
第十三条　公民、法人和其他组织可以向自治州、县（市）人民政府文化和旅游主管部门提出列入本级非物质文化遗产代表性项目名录的建议或申请。申请主体为非申请项目传承人的，应当获得申请项目传承人的书面授权。
-/

/- 向州或县（市）文化和旅游主管部门申请列入本级代表性项目名录的书面授权条件。申请主体不是申请项目传承人时，须取得申请项目传承人的书面授权。 -/
def meetsProjectApplicationAuthorization
    (isProjectBearer writtenAuthorizationFromProjectBearer : Bool) : Bool :=
  isProjectBearer || writtenAuthorizationFromProjectBearer

theorem nonBearerNeedsWrittenAuthorization {bearer authorized : Bool}
    (nonBearer : bearer = false)
    (h : meetsProjectApplicationAuthorization bearer authorized = true) :
    authorized = true := by
  simpa [meetsProjectApplicationAuthorization, nonBearer] using h

example : meetsProjectApplicationAuthorization false true = true := by decide
example : meetsProjectApplicationAuthorization false false = false := by decide
example : meetsProjectApplicationAuthorization true false = true := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州非物质文化遗产保护条例»
