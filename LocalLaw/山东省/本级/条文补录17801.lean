import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第六条（节选）　农村审计人员办理审计事项，必须客观公正，实事求是，廉洁奉公，保守秘密，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7333a7e5c99c_6 : Rule :=
  ⟨"农村审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，保守秘密", .duty⟩
theorem rule_7333a7e5c99c_6 (e : Evidence) :
    review check_7333a7e5c99c_6 e = outcome check_7333a7e5c99c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7333a7e5c99c_6.context = .yes ∧ e.party check_7333a7e5c99c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7333a7e5c99c_6.action = .yes ∧ qualification check_7333a7e5c99c_6 e = .yes :=
  review_iff check_7333a7e5c99c_6 e
example : tests check_7333a7e5c99c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三十六条（节选）　受送达人下落不明或者适用前款规定的方式无法送达的，可以公告送达。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad20becafe1b_36 : Rule :=
  ⟨"受送达人下落不明或者适用前款规定的方式无法送达的，", "本分句依上下文确定的适用主体", "", "公告送达", .choice⟩
theorem rule_ad20becafe1b_36 (e : Evidence) :
    review check_ad20becafe1b_36 e = outcome check_ad20becafe1b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad20becafe1b_36.context = .yes ∧ e.party check_ad20becafe1b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad20becafe1b_36.action = .yes ∧ qualification check_ad20becafe1b_36 e = .yes :=
  review_iff check_ad20becafe1b_36 e
example : tests check_ad20becafe1b_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二十一条（节选）　劳动合同履行期间，用人单位变更名称、法定代表人或者主要负责人、投资人等事项，以及劳动者变更姓名的，可以变更劳动合同相应条款，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7912c8cb29ce_21 : Rule :=
  ⟨"劳动合同履行期间，用人单位变更名称、法定代表人或者主要负责人、投资人等事项，以及劳动者变更姓名的，", "本分句依上下文确定的适用主体", "", "变更劳动合同相应条款", .choice⟩
theorem rule_7912c8cb29ce_21 (e : Evidence) :
    review check_7912c8cb29ce_21 e = outcome check_7912c8cb29ce_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7912c8cb29ce_21.context = .yes ∧ e.party check_7912c8cb29ce_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7912c8cb29ce_21.action = .yes ∧ qualification check_7912c8cb29ce_21 e = .yes :=
  review_iff check_7912c8cb29ce_21 e
example : tests check_7912c8cb29ce_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十六条（节选）　聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数可以适当少于当地人民代表大会每一代表所代表的人口数，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e09e07284c3_16 : Rule :=
  ⟨"聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "适当少于当地人民代表大会每一代表所代表的人口数", .choice⟩
theorem rule_1e09e07284c3_16 (e : Evidence) :
    review check_1e09e07284c3_16 e = outcome check_1e09e07284c3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e09e07284c3_16.context = .yes ∧ e.party check_1e09e07284c3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e09e07284c3_16.action = .yes ∧ qualification check_1e09e07284c3_16 e = .yes :=
  review_iff check_1e09e07284c3_16 e
example : tests check_1e09e07284c3_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十七条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e09e07284c3_17 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_1e09e07284c3_17 (e : Evidence) :
    review check_1e09e07284c3_17 e = outcome check_1e09e07284c3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e09e07284c3_17.context = .yes ∧ e.party check_1e09e07284c3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e09e07284c3_17.action = .yes ∧ qualification check_1e09e07284c3_17 e = .yes :=
  review_iff check_1e09e07284c3_17 e
example : tests check_1e09e07284c3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十七条（节选）　选民登记结束后，选举委员会应在选举日的二十日以前张榜公布选民名单，实行凭选民证参加投票选举的，并应当发给选民证。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e09e07284c3_27 : Rule :=
  ⟨"选民登记结束后，选举委员会应在选举日的二十日以前张榜公布选民名单，实行凭选民证参加投票选举的，并", "本分句依上下文确定的适用主体", "", "发给选民证", .duty⟩
