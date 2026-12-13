import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十六条（节选）　农业机械驾驶和操作人员、修理工、农业机械技术员，必须依法经过专业培训，领取有效证照后，方能上岗。
明示必要前提与行为顺序
-/
def check_da1a1e9ed21e_36 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上岗" && (condition "农业机械驾驶和操作人员、修理工、农业机械技术员，必须依法经过专业培训，领取有效证照后" == .yes)
theorem rule_da1a1e9ed21e_36 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_da1a1e9ed21e_36 s f linked = true ↔ linked = true ∧ s "上岗" = true ∧ f "农业机械驾驶和操作人员、修理工、农业机械技术员，必须依法经过专业培训，领取有效证照后" = .yes := by
  simp [check_da1a1e9ed21e_36, and_assoc]
example : check_da1a1e9ed21e_36 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_da1a1e9ed21e_36 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_da1a1e9ed21e_36 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_da1a1e9ed21e_36 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十一条（节选）　建设单位或者个人在取得乡村建设规划许可证后，方可办理用地审批手续。
明示必要前提与行为顺序
-/
def check_e1b3cf9d3cad_51 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "办理用地审批手续" && (condition "建设单位或者个人在取得乡村建设规划许可证后" == .yes)
theorem rule_e1b3cf9d3cad_51 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e1b3cf9d3cad_51 s f linked = true ↔ linked = true ∧ s "办理用地审批手续" = true ∧ f "建设单位或者个人在取得乡村建设规划许可证后" = .yes := by
  simp [check_e1b3cf9d3cad_51, and_assoc]
example : check_e1b3cf9d3cad_51 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e1b3cf9d3cad_51 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e1b3cf9d3cad_51 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e1b3cf9d3cad_51 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第七条（节选）　举行集会、游行、示威必须依法向主管机关申请，经许可后，方可举行。
明示必要前提与行为顺序
-/
def check_406dceff1c4c_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "举行" && (condition "举行集会、游行、示威必须依法向主管机关申请，经许可后" == .yes)
theorem rule_406dceff1c4c_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_406dceff1c4c_7 s f linked = true ↔ linked = true ∧ s "举行" = true ∧ f "举行集会、游行、示威必须依法向主管机关申请，经许可后" = .yes := by
  simp [check_406dceff1c4c_7, and_assoc]
example : check_406dceff1c4c_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_406dceff1c4c_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_406dceff1c4c_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_406dceff1c4c_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十八条（节选）　执收单位不得集中下级部门和单位的政府非税收入，不得将政府非税收入直接缴付上级主管部门或者拨付下级单位，但国家财政主管部门和省人民政府财政主管部门另有规定的除外。
但书及除外情形与一般规则
-/
def check_1034aad14dff_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "执收单位不得集中下级部门和单位的政府非税收入，不得将政府非税收入直接缴付上级主管部门或者拨付下级单位" && (condition "国家财政主管部门和省人民政府财政主管部门另有规定的" == .no)
theorem rule_1034aad14dff_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1034aad14dff_28 s f linked = true ↔ linked = true ∧ s "执收单位不得集中下级部门和单位的政府非税收入，不得将政府非税收入直接缴付上级主管部门或者拨付下级单位" = true ∧ f "国家财政主管部门和省人民政府财政主管部门另有规定的" = .no := by
  simp [check_1034aad14dff_28, and_assoc]
example : check_1034aad14dff_28 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_1034aad14dff_28 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_1034aad14dff_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1034aad14dff_28 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第七条（节选）　从事涉案物品价格鉴证工作的机构，应当拥有一定数量的专业人员，具备相应执业能力水平，方可从事涉案物品价格鉴证或者复核工作。
明示必要前提与行为顺序
-/
def check_d005060d1f86_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事涉案物品价格鉴证或者复核工作" && (condition "从事涉案物品价格鉴证工作的机构，应当拥有一定数量的专业人员，具备相应执业能力水平" == .yes)
theorem rule_d005060d1f86_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_d005060d1f86_7 s f linked = true ↔ linked = true ∧ s "从事涉案物品价格鉴证或者复核工作" = true ∧ f "从事涉案物品价格鉴证工作的机构，应当拥有一定数量的专业人员，具备相应执业能力水平" = .yes := by
  simp [check_d005060d1f86_7, and_assoc]
example : check_d005060d1f86_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_d005060d1f86_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_d005060d1f86_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_d005060d1f86_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十五条（节选）　直接用于贸易结算的电能表、水表、煤气表、流量计、出租车计价器、燃油加油机、电话计时计费器等强制检定的工作计量器具，应当经市场监督管理部门指定的法定计量检定机构强制检定合格后，方可安装使用。
明示必要前提与行为顺序
-/
def check_43fb2cfbb66b_15 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "安装使用" && (condition "直接用于贸易结算的电能表、水表、煤气表、流量计、出租车计价器、燃油加油机、电话计时计费器等强制检定的工作计量器具，应当经市场监督管理部门指定的法定计量检定机构强制检定合格后" == .yes)
theorem rule_43fb2cfbb66b_15 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_43fb2cfbb66b_15 s f linked = true ↔ linked = true ∧ s "安装使用" = true ∧ f "直接用于贸易结算的电能表、水表、煤气表、流量计、出租车计价器、燃油加油机、电话计时计费器等强制检定的工作计量器具，应当经市场监督管理部门指定的法定计量检定机构强制检定合格后" = .yes := by
  simp [check_43fb2cfbb66b_15, and_assoc]
example : check_43fb2cfbb66b_15 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_43fb2cfbb66b_15 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_43fb2cfbb66b_15 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_43fb2cfbb66b_15 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
