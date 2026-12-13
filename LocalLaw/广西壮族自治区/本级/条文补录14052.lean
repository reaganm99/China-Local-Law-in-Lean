import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十条（节选）　专利管理部门在作出处理决定前，应当先行调解。
指定事件之前的办理记录
-/
def check_eff5ff5e8164_20 : Rule :=
  ⟨"专利管理部门在作出处理决定", "应当先行调解", .before⟩
theorem rule_eff5ff5e8164_20 (e : Evidence) :
    recordedInPhase check_eff5ff5e8164_20 e = true ↔ e.sameCase = true ∧
    e.context check_eff5ff5e8164_20.anchor = .yes ∧ e.occurrence check_eff5ff5e8164_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eff5ff5e8164_20.mode e = true :=
  timing_iff check_eff5ff5e8164_20 e
example : tests check_eff5ff5e8164_20 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十五条（节选）　乡、民族乡、镇人民代表大会每次会议举行前，召开预备会议，在本级人民代表大会代表中选举主席团，通过本次会议议程和会议其他准备事项的决定。
指定事件之前的办理记录
-/
def check_d4a1151fe19d_15 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会每次会议举行", "召开预备会议，在本级人民代表大会代表中选举主席团，通过本次会议议程和会议其他准备事项的决定", .before⟩
theorem rule_d4a1151fe19d_15 (e : Evidence) :
    recordedInPhase check_d4a1151fe19d_15 e = true ↔ e.sameCase = true ∧
    e.context check_d4a1151fe19d_15.anchor = .yes ∧ e.occurrence check_d4a1151fe19d_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d4a1151fe19d_15.mode e = true :=
  timing_iff check_d4a1151fe19d_15 e
example : tests check_d4a1151fe19d_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十五条（节选）　县级人民政府组织编制县域乡村建设规划，经本级人民代表大会常务委员会审议后，报上一级人民政府批准。
指定事件之后的办理记录
-/
def check_0506156c8070_15 : Rule :=
  ⟨"县级人民政府组织编制县域乡村建设规划，经本级人民代表大会常务委员会审议", "报上一级人民政府批准", .after⟩
theorem rule_0506156c8070_15 (e : Evidence) :
    recordedInPhase check_0506156c8070_15 e = true ↔ e.sameCase = true ∧
    e.context check_0506156c8070_15.anchor = .yes ∧ e.occurrence check_0506156c8070_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0506156c8070_15.mode e = true :=
  timing_iff check_0506156c8070_15 e
example : tests check_0506156c8070_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十六条（节选）　乡人民政府组织编制乡总体规划，经本级人民代表大会审议后，报上一级人民政府审批。
指定事件之后的办理记录
-/
def check_0506156c8070_16 : Rule :=
  ⟨"乡人民政府组织编制乡总体规划，经本级人民代表大会审议", "报上一级人民政府审批", .after⟩
theorem rule_0506156c8070_16 (e : Evidence) :
    recordedInPhase check_0506156c8070_16 e = true ↔ e.sameCase = true ∧
    e.context check_0506156c8070_16.anchor = .yes ∧ e.occurrence check_0506156c8070_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0506156c8070_16.mode e = true :=
  timing_iff check_0506156c8070_16 e
example : tests check_0506156c8070_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十三条（节选）　村民委员会在对乡村建设签署意见前，应当将乡村建设的有关情况予以公示，听取村民的意见建议。
指定事件之前的办理记录
-/
def check_0506156c8070_23 : Rule :=
  ⟨"村民委员会在对乡村建设签署意见", "应当将乡村建设的有关情况予以公示，听取村民的意见建议", .before⟩
theorem rule_0506156c8070_23 (e : Evidence) :
    recordedInPhase check_0506156c8070_23 e = true ↔ e.sameCase = true ∧
    e.context check_0506156c8070_23.anchor = .yes ∧ e.occurrence check_0506156c8070_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0506156c8070_23.mode e = true :=
  timing_iff check_0506156c8070_23 e
example : tests check_0506156c8070_23 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第二条（节选）　代表在自治区人民代表大会闭会期间，对本自治区行政区域内各级国家机关和有关单位的工作进行视察，是依法行使代表权利，执行代表职务的重要活动。
活动期间的办理记录
-/
def check_617d30719cef_2 : Rule :=
  ⟨"代表在自治区人民代表大会闭会", "对本自治区行政区域内各级国家机关和有关单位的工作进行视察，是依法行使代表权利，执行代表职务的重要活动", .within⟩
theorem rule_617d30719cef_2 (e : Evidence) :
    recordedInPhase check_617d30719cef_2 e = true ↔ e.sameCase = true ∧
    e.context check_617d30719cef_2.anchor = .yes ∧ e.occurrence check_617d30719cef_2.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_617d30719cef_2.mode e = true :=
  timing_iff check_617d30719cef_2 e
example : tests check_617d30719cef_2 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第五条（节选）　自治区人民代表大会常务委员会在自治区人民代表大会会议召开前，统一组织或者委托设区的市人民代表大会常务委员会组织代表就地或者在自治区范围内跨原选举单位的行政区域进行集中视察。
指定事件之前的办理记录
-/
def check_617d30719cef_5 : Rule :=
  ⟨"自治区人民代表大会常务委员会在自治区人民代表大会会议召开", "统一组织或者委托设区的市人民代表大会常务委员会组织代表就地或者在自治区范围内跨原选举单位的行政区域进行集中视察", .before⟩
theorem rule_617d30719cef_5 (e : Evidence) :
    recordedInPhase check_617d30719cef_5 e = true ↔ e.sameCase = true ∧
    e.context check_617d30719cef_5.anchor = .yes ∧ e.occurrence check_617d30719cef_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_617d30719cef_5.mode e = true :=
  timing_iff check_617d30719cef_5 e
example : tests check_617d30719cef_5 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十二条（节选）　代表团提出议案，应当经代表团全体会议审议，并经代表团全体代表的过半数通过后，由代表团团长签署。
指定事件之后的办理记录
-/
def check_e269e9779c04_12 : Rule :=
  ⟨"代表团提出议案，应当经代表团全体会议审议，并经代表团全体代表的过半数通过", "由代表团团长签署", .after⟩
theorem rule_e269e9779c04_12 (e : Evidence) :
    recordedInPhase check_e269e9779c04_12 e = true ↔ e.sameCase = true ∧
    e.context check_e269e9779c04_12.anchor = .yes ∧ e.occurrence check_e269e9779c04_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e269e9779c04_12.mode e = true :=
  timing_iff check_e269e9779c04_12 e
example : tests check_e269e9779c04_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十六条（节选）　对自治区人民代表大会授权审议的代表议案，自治区人民代表大会常务委员会会议进行审议后，可以作出决议、决定，并印发下一次自治区人民代表大会会议。
指定事件之后的办理记录
-/
def check_e269e9779c04_26 : Rule :=
  ⟨"对自治区人民代表大会授权审议的代表议案，自治区人民代表大会常务委员会会议进行审议", "可以作出决议、决定，并印发下一次自治区人民代表大会会议", .after⟩
theorem rule_e269e9779c04_26 (e : Evidence) :
    recordedInPhase check_e269e9779c04_26 e = true ↔ e.sameCase = true ∧
    e.context check_e269e9779c04_26.anchor = .yes ∧ e.occurrence check_e269e9779c04_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e269e9779c04_26.mode e = true :=
  timing_iff check_e269e9779c04_26 e
example : tests check_e269e9779c04_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第八条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常委会会议。
指定事件之前的办理记录
-/
def check_5b669e38535e_8 : Rule :=
  ⟨"撤职案在提请表决", "被提出撤职的人员有权在常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常委会会议", .before⟩
theorem rule_5b669e38535e_8 (e : Evidence) :
    recordedInPhase check_5b669e38535e_8 e = true ↔ e.sameCase = true ∧
    e.context check_5b669e38535e_8.anchor = .yes ∧ e.occurrence check_5b669e38535e_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5b669e38535e_8.mode e = true :=
  timing_iff check_5b669e38535e_8 e