theorem rule_1e09e07284c3_27 (e : Evidence) :
    review check_1e09e07284c3_27 e = outcome check_1e09e07284c3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e09e07284c3_27.context = .yes ∧ e.party check_1e09e07284c3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e09e07284c3_27.action = .yes ∧ qualification check_1e09e07284c3_27 e = .yes :=
  review_iff check_1e09e07284c3_27 e
example : tests check_1e09e07284c3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十六条（节选）　选民对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1e09e07284c3_46 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_1e09e07284c3_46 (e : Evidence) :
    review check_1e09e07284c3_46 e = outcome check_1e09e07284c3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e09e07284c3_46.context = .yes ∧ e.party check_1e09e07284c3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e09e07284c3_46.action = .yes ∧ qualification check_1e09e07284c3_46 e = .yes :=
  review_iff check_1e09e07284c3_46 e
example : tests check_1e09e07284c3_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十四条（节选）　未成年人的父母或者其他监护人应当依法履行监护职责，创造和睦的家庭环境，以文明的方式进行家庭教育，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_056e36bc6b07_24 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "依法", "履行监护职责，创造和睦的家庭环境，以文明的方式进行家庭教育", .duty⟩
theorem rule_056e36bc6b07_24 (e : Evidence) :
    review check_056e36bc6b07_24 e = outcome check_056e36bc6b07_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_24.context = .yes ∧ e.party check_056e36bc6b07_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_24.action = .yes ∧ qualification check_056e36bc6b07_24 e = .yes :=
  review_iff check_056e36bc6b07_24 e
example : tests check_056e36bc6b07_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十四条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工可以加入本省经济、科技、文化、艺术类专业性社会团体组织，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78a160f67446_24 : Rule :=
  ⟨"台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工", "本分句依上下文确定的适用主体", "", "加入本省经济、科技、文化、艺术类专业性社会团体组织", .choice⟩
theorem rule_78a160f67446_24 (e : Evidence) :
    review check_78a160f67446_24 e = outcome check_78a160f67446_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_78a160f67446_24.context = .yes ∧ e.party check_78a160f67446_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78a160f67446_24.action = .yes ∧ qualification check_78a160f67446_24 e = .yes :=
  review_iff check_78a160f67446_24 e
example : tests check_78a160f67446_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十四条（节选）　实施前款第三项、第五项规定的风险管控措施的，应当给予相应的政策支持。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3bab600ae07f_44 : Rule :=
  ⟨"实施前款第三项、第五项规定的风险管控措施的，", "本分句依上下文确定的适用主体", "", "给予相应的政策支持", .duty⟩
theorem rule_3bab600ae07f_44 (e : Evidence) :
    review check_3bab600ae07f_44 e = outcome check_3bab600ae07f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bab600ae07f_44.context = .yes ∧ e.party check_3bab600ae07f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bab600ae07f_44.action = .yes ∧ qualification check_3bab600ae07f_44 e = .yes :=
  review_iff check_3bab600ae07f_44 e
example : tests check_3bab600ae07f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五十五条（节选）　地方金融组织违反法律、行政法规以及本条例有关规定，县级以上人民政府地方金融监管机构可以对负责的董事、监事、高级管理人员和其他直接责任人员给予警告，并予以通报。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_071ecaa0feff_55 : Rule :=
  ⟨"地方金融组织违反法律、行政法规以及本条例有关规定", "县级以上人民政府地方金融监管机构", "", "对负责的董事、监事、高级管理人员和其他直接责任人员给予警告，并予以通报", .choice⟩
theorem rule_071ecaa0feff_55 (e : Evidence) :
    review check_071ecaa0feff_55 e = outcome check_071ecaa0feff_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_071ecaa0feff_55.context = .yes ∧ e.party check_071ecaa0feff_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_071ecaa0feff_55.action = .yes ∧ qualification check_071ecaa0feff_55 e = .yes :=
  review_iff check_071ecaa0feff_55 e
example : tests check_071ecaa0feff_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第五条（节选）　自然人、法人和其他组织从事与大数据发展相关的活动，应当遵守法律、法规，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_039a7bf182e0_5 : Rule :=
  ⟨"自然人、法人和其他组织从事与大数据发展相关的活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规", .duty⟩
