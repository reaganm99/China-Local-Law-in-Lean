import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十二条（节选）　常委会会议举行前，常委会组成人员要认真研读预先送达的会议有关资料，就会议议题做好审议的准备。
指定事件之前的办理记录
-/
def check_f9c75906eda6_12 : Rule :=
  ⟨"常委会会议举行", "常委会组成人员要认真研读预先送达的会议有关资料，就会议议题做好审议的准备", .before⟩
theorem rule_f9c75906eda6_12 (e : Evidence) :
    recordedInPhase check_f9c75906eda6_12 e = true ↔ e.sameCase = true ∧
    e.context check_f9c75906eda6_12.anchor = .yes ∧ e.occurrence check_f9c75906eda6_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f9c75906eda6_12.mode e = true :=
  timing_iff check_f9c75906eda6_12 e
example : tests check_f9c75906eda6_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第四条（节选）　在省人民代表大会闭会期间，决定省人大常委会主任、省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的代理人选。
活动期间的办理记录
-/
def check_9dd387639822_4 : Rule :=
  ⟨"在省人民代表大会闭会", "决定省人大常委会主任、省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的代理人选", .within⟩
theorem rule_9dd387639822_4 (e : Evidence) :
    recordedInPhase check_9dd387639822_4 e = true ↔ e.sameCase = true ∧
    e.context check_9dd387639822_4.anchor = .yes ∧ e.occurrence check_9dd387639822_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9dd387639822_4.mode e = true :=
  timing_iff check_9dd387639822_4 e
example : tests check_9dd387639822_4 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第五条（节选）　在省人民代表大会闭会期间，决定副省长的个别任免。
活动期间的办理记录
-/
def check_9dd387639822_5 : Rule :=
  ⟨"在省人民代表大会闭会", "决定副省长的个别任免", .within⟩
theorem rule_9dd387639822_5 (e : Evidence) :
    recordedInPhase check_9dd387639822_5 e = true ↔ e.sameCase = true ∧
    e.context check_9dd387639822_5.anchor = .yes ∧ e.occurrence check_9dd387639822_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9dd387639822_5.mode e = true :=
  timing_iff check_9dd387639822_5 e
example : tests check_9dd387639822_5 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十二条（节选）　在省人民代表大会闭会期间，受理省人大常委会组成人员、省人大专门委员会组成人员、省人大常委会代表资格审查委员会组成人员、省长、副省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长提出的辞职请求，并决定是否接受辞职。
活动期间的办理记录
-/
def check_9dd387639822_12 : Rule :=
  ⟨"在省人民代表大会闭会", "受理省人大常委会组成人员、省人大专门委员会组成人员、省人大常委会代表资格审查委员会组成人员、省长、副省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长提出的辞职请求，并决定是否接受辞职", .within⟩
theorem rule_9dd387639822_12 (e : Evidence) :
    recordedInPhase check_9dd387639822_12 e = true ↔ e.sameCase = true ∧
    e.context check_9dd387639822_12.anchor = .yes ∧ e.occurrence check_9dd387639822_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9dd387639822_12.mode e = true :=
  timing_iff check_9dd387639822_12 e
example : tests check_9dd387639822_12 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十三条（节选）　省人大常委会任命的省人大专门委员会组成人员、省人大常委会代表资格审查委员会组成人员、省人民政府组成人员，在表决通过后，在常委会全体会议上进行宪法宣誓。
指定事件之后的办理记录
-/
def check_9dd387639822_23 : Rule :=
  ⟨"省人大常委会任命的省人大专门委员会组成人员、省人大常委会代表资格审查委员会组成人员、省人民政府组成人员，在表决通过", "在常委会全体会议上进行宪法宣誓", .after⟩
theorem rule_9dd387639822_23 (e : Evidence) :
    recordedInPhase check_9dd387639822_23 e = true ↔ e.sameCase = true ∧
    e.context check_9dd387639822_23.anchor = .yes ∧ e.occurrence check_9dd387639822_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9dd387639822_23.mode e = true :=
  timing_iff check_9dd387639822_23 e
