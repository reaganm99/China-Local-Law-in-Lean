import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第六条（节选）　取得企业法人营业执照和经核发资质证书的房地产开发企业，方可从事房地产开发经营活动。
明示必要前提与行为顺序
-/
def check_3f74a22250d8_6 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事房地产开发经营活动" && (condition "取得企业法人营业执照和经核发资质证书的房地产开发企业" == .yes)
theorem rule_3f74a22250d8_6 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_3f74a22250d8_6 s f linked = true ↔ linked = true ∧ s "从事房地产开发经营活动" = true ∧ f "取得企业法人营业执照和经核发资质证书的房地产开发企业" = .yes := by
  simp [check_3f74a22250d8_6, and_assoc]
example : check_3f74a22250d8_6 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_3f74a22250d8_6 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_3f74a22250d8_6 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_3f74a22250d8_6 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十三条（节选）　经县级以上卫生行政部门依照有关规定审查批准，并取得专项技术服务许可证的各级妇幼保健院（所）及其他医疗机构和专业技术人员，方可承担规定范围内的母婴保健服务。
明示必要前提与行为顺序
-/
def check_e957d3c4857e_33 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "承担规定范围内的母婴保健服务" && (condition "经县级以上卫生行政部门依照有关规定审查批准，并取得专项技术服务许可证的各级妇幼保健院（所）及其他医疗机构和专业技术人员" == .yes)
theorem rule_e957d3c4857e_33 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e957d3c4857e_33 s f linked = true ↔ linked = true ∧ s "承担规定范围内的母婴保健服务" = true ∧ f "经县级以上卫生行政部门依照有关规定审查批准，并取得专项技术服务许可证的各级妇幼保健院（所）及其他医疗机构和专业技术人员" = .yes := by
  simp [check_e957d3c4857e_33, and_assoc]
example : check_e957d3c4857e_33 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e957d3c4857e_33 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e957d3c4857e_33 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e957d3c4857e_33 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十八条（节选）　载客十二人以下客运船舶运输不适用本条例第三章、第四章的规定，但是，第十九条、第二十条、第二十二条、第三十条、第三十三条除外。
但书及除外情形与一般规则
-/
def check_fe14586dbbc0_38 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "载客十二人以下客运船舶运输不适用本条例第三章、第四章的规定" && (condition "第十九条、第二十条、第二十二条、第三十条、第三十三条" == .no)
theorem rule_fe14586dbbc0_38 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_fe14586dbbc0_38 s f linked = true ↔ linked = true ∧ s "载客十二人以下客运船舶运输不适用本条例第三章、第四章的规定" = true ∧ f "第十九条、第二十条、第二十二条、第三十条、第三十三条" = .no := by
  simp [check_fe14586dbbc0_38, and_assoc]
example : check_fe14586dbbc0_38 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_fe14586dbbc0_38 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_fe14586dbbc0_38 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_fe14586dbbc0_38 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十七条（节选）　改造单位对锅炉实施改造，其改造设计文件应当经过特种设备检验、检测机构鉴定，方可用于改造。
明示必要前提与行为顺序
-/
def check_27101f8a98b3_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "用于改造" && (condition "改造单位对锅炉实施改造，其改造设计文件应当经过特种设备检验、检测机构鉴定" == .yes)
theorem rule_27101f8a98b3_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_27101f8a98b3_27 s f linked = true ↔ linked = true ∧ s "用于改造" = true ∧ f "改造单位对锅炉实施改造，其改造设计文件应当经过特种设备检验、检测机构鉴定" = .yes := by
  simp [check_27101f8a98b3_27, and_assoc]
example : check_27101f8a98b3_27 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_27101f8a98b3_27 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_27101f8a98b3_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_27101f8a98b3_27 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十九条（节选）　调进调出本市的蚕种，应向市蚕种管理机构申报，取得《蚕种调运许可证》后，方可实施蚕种调运。
明示必要前提与行为顺序
-/
def check_bc4b0a915e8e_29 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "实施蚕种调运" && (condition "调进调出本市的蚕种，应向市蚕种管理机构申报，取得《蚕种调运许可证》后" == .yes)
theorem rule_bc4b0a915e8e_29 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_bc4b0a915e8e_29 s f linked = true ↔ linked = true ∧ s "实施蚕种调运" = true ∧ f "调进调出本市的蚕种，应向市蚕种管理机构申报，取得《蚕种调运许可证》后" = .yes := by
  simp [check_bc4b0a915e8e_29, and_assoc]
example : check_bc4b0a915e8e_29 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_bc4b0a915e8e_29 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_bc4b0a915e8e_29 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_bc4b0a915e8e_29 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十三条（节选）　列入《中华人民共和国进口计量器具型式审查目录》（以下简称型式审查目录）内的计量器具，必须取得国务院质量技术监督行政管理部门颁发的《中华人民共和国进口计量器具型式批准证书》（以下简称型式批准证书）后，方可进口、销售。
明示必要前提与行为顺序
-/
def check_450c84cac489_13 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "进口、销售" && (condition "列入《中华人民共和国进口计量器具型式审查目录》（以下简称型式审查目录）内的计量器具，必须取得国务院质量技术监督行政管理部门颁发的《中华人民共和国进口计量器具型式批准证书》（以下简称型式批准证书）后" == .yes)
theorem rule_450c84cac489_13 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_450c84cac489_13 s f linked = true ↔ linked = true ∧ s "进口、销售" = true ∧ f "列入《中华人民共和国进口计量器具型式审查目录》（以下简称型式审查目录）内的计量器具，必须取得国务院质量技术监督行政管理部门颁发的《中华人民共和国进口计量器具型式批准证书》（以下简称型式批准证书）后" = .yes := by
  simp [check_450c84cac489_13, and_assoc]
example : check_450c84cac489_13 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_450c84cac489_13 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_450c84cac489_13 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_450c84cac489_13 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
