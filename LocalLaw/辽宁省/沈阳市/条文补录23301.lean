import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十八条（节选）　对可以通过国家电子政务外网共享的材料、在线核验获取的信息以及前置流程已经收取的材料，市和区、县（市）有关主管部门不得要求市场主体重复提交，推行“只提交一次材料”申报模式，但法律、法规另有规定或者涉及国家秘密、公共安全等情形的除外。
但书及除外情形与一般规则
-/
def check_1374f146715e_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "对可以通过国家电子政务外网共享的材料、在线核验获取的信息以及前置流程已经收取的材料，市和区、县（市）有关主管部门不得要求市场主体重复提交，推行“只提交一次材料”申报模式" && (condition "法律、法规另有规定或者涉及国家秘密、公共安全等情形的" == .no)
theorem rule_1374f146715e_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1374f146715e_28 s f linked = true ↔ linked = true ∧ s "对可以通过国家电子政务外网共享的材料、在线核验获取的信息以及前置流程已经收取的材料，市和区、县（市）有关主管部门不得要求市场主体重复提交，推行“只提交一次材料”申报模式" = true ∧ f "法律、法规另有规定或者涉及国家秘密、公共安全等情形的" = .no := by
  simp [check_1374f146715e_28, and_assoc]
example : check_1374f146715e_28 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_1374f146715e_28 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_1374f146715e_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1374f146715e_28 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十条（节选）　因特殊情况需要临时占用由市政设施行政主管部门管理的城市道路的，须向市政设施行政主管部门和公安交通管理部门提出申请，经批准并按规定向市政设施行政主管部门交纳道路占用费后方可占用。
明示必要前提与行为顺序
-/
def check_986a460e49dd_30 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "占用" && (condition "因特殊情况需要临时占用由市政设施行政主管部门管理的城市道路的，须向市政设施行政主管部门和公安交通管理部门提出申请，经批准并按规定向市政设施行政主管部门交纳道路占用费后" == .yes)
theorem rule_986a460e49dd_30 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_986a460e49dd_30 s f linked = true ↔ linked = true ∧ s "占用" = true ∧ f "因特殊情况需要临时占用由市政设施行政主管部门管理的城市道路的，须向市政设施行政主管部门和公安交通管理部门提出申请，经批准并按规定向市政设施行政主管部门交纳道路占用费后" = .yes := by
  simp [check_986a460e49dd_30, and_assoc]
example : check_986a460e49dd_30 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_986a460e49dd_30 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_986a460e49dd_30 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_986a460e49dd_30 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十四条（节选）　供热单位取得市供热管理机构核发的供热许可证后，方可从事供热经营。
明示必要前提与行为顺序
-/
def check_8bc4ec1029c8_24 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事供热经营" && (condition "供热单位取得市供热管理机构核发的供热许可证后" == .yes)
theorem rule_8bc4ec1029c8_24 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_8bc4ec1029c8_24 s f linked = true ↔ linked = true ∧ s "从事供热经营" = true ∧ f "供热单位取得市供热管理机构核发的供热许可证后" = .yes := by
  simp [check_8bc4ec1029c8_24, and_assoc]
example : check_8bc4ec1029c8_24 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_8bc4ec1029c8_24 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_8bc4ec1029c8_24 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_8bc4ec1029c8_24 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
