import Std

/- 《厦门市城乡规划条例》
厦门市人民代表大会常务委员会 · 索引公布日 2013-04-03
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市城乡规划条例»

/- 原文
第一条　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，保护历史文化和生态资源，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的保护与空间布局。目的包括协调城乡空间布局和保护历史文化及生态资源 -/
def isArticleOneAim (goal : String) : Bool := ["协调城乡空间布局", "改善人居环境", "保护历史文化和生态资源", "促进城乡经济社会全面协调可持续发展", "加强城乡规划管理"].contains goal

theorem planningIncludesLivingEnvironment : isArticleOneAim "改善人居环境" = true := by decide

example : isArticleOneAim "保护历史文化和生态资源" = true := by decide
example : isArticleOneAim "增加税收" = false := by decide

/- 原文
第七条　市城乡规划主管部门应当建立规划信息公开平台，及时公布依法批准的城乡规划及相关城乡规划信息，但依法不得公开的内容除外。
-/

/- 平台信息公开。依法批准且依法可公开的城乡规划应及时公布 -/
def mustPublishApprovedPlan (approved confidential : Bool) : Bool := approved && !confidential

theorem publicationExceptionControls (approved : Bool) : mustPublishApprovedPlan approved true = false := by cases approved <;> decide

example : mustPublishApprovedPlan true false = true := by decide
example : mustPublishApprovedPlan true true = false := by decide

/- 原文
第二十七条　国家、省、市确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，建设单位应当委托相应资质的城乡规划编制单位出具选址可行性论证报告，经市城乡规划主管部门组织论证，报市人民政府批准后，由市城乡规划主管部门核发项目选址意见书。
-/

/- 规划建设用地范围外的重大建设项目选址程序。相应资质单位的论证报告、市规划主管部门组织论证及市政府批准均属于核发前置程序 -/
def siteSelectionPrerequisites (qualifiedReport planningReview cityApproval : Bool) : Bool := qualifiedReport && planningReview && cityApproval

theorem siteOpinionRequiresCityApproval (report review : Bool) : siteSelectionPrerequisites report review false = false := by cases report <;> cases review <;> decide

example : siteSelectionPrerequisites true true true = true := by decide
example : siteSelectionPrerequisites true true false = false := by decide

/- 原文
第三十八条　建设单位或者个人在建设工程开工前，应当在施工现场设立建设工程规划许可公告牌，对外公示建设工程规划许可证及建设工程设计方案总平面图，并在建设工程竣工验收前，保持公告牌及其内容的完整。
-/

/- 竣工验收前的施工现场公示。公告牌完整且含规划许可证与设计方案总平面图 -/
def completeSiteNotice (boardIntact permitShown layoutShown : Bool) : Bool := boardIntact && permitShown && layoutShown

theorem siteNoticeRequiresLayout (board permit : Bool) : completeSiteNotice board permit false = false := by cases board <;> cases permit <;> decide

example : completeSiteNotice true true true = true := by decide
example : completeSiteNotice true true false = false := by decide

/- 原文
第六十四条　本条例自2013年7月1日起施行。2003年5月29日厦门市第十二届人民代表大会常务委员会第四次会议通过，2003年8月1日福建省第十届人民代表大会常务委员会第四次会议批准，根据2005年4月15日厦门市第十二届人民代表大会常务委员会第十八次会议通过的《厦门市人民代表大会常务委员会关于修改\<厦门市城市规划条例\>和\<厦门市砂、石、土资源管理规定\>的决定》修正，2005年6月2日福建省第十届人民代表大会常务委员会第十七次会议批准的《厦门市城市规划条例》同时废止。
-/

/- 施行日。2013年7月1日起施行，日期输入为有效公历日期的年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterPlanningCommencement (yyyymmdd : Nat) : Bool := decide (20130701 ≤ yyyymmdd)

theorem planningCommencementBoundary : onOrAfterPlanningCommencement 20130701 = true ∧ onOrAfterPlanningCommencement 20130630 = false := by decide

example : onOrAfterPlanningCommencement 20130701 = true := by decide
example : onOrAfterPlanningCommencement 20130630 = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市城乡规划条例»