example : tests check_9dd387639822_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十四条（节选）　未列入会议议程的议案，有关机关应当根据主席团会议通过的关于议案处理决定办理，并于省人民代表大会下次会议举行前，向省人民代表大会常务委员会提出议案办理情况的报告。
指定事件之前的办理记录
-/
def check_d63fdf5fb53d_34 : Rule :=
  ⟨"未列入会议议程的议案，有关机关应当根据主席团会议通过的关于议案处理决定办理，并于省人民代表大会下次会议举行", "向省人民代表大会常务委员会提出议案办理情况的报告", .before⟩
theorem rule_d63fdf5fb53d_34 (e : Evidence) :
    recordedInPhase check_d63fdf5fb53d_34 e = true ↔ e.sameCase = true ∧
    e.context check_d63fdf5fb53d_34.anchor = .yes ∧ e.occurrence check_d63fdf5fb53d_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d63fdf5fb53d_34.mode e = true :=
  timing_iff check_d63fdf5fb53d_34 e
example : tests check_d63fdf5fb53d_34 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十八条（节选）　省人民代表大会会议秘书处根据各代表团的审议意见，向主席团提出对工作报告的修改意见和相应的决议草案，经主席团通过后，将修改后的工作报告和相应的决议草案印发会议，并由主席团将关于工作报告的决议草案提交大会全体会议表决。
指定事件之后的办理记录
-/
def check_d63fdf5fb53d_38 : Rule :=
  ⟨"省人民代表大会会议秘书处根据各代表团的审议意见，向主席团提出对工作报告的修改意见和相应的决议草案，经主席团通过", "将修改后的工作报告和相应的决议草案印发会议，并由主席团将关于工作报告的决议草案提交大会全体会议表决", .after⟩
theorem rule_d63fdf5fb53d_38 (e : Evidence) :
    recordedInPhase check_d63fdf5fb53d_38 e = true ↔ e.sameCase = true ∧
    e.context check_d63fdf5fb53d_38.anchor = .yes ∧ e.occurrence check_d63fdf5fb53d_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d63fdf5fb53d_38.mode e = true :=
  timing_iff check_d63fdf5fb53d_38 e
example : tests check_d63fdf5fb53d_38 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十六条（节选）　承包者变更后，原承包者的权利和义务由变更后的承包者承担。
指定事件之后的办理记录
-/
def check_4d9ebb1a4ac5_26 : Rule :=
  ⟨"承包者变更", "原承包者的权利和义务由变更后的承包者承担", .after⟩
theorem rule_4d9ebb1a4ac5_26 (e : Evidence) :
    recordedInPhase check_4d9ebb1a4ac5_26 e = true ↔ e.sameCase = true ∧
    e.context check_4d9ebb1a4ac5_26.anchor = .yes ∧ e.occurrence check_4d9ebb1a4ac5_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4d9ebb1a4ac5_26.mode e = true :=
  timing_iff check_4d9ebb1a4ac5_26 e
example : tests check_4d9ebb1a4ac5_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十六条（节选）　立法规划和立法计划经常务委员会主任会议通过后，印发常务委员会会议，并向社会公布。
指定事件之后的办理记录
-/
def check_cd18224d19e5_66 : Rule :=
  ⟨"立法规划和立法计划经常务委员会主任会议通过", "印发常务委员会会议，并向社会公布", .after⟩
theorem rule_cd18224d19e5_66 (e : Evidence) :
    recordedInPhase check_cd18224d19e5_66 e = true ↔ e.sameCase = true ∧
    e.context check_cd18224d19e5_66.anchor = .yes ∧ e.occurrence check_cd18224d19e5_66.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cd18224d19e5_66.mode e = true :=
  timing_iff check_cd18224d19e5_66 e
example : tests check_cd18224d19e5_66 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十条（节选）　建设单位或者个人在取得建设工程规划许可证以及其他有关批准文件后，方可申请办理开工手续。
指定事件之后的办理记录
-/
def check_65f2c8c814b3_50 : Rule :=
  ⟨"建设单位或者个人在取得建设工程规划许可证以及其他有关批准文件", "方可申请办理开工手续", .after⟩
