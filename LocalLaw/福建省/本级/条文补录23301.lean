import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十五条（节选）　禁止机动车在高速公路上、下乘客或者装卸货物，车上人员不得下车在高速公路上行走、逗留，但遇有紧急情况除外。
但书及除外情形与一般规则
-/
def check_cfc84faa2a5f_45 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "禁止机动车在高速公路上、下乘客或者装卸货物，车上人员不得下车在高速公路上行走、逗留" && (condition "遇有紧急情况" == .no)
theorem rule_cfc84faa2a5f_45 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_cfc84faa2a5f_45 s f linked = true ↔ linked = true ∧ s "禁止机动车在高速公路上、下乘客或者装卸货物，车上人员不得下车在高速公路上行走、逗留" = true ∧ f "遇有紧急情况" = .no := by
  simp [check_cfc84faa2a5f_45, and_assoc]
example : check_cfc84faa2a5f_45 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_cfc84faa2a5f_45 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_cfc84faa2a5f_45 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_cfc84faa2a5f_45 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十八条（节选）　建设工程质量检测单位，必须具备与其业务范围相适应的检测条件和能力，并取得相应的资质证书，方可接受委托从事建设工程质量检测业务。
明示必要前提与行为顺序
-/
def check_e9cdd2da3691_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "接受委托从事建设工程质量检测业务" && (condition "建设工程质量检测单位，必须具备与其业务范围相适应的检测条件和能力，并取得相应的资质证书" == .yes)
theorem rule_e9cdd2da3691_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e9cdd2da3691_28 s f linked = true ↔ linked = true ∧ s "接受委托从事建设工程质量检测业务" = true ∧ f "建设工程质量检测单位，必须具备与其业务范围相适应的检测条件和能力，并取得相应的资质证书" = .yes := by
  simp [check_e9cdd2da3691_28, and_assoc]
example : check_e9cdd2da3691_28 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e9cdd2da3691_28 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e9cdd2da3691_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e9cdd2da3691_28 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第八条（节选）　从事海洋环境监测的单位，必须依法设立并经计量认证后，方可从事海洋环境监测工作。
明示必要前提与行为顺序
-/
def check_827a225daf50_8 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事海洋环境监测工作" && (condition "从事海洋环境监测的单位，必须依法设立并经计量认证后" == .yes)
theorem rule_827a225daf50_8 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_827a225daf50_8 s f linked = true ↔ linked = true ∧ s "从事海洋环境监测工作" = true ∧ f "从事海洋环境监测的单位，必须依法设立并经计量认证后" = .yes := by
  simp [check_827a225daf50_8, and_assoc]
example : check_827a225daf50_8 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_827a225daf50_8 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_827a225daf50_8 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_827a225daf50_8 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
