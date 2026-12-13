import Std

/- 《襄阳市城市建筑垃圾治理条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市城市建筑垃圾治理条例»

/- 原文
第十六条　市、县（市、区）人民政府及开发区管委会，应当依法保障建筑垃圾固定消纳场的用地需求。经规划确定的建筑垃圾消纳场（回填除外）建设用地应依法办理用地手续，未经法定程序，不得改变用途。
-/

/- 规划确定的建筑垃圾消纳场建设用地。经规划确定且并非用于回填的消纳场建设用地应依法办理手续，未经法定程序不得改变用途。 -/
def landUseChangeProhibited (planned backfill legalProcess : Bool) : Bool :=
  planned && !backfill && !legalProcess

theorem plannedSiteChangeNeedsLegalProcess :
    landUseChangeProhibited true false false = true := by decide

example : landUseChangeProhibited true false true = false := by decide
example : landUseChangeProhibited true true false = false := by decide

/- 原文
第二十二条　建设单位、拆除工程组织实施单位，应当在编制建设工程概算、预算时，专项列支建筑垃圾的运输处置费用；在工程招标文件和建设工程合同中，明确施工现场建筑垃圾管理责任和措施。
-/

/- 建筑垃圾费用及施工现场管理事项。建设单位和拆除工程组织实施单位应在工程概算、预算专项列支运输处置费，在招标文件和工程合同明确管理责任与措施。 -/
def documentationComplies (builder demolitionOrganizer estimateItem budgetItem
    tenderTerms contractTerms : Bool) : Bool :=
  !(builder || demolitionOrganizer) || (estimateItem && budgetItem && tenderTerms && contractTerms)

theorem demolitionOrganizerMissingAllRequirements :
    documentationComplies false true false false false false = false := by decide

example : documentationComplies true false true true true true = true := by decide
example : documentationComplies true false true true false true = false := by decide

/- 原文
第二十六条　因抢险、救灾等应急施工及建筑垃圾日产生量不足五立方米的房屋装饰装修和户外零星施工，不适用本条例第二十三条、第二十五条的规定，但业主或者施工单位应当采取必要的围蔽降尘等污染防治措施，并在施工结束后四十八小时内将建筑垃圾处置完毕。
-/

/- 应急施工及少量建筑垃圾施工。应急施工或日产生量不足五立方米的指定施工不适用第二十三条、第二十五条，仍应采取必要防污措施并于结束后四十八小时内处置完毕。 -/
def exemptFromArticles23And25 (emergency renovationOrMinorOutdoor : Bool)
    (dailyCubicMetres : Rat) : Bool :=
  emergency || (renovationOrMinorOutdoor && decide (dailyCubicMetres < 5))

def remainingDutiesMet (pollutionMeasures : Bool) (elapsedHours : Nat) : Bool :=
  pollutionMeasures && decide (elapsedHours ≤ 48)

theorem fiveCubicMetresIsOutsideSmallWorkExemption :
    exemptFromArticles23And25 false true 5 = false := by decide

example : exemptFromArticles23And25 false true 4 = true := by decide
example : exemptFromArticles23And25 true false 9 = true := by decide
example : remainingDutiesMet true 48 = true := by decide
example : remainingDutiesMet true 49 = false := by decide

/- 原文
第三十二条　建筑垃圾消纳场达到原设计容量或者因其他原因无法继续受纳建筑垃圾的，应当在停止受纳三十日前向所在县（市、区）、开发区管委会城市管理部门提出申请，经依法批准后向社会公告，并采取生态修复措施，防止污染环境。
-/

/- 消纳场停止受纳建筑垃圾。达到原设计容量或因其他原因不能继续受纳时，应提前三十日申请，经批准后公告并采取生态修复措施。 -/
def closureRequirementsMet (atCapacity otherwiseUnable approved announcedAfterApproval
    ecologicalRestoration : Bool) (applicationLeadDays : Nat) : Bool :=
  !(atCapacity || otherwiseUnable) ||
    (decide (30 ≤ applicationLeadDays) && approved && announcedAfterApproval &&
      ecologicalRestoration)

theorem twentyNineDaysFailsAdvanceNotice :
    closureRequirementsMet true false true true true 29 = false := by decide

example : closureRequirementsMet false true true true true 30 = true := by decide
example : closureRequirementsMet true false false true true 30 = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市城市建筑垃圾治理条例»
