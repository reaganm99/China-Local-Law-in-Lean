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

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十五条（节选）　各级人民政府及其有关部门应当全面履行向市场主体依法作出的承诺以及订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约、毁约。
义务与禁止
-/
def check_86e46b5115c1_15 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "全面履行向市场主体依法作出的承诺以及订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约、毁约"⟩
theorem rule_86e46b5115c1_15 (e) :
    evaluate check_86e46b5115c1_15 e = .opposed ↔ Violated check_86e46b5115c1_15 e :=
  conflict_iff _ _
example : tests check_86e46b5115c1_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八条（节选）　新建物业出售前，建设单位应当将划定的住宅物业管理区域向物业所在地县（区）物业管理主管部门备案，并将已备案的住宅物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_103ab5ba880e_8 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的住宅物业管理区域向物业所在地县（区）物业管理主管部门备案", "将已备案的住宅物业管理区域在商品房买卖合同中明示"⟩
theorem rule_103ab5ba880e_8 (e) :
    evaluate check_103ab5ba880e_8 e = .opposed ↔ Violated check_103ab5ba880e_8 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第二十六条（节选）　业主大会讨论的事项需要表决的，应当采用纸质实名投票表决；
分句条件义务
-/
def check_103ab5ba880e_26 : Branch := ⟨.d, "业主大会讨论的事项需要表决的", "", "采用纸质实名投票表决", ""⟩
theorem rule_103ab5ba880e_26 (e) :
    evaluate check_103ab5ba880e_26 e = .opposed ↔ Violated check_103ab5ba880e_26 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第三十九条（节选）　主任因故不能召集和主持的，应当指定一名副主任召集和主持。
分句条件义务
-/
def check_103ab5ba880e_39 : Branch := ⟨.d, "主任因故不能召集和主持的", "", "指定一名副主任召集和主持", ""⟩
theorem rule_103ab5ba880e_39 (e) :
    evaluate check_103ab5ba880e_39 e = .opposed ↔ Violated check_103ab5ba880e_39 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五十六条（节选）　更换物业服务企业的，业主委员会应当在物业所在地街道办事处（镇人民政府）的指导下，会同有关物业服务企业及时对物业共用部分、共用设施设备的使用维护现状予以查验和确认。
分句条件义务
-/
def check_103ab5ba880e_56 : Branch := ⟨.d, "更换物业服务企业的", "业主委员会", "在物业所在地街道办事处（镇人民政府）的指导下，会同有关物业服务企业及时对物业共用部分、共用设施设备的使用维护现状予以查验和确认", ""⟩
theorem rule_103ab5ba880e_56 (e) :
    evaluate check_103ab5ba880e_56 e = .opposed ↔ Violated check_103ab5ba880e_56 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五十七条（节选）　实行政府指导价的，价格主管部门应当会同同级物业管理主管部门制定收费标准，并向社会公开；
条件下的两项义务
-/
def check_103ab5ba880e_57 : Branch := ⟨.dd, "实行政府指导价的", "价格主管部门", "会同同级物业管理主管部门制定收费标准", "向社会公开"⟩
theorem rule_103ab5ba880e_57 (e) :
    evaluate check_103ab5ba880e_57 e = .opposed ↔ Violated check_103ab5ba880e_57 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十九条（节选）　住宅专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金。
分句条件义务
-/
def check_103ab5ba880e_69 : Branch := ⟨.d, "住宅专项维修资金余额不足首期筹集金额百分之三十的", "业主", "按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金", ""⟩
theorem rule_103ab5ba880e_69 (e) :
    evaluate check_103ab5ba880e_69 e = .opposed ↔ Violated check_103ab5ba880e_69 e :=
  conflict_iff _ _
example : tests check_103ab5ba880e_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十八条（节选）　确定为经营性停车场和收费道路停车泊位的，应当通过招标、拍卖等竞争性方式公开选择经营者。
分句条件义务
-/
def check_abb0fd635a27_18 : Branch := ⟨.d, "确定为经营性停车场和收费道路停车泊位的", "", "通过招标、拍卖等竞争性方式公开选择经营者", ""⟩
theorem rule_abb0fd635a27_18 (e) :
    evaluate check_abb0fd635a27_18 e = .opposed ↔ Violated check_abb0fd635a27_18 e :=
  conflict_iff _ _
example : tests check_abb0fd635a27_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二十三条（节选）　业主要求承租车位、车库的，建设单位不得只售不租。
分句条件禁止
-/
def check_abb0fd635a27_23 : Branch := ⟨.b, "业主要求承租车位、车库的", "建设单位", "只售不租", ""⟩
theorem rule_abb0fd635a27_23 (e) :
    evaluate check_abb0fd635a27_23 e = .opposed ↔ Violated check_abb0fd635a27_23 e :=
  conflict_iff _ _
