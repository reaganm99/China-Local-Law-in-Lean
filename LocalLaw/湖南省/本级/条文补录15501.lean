import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十七条（节选）　违反本条例规定，在东江湖流域建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的，由所在地的市、县人民政府责令关闭。
明示条件分句·责令事项及前提核对
-/
def check_1194d1dd4b28_27 : Rule :=
  ⟨"违反本条例规定，在东江湖流域建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的", "由所在地的市、县人民政府责令关闭", .rectify⟩
theorem rule_1194d1dd4b28_27 (e : Evidence) :
    inspectCase check_1194d1dd4b28_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1194d1dd4b28_27.situation = .yes ∧ e.responseScope check_1194d1dd4b28_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1194d1dd4b28_27.branch e = .yes ∧
    e.record check_1194d1dd4b28_27.branch check_1194d1dd4b28_27.response = .yes :=
  documented_iff check_1194d1dd4b28_27 e
example : tests check_1194d1dd4b28_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十一条（节选）　违反本条例规定，造成水污染事故的，依照《中华人民共和国水污染防治法》第九十四条的规定处理。
明示条件分句·处理依据转引核对
-/
def check_1194d1dd4b28_31 : Rule :=
  ⟨"违反本条例规定，造成水污染事故的", "依照《中华人民共和国水污染防治法》第九十四条的规定处理", .refer⟩
theorem rule_1194d1dd4b28_31 (e : Evidence) :
    inspectCase check_1194d1dd4b28_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1194d1dd4b28_31.situation = .yes ∧ e.responseScope check_1194d1dd4b28_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1194d1dd4b28_31.branch e = .yes ∧
    e.record check_1194d1dd4b28_31.branch check_1194d1dd4b28_31.response = .yes :=
  documented_iff check_1194d1dd4b28_31 e
example : tests check_1194d1dd4b28_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第四十一条（节选）　违反本条例第十八条、第十九条、第二十条、第二十一条、第二十二条的规定，依据《中华人民共和国价格法》、《价格违法行为行政处罚规定》和其他有关法律、法规的规定应当处罚的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_44b241a4025d_41 : Rule :=
  ⟨"违反本条例第十八条、第十九条、第二十条、第二十一条、第二十二条的规定，依据《中华人民共和国价格法》、《价格违法行为行政处罚规定》和其他有关法律、法规的规定应当处罚的", "从其规定", .refer⟩
theorem rule_44b241a4025d_41 (e : Evidence) :
    inspectCase check_44b241a4025d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44b241a4025d_41.situation = .yes ∧ e.responseScope check_44b241a4025d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44b241a4025d_41.branch e = .yes ∧
    e.record check_44b241a4025d_41.branch check_44b241a4025d_41.response = .yes :=
  documented_iff check_44b241a4025d_41 e
example : tests check_44b241a4025d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三十条（节选）　违反本条例第十二条第二款规定，捕捉、出售青蛙等野生有益生物的，由农业行政主管部门、工商行政管理部门依照职责的分工，没收实物和违法所得，可以并处相当于实物价值五倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0da9261f43f9_30 : Rule :=
  ⟨"违反本条例第十二条第二款规定，捕捉、出售青蛙等野生有益生物的", "由农业行政主管部门、工商行政管理部门依照职责的分工，没收实物和违法所得，可以并处相当于实物价值五倍以下的罚款", .impose⟩
theorem rule_0da9261f43f9_30 (e : Evidence) :
    inspectCase check_0da9261f43f9_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0da9261f43f9_30.situation = .yes ∧ e.responseScope check_0da9261f43f9_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0da9261f43f9_30.branch e = .yes ∧
    e.record check_0da9261f43f9_30.branch check_0da9261f43f9_30.response = .yes :=
  documented_iff check_0da9261f43f9_30 e
example : tests check_0da9261f43f9_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第三十二条（节选）　违反本条例其他规定，法律、法规规定应当给予处罚的，由有关部门依照有关法律、法规的规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3c4cde2b26c8_32 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定应当给予处罚的", "由有关部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_3c4cde2b26c8_32 (e : Evidence) :
    inspectCase check_3c4cde2b26c8_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c4cde2b26c8_32.situation = .yes ∧ e.responseScope check_3c4cde2b26c8_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c4cde2b26c8_32.branch e = .yes ∧
    e.record check_3c4cde2b26c8_32.branch check_3c4cde2b26c8_32.response = .yes :=
  documented_iff check_3c4cde2b26c8_32 e
example : tests check_3c4cde2b26c8_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十二条（节选）　在土地监察工作中发现违反土地管理法律、法规的行为应当给予行政处罚的，依照有关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_5139f0d95453_32 : Rule :=
  ⟨"在土地监察工作中发现违反土地管理法律、法规的行为应当给予行政处罚的", "依照有关法律、法规的规定处理", .refer⟩
