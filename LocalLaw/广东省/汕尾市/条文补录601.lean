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

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十一条（节选）　因国家利益、社会公共利益或者其他法定事由需要改变政策承诺、合同约定的，应当严格依照法定权限和程序进行，并对相关市场主体的损失依法予以公平、合理、及时的补偿。
条件下的两项义务
-/
def check_485ca466dd1f_31 : Branch := ⟨.dd, "因国家利益、社会公共利益或者其他法定事由需要改变政策承诺、合同约定的", "", "严格依照法定权限和程序进行", "对相关市场主体的损失依法予以公平、合理、及时的补偿"⟩
theorem rule_485ca466dd1f_31 (e) :
    evaluate check_485ca466dd1f_31 e = .opposed ↔ Violated check_485ca466dd1f_31 e :=
  conflict_iff _ _
example : tests check_485ca466dd1f_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第九条（节选）　确需修改的，应当报原审批机关同意后按照法定程序进行。
分句条件义务
-/
def check_413127287423_9 : Branch := ⟨.d, "确需修改的", "", "报原审批机关同意后按照法定程序进行", ""⟩
theorem rule_413127287423_9 (e) :
    evaluate check_413127287423_9 e = .opposed ↔ Violated check_413127287423_9 e :=
  conflict_iff _ _
example : tests check_413127287423_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十四条（节选）　生态环境影响评价文件报批前，建设单位应当征求社会公众意见，并公示生态环境影响评价结论。
条件下的两项义务
-/
def check_6bcbf1f710e4_24 : Branch := ⟨.dd, "生态环境影响评价文件报批前", "建设单位", "征求社会公众意见", "公示生态环境影响评价结论"⟩
theorem rule_6bcbf1f710e4_24 (e) :
    evaluate check_6bcbf1f710e4_24 e = .opposed ↔ Violated check_6bcbf1f710e4_24 e :=
  conflict_iff _ _
example : tests check_6bcbf1f710e4_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十八条（节选）　社会监督员将生活垃圾分类工作存在问题向市容和环境卫生主管部门反映的，市容和环境卫生主管部门应当依法及时处理，并向社会监督员反馈处理情况。
条件下的两项义务
-/
def check_6bcbf1f710e4_28 : Branch := ⟨.dd, "社会监督员将生活垃圾分类工作存在问题向市容和环境卫生主管部门反映的", "市容和环境卫生主管部门", "依法及时处理", "向社会监督员反馈处理情况"⟩
theorem rule_6bcbf1f710e4_28 (e) :
    evaluate check_6bcbf1f710e4_28 e = .opposed ↔ Violated check_6bcbf1f710e4_28 e :=
  conflict_iff _ _
example : tests check_6bcbf1f710e4_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十四条（节选）　三线出现重大事故隐患或者发生安全事故的，三线运营企业应当按照应急预案组织隐患排查治理、事故救援抢修，并按照规定向三线主管部门和应急管理主管部门报告。
条件下的两项义务
-/
def check_7ff37d4643af_24 : Branch := ⟨.dd, "三线出现重大事故隐患或者发生安全事故的", "三线运营企业", "按照应急预案组织隐患排查治理、事故救援抢修", "按照规定向三线主管部门和应急管理主管部门报告"⟩
theorem rule_7ff37d4643af_24 (e) :
    evaluate check_7ff37d4643af_24 e = .opposed ↔ Violated check_7ff37d4643af_24 e :=
  conflict_iff _ _
example : tests check_7ff37d4643af_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十二条（节选）　单位和个人应当尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员履行职责。
义务与禁止
-/
def check_54e14f82404f_12 : Branch := ⟨.db, "", "单位和个人", "尊重市容和环境卫生工作人员的劳动", "妨碍、阻挠市容和环境卫生工作人员履行职责"⟩
theorem rule_54e14f82404f_12 (e) :
    evaluate check_54e14f82404f_12 e = .opposed ↔ Violated check_54e14f82404f_12 e :=
  conflict_iff _ _
example : tests check_54e14f82404f_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十一条（节选）　利用车辆张贴、绘制、设置广告或者宣传品的，应当保持整洁、完好；
分句条件义务
-/
def check_54e14f82404f_31 : Branch := ⟨.d, "利用车辆张贴、绘制、设置广告或者宣传品的", "", "保持整洁、完好", ""⟩
theorem rule_54e14f82404f_31 (e) :
    evaluate check_54e14f82404f_31 e = .opposed ↔ Violated check_54e14f82404f_31 e :=
  conflict_iff _ _
