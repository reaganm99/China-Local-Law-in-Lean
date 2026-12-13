import Std

/- 《莆田市城市生态绿心保护条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市城市生态绿心保护条例»

/- 原文
第十七条　林业、水行政、农业农村、园林主管部门和镇人民政府（街道办事处）应当按照各自职责，加强绿心北洋平原河岸荔枝林带的补植补种和病虫害防治工作，保护“荔林水乡”景观。
鼓励和支持在绿心南洋平原河岸以梅花为主树种进行种植，形成集中连片的梅花林带。
除生态保护修复设施建设、抚育更新和安全需要外，不得采伐绿心的荔枝林和梅花林。因以上情况确需采伐的，应当依法办理审批手续。
园林主管部门和镇人民政府（街道办事处）应当对绿心林带进行花化、彩化、香化，形成多层次、多季节、多色彩的植物群落景观。
-/

/- 绿心荔枝林和梅花林采伐审批。因规定例外确需采伐的应当依法办理审批手续 -/
inductive FellingReason where
  | restorationFacility | tendingRenewal | safety | other

def meetsFellingConditions (needed approved : Bool) : FellingReason → Bool
  | .restorationFacility | .tendingRenewal | .safety => needed && approved
  | .other => false

theorem exceptionRequiresApproval (reason : FellingReason) :
    meetsFellingConditions true false reason = false := by
  cases reason <;> rfl

example : meetsFellingConditions true true .tendingRenewal = true := rfl
example : meetsFellingConditions true true .other = false := rfl

/- 原文
第十九条　绿心耕地应当优先划为永久基本农田。划为永久基本农田的耕地应当占绿心耕地的百分之八十以上。
市、区人民政府应当推进绿心农村土地流转工作，扶持发展多种形式的适度规模经营。
农业农村主管部门和镇人民政府（街道办事处）应当引导农业生产者科学施肥用药，推广农作物病虫害绿色防控和测土配方施肥等先进技术，防治土壤污染。
-/

/- 永久基本农田占比。划定为永久基本农田的耕地应至少占绿心耕地百分之八十，面积采用相同单位 -/
def meetsFarmlandMinimum (permanent total : Nat) : Bool :=
  decide (0 < total ∧ permanent ≤ total ∧ 80 * total ≤ 100 * permanent)

theorem exactEightyPercentMeetsMinimum : meetsFarmlandMinimum 80 100 = true := by decide

example : meetsFarmlandMinimum 4 5 = true := by decide
example : meetsFarmlandMinimum 79 100 = false := by decide

/- 原文
第三十二条　本条例自2020年10月1日起施行。
-/

/- 施行日。以八位公历日期编码表示原文施行起点2020年10月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (date : Nat) : Bool :=
  decide (20201001 ≤ date)

theorem commencementIncludesOctoberFirst : onOrAfterCommencement 20201001 = true := by decide

example : onOrAfterCommencement 20201002 = true := by decide
example : onOrAfterCommencement 20200930 = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市城市生态绿心保护条例»