theorem rule_5139f0d95453_32 (e : Evidence) :
    inspectCase check_5139f0d95453_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5139f0d95453_32.situation = .yes ∧ e.responseScope check_5139f0d95453_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5139f0d95453_32.branch e = .yes ∧
    e.record check_5139f0d95453_32.branch check_5139f0d95453_32.response = .yes :=
  documented_iff check_5139f0d95453_32 e
example : tests check_5139f0d95453_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十四条（节选）　拒绝、阻碍土地监察人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚条例》的规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5139f0d95453_34 : Rule :=
  ⟨"拒绝、阻碍土地监察人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚条例》的规定进行处罚", .impose⟩
theorem rule_5139f0d95453_34 (e : Evidence) :
    inspectCase check_5139f0d95453_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5139f0d95453_34.situation = .yes ∧ e.responseScope check_5139f0d95453_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5139f0d95453_34.branch e = .yes ∧
    e.record check_5139f0d95453_34.branch check_5139f0d95453_34.response = .yes :=
  documented_iff check_5139f0d95453_34 e
example : tests check_5139f0d95453_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第五十二条（节选）　违反本条例第七条规定，对依法应当编制专项规划而未编制或者未按程序编制、审批的，由上级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_c80f74b9c063_52 : Rule :=
  ⟨"违反本条例第七条规定，对依法应当编制专项规划而未编制或者未按程序编制、审批的", "由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_c80f74b9c063_52 (e : Evidence) :
    inspectCase check_c80f74b9c063_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c80f74b9c063_52.situation = .yes ∧ e.responseScope check_c80f74b9c063_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c80f74b9c063_52.branch e = .yes ∧
    e.record check_c80f74b9c063_52.branch check_c80f74b9c063_52.response = .yes :=
  documented_iff check_c80f74b9c063_52 e
example : tests check_c80f74b9c063_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十五条（节选）　学校未履行法律、法规、规章规定的职责，或者学校教职工不正当履行职务，造成学生人身伤害事故的，学校应当承担民事赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_9d2f422ff47c_45 : Rule :=
  ⟨"学校未履行法律、法规、规章规定的职责，或者学校教职工不正当履行职务，造成学生人身伤害事故的", "学校应当承担民事赔偿责任", .compensate⟩
theorem rule_9d2f422ff47c_45 (e : Evidence) :
    inspectCase check_9d2f422ff47c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d2f422ff47c_45.situation = .yes ∧ e.responseScope check_9d2f422ff47c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d2f422ff47c_45.branch e = .yes ∧
    e.record check_9d2f422ff47c_45.branch check_9d2f422ff47c_45.response = .yes :=
  documented_iff check_9d2f422ff47c_45 e
example : tests check_9d2f422ff47c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第五十条（节选）　违反本条例第三十五条第四款规定，在宗教活动场所以外的公共场所利用散发宗教内部资料性出版物、光碟、传单等宗教宣传资料或者播放宗教音视频等方式扰乱社会秩序的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_39a4b2aab65b_50 : Rule :=
  ⟨"违反本条例第三十五条第四款规定，在宗教活动场所以外的公共场所利用散发宗教内部资料性出版物、光碟、传单等宗教宣传资料或者播放宗教音视频等方式扰乱社会秩序的", "由公安机关依照《中华人民共和国治安管理处罚法》有关规定处罚", .impose⟩
theorem rule_39a4b2aab65b_50 (e : Evidence) :
    inspectCase check_39a4b2aab65b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39a4b2aab65b_50.situation = .yes ∧ e.responseScope check_39a4b2aab65b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39a4b2aab65b_50.branch e = .yes ∧
    e.record check_39a4b2aab65b_50.branch check_39a4b2aab65b_50.response = .yes :=
  documented_iff check_39a4b2aab65b_50 e
example : tests check_39a4b2aab65b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十九条（节选）　违反本办法其他规定，依照《农村土地承包法》等法律、法规应当给予处罚的，由相关部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_48c22238d545_29 : Rule :=
  ⟨"违反本办法其他规定，依照《农村土地承包法》等法律、法规应当给予处罚的", "由相关部门依法给予处罚", .impose⟩
theorem rule_48c22238d545_29 (e : Evidence) :
    inspectCase check_48c22238d545_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48c22238d545_29.situation = .yes ∧ e.responseScope check_48c22238d545_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48c22238d545_29.branch e = .yes ∧
    e.record check_48c22238d545_29.branch check_48c22238d545_29.response = .yes :=
  documented_iff check_48c22238d545_29 e
