import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十九条（节选）　城镇开发边界内集体所有的土地，经依法征用转为国有土地后，方可用于房地产开发经营。
明示必要前提与行为顺序
-/
def check_e556c6cd0450_49 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "用于房地产开发经营" && (condition "城镇开发边界内集体所有的土地，经依法征用转为国有土地后" == .yes)
theorem rule_e556c6cd0450_49 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e556c6cd0450_49 s f linked = true ↔ linked = true ∧ s "用于房地产开发经营" = true ∧ f "城镇开发边界内集体所有的土地，经依法征用转为国有土地后" = .yes := by
  simp [check_e556c6cd0450_49, and_assoc]
example : check_e556c6cd0450_49 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e556c6cd0450_49 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e556c6cd0450_49 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e556c6cd0450_49 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十八条（节选）　文物收藏单位以外的公民、法人和其他组织，可以通过继承或者接受赠予等合法方式取得文物，其收藏的文物可以依法流通，但法律、行政法规禁止流通的文物除外。
但书及除外情形与一般规则
-/
def check_c16c85cf3155_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "文物收藏单位以外的公民、法人和其他组织，可以通过继承或者接受赠予等合法方式取得文物，其收藏的文物可以依法流通" && (condition "法律、行政法规禁止流通的文物" == .no)
theorem rule_c16c85cf3155_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_c16c85cf3155_28 s f linked = true ↔ linked = true ∧ s "文物收藏单位以外的公民、法人和其他组织，可以通过继承或者接受赠予等合法方式取得文物，其收藏的文物可以依法流通" = true ∧ f "法律、行政法规禁止流通的文物" = .no := by
  simp [check_c16c85cf3155_28, and_assoc]
example : check_c16c85cf3155_28 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_c16c85cf3155_28 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_c16c85cf3155_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_c16c85cf3155_28 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十二条（节选）　申请人取得同意建设畜禽定点屠宰厂（场）的决定，依法办理相关手续后，方可开工建设。
明示必要前提与行为顺序
-/
def check_1c587638c036_12 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开工建设" && (condition "申请人取得同意建设畜禽定点屠宰厂（场）的决定，依法办理相关手续后" == .yes)
theorem rule_1c587638c036_12 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_1c587638c036_12 s f linked = true ↔ linked = true ∧ s "开工建设" = true ∧ f "申请人取得同意建设畜禽定点屠宰厂（场）的决定，依法办理相关手续后" = .yes := by
  simp [check_1c587638c036_12, and_assoc]
example : check_1c587638c036_12 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_1c587638c036_12 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_1c587638c036_12 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_1c587638c036_12 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十一条（节选）　法律、行政法规规定行政复议前置，申请人未经行政复议直接向人民法院提起行政诉讼的，人民法院依法驳回后，从申请人起诉之日起至人民法院法律文书生效之日的期间不计入行政复议申请期限，但作出行政行为的行政机关已告知行政复议前置的除外。
但书及除外情形与一般规则
-/
def check_df8f935d28cb_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "法律、行政法规规定行政复议前置，申请人未经行政复议直接向人民法院提起行政诉讼的，人民法院依法驳回后，从申请人起诉之日起至人民法院法律文书生效之日的期间不计入行政复议申请期限" && (condition "作出行政行为的行政机关已告知行政复议前置的" == .no)
theorem rule_df8f935d28cb_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_df8f935d28cb_11 s f linked = true ↔ linked = true ∧ s "法律、行政法规规定行政复议前置，申请人未经行政复议直接向人民法院提起行政诉讼的，人民法院依法驳回后，从申请人起诉之日起至人民法院法律文书生效之日的期间不计入行政复议申请期限" = true ∧ f "作出行政行为的行政机关已告知行政复议前置的" = .no := by
  simp [check_df8f935d28cb_11, and_assoc]
example : check_df8f935d28cb_11 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_df8f935d28cb_11 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_df8f935d28cb_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_df8f935d28cb_11 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第七条（节选）　宁夏商检机构的检验人员须按国家商检部门规定考核合格，取得证件后，方可执行检验任务。
明示必要前提与行为顺序
-/
def check_f48e19602511_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "执行检验任务" && (condition "宁夏商检机构的检验人员须按国家商检部门规定考核合格，取得证件后" == .yes)
theorem rule_f48e19602511_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_f48e19602511_7 s f linked = true ↔ linked = true ∧ s "执行检验任务" = true ∧ f "宁夏商检机构的检验人员须按国家商检部门规定考核合格，取得证件后" = .yes := by
  simp [check_f48e19602511_7, and_assoc]
example : check_f48e19602511_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_f48e19602511_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_f48e19602511_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_f48e19602511_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十一条（节选）　对装运出口易腐烂变质的食品、冷冻品的运载工具，承运人、装箱单位或者其代理人必须在装运前向宁夏商检机构申请清洁、卫生、冷藏、密固等适载检验，经检验合格的，方可装运。
明示必要前提与行为顺序
-/
def check_f48e19602511_21 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "装运" && (condition "对装运出口易腐烂变质的食品、冷冻品的运载工具，承运人、装箱单位或者其代理人必须在装运前向宁夏商检机构申请清洁、卫生、冷藏、密固等适载检验，经检验合格的" == .yes)
theorem rule_f48e19602511_21 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_f48e19602511_21 s f linked = true ↔ linked = true ∧ s "装运" = true ∧ f "对装运出口易腐烂变质的食品、冷冻品的运载工具，承运人、装箱单位或者其代理人必须在装运前向宁夏商检机构申请清洁、卫生、冷藏、密固等适载检验，经检验合格的" = .yes := by
  simp [check_f48e19602511_21, and_assoc]
example : check_f48e19602511_21 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_f48e19602511_21 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_f48e19602511_21 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_f48e19602511_21 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
