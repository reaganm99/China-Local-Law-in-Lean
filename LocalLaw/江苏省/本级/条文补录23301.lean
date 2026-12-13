import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第十九条（节选）　处分共有不动产申请登记，应当经占份额三分之二以上的按份共有人或者全体共同共有人共同申请，但共有人另有约定的除外。
但书及除外情形与一般规则
-/
def check_4b6702646b86_19 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "处分共有不动产申请登记，应当经占份额三分之二以上的按份共有人或者全体共同共有人共同申请" && (condition "共有人另有约定的" == .no)
theorem rule_4b6702646b86_19 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_4b6702646b86_19 s f linked = true ↔ linked = true ∧ s "处分共有不动产申请登记，应当经占份额三分之二以上的按份共有人或者全体共同共有人共同申请" = true ∧ f "共有人另有约定的" = .no := by
  simp [check_4b6702646b86_19, and_assoc]
example : check_4b6702646b86_19 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_4b6702646b86_19 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_4b6702646b86_19 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_4b6702646b86_19 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十五条（节选）　农业机械新产品在正式投入生产前，应当经过法定的鉴定机构检验合格，取得鉴定证书后，方可投入生产。
明示必要前提与行为顺序
-/
def check_6b293e4f4efd_15 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "投入生产" && (condition "农业机械新产品在正式投入生产前，应当经过法定的鉴定机构检验合格，取得鉴定证书后" == .yes)
theorem rule_6b293e4f4efd_15 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_6b293e4f4efd_15 s f linked = true ↔ linked = true ∧ s "投入生产" = true ∧ f "农业机械新产品在正式投入生产前，应当经过法定的鉴定机构检验合格，取得鉴定证书后" = .yes := by
  simp [check_6b293e4f4efd_15, and_assoc]
example : check_6b293e4f4efd_15 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_6b293e4f4efd_15 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_6b293e4f4efd_15 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_6b293e4f4efd_15 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十七条（节选）　达到国家规定的排放标准后，方可排入污水处理系统。
明示必要前提与行为顺序
-/
def check_68c7c935e7ba_37 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "排入污水处理系统" && (condition "达到国家规定的排放标准后" == .yes)
theorem rule_68c7c935e7ba_37 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_68c7c935e7ba_37 s f linked = true ↔ linked = true ∧ s "排入污水处理系统" = true ∧ f "达到国家规定的排放标准后" = .yes := by
  simp [check_68c7c935e7ba_37, and_assoc]
example : check_68c7c935e7ba_37 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_68c7c935e7ba_37 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_68c7c935e7ba_37 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_68c7c935e7ba_37 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第七条（节选）　特种设备生产单位和特种设备检验、检测机构应当依法经许可、核准后，方可从事相关活动。
明示必要前提与行为顺序
-/
def check_0f7841316b79_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事相关活动" && (condition "特种设备生产单位和特种设备检验、检测机构应当依法经许可、核准后" == .yes)
theorem rule_0f7841316b79_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0f7841316b79_7 s f linked = true ↔ linked = true ∧ s "从事相关活动" = true ∧ f "特种设备生产单位和特种设备检验、检测机构应当依法经许可、核准后" = .yes := by
  simp [check_0f7841316b79_7, and_assoc]
example : check_0f7841316b79_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_0f7841316b79_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_0f7841316b79_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0f7841316b79_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十二条（节选）　未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息，但国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的除外。
但书及除外情形与一般规则
-/
def check_1e7b9c7ee0a1_62 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息" && (condition "国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的" == .no)
theorem rule_1e7b9c7ee0a1_62 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1e7b9c7ee0a1_62 s f linked = true ↔ linked = true ∧ s "未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息" = true ∧ f "国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的" = .no := by
  simp [check_1e7b9c7ee0a1_62, and_assoc]
example : check_1e7b9c7ee0a1_62 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_1e7b9c7ee0a1_62 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_1e7b9c7ee0a1_62 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1e7b9c7ee0a1_62 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
