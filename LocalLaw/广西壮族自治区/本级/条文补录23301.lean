import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十五条（节选）　电子证照、电子证件、电子证明、加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行签认的电子材料，可以作为办理政务服务事项的依据，受理单位不得拒绝办理或者要求申请人提供实体证照，但依法需要收回证照原件的除外。
但书及除外情形与一般规则
-/
def check_07de1756cc35_35 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "电子证照、电子证件、电子证明、加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行签认的电子材料，可以作为办理政务服务事项的依据，受理单位不得拒绝办理或者要求申请人提供实体证照" && (condition "依法需要收回证照原件的" == .no)
theorem rule_07de1756cc35_35 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_07de1756cc35_35 s f linked = true ↔ linked = true ∧ s "电子证照、电子证件、电子证明、加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行签认的电子材料，可以作为办理政务服务事项的依据，受理单位不得拒绝办理或者要求申请人提供实体证照" = true ∧ f "依法需要收回证照原件的" = .no := by
  simp [check_07de1756cc35_35, and_assoc]
example : check_07de1756cc35_35 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_07de1756cc35_35 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_07de1756cc35_35 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_07de1756cc35_35 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十条（节选）　工程质量检测机构应当按照国家有关规定取得检测资质证书，方可承担检测任务。
明示必要前提与行为顺序
-/
def check_e8d6f1c2289c_10 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "承担检测任务" && (condition "工程质量检测机构应当按照国家有关规定取得检测资质证书" == .yes)
theorem rule_e8d6f1c2289c_10 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e8d6f1c2289c_10 s f linked = true ↔ linked = true ∧ s "承担检测任务" = true ∧ f "工程质量检测机构应当按照国家有关规定取得检测资质证书" = .yes := by
  simp [check_e8d6f1c2289c_10, and_assoc]
example : check_e8d6f1c2289c_10 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e8d6f1c2289c_10 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e8d6f1c2289c_10 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e8d6f1c2289c_10 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十五条（节选）　使用空调采暖、制冷的公共建筑，其室内空调的温度设置，制冷温度不低于二十六摄氏度，采暖温度不高于二十摄氏度，但有特殊用途的除外。
但书及除外情形与一般规则
-/
def check_bc71b5b9cbe7_25 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，制冷温度不低于二十六摄氏度，采暖温度不高于二十摄氏度" && (condition "有特殊用途的" == .no)
theorem rule_bc71b5b9cbe7_25 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_bc71b5b9cbe7_25 s f linked = true ↔ linked = true ∧ s "使用空调采暖、制冷的公共建筑，其室内空调的温度设置，制冷温度不低于二十六摄氏度，采暖温度不高于二十摄氏度" = true ∧ f "有特殊用途的" = .no := by
  simp [check_bc71b5b9cbe7_25, and_assoc]
example : check_bc71b5b9cbe7_25 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_bc71b5b9cbe7_25 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_bc71b5b9cbe7_25 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_bc71b5b9cbe7_25 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十八条（节选）　按照环境影响评价文件和审批意见的要求需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，所收集的初期雨水经处理符合国家和自治区水污染物排放标准后，方可排放。
明示必要前提与行为顺序
-/
def check_3d2ad24e5d8b_28 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "排放" && (condition "按照环境影响评价文件和审批意见的要求需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，所收集的初期雨水经处理符合国家和自治区水污染物排放标准后" == .yes)
theorem rule_3d2ad24e5d8b_28 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_3d2ad24e5d8b_28 s f linked = true ↔ linked = true ∧ s "排放" = true ∧ f "按照环境影响评价文件和审批意见的要求需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，所收集的初期雨水经处理符合国家和自治区水污染物排放标准后" = .yes := by
  simp [check_3d2ad24e5d8b_28, and_assoc]
example : check_3d2ad24e5d8b_28 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_3d2ad24e5d8b_28 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_3d2ad24e5d8b_28 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_3d2ad24e5d8b_28 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十三条（节选）　渔业船舶必须按照国家有关规定经渔业船舶检验机构检验合格，取得渔业船舶检验证书，并向渔政渔港监督管理机构办理渔业船舶登记，取得渔业船舶登记证书后，方可从事渔业生产。
明示必要前提与行为顺序
-/
def check_ea0fab5e7bb2_23 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事渔业生产" && (condition "渔业船舶必须按照国家有关规定经渔业船舶检验机构检验合格，取得渔业船舶检验证书，并向渔政渔港监督管理机构办理渔业船舶登记，取得渔业船舶登记证书后" == .yes)
theorem rule_ea0fab5e7bb2_23 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ea0fab5e7bb2_23 s f linked = true ↔ linked = true ∧ s "从事渔业生产" = true ∧ f "渔业船舶必须按照国家有关规定经渔业船舶检验机构检验合格，取得渔业船舶检验证书，并向渔政渔港监督管理机构办理渔业船舶登记，取得渔业船舶登记证书后" = .yes := by
  simp [check_ea0fab5e7bb2_23, and_assoc]
example : check_ea0fab5e7bb2_23 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_ea0fab5e7bb2_23 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_ea0fab5e7bb2_23 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ea0fab5e7bb2_23 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十条（节选）　出口钟乳石，必须经自治区自然资源主管部门审查其来源合法后，方可依法办理有关出口手续。
明示必要前提与行为顺序
-/
def check_411729dea105_20 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "依法办理有关出口手续" && (condition "出口钟乳石，必须经自治区自然资源主管部门审查其来源合法后" == .yes)
theorem rule_411729dea105_20 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_411729dea105_20 s f linked = true ↔ linked = true ∧ s "依法办理有关出口手续" = true ∧ f "出口钟乳石，必须经自治区自然资源主管部门审查其来源合法后" = .yes := by
  simp [check_411729dea105_20, and_assoc]
example : check_411729dea105_20 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_411729dea105_20 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_411729dea105_20 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_411729dea105_20 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
