import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十一条（节选）　一九八七年一月一日以前，乡（镇）村公共设施、公益事业使用农民集体所有的土地，乡（镇）办属于乡（镇）农民集体所有，村办属于村农民集体所有。
集体公共事业用地归属
-/
-- 集体公共事业用地归属。一九八七年元旦以前的适用条件已核实，乡镇办对应乡镇农民集体，村办对应村农民集体。
def ruralTitle_a790cf29f769_11 (preCutoff collectiveLand publicUse townshipRun townshipTitle : Bool)  : Bool :=
  preCutoff && collectiveLand && publicUse && (townshipRun == townshipTitle)
theorem rule_a790cf29f769_11 : ruralTitle_a790cf29f769_11 true true true true true = true ∧ ruralTitle_a790cf29f769_11 true true true true false = false := by decide
example : ruralTitle_a790cf29f769_11 true true true true true = true := by decide
example : ruralTitle_a790cf29f769_11 true true true false false = true := by decide
example : ruralTitle_a790cf29f769_11 true true true true false = false := by decide
example : ruralTitle_a790cf29f769_11 false true true false false = false := by decide
example : ruralTitle_a790cf29f769_11 true false true true true = false := by decide

end LocalLaw.Supplement