example : tests check_5b669e38535e_8 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第五条（节选）　常委会在审议议案，作出决议、决定前，根据需要征求代表的意见建议。
指定事件之前的办理记录
-/
def check_254c8ffc1a27_5 : Rule :=
  ⟨"常委会在审议议案，作出决议、决定", "根据需要征求代表的意见建议", .before⟩
theorem rule_254c8ffc1a27_5 (e : Evidence) :
    recordedInPhase check_254c8ffc1a27_5 e = true ↔ e.sameCase = true ∧
    e.context check_254c8ffc1a27_5.anchor = .yes ∧ e.occurrence check_254c8ffc1a27_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_254c8ffc1a27_5.mode e = true :=
  timing_iff check_254c8ffc1a27_5 e
example : tests check_254c8ffc1a27_5 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十三条（节选）　常委会会议举行前，常委会组成人员应当围绕会议即将审议的议题，认真学习与议题相关的法律法规和政策文件，掌握有关情况，必要时可以围绕议题开展调查研究，做好审议准备工作。
指定事件之前的办理记录
-/
def check_20a0ab9dc7a3_13 : Rule :=
  ⟨"常委会会议举行", "常委会组成人员应当围绕会议即将审议的议题，认真学习与议题相关的法律法规和政策文件，掌握有关情况，必要时可以围绕议题开展调查研究，做好审议准备工作", .before⟩
theorem rule_20a0ab9dc7a3_13 (e : Evidence) :
    recordedInPhase check_20a0ab9dc7a3_13 e = true ↔ e.sameCase = true ∧
    e.context check_20a0ab9dc7a3_13.anchor = .yes ∧ e.occurrence check_20a0ab9dc7a3_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_20a0ab9dc7a3_13.mode e = true :=
  timing_iff check_20a0ab9dc7a3_13 e
example : tests check_20a0ab9dc7a3_13 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十五条（节选）　常委会全体会议听取报告后，由分组会议、联组会议进行审议。
指定事件之后的办理记录
-/
def check_20a0ab9dc7a3_35 : Rule :=
  ⟨"常委会全体会议听取报告", "由分组会议、联组会议进行审议", .after⟩
theorem rule_20a0ab9dc7a3_35 (e : Evidence) :
    recordedInPhase check_20a0ab9dc7a3_35 e = true ↔ e.sameCase = true ∧
    e.context check_20a0ab9dc7a3_35.anchor = .yes ∧ e.occurrence check_20a0ab9dc7a3_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_20a0ab9dc7a3_35.mode e = true :=
  timing_iff check_20a0ab9dc7a3_35 e
example : tests check_20a0ab9dc7a3_35 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十三条（节选）　应询结束后，可以组织常委会组成人员对应询情况开展满意度测评。
指定事件之后的办理记录
-/
def check_20a0ab9dc7a3_43 : Rule :=
  ⟨"应询结束", "可以组织常委会组成人员对应询情况开展满意度测评", .after⟩
theorem rule_20a0ab9dc7a3_43 (e : Evidence) :
    recordedInPhase check_20a0ab9dc7a3_43 e = true ↔ e.sameCase = true ∧
    e.context check_20a0ab9dc7a3_43.anchor = .yes ∧ e.occurrence check_20a0ab9dc7a3_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_20a0ab9dc7a3_43.mode e = true :=
  timing_iff check_20a0ab9dc7a3_43 e
example : tests check_20a0ab9dc7a3_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第七条（节选）　拖拉机、联合收割机投入使用前，其所有人应当按照国务院农业机械化主管部门的规定，持本人身份证明和机具来源证明，向所在地县级人民政府农业机械化主管部门农机安全监理机构申请登记。
指定事件之前的办理记录
-/
def check_db16ac8789e5_7 : Rule :=
  ⟨"拖拉机、联合收割机投入使用", "其所有人应当按照国务院农业机械化主管部门的规定，持本人身份证明和机具来源证明，向所在地县级人民政府农业机械化主管部门农机安全监理机构申请登记", .before⟩
theorem rule_db16ac8789e5_7 (e : Evidence) :
    recordedInPhase check_db16ac8789e5_7 e = true ↔ e.sameCase = true ∧
    e.context check_db16ac8789e5_7.anchor = .yes ∧ e.occurrence check_db16ac8789e5_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_db16ac8789e5_7.mode e = true :=
  timing_iff check_db16ac8789e5_7 e
example : tests check_db16ac8789e5_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十一条（节选）　自治区人民代表大会常务委员会审议后，将组成人员的审议意见交由自治区人民政府研究处理。
指定事件之后的办理记录
-/
def check_a758dd9a3a8e_11 : Rule :=
  ⟨"自治区人民代表大会常务委员会审议", "将组成人员的审议意见交由自治区人民政府研究处理", .after⟩
theorem rule_a758dd9a3a8e_11 (e : Evidence) :
    recordedInPhase check_a758dd9a3a8e_11 e = true ↔ e.sameCase = true ∧
    e.context check_a758dd9a3a8e_11.anchor = .yes ∧ e.occurrence check_a758dd9a3a8e_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a758dd9a3a8e_11.mode e = true :=
  timing_iff check_a758dd9a3a8e_11 e
example : tests check_a758dd9a3a8e_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十三条（节选）　司法鉴定完成后，司法鉴定机构应当按照司法鉴定文书规范向委托人出具司法鉴定文书，由实施鉴定的司法鉴定人签名并加盖司法鉴定专用章。
指定事件之后的办理记录
-/
def check_31a6894971ec_33 : Rule :=
  ⟨"司法鉴定完成", "司法鉴定机构应当按照司法鉴定文书规范向委托人出具司法鉴定文书，由实施鉴定的司法鉴定人签名并加盖司法鉴定专用章", .after⟩
theorem rule_31a6894971ec_33 (e : Evidence) :
    recordedInPhase check_31a6894971ec_33 e = true ↔ e.sameCase = true ∧
    e.context check_31a6894971ec_33.anchor = .yes ∧ e.occurrence check_31a6894971ec_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_31a6894971ec_33.mode e = true :=
  timing_iff check_31a6894971ec_33 e
example : tests check_31a6894971ec_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十六条（节选）　相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
指定事件之后的办理记录
-/
def check_e2d3e0481cbb_26 : Rule :=
  ⟨"相关专工委审查结束", "将书面审查意见反馈备案审查工作机构", .after⟩
theorem rule_e2d3e0481cbb_26 (e : Evidence) :
    recordedInPhase check_e2d3e0481cbb_26 e = true ↔ e.sameCase = true ∧
    e.context check_e2d3e0481cbb_26.anchor = .yes ∧ e.occurrence check_e2d3e0481cbb_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e2d3e0481cbb_26.mode e = true :=
  timing_iff check_e2d3e0481cbb_26 e
example : tests check_e2d3e0481cbb_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十一条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当及时将审查结果书面或者口头反馈审查要求、审查建议提起人。
指定事件之后的办理记录
-/
def check_e2d3e0481cbb_41 : Rule :=
  ⟨"根据审查要求、审查建议进行的规范性文件审查工作结束", "备案审查工作机构应当及时将审查结果书面或者口头反馈审查要求、审查建议提起人", .after⟩
theorem rule_e2d3e0481cbb_41 (e : Evidence) :
    recordedInPhase check_e2d3e0481cbb_41 e = true ↔ e.sameCase = true ∧
    e.context check_e2d3e0481cbb_41.anchor = .yes ∧ e.occurrence check_e2d3e0481cbb_41.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e2d3e0481cbb_41.mode e = true :=
  timing_iff check_e2d3e0481cbb_41 e
example : tests check_e2d3e0481cbb_41 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十四条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档。
指定事件之后的办理记录
-/
def check_e2d3e0481cbb_44 : Rule :=
  ⟨"规范性文件备案审查工作结束", "备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档", .after⟩
theorem rule_e2d3e0481cbb_44 (e : Evidence) :
    recordedInPhase check_e2d3e0481cbb_44 e = true ↔ e.sameCase = true ∧
    e.context check_e2d3e0481cbb_44.anchor = .yes ∧ e.occurrence check_e2d3e0481cbb_44.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e2d3e0481cbb_44.mode e = true :=
  timing_iff check_e2d3e0481cbb_44 e
