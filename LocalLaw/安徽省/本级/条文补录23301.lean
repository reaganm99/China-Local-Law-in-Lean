import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十一条（节选）　农村能源产品的生产经营者，须按国家有关规定领取县以上农村能源管理机构核发的全省统一的农村能源产品生产经营许可证和工商行政管理部门核发的营业执照，方可生产经营。
明示必要前提与行为顺序
-/
def check_4d620c48defe_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "生产经营" && (condition "农村能源产品的生产经营者，须按国家有关规定领取县以上农村能源管理机构核发的全省统一的农村能源产品生产经营许可证和工商行政管理部门核发的营业执照" == .yes)
theorem rule_4d620c48defe_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_4d620c48defe_21 s f linked = true ↔ linked = true ∧ s "生产经营" = true ∧ f "农村能源产品的生产经营者，须按国家有关规定领取县以上农村能源管理机构核发的全省统一的农村能源产品生产经营许可证和工商行政管理部门核发的营业执照" = .yes := by
  simp [check_4d620c48defe_21, and_assoc]
example : check_4d620c48defe_21 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_4d620c48defe_21 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_4d620c48defe_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_4d620c48defe_21 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十二条（节选）　任何单位和个人需要在电力设施保护区内进行可能危及电力设施安全的作业时，应当经电力行政主管部门批准并采取安全措施后，方可进行作业。
明示必要前提与行为顺序
-/
def check_d623e5a040e0_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "进行作业" && (condition "任何单位和个人需要在电力设施保护区内进行可能危及电力设施安全的作业时，应当经电力行政主管部门批准并采取安全措施后" == .yes)
theorem rule_d623e5a040e0_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_d623e5a040e0_12 s f linked = true ↔ linked = true ∧ s "进行作业" = true ∧ f "任何单位和个人需要在电力设施保护区内进行可能危及电力设施安全的作业时，应当经电力行政主管部门批准并采取安全措施后" = .yes := by
  simp [check_d623e5a040e0_12, and_assoc]
example : check_d623e5a040e0_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_d623e5a040e0_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_d623e5a040e0_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_d623e5a040e0_12 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