example : tests check_48c22238d545_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十四条（节选）　发布征收土地公告并依法足额支付征地补偿费用后，被征收土地所有权人、使用权人在规定或者约定的期限内拒不交出土地、腾地的，由设区的市（自治州）、县（市、区）人民政府责令限期交出土地、腾地；
明示条件分句·责令事项及前提核对
-/
def check_291b9d3cfd4d_54 : Rule :=
  ⟨"发布征收土地公告并依法足额支付征地补偿费用后，被征收土地所有权人、使用权人在规定或者约定的期限内拒不交出土地、腾地的", "由设区的市（自治州）、县（市、区）人民政府责令限期交出土地、腾地", .rectify⟩
theorem rule_291b9d3cfd4d_54 (e : Evidence) :
    inspectCase check_291b9d3cfd4d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_291b9d3cfd4d_54.situation = .yes ∧ e.responseScope check_291b9d3cfd4d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_291b9d3cfd4d_54.branch e = .yes ∧
    e.record check_291b9d3cfd4d_54.branch check_291b9d3cfd4d_54.response = .yes :=
  documented_iff check_291b9d3cfd4d_54 e
example : tests check_291b9d3cfd4d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四十条（节选）　违反本办法第二十条第一款规定，物流企业不如实记录托运人、提货人的姓名、地址、联系方式以及托运货物的名称、数量等信息的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_796b1feae33f_40 : Rule :=
  ⟨"违反本办法第二十条第一款规定，物流企业不如实记录托运人、提货人的姓名、地址、联系方式以及托运货物的名称、数量等信息的", "由公安机关责令改正", .rectify⟩
theorem rule_796b1feae33f_40 (e : Evidence) :
    inspectCase check_796b1feae33f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_796b1feae33f_40.situation = .yes ∧ e.responseScope check_796b1feae33f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_796b1feae33f_40.branch e = .yes ∧
    e.record check_796b1feae33f_40.branch check_796b1feae33f_40.response = .yes :=
  documented_iff check_796b1feae33f_40 e
example : tests check_796b1feae33f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四十四条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故，造成人身伤亡、财产损失的，由保险公司在机动车第三者责任强制保险责任限额范围内予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_bd2f37a387fe_44 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故，造成人身伤亡、财产损失的", "由保险公司在机动车第三者责任强制保险责任限额范围内予以赔偿", .compensate⟩
theorem rule_bd2f37a387fe_44 (e : Evidence) :
    inspectCase check_bd2f37a387fe_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd2f37a387fe_44.situation = .yes ∧ e.responseScope check_bd2f37a387fe_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd2f37a387fe_44.branch e = .yes ∧
    e.record check_bd2f37a387fe_44.branch check_bd2f37a387fe_44.response = .yes :=
  documented_iff check_bd2f37a387fe_44 e
example : tests check_bd2f37a387fe_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十二条（节选）　擅自在城市道路两侧增设或者封闭平面交叉口、机动车通道、机动车出入口的，由公安机关交通管理部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_bd2f37a387fe_62 : Rule :=
  ⟨"擅自在城市道路两侧增设或者封闭平面交叉口、机动车通道、机动车出入口的", "由公安机关交通管理部门责令限期改正", .rectify⟩
theorem rule_bd2f37a387fe_62 (e : Evidence) :
    inspectCase check_bd2f37a387fe_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd2f37a387fe_62.situation = .yes ∧ e.responseScope check_bd2f37a387fe_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd2f37a387fe_62.branch e = .yes ∧
    e.record check_bd2f37a387fe_62.branch check_bd2f37a387fe_62.response = .yes :=
  documented_iff check_bd2f37a387fe_62 e
example : tests check_bd2f37a387fe_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十三条（节选）　向社会提供服务的单位将按照规划建设的停车场（库）擅自停用或者改作他用，致使有关车辆停放影响道路交通安全的，由公安机关交通管理部门责令有关单位限期改正；
明示条件分句·责令事项及前提核对
-/
def check_bd2f37a387fe_63 : Rule :=
  ⟨"向社会提供服务的单位将按照规划建设的停车场（库）擅自停用或者改作他用，致使有关车辆停放影响道路交通安全的", "由公安机关交通管理部门责令有关单位限期改正", .rectify⟩
theorem rule_bd2f37a387fe_63 (e : Evidence) :
    inspectCase check_bd2f37a387fe_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd2f37a387fe_63.situation = .yes ∧ e.responseScope check_bd2f37a387fe_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd2f37a387fe_63.branch e = .yes ∧
    e.record check_bd2f37a387fe_63.branch check_bd2f37a387fe_63.response = .yes :=
  documented_iff check_bd2f37a387fe_63 e
