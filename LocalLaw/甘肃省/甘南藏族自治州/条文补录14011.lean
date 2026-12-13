import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第四条（节选）　街道办事处、乡镇人民政府应当履行下列职责：（一）建立健全物业管理工作机制；（二）指导、协助业主大会成立和业主委员会选举，组织物业管理委员会组建；（三）配合物业主管部门开展住宅物业承接查验，指导、监督物业服务项目移交和接管；（四）指导、监督业主、业主委员会和物业服务人依法履行职责；（五）依法调处物业管理纠纷；（六）法律法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_594403bd1123_4 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当履行下列职责：", .role, ["建立健全物业管理工作机制", "指导、协助业主大会成立和业主委员会选举，组织物业管理委员会组建", "配合物业主管部门开展住宅物业承接查验，指导、监督物业服务项目移交和接管", "指导、监督业主、业主委员会和物业服务人依法履行职责", "依法调处物业管理纠纷", "法律法规规定的其他职责"]⟩
theorem rule_594403bd1123_4 (e : Evidence) :
    confirmed check_594403bd1123_4 e = true ↔ e.sameCase = true ∧ e.common check_594403bd1123_4.head = .yes ∧
      (∃ s ∈ check_594403bd1123_4.items, matched check_594403bd1123_4 e s = true) ∧
      (requiresAll check_594403bd1123_4.mode = true → ∀ s ∈ check_594403bd1123_4.items, accounted check_594403bd1123_4 e s = true) :=
  confirmed_iff check_594403bd1123_4 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十七条（节选）　有下列情形之一的，建立由街道办事处、乡镇人民政府、居（村）民委员会、社区服务机构、业主代表等组成的物业管理委员会：（一）不具备成立业主大会条件的；（二）具备成立业主大会条件但因各种原因未成立的；（三）业主大会成立后，未能选举产生业主委员会的；（四）需要重新选举业主委员会，经物业所在地街道办事处、乡镇人民政府组织指导后仍不能选举产生业主委员会的。
择一事由的触发
-/
def check_594403bd1123_17 : Rule :=
  ⟨"有下列情形之一的，建立由街道办事处、乡镇人民政府、居（村）民委员会、社区服务机构、业主代表等组成的物业管理委员会：", .reason, ["不具备成立业主大会条件的", "具备成立业主大会条件但因各种原因未成立的", "业主大会成立后，未能选举产生业主委员会的", "需要重新选举业主委员会，经物业所在地街道办事处、乡镇人民政府组织指导后仍不能选举产生业主委员会的"]⟩
theorem rule_594403bd1123_17 (e : Evidence) :
    confirmed check_594403bd1123_17 e = true ↔ e.sameCase = true ∧ e.common check_594403bd1123_17.head = .yes ∧
      (∃ s ∈ check_594403bd1123_17.items, matched check_594403bd1123_17 e s = true) ∧
      (requiresAll check_594403bd1123_17.mode = true → ∀ s ∈ check_594403bd1123_17.items, accounted check_594403bd1123_17 e s = true) :=
  confirmed_iff check_594403bd1123_17 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十条（节选）　禁止在面山绿化区域内从事下列行为:（一）擅自改变林地用途；（二）毁林开垦、采石、采砂、采土及其他毁坏林木和林地的行为；（三）在幼林地砍柴、毁苗、放牧；（四）擅自修建建（构）筑物和经营性场所，擅自移动或者损坏森林保护标志；（五）排放污染物或者在非指定地点倾倒、堆放垃圾和废渣；（六）损毁绿化围栏等基础设施；（七）盗伐林木；（八）新建坟墓；（九）其他破坏绿化的行为。
列举禁令的行为命中
-/
def check_7ff6ed31e8b0_20 : Rule :=
  ⟨"禁止在面山绿化区域内从事下列行为:", .prohibited, ["擅自改变林地用途", "毁林开垦、采石、采砂、采土及其他毁坏林木和林地的行为", "在幼林地砍柴、毁苗、放牧", "擅自修建建（构）筑物和经营性场所，擅自移动或者损坏森林保护标志", "排放污染物或者在非指定地点倾倒、堆放垃圾和废渣", "损毁绿化围栏等基础设施", "盗伐林木", "新建坟墓", "其他破坏绿化的行为"]⟩
theorem rule_7ff6ed31e8b0_20 (e : Evidence) :
    confirmed check_7ff6ed31e8b0_20 e = true ↔ e.sameCase = true ∧ e.common check_7ff6ed31e8b0_20.head = .yes ∧
      (∃ s ∈ check_7ff6ed31e8b0_20.items, matched check_7ff6ed31e8b0_20 e s = true) ∧
      (requiresAll check_7ff6ed31e8b0_20.mode = true → ∀ s ∈ check_7ff6ed31e8b0_20.items, accounted check_7ff6ed31e8b0_20 e s = true) :=
  confirmed_iff check_7ff6ed31e8b0_20 e
set_option maxRecDepth 4096 in
example : tests check_7ff6ed31e8b0_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十三条（节选）　热用户不得有下列行为：（一）擅自改变原设计、损坏或者拆除、移动、增设城镇供热设施；（二）隐瞒用热面积或者擅自并网，改变城镇供热设施使用性质及运行方式；（三）擅自在城镇供热设施上安装热循环装置、换热装置和放水装置；（四）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具、温控装置等；（五）室内装修或者其他设施严重遮挡散热器；（六）阻碍供热单位对供热设施进行维护、管理；（七）其他损害供热设施和影响供热效果的行为。
列举禁令的行为命中
-/
def check_8b75c0677101_23 : Rule :=
  ⟨"热用户不得有下列行为：", .prohibited, ["擅自改变原设计、损坏或者拆除、移动、增设城镇供热设施", "隐瞒用热面积或者擅自并网，改变城镇供热设施使用性质及运行方式", "擅自在城镇供热设施上安装热循环装置、换热装置和放水装置", "擅自开启、调节、移动、拆除供热阀门及铅封、计量器具、温控装置等", "室内装修或者其他设施严重遮挡散热器", "阻碍供热单位对供热设施进行维护、管理", "其他损害供热设施和影响供热效果的行为"]⟩
theorem rule_8b75c0677101_23 (e : Evidence) :
    confirmed check_8b75c0677101_23 e = true ↔ e.sameCase = true ∧ e.common check_8b75c0677101_23.head = .yes ∧
      (∃ s ∈ check_8b75c0677101_23.items, matched check_8b75c0677101_23 e s = true) ∧
      (requiresAll check_8b75c0677101_23.mode = true → ∀ s ∈ check_8b75c0677101_23.items, accounted check_8b75c0677101_23 e s = true) :=
  confirmed_iff check_8b75c0677101_23 e
set_option maxRecDepth 4096 in
example : tests check_8b75c0677101_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