example : tests check_e2d3e0481cbb_44 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十三条（节选）　代表候选人名单公布后，由选举委员会组织各选民小组酝酿、讨论、协商，并根据较多数选民的意见，确定正式代表候选人名单。
指定事件之后的办理记录
-/
def check_d618a471594d_33 : Rule :=
  ⟨"代表候选人名单公布", "由选举委员会组织各选民小组酝酿、讨论、协商，并根据较多数选民的意见，确定正式代表候选人名单", .after⟩
theorem rule_d618a471594d_33 (e : Evidence) :
    recordedInPhase check_d618a471594d_33 e = true ↔ e.sameCase = true ∧
    e.context check_d618a471594d_33.anchor = .yes ∧ e.occurrence check_d618a471594d_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d618a471594d_33.mode e = true :=
  timing_iff check_d618a471594d_33 e
example : tests check_d618a471594d_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十四条（节选）　投票结束后，由选民或者代表推选的监票、计票人员和选举委员会或者人民代表大会主席团的人员将投票人数和票数加以核对，作出记录，并由监票人签字。
指定事件之后的办理记录
-/
def check_d618a471594d_44 : Rule :=
  ⟨"投票结束", "由选民或者代表推选的监票、计票人员和选举委员会或者人民代表大会主席团的人员将投票人数和票数加以核对，作出记录，并由监票人签字", .after⟩
theorem rule_d618a471594d_44 (e : Evidence) :
    recordedInPhase check_d618a471594d_44 e = true ↔ e.sameCase = true ∧
    e.context check_d618a471594d_44.anchor = .yes ∧ e.occurrence check_d618a471594d_44.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d618a471594d_44.mode e = true :=
  timing_iff check_d618a471594d_44 e
example : tests check_d618a471594d_44 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十四条（节选）　各级人民政府受理土地、山林和水利工程权属纠纷确权处理申请后，应当通知先行调解该案的有关单位或者组织移送案件的全部材料。
指定事件之后的办理记录
-/
def check_edea94233596_24 : Rule :=
  ⟨"各级人民政府受理土地、山林和水利工程权属纠纷确权处理申请", "应当通知先行调解该案的有关单位或者组织移送案件的全部材料", .after⟩
theorem rule_edea94233596_24 (e : Evidence) :
    recordedInPhase check_edea94233596_24 e = true ↔ e.sameCase = true ∧
    e.context check_edea94233596_24.anchor = .yes ∧ e.occurrence check_edea94233596_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_edea94233596_24.mode e = true :=
  timing_iff check_edea94233596_24 e
example : tests check_edea94233596_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第九条（节选）　自治区国土空间总体规划由自治区人民政府组织编制，经自治区人民代表大会常务委员会审议后，由自治区人民政府报国务院批准。
指定事件之后的办理记录
-/
def check_0cca74435909_9 : Rule :=
  ⟨"自治区国土空间总体规划由自治区人民政府组织编制，经自治区人民代表大会常务委员会审议", "由自治区人民政府报国务院批准", .after⟩
theorem rule_0cca74435909_9 (e : Evidence) :
    recordedInPhase check_0cca74435909_9 e = true ↔ e.sameCase = true ∧
    e.context check_0cca74435909_9.anchor = .yes ∧ e.occurrence check_0cca74435909_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0cca74435909_9.mode e = true :=
  timing_iff check_0cca74435909_9 e
example : tests check_0cca74435909_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十四条（节选）　征收土地申请经依法批准后，由设区的市、县（市、区）人民政府予以公告并组织实施。
指定事件之后的办理记录
-/
def check_0cca74435909_34 : Rule :=
  ⟨"征收土地申请经依法批准", "由设区的市、县（市、区）人民政府予以公告并组织实施", .after⟩
theorem rule_0cca74435909_34 (e : Evidence) :
    recordedInPhase check_0cca74435909_34 e = true ↔ e.sameCase = true ∧
    e.context check_0cca74435909_34.anchor = .yes ∧ e.occurrence check_0cca74435909_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0cca74435909_34.mode e = true :=
  timing_iff check_0cca74435909_34 e
example : tests check_0cca74435909_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十九条（节选）　成片开发方案经依法批准后，方可依照法律、行政法规和本条例规定实施土地征收。
指定事件之后的办理记录
-/
def check_0cca74435909_39 : Rule :=
  ⟨"成片开发方案经依法批准", "方可依照法律、行政法规和本条例规定实施土地征收", .after⟩
theorem rule_0cca74435909_39 (e : Evidence) :
    recordedInPhase check_0cca74435909_39 e = true ↔ e.sameCase = true ∧
    e.context check_0cca74435909_39.anchor = .yes ∧ e.occurrence check_0cca74435909_39.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0cca74435909_39.mode e = true :=
  timing_iff check_0cca74435909_39 e
example : tests check_0cca74435909_39 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十三条（节选）　矿业固体废物贮存设施和矿场停止使用后，矿山企业应当采取防渗漏、封场、闭库等措施，防止污染土壤环境。
指定事件之后的办理记录
-/
def check_47c7ed41ecfb_23 : Rule :=
  ⟨"矿业固体废物贮存设施和矿场停止使用", "矿山企业应当采取防渗漏、封场、闭库等措施，防止污染土壤环境", .after⟩
theorem rule_47c7ed41ecfb_23 (e : Evidence) :
    recordedInPhase check_47c7ed41ecfb_23 e = true ↔ e.sameCase = true ∧
    e.context check_47c7ed41ecfb_23.anchor = .yes ∧ e.occurrence check_47c7ed41ecfb_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_47c7ed41ecfb_23.mode e = true :=
  timing_iff check_47c7ed41ecfb_23 e
example : tests check_47c7ed41ecfb_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十条（节选）　修复施工期间，应当采取环境保护措施，设立公告牌，公开主要污染物、污染程度、施工时间、修复目标等相关信息。
活动期间的办理记录
-/
def check_47c7ed41ecfb_30 : Rule :=
  ⟨"修复施工", "应当采取环境保护措施，设立公告牌，公开主要污染物、污染程度、施工时间、修复目标等相关信息", .within⟩
theorem rule_47c7ed41ecfb_30 (e : Evidence) :
    recordedInPhase check_47c7ed41ecfb_30 e = true ↔ e.sameCase = true ∧
    e.context check_47c7ed41ecfb_30.anchor = .yes ∧ e.occurrence check_47c7ed41ecfb_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_47c7ed41ecfb_30.mode e = true :=
  timing_iff check_47c7ed41ecfb_30 e
example : tests check_47c7ed41ecfb_30 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十九条（节选）　建设用地风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，形成效果评估报告，报设区的市人民政府生态环境主管部门备案。
指定事件之后的办理记录
-/
def check_47c7ed41ecfb_49 : Rule :=
  ⟨"建设用地风险管控、修复活动完成", "土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，形成效果评估报告，报设区的市人民政府生态环境主管部门备案", .after⟩
theorem rule_47c7ed41ecfb_49 (e : Evidence) :
    recordedInPhase check_47c7ed41ecfb_49 e = true ↔ e.sameCase = true ∧
    e.context check_47c7ed41ecfb_49.anchor = .yes ∧ e.occurrence check_47c7ed41ecfb_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_47c7ed41ecfb_49.mode e = true :=
  timing_iff check_47c7ed41ecfb_49 e
example : tests check_47c7ed41ecfb_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十一条（节选）　大数据主管部门应当会同数据提供单位审核后，确定是否同意开放。
指定事件之后的办理记录
-/
def check_78b8edc354ce_41 : Rule :=
  ⟨"大数据主管部门应当会同数据提供单位审核", "确定是否同意开放", .after⟩
theorem rule_78b8edc354ce_41 (e : Evidence) :
    recordedInPhase check_78b8edc354ce_41 e = true ↔ e.sameCase = true ∧
    e.context check_78b8edc354ce_41.anchor = .yes ∧ e.occurrence check_78b8edc354ce_41.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_78b8edc354ce_41.mode e = true :=
  timing_iff check_78b8edc354ce_41 e