theorem rule_039a7bf182e0_5 (e : Evidence) :
    review check_039a7bf182e0_5 e = outcome check_039a7bf182e0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_039a7bf182e0_5.context = .yes ∧ e.party check_039a7bf182e0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_039a7bf182e0_5.action = .yes ∧ qualification check_039a7bf182e0_5 e = .yes :=
  review_iff check_039a7bf182e0_5 e
example : tests check_039a7bf182e0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十七条（节选）　自然人、法人和其他组织开展涉及个人信息的数据活动，应当依法妥善处理个人隐私保护与数据应用的关系，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_039a7bf182e0_37 : Rule :=
  ⟨"自然人、法人和其他组织开展涉及个人信息的数据活动，", "本分句依上下文确定的适用主体", "依法", "妥善处理个人隐私保护与数据应用的关系", .duty⟩
theorem rule_039a7bf182e0_37 (e : Evidence) :
    review check_039a7bf182e0_37 e = outcome check_039a7bf182e0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_039a7bf182e0_37.context = .yes ∧ e.party check_039a7bf182e0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_039a7bf182e0_37.action = .yes ∧ qualification check_039a7bf182e0_37 e = .yes :=
  review_iff check_039a7bf182e0_37 e
example : tests check_039a7bf182e0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十二条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_23bea56af515_22 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_23bea56af515_22 (e : Evidence) :
    review check_23bea56af515_22 e = outcome check_23bea56af515_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_23bea56af515_22.context = .yes ∧ e.party check_23bea56af515_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23bea56af515_22.action = .yes ∧ qualification check_23bea56af515_22 e = .yes :=
  review_iff check_23bea56af515_22 e
example : tests check_23bea56af515_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十三条（节选）　按照前款规定导致村民委员会没有妇女成员的，应当优先保留妇女成员。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b19ac689f38_23 : Rule :=
  ⟨"按照前款规定导致村民委员会没有妇女成员的，", "本分句依上下文确定的适用主体", "优先", "保留妇女成员", .duty⟩
theorem rule_6b19ac689f38_23 (e : Evidence) :
    review check_6b19ac689f38_23 e = outcome check_6b19ac689f38_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b19ac689f38_23.context = .yes ∧ e.party check_6b19ac689f38_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b19ac689f38_23.action = .yes ∧ qualification check_6b19ac689f38_23 e = .yes :=
  review_iff check_6b19ac689f38_23 e
example : tests check_6b19ac689f38_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十二条（节选）　前款规定的有关许可证书、专用标识、批准文件的发放情况，应当依法公开。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f44749c8740_22 : Rule :=
  ⟨"前款规定的有关许可证书、专用标识、批准文件的发放情况，", "本分句依上下文确定的适用主体", "", "依法公开", .duty⟩
theorem rule_4f44749c8740_22 (e : Evidence) :
    review check_4f44749c8740_22 e = outcome check_4f44749c8740_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f44749c8740_22.context = .yes ∧ e.party check_4f44749c8740_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f44749c8740_22.action = .yes ∧ qualification check_4f44749c8740_22 e = .yes :=
  review_iff check_4f44749c8740_22 e
example : tests check_4f44749c8740_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十二条（节选）　采取前款规定的交通管制措施的，省人民政府和设区的市人民政府应当公开征求公众的意见，并提前向社会公告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8020718a9deb_12 : Rule :=
  ⟨"采取前款规定的交通管制措施的", "省人民政府和设区的市人民政府", "公开", "征求公众的意见，并提前向社会公告", .duty⟩
theorem rule_8020718a9deb_12 (e : Evidence) :
    review check_8020718a9deb_12 e = outcome check_8020718a9deb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8020718a9deb_12.context = .yes ∧ e.party check_8020718a9deb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8020718a9deb_12.action = .yes ∧ qualification check_8020718a9deb_12 e = .yes :=
  review_iff check_8020718a9deb_12 e
