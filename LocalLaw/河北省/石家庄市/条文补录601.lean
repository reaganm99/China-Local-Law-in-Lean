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

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十八条（节选）　因国家利益、社会公共利益确需变更政策承诺或者合同约定的，应当依照法定权限和程序进行，依法对市场主体的损失给予合理补偿。
分句条件义务
-/
def check_cc0a9c3d7703_38 : Branch := ⟨.d, "因国家利益、社会公共利益确需变更政策承诺或者合同约定的", "", "依照法定权限和程序进行，依法对市场主体的损失给予合理补偿", ""⟩
theorem rule_cc0a9c3d7703_38 (e) :
    evaluate check_cc0a9c3d7703_38 e = .opposed ↔ Violated check_cc0a9c3d7703_38 e :=
  conflict_iff _ _
example : tests check_cc0a9c3d7703_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十三条（节选）　确需实施行政强制的，应当尽可能减少对市场主体正常生产经营活动的影响。
分句条件义务
-/
def check_cc0a9c3d7703_53 : Branch := ⟨.d, "确需实施行政强制的", "", "尽可能减少对市场主体正常生产经营活动的影响", ""⟩
theorem rule_cc0a9c3d7703_53 (e) :
    evaluate check_cc0a9c3d7703_53 e = .opposed ↔ Violated check_cc0a9c3d7703_53 e :=
  conflict_iff _ _
example : tests check_cc0a9c3d7703_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十六条（节选）　对供热单位的供热设施实施应急接管的，应当在其供热范围内公告，并听取被接管单位的陈述和申辩。
条件下的两项义务
-/
def check_9320edbd03ef_26 : Branch := ⟨.dd, "对供热单位的供热设施实施应急接管的", "", "在其供热范围内公告", "听取被接管单位的陈述和申辩"⟩
theorem rule_9320edbd03ef_26 (e) :
    evaluate check_9320edbd03ef_26 e = .opposed ↔ Violated check_9320edbd03ef_26 e :=
  conflict_iff _ _
example : tests check_9320edbd03ef_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十条（节选）　利用地下空间资源建设公共停车场的，应当符合国家、省、市有关建设标准和规范，不得影响人防工程、城市绿地、广场等原有设施的使用功能和安全。
条件下的义务与禁止
-/
def check_b966712276a8_20 : Branch := ⟨.db, "利用地下空间资源建设公共停车场的", "", "符合国家、省、市有关建设标准和规范", "影响人防工程、城市绿地、广场等原有设施的使用功能和安全"⟩
theorem rule_b966712276a8_20 (e) :
    evaluate check_b966712276a8_20 e = .opposed ↔ Violated check_b966712276a8_20 e :=
  conflict_iff _ _
example : tests check_b966712276a8_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十六条（节选）　对违反环境噪声排放标准的，应当及时劝阻；
分句条件义务
-/
def check_89b2e074d9b3_36 : Branch := ⟨.d, "对违反环境噪声排放标准的", "", "及时劝阻", ""⟩
theorem rule_89b2e074d9b3_36 (e) :
    evaluate check_89b2e074d9b3_36 e = .opposed ↔ Violated check_89b2e074d9b3_36 e :=
  conflict_iff _ _
example : tests check_89b2e074d9b3_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十六条（节选）　依据犬只信息能确定养犬人的，应当通知养犬人；
分句条件义务
-/
def check_f99258281e6d_36 : Branch := ⟨.d, "依据犬只信息能确定养犬人的", "", "通知养犬人", ""⟩
theorem rule_f99258281e6d_36 (e) :
    evaluate check_f99258281e6d_36 e = .opposed ↔ Violated check_f99258281e6d_36 e :=
  conflict_iff _ _
example : tests check_f99258281e6d_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十九条（节选）　符合延续经营条件的，道路运输管理机构应当批准换发经营许可证件；
分句条件义务
-/
def check_4f130a964b2d_19 : Branch := ⟨.d, "符合延续经营条件的", "道路运输管理机构", "批准换发经营许可证件", ""⟩
theorem rule_4f130a964b2d_19 (e) :
    evaluate check_4f130a964b2d_19 e = .opposed ↔ Violated check_4f130a964b2d_19 e :=
  conflict_iff _ _
example : tests check_4f130a964b2d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第四十六条（节选）　考核不合格的，不得上岗执行公务。
分句条件禁止
-/
def check_4f130a964b2d_46 : Branch := ⟨.b, "考核不合格的", "", "上岗执行公务", ""⟩
theorem rule_4f130a964b2d_46 (e) :
    evaluate check_4f130a964b2d_46 e = .opposed ↔ Violated check_4f130a964b2d_46 e :=
  conflict_iff _ _
