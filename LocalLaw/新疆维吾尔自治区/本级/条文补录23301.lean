import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十二条（节选）　产品质量检验机构必须经自治区市场监督管理部门考核合格并颁发证书后，方可承担产品质量检验工作。
明示必要前提与行为顺序
-/
def check_8cdc854803cc_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "承担产品质量检验工作" && (condition "产品质量检验机构必须经自治区市场监督管理部门考核合格并颁发证书后" == .yes)
theorem rule_8cdc854803cc_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_8cdc854803cc_12 s f linked = true ↔ linked = true ∧ s "承担产品质量检验工作" = true ∧ f "产品质量检验机构必须经自治区市场监督管理部门考核合格并颁发证书后" = .yes := by
  simp [check_8cdc854803cc_12, and_assoc]
example : check_8cdc854803cc_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_8cdc854803cc_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_8cdc854803cc_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_8cdc854803cc_12 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十五条（节选）　地方性法规、自治条例和单行条例不溯及既往，但为有效保护公民、法人和其他组织的权益而作的特别规定除外。
但书及除外情形与一般规则
-/
def check_a43a4efdddf9_75 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "地方性法规、自治条例和单行条例不溯及既往" && (condition "为有效保护公民、法人和其他组织的权益而作的特别规定" == .no)
theorem rule_a43a4efdddf9_75 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_a43a4efdddf9_75 s f linked = true ↔ linked = true ∧ s "地方性法规、自治条例和单行条例不溯及既往" = true ∧ f "为有效保护公民、法人和其他组织的权益而作的特别规定" = .no := by
  simp [check_a43a4efdddf9_75, and_assoc]
example : check_a43a4efdddf9_75 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_a43a4efdddf9_75 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_a43a4efdddf9_75 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_a43a4efdddf9_75 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十三条（节选）　从事拖拉机、联合收割机驾驶的人员，依法经过培训考试合格，向县级农业机械化主管部门领取驾驶证后，方可驾驶拖拉机、联合收割机。
明示必要前提与行为顺序
-/
def check_b1ab13f06661_13 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "驾驶拖拉机、联合收割机" && (condition "从事拖拉机、联合收割机驾驶的人员，依法经过培训考试合格，向县级农业机械化主管部门领取驾驶证后" == .yes)
theorem rule_b1ab13f06661_13 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_b1ab13f06661_13 s f linked = true ↔ linked = true ∧ s "驾驶拖拉机、联合收割机" = true ∧ f "从事拖拉机、联合收割机驾驶的人员，依法经过培训考试合格，向县级农业机械化主管部门领取驾驶证后" = .yes := by
  simp [check_b1ab13f06661_13, and_assoc]
example : check_b1ab13f06661_13 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_b1ab13f06661_13 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_b1ab13f06661_13 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_b1ab13f06661_13 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十二条（节选）　对直接用于贸易结算的水表、燃气表、电能表、热量表、燃油加油机、出租车计价器等计量器具，应当经首次强制检定合格后，方可使用。
明示必要前提与行为顺序
-/
def check_5b2bb085cd4e_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用" && (condition "对直接用于贸易结算的水表、燃气表、电能表、热量表、燃油加油机、出租车计价器等计量器具，应当经首次强制检定合格后" == .yes)
theorem rule_5b2bb085cd4e_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_5b2bb085cd4e_12 s f linked = true ↔ linked = true ∧ s "使用" = true ∧ f "对直接用于贸易结算的水表、燃气表、电能表、热量表、燃油加油机、出租车计价器等计量器具，应当经首次强制检定合格后" = .yes := by
  simp [check_5b2bb085cd4e_12, and_assoc]
example : check_5b2bb085cd4e_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_5b2bb085cd4e_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_5b2bb085cd4e_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_5b2bb085cd4e_12 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