example : tests check_abb0fd635a27_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第十四条（节选）　确需改变用途的，应当依法报经自然资源和规划部门同意，报原批准用地的人民政府批准。
分句条件义务
-/
def check_be9b66173cfc_14 : Branch := ⟨.d, "确需改变用途的", "", "依法报经自然资源和规划部门同意，报原批准用地的人民政府批准", ""⟩
theorem rule_be9b66173cfc_14 (e) :
    evaluate check_be9b66173cfc_14 e = .opposed ↔ Violated check_be9b66173cfc_14 e :=
  conflict_iff _ _
example : tests check_be9b66173cfc_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十四条（节选）　提出地方性法规案的，应当在市人民代表大会或者常务委员会会议举行的十日前，按照格式和数量要求提交法规草案和说明以及必要的参阅资料；
分句条件义务
-/
def check_979ba8366144_14 : Branch := ⟨.d, "提出地方性法规案的", "", "在市人民代表大会或者常务委员会会议举行的十日前，按照格式和数量要求提交法规草案和说明以及必要的参阅资料", ""⟩
theorem rule_979ba8366144_14 (e) :
    evaluate check_979ba8366144_14 e = .opposed ↔ Violated check_979ba8366144_14 e :=
  conflict_iff _ _
example : tests check_979ba8366144_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十六条（节选）　属于市人民代表大会审议表决的，应当由主席团决定是否列入会议议程；
分句条件义务
-/
def check_979ba8366144_16 : Branch := ⟨.d, "属于市人民代表大会审议表决的", "", "由主席团决定是否列入会议议程", ""⟩
theorem rule_979ba8366144_16 (e) :
    evaluate check_979ba8366144_16 e = .opposed ↔ Violated check_979ba8366144_16 e :=
  conflict_iff _ _
example : tests check_979ba8366144_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十九条（节选）　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案向社会公布，广泛征求意见。
分句条件义务
-/
def check_979ba8366144_39 : Branch := ⟨.d, "地方性法规案经常务委员会会议第一次审议后", "法制工作委员会", "将法规草案向社会公布，广泛征求意见", ""⟩
theorem rule_979ba8366144_39 (e) :
    evaluate check_979ba8366144_39 e = .opposed ↔ Violated check_979ba8366144_39 e :=
  conflict_iff _ _
example : tests check_979ba8366144_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十条（节选）　属于其他部门职责范围的，应当及时移送查处，并告知投诉、举报人。
条件下的两项义务
-/
def check_886a0c835495_10 : Branch := ⟨.dd, "属于其他部门职责范围的", "", "及时移送查处", "告知投诉、举报人"⟩
theorem rule_886a0c835495_10 (e) :
    evaluate check_886a0c835495_10 e = .opposed ↔ Violated check_886a0c835495_10 e :=
  conflict_iff _ _
example : tests check_886a0c835495_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十三条（节选）　生态环境行政主管部门发现饮用水水源水质未达到国家规定标准的，应当立即向同级人民政府报告，并及时向有关行政主管部门和可能受到影响的供水单位通报。
条件下的两项义务
-/
def check_886a0c835495_23 : Branch := ⟨.dd, "生态环境行政主管部门发现饮用水水源水质未达到国家规定标准的", "", "立即向同级人民政府报告", "及时向有关行政主管部门和可能受到影响的供水单位通报"⟩
theorem rule_886a0c835495_23 (e) :
    evaluate check_886a0c835495_23 e = .opposed ↔ Violated check_886a0c835495_23 e :=
  conflict_iff _ _
example : tests check_886a0c835495_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第二十七条（节选）　发生地下管线事故后，地下管线建设单位、地下管线使用单位应当按照应急预案组织抢修，并及时向相关主管部门报告。
条件下的两项义务
-/
def check_519bd1f33e7f_27 : Branch := ⟨.dd, "发生地下管线事故后", "地下管线建设单位、地下管线使用单位", "按照应急预案组织抢修", "及时向相关主管部门报告"⟩
theorem rule_519bd1f33e7f_27 (e) :
    evaluate check_519bd1f33e7f_27 e = .opposed ↔ Violated check_519bd1f33e7f_27 e :=
  conflict_iff _ _
example : tests check_519bd1f33e7f_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第二十九条（节选）　改建、接驳、维护、保养地下管线等需要破土施工的，地下管线建设单位或者地下管线使用单位应当依法办理相应许可，并在施工现场公示。
条件下的两项义务
-/
def check_519bd1f33e7f_29 : Branch := ⟨.dd, "改建、接驳、维护、保养地下管线等需要破土施工的", "地下管线建设单位或者地下管线使用单位", "依法办理相应许可", "在施工现场公示"⟩
theorem rule_519bd1f33e7f_29 (e) :
    evaluate check_519bd1f33e7f_29 e = .opposed ↔ Violated check_519bd1f33e7f_29 e :=
  conflict_iff _ _
example : tests check_519bd1f33e7f_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第十一条（节选）　利用建（构）筑物外立面设置夜景亮化设施的，应当符合城市照明管理规定以及技术规范，并与建（构）筑物外立面的主体色调、造型和设计风格相协调。
条件下的两项义务
-/
def check_3abed9de5f4e_11 : Branch := ⟨.dd, "利用建（构）筑物外立面设置夜景亮化设施的", "", "符合城市照明管理规定以及技术规范", "与建（构）筑物外立面的主体色调、造型和设计风格相协调"⟩
theorem rule_3abed9de5f4e_11 (e) :
    evaluate check_3abed9de5f4e_11 e = .opposed ↔ Violated check_3abed9de5f4e_11 e :=
  conflict_iff _ _
