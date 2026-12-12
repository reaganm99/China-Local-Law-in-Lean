import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十二条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法予以补偿。
条件下的两项义务
-/
def check_f29c50d73e8b_12 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法予以补偿"⟩
theorem rule_f29c50d73e8b_12 (e) :
    evaluate check_f29c50d73e8b_12 e = .opposed ↔ Violated check_f29c50d73e8b_12 e :=
  conflict_iff _ _
example : tests check_f29c50d73e8b_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十七条（节选）　城市供水工程竣工后，建设单位应当按照国家规定组织竣工验收；
分句条件义务
-/
def check_32a51c9df1f8_17 : Branch := ⟨.d, "城市供水工程竣工后", "建设单位", "按照国家规定组织竣工验收", ""⟩
theorem rule_32a51c9df1f8_17 (e) :
    evaluate check_32a51c9df1f8_17 e = .opposed ↔ Violated check_32a51c9df1f8_17 e :=
  conflict_iff _ _
example : tests check_32a51c9df1f8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十八条（节选）　确需连接的，应当经城市公共供水单位同意，并在管道连接处采取必要的防护措施。
条件下的两项义务
-/
def check_32a51c9df1f8_18 : Branch := ⟨.dd, "确需连接的", "", "经城市公共供水单位同意", "在管道连接处采取必要的防护措施"⟩
theorem rule_32a51c9df1f8_18 (e) :
    evaluate check_32a51c9df1f8_18 e = .opposed ↔ Violated check_32a51c9df1f8_18 e :=
  conflict_iff _ _
example : tests check_32a51c9df1f8_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第三十三条（节选）　城市公共供水设施抢修时，有关单位和个人应当予以配合，不得阻挠或者干扰抢修工作。
条件下的义务与禁止
-/
def check_32a51c9df1f8_33 : Branch := ⟨.db, "城市公共供水设施抢修时", "有关单位和个人", "予以配合", "阻挠或者干扰抢修工作"⟩
theorem rule_32a51c9df1f8_33 (e) :
    evaluate check_32a51c9df1f8_33 e = .opposed ↔ Violated check_32a51c9df1f8_33 e :=
  conflict_iff _ _
example : tests check_32a51c9df1f8_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第八条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_1c75d3640d9e_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_1c75d3640d9e_8 (e) :
    evaluate check_1c75d3640d9e_8 e = .opposed ↔ Violated check_1c75d3640d9e_8 e :=
  conflict_iff _ _
example : tests check_1c75d3640d9e_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十条（节选）　确需占用或者改变用途的，应当依法办理审批手续。
分句条件义务
-/
def check_1c75d3640d9e_10 : Branch := ⟨.d, "确需占用或者改变用途的", "", "依法办理审批手续", ""⟩
theorem rule_1c75d3640d9e_10 (e) :
    evaluate check_1c75d3640d9e_10 e = .opposed ↔ Violated check_1c75d3640d9e_10 e :=
  conflict_iff _ _
example : tests check_1c75d3640d9e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十一条（节选）　热用户发生变更的，应当到供热单位办理合同变更手续；
分句条件义务
-/
def check_1c75d3640d9e_21 : Branch := ⟨.d, "热用户发生变更的", "", "到供热单位办理合同变更手续", ""⟩
theorem rule_1c75d3640d9e_21 (e) :
    evaluate check_1c75d3640d9e_21 e = .opposed ↔ Violated check_1c75d3640d9e_21 e :=
  conflict_iff _ _
example : tests check_1c75d3640d9e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第九条（节选）　劝阻、制止无效的，应当向城市市容和环境卫生执法等部门举报。
分句条件义务
-/
def check_b26aa68bdaf5_9 : Branch := ⟨.d, "劝阻、制止无效的", "", "向城市市容和环境卫生执法等部门举报", ""⟩
theorem rule_b26aa68bdaf5_9 (e) :
    evaluate check_b26aa68bdaf5_9 e = .opposed ↔ Violated check_b26aa68bdaf5_9 e :=
  conflict_iff _ _
example : tests check_b26aa68bdaf5_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十四条（节选）　突发情况消失后，应当及时向社会公布。
分句条件义务
-/
def check_326ad5b7b7fa_54 : Branch := ⟨.d, "突发情况消失后", "", "及时向社会公布", ""⟩
theorem rule_326ad5b7b7fa_54 (e) :
    evaluate check_326ad5b7b7fa_54 e = .opposed ↔ Violated check_326ad5b7b7fa_54 e :=
  conflict_iff _ _
