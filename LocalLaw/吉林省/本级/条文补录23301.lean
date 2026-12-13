import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三十五条（节选）　县级以上人民政府完成土地征收预公告、征收土地现状调查与社会稳定风险评估、征地补偿安置方案公告与听证、征地补偿登记与协议签订等相关前期工作后，方可提出征收土地申请。
明示必要前提与行为顺序
-/
def check_818527fe48c0_35 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "提出征收土地申请" && (condition "县级以上人民政府完成土地征收预公告、征收土地现状调查与社会稳定风险评估、征地补偿安置方案公告与听证、征地补偿登记与协议签订等相关前期工作后" == .yes)
theorem rule_818527fe48c0_35 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_818527fe48c0_35 s f linked = true ↔ linked = true ∧ s "提出征收土地申请" = true ∧ f "县级以上人民政府完成土地征收预公告、征收土地现状调查与社会稳定风险评估、征地补偿安置方案公告与听证、征地补偿登记与协议签订等相关前期工作后" = .yes := by
  simp [check_818527fe48c0_35, and_assoc]
example : check_818527fe48c0_35 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_818527fe48c0_35 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_818527fe48c0_35 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_818527fe48c0_35 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第四十七条（节选）　建设单位或者个人取得建设用地规划许可证后，方可依法申请办理建设用地审批手续。
明示必要前提与行为顺序
-/
def check_65f2c8c814b3_47 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "依法申请办理建设用地审批手续" && (condition "建设单位或者个人取得建设用地规划许可证后" == .yes)
theorem rule_65f2c8c814b3_47 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_65f2c8c814b3_47 s f linked = true ↔ linked = true ∧ s "依法申请办理建设用地审批手续" = true ∧ f "建设单位或者个人取得建设用地规划许可证后" = .yes := by
  simp [check_65f2c8c814b3_47, and_assoc]
example : check_65f2c8c814b3_47 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_65f2c8c814b3_47 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_65f2c8c814b3_47 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_65f2c8c814b3_47 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十条（节选）　属于有特殊安全要求工种的矿山特种作业人员，必须接受专门培训，经考核合格，取得操作资格证书后，方可上岗作业。
明示必要前提与行为顺序
-/
def check_6661b50fcd3a_20 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上岗作业" && (condition "属于有特殊安全要求工种的矿山特种作业人员，必须接受专门培训，经考核合格，取得操作资格证书后" == .yes)
theorem rule_6661b50fcd3a_20 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_6661b50fcd3a_20 s f linked = true ↔ linked = true ∧ s "上岗作业" = true ∧ f "属于有特殊安全要求工种的矿山特种作业人员，必须接受专门培训，经考核合格，取得操作资格证书后" = .yes := by
  simp [check_6661b50fcd3a_20, and_assoc]
example : check_6661b50fcd3a_20 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_6661b50fcd3a_20 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_6661b50fcd3a_20 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_6661b50fcd3a_20 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十三条（节选）　船员、水上摩托艇驾驶人员、为他人提供排筏驾驶的操作人员，应当经过水上交通安全培训，依法取得有效证书后方可上岗。
明示必要前提与行为顺序
-/
def check_b768892dad70_33 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "上岗" && (condition "船员、水上摩托艇驾驶人员、为他人提供排筏驾驶的操作人员，应当经过水上交通安全培训，依法取得有效证书后" == .yes)
theorem rule_b768892dad70_33 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_b768892dad70_33 s f linked = true ↔ linked = true ∧ s "上岗" = true ∧ f "船员、水上摩托艇驾驶人员、为他人提供排筏驾驶的操作人员，应当经过水上交通安全培训，依法取得有效证书后" = .yes := by
  simp [check_b768892dad70_33, and_assoc]
example : check_b768892dad70_33 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_b768892dad70_33 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_b768892dad70_33 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_b768892dad70_33 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十七条（节选）　在开发区兴办企业、事业，应向管委会提出申请，经批准并按有关法律、法规的规定分别办理有关手续后方可开业。
明示必要前提与行为顺序
-/
def check_5cb5a7048bcc_17 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开业" && (condition "在开发区兴办企业、事业，应向管委会提出申请，经批准并按有关法律、法规的规定分别办理有关手续后" == .yes)
theorem rule_5cb5a7048bcc_17 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_5cb5a7048bcc_17 s f linked = true ↔ linked = true ∧ s "开业" = true ∧ f "在开发区兴办企业、事业，应向管委会提出申请，经批准并按有关法律、法规的规定分别办理有关手续后" = .yes := by
  simp [check_5cb5a7048bcc_17, and_assoc]
example : check_5cb5a7048bcc_17 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_5cb5a7048bcc_17 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_5cb5a7048bcc_17 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_5cb5a7048bcc_17 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
