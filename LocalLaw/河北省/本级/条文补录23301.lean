import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第四十条（节选）　从事建筑工程质量监督的机构应当经国务院建设行政主管部门或者省建设行政主管部门考核合格后，方可实施质量监督。
明示必要前提与行为顺序
-/
def check_71241f330ea1_40 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "实施质量监督" && (condition "从事建筑工程质量监督的机构应当经国务院建设行政主管部门或者省建设行政主管部门考核合格后" == .yes)
theorem rule_71241f330ea1_40 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_71241f330ea1_40 s f linked = true ↔ linked = true ∧ s "实施质量监督" = true ∧ f "从事建筑工程质量监督的机构应当经国务院建设行政主管部门或者省建设行政主管部门考核合格后" = .yes := by
  simp [check_71241f330ea1_40, and_assoc]
example : check_71241f330ea1_40 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_71241f330ea1_40 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_71241f330ea1_40 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_71241f330ea1_40 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十六条（节选）　村镇居民新建、改建、扩建住宅，开工前应当持宅院平面示意图或者二层以上住宅的设计图纸，向乡级人民政府或由其委托的村民委员会提出开工申请，经审查批准并现场定位确定标高后，方可开工。
明示必要前提与行为顺序
-/
def check_b963c3a0416f_26 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开工" && (condition "村镇居民新建、改建、扩建住宅，开工前应当持宅院平面示意图或者二层以上住宅的设计图纸，向乡级人民政府或由其委托的村民委员会提出开工申请，经审查批准并现场定位确定标高后" == .yes)
theorem rule_b963c3a0416f_26 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_b963c3a0416f_26 s f linked = true ↔ linked = true ∧ s "开工" = true ∧ f "村镇居民新建、改建、扩建住宅，开工前应当持宅院平面示意图或者二层以上住宅的设计图纸，向乡级人民政府或由其委托的村民委员会提出开工申请，经审查批准并现场定位确定标高后" = .yes := by
  simp [check_b963c3a0416f_26, and_assoc]
example : check_b963c3a0416f_26 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_b963c3a0416f_26 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_b963c3a0416f_26 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_b963c3a0416f_26 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