example : tests check_54e14f82404f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四十五条（节选）　单位和个人应当将工程渣土、建筑垃圾倾倒在指定场所，不得随意倾倒。
义务与禁止
-/
def check_54e14f82404f_45 : Branch := ⟨.db, "", "单位和个人", "将工程渣土、建筑垃圾倾倒在指定场所", "随意倾倒"⟩
theorem rule_54e14f82404f_45 (e) :
    evaluate check_54e14f82404f_45 e = .opposed ↔ Violated check_54e14f82404f_45 e :=
  conflict_iff _ _
example : tests check_54e14f82404f_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四十六条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，不得影响环境卫生。
条件下的义务与禁止
-/
def check_54e14f82404f_46 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响环境卫生"⟩
theorem rule_54e14f82404f_46 (e) :
    evaluate check_54e14f82404f_46 e = .opposed ↔ Violated check_54e14f82404f_46 e :=
  conflict_iff _ _
example : tests check_54e14f82404f_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十二条（节选）　影响交通运行的，应当及时调整或者撤销。
分句条件义务
-/
def check_a24f30ef88c4_22 : Branch := ⟨.d, "影响交通运行的", "", "及时调整或者撤销", ""⟩
theorem rule_a24f30ef88c4_22 (e) :
    evaluate check_a24f30ef88c4_22 e = .opposed ↔ Violated check_a24f30ef88c4_22 e :=
  conflict_iff _ _
example : tests check_a24f30ef88c4_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十四条（节选）　依法已由城市管理行政主管部门相对集中行使行政处罚权的，有关部门应当继续行使监督管理权，并协助和配合城市管理行政主管部门行使相对集中行政处罚权。
条件下的两项义务
-/
def check_a24f30ef88c4_34 : Branch := ⟨.dd, "依法已由城市管理行政主管部门相对集中行使行政处罚权的", "有关部门", "继续行使监督管理权", "协助和配合城市管理行政主管部门行使相对集中行政处罚权"⟩
theorem rule_a24f30ef88c4_34 (e) :
    evaluate check_a24f30ef88c4_34 e = .opposed ↔ Violated check_a24f30ef88c4_34 e :=
  conflict_iff _ _
example : tests check_a24f30ef88c4_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十五条（节选）　不予立案的，应当将理由书面告知移送部门。
分句条件义务
-/
def check_a24f30ef88c4_35 : Branch := ⟨.d, "不予立案的", "", "将理由书面告知移送部门", ""⟩
theorem rule_a24f30ef88c4_35 (e) :
    evaluate check_a24f30ef88c4_35 e = .opposed ↔ Violated check_a24f30ef88c4_35 e :=
  conflict_iff _ _
example : tests check_a24f30ef88c4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第十一条（节选）　物业服务企业、业主委员会发现物业管理区域内发生违反居住出租房屋安全管理法律、法规规定的行为的，应当予以劝阻、制止；
分句条件义务
-/
def check_1f7a8b958c6a_11 : Branch := ⟨.d, "物业服务企业、业主委员会发现物业管理区域内发生违反居住出租房屋安全管理法律、法规规定的行为的", "", "予以劝阻、制止", ""⟩
theorem rule_1f7a8b958c6a_11 (e) :
    evaluate check_1f7a8b958c6a_11 e = .opposed ↔ Violated check_1f7a8b958c6a_11 e :=
  conflict_iff _ _
example : tests check_1f7a8b958c6a_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第二十八条（节选）　确需设置的，应当能从内部易于开启，不得影响逃生疏散和灭火救援；
条件下的义务与禁止
-/
def check_1f7a8b958c6a_28 : Branch := ⟨.db, "确需设置的", "", "能从内部易于开启", "影响逃生疏散和灭火救援"⟩
theorem rule_1f7a8b958c6a_28 (e) :
    evaluate check_1f7a8b958c6a_28 e = .opposed ↔ Violated check_1f7a8b958c6a_28 e :=
  conflict_iff _ _
example : tests check_1f7a8b958c6a_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三十一条（节选）　出租人和承租人不予配合的，应当依法及时采取措施，消除隐患。
分句条件义务
-/
def check_1f7a8b958c6a_31 : Branch := ⟨.d, "出租人和承租人不予配合的", "", "依法及时采取措施，消除隐患", ""⟩
theorem rule_1f7a8b958c6a_31 (e) :
    evaluate check_1f7a8b958c6a_31 e = .opposed ↔ Violated check_1f7a8b958c6a_31 e :=
  conflict_iff _ _
example : tests check_1f7a8b958c6a_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十七条（节选）　对未按照扬尘污染防治措施施工的，应当要求施工单位立即改正，并及时报告建设单位。
条件下的两项义务
-/
def check_6f3808e8ec6e_17 : Branch := ⟨.dd, "对未按照扬尘污染防治措施施工的", "", "要求施工单位立即改正", "及时报告建设单位"⟩
theorem rule_6f3808e8ec6e_17 (e) :
    evaluate check_6f3808e8ec6e_17 e = .opposed ↔ Violated check_6f3808e8ec6e_17 e :=
  conflict_iff _ _