example : tests check_8020718a9deb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十一条（节选）　旅客、车辆应当遵守水上交通安全规定，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_be691cf34257_31 : Rule :=
  ⟨"旅客、车辆", "本分句依上下文确定的适用主体", "", "遵守水上交通安全规定", .duty⟩
theorem rule_be691cf34257_31 (e : Evidence) :
    review check_be691cf34257_31 e = outcome check_be691cf34257_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_be691cf34257_31.context = .yes ∧ e.party check_be691cf34257_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be691cf34257_31.action = .yes ∧ qualification check_be691cf34257_31 e = .yes :=
  review_iff check_be691cf34257_31 e
example : tests check_be691cf34257_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十六条（节选）　因紧急避险或者不可抗力发生前款规定情形的，应当在原因消除后立即离开，并在二十四小时内向公安边防机关报告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3551adf0959_16 : Rule :=
  ⟨"因紧急避险或者不可抗力发生前款规定情形的，", "本分句依上下文确定的适用主体", "", "在原因消除后立即离开，并在二十四小时内向公安边防机关报告", .duty⟩
theorem rule_a3551adf0959_16 (e : Evidence) :
    review check_a3551adf0959_16 e = outcome check_a3551adf0959_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3551adf0959_16.context = .yes ∧ e.party check_a3551adf0959_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3551adf0959_16.action = .yes ∧ qualification check_a3551adf0959_16 e = .yes :=
  review_iff check_a3551adf0959_16 e
example : tests check_a3551adf0959_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十三条（节选）　前款规定的用海项目，其海域使用权不得擅自转让、出租或者抵押。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_26f07fd0c6c7_33 : Rule :=
  ⟨"前款规定的用海项目，其海域使用权", "本分句依上下文确定的适用主体", "擅自", "转让、出租或者抵押", .ban⟩
theorem rule_26f07fd0c6c7_33 (e : Evidence) :
    review check_26f07fd0c6c7_33 e = outcome check_26f07fd0c6c7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_26f07fd0c6c7_33.context = .yes ∧ e.party check_26f07fd0c6c7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26f07fd0c6c7_33.action = .yes ∧ qualification check_26f07fd0c6c7_33 e = .yes :=
  review_iff check_26f07fd0c6c7_33 e
example : tests check_26f07fd0c6c7_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十七条（节选）　对生产、生活中可能引发火灾妨害公共安全的危险行为，县级以上人民政府以及公安机关可以依法发布有关决定、命令和措施，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca9dd422bfcd_67 : Rule :=
  ⟨"对生产、生活中可能引发火灾妨害公共安全的危险行为", "县级以上人民政府以及公安机关", "依法", "发布有关决定、命令和措施", .choice⟩
theorem rule_ca9dd422bfcd_67 (e : Evidence) :
    review check_ca9dd422bfcd_67 e = outcome check_ca9dd422bfcd_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_67.context = .yes ∧ e.party check_ca9dd422bfcd_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_67.action = .yes ∧ qualification check_ca9dd422bfcd_67 e = .yes :=
  review_iff check_ca9dd422bfcd_67 e
example : tests check_ca9dd422bfcd_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三十条（节选）　对违反法律法规或者监督管理规定的社区矫正对象，社区矫正机构应当视情节依法给予训诫、警告、提请公安机关予以治安管理处罚，或者依法提请撤销缓刑、撤销假释、对暂予监外执行的收监执行；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_510e976a94a3_30 : Rule :=
  ⟨"对违反法律法规或者监督管理规定的社区矫正对象", "社区矫正机构", "", "视情节依法给予训诫、警告、提请公安机关予以治安管理处罚，或者依法提请撤销缓刑、撤销假释、对暂予监外执行的收监执行", .duty⟩
theorem rule_510e976a94a3_30 (e : Evidence) :
    review check_510e976a94a3_30 e = outcome check_510e976a94a3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_510e976a94a3_30.context = .yes ∧ e.party check_510e976a94a3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510e976a94a3_30.action = .yes ∧ qualification check_510e976a94a3_30 e = .yes :=
  review_iff check_510e976a94a3_30 e