example : tests check_bd2f37a387fe_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十九条（节选）　违反本条例第四条第二款和第十一条第一款、第二款规定的，由县级以上人民政府科学技术主管部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_6541e4dba106_19 : Rule :=
  ⟨"违反本条例第四条第二款和第十一条第一款、第二款规定的", "由县级以上人民政府科学技术主管部门责令改正", .rectify⟩
theorem rule_6541e4dba106_19 (e : Evidence) :
    inspectCase check_6541e4dba106_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6541e4dba106_19.situation = .yes ∧ e.responseScope check_6541e4dba106_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6541e4dba106_19.branch e = .yes ∧
    e.record check_6541e4dba106_19.branch check_6541e4dba106_19.response = .yes :=
  documented_iff check_6541e4dba106_19 e
example : tests check_6541e4dba106_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第十六条（节选）　房屋使用安全责任人违反本规定第六条第二款第一项，在使用过程中擅自加层或者拆改房屋主体承重结构的，由城市、县人民政府城市管理和综合执法部门或者乡镇人民政府责令停止违法行为、限期采取恢复原状或者维修加固等排除危险措施，房屋使用安全责任人应当自接到停止违法行为通知书之日起立即停止违法行为；
明示条件分句·责令事项及前提核对
-/
def check_908427f30307_16 : Rule :=
  ⟨"房屋使用安全责任人违反本规定第六条第二款第一项，在使用过程中擅自加层或者拆改房屋主体承重结构的", "由城市、县人民政府城市管理和综合执法部门或者乡镇人民政府责令停止违法行为、限期采取恢复原状或者维修加固等排除危险措施，房屋使用安全责任人应当自接到停止违法行为通知书之日起立即停止违法行为", .rectify⟩
theorem rule_908427f30307_16 (e : Evidence) :
    inspectCase check_908427f30307_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_908427f30307_16.situation = .yes ∧ e.responseScope check_908427f30307_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_908427f30307_16.branch e = .yes ∧
    e.record check_908427f30307_16.branch check_908427f30307_16.response = .yes :=
  documented_iff check_908427f30307_16 e
example : tests check_908427f30307_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第三十条（节选）　在建筑市场管理和建筑经营活动中，违反市场监督管理、财政、发展改革、审计、税务等管理法律、法规的，分别由有关行政管理部门依照法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_67368b9b6757_30 : Rule :=
  ⟨"在建筑市场管理和建筑经营活动中，违反市场监督管理、财政、发展改革、审计、税务等管理法律、法规的", "分别由有关行政管理部门依照法律、法规的规定处罚", .impose⟩
theorem rule_67368b9b6757_30 (e : Evidence) :
    inspectCase check_67368b9b6757_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67368b9b6757_30.situation = .yes ∧ e.responseScope check_67368b9b6757_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67368b9b6757_30.branch e = .yes ∧
    e.record check_67368b9b6757_30.branch check_67368b9b6757_30.response = .yes :=
  documented_iff check_67368b9b6757_30 e
example : tests check_67368b9b6757_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十四条（节选）　项目法人违反本条例第十四条的第一款规定，应当实施监理的建设工程项目未实施监理的，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_abcd02e455d4_34 : Rule :=
  ⟨"项目法人违反本条例第十四条的第一款规定，应当实施监理的建设工程项目未实施监理的", "责令改正", .rectify⟩
theorem rule_abcd02e455d4_34 (e : Evidence) :
    inspectCase check_abcd02e455d4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abcd02e455d4_34.situation = .yes ∧ e.responseScope check_abcd02e455d4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abcd02e455d4_34.branch e = .yes ∧
    e.record check_abcd02e455d4_34.branch check_abcd02e455d4_34.response = .yes :=
  documented_iff check_abcd02e455d4_34 e
example : tests check_abcd02e455d4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第四十二条（节选）　拒绝、阻碍征兵工作人员执行职务的，按照《中华人民共和国治安管理处罚法》处罚；
明示条件分句·处理依据转引核对
-/
def check_aee67845f267_42 : Rule :=
  ⟨"拒绝、阻碍征兵工作人员执行职务的", "按照《中华人民共和国治安管理处罚法》处罚", .refer⟩
theorem rule_aee67845f267_42 (e : Evidence) :
    inspectCase check_aee67845f267_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aee67845f267_42.situation = .yes ∧ e.responseScope check_aee67845f267_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aee67845f267_42.branch e = .yes ∧
    e.record check_aee67845f267_42.branch check_aee67845f267_42.response = .yes :=
  documented_iff check_aee67845f267_42 e