example : tests check_78b8edc354ce_41 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十一条（节选）　向乡、民族乡、镇人民代表大会提出的罢免案，由主席团交会议审议后，提请全体会议表决。
指定事件之后的办理记录
-/
def check_ffa403c61c12_11 : Rule :=
  ⟨"向乡、民族乡、镇人民代表大会提出的罢免案，由主席团交会议审议", "提请全体会议表决", .after⟩
theorem rule_ffa403c61c12_11 (e : Evidence) :
    recordedInPhase check_ffa403c61c12_11 e = true ↔ e.sameCase = true ∧
    e.context check_ffa403c61c12_11.anchor = .yes ∧ e.occurrence check_ffa403c61c12_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ffa403c61c12_11.mode e = true :=
  timing_iff check_ffa403c61c12_11 e
example : tests check_ffa403c61c12_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十三条（节选）　在人民代表大会会议期间，代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
活动期间的办理记录
-/
def check_ffa403c61c12_13 : Rule :=
  ⟨"在人民代表大会会议", "代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见", .within⟩
theorem rule_ffa403c61c12_13 (e : Evidence) :
    recordedInPhase check_ffa403c61c12_13 e = true ↔ e.sameCase = true ∧
    e.context check_ffa403c61c12_13.anchor = .yes ∧ e.occurrence check_ffa403c61c12_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ffa403c61c12_13.mode e = true :=
  timing_iff check_ffa403c61c12_13 e
example : tests check_ffa403c61c12_13 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十五条（节选）　乡、民族乡、镇人民代表大会代表视察结束后，应当向乡、民族乡、镇人民代表大会主席团提交视察报告。
指定事件之后的办理记录
-/
def check_ffa403c61c12_15 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表视察结束", "应当向乡、民族乡、镇人民代表大会主席团提交视察报告", .after⟩
theorem rule_ffa403c61c12_15 (e : Evidence) :
    recordedInPhase check_ffa403c61c12_15 e = true ↔ e.sameCase = true ∧
    e.context check_ffa403c61c12_15.anchor = .yes ∧ e.occurrence check_ffa403c61c12_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ffa403c61c12_15.mode e = true :=
  timing_iff check_ffa403c61c12_15 e
example : tests check_ffa403c61c12_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第八条（节选）　自治区人民政府确定的镇的名单由县级人民政府提出，经设区城市人民政府审核后，报自治区人民政府确定，并向社会公布。
指定事件之后的办理记录
-/
def check_eb01f3285929_8 : Rule :=
  ⟨"自治区人民政府确定的镇的名单由县级人民政府提出，经设区城市人民政府审核", "报自治区人民政府确定，并向社会公布", .after⟩
theorem rule_eb01f3285929_8 (e : Evidence) :
    recordedInPhase check_eb01f3285929_8 e = true ↔ e.sameCase = true ∧
    e.context check_eb01f3285929_8.anchor = .yes ∧ e.occurrence check_eb01f3285929_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eb01f3285929_8.mode e = true :=
  timing_iff check_eb01f3285929_8 e
example : tests check_eb01f3285929_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十条（节选）　规划报批前，审批部门应当逐级征求农垦管区农场场部所在地人民政府的意见。
指定事件之前的办理记录
-/
def check_eb01f3285929_10 : Rule :=
  ⟨"规划报批", "审批部门应当逐级征求农垦管区农场场部所在地人民政府的意见", .before⟩
theorem rule_eb01f3285929_10 (e : Evidence) :
    recordedInPhase check_eb01f3285929_10 e = true ↔ e.sameCase = true ∧
    e.context check_eb01f3285929_10.anchor = .yes ∧ e.occurrence check_eb01f3285929_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eb01f3285929_10.mode e = true :=
  timing_iff check_eb01f3285929_10 e
example : tests check_eb01f3285929_10 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十五条（节选）　建设单位或者个人在依法办理施工许可手续后，应当按照建设工程规划许可证要求进行放线，并报城乡规划主管部门或者自治区人民政府确定的镇人民政府验线，验线合格后方可进行基础工程或者隐蔽工程施工。
指定事件之后的办理记录
-/
def check_eb01f3285929_35 : Rule :=
  ⟨"建设单位或者个人在依法办理施工许可手续", "应当按照建设工程规划许可证要求进行放线，并报城乡规划主管部门或者自治区人民政府确定的镇人民政府验线，验线合格后方可进行基础工程或者隐蔽工程施工", .after⟩
theorem rule_eb01f3285929_35 (e : Evidence) :
    recordedInPhase check_eb01f3285929_35 e = true ↔ e.sameCase = true ∧
    e.context check_eb01f3285929_35.anchor = .yes ∧ e.occurrence check_eb01f3285929_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eb01f3285929_35.mode e = true :=
  timing_iff check_eb01f3285929_35 e
example : tests check_eb01f3285929_35 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十三条（节选）　年度水量分配方案和紧急情况下的水量调度预案经批准后，有关人民政府和部门必须执行。
指定事件之后的办理记录
-/
def check_1082d7ebd9a5_23 : Rule :=
  ⟨"年度水量分配方案和紧急情况下的水量调度预案经批准", "有关人民政府和部门必须执行", .after⟩
theorem rule_1082d7ebd9a5_23 (e : Evidence) :
    recordedInPhase check_1082d7ebd9a5_23 e = true ↔ e.sameCase = true ∧
    e.context check_1082d7ebd9a5_23.anchor = .yes ∧ e.occurrence check_1082d7ebd9a5_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1082d7ebd9a5_23.mode e = true :=
  timing_iff check_1082d7ebd9a5_23 e
example : tests check_1082d7ebd9a5_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十四条（节选）　经批准后，有关人民政府必须执行。
指定事件之后的办理记录
-/
def check_1082d7ebd9a5_24 : Rule :=
  ⟨"经批准", "有关人民政府必须执行", .after⟩
theorem rule_1082d7ebd9a5_24 (e : Evidence) :
    recordedInPhase check_1082d7ebd9a5_24 e = true ↔ e.sameCase = true ∧
    e.context check_1082d7ebd9a5_24.anchor = .yes ∧ e.occurrence check_1082d7ebd9a5_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1082d7ebd9a5_24.mode e = true :=
  timing_iff check_1082d7ebd9a5_24 e
example : tests check_1082d7ebd9a5_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第七条（节选）　从事建设工程经营活动的单位和个人，必须根据国家和自治区有关规定取得资质（资格）证书及营业执照后，方可从事建设工程经营活动。
指定事件之后的办理记录
-/
def check_6dcfe50c32d3_7 : Rule :=
  ⟨"从事建设工程经营活动的单位和个人，必须根据国家和自治区有关规定取得资质（资格）证书及营业执照", "方可从事建设工程经营活动", .after⟩
theorem rule_6dcfe50c32d3_7 (e : Evidence) :
    recordedInPhase check_6dcfe50c32d3_7 e = true ↔ e.sameCase = true ∧
    e.context check_6dcfe50c32d3_7.anchor = .yes ∧ e.occurrence check_6dcfe50c32d3_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6dcfe50c32d3_7.mode e = true :=
  timing_iff check_6dcfe50c32d3_7 e
example : tests check_6dcfe50c32d3_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十三条（节选）　发包方在建设工程发包及办理了质量监督和安全监督手续后，必须向负责办理报建手续的建设、工业、交通、水利等有关行政主管部门申请领取施工许可证。
指定事件之后的办理记录
-/
def check_6dcfe50c32d3_13 : Rule :=
  ⟨"发包方在建设工程发包及办理了质量监督和安全监督手续", "必须向负责办理报建手续的建设、工业、交通、水利等有关行政主管部门申请领取施工许可证", .after⟩
theorem rule_6dcfe50c32d3_13 (e : Evidence) :
    recordedInPhase check_6dcfe50c32d3_13 e = true ↔ e.sameCase = true ∧
    e.context check_6dcfe50c32d3_13.anchor = .yes ∧ e.occurrence check_6dcfe50c32d3_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6dcfe50c32d3_13.mode e = true :=
  timing_iff check_6dcfe50c32d3_13 e