example : tests check_6f3808e8ec6e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十八条（节选）　超过四十八小时不作业的，应当采取覆盖等扬尘污染防治措施。
分句条件义务
-/
def check_6f3808e8ec6e_18 : Branch := ⟨.d, "超过四十八小时不作业的", "", "采取覆盖等扬尘污染防治措施", ""⟩
theorem rule_6f3808e8ec6e_18 (e) :
    evaluate check_6f3808e8ec6e_18 e = .opposed ↔ Violated check_6f3808e8ec6e_18 e :=
  conflict_iff _ _
example : tests check_6f3808e8ec6e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十九条（节选）　超过三个月未开工的，应当进行绿化、铺装或者遮盖等有效扬尘污染防治措施。
分句条件义务
-/
def check_6f3808e8ec6e_29 : Branch := ⟨.d, "超过三个月未开工的", "", "进行绿化、铺装或者遮盖等有效扬尘污染防治措施", ""⟩
theorem rule_6f3808e8ec6e_29 (e) :
    evaluate check_6f3808e8ec6e_29 e = .opposed ↔ Violated check_6f3808e8ec6e_29 e :=
  conflict_iff _ _
example : tests check_6f3808e8ec6e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第四十条（节选）　发现产品或者服务信息违反相关法律法规的，应当依法采取必要的处置措施，并向有关主管部门报告。
条件下的两项义务
-/
def check_fb670b6773b9_40 : Branch := ⟨.dd, "发现产品或者服务信息违反相关法律法规的", "", "依法采取必要的处置措施", "向有关主管部门报告"⟩
theorem rule_fb670b6773b9_40 (e) :
    evaluate check_fb670b6773b9_40 e = .opposed ↔ Violated check_fb670b6773b9_40 e :=
  conflict_iff _ _
example : tests check_fb670b6773b9_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第三十五条（节选）　其他电力用户对电能质量、供电连续性的要求高于国家电能质量标准的，供电企业应当根据其必要性和电网的可能，提供相应的电力。
分句条件义务
-/
def check_0a0db946e73b_35 : Branch := ⟨.d, "其他电力用户对电能质量、供电连续性的要求高于国家电能质量标准的", "供电企业", "根据其必要性和电网的可能，提供相应的电力", ""⟩
theorem rule_0a0db946e73b_35 (e) :
    evaluate check_0a0db946e73b_35 e = .opposed ↔ Violated check_0a0db946e73b_35 e :=
  conflict_iff _ _
example : tests check_0a0db946e73b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第六条（节选）　对矛盾纠纷有可能激化的，应当依法采取有针对性的预防措施；
分句条件义务
-/
def check_9cb46f0e8a75_6 : Branch := ⟨.d, "对矛盾纠纷有可能激化的", "", "依法采取有针对性的预防措施", ""⟩
theorem rule_9cb46f0e8a75_6 (e) :
    evaluate check_9cb46f0e8a75_6 e = .opposed ↔ Violated check_9cb46f0e8a75_6 e :=
  conflict_iff _ _
example : tests check_9cb46f0e8a75_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第二十四条（节选）　仲裁机构、行政裁决机关、行政复议机关等单位收到矛盾纠纷化解申请后，应当按照职责及时予以处理；
分句条件义务
-/
def check_9cb46f0e8a75_24 : Branch := ⟨.d, "仲裁机构、行政裁决机关、行政复议机关等单位收到矛盾纠纷化解申请后", "", "按照职责及时予以处理", ""⟩
theorem rule_9cb46f0e8a75_24 (e) :
    evaluate check_9cb46f0e8a75_24 e = .opposed ↔ Violated check_9cb46f0e8a75_24 e :=
  conflict_iff _ _
example : tests check_9cb46f0e8a75_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十五条（节选）　发生突发事件造成或者可能造成红色资源重大损失时，保护责任人应当立即采取救护措施，并及时向所在地人民政府报告。
条件下的两项义务
-/
def check_af3e5da15d36_25 : Branch := ⟨.dd, "发生突发事件造成或者可能造成红色资源重大损失时", "保护责任人", "立即采取救护措施", "及时向所在地人民政府报告"⟩
theorem rule_af3e5da15d36_25 (e) :
    evaluate check_af3e5da15d36_25 e = .opposed ↔ Violated check_af3e5da15d36_25 e :=
  conflict_iff _ _
example : tests check_af3e5da15d36_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