example : tests check_aee67845f267_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十六条（节选）　贪污、挪用扶持革命老区发展资金的，依照《财政违法行为处罚处分条例》和其他有关法律、法规的规定追究法律责任。
明示条件分句·处理依据转引核对
-/
def check_6e03cfe2ca23_16 : Rule :=
  ⟨"贪污、挪用扶持革命老区发展资金的", "依照《财政违法行为处罚处分条例》和其他有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_6e03cfe2ca23_16 (e : Evidence) :
    inspectCase check_6e03cfe2ca23_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e03cfe2ca23_16.situation = .yes ∧ e.responseScope check_6e03cfe2ca23_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e03cfe2ca23_16.branch e = .yes ∧
    e.record check_6e03cfe2ca23_16.branch check_6e03cfe2ca23_16.response = .yes :=
  documented_iff check_6e03cfe2ca23_16 e
example : tests check_6e03cfe2ca23_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第二十四条（节选）　教育督导人员在教育督导活动中玩忽职守、滥用职权、徇私舞弊、收受贿赂的，由其主管部门给予批评教育、依法给予处分，或者由任免机关撤销其职务。
明示条件分句·处分对象及认定核对
-/
def check_af5d1b19f8e4_24 : Rule :=
  ⟨"教育督导人员在教育督导活动中玩忽职守、滥用职权、徇私舞弊、收受贿赂的", "由其主管部门给予批评教育、依法给予处分，或者由任免机关撤销其职务", .discipline⟩
theorem rule_af5d1b19f8e4_24 (e : Evidence) :
    inspectCase check_af5d1b19f8e4_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af5d1b19f8e4_24.situation = .yes ∧ e.responseScope check_af5d1b19f8e4_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af5d1b19f8e4_24.branch e = .yes ∧
    e.record check_af5d1b19f8e4_24.branch check_af5d1b19f8e4_24.response = .yes :=
  documented_iff check_af5d1b19f8e4_24 e
example : tests check_af5d1b19f8e4_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十条（节选）　违反本条例第二十三条第一款、第二十四条第一款规定的，由文物行政部门责令停止施工或者生产活动；
明示条件分句·责令事项及前提核对
-/
def check_62f449e0197c_40 : Rule :=
  ⟨"违反本条例第二十三条第一款、第二十四条第一款规定的", "由文物行政部门责令停止施工或者生产活动", .rectify⟩
theorem rule_62f449e0197c_40 (e : Evidence) :
    inspectCase check_62f449e0197c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62f449e0197c_40.situation = .yes ∧ e.responseScope check_62f449e0197c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62f449e0197c_40.branch e = .yes ∧
    e.record check_62f449e0197c_40.branch check_62f449e0197c_40.response = .yes :=
  documented_iff check_62f449e0197c_40 e
example : tests check_62f449e0197c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十一条（节选）　人民法院、人民检察院、公安机关、海关和工商行政管理部门违反本条例第三十二条规定，对依法没收的文物结案后不及时移交或者未按规定无偿移交文物行政部门的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_62f449e0197c_41 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、海关和工商行政管理部门违反本条例第三十二条规定，对依法没收的文物结案后不及时移交或者未按规定无偿移交文物行政部门的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_62f449e0197c_41 (e : Evidence) :
    inspectCase check_62f449e0197c_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62f449e0197c_41.situation = .yes ∧ e.responseScope check_62f449e0197c_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62f449e0197c_41.branch e = .yes ∧
    e.record check_62f449e0197c_41.branch check_62f449e0197c_41.response = .yes :=
  documented_iff check_62f449e0197c_41 e
example : tests check_62f449e0197c_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十五条（节选）　生产、初级加工、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准和地方标准的非食用林产品的，由县级以上人民政府林业、市场监督管理部门按照法定职责，责令停止生产、初级加工、销售，没收违法生产、初级加工、销售的非食用林产品，并处违法生产、初级加工、销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_476285bee129_25 : Rule :=
  ⟨"生产、初级加工、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准和地方标准的非食用林产品的", "由县级以上人民政府林业、市场监督管理部门按照法定职责，责令停止生产、初级加工、销售，没收违法生产、初级加工、销售的非食用林产品，并处违法生产、初级加工、销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_476285bee129_25 (e : Evidence) :
    inspectCase check_476285bee129_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_476285bee129_25.situation = .yes ∧ e.responseScope check_476285bee129_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_476285bee129_25.branch e = .yes ∧
    e.record check_476285bee129_25.branch check_476285bee129_25.response = .yes :=
  documented_iff check_476285bee129_25 e
example : tests check_476285bee129_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四十三条（节选）　本条例未作处罚规定的违法行为，法律、法规规定处罚的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_74947b0dd3d5_43 : Rule :=
  ⟨"本条例未作处罚规定的违法行为，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_74947b0dd3d5_43 (e : Evidence) :
    inspectCase check_74947b0dd3d5_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74947b0dd3d5_43.situation = .yes ∧ e.responseScope check_74947b0dd3d5_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74947b0dd3d5_43.branch e = .yes ∧
    e.record check_74947b0dd3d5_43.branch check_74947b0dd3d5_43.response = .yes :=
  documented_iff check_74947b0dd3d5_43 e