example : tests check_4f130a964b2d_46 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第九条（节选）　因城市总体规划调整、国家医疗卫生资源配置政策调整、突发重大公共卫生事件和其他公共利益需要确需修改的，应当按照原批准程序办理。
分句条件义务
-/
def check_8dcbb980fafe_9 : Branch := ⟨.d, "因城市总体规划调整、国家医疗卫生资源配置政策调整、突发重大公共卫生事件和其他公共利益需要确需修改的", "", "按照原批准程序办理", ""⟩
theorem rule_8dcbb980fafe_9 (e) :
    evaluate check_8dcbb980fafe_9 e = .opposed ↔ Violated check_8dcbb980fafe_9 e :=
  conflict_iff _ _
example : tests check_8dcbb980fafe_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十条（节选）　村庄规划在报送审批前，应当经村民会议或村民代表会议讨论同意。
分句条件义务
-/
def check_c9f8eb2faa87_10 : Branch := ⟨.d, "村庄规划在报送审批前", "", "经村民会议或村民代表会议讨论同意", ""⟩
theorem rule_c9f8eb2faa87_10 (e) :
    evaluate check_c9f8eb2faa87_10 e = .opposed ↔ Violated check_c9f8eb2faa87_10 e :=
  conflict_iff _ _
example : tests check_c9f8eb2faa87_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十三条（节选）　独立开发利用地下空间的，应当单独办理规划许可手续。
分句条件义务
-/
def check_c9f8eb2faa87_23 : Branch := ⟨.d, "独立开发利用地下空间的", "", "单独办理规划许可手续", ""⟩
theorem rule_c9f8eb2faa87_23 (e) :
    evaluate check_c9f8eb2faa87_23 e = .opposed ↔ Violated check_c9f8eb2faa87_23 e :=
  conflict_iff _ _
example : tests check_c9f8eb2faa87_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十五条（节选）　确需改建的，不得增加建筑面积，不得改变原有建筑的基底、形体、高度等。
条件下的两项禁止
-/
def check_c9f8eb2faa87_25 : Branch := ⟨.bb, "确需改建的", "", "增加建筑面积", "改变原有建筑的基底、形体、高度等"⟩
theorem rule_c9f8eb2faa87_25 (e) :
    evaluate check_c9f8eb2faa87_25 e = .opposed ↔ Violated check_c9f8eb2faa87_25 e :=
  conflict_iff _ _
example : tests check_c9f8eb2faa87_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六十二条（节选）　逾期不改正的，应当依法强制拆除，并处违法建设工程造价百分之十的罚款。
条件下的两项义务
-/
def check_c9f8eb2faa87_62 : Branch := ⟨.dd, "逾期不改正的", "", "依法强制拆除", "处违法建设工程造价百分之十的罚款"⟩
theorem rule_c9f8eb2faa87_62 (e) :
    evaluate check_c9f8eb2faa87_62 e = .opposed ↔ Violated check_c9f8eb2faa87_62 e :=
  conflict_iff _ _
example : tests check_c9f8eb2faa87_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第二十条（节选）　因工程建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经县级以上人民政府城乡规划行政主管部门和城市供水主管部门批准，并采取相应补救措施,承担相关费用。
条件下的两项义务
-/
def check_6b8c23510926_20 : Branch := ⟨.dd, "因工程建设确需改装、拆除或者迁移城市公共供水设施的", "建设单位", "报经县级以上人民政府城乡规划行政主管部门和城市供水主管部门批准", "采取相应补救措施,承担相关费用"⟩
theorem rule_6b8c23510926_20 (e) :
    evaluate check_6b8c23510926_20 e = .opposed ↔ Violated check_6b8c23510926_20 e :=
  conflict_iff _ _
example : tests check_6b8c23510926_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十二条（节选）　因绿线调整减少城市绿地的，应当在控制性详细规划管理单元内补足城市绿地面积，确保城市绿地总量不减少。
分句条件义务
-/
def check_0e413a032353_12 : Branch := ⟨.d, "因绿线调整减少城市绿地的", "", "在控制性详细规划管理单元内补足城市绿地面积，确保城市绿地总量不减少", ""⟩
theorem rule_0e413a032353_12 (e) :
    evaluate check_0e413a032353_12 e = .opposed ↔ Violated check_0e413a032353_12 e :=
  conflict_iff _ _