example : tests check_6dcfe50c32d3_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十条（节选）　建设工程竣工后，发包方和承包方必须按照国家和自治区有关规定及合同约定，及时办理竣工结算。
指定事件之后的办理记录
-/
def check_6dcfe50c32d3_30 : Rule :=
  ⟨"建设工程竣工", "发包方和承包方必须按照国家和自治区有关规定及合同约定，及时办理竣工结算", .after⟩
theorem rule_6dcfe50c32d3_30 (e : Evidence) :
    recordedInPhase check_6dcfe50c32d3_30 e = true ↔ e.sameCase = true ∧
    e.context check_6dcfe50c32d3_30.anchor = .yes ∧ e.occurrence check_6dcfe50c32d3_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6dcfe50c32d3_30.mode e = true :=
  timing_iff check_6dcfe50c32d3_30 e
example : tests check_6dcfe50c32d3_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十五条（节选）　工程竣工验收后，施工单位应当在建筑物显著部位镶嵌永久性标志，注明工程名称、业主、勘察、设计、施工、监理单位名称和开工、竣工日期。
指定事件之后的办理记录
-/
def check_e8d6f1c2289c_25 : Rule :=
  ⟨"工程竣工验收", "施工单位应当在建筑物显著部位镶嵌永久性标志，注明工程名称、业主、勘察、设计、施工、监理单位名称和开工、竣工日期", .after⟩
theorem rule_e8d6f1c2289c_25 (e : Evidence) :
    recordedInPhase check_e8d6f1c2289c_25 e = true ↔ e.sameCase = true ∧
    e.context check_e8d6f1c2289c_25.anchor = .yes ∧ e.occurrence check_e8d6f1c2289c_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e8d6f1c2289c_25.mode e = true :=
  timing_iff check_e8d6f1c2289c_25 e
example : tests check_e8d6f1c2289c_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十一条（节选）　扶贫开发项目完成后，应当按照相关规定向实施单位申请验收，保证扶贫开发项目质量和效益。
指定事件之后的办理记录
-/
def check_cc06983fe49c_51 : Rule :=
  ⟨"扶贫开发项目完成", "应当按照相关规定向实施单位申请验收，保证扶贫开发项目质量和效益", .after⟩
theorem rule_cc06983fe49c_51 (e : Evidence) :
    recordedInPhase check_cc06983fe49c_51 e = true ↔ e.sameCase = true ∧
    e.context check_cc06983fe49c_51.anchor = .yes ∧ e.occurrence check_cc06983fe49c_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cc06983fe49c_51.mode e = true :=
  timing_iff check_cc06983fe49c_51 e
example : tests check_cc06983fe49c_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十二条（节选）　当事人必须凭技术合同登记机构出具的技术合同登记证明和经地方税务机关监制的普通发票、项目成本核算单，向原登记机构办理奖酬金审批手续后，方可提取奖酬金。
指定事件之后的办理记录
-/
def check_c787f8783220_32 : Rule :=
  ⟨"当事人必须凭技术合同登记机构出具的技术合同登记证明和经地方税务机关监制的普通发票、项目成本核算单，向原登记机构办理奖酬金审批手续", "方可提取奖酬金", .after⟩
theorem rule_c787f8783220_32 (e : Evidence) :
    recordedInPhase check_c787f8783220_32 e = true ↔ e.sameCase = true ∧
    e.context check_c787f8783220_32.anchor = .yes ∧ e.occurrence check_c787f8783220_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c787f8783220_32.mode e = true :=
  timing_iff check_c787f8783220_32 e
example : tests check_c787f8783220_32 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十条（节选）　在文物保护单位的建设控制地带内进行建设工程，工程设计方案在报城乡建设规划部门批准前，应当征得核定公布该文物保护单位人民政府的文物行政部门同意。
指定事件之前的办理记录
-/
def check_9a7551d8aa07_10 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行建设工程，工程设计方案在报城乡建设规划部门批准", "应当征得核定公布该文物保护单位人民政府的文物行政部门同意", .before⟩
theorem rule_9a7551d8aa07_10 (e : Evidence) :
    recordedInPhase check_9a7551d8aa07_10 e = true ↔ e.sameCase = true ∧
    e.context check_9a7551d8aa07_10.anchor = .yes ∧ e.occurrence check_9a7551d8aa07_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9a7551d8aa07_10.mode e = true :=
  timing_iff check_9a7551d8aa07_10 e
example : tests check_9a7551d8aa07_10 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十三条（节选）　投票结束后，所有投票箱应当立即加封并于当日集中到选举大会会场或者中心会场，当众开箱，由监票和计票人员公开核对、计算票数，作出记录，并由监票人签字。
指定事件之后的办理记录
-/
def check_94fa0fd9c1e6_23 : Rule :=
  ⟨"投票结束", "所有投票箱应当立即加封并于当日集中到选举大会会场或者中心会场，当众开箱，由监票和计票人员公开核对、计算票数，作出记录，并由监票人签字", .after⟩
theorem rule_94fa0fd9c1e6_23 (e : Evidence) :
    recordedInPhase check_94fa0fd9c1e6_23 e = true ↔ e.sameCase = true ∧
    e.context check_94fa0fd9c1e6_23.anchor = .yes ∧ e.occurrence check_94fa0fd9c1e6_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_94fa0fd9c1e6_23.mode e = true :=
  timing_iff check_94fa0fd9c1e6_23 e
example : tests check_94fa0fd9c1e6_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第七条（节选）　实行火葬和允许土葬地区的划定，由设区的市民政部门会同当地自然资源、住房城乡建设等有关主管部门提出意见，报设区的市人民政府同意后，经自治区民政部门审核，报自治区人民政府批准，并报国务院民政部门备案。
指定事件之后的办理记录
-/
def check_357a4e09601b_7 : Rule :=
  ⟨"实行火葬和允许土葬地区的划定，由设区的市民政部门会同当地自然资源、住房城乡建设等有关主管部门提出意见，报设区的市人民政府同意", "经自治区民政部门审核，报自治区人民政府批准，并报国务院民政部门备案", .after⟩
theorem rule_357a4e09601b_7 (e : Evidence) :
    recordedInPhase check_357a4e09601b_7 e = true ↔ e.sameCase = true ∧
    e.context check_357a4e09601b_7.anchor = .yes ∧ e.occurrence check_357a4e09601b_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_357a4e09601b_7.mode e = true :=
  timing_iff check_357a4e09601b_7 e
example : tests check_357a4e09601b_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十一条（节选）　既有建筑节能改造完成后，节能改造实施主体应当按照既有建筑节能改造设计方案组织验收。
指定事件之后的办理记录
-/
def check_bc71b5b9cbe7_21 : Rule :=
  ⟨"既有建筑节能改造完成", "节能改造实施主体应当按照既有建筑节能改造设计方案组织验收", .after⟩
theorem rule_bc71b5b9cbe7_21 (e : Evidence) :
    recordedInPhase check_bc71b5b9cbe7_21 e = true ↔ e.sameCase = true ∧
    e.context check_bc71b5b9cbe7_21.anchor = .yes ∧ e.occurrence check_bc71b5b9cbe7_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bc71b5b9cbe7_21.mode e = true :=
  timing_iff check_bc71b5b9cbe7_21 e
example : tests check_bc71b5b9cbe7_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十八条（节选）　项目法人在主体工程招标工作完成并与施工、监理单位签订合同后，应当向有质量监督管理权的人民政府水行政主管部门申请办理质量监督手续，并接受监督。
指定事件之后的办理记录
-/
def check_dcc5af0d7460_18 : Rule :=
  ⟨"项目法人在主体工程招标工作完成并与施工、监理单位签订合同", "应当向有质量监督管理权的人民政府水行政主管部门申请办理质量监督手续，并接受监督", .after⟩
theorem rule_dcc5af0d7460_18 (e : Evidence) :
    recordedInPhase check_dcc5af0d7460_18 e = true ↔ e.sameCase = true ∧
    e.context check_dcc5af0d7460_18.anchor = .yes ∧ e.occurrence check_dcc5af0d7460_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dcc5af0d7460_18.mode e = true :=
  timing_iff check_dcc5af0d7460_18 e