example : tests check_326ad5b7b7fa_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十九条（节选）　气象灾害应急预案启动后，有关部门和单位应当按照职责和预案确定的分工，做好相应的应急处置工作。
分句条件义务
-/
def check_ecbdbed0905e_19 : Branch := ⟨.d, "气象灾害应急预案启动后", "有关部门和单位", "按照职责和预案确定的分工，做好相应的应急处置工作", ""⟩
theorem rule_ecbdbed0905e_19 (e) :
    evaluate check_ecbdbed0905e_19 e = .opposed ↔ Violated check_ecbdbed0905e_19 e :=
  conflict_iff _ _
example : tests check_ecbdbed0905e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十五条（节选）　生态环境等主管部门接到报告后，应当按照有关规定及时开展调查和环境监测，向同级人民政府和上级生态环境主管部门报告。
分句条件义务
-/
def check_9fe317f3f6e9_45 : Branch := ⟨.d, "生态环境等主管部门接到报告后", "", "按照有关规定及时开展调查和环境监测，向同级人民政府和上级生态环境主管部门报告", ""⟩
theorem rule_9fe317f3f6e9_45 (e) :
    evaluate check_9fe317f3f6e9_45 e = .opposed ↔ Violated check_9fe317f3f6e9_45 e :=
  conflict_iff _ _
example : tests check_9fe317f3f6e9_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十六条（节选）　河流水环境污染事故应急处置工作结束后，事故发生地县级以上人民政府生态环境主管部门应当在本级人民政府的统一部署下，按照有关规定组织评估事故造成的环境影响和损失。
分句条件义务
-/
def check_9fe317f3f6e9_46 : Branch := ⟨.d, "河流水环境污染事故应急处置工作结束后", "事故发生地县级以上人民政府生态环境主管部门", "在本级人民政府的统一部署下，按照有关规定组织评估事故造成的环境影响和损失", ""⟩
theorem rule_9fe317f3f6e9_46 (e) :
    evaluate check_9fe317f3f6e9_46 e = .opposed ↔ Violated check_9fe317f3f6e9_46 e :=
  conflict_iff _ _
example : tests check_9fe317f3f6e9_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十二条（节选）　辽河老街历史文化街区保护范围内不可移动文物有损毁危险的，保护责任人应当立即采取保护措施，并向市文物主管部门报告。
条件下的两项义务
-/
def check_02d0249ae2b0_22 : Branch := ⟨.dd, "辽河老街历史文化街区保护范围内不可移动文物有损毁危险的", "保护责任人", "立即采取保护措施", "向市文物主管部门报告"⟩
theorem rule_02d0249ae2b0_22 (e) :
    evaluate check_02d0249ae2b0_22 e = .opposed ↔ Violated check_02d0249ae2b0_22 e :=
  conflict_iff _ _
example : tests check_02d0249ae2b0_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十三条（节选）　对辽河老街历史文化街区内文物保护单位以外的其他建筑进行修缮的，修缮实施单位或者个人应当按照保护规划和保护修缮计划的要求编制修缮方案，报送市住房和城乡建设、文物主管部门备案。
分句条件义务
-/
def check_02d0249ae2b0_23 : Branch := ⟨.d, "对辽河老街历史文化街区内文物保护单位以外的其他建筑进行修缮的", "修缮实施单位或者个人", "按照保护规划和保护修缮计划的要求编制修缮方案，报送市住房和城乡建设、文物主管部门备案", ""⟩
theorem rule_02d0249ae2b0_23 (e) :
    evaluate check_02d0249ae2b0_23 e = .opposed ↔ Violated check_02d0249ae2b0_23 e :=
  conflict_iff _ _
example : tests check_02d0249ae2b0_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十八条（节选）　对辽河老街历史文化街区内及周边道路进行改建时，应当保持或者恢复传统格局和空间环境，不得新建客运货运枢纽、公交停车场和维修保养场、加油站等设施。
条件下的义务与禁止
-/
def check_02d0249ae2b0_28 : Branch := ⟨.db, "对辽河老街历史文化街区内及周边道路进行改建时", "", "保持或者恢复传统格局和空间环境", "新建客运货运枢纽、公交停车场和维修保养场、加油站等设施"⟩
theorem rule_02d0249ae2b0_28 (e) :
    evaluate check_02d0249ae2b0_28 e = .opposed ↔ Violated check_02d0249ae2b0_28 e :=
  conflict_iff _ _
example : tests check_02d0249ae2b0_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第二十四条（节选）　对不属于本部门职责范围的，应当及时移交有关部门依法查处。
分句条件义务
-/
def check_eb769f1df913_24 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交有关部门依法查处", ""⟩
theorem rule_eb769f1df913_24 (e) :
    evaluate check_eb769f1df913_24 e = .opposed ↔ Violated check_eb769f1df913_24 e :=
  conflict_iff _ _
example : tests check_eb769f1df913_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