example : tests check_0e413a032353_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十二条（节选）　城市园林绿化工程开工前，建设单位应当向园林部门办理质量监督备案，并在施工现场公示项目相关信息。
条件下的两项义务
-/
def check_0e413a032353_22 : Branch := ⟨.dd, "城市园林绿化工程开工前", "建设单位", "向园林部门办理质量监督备案", "在施工现场公示项目相关信息"⟩
theorem rule_0e413a032353_22 (e) :
    evaluate check_0e413a032353_22 e = .opposed ↔ Violated check_0e413a032353_22 e :=
  conflict_iff _ _
example : tests check_0e413a032353_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五十四条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠监督检查活动。
义务与禁止
-/
def check_0e413a032353_54 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠监督检查活动"⟩
theorem rule_0e413a032353_54 (e) :
    evaluate check_0e413a032353_54 e = .opposed ↔ Violated check_0e413a032353_54 e :=
  conflict_iff _ _
example : tests check_0e413a032353_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第二十一条（节选）　市政公用设施的产权人或者管理人应当保持和维护设施完好、整洁，不得影响市容观瞻。
义务与禁止
-/
def check_8483990dde02_21 : Branch := ⟨.db, "", "市政公用设施的产权人或者管理人", "保持和维护设施完好、整洁", "影响市容观瞻"⟩
theorem rule_8483990dde02_21 (e) :
    evaluate check_8483990dde02_21 e = .opposed ↔ Violated check_8483990dde02_21 e :=
  conflict_iff _ _
example : tests check_8483990dde02_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十六条（节选）　未经法制审核或者审核未通过的，不得作出决定。
分句条件禁止
-/
def check_8483990dde02_56 : Branch := ⟨.b, "未经法制审核或者审核未通过的", "", "作出决定", ""⟩
theorem rule_8483990dde02_56 (e) :
    evaluate check_8483990dde02_56 e = .opposed ↔ Violated check_8483990dde02_56 e :=
  conflict_iff _ _
example : tests check_8483990dde02_56 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十四条（节选）　经批准临时占用城市道路的，不得损坏城市道路；
分句条件禁止
-/
def check_58a254635a00_14 : Branch := ⟨.b, "经批准临时占用城市道路的", "", "损坏城市道路", ""⟩
theorem rule_58a254635a00_14 (e) :
    evaluate check_58a254635a00_14 e = .opposed ↔ Violated check_58a254635a00_14 e :=
  conflict_iff _ _
example : tests check_58a254635a00_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十三条（节选）　依附城市道路设置的各类设施废弃后，产权单位应当将设施及其所有构件及时清除，并恢复城市道路原状。
条件下的两项义务
-/
def check_58a254635a00_23 : Branch := ⟨.dd, "依附城市道路设置的各类设施废弃后", "产权单位", "将设施及其所有构件及时清除", "恢复城市道路原状"⟩
theorem rule_58a254635a00_23 (e) :
    evaluate check_58a254635a00_23 e = .opposed ↔ Violated check_58a254635a00_23 e :=
  conflict_iff _ _
example : tests check_58a254635a00_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十三条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_8af34adee6d2_13 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_8af34adee6d2_13 (e) :
    evaluate check_8af34adee6d2_13 e = .opposed ↔ Violated check_8af34adee6d2_13 e :=
  conflict_iff _ _
example : tests check_8af34adee6d2_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十三条（节选）　城市公共排水设施损坏、堵塞的，排水管理部门应当在发现或接到报告后及时进行维修、疏通或采取其他抢修措施，尽快恢复设施正常运行。
分句条件义务
-/
def check_8af34adee6d2_33 : Branch := ⟨.d, "城市公共排水设施损坏、堵塞的", "排水管理部门", "在发现或接到报告后及时进行维修、疏通或采取其他抢修措施，尽快恢复设施正常运行", ""⟩
theorem rule_8af34adee6d2_33 (e) :
    evaluate check_8af34adee6d2_33 e = .opposed ↔ Violated check_8af34adee6d2_33 e :=
  conflict_iff _ _
example : tests check_8af34adee6d2_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第三十条（节选）　当事人拒绝接收或者无法直接送达当事人的，应当依照民事诉讼法的有关规定送达。
分句条件义务
-/
def check_9a37abb5fb9a_30 : Branch := ⟨.d, "当事人拒绝接收或者无法直接送达当事人的", "", "依照民事诉讼法的有关规定送达", ""⟩
theorem rule_9a37abb5fb9a_30 (e) :
    evaluate check_9a37abb5fb9a_30 e = .opposed ↔ Violated check_9a37abb5fb9a_30 e :=
  conflict_iff _ _
