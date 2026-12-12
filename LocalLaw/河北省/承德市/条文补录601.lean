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

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十二条（节选）　现有管线设施不符合城市容貌标准的，产权单位或者使用单位应当按照各级人民政府的规划进行改造。
分句条件义务
-/
def check_08bf0beaa2b4_12 : Branch := ⟨.d, "现有管线设施不符合城市容貌标准的", "产权单位或者使用单位", "按照各级人民政府的规划进行改造", ""⟩
theorem rule_08bf0beaa2b4_12 (e) :
    evaluate check_08bf0beaa2b4_12 e = .opposed ↔ Violated check_08bf0beaa2b4_12 e :=
  conflict_iff _ _
example : tests check_08bf0beaa2b4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十三条（节选）　业主拒不告知或者违反相关规定的，物业服务人应当及时告知并劝阻；
分句条件义务
-/
def check_cde8c0d8a177_33 : Branch := ⟨.d, "业主拒不告知或者违反相关规定的", "物业服务人", "及时告知并劝阻", ""⟩
theorem rule_cde8c0d8a177_33 (e) :
    evaluate check_cde8c0d8a177_33 e = .opposed ↔ Violated check_cde8c0d8a177_33 e :=
  conflict_iff _ _
example : tests check_cde8c0d8a177_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十六条（节选）　纠纷当事人符合司法救助条件的，人民法院、人民检察院、公安机关应当依法提供司法救助；
分句条件义务
-/
def check_c6a337a87b6d_36 : Branch := ⟨.d, "纠纷当事人符合司法救助条件的", "人民法院、人民检察院、公安机关", "依法提供司法救助", ""⟩
theorem rule_c6a337a87b6d_36 (e) :
    evaluate check_c6a337a87b6d_36 e = .opposed ↔ Violated check_c6a337a87b6d_36 e :=
  conflict_iff _ _
example : tests check_c6a337a87b6d_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十条（节选）　无法密闭的，应当采取措施减少废气排放；
分句条件义务
-/
def check_6aecc2db863b_10 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_6aecc2db863b_10 (e) :
    evaluate check_6aecc2db863b_10 e = .opposed ↔ Violated check_6aecc2db863b_10 e :=
  conflict_iff _ _
example : tests check_6aecc2db863b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第十三条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_ac6330a8d3fd_13 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_ac6330a8d3fd_13 (e) :
    evaluate check_ac6330a8d3fd_13 e = .opposed ↔ Violated check_ac6330a8d3fd_13 e :=
  conflict_iff _ _
example : tests check_ac6330a8d3fd_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第十条（节选）　已经建成的，应当限期拆除、迁移或者改建。
分句条件义务
-/
def check_6c421be4ed2c_10 : Branch := ⟨.d, "已经建成的", "", "限期拆除、迁移或者改建", ""⟩
theorem rule_6c421be4ed2c_10 (e) :
    evaluate check_6c421be4ed2c_10 e = .opposed ↔ Violated check_6c421be4ed2c_10 e :=
  conflict_iff _ _
example : tests check_6c421be4ed2c_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十五条（节选）　市、县级人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告水源涵养工作情况，并向社会公开。
条件下的两项义务
-/
def check_29d50d881d55_25 : Branch := ⟨.dd, "市、县级人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告水源涵养工作情况", "向社会公开"⟩
theorem rule_29d50d881d55_25 (e) :
    evaluate check_29d50d881d55_25 e = .opposed ↔ Violated check_29d50d881d55_25 e :=
  conflict_iff _ _
example : tests check_29d50d881d55_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第三十一条（节选）　经查证属实的，应当给予奖励。
分句条件义务
-/
def check_29d50d881d55_31 : Branch := ⟨.d, "经查证属实的", "", "给予奖励", ""⟩
theorem rule_29d50d881d55_31 (e) :
    evaluate check_29d50d881d55_31 e = .opposed ↔ Violated check_29d50d881d55_31 e :=
  conflict_iff _ _
example : tests check_29d50d881d55_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十条（节选）　本市各级人民政府及其有关部门应当加强政府采购、政府与社会资本合作、招标投标、招商引资、地方政府债务等重点领域的政务诚信建设，不得以行政区划、机构职能调整或者政府换届、相关负责人员更替等理由不履行向经营主体依法作出的政策承诺或者依法订立的合同约定义务。
义务与禁止
-/
def check_c9bfc578c8ab_10 : Branch := ⟨.db, "", "本市各级人民政府及其有关部门", "加强政府采购、政府与社会资本合作、招标投标、招商引资、地方政府债务等重点领域的政务诚信建设", "以行政区划、机构职能调整或者政府换届、相关负责人员更替等理由不履行向经营主体依法作出的政策承诺或者依法订立的合同约定义务"⟩
theorem rule_c9bfc578c8ab_10 (e) :
    evaluate check_c9bfc578c8ab_10 e = .opposed ↔ Violated check_c9bfc578c8ab_10 e :=
  conflict_iff _ _
example : tests check_c9bfc578c8ab_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第三十条（节选）　信用信息提供单位发现其提供的信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时报送社会信用主管部门。
条件下的两项义务
-/
def check_c9bfc578c8ab_30 : Branch := ⟨.dd, "信用信息提供单位发现其提供的信息存在错误、遗漏的", "", "及时更正", "将更正后的信息及时报送社会信用主管部门"⟩
theorem rule_c9bfc578c8ab_30 (e) :
    evaluate check_c9bfc578c8ab_30 e = .opposed ↔ Violated check_c9bfc578c8ab_30 e :=
  conflict_iff _ _
example : tests check_c9bfc578c8ab_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十九条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_3a026e843f07_19 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_3a026e843f07_19 (e) :
    evaluate check_3a026e843f07_19 e = .opposed ↔ Violated check_3a026e843f07_19 e :=
  conflict_iff _ _
example : tests check_3a026e843f07_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十六条（节选）　发现存在火灾隐患的，应当告知有关责任人员采取措施消除火灾隐患；
分句条件义务
-/
def check_ca3c3155b874_16 : Branch := ⟨.d, "发现存在火灾隐患的", "", "告知有关责任人员采取措施消除火灾隐患", ""⟩
theorem rule_ca3c3155b874_16 (e) :
    evaluate check_ca3c3155b874_16 e = .opposed ↔ Violated check_ca3c3155b874_16 e :=
  conflict_iff _ _
example : tests check_ca3c3155b874_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