example : tests check_74947b0dd3d5_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十五条（节选）　对违反本条例第二十一条第四项、第二十二条、第二十四条、第二十五条和第二十六条规定的，由机场管理机构分别按照有关市场管理、出租车管理、道路运政管理、道路桥梁管理、绿化管理、市容和环境卫生管理等方面法律、法规和规章的规定实施行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_98fe292538e0_35 : Rule :=
  ⟨"对违反本条例第二十一条第四项、第二十二条、第二十四条、第二十五条和第二十六条规定的", "由机场管理机构分别按照有关市场管理、出租车管理、道路运政管理、道路桥梁管理、绿化管理、市容和环境卫生管理等方面法律、法规和规章的规定实施行政处罚", .impose⟩
theorem rule_98fe292538e0_35 (e : Evidence) :
    inspectCase check_98fe292538e0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98fe292538e0_35.situation = .yes ∧ e.responseScope check_98fe292538e0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98fe292538e0_35.branch e = .yes ∧
    e.record check_98fe292538e0_35.branch check_98fe292538e0_35.response = .yes :=
  documented_iff check_98fe292538e0_35 e
example : tests check_98fe292538e0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十六条（节选）　违反本条例第十四条、第二十一条第一项、第二项、第三项和第五项规定的，由公安机关按照《中华人民共和国治安管理处罚法》和国务院《民用航空安全保卫条例》的规定实施行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_98fe292538e0_36 : Rule :=
  ⟨"违反本条例第十四条、第二十一条第一项、第二项、第三项和第五项规定的", "由公安机关按照《中华人民共和国治安管理处罚法》和国务院《民用航空安全保卫条例》的规定实施行政处罚", .impose⟩
theorem rule_98fe292538e0_36 (e : Evidence) :
    inspectCase check_98fe292538e0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98fe292538e0_36.situation = .yes ∧ e.responseScope check_98fe292538e0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98fe292538e0_36.branch e = .yes ∧
    e.record check_98fe292538e0_36.branch check_98fe292538e0_36.response = .yes :=
  documented_iff check_98fe292538e0_36 e
example : tests check_98fe292538e0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十七条（节选）　违反本条例第三十条和第三十三条规定的，由机场所在地县级以上人民政府按照国务院《民用机场管理条例》的规定实施行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_98fe292538e0_37 : Rule :=
  ⟨"违反本条例第三十条和第三十三条规定的", "由机场所在地县级以上人民政府按照国务院《民用机场管理条例》的规定实施行政处罚", .impose⟩
theorem rule_98fe292538e0_37 (e : Evidence) :
    inspectCase check_98fe292538e0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98fe292538e0_37.situation = .yes ∧ e.responseScope check_98fe292538e0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98fe292538e0_37.branch e = .yes ∧
    e.record check_98fe292538e0_37.branch check_98fe292538e0_37.response = .yes :=
  documented_iff check_98fe292538e0_37 e
example : tests check_98fe292538e0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十八条（节选）　机场所在地县级以上人民政府及其有关主管部门、机场管理机构的工作人员，在机场管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_98fe292538e0_38 : Rule :=
  ⟨"机场所在地县级以上人民政府及其有关主管部门、机场管理机构的工作人员，在机场管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_98fe292538e0_38 (e : Evidence) :
    inspectCase check_98fe292538e0_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98fe292538e0_38.situation = .yes ∧ e.responseScope check_98fe292538e0_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98fe292538e0_38.branch e = .yes ∧
    e.record check_98fe292538e0_38.branch check_98fe292538e0_38.response = .yes :=
  documented_iff check_98fe292538e0_38 e
example : tests check_98fe292538e0_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十六条（节选）　律师无正当理由拒绝接受律师事务所或者法律援助机构指派的法律援助案件，或者接受指派后，懈怠履行、擅自停止履行法律援助职责的，由设区的市或者自治州人民政府司法行政部门给予警告，可以处五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_750fb3fb3356_26 : Rule :=
  ⟨"律师无正当理由拒绝接受律师事务所或者法律援助机构指派的法律援助案件，或者接受指派后，懈怠履行、擅自停止履行法律援助职责的", "由设区的市或者自治州人民政府司法行政部门给予警告，可以处五千元以下罚款", .impose⟩