theorem rule_65f2c8c814b3_50 (e : Evidence) :
    recordedInPhase check_65f2c8c814b3_50 e = true ↔ e.sameCase = true ∧
    e.context check_65f2c8c814b3_50.anchor = .yes ∧ e.occurrence check_65f2c8c814b3_50.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_65f2c8c814b3_50.mode e = true :=
  timing_iff check_65f2c8c814b3_50 e
example : tests check_65f2c8c814b3_50 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定前，听取未成年人的意见，充分考虑其真实意愿。
指定事件之前的办理记录
-/
def check_b606c4ec4455_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定", "听取未成年人的意见，充分考虑其真实意愿", .before⟩
theorem rule_b606c4ec4455_15 (e : Evidence) :
    recordedInPhase check_b606c4ec4455_15 e = true ↔ e.sameCase = true ∧
    e.context check_b606c4ec4455_15.anchor = .yes ∧ e.occurrence check_b606c4ec4455_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b606c4ec4455_15.mode e = true :=
  timing_iff check_b606c4ec4455_15 e
example : tests check_b606c4ec4455_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十四条（节选）　投票结束后，投票箱应当加封，由投票站的监票人将所有票箱集中到选举会场，公开开封检票，由监票人、唱票人、计票人核对选票，公开唱票和计票。
指定事件之后的办理记录
-/
def check_7844bf58a150_34 : Rule :=
  ⟨"投票结束", "投票箱应当加封，由投票站的监票人将所有票箱集中到选举会场，公开开封检票，由监票人、唱票人、计票人核对选票，公开唱票和计票", .after⟩
theorem rule_7844bf58a150_34 (e : Evidence) :
    recordedInPhase check_7844bf58a150_34 e = true ↔ e.sameCase = true ∧
    e.context check_7844bf58a150_34.anchor = .yes ∧ e.occurrence check_7844bf58a150_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7844bf58a150_34.mode e = true :=
  timing_iff check_7844bf58a150_34 e
example : tests check_7844bf58a150_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第六条（节选）　省人民政府水行政主管部门根据全国水文事业发展规划和流域水文事业发展规划，编制全省水文事业发展规划，在征求省人民政府交通、航运、生态环境等有关部门意见后，报省人民政府批准实施，并报国务院水行政主管部门备案。
指定事件之后的办理记录
-/
def check_fdf66984b7a3_6 : Rule :=
  ⟨"省人民政府水行政主管部门根据全国水文事业发展规划和流域水文事业发展规划，编制全省水文事业发展规划，在征求省人民政府交通、航运、生态环境等有关部门意见", "报省人民政府批准实施，并报国务院水行政主管部门备案", .after⟩
theorem rule_fdf66984b7a3_6 (e : Evidence) :
    recordedInPhase check_fdf66984b7a3_6 e = true ↔ e.sameCase = true ∧
    e.context check_fdf66984b7a3_6.anchor = .yes ∧ e.occurrence check_fdf66984b7a3_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fdf66984b7a3_6.mode e = true :=
  timing_iff check_fdf66984b7a3_6 e
example : tests check_fdf66984b7a3_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十一条（节选）　自然科学、技术科学、工程科学学术性和科普性社会团体的成立，须经同级科协审查同意后，再向社团登记管理机关申请登记，并接受其监督管理。
指定事件之后的办理记录
-/
def check_574836463789_11 : Rule :=
  ⟨"自然科学、技术科学、工程科学学术性和科普性社会团体的成立，须经同级科协审查同意", "再向社团登记管理机关申请登记，并接受其监督管理", .after⟩
theorem rule_574836463789_11 (e : Evidence) :
    recordedInPhase check_574836463789_11 e = true ↔ e.sameCase = true ∧
    e.context check_574836463789_11.anchor = .yes ∧ e.occurrence check_574836463789_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_574836463789_11.mode e = true :=
  timing_iff check_574836463789_11 e
example : tests check_574836463789_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
