import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十九条（节选）　在使用前应当按照国家有关质量标准进行检验合格后，方可使用。
明示必要前提与行为顺序
-/
def check_e7d249ff2f7c_19 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用" && (condition "在使用前应当按照国家有关质量标准进行检验合格后" == .yes)
theorem rule_e7d249ff2f7c_19 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e7d249ff2f7c_19 s f linked = true ↔ linked = true ∧ s "使用" = true ∧ f "在使用前应当按照国家有关质量标准进行检验合格后" = .yes := by
  simp [check_e7d249ff2f7c_19, and_assoc]
example : check_e7d249ff2f7c_19 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e7d249ff2f7c_19 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e7d249ff2f7c_19 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e7d249ff2f7c_19 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