example : tests check_3abed9de5f4e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第十九条（节选）　城市道路及其附属设施出现缺损、移位、脏污的，应当及时修复、清理；
分句条件义务
-/
def check_3abed9de5f4e_19 : Branch := ⟨.d, "城市道路及其附属设施出现缺损、移位、脏污的", "", "及时修复、清理", ""⟩
theorem rule_3abed9de5f4e_19 (e) :
    evaluate check_3abed9de5f4e_19 e = .opposed ↔ Violated check_3abed9de5f4e_19 e :=
  conflict_iff _ _
example : tests check_3abed9de5f4e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四十条（节选）　从事码头、船舶装卸作业的，应当采取措施防止货物或者垃圾污染水域。
分句条件义务
-/
def check_3abed9de5f4e_40 : Branch := ⟨.d, "从事码头、船舶装卸作业的", "", "采取措施防止货物或者垃圾污染水域", ""⟩
theorem rule_3abed9de5f4e_40 (e) :
    evaluate check_3abed9de5f4e_40 e = .opposed ↔ Violated check_3abed9de5f4e_40 e :=
  conflict_iff _ _
example : tests check_3abed9de5f4e_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四十六条（节选）　超过三个月的，建设单位应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_3abed9de5f4e_46 : Branch := ⟨.d, "超过三个月的", "建设单位", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_3abed9de5f4e_46 (e) :
    evaluate check_3abed9de5f4e_46 e = .opposed ↔ Violated check_3abed9de5f4e_46 e :=
  conflict_iff _ _
example : tests check_3abed9de5f4e_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十六条（节选）　属于其他部门职责范围的，应当及时移送查处。
分句条件义务
-/
def check_34dc7f8cd778_26 : Branch := ⟨.d, "属于其他部门职责范围的", "", "及时移送查处", ""⟩
theorem rule_34dc7f8cd778_26 (e) :
    evaluate check_34dc7f8cd778_26 e = .opposed ↔ Violated check_34dc7f8cd778_26 e :=
  conflict_iff _ _
example : tests check_34dc7f8cd778_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第十条（节选）　在规划编制及建设工程设计方案审查时，自然资源和规划部门应当对风景名胜区、综合公园类永久性绿地周边建筑的体量、高度、色彩和造型等实施规划控制，促进整体协调。
分句条件义务
-/
def check_9fdb08eda5ed_10 : Branch := ⟨.d, "在规划编制及建设工程设计方案审查时", "自然资源和规划部门", "对风景名胜区、综合公园类永久性绿地周边建筑的体量、高度、色彩和造型等实施规划控制，促进整体协调", ""⟩
theorem rule_9fdb08eda5ed_10 (e) :
    evaluate check_9fdb08eda5ed_10 e = .opposed ↔ Violated check_9fdb08eda5ed_10 e :=
  conflict_iff _ _
example : tests check_9fdb08eda5ed_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第十二条（节选）　属于其他部门职责范围的，应当及时移送查处。
分句条件义务
-/
def check_9fdb08eda5ed_12 : Branch := ⟨.d, "属于其他部门职责范围的", "", "及时移送查处", ""⟩
theorem rule_9fdb08eda5ed_12 (e) :
    evaluate check_9fdb08eda5ed_12 e = .opposed ↔ Violated check_9fdb08eda5ed_12 e :=
  conflict_iff _ _
example : tests check_9fdb08eda5ed_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十二条（节选）　造成损失的，应当赔偿损失。
分句条件义务
-/
def check_9fdb08eda5ed_22 : Branch := ⟨.d, "造成损失的", "", "赔偿损失", ""⟩
theorem rule_9fdb08eda5ed_22 (e) :
    evaluate check_9fdb08eda5ed_22 e = .opposed ↔ Violated check_9fdb08eda5ed_22 e :=
  conflict_iff _ _
example : tests check_9fdb08eda5ed_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十一条（节选）　发布时，应当确定湿地管护责任单位。
分句条件义务
-/
def check_bfc91567ae57_11 : Branch := ⟨.d, "发布时", "", "确定湿地管护责任单位", ""⟩
theorem rule_bfc91567ae57_11 (e) :
    evaluate check_bfc91567ae57_11 e = .opposed ↔ Violated check_bfc91567ae57_11 e :=
  conflict_iff _ _
example : tests check_bfc91567ae57_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十三条（节选）　确需引进的，应当进行科学评估，并依法取得批准。
条件下的两项义务
-/
def check_bfc91567ae57_23 : Branch := ⟨.dd, "确需引进的", "", "进行科学评估", "依法取得批准"⟩
theorem rule_bfc91567ae57_23 (e) :
    evaluate check_bfc91567ae57_23 e = .opposed ↔ Violated check_bfc91567ae57_23 e :=
  conflict_iff _ _
example : tests check_bfc91567ae57_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