example : tests check_dcc5af0d7460_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十八条（节选）　在河道管理范围可采区内采砂、取土、淘金，须先经河道主管机关批准，并依照国家有关规定到有关部门办理手续后，按批准的范围和作业方式进行。
指定事件之后的办理记录
-/
def check_43bbf5a33ccd_28 : Rule :=
  ⟨"在河道管理范围可采区内采砂、取土、淘金，须先经河道主管机关批准，并依照国家有关规定到有关部门办理手续", "按批准的范围和作业方式进行", .after⟩
theorem rule_43bbf5a33ccd_28 (e : Evidence) :
    recordedInPhase check_43bbf5a33ccd_28 e = true ↔ e.sameCase = true ∧
    e.context check_43bbf5a33ccd_28.anchor = .yes ∧ e.occurrence check_43bbf5a33ccd_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_43bbf5a33ccd_28.mode e = true :=
  timing_iff check_43bbf5a33ccd_28 e
example : tests check_43bbf5a33ccd_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第九条（节选）　地方性法规、自治条例、单行条例、政府规章公布时或者公布后，制定机关和实施部门应当通过召开新闻发布会、分发解读资料等多种方式对法规、规章的主要内容和立法精神进行宣传、解读。
指定事件之后的办理记录
-/
def check_577d70d66d58_9 : Rule :=
  ⟨"地方性法规、自治条例、单行条例、政府规章公布时或者公布", "制定机关和实施部门应当通过召开新闻发布会、分发解读资料等多种方式对法规、规章的主要内容和立法精神进行宣传、解读", .after⟩
theorem rule_577d70d66d58_9 (e : Evidence) :
    recordedInPhase check_577d70d66d58_9 e = true ↔ e.sameCase = true ∧
    e.context check_577d70d66d58_9.anchor = .yes ∧ e.occurrence check_577d70d66d58_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_577d70d66d58_9.mode e = true :=
  timing_iff check_577d70d66d58_9 e
example : tests check_577d70d66d58_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第六条（节选）　自治区人民政府海洋行政主管部门应当会同有关部门和沿海设区的市人民政府，依据全国海洋主体功能区规划和全国海洋功能区划组织编制自治区海洋功能区划，经自治区人民政府审核同意后，报国务院批准。
指定事件之后的办理记录
-/
def check_ed6d36e39005_6 : Rule :=
  ⟨"自治区人民政府海洋行政主管部门应当会同有关部门和沿海设区的市人民政府，依据全国海洋主体功能区规划和全国海洋功能区划组织编制自治区海洋功能区划，经自治区人民政府审核同意", "报国务院批准", .after⟩
theorem rule_ed6d36e39005_6 (e : Evidence) :
    recordedInPhase check_ed6d36e39005_6 e = true ↔ e.sameCase = true ∧
    e.context check_ed6d36e39005_6.anchor = .yes ∧ e.occurrence check_ed6d36e39005_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ed6d36e39005_6.mode e = true :=
  timing_iff check_ed6d36e39005_6 e
example : tests check_ed6d36e39005_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十一条（节选）　海域使用权通过招标、拍卖、挂牌方式出让完成后，由海域所在地设区的市、县级人民政府海洋行政主管部门与中标人或者买受人签订海域使用权出让合同。
指定事件之后的办理记录
-/
def check_ed6d36e39005_21 : Rule :=
  ⟨"海域使用权通过招标、拍卖、挂牌方式出让完成", "由海域所在地设区的市、县级人民政府海洋行政主管部门与中标人或者买受人签订海域使用权出让合同", .after⟩
theorem rule_ed6d36e39005_21 (e : Evidence) :
    recordedInPhase check_ed6d36e39005_21 e = true ↔ e.sameCase = true ∧
    e.context check_ed6d36e39005_21.anchor = .yes ∧ e.occurrence check_ed6d36e39005_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ed6d36e39005_21.mode e = true :=
  timing_iff check_ed6d36e39005_21 e
example : tests check_ed6d36e39005_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十一条（节选）　海域使用权终止后，原海域使用权人应当拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物。
指定事件之后的办理记录
-/
def check_ed6d36e39005_31 : Rule :=
  ⟨"海域使用权终止", "原海域使用权人应当拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物", .after⟩
theorem rule_ed6d36e39005_31 (e : Evidence) :
    recordedInPhase check_ed6d36e39005_31 e = true ↔ e.sameCase = true ∧
    e.context check_ed6d36e39005_31.anchor = .yes ∧ e.occurrence check_ed6d36e39005_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ed6d36e39005_31.mode e = true :=
  timing_iff check_ed6d36e39005_31 e
example : tests check_ed6d36e39005_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十条（节选）　主要港口、重要港口以外的港口总体规划，由港口所在地港口行政管理部门组织编制，征求自治区交通运输行政主管部门意见后，由港口所在地设区的市、县人民政府批准并公布实施。
指定事件之后的办理记录
-/
def check_e68db408a5d3_10 : Rule :=
  ⟨"主要港口、重要港口以外的港口总体规划，由港口所在地港口行政管理部门组织编制，征求自治区交通运输行政主管部门意见", "由港口所在地设区的市、县人民政府批准并公布实施", .after⟩
theorem rule_e68db408a5d3_10 (e : Evidence) :
    recordedInPhase check_e68db408a5d3_10 e = true ↔ e.sameCase = true ∧
    e.context check_e68db408a5d3_10.anchor = .yes ∧ e.occurrence check_e68db408a5d3_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e68db408a5d3_10.mode e = true :=
  timing_iff check_e68db408a5d3_10 e
example : tests check_e68db408a5d3_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十一条（节选）　经征求自治区交通运输行政主管部门意见后，由管理该港口的人民政府批准并公布实施。
指定事件之后的办理记录
-/
def check_e68db408a5d3_11 : Rule :=
  ⟨"经征求自治区交通运输行政主管部门意见", "由管理该港口的人民政府批准并公布实施", .after⟩
theorem rule_e68db408a5d3_11 (e : Evidence) :
    recordedInPhase check_e68db408a5d3_11 e = true ↔ e.sameCase = true ∧
    e.context check_e68db408a5d3_11.anchor = .yes ∧ e.occurrence check_e68db408a5d3_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e68db408a5d3_11.mode e = true :=
  timing_iff check_e68db408a5d3_11 e
example : tests check_e68db408a5d3_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十六条（节选）　港口岸线使用人取得岸线使用许可后，应当及时开工建设港口设施。
指定事件之后的办理记录
-/
def check_e68db408a5d3_16 : Rule :=
  ⟨"港口岸线使用人取得岸线使用许可", "应当及时开工建设港口设施", .after⟩
theorem rule_e68db408a5d3_16 (e : Evidence) :
    recordedInPhase check_e68db408a5d3_16 e = true ↔ e.sameCase = true ∧
    e.context check_e68db408a5d3_16.anchor = .yes ∧ e.occurrence check_e68db408a5d3_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e68db408a5d3_16.mode e = true :=
  timing_iff check_e68db408a5d3_16 e
example : tests check_e68db408a5d3_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十三条（节选）　自治区重要湿地名录和保护范围的认定及其调整，由自治区人民政府林业主管部门会同环境保护、水利、农业、海洋、水产畜牧等有关主管部门提出意见，组织专家论证并向社会公示后，报自治区人民政府批准公布。
指定事件之后的办理记录
-/
def check_36065208b626_13 : Rule :=
  ⟨"自治区重要湿地名录和保护范围的认定及其调整，由自治区人民政府林业主管部门会同环境保护、水利、农业、海洋、水产畜牧等有关主管部门提出意见，组织专家论证并向社会公示", "报自治区人民政府批准公布", .after⟩
theorem rule_36065208b626_13 (e : Evidence) :
    recordedInPhase check_36065208b626_13 e = true ↔ e.sameCase = true ∧
    e.context check_36065208b626_13.anchor = .yes ∧ e.occurrence check_36065208b626_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_36065208b626_13.mode e = true :=
  timing_iff check_36065208b626_13 e