theorem rule_750fb3fb3356_26 (e : Evidence) :
    inspectCase check_750fb3fb3356_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_750fb3fb3356_26.situation = .yes ∧ e.responseScope check_750fb3fb3356_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_750fb3fb3356_26.branch e = .yes ∧
    e.record check_750fb3fb3356_26.branch check_750fb3fb3356_26.response = .yes :=
  documented_iff check_750fb3fb3356_26 e
example : tests check_750fb3fb3356_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十二条（节选）　消费者因购买、使用商品或者接受服务受到人身、财产损害的，享有依法获得赔偿的权利。
明示条件分句·赔偿和致损归属核对
-/
def check_9719d3949c56_12 : Rule :=
  ⟨"消费者因购买、使用商品或者接受服务受到人身、财产损害的", "享有依法获得赔偿的权利", .compensate⟩
theorem rule_9719d3949c56_12 (e : Evidence) :
    inspectCase check_9719d3949c56_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9719d3949c56_12.situation = .yes ∧ e.responseScope check_9719d3949c56_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9719d3949c56_12.branch e = .yes ∧
    e.record check_9719d3949c56_12.branch check_9719d3949c56_12.response = .yes :=
  documented_iff check_9719d3949c56_12 e
example : tests check_9719d3949c56_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十六条（节选）　经营者违反本条例规定，需要给予行政处罚的，由履行市场监督管理职责的部门或者其他有关行政管理部门依照《中华人民共和国消费者权益保护法》和其他有关法律、法规的规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9719d3949c56_66 : Rule :=
  ⟨"经营者违反本条例规定，需要给予行政处罚的", "由履行市场监督管理职责的部门或者其他有关行政管理部门依照《中华人民共和国消费者权益保护法》和其他有关法律、法规的规定进行处罚", .impose⟩
theorem rule_9719d3949c56_66 (e : Evidence) :
    inspectCase check_9719d3949c56_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9719d3949c56_66.situation = .yes ∧ e.responseScope check_9719d3949c56_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9719d3949c56_66.branch e = .yes ∧
    e.record check_9719d3949c56_66.branch check_9719d3949c56_66.response = .yes :=
  documented_iff check_9719d3949c56_66 e
example : tests check_9719d3949c56_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十二条（节选）　违反本条例规定，依照法律、行政法规应当给予行政处罚的，依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_120c656d809b_32 : Rule :=
  ⟨"违反本条例规定，依照法律、行政法规应当给予行政处罚的", "依法给予处罚", .impose⟩
theorem rule_120c656d809b_32 (e : Evidence) :
    inspectCase check_120c656d809b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_120c656d809b_32.situation = .yes ∧ e.responseScope check_120c656d809b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_120c656d809b_32.branch e = .yes ∧
    e.record check_120c656d809b_32.branch check_120c656d809b_32.response = .yes :=
  documented_iff check_120c656d809b_32 e
example : tests check_120c656d809b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十九条（节选）　违反本条例规定，受助人及其近亲属捏造事实、诬告陷害救助人或者采取非法手段干扰救助人正常生活，违反治安管理的，由公安机关依法给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8d908d3a1c8b_19 : Rule :=
  ⟨"违反本条例规定，受助人及其近亲属捏造事实、诬告陷害救助人或者采取非法手段干扰救助人正常生活，违反治安管理的", "由公安机关依法给予行政处罚", .impose⟩
theorem rule_8d908d3a1c8b_19 (e : Evidence) :
    inspectCase check_8d908d3a1c8b_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d908d3a1c8b_19.situation = .yes ∧ e.responseScope check_8d908d3a1c8b_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d908d3a1c8b_19.branch e = .yes ∧
    e.record check_8d908d3a1c8b_19.branch check_8d908d3a1c8b_19.response = .yes :=
  documented_iff check_8d908d3a1c8b_19 e
example : tests check_8d908d3a1c8b_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第八条（节选）　违反本规定第三条第四款规定，不按照约定的移交方式无偿移交新建住宅区养老服务设施以及有关建设资料的，由县级以上人民政府城乡规划主管部门给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_996f82d39fbe_8 : Rule :=
  ⟨"违反本规定第三条第四款规定，不按照约定的移交方式无偿移交新建住宅区养老服务设施以及有关建设资料的", "由县级以上人民政府城乡规划主管部门给予警告，责令限期改正", .impose⟩
theorem rule_996f82d39fbe_8 (e : Evidence) :
    inspectCase check_996f82d39fbe_8 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_996f82d39fbe_8.situation = .yes ∧ e.responseScope check_996f82d39fbe_8.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_996f82d39fbe_8.branch e = .yes ∧
    e.record check_996f82d39fbe_8.branch check_996f82d39fbe_8.response = .yes :=
  documented_iff check_996f82d39fbe_8 e
