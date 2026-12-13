import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十二条（节选）　国有建设用地使用权应当以出让、租赁、作价出资或者入股等有偿方式取得，但法律、行政法规规定可以以划拨方式取得的除外。
但书及除外情形与一般规则
-/
def check_151546df6503_52 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "国有建设用地使用权应当以出让、租赁、作价出资或者入股等有偿方式取得" && (condition "法律、行政法规规定可以以划拨方式取得的" == .no)
theorem rule_151546df6503_52 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_151546df6503_52 s f linked = true ↔ linked = true ∧ s "国有建设用地使用权应当以出让、租赁、作价出资或者入股等有偿方式取得" = true ∧ f "法律、行政法规规定可以以划拨方式取得的" = .no := by
  simp [check_151546df6503_52, and_assoc]
example : check_151546df6503_52 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_151546df6503_52 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_151546df6503_52 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_151546df6503_52 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第七条（节选）　依照国务院《医疗机构管理条例》和《四川省医疗机构管理条例》取得县级以上卫生行政部门医疗机构执业许可的各级妇幼保健院及其他医疗机构，方可承担规定范围内的母婴保健服务任务。
明示必要前提与行为顺序
-/
def check_9d360930a176_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "承担规定范围内的母婴保健服务任务" && (condition "依照国务院《医疗机构管理条例》和《四川省医疗机构管理条例》取得县级以上卫生行政部门医疗机构执业许可的各级妇幼保健院及其他医疗机构" == .yes)
theorem rule_9d360930a176_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_9d360930a176_7 s f linked = true ↔ linked = true ∧ s "承担规定范围内的母婴保健服务任务" = true ∧ f "依照国务院《医疗机构管理条例》和《四川省医疗机构管理条例》取得县级以上卫生行政部门医疗机构执业许可的各级妇幼保健院及其他医疗机构" = .yes := by
  simp [check_9d360930a176_7, and_assoc]
example : check_9d360930a176_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_9d360930a176_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_9d360930a176_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_9d360930a176_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十条（节选）　渔业船舶经渔业船舶检验机构检验合格和县级以上渔政监督管理机构依法登记后，方可下水作业。
明示必要前提与行为顺序
-/
def check_9fa4ccb2e777_20 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "下水作业" && (condition "渔业船舶经渔业船舶检验机构检验合格和县级以上渔政监督管理机构依法登记后" == .yes)
theorem rule_9fa4ccb2e777_20 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_9fa4ccb2e777_20 s f linked = true ↔ linked = true ∧ s "下水作业" = true ∧ f "渔业船舶经渔业船舶检验机构检验合格和县级以上渔政监督管理机构依法登记后" = .yes := by
  simp [check_9fa4ccb2e777_20, and_assoc]
example : check_9fa4ccb2e777_20 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_9fa4ccb2e777_20 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_9fa4ccb2e777_20 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_9fa4ccb2e777_20 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十一条（节选）　产品质量监督检验机构的检验人员，须经产品质量监督部门考核合格取得检验员证书后，方可从事产品质量监督检验工作。
明示必要前提与行为顺序
-/
def check_cbb4cd943c9c_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事产品质量监督检验工作" && (condition "产品质量监督检验机构的检验人员，须经产品质量监督部门考核合格取得检验员证书后" == .yes)
theorem rule_cbb4cd943c9c_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_cbb4cd943c9c_11 s f linked = true ↔ linked = true ∧ s "从事产品质量监督检验工作" = true ∧ f "产品质量监督检验机构的检验人员，须经产品质量监督部门考核合格取得检验员证书后" = .yes := by
  simp [check_cbb4cd943c9c_11, and_assoc]
example : check_cbb4cd943c9c_11 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_cbb4cd943c9c_11 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_cbb4cd943c9c_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_cbb4cd943c9c_11 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