example : tests check_36065208b626_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十一条（节选）　自治区级湿地公园的建立，由湿地所在地设区的市或者县级人民政府组织有关主管部门编制湿地公园总体规划，并征求当地居民意见，组织专家论证和公示后，向自治区人民政府林业主管部门提出申请，经自治区人民政府林业主管部门会同有关主管部门进行调查论证，提出审核意见，报自治区人民政府批准。
指定事件之后的办理记录
-/
def check_36065208b626_21 : Rule :=
  ⟨"自治区级湿地公园的建立，由湿地所在地设区的市或者县级人民政府组织有关主管部门编制湿地公园总体规划，并征求当地居民意见，组织专家论证和公示", "向自治区人民政府林业主管部门提出申请，经自治区人民政府林业主管部门会同有关主管部门进行调查论证，提出审核意见，报自治区人民政府批准", .after⟩
theorem rule_36065208b626_21 (e : Evidence) :
    recordedInPhase check_36065208b626_21 e = true ↔ e.sameCase = true ∧
    e.context check_36065208b626_21.anchor = .yes ∧ e.occurrence check_36065208b626_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_36065208b626_21.mode e = true :=
  timing_iff check_36065208b626_21 e
example : tests check_36065208b626_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十条（节选）　开办卷烟纸、滤嘴棒、烟用丝束、烟草专用机械生产企业，必须依法取得烟草专卖生产企业许可证，经工商行政管理部门核准登记后，按照国务院烟草专卖行政主管部门的计划以及与烟草制品生产企业签订的订货合同组织生产。
指定事件之后的办理记录
-/
def check_4d61dcf6cbba_10 : Rule :=
  ⟨"开办卷烟纸、滤嘴棒、烟用丝束、烟草专用机械生产企业，必须依法取得烟草专卖生产企业许可证，经工商行政管理部门核准登记", "按照国务院烟草专卖行政主管部门的计划以及与烟草制品生产企业签订的订货合同组织生产", .after⟩
theorem rule_4d61dcf6cbba_10 (e : Evidence) :
    recordedInPhase check_4d61dcf6cbba_10 e = true ↔ e.sameCase = true ∧
    e.context check_4d61dcf6cbba_10.anchor = .yes ∧ e.occurrence check_4d61dcf6cbba_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4d61dcf6cbba_10.mode e = true :=
  timing_iff check_4d61dcf6cbba_10 e
example : tests check_4d61dcf6cbba_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十三条（节选）　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收。
指定事件之后的办理记录
-/
def check_b298f7706940_13 : Rule :=
  ⟨"燃气设施建设工程竣工", "建设单位应当依法组织竣工验收", .after⟩
theorem rule_b298f7706940_13 (e : Evidence) :
    recordedInPhase check_b298f7706940_13 e = true ↔ e.sameCase = true ∧
    e.context check_b298f7706940_13.anchor = .yes ∧ e.occurrence check_b298f7706940_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b298f7706940_13.mode e = true :=
  timing_iff check_b298f7706940_13 e
example : tests check_b298f7706940_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十九条（节选）　燃气管理部门根据设区的市、县（市）人民政府的授权与企业签订管道燃气特许经营协议后，应当将经营主体、区域、期限等协议主要内容向社会公开。
指定事件之后的办理记录
-/
def check_b298f7706940_19 : Rule :=
  ⟨"燃气管理部门根据设区的市、县（市）人民政府的授权与企业签订管道燃气特许经营协议", "应当将经营主体、区域、期限等协议主要内容向社会公开", .after⟩
theorem rule_b298f7706940_19 (e : Evidence) :
    recordedInPhase check_b298f7706940_19 e = true ↔ e.sameCase = true ∧
    e.context check_b298f7706940_19.anchor = .yes ∧ e.occurrence check_b298f7706940_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b298f7706940_19.mode e = true :=
  timing_iff check_b298f7706940_19 e
example : tests check_b298f7706940_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十三条（节选）　新建物业项目的建设单位在办理销售手续前，应当向物业所在地的县级人民政府住房城乡建设主管部门提出划分物业管理区域的书面申请。
指定事件之前的办理记录
-/
def check_d2c63f5fc350_13 : Rule :=
  ⟨"新建物业项目的建设单位在办理销售手续", "应当向物业所在地的县级人民政府住房城乡建设主管部门提出划分物业管理区域的书面申请", .before⟩
theorem rule_d2c63f5fc350_13 (e : Evidence) :
    recordedInPhase check_d2c63f5fc350_13 e = true ↔ e.sameCase = true ∧
    e.context check_d2c63f5fc350_13.anchor = .yes ∧ e.occurrence check_d2c63f5fc350_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2c63f5fc350_13.mode e = true :=
  timing_iff check_d2c63f5fc350_13 e
example : tests check_d2c63f5fc350_13 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十四条（节选）　物业管理区域划定或者调整后，县级人民政府住房城乡建设主管部门应当在相关物业管理区域内公告本条例第十三条第三款规定的内容。
指定事件之后的办理记录
-/
def check_d2c63f5fc350_14 : Rule :=
  ⟨"物业管理区域划定或者调整", "县级人民政府住房城乡建设主管部门应当在相关物业管理区域内公告本条例第十三条第三款规定的内容", .after⟩
theorem rule_d2c63f5fc350_14 (e : Evidence) :
    recordedInPhase check_d2c63f5fc350_14 e = true ↔ e.sameCase = true ∧
    e.context check_d2c63f5fc350_14.anchor = .yes ∧ e.occurrence check_d2c63f5fc350_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2c63f5fc350_14.mode e = true :=
  timing_iff check_d2c63f5fc350_14 e
example : tests check_d2c63f5fc350_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十八条（节选）　新建物业的首次业主大会会议筹备经费由建设单位承担，建设单位应当在办理首栋物业销售手续前，将筹备经费交至街道办事处或者乡镇人民政府设立的专用账户，供业主大会筹备组使用。
指定事件之前的办理记录
-/
def check_d2c63f5fc350_18 : Rule :=
  ⟨"新建物业的首次业主大会会议筹备经费由建设单位承担，建设单位应当在办理首栋物业销售手续", "将筹备经费交至街道办事处或者乡镇人民政府设立的专用账户，供业主大会筹备组使用", .before⟩
theorem rule_d2c63f5fc350_18 (e : Evidence) :
    recordedInPhase check_d2c63f5fc350_18 e = true ↔ e.sameCase = true ∧
    e.context check_d2c63f5fc350_18.anchor = .yes ∧ e.occurrence check_d2c63f5fc350_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2c63f5fc350_18.mode e = true :=
  timing_iff check_d2c63f5fc350_18 e
example : tests check_d2c63f5fc350_18 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十条（节选）　在满足本物业管理区域内业主的购买和承租需要并提前七日向业主公示后，可以临时按月将剩余车位、车库出租给本物业管理区域外的单位或者个人。
指定事件之后的办理记录
-/
def check_d2c63f5fc350_80 : Rule :=
  ⟨"在满足本物业管理区域内业主的购买和承租需要并提前七日向业主公示", "可以临时按月将剩余车位、车库出租给本物业管理区域外的单位或者个人", .after⟩
theorem rule_d2c63f5fc350_80 (e : Evidence) :
    recordedInPhase check_d2c63f5fc350_80 e = true ↔ e.sameCase = true ∧
    e.context check_d2c63f5fc350_80.anchor = .yes ∧ e.occurrence check_d2c63f5fc350_80.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2c63f5fc350_80.mode e = true :=
  timing_iff check_d2c63f5fc350_80 e
example : tests check_d2c63f5fc350_80 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十六条（节选）　业主大会成立前，物业专项维修资金由人民政府住房城乡建设主管部门代管。
指定事件之前的办理记录
-/
def check_d2c63f5fc350_86 : Rule :=
  ⟨"业主大会成立", "物业专项维修资金由人民政府住房城乡建设主管部门代管", .before⟩
theorem rule_d2c63f5fc350_86 (e : Evidence) :
    recordedInPhase check_d2c63f5fc350_86 e = true ↔ e.sameCase = true ∧
    e.context check_d2c63f5fc350_86.anchor = .yes ∧ e.occurrence check_d2c63f5fc350_86.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d2c63f5fc350_86.mode e = true :=
  timing_iff check_d2c63f5fc350_86 e