example : tests check_9a37abb5fb9a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第十七条（节选）　排污单位不得破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备，不得篡改、伪造监测数据。
两项禁止
-/
def check_685506ab50f3_17 : Branch := ⟨.bb, "", "排污单位", "破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备", "篡改、伪造监测数据"⟩
theorem rule_685506ab50f3_17 (e) :
    evaluate check_685506ab50f3_17 e = .opposed ↔ Violated check_685506ab50f3_17 e :=
  conflict_iff _ _
example : tests check_685506ab50f3_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十一条（节选）　不具备密闭贮存条件的，应当按照有关规定和标准设置围挡并有效覆盖，不得产生扬尘污染。
条件下的义务与禁止
-/
def check_685506ab50f3_41 : Branch := ⟨.db, "不具备密闭贮存条件的", "", "按照有关规定和标准设置围挡并有效覆盖", "产生扬尘污染"⟩
theorem rule_685506ab50f3_41 (e) :
    evaluate check_685506ab50f3_41 e = .opposed ↔ Violated check_685506ab50f3_41 e :=
  conflict_iff _ _
example : tests check_685506ab50f3_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十八条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_685506ab50f3_48 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_685506ab50f3_48 (e) :
    evaluate check_685506ab50f3_48 e = .opposed ↔ Violated check_685506ab50f3_48 e :=
  conflict_iff _ _
example : tests check_685506ab50f3_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十六条（节选）　未能正常运行的，应当及时采取有效措施，并向所在地人民政府生态环境主管部门报告。
条件下的两项义务
-/
def check_4af2a121340d_16 : Branch := ⟨.dd, "未能正常运行的", "", "及时采取有效措施", "向所在地人民政府生态环境主管部门报告"⟩
theorem rule_4af2a121340d_16 (e) :
    evaluate check_4af2a121340d_16 e = .opposed ↔ Violated check_4af2a121340d_16 e :=
  conflict_iff _ _
example : tests check_4af2a121340d_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十六条（节选）　配建幼儿园经验收合格后，建设单位应当按照有关规定将配建幼儿园作为公共服务设施移交所在地人民政府，用于举办普惠性幼儿园。
分句条件义务
-/
def check_cf6832bcf45d_26 : Branch := ⟨.d, "配建幼儿园经验收合格后", "建设单位", "按照有关规定将配建幼儿园作为公共服务设施移交所在地人民政府，用于举办普惠性幼儿园", ""⟩
theorem rule_cf6832bcf45d_26 (e) :
    evaluate check_cf6832bcf45d_26 e = .opposed ↔ Violated check_cf6832bcf45d_26 e :=
  conflict_iff _ _
example : tests check_cf6832bcf45d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十条（节选）　任何组织和个人不得利用数据、算法、流量损害他人合法权益，不得对消费者实施不公平的差别待遇和选择限制。
两项禁止
-/
def check_fc1a52ed38b8_50 : Branch := ⟨.bb, "", "任何组织和个人", "利用数据、算法、流量损害他人合法权益", "对消费者实施不公平的差别待遇和选择限制"⟩
theorem rule_fc1a52ed38b8_50 (e) :
    evaluate check_fc1a52ed38b8_50 e = .opposed ↔ Violated check_fc1a52ed38b8_50 e :=
  conflict_iff _ _
example : tests check_fc1a52ed38b8_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第十一条（节选）　确需修改的，应当依法重新报送审批。
分句条件义务
-/
def check_705e708effef_11 : Branch := ⟨.d, "确需修改的", "", "依法重新报送审批", ""⟩
theorem rule_705e708effef_11 (e) :
    evaluate check_705e708effef_11 e = .opposed ↔ Violated check_705e708effef_11 e :=
  conflict_iff _ _
example : tests check_705e708effef_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十二条（节选）　未取得取水许可证的，不得取水。
分句条件禁止
-/
def check_c434f227a4e4_32 : Branch := ⟨.b, "未取得取水许可证的", "", "取水", ""⟩
theorem rule_c434f227a4e4_32 (e) :
    evaluate check_c434f227a4e4_32 e = .opposed ↔ Violated check_c434f227a4e4_32 e :=
  conflict_iff _ _
example : tests check_c434f227a4e4_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十七条（节选）　取水工程或者设施竣工后，申请取水的单位或者个人应当按照国家和本省有关规定向取水审批机关报送取水工程或者设施试运行情况等相关材料；
分句条件义务
-/
def check_c434f227a4e4_37 : Branch := ⟨.d, "取水工程或者设施竣工后", "申请取水的单位或者个人", "按照国家和本省有关规定向取水审批机关报送取水工程或者设施试运行情况等相关材料", ""⟩
theorem rule_c434f227a4e4_37 (e) :
    evaluate check_c434f227a4e4_37 e = .opposed ↔ Violated check_c434f227a4e4_37 e :=
  conflict_iff _ _
