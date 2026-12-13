import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十五条（节选）　经核对合格的方可运输和销售。
明示必要前提与行为顺序
-/
def check_aa2f8c3a4e9c_15 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "运输和销售" && (condition "经核对合格的" == .yes)
theorem rule_aa2f8c3a4e9c_15 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_aa2f8c3a4e9c_15 s f linked = true ↔ linked = true ∧ s "运输和销售" = true ∧ f "经核对合格的" = .yes := by
  simp [check_aa2f8c3a4e9c_15, and_assoc]
example : check_aa2f8c3a4e9c_15 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_aa2f8c3a4e9c_15 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_aa2f8c3a4e9c_15 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_aa2f8c3a4e9c_15 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十三条（节选）　清理事故现场，须经事故调查组同意后方可进行。
明示必要前提与行为顺序
-/
def check_6dd67b2d6b66_43 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "进行" && (condition "清理事故现场，须经事故调查组同意后" == .yes)
theorem rule_6dd67b2d6b66_43 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_6dd67b2d6b66_43 s f linked = true ↔ linked = true ∧ s "进行" = true ∧ f "清理事故现场，须经事故调查组同意后" = .yes := by
  simp [check_6dd67b2d6b66_43, and_assoc]
example : check_6dd67b2d6b66_43 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_6dd67b2d6b66_43 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_6dd67b2d6b66_43 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_6dd67b2d6b66_43 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十八条（节选）　依法必须进行施工招标的建筑工程项目，招标人应当在招标文件发出的同时，将招标文件报工程所在地县级以上人民政府住房和城乡建设主管部门备案，但实施电子招标投标的项目除外。
但书及除外情形与一般规则
-/
def check_06ac4c5cfcec_18 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "依法必须进行施工招标的建筑工程项目，招标人应当在招标文件发出的同时，将招标文件报工程所在地县级以上人民政府住房和城乡建设主管部门备案" && (condition "实施电子招标投标的项目" == .no)
theorem rule_06ac4c5cfcec_18 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_06ac4c5cfcec_18 s f linked = true ↔ linked = true ∧ s "依法必须进行施工招标的建筑工程项目，招标人应当在招标文件发出的同时，将招标文件报工程所在地县级以上人民政府住房和城乡建设主管部门备案" = true ∧ f "实施电子招标投标的项目" = .no := by
  simp [check_06ac4c5cfcec_18, and_assoc]
example : check_06ac4c5cfcec_18 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_06ac4c5cfcec_18 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_06ac4c5cfcec_18 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_06ac4c5cfcec_18 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二十七条（节选）　邮政企业对平常邮件的损失不承担赔偿责任，但是邮政企业因故意或者重大过失造成平常邮件损失的除外。
但书及除外情形与一般规则
-/
def check_0d2d1d5d9e34_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "邮政企业对平常邮件的损失不承担赔偿责任" && (condition "邮政企业因故意或者重大过失造成平常邮件损失的" == .no)
theorem rule_0d2d1d5d9e34_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0d2d1d5d9e34_27 s f linked = true ↔ linked = true ∧ s "邮政企业对平常邮件的损失不承担赔偿责任" = true ∧ f "邮政企业因故意或者重大过失造成平常邮件损失的" = .no := by
  simp [check_0d2d1d5d9e34_27, and_assoc]
example : check_0d2d1d5d9e34_27 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_0d2d1d5d9e34_27 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_0d2d1d5d9e34_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0d2d1d5d9e34_27 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