example : tests check_d2c63f5fc350_86 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十一条（节选）　采矿权申请人在提出采矿权申请前，应当持经批准的勘查报告或者地质资料，按照本条例第二十条规定的权限向地质矿产主管部门申请划定矿区范围。
指定事件之前的办理记录
-/
def check_965f39e06827_21 : Rule :=
  ⟨"采矿权申请人在提出采矿权申请", "应当持经批准的勘查报告或者地质资料，按照本条例第二十条规定的权限向地质矿产主管部门申请划定矿区范围", .before⟩
theorem rule_965f39e06827_21 (e : Evidence) :
    recordedInPhase check_965f39e06827_21 e = true ↔ e.sameCase = true ∧
    e.context check_965f39e06827_21.anchor = .yes ∧ e.occurrence check_965f39e06827_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_965f39e06827_21.mode e = true :=
  timing_iff check_965f39e06827_21 e
example : tests check_965f39e06827_21 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十二条（节选）　红色资源调查、认定、调整的具体办法，经自治区红色资源保护传承工作联席会议研究确定后，由自治区人民政府公布。
指定事件之后的办理记录
-/
def check_0e52eec342f2_12 : Rule :=
  ⟨"红色资源调查、认定、调整的具体办法，经自治区红色资源保护传承工作联席会议研究确定", "由自治区人民政府公布", .after⟩
theorem rule_0e52eec342f2_12 (e : Evidence) :
    recordedInPhase check_0e52eec342f2_12 e = true ↔ e.sameCase = true ∧
    e.context check_0e52eec342f2_12.anchor = .yes ∧ e.occurrence check_0e52eec342f2_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0e52eec342f2_12.mode e = true :=
  timing_iff check_0e52eec342f2_12 e
example : tests check_0e52eec342f2_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十五条（节选）　养护作业结束后，应当及时清除影响航道通航条件的作业标志及其他残留物，恢复正常通航。
指定事件之后的办理记录
-/
def check_d04208e346a6_15 : Rule :=
  ⟨"养护作业结束", "应当及时清除影响航道通航条件的作业标志及其他残留物，恢复正常通航", .after⟩
theorem rule_d04208e346a6_15 (e : Evidence) :
    recordedInPhase check_d04208e346a6_15 e = true ↔ e.sameCase = true ∧
    e.context check_d04208e346a6_15.anchor = .yes ∧ e.occurrence check_d04208e346a6_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d04208e346a6_15.mode e = true :=
  timing_iff check_d04208e346a6_15 e
example : tests check_d04208e346a6_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第九条（节选）　重建的邮政营业场所或者邮件处理场所在交付使用前，建设单位应当安排过渡性场所，保障邮政普遍服务的正常进行。
指定事件之前的办理记录
-/
def check_395b168e7eb3_9 : Rule :=
  ⟨"重建的邮政营业场所或者邮件处理场所在交付使用", "建设单位应当安排过渡性场所，保障邮政普遍服务的正常进行", .before⟩
theorem rule_395b168e7eb3_9 (e : Evidence) :
    recordedInPhase check_395b168e7eb3_9 e = true ↔ e.sameCase = true ∧
    e.context check_395b168e7eb3_9.anchor = .yes ∧ e.occurrence check_395b168e7eb3_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_395b168e7eb3_9.mode e = true :=
  timing_iff check_395b168e7eb3_9 e
example : tests check_395b168e7eb3_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十二条（节选）　铁路线路安全保护区划定并公告完成后，铁路沿线各级人民政府、有关单位和个人应当协助铁路建设单位或者铁路运输企业做好铁路线路安全保护区标桩的设立工作。
指定事件之后的办理记录
-/
def check_2defe9659d0d_22 : Rule :=
  ⟨"铁路线路安全保护区划定并公告完成", "铁路沿线各级人民政府、有关单位和个人应当协助铁路建设单位或者铁路运输企业做好铁路线路安全保护区标桩的设立工作", .after⟩
theorem rule_2defe9659d0d_22 (e : Evidence) :
    recordedInPhase check_2defe9659d0d_22 e = true ↔ e.sameCase = true ∧
    e.context check_2defe9659d0d_22.anchor = .yes ∧ e.occurrence check_2defe9659d0d_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2defe9659d0d_22.mode e = true :=
  timing_iff check_2defe9659d0d_22 e
example : tests check_2defe9659d0d_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十八条（节选）　城市规划区内市、县级风景名胜区的总体规划和详细规划、自治区级风景名胜区的详细规划，由风景名胜区行政主管部门会同城市规划行政主管部门审查后，报同级人民政府审批。
指定事件之后的办理记录
-/
def check_ad85c9b891b0_18 : Rule :=
  ⟨"城市规划区内市、县级风景名胜区的总体规划和详细规划、自治区级风景名胜区的详细规划，由风景名胜区行政主管部门会同城市规划行政主管部门审查", "报同级人民政府审批", .after⟩
theorem rule_ad85c9b891b0_18 (e : Evidence) :
    recordedInPhase check_ad85c9b891b0_18 e = true ↔ e.sameCase = true ∧
    e.context check_ad85c9b891b0_18.anchor = .yes ∧ e.occurrence check_ad85c9b891b0_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ad85c9b891b0_18.mode e = true :=
  timing_iff check_ad85c9b891b0_18 e
example : tests check_ad85c9b891b0_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十五条（节选）　工程竣工后，应当及时清理施工场地，恢复植被和环境原貌。
指定事件之后的办理记录
-/
def check_ad85c9b891b0_25 : Rule :=
  ⟨"工程竣工", "应当及时清理施工场地，恢复植被和环境原貌", .after⟩
theorem rule_ad85c9b891b0_25 (e : Evidence) :
    recordedInPhase check_ad85c9b891b0_25 e = true ↔ e.sameCase = true ∧
    e.context check_ad85c9b891b0_25.anchor = .yes ∧ e.occurrence check_ad85c9b891b0_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ad85c9b891b0_25.mode e = true :=
  timing_iff check_ad85c9b891b0_25 e
example : tests check_ad85c9b891b0_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第七条（节选）　自治区高新区的设立，由所在地的市人民政府提出申请，经自治区科学技术行政部门会同自治区发展改革、住房城乡建设、自然资源、生态环境、财政、工业和信息化等部门审核后，报自治区人民政府批准。
指定事件之后的办理记录
-/
def check_11b5f0992d8d_7 : Rule :=
  ⟨"自治区高新区的设立，由所在地的市人民政府提出申请，经自治区科学技术行政部门会同自治区发展改革、住房城乡建设、自然资源、生态环境、财政、工业和信息化等部门审核", "报自治区人民政府批准", .after⟩
theorem rule_11b5f0992d8d_7 (e : Evidence) :
    recordedInPhase check_11b5f0992d8d_7 e = true ↔ e.sameCase = true ∧
    e.context check_11b5f0992d8d_7.anchor = .yes ∧ e.occurrence check_11b5f0992d8d_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_11b5f0992d8d_7.mode e = true :=
  timing_iff check_11b5f0992d8d_7 e
example : tests check_11b5f0992d8d_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十一条（节选）　高速公路车辆通行费收费标准，应当按照有关法律、行政法规规定的程序，根据高速公路的技术等级、投资总额、当地物价指数、偿还贷款或者有偿集资款的期限和收回投资的期限，以及交通量、建设质量等因素计算确定，由自治区人民政府交通运输主管部门会同发展改革、财政部门审核后，报自治区人民政府批准。
指定事件之后的办理记录
-/
def check_a940fc36abe8_21 : Rule :=
  ⟨"高速公路车辆通行费收费标准，应当按照有关法律、行政法规规定的程序，根据高速公路的技术等级、投资总额、当地物价指数、偿还贷款或者有偿集资款的期限和收回投资的期限，以及交通量、建设质量等因素计算确定，由自治区人民政府交通运输主管部门会同发展改革、财政部门审核", "报自治区人民政府批准", .after⟩
theorem rule_a940fc36abe8_21 (e : Evidence) :
    recordedInPhase check_a940fc36abe8_21 e = true ↔ e.sameCase = true ∧
    e.context check_a940fc36abe8_21.anchor = .yes ∧ e.occurrence check_a940fc36abe8_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a940fc36abe8_21.mode e = true :=
  timing_iff check_a940fc36abe8_21 e
example : tests check_a940fc36abe8_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