example : tests check_c434f227a4e4_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_c434f227a4e4_40 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_c434f227a4e4_40 (e) :
    evaluate check_c434f227a4e4_40 e = .opposed ↔ Violated check_c434f227a4e4_40 e :=
  conflict_iff _ _
example : tests check_c434f227a4e4_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十六条（节选）　确需关闭、闲置或者拆（撤）除的，应当按照法定程序核准，并采取措施防止污染环境。
条件下的两项义务
-/
def check_675c1008128c_16 : Branch := ⟨.dd, "确需关闭、闲置或者拆（撤）除的", "", "按照法定程序核准", "采取措施防止污染环境"⟩
theorem rule_675c1008128c_16 (e) :
    evaluate check_675c1008128c_16 e = .opposed ↔ Violated check_675c1008128c_16 e :=
  conflict_iff _ _
example : tests check_675c1008128c_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十二条（节选）　有固定门店的餐饮服务经营者不得提供一次性木质筷子，不得主动向消费者提供一次性餐具。
两项禁止
-/
def check_675c1008128c_22 : Branch := ⟨.bb, "", "有固定门店的餐饮服务经营者", "提供一次性木质筷子", "主动向消费者提供一次性餐具"⟩
theorem rule_675c1008128c_22 (e) :
    evaluate check_675c1008128c_22 e = .opposed ↔ Violated check_675c1008128c_22 e :=
  conflict_iff _ _
example : tests check_675c1008128c_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第八条（节选）　改建、扩建和养护维修城市道路或者公共场地时，建设单位应当对原有窨井盖采取保护措施，不得损坏和埋压窨井盖；
条件下的义务与禁止
-/
def check_3ebe4c897f91_8 : Branch := ⟨.db, "改建、扩建和养护维修城市道路或者公共场地时", "建设单位", "对原有窨井盖采取保护措施", "损坏和埋压窨井盖"⟩
theorem rule_3ebe4c897f91_8 (e) :
    evaluate check_3ebe4c897f91_8 e = .opposed ↔ Violated check_3ebe4c897f91_8 e :=
  conflict_iff _ _
example : tests check_3ebe4c897f91_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十六条（节选）　未签订肉品质量安全协议的，不得进入批发市场进行销售。
分句条件禁止
-/
def check_05399d7e0318_26 : Branch := ⟨.b, "未签订肉品质量安全协议的", "", "进入批发市场进行销售", ""⟩
theorem rule_05399d7e0318_26 (e) :
    evaluate check_05399d7e0318_26 e = .opposed ↔ Violated check_05399d7e0318_26 e :=
  conflict_iff _ _
example : tests check_05399d7e0318_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第十四条（节选）　发生或者可能发生危及西柏坡红色旅游区安全的突发事件时，应当立即采取必要的控制措施，并分别向石家庄市人民政府和上级主管部门报告。
条件下的两项义务
-/
def check_529e4f948d9e_14 : Branch := ⟨.dd, "发生或者可能发生危及西柏坡红色旅游区安全的突发事件时", "", "立即采取必要的控制措施", "分别向石家庄市人民政府和上级主管部门报告"⟩
theorem rule_529e4f948d9e_14 (e) :
    evaluate check_529e4f948d9e_14 e = .opposed ↔ Violated check_529e4f948d9e_14 e :=
  conflict_iff _ _
example : tests check_529e4f948d9e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十一条（节选）　轨道交通工程进行改建、扩建、设备设施重大养护维修、更新改造或者系统调试等作业的，应当制定安全防护方案，并向市轨道交通管理机构报告。
条件下的两项义务
-/
def check_a4c2352d23d0_31 : Branch := ⟨.dd, "轨道交通工程进行改建、扩建、设备设施重大养护维修、更新改造或者系统调试等作业的", "", "制定安全防护方案", "向市轨道交通管理机构报告"⟩
theorem rule_a4c2352d23d0_31 (e) :
    evaluate check_a4c2352d23d0_31 e = .opposed ↔ Violated check_a4c2352d23d0_31 e :=
  conflict_iff _ _
example : tests check_a4c2352d23d0_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十九条（节选）　超程乘车的，应当补交超程部分的票款。
分句条件义务
-/
def check_a4c2352d23d0_39 : Branch := ⟨.d, "超程乘车的", "", "补交超程部分的票款", ""⟩
theorem rule_a4c2352d23d0_39 (e) :
    evaluate check_a4c2352d23d0_39 e = .opposed ↔ Violated check_a4c2352d23d0_39 e :=
  conflict_iff _ _
example : tests check_a4c2352d23d0_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