example : tests check_996f82d39fbe_8 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第四十二条（节选）　违反本条例第十一条第一款、第十二条、第十四条、第十五条、第十六条、第十七条关于绿色建筑建设、设计、施工、监理、工程质量检测、竣工验收规定的，按照《中华人民共和国城乡规划法》《中华人民共和国节约能源法》《民用建筑节能条例》《建设工程质量管理条例》等法律、行政法规的相关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_373c4c22b665_42 : Rule :=
  ⟨"违反本条例第十一条第一款、第十二条、第十四条、第十五条、第十六条、第十七条关于绿色建筑建设、设计、施工、监理、工程质量检测、竣工验收规定的", "按照《中华人民共和国城乡规划法》《中华人民共和国节约能源法》《民用建筑节能条例》《建设工程质量管理条例》等法律、行政法规的相关规定处罚", .refer⟩
theorem rule_373c4c22b665_42 (e : Evidence) :
    inspectCase check_373c4c22b665_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_373c4c22b665_42.situation = .yes ∧ e.responseScope check_373c4c22b665_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_373c4c22b665_42.branch e = .yes ∧
    e.record check_373c4c22b665_42.branch check_373c4c22b665_42.response = .yes :=
  documented_iff check_373c4c22b665_42 e
example : tests check_373c4c22b665_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十六条（节选）　违反本条例规定，省通用航空服务机构及其飞行服务站、通用机场运营管理机构、通用航空企业和其他驻场单位以及从事通用航空飞行活动的单位、个人未履行安全义务和主体责任的，依照《中华人民共和国民用航空法》《中华人民共和国安全生产法》《民用机场管理条例》等法律、行政法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_32d2c9be3bea_46 : Rule :=
  ⟨"违反本条例规定，省通用航空服务机构及其飞行服务站、通用机场运营管理机构、通用航空企业和其他驻场单位以及从事通用航空飞行活动的单位、个人未履行安全义务和主体责任的", "依照《中华人民共和国民用航空法》《中华人民共和国安全生产法》《民用机场管理条例》等法律、行政法规的规定处理", .refer⟩
theorem rule_32d2c9be3bea_46 (e : Evidence) :
    inspectCase check_32d2c9be3bea_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d2c9be3bea_46.situation = .yes ∧ e.responseScope check_32d2c9be3bea_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d2c9be3bea_46.branch e = .yes ∧
    e.record check_32d2c9be3bea_46.branch check_32d2c9be3bea_46.response = .yes :=
  documented_iff check_32d2c9be3bea_46 e
example : tests check_32d2c9be3bea_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十六条（节选）　违反《中华人民共和国野生动物保护法》和其他有关法律规定，猎捕、交易、运输、食用国家重点保护野生动物的，在现行法律规定基础上采取罚款幅度下限不变、上限提高一倍的方式加重处罚。
明示条件分句·处罚条件及认定核对
-/
def check_34c58cabc6c3_26 : Rule :=
  ⟨"违反《中华人民共和国野生动物保护法》和其他有关法律规定，猎捕、交易、运输、食用国家重点保护野生动物的", "在现行法律规定基础上采取罚款幅度下限不变、上限提高一倍的方式加重处罚", .impose⟩
theorem rule_34c58cabc6c3_26 (e : Evidence) :
    inspectCase check_34c58cabc6c3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34c58cabc6c3_26.situation = .yes ∧ e.responseScope check_34c58cabc6c3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34c58cabc6c3_26.branch e = .yes ∧
    e.record check_34c58cabc6c3_26.branch check_34c58cabc6c3_26.response = .yes :=
  documented_iff check_34c58cabc6c3_26 e
example : tests check_34c58cabc6c3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第二十三条（节选）　违反本条例规定，擅自在长株潭城市群核心生态保护区等禁止开发区或者限制开发区进行本条例禁止的项目建设的，由所在地市人民政府责令停止违法行为，限期拆除违法建筑并进行治理；
明示条件分句·责令事项及前提核对
-/
def check_e14b7212c4f1_23 : Rule :=
  ⟨"违反本条例规定，擅自在长株潭城市群核心生态保护区等禁止开发区或者限制开发区进行本条例禁止的项目建设的", "由所在地市人民政府责令停止违法行为，限期拆除违法建筑并进行治理", .rectify⟩
theorem rule_e14b7212c4f1_23 (e : Evidence) :
    inspectCase check_e14b7212c4f1_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e14b7212c4f1_23.situation = .yes ∧ e.responseScope check_e14b7212c4f1_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e14b7212c4f1_23.branch e = .yes ∧
    e.record check_e14b7212c4f1_23.branch check_e14b7212c4f1_23.response = .yes :=
  documented_iff check_e14b7212c4f1_23 e
example : tests check_e14b7212c4f1_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
