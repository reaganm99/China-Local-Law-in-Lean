import Std

/- 《扬州市扬尘污染防治条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市扬尘污染防治条例»

/- 原文
第十一条　工程施工单位应当承担扬尘污染防治直接责任，采取下列防治措施：
（一）制定具体的施工扬尘污染防治实施方案。从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，报负有扬尘污染防治监督管理职责的主管部门备案；
（二）根据施工扬尘污染防治实施方案，落实扬尘污染防治措施；
（三）扬尘污染防治费用专款专用，不得挪作他用；
（四）在施工工地出入口等显著位置公示扬尘污染防治措施、负责人、监督管理部门等信息。
-/

/- 第一项备案要求。已知从事所列施工类别之一即触发施工扬尘污染防治实施方案备案要求 -/
def listedPlanFilingRequired (building municipalInfrastructure riverWork demolition : Bool) : Bool :=
  building || municipalInfrastructure || riverWork || demolition

theorem river_work_requires_plan_filing (building municipalInfrastructure demolition : Bool) :
    listedPlanFilingRequired building municipalInfrastructure true demolition = true := by
  simp [listedPlanFilingRequired]

example : listedPlanFilingRequired false false true false = true := by decide
example : listedPlanFilingRequired false false false false = false := by decide

/- 原文
第三十八条　企业事业单位和其他生产经营者违反本条例规定，未对建筑施工或者贮存易产生扬尘的物料采取有效措施防治扬尘污染，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
-/

/- 按日连续处罚条件。对条文所指生产经营者，经罚款并责令改正后，继续违法、拒不改正、拒绝复查或阻挠复查任一情形触发按日连续处罚的适用条件 -/
def dailyFineEligible (qualifyingDustViolation fined orderedToCorrect continued refusedCorrection
    refusedInspection obstructedInspection : Bool) : Bool :=
  qualifyingDustViolation && fined && orderedToCorrect &&
    (continued || refusedCorrection || refusedInspection || obstructedInspection)

theorem daily_fine_requires_correction_order
    (violation fined continued refusedCorrection refusedInspection obstructedInspection : Bool) :
    dailyFineEligible violation fined false continued refusedCorrection
      refusedInspection obstructedInspection = false := by
  simp [dailyFineEligible]

example : dailyFineEligible true true true false false false true = true := by decide
example : dailyFineEligible true true true false false false false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市扬尘污染防治条例»
