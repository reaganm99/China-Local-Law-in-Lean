import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十五条（节选）　收费公路交工验收合格方可收费。
明示必要前提与行为顺序
-/
def check_98c9515980b5_35 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "收费" && (condition "收费公路交工验收合格" == .yes)
theorem rule_98c9515980b5_35 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_98c9515980b5_35 s f linked = true ↔ linked = true ∧ s "收费" = true ∧ f "收费公路交工验收合格" = .yes := by
  simp [check_98c9515980b5_35, and_assoc]
example : check_98c9515980b5_35 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_98c9515980b5_35 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_98c9515980b5_35 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_98c9515980b5_35 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十五条（节选）　道路运输从业人员一年内被投诉服务质量事件三次以上、经查证属实的，交通运输主管部门应当暂停其从业资格，收回从业资格证件，重新学习考试合格的，方可继续从事道路运输经营活动。
明示必要前提与行为顺序
-/
def check_853061e5b1f4_55 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "继续从事道路运输经营活动" && (condition "道路运输从业人员一年内被投诉服务质量事件三次以上、经查证属实的，交通运输主管部门应当暂停其从业资格，收回从业资格证件，重新学习考试合格的" == .yes)
theorem rule_853061e5b1f4_55 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_853061e5b1f4_55 s f linked = true ↔ linked = true ∧ s "继续从事道路运输经营活动" = true ∧ f "道路运输从业人员一年内被投诉服务质量事件三次以上、经查证属实的，交通运输主管部门应当暂停其从业资格，收回从业资格证件，重新学习考试合格的" = .yes := by
  simp [check_853061e5b1f4_55, and_assoc]
example : check_853061e5b1f4_55 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_853061e5b1f4_55 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_853061e5b1f4_55 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_853061e5b1f4_55 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
