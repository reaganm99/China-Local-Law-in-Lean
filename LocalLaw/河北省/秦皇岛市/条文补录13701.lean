import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十七条（节选）　违反本条例规定，未经许可在入海河流干、支流设置排污口的，由生态环境主管部门依照有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_81b68c1c9d14_37 : Rule :=
  ⟨"违反本条例规定，未经许可在入海河流干、支流设置排污口的", "由生态环境主管部门依照有关法律法规予以处罚", .impose⟩
theorem rule_81b68c1c9d14_37 (e : Evidence) :
    inspectCase check_81b68c1c9d14_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81b68c1c9d14_37.situation = .yes ∧ e.responseScope check_81b68c1c9d14_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81b68c1c9d14_37.branch e = .yes ∧
    e.record check_81b68c1c9d14_37.branch check_81b68c1c9d14_37.response = .yes :=
  documented_iff check_81b68c1c9d14_37 e
example : tests check_81b68c1c9d14_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十八条（节选）　企业和其他生产经营者违反本条例规定，未经污水处理向入海河流水体排放粉浆水、海产品加工废水、洗姜水等季节性污水的，由生态环境主管部门依据水污染防治相关法律法规规定处罚。
处罚条件及认定核对
-/
def check_81b68c1c9d14_38 : Rule :=
  ⟨"企业和其他生产经营者违反本条例规定，未经污水处理向入海河流水体排放粉浆水、海产品加工废水、洗姜水等季节性污水的", "由生态环境主管部门依据水污染防治相关法律法规规定处罚", .impose⟩
theorem rule_81b68c1c9d14_38 (e : Evidence) :
    inspectCase check_81b68c1c9d14_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81b68c1c9d14_38.situation = .yes ∧ e.responseScope check_81b68c1c9d14_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81b68c1c9d14_38.branch e = .yes ∧
    e.record check_81b68c1c9d14_38.branch check_81b68c1c9d14_38.response = .yes :=
  documented_iff check_81b68c1c9d14_38 e
example : tests check_81b68c1c9d14_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五十三条（节选）　违反本条例第三十四条规定损害城市绿化的，按照《河北省绿化条例》等有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_8187ee855d7d_53 : Rule :=
  ⟨"违反本条例第三十四条规定损害城市绿化的", "按照《河北省绿化条例》等有关法律、法规的规定处罚", .refer⟩
theorem rule_8187ee855d7d_53 (e : Evidence) :
    inspectCase check_8187ee855d7d_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8187ee855d7d_53.situation = .yes ∧ e.responseScope check_8187ee855d7d_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8187ee855d7d_53.branch e = .yes ∧
    e.record check_8187ee855d7d_53.branch check_8187ee855d7d_53.response = .yes :=
  documented_iff check_8187ee855d7d_53 e
example : tests check_8187ee855d7d_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第五十八条（节选）　违反本条例第二十七条规定，未取得经营许可经营高风险旅游项目的，依照《无证无照经营查处办法》等法律、法规的有关规定处罚。
处理依据转引核对
-/
def check_c815a808ddc9_58 : Rule :=
  ⟨"违反本条例第二十七条规定，未取得经营许可经营高风险旅游项目的", "依照《无证无照经营查处办法》等法律、法规的有关规定处罚", .refer⟩
theorem rule_c815a808ddc9_58 (e : Evidence) :
    inspectCase check_c815a808ddc9_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c815a808ddc9_58.situation = .yes ∧ e.responseScope check_c815a808ddc9_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c815a808ddc9_58.branch e = .yes ∧
    e.record check_c815a808ddc9_58.branch check_c815a808ddc9_58.response = .yes :=
  documented_iff check_c815a808ddc9_58 e
example : tests check_c815a808ddc9_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十三条（节选）　违反本条例规定，旅游经营者有不正当价格行为的，依照《中华人民共和国价格法》《中华人民共和国消费者权益保护法》等法律、法规的有关规定处罚。
处理依据转引核对
-/
def check_c815a808ddc9_63 : Rule :=
  ⟨"违反本条例规定，旅游经营者有不正当价格行为的", "依照《中华人民共和国价格法》《中华人民共和国消费者权益保护法》等法律、法规的有关规定处罚", .refer⟩
theorem rule_c815a808ddc9_63 (e : Evidence) :
    inspectCase check_c815a808ddc9_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c815a808ddc9_63.situation = .yes ∧ e.responseScope check_c815a808ddc9_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c815a808ddc9_63.branch e = .yes ∧
    e.record check_c815a808ddc9_63.branch check_c815a808ddc9_63.response = .yes :=
  documented_iff check_c815a808ddc9_63 e
example : tests check_c815a808ddc9_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十七条（节选）　违反本条例第十四条第二款规定，施工单位不按照海绵城市建设工程设计图纸或者施工技术标准施工的，由住建或者其他有处罚权的主管部门责令改正，处海绵城市建设工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
责令事项及前提核对
-/
def check_0b9e448314bf_27 : Rule :=
  ⟨"违反本条例第十四条第二款规定，施工单位不按照海绵城市建设工程设计图纸或者施工技术标准施工的", "由住建或者其他有处罚权的主管部门责令改正，处海绵城市建设工程合同价款百分之二以上百分之四以下的罚款", .rectify⟩
theorem rule_0b9e448314bf_27 (e : Evidence) :
    inspectCase check_0b9e448314bf_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b9e448314bf_27.situation = .yes ∧ e.responseScope check_0b9e448314bf_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b9e448314bf_27.branch e = .yes ∧
    e.record check_0b9e448314bf_27.branch check_0b9e448314bf_27.response = .yes :=
  documented_iff check_0b9e448314bf_27 e
example : tests check_0b9e448314bf_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七十二条（节选）　属于违反明码标价规定的，由市场监督主管部门按照价格法律法规的相关规定处罚。
处罚条件及认定核对
-/
def check_a896823fe225_72 : Rule :=
  ⟨"属于违反明码标价规定的", "由市场监督主管部门按照价格法律法规的相关规定处罚", .impose⟩
theorem rule_a896823fe225_72 (e : Evidence) :
    inspectCase check_a896823fe225_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a896823fe225_72.situation = .yes ∧ e.responseScope check_a896823fe225_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a896823fe225_72.branch e = .yes ∧
    e.record check_a896823fe225_72.branch check_a896823fe225_72.response = .yes :=
  documented_iff check_a896823fe225_72 e
example : tests check_a896823fe225_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第二十九条（节选）　违反本条例其他规定的，依照《中华人民共和国文物保护法》《长城保护条例》等法律、法规的有关规定予以处罚。
处理依据转引核对
-/
def check_c9e49466a76d_29 : Rule :=
  ⟨"违反本条例其他规定的", "依照《中华人民共和国文物保护法》《长城保护条例》等法律、法规的有关规定予以处罚", .refer⟩
theorem rule_c9e49466a76d_29 (e : Evidence) :
    inspectCase check_c9e49466a76d_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9e49466a76d_29.situation = .yes ∧ e.responseScope check_c9e49466a76d_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9e49466a76d_29.branch e = .yes ∧
    e.record check_c9e49466a76d_29.branch check_c9e49466a76d_29.response = .yes :=
  documented_iff check_c9e49466a76d_29 e
example : tests check_c9e49466a76d_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
