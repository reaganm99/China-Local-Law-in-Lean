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

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十一条（节选）　文物行政主管部门接到报告后，应当在二十四小时内到达现场，七日内提出处理意见。
分句条件义务
-/
def check_c289e5bf08d1_11 : Branch := ⟨.d, "文物行政主管部门接到报告后", "", "在二十四小时内到达现场，七日内提出处理意见", ""⟩
theorem rule_c289e5bf08d1_11 (e) :
    evaluate check_c289e5bf08d1_11 e = .opposed ↔ Violated check_c289e5bf08d1_11 e :=
  conflict_iff _ _
example : tests check_c289e5bf08d1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第十八条（节选）　对已经依法办理审批手续的，应当予以合理补偿。
分句条件义务
-/
def check_ff7e433215ed_18 : Branch := ⟨.d, "对已经依法办理审批手续的", "", "予以合理补偿", ""⟩
theorem rule_ff7e433215ed_18 (e) :
    evaluate check_ff7e433215ed_18 e = .opposed ↔ Violated check_ff7e433215ed_18 e :=
  conflict_iff _ _
example : tests check_ff7e433215ed_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十四条（节选）　涉及行政强制、行政处罚、行政许可、行政收费以及其他社会公众切身利益的，应当通过听证会、论证会等方式公开听取意见；
分句条件义务
-/
def check_098a6b3f1848_14 : Branch := ⟨.d, "涉及行政强制、行政处罚、行政许可、行政收费以及其他社会公众切身利益的", "", "通过听证会、论证会等方式公开听取意见", ""⟩
theorem rule_098a6b3f1848_14 (e) :
    evaluate check_098a6b3f1848_14 e = .opposed ↔ Violated check_098a6b3f1848_14 e :=
  conflict_iff _ _
example : tests check_098a6b3f1848_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_098a6b3f1848_37 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_098a6b3f1848_37 (e) :
    evaluate check_098a6b3f1848_37 e = .opposed ↔ Violated check_098a6b3f1848_37 e :=
  conflict_iff _ _
example : tests check_098a6b3f1848_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十七条（节选）　审议意见建议修改、废止地方性法规的，专门委员会、常务委员会工作机构应当组织研究；
分句条件义务
-/
def check_098a6b3f1848_67 : Branch := ⟨.d, "审议意见建议修改、废止地方性法规的", "专门委员会、常务委员会工作机构", "组织研究", ""⟩
theorem rule_098a6b3f1848_67 (e) :
    evaluate check_098a6b3f1848_67 e = .opposed ↔ Violated check_098a6b3f1848_67 e :=
  conflict_iff _ _
example : tests check_098a6b3f1848_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十二条（节选）　居住小区、商住楼等建设项目的附属园林绿化工程竣工后，建设单位应当在该项目的显著位置公示园林绿地平面图，并标明园林绿地面积。
条件下的两项义务
-/
def check_44748d93c05a_12 : Branch := ⟨.dd, "居住小区、商住楼等建设项目的附属园林绿化工程竣工后", "建设单位", "在该项目的显著位置公示园林绿地平面图", "标明园林绿地面积"⟩
theorem rule_44748d93c05a_12 (e) :
    evaluate check_44748d93c05a_12 e = .opposed ↔ Violated check_44748d93c05a_12 e :=
  conflict_iff _ _
example : tests check_44748d93c05a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十四条（节选）　因建设或者公共利益等特殊需要临时使用城市园林绿化规划用地的，应当经城市园林绿化主管部门同意，并按照有关规定办理临时用地手续。
条件下的两项义务
-/
def check_44748d93c05a_24 : Branch := ⟨.dd, "因建设或者公共利益等特殊需要临时使用城市园林绿化规划用地的", "", "经城市园林绿化主管部门同意", "按照有关规定办理临时用地手续"⟩
theorem rule_44748d93c05a_24 (e) :
    evaluate check_44748d93c05a_24 e = .opposed ↔ Violated check_44748d93c05a_24 e :=
  conflict_iff _ _
example : tests check_44748d93c05a_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十二条（节选）　任何单位和个人应当尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员正常作业。
义务与禁止
-/
def check_54cd20e80166_12 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生工作人员的劳动", "妨碍、阻挠市容和环境卫生工作人员正常作业"⟩
theorem rule_54cd20e80166_12 (e) :
    evaluate check_54cd20e80166_12 e = .opposed ↔ Violated check_54cd20e80166_12 e :=
  conflict_iff _ _
example : tests check_54cd20e80166_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十七条（节选）　出现损坏的，管理者应当及时修复。
分句条件义务
-/
def check_54cd20e80166_17 : Branch := ⟨.d, "出现损坏的", "管理者", "及时修复", ""⟩
theorem rule_54cd20e80166_17 (e) :
    evaluate check_54cd20e80166_17 e = .opposed ↔ Violated check_54cd20e80166_17 e :=
  conflict_iff _ _
example : tests check_54cd20e80166_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第二十一条（节选）　发现松动、破损、丢失或者移位的，所有者或者管理者应当立即设置安全警示标志、护栏等临时防护措施，并在发现后二十四小时内进行处置。
条件下的两项义务
-/
def check_54cd20e80166_21 : Branch := ⟨.dd, "发现松动、破损、丢失或者移位的", "所有者或者管理者", "立即设置安全警示标志、护栏等临时防护措施", "在发现后二十四小时内进行处置"⟩
theorem rule_54cd20e80166_21 (e) :
    evaluate check_54cd20e80166_21 e = .opposed ↔ Violated check_54cd20e80166_21 e :=
  conflict_iff _ _
example : tests check_54cd20e80166_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第二十六条（节选）　对污损、陈旧或者图案、文字、灯光显示不全的，应当及时维修、更新或者清洗；
分句条件义务
-/
def check_54cd20e80166_26 : Branch := ⟨.d, "对污损、陈旧或者图案、文字、灯光显示不全的", "", "及时维修、更新或者清洗", ""⟩
theorem rule_54cd20e80166_26 (e) :
    evaluate check_54cd20e80166_26 e = .opposed ↔ Violated check_54cd20e80166_26 e :=
  conflict_iff _ _
example : tests check_54cd20e80166_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第九条（节选）　编制市政道路、园林绿化、河湖水系、排水防涝、山体保护、城市竖向等相关专项规划时，应当将雨水年径流总量控制率等作为约束性控制指标，并与各层级海绵城市专项规划相衔接。
条件下的两项义务
-/
def check_53a1c2d03c6e_9 : Branch := ⟨.dd, "编制市政道路、园林绿化、河湖水系、排水防涝、山体保护、城市竖向等相关专项规划时", "", "将雨水年径流总量控制率等作为约束性控制指标", "与各层级海绵城市专项规划相衔接"⟩
theorem rule_53a1c2d03c6e_9 (e) :
    evaluate check_53a1c2d03c6e_9 e = .opposed ↔ Violated check_53a1c2d03c6e_9 e :=
  conflict_iff _ _
example : tests check_53a1c2d03c6e_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