example : tests check_510e976a94a3_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十五条（节选）　自愿接受强制隔离戒毒的吸毒人员应当与强制隔离戒毒人员分开管理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6858842852fa_45 : Rule :=
  ⟨"本条适用范围与共同条件", "自愿接受强制隔离戒毒的吸毒人员", "", "与强制隔离戒毒人员分开管理", .duty⟩
theorem rule_6858842852fa_45 (e : Evidence) :
    review check_6858842852fa_45 e = outcome check_6858842852fa_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_45.context = .yes ∧ e.party check_6858842852fa_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_45.action = .yes ∧ qualification check_6858842852fa_45 e = .yes :=
  review_iff check_6858842852fa_45 e
example : tests check_6858842852fa_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十条（节选）　用药人应当每年组织直接接触药品的人员进行健康检查，并建立健康档案；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5fa8420741b_30 : Rule :=
  ⟨"用药人", "本分句依上下文确定的适用主体", "", "每年组织直接接触药品的人员进行健康检查，并建立健康档案", .duty⟩
theorem rule_e5fa8420741b_30 (e : Evidence) :
    review check_e5fa8420741b_30 e = outcome check_e5fa8420741b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_30.context = .yes ∧ e.party check_e5fa8420741b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_30.action = .yes ∧ qualification check_e5fa8420741b_30 e = .yes :=
  review_iff check_e5fa8420741b_30 e
example : tests check_e5fa8420741b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第四十三条（节选）　风景名胜区主管部门应当对风景名胜区的规划实施情况、资源保护状况等进行监督检查和评估，对发现的问题，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e65b85b63f3_43 : Rule :=
  ⟨"本条适用范围与共同条件", "风景名胜区主管部门", "", "对风景名胜区的规划实施情况、资源保护状况等进行监督检查和评估，对发现的问题", .duty⟩
theorem rule_9e65b85b63f3_43 (e : Evidence) :
    review check_9e65b85b63f3_43 e = outcome check_9e65b85b63f3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e65b85b63f3_43.context = .yes ∧ e.party check_9e65b85b63f3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e65b85b63f3_43.action = .yes ∧ qualification check_9e65b85b63f3_43 e = .yes :=
  review_iff check_9e65b85b63f3_43 e
example : tests check_9e65b85b63f3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十九条（节选）　在前款规定的范围内因抢险、防汛需要修筑堤坝、压缩或者拓宽河床的，应当事先报经省政府交通主管部门会同省水行政主管部门批准，并采取有效措施保护高速公路。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f7c97ebb36e0_29 : Rule :=
  ⟨"在前款规定的范围内因抢险、防汛需要修筑堤坝、压缩或者拓宽河床的，", "本分句依上下文确定的适用主体", "事先", "报经省政府交通主管部门会同省水行政主管部门批准，并采取有效措施保护高速公路", .duty⟩
theorem rule_f7c97ebb36e0_29 (e : Evidence) :
    review check_f7c97ebb36e0_29 e = outcome check_f7c97ebb36e0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_29.context = .yes ∧ e.party check_f7c97ebb36e0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_29.action = .yes ∧ qualification check_f7c97ebb36e0_29 e = .yes :=
  review_iff check_f7c97ebb36e0_29 e
example : tests check_f7c97ebb36e0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第八条（节选）　公民、法人和其他组织都有依法保护齐长城的义务，并有权对破坏齐长城的行为进行劝阻和举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9b110b0239be_8 : Rule :=
  ⟨"公民、法人和其他组织都有依法保护齐长城的义务，并", "本分句依上下文确定的适用主体", "", "对破坏齐长城的行为进行劝阻和举报", .right⟩
theorem rule_9b110b0239be_8 (e : Evidence) :
    review check_9b110b0239be_8 e = outcome check_9b110b0239be_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b110b0239be_8.context = .yes ∧ e.party check_9b110b0239be_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b110b0239be_8.action = .yes ∧ qualification check_9b110b0239be_8 e = .yes :=
  review_iff check_9b110b0239be_8 e
example : tests check_9b110b0239be_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
