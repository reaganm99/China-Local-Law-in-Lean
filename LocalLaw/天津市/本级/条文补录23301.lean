import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十二条（节选）　因依法继承、分家析产或者集体经济组织内部互换、转让房屋等方式致使宅基地使用权及房屋所有权发生转移的，当事人可以申请宅基地使用权及房屋所有权不动产转移登记，申请时应当提供受让人为该农村集体经济组织成员的证明，但因继承致使宅基地使用权及房屋所有权发生转移的除外。
但书及除外情形与一般规则
-/
def check_33d26e8efb13_42 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "因依法继承、分家析产或者集体经济组织内部互换、转让房屋等方式致使宅基地使用权及房屋所有权发生转移的，当事人可以申请宅基地使用权及房屋所有权不动产转移登记，申请时应当提供受让人为该农村集体经济组织成员的证明" && (condition "因继承致使宅基地使用权及房屋所有权发生转移的" == .no)
theorem rule_33d26e8efb13_42 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_33d26e8efb13_42 s f linked = true ↔ linked = true ∧ s "因依法继承、分家析产或者集体经济组织内部互换、转让房屋等方式致使宅基地使用权及房屋所有权发生转移的，当事人可以申请宅基地使用权及房屋所有权不动产转移登记，申请时应当提供受让人为该农村集体经济组织成员的证明" = true ∧ f "因继承致使宅基地使用权及房屋所有权发生转移的" = .no := by
  simp [check_33d26e8efb13_42, and_assoc]
example : check_33d26e8efb13_42 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_33d26e8efb13_42 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_33d26e8efb13_42 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_33d26e8efb13_42 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十三条（节选）　在医疗保健机构内从事本办法第三十二条规定的母婴保健技术服务的人员，必须具备相应的医学学历和技术职务，接受专门培训并经市卫生计生行政部门考核，取得技术考核合格证后，方可从事相关的技术服务工作。
明示必要前提与行为顺序
-/
def check_2f6c88a4c174_33 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事相关的技术服务工作" && (condition "在医疗保健机构内从事本办法第三十二条规定的母婴保健技术服务的人员，必须具备相应的医学学历和技术职务，接受专门培训并经市卫生计生行政部门考核，取得技术考核合格证后" == .yes)
theorem rule_2f6c88a4c174_33 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_2f6c88a4c174_33 s f linked = true ↔ linked = true ∧ s "从事相关的技术服务工作" = true ∧ f "在医疗保健机构内从事本办法第三十二条规定的母婴保健技术服务的人员，必须具备相应的医学学历和技术职务，接受专门培训并经市卫生计生行政部门考核，取得技术考核合格证后" = .yes := by
  simp [check_2f6c88a4c174_33, and_assoc]
example : check_2f6c88a4c174_33 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_2f6c88a4c174_33 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_2f6c88a4c174_33 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_2f6c88a4c174_33 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十九条（节选）　相关房屋所有人委托房屋安全鉴定机构对房屋的使用安全进行鉴定，经鉴定不影响房屋使用安全的，方可继续使用。
明示必要前提与行为顺序
-/
def check_e762b438bbcc_19 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "继续使用" && (condition "相关房屋所有人委托房屋安全鉴定机构对房屋的使用安全进行鉴定，经鉴定不影响房屋使用安全的" == .yes)
theorem rule_e762b438bbcc_19 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e762b438bbcc_19 s f linked = true ↔ linked = true ∧ s "继续使用" = true ∧ f "相关房屋所有人委托房屋安全鉴定机构对房屋的使用安全进行鉴定，经鉴定不影响房屋使用安全的" = .yes := by
  simp [check_e762b438bbcc_19, and_assoc]
example : check_e762b438bbcc_19 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e762b438bbcc_19 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e762b438bbcc_19 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e762b438bbcc_19 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十六条（节选）　市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息，但是明确告知提供该信息可能产生的不利后果并取得其书面同意的除外。
但书及除外情形与一般规则
-/
def check_3f085cebdfae_16 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息" && (condition "明确告知提供该信息可能产生的不利后果并取得其书面同意的" == .no)
theorem rule_3f085cebdfae_16 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_3f085cebdfae_16 s f linked = true ↔ linked = true ∧ s "市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息" = true ∧ f "明确告知提供该信息可能产生的不利后果并取得其书面同意的" = .no := by
  simp [check_3f085cebdfae_16, and_assoc]
example : check_3f085cebdfae_16 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_3f085cebdfae_16 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_3f085cebdfae_16 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_3f085cebdfae_16 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
