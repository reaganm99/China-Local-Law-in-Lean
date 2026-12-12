import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第六十条（节选）　省、片区所在地州（市）人民政府和省自贸试验区工作机构可以根据实际情况和需要，制定配套办法或者具体措施。
可选组织及规划
-/
def check_91637a509686_60 : Rule := ⟨"省、片区所在地州（市）人民政府和省自贸试验区工作机构", none, some "根据实际情况和需要", .organization, "制定", "配套办法或者具体措施"⟩
theorem rule_91637a509686_60 (e : Evidence) (c : Claim) :
    review check_91637a509686_60 e c = .supported ↔ supported check_91637a509686_60 e c :=
  supported_iff check_91637a509686_60 e c
example : tests check_91637a509686_60 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第七条（节选）　省人民政府设立云南省专利奖，州（市）、县（市、区）人民政府可以根据需要设立专利奖，
可选组织及规划
-/
def check_8db0bf5a8a17_7 : Rule := ⟨"省人民政府设立云南省专利奖，州（市）、县（市、区）人民政府", none, some "根据需要", .organization, "设立", "专利奖"⟩
theorem rule_8db0bf5a8a17_7 (e : Evidence) (c : Claim) :
    review check_8db0bf5a8a17_7 e c = .supported ↔ supported check_8db0bf5a8a17_7 e c :=
  supported_iff check_8db0bf5a8a17_7 e c
example : tests check_8db0bf5a8a17_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十二条（节选）　私营企业可以申请外贸进出口权，
可选申请及提议
-/
def check_0ba4a75d5e8c_12 : Rule := ⟨"私营企业", none, none, .request, "申请", "外贸进出口权"⟩
theorem rule_0ba4a75d5e8c_12 (e : Evidence) (c : Claim) :
    review check_0ba4a75d5e8c_12 e c = .supported ↔ supported check_0ba4a75d5e8c_12 e c :=
  supported_iff check_0ba4a75d5e8c_12 e c
example : tests check_0ba4a75d5e8c_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第十条（节选）　根据需要，有关部门负责人可以列席会议。
可选议事与提交程序
-/
def check_d5ca48b12460_10 : Rule := ⟨"根据需要，有关部门负责人", some "根据需要", none, .convene, "列席", "会议"⟩
theorem rule_d5ca48b12460_10 (e : Evidence) (c : Claim) :
    review check_d5ca48b12460_10 e c = .supported ↔ supported check_d5ca48b12460_10 e c :=
  supported_iff check_d5ca48b12460_10 e c
example : tests check_d5ca48b12460_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第八条（节选）　有条件的可以同时提供电子文本。
可选办理方式
-/
def check_e9109e2158a0_8 : Rule := ⟨"有条件的", none, some "同时", .method, "提供", "电子文本"⟩
theorem rule_e9109e2158a0_8 (e : Evidence) (c : Claim) :
    review check_e9109e2158a0_8 e c = .supported ↔ supported check_e9109e2158a0_8 e c :=
  supported_iff check_e9109e2158a0_8 e c
example : tests check_e9109e2158a0_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十三条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定。
可选决策程序
-/
def check_97c3cc85b930_13 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定"⟩
theorem rule_97c3cc85b930_13 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_13 e c = .supported ↔ supported check_97c3cc85b930_13 e c :=
  supported_iff check_97c3cc85b930_13 e c
example : tests check_97c3cc85b930_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十二条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_97c3cc85b930_22 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_97c3cc85b930_22 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_22 e c = .supported ↔ supported check_97c3cc85b930_22 e c :=
  supported_iff check_97c3cc85b930_22 e c
example : tests check_97c3cc85b930_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十九条（节选）　地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据省人民代表大会代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_97c3cc85b930_29 : Rule := ⟨"地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据省人民代表大会代表的意见进一步审议"⟩
theorem rule_97c3cc85b930_29 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_29 e c = .supported ↔ supported check_97c3cc85b930_29 e c :=
  supported_iff check_97c3cc85b930_29 e c
example : tests check_97c3cc85b930_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十二条（节选）　有关委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_97c3cc85b930_32 : Rule := ⟨"有关委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_97c3cc85b930_32 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_32 e c = .supported ↔ supported check_97c3cc85b930_32 e c :=
  supported_iff check_97c3cc85b930_32 e c
example : tests check_97c3cc85b930_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十四条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_97c3cc85b930_34 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_97c3cc85b930_34 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_34 e c = .supported ↔ supported check_97c3cc85b930_34 e c :=
  supported_iff check_97c3cc85b930_34 e c
example : tests check_97c3cc85b930_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十条（节选）　省人大常委会在实施经济工作监督过程中，对需要进行专项审计的重大经济问题，可以要求省人民政府组织审计机关进行审计，
可选申请及提议
-/
def check_45e8c844b237_20 : Rule := ⟨"省人大常委会在实施经济工作监督过程中，对需要进行专项审计的重大经济问题，", none, none, .request, "要求", "省人民政府组织审计机关进行审计"⟩
theorem rule_45e8c844b237_20 (e : Evidence) (c : Claim) :
    review check_45e8c844b237_20 e c = .supported ↔ supported check_45e8c844b237_20 e c :=
  supported_iff check_45e8c844b237_20 e c
example : tests check_45e8c844b237_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十四条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_3160e2171dd0_14 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_3160e2171dd0_14 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_14 e c = .supported ↔ supported check_3160e2171dd0_14 e c :=
  supported_iff check_3160e2171dd0_14 e c
example : tests check_3160e2171dd0_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十六条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，可以采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
可选办理方式
-/
def check_3160e2171dd0_16 : Rule := ⟨"常务委员会会议运用现代信息技术，推进会议文件资料电子化，", none, none, .method, "采用", "网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_3160e2171dd0_16 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_16 e c = .supported ↔ supported check_3160e2171dd0_16 e c :=
  supported_iff check_3160e2171dd0_16 e c
example : tests check_3160e2171dd0_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十一条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_3160e2171dd0_21 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_3160e2171dd0_21 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_21 e c = .supported ↔ supported check_3160e2171dd0_21 e c :=
  supported_iff check_3160e2171dd0_21 e c
example : tests check_3160e2171dd0_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十条（节选）　主任会议可以决定将报告交有关的专门委员会审议或者审查，
可选决策程序
-/
def check_3160e2171dd0_30 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将报告交有关的专门委员会审议或者审查"⟩
theorem rule_3160e2171dd0_30 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_30 e c = .supported ↔ supported check_3160e2171dd0_30 e c :=
  supported_iff check_3160e2171dd0_30 e c
example : tests check_3160e2171dd0_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十一条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_3160e2171dd0_31 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关法规问题或者重大问题的决定的议案"⟩
theorem rule_3160e2171dd0_31 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_31 e c = .supported ↔ supported check_3160e2171dd0_31 e c :=
  supported_iff check_3160e2171dd0_31 e c
example : tests check_3160e2171dd0_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十一条（节选）　事先提出要求，经会议主持人同意的，可以延长发言时间。
可选决策程序
-/
def check_3160e2171dd0_41 : Rule := ⟨"事先提出要求，经会议主持人同意的，", some "经会议主持人同意的", none, .decision, "延长", "发言时间"⟩
theorem rule_3160e2171dd0_41 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_41 e c = .supported ↔ supported check_3160e2171dd0_41 e c :=
  supported_iff check_3160e2171dd0_41 e c
example : tests check_3160e2171dd0_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十九条（节选）　主席团认为必要时，可以召开大会全体会议进行大会发言，
可选议事与提交程序
-/
def check_b8a7c30951b7_19 : Rule := ⟨"主席团认为必要时，", none, none, .convene, "召开", "大会全体会议进行大会发言"⟩
theorem rule_b8a7c30951b7_19 (e : Evidence) (c : Claim) :
    review check_b8a7c30951b7_19 e c = .supported ↔ supported check_b8a7c30951b7_19 e c :=
  supported_iff check_b8a7c30951b7_19 e c
example : tests check_b8a7c30951b7_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十条（节选）　主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_b8a7c30951b7_20 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_b8a7c30951b7_20 (e : Evidence) (c : Claim) :
    review check_b8a7c30951b7_20 e c = .supported ↔ supported check_b8a7c30951b7_20 e c :=
  supported_iff check_b8a7c30951b7_20 e c
example : tests check_b8a7c30951b7_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十二条（节选）　省人民代表大会会议期间，根据代表的要求，大会秘书处可以安排有关机关负责人到会向代表说明情况，
可选组织及规划
-/
def check_b8a7c30951b7_22 : Rule := ⟨"省人民代表大会会议期间，根据代表的要求，大会秘书处", none, none, .organization, "安排", "有关机关负责人到会向代表说明情况"⟩
theorem rule_b8a7c30951b7_22 (e : Evidence) (c : Claim) :
    review check_b8a7c30951b7_22 e c = .supported ↔ supported check_b8a7c30951b7_22 e c :=
  supported_iff check_b8a7c30951b7_22 e c
example : tests check_b8a7c30951b7_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第九条（节选）　不足25人的可以单独建立工会委员会，
可选组织及规划
-/
def check_7f8c9d6542a0_9 : Rule := ⟨"不足25人的", none, some "单独", .organization, "建立", "工会委员会"⟩
theorem rule_7f8c9d6542a0_9 (e : Evidence) (c : Claim) :
    review check_7f8c9d6542a0_9 e c = .supported ↔ supported check_7f8c9d6542a0_9 e c :=
  supported_iff check_7f8c9d6542a0_9 e c
example : tests check_7f8c9d6542a0_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十六条（节选）　工资专项集体合同履行过程中发生争议，当事人协商解决不成的，可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_0cffaca70271_36 : Rule := ⟨"工资专项集体合同履行过程中发生争议，当事人协商解决不成的，", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_0cffaca70271_36 (e : Evidence) (c : Claim) :
    review check_0cffaca70271_36 e c = .supported ↔ supported check_0cffaca70271_36 e c :=
  supported_iff check_0cffaca70271_36 e c
example : tests check_0cffaca70271_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第十二条（节选）　体育设施管理单位在保证体育活动的前提下，可以利用体育设施开展有益于社会的其他活动，
可选办理方式
-/
def check_700b1c6fe47b_12 : Rule := ⟨"体育设施管理单位在保证体育活动的前提下，", none, none, .method, "利用", "体育设施开展有益于社会的其他活动"⟩
theorem rule_700b1c6fe47b_12 (e : Evidence) (c : Claim) :
    review check_700b1c6fe47b_12 e c = .supported ↔ supported check_700b1c6fe47b_12 e c :=
  supported_iff check_700b1c6fe47b_12 e c
example : tests check_700b1c6fe47b_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第九条（节选）　障碍物产权人对排除障碍物行为有异议的，可以申请电力行政主管部门处理，
可选申请及提议
-/
def check_84dfb87b5f1a_9 : Rule := ⟨"障碍物产权人对排除障碍物行为有异议的，", none, none, .request, "申请", "电力行政主管部门处理"⟩
theorem rule_84dfb87b5f1a_9 (e : Evidence) (c : Claim) :
    review check_84dfb87b5f1a_9 e c = .supported ↔ supported check_84dfb87b5f1a_9 e c :=
  supported_iff check_84dfb87b5f1a_9 e c
example : tests check_84dfb87b5f1a_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十六条（节选）　供用电事故损害赔偿纠纷，当事人可以协商解决，
可选办理方式
-/
def check_84dfb87b5f1a_36 : Rule := ⟨"供用电事故损害赔偿纠纷，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_84dfb87b5f1a_36 (e : Evidence) (c : Claim) :
    review check_84dfb87b5f1a_36 e c = .supported ↔ supported check_84dfb87b5f1a_36 e c :=
  supported_iff check_84dfb87b5f1a_36 e c
example : tests check_84dfb87b5f1a_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第九条（节选）　有条件的乡（镇）、街道可以建设集演出、会议、展览、电影放映等功能为一体的公共文化设施；
可选组织及规划
-/
def check_e2cb45fe740c_9 : Rule := ⟨"有条件的乡（镇）、街道", none, none, .organization, "建设", "集演出、会议、展览、电影放映等功能为一体的公共文化设施"⟩
theorem rule_e2cb45fe740c_9 (e : Evidence) (c : Claim) :
    review check_e2cb45fe740c_9 e c = .supported ↔ supported check_e2cb45fe740c_9 e c :=
  supported_iff check_e2cb45fe740c_9 e c
example : tests check_e2cb45fe740c_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十条（节选）　交工、竣工验收根据有关规定和实际情况可以合并进行。
可选办理方式
-/
def check_d68e3d3cfcfe_20 : Rule := ⟨"交工、竣工验收根据有关规定和实际情况", none, none, .method, "合并", "进行"⟩
theorem rule_d68e3d3cfcfe_20 (e : Evidence) (c : Claim) :
    review check_d68e3d3cfcfe_20 e c = .supported ↔ supported check_d68e3d3cfcfe_20 e c :=
  supported_iff check_d68e3d3cfcfe_20 e c
example : tests check_d68e3d3cfcfe_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十五条（节选）　县（市、区）人民政府交通运输主管部门负责本行政区域内农村公路的路政管理工作，可以聘任农村公路协管员，
可选办理方式
-/
def check_d68e3d3cfcfe_35 : Rule := ⟨"县（市、区）人民政府交通运输主管部门负责本行政区域内农村公路的路政管理工作，", none, none, .method, "聘任", "农村公路协管员"⟩
theorem rule_d68e3d3cfcfe_35 (e : Evidence) (c : Claim) :
    review check_d68e3d3cfcfe_35 e c = .supported ↔ supported check_d68e3d3cfcfe_35 e c :=
  supported_iff check_d68e3d3cfcfe_35 e c
example : tests check_d68e3d3cfcfe_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十九条（节选）　根据案件需要，调解人可以建议医患双方进行医疗事故或者医疗损害鉴定。
可选申请及提议
-/
def check_eb51bd8a8dac_39 : Rule := ⟨"根据案件需要，调解人", none, none, .request, "建议", "医患双方进行医疗事故或者医疗损害鉴定"⟩
theorem rule_eb51bd8a8dac_39 (e : Evidence) (c : Claim) :
    review check_eb51bd8a8dac_39 e c = .supported ↔ supported check_eb51bd8a8dac_39 e c :=
  supported_iff check_eb51bd8a8dac_39 e c
example : tests check_eb51bd8a8dac_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十二条（节选）　选举工作中，可以同时使用汉语言文字和当地通用的民族语言文字。
可选办理方式
-/
def check_dbd3652ddcc7_22 : Rule := ⟨"选举工作中，", none, some "同时", .method, "使用", "汉语言文字和当地通用的民族语言文字"⟩
theorem rule_dbd3652ddcc7_22 (e : Evidence) (c : Claim) :
    review check_dbd3652ddcc7_22 e c = .supported ↔ supported check_dbd3652ddcc7_22 e c :=
  supported_iff check_dbd3652ddcc7_22 e c
example : tests check_dbd3652ddcc7_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十七条（节选）　罢免代表可以召开原选区选民大会，
可选议事与提交程序
-/
def check_dbd3652ddcc7_57 : Rule := ⟨"罢免代表", none, none, .convene, "召开", "原选区选民大会"⟩
theorem rule_dbd3652ddcc7_57 (e : Evidence) (c : Claim) :
    review check_dbd3652ddcc7_57 e c = .supported ↔ supported check_dbd3652ddcc7_57 e c :=
  supported_iff check_dbd3652ddcc7_57 e c
example : tests check_dbd3652ddcc7_57 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十六条（节选）　补选县乡两级人大代表，采用无记名投票的方式进行，可以实行差额选举，
可选办理方式
-/
def check_dbd3652ddcc7_66 : Rule := ⟨"补选县乡两级人大代表，采用无记名投票的方式进行，", none, none, .method, "实行", "差额选举"⟩
theorem rule_dbd3652ddcc7_66 (e : Evidence) (c : Claim) :
    review check_dbd3652ddcc7_66 e c = .supported ↔ supported check_dbd3652ddcc7_66 e c :=
  supported_iff check_dbd3652ddcc7_66 e c
example : tests check_dbd3652ddcc7_66 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第八条（节选）　人大街道工委每季度至少召开一次会议，根据工作需要可以临时召开会议。
可选议事与提交程序
-/
def check_e59ace26e153_8 : Rule := ⟨"人大街道工委每季度至少召开一次会议，根据工作需要", some "根据工作需要", some "临时", .convene, "召开", "会议"⟩
theorem rule_e59ace26e153_8 (e : Evidence) (c : Claim) :
    review check_e59ace26e153_8 e c = .supported ↔ supported check_e59ace26e153_8 e c :=
  supported_iff check_e59ace26e153_8 e c
example : tests check_e59ace26e153_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十九条（节选）　县级以上地方各级人大常委会可以组织代表对承办单位办理代表建议、批评和意见情况进行视察，
可选组织及规划
-/
def check_e934690c6559_29 : Rule := ⟨"县级以上地方各级人大常委会", none, none, .organization, "组织", "代表对承办单位办理代表建议、批评和意见情况进行视察"⟩
theorem rule_e934690c6559_29 (e : Evidence) (c : Claim) :
    review check_e934690c6559_29 e c = .supported ↔ supported check_e934690c6559_29 e c :=
  supported_iff check_e934690c6559_29 e c
example : tests check_e934690c6559_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十条（节选）　对涉及重大案件或者特别复杂、疑难、特殊技术问题的鉴定事项，根据办案机关的委托，司法鉴定协会可以组织有关专家进行论证，
可选组织及规划
-/
def check_1e78d0a27883_30 : Rule := ⟨"对涉及重大案件或者特别复杂、疑难、特殊技术问题的鉴定事项，根据办案机关的委托，司法鉴定协会", none, none, .organization, "组织", "有关专家进行论证"⟩
theorem rule_1e78d0a27883_30 (e : Evidence) (c : Claim) :
    review check_1e78d0a27883_30 e c = .supported ↔ supported check_1e78d0a27883_30 e c :=
  supported_iff check_1e78d0a27883_30 e c
example : tests check_1e78d0a27883_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十七条（节选）　经审查并沟通，不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_82e591382a37_37 : Rule := ⟨"经审查并沟通，不能取得一致意见的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_82e591382a37_37 (e : Evidence) (c : Claim) :
    review check_82e591382a37_37 e c = .supported ↔ supported check_82e591382a37_37 e c :=
  supported_iff check_82e591382a37_37 e c
example : tests check_82e591382a37_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十二条（节选）　招收少数民族学生为主的学校（班级）和其他教育机构，可以使用汉语和少数民族语言文字进行双语教学。
可选办理方式
-/
def check_9425964b76fa_12 : Rule := ⟨"招收少数民族学生为主的学校（班级）和其他教育机构，", none, none, .method, "使用", "汉语和少数民族语言文字进行双语教学"⟩
theorem rule_9425964b76fa_12 (e : Evidence) (c : Claim) :
    review check_9425964b76fa_12 e c = .supported ↔ supported check_9425964b76fa_12 e c :=
  supported_iff check_9425964b76fa_12 e c
example : tests check_9425964b76fa_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十四条（节选）　地方志成果可以按照有关规定参加社会科学类成果等的评奖。
可选议事与提交程序
-/
def check_d100e2576239_24 : Rule := ⟨"地方志成果", none, some "按照有关规定", .convene, "参加", "社会科学类成果等的评奖"⟩
theorem rule_d100e2576239_24 (e : Evidence) (c : Claim) :
    review check_d100e2576239_24 e c = .supported ↔ supported check_d100e2576239_24 e c :=
  supported_iff check_d100e2576239_24 e c
example : tests check_d100e2576239_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十五条（节选）　县级以上人民政府对特别重大的自然灾害，具有独立存史价值的重大事件和活动，以及独特的地域文化和历史风物，可以决定编纂地方专题志书。
可选决策程序
-/
def check_d100e2576239_25 : Rule := ⟨"县级以上人民政府对特别重大的自然灾害，具有独立存史价值的重大事件和活动，以及独特的地域文化和历史风物，", none, none, .decision, "决定", "编纂地方专题志书"⟩
theorem rule_d100e2576239_25 (e : Evidence) (c : Claim) :
    review check_d100e2576239_25 e c = .supported ↔ supported check_d100e2576239_25 e c :=
  supported_iff check_d100e2576239_25 e c
example : tests check_d100e2576239_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第六条（节选）　失业保险基金实行州（市）统筹（以下称统筹地），省人民政府可以根据经济社会发展的实际情况决定实行省级统筹。
可选决策程序
-/
def check_5613db692789_6 : Rule := ⟨"失业保险基金实行州（市）统筹（以下称统筹地），省人民政府", none, some "根据经济社会发展的实际情况", .decision, "决定", "实行省级统筹"⟩
theorem rule_5613db692789_6 (e : Evidence) (c : Claim) :
    review check_5613db692789_6 e c = .supported ↔ supported check_5613db692789_6 e c :=
  supported_iff check_5613db692789_6 e c
example : tests check_5613db692789_6 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二十六条（节选）　失业人员在领取失业保险金期间办理工商营业执照自谋职业，经失业保险机构调查确认开业已满3个月且又参加失业保险的，可以给予创业补助。
可选办理方式
-/
def check_5613db692789_26 : Rule := ⟨"失业人员在领取失业保险金期间办理工商营业执照自谋职业，经失业保险机构调查确认开业已满3个月且又参加失业保险的，", none, none, .method, "给予", "创业补助"⟩
theorem rule_5613db692789_26 (e : Evidence) (c : Claim) :
    review check_5613db692789_26 e c = .supported ↔ supported check_5613db692789_26 e c :=
  supported_iff check_5613db692789_26 e c
example : tests check_5613db692789_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三十八条（节选）　在学前教育教师专业技术职称评聘系列中可以设立正高级职称。
可选组织及规划
-/
def check_f8a63c1ff232_38 : Rule := ⟨"在学前教育教师专业技术职称评聘系列中", none, none, .organization, "设立", "正高级职称"⟩
theorem rule_f8a63c1ff232_38 (e : Evidence) (c : Claim) :
    review check_f8a63c1ff232_38 e c = .supported ↔ supported check_f8a63c1ff232_38 e c :=
  supported_iff check_f8a63c1ff232_38 e c
example : tests check_f8a63c1ff232_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十三条（节选）　发生生产安全事故后，有关人民政府认为有必要的，可以设立应急救援现场指挥部。
可选组织及规划
-/
def check_2f23ad7f1a9c_53 : Rule := ⟨"发生生产安全事故后，有关人民政府认为有必要的，", none, none, .organization, "设立", "应急救援现场指挥部"⟩
theorem rule_2f23ad7f1a9c_53 (e : Evidence) (c : Claim) :
    review check_2f23ad7f1a9c_53 e c = .supported ↔ supported check_2f23ad7f1a9c_53 e c :=
  supported_iff check_2f23ad7f1a9c_53 e c
example : tests check_2f23ad7f1a9c_53 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十一条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人大代表对有关工作开展视察或者专题调查研究。
可选组织及规划
-/
def check_3bc990566fe4_11 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人大代表对有关工作开展视察或者专题调查研究"⟩
theorem rule_3bc990566fe4_11 (e : Evidence) (c : Claim) :
    review check_3bc990566fe4_11 e c = .supported ↔ supported check_3bc990566fe4_11 e c :=
  supported_iff check_3bc990566fe4_11 e c
example : tests check_3bc990566fe4_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十九条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_3bc990566fe4_19 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_3bc990566fe4_19 (e : Evidence) (c : Claim) :
    review check_3bc990566fe4_19 e c = .supported ↔ supported check_3bc990566fe4_19 e c :=
  supported_iff check_3bc990566fe4_19 e c
example : tests check_3bc990566fe4_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十六条（节选）　执法检查可以采取听取汇报、询问、召开座谈会、个别走访、抽查、实地检查、第三方评估、问卷调查、设立电话或者电子信箱，
可选办理方式
-/
def check_3bc990566fe4_36 : Rule := ⟨"执法检查", none, none, .method, "采取", "听取汇报、询问、召开座谈会、个别走访、抽查、实地检查、第三方评估、问卷调查、设立电话或者电子信箱"⟩
theorem rule_3bc990566fe4_36 (e : Evidence) (c : Claim) :
    review check_3bc990566fe4_36 e c = .supported ↔ supported check_3bc990566fe4_36 e c :=
  supported_iff check_3bc990566fe4_36 e c
example : tests check_3bc990566fe4_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十条（节选）　必要时，常务委员会可以组织跟踪检查，
可选组织及规划
-/
def check_3bc990566fe4_40 : Rule := ⟨"必要时，常务委员会", some "必要时", none, .organization, "组织", "跟踪检查"⟩
theorem rule_3bc990566fe4_40 (e : Evidence) (c : Claim) :
    review check_3bc990566fe4_40 e c = .supported ↔ supported check_3bc990566fe4_40 e c :=
  supported_iff check_3bc990566fe4_40 e c
example : tests check_3bc990566fe4_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十七条（节选）　常务委员会可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_3bc990566fe4_47 : Rule := ⟨"常务委员会", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_3bc990566fe4_47 (e : Evidence) (c : Claim) :
    review check_3bc990566fe4_47 e c = .supported ↔ supported check_3bc990566fe4_47 e c :=
  supported_iff check_3bc990566fe4_47 e c
example : tests check_3bc990566fe4_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十一条（节选）　各级妇女联合会依照法律规定可以推荐本级和上一级人民代表大会妇女代表候选人。
可选申请及提议
-/
def check_8db231baf677_11 : Rule := ⟨"各级妇女联合会依照法律规定", none, none, .request, "推荐", "本级和上一级人民代表大会妇女代表候选人"⟩
theorem rule_8db231baf677_11 (e : Evidence) (c : Claim) :
    review check_8db231baf677_11 e c = .supported ↔ supported check_8db231baf677_11 e c :=
  supported_iff check_8db231baf677_11 e c
example : tests check_8db231baf677_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十九条（节选）　工会推进工人文化宫、工人疗休养院、职工服务中心等职工服务阵地建设，可以通过联合运作、孵化培育、委托服务、入驻运营等方式整合资源，
可选办理方式
-/
def check_422f3b11db0d_19 : Rule := ⟨"工会推进工人文化宫、工人疗休养院、职工服务中心等职工服务阵地建设，", none, none, .method, "通过", "联合运作、孵化培育、委托服务、入驻运营等方式整合资源"⟩
theorem rule_422f3b11db0d_19 (e : Evidence) (c : Claim) :
    review check_422f3b11db0d_19 e c = .supported ↔ supported check_422f3b11db0d_19 e c :=
  supported_iff check_422f3b11db0d_19 e c
example : tests check_422f3b11db0d_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十四条（节选）　归侨、侨眷及其依法成立的社会团体经批准利用侨资在省内兴办的企业、事业，经所在地县级以上人民政府侨务部门确认，可以享受国家和省规定的华侨投资待遇。
可选办理方式
-/
def check_e50a3e8d0d6a_14 : Rule := ⟨"归侨、侨眷及其依法成立的社会团体经批准利用侨资在省内兴办的企业、事业，经所在地县级以上人民政府侨务部门确认，", none, none, .method, "享受", "国家和省规定的华侨投资待遇"⟩
theorem rule_e50a3e8d0d6a_14 (e : Evidence) (c : Claim) :
    review check_e50a3e8d0d6a_14 e c = .supported ↔ supported check_e50a3e8d0d6a_14 e c :=
  supported_iff check_e50a3e8d0d6a_14 e c
example : tests check_e50a3e8d0d6a_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十九条（节选）　高等学校和中等专业学校毕业的归侨学生、归侨子女、华侨在国内的子女，其父母一方长期在边疆工作的，可以要求到内地城镇择业，
可选申请及提议
-/
def check_e50a3e8d0d6a_19 : Rule := ⟨"高等学校和中等专业学校毕业的归侨学生、归侨子女、华侨在国内的子女，其父母一方长期在边疆工作的，", none, none, .request, "要求", "到内地城镇择业"⟩
theorem rule_e50a3e8d0d6a_19 (e : Evidence) (c : Claim) :
    review check_e50a3e8d0d6a_19 e c = .supported ↔ supported check_e50a3e8d0d6a_19 e c :=
  supported_iff check_e50a3e8d0d6a_19 e c
example : tests check_e50a3e8d0d6a_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十四条（节选）　从事特殊教育工作的教师，可以按不低于本人工资百分之二十五的标准享受特教津贴；
可选办理方式
-/
def check_de55a09ceed6_14 : Rule := ⟨"从事特殊教育工作的教师，", none, some "按不低于本人工资百分之二十五的标准", .method, "享受", "特教津贴"⟩
theorem rule_de55a09ceed6_14 (e : Evidence) (c : Claim) :
    review check_de55a09ceed6_14 e c = .supported ↔ supported check_de55a09ceed6_14 e c :=
  supported_iff check_de55a09ceed6_14 e c
example : tests check_de55a09ceed6_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十九条（节选）　对涉罪未成年人可以指定羁押场所集中羁押，
可选委托、授权及邀请
-/
def check_56303d26da9f_39 : Rule := ⟨"对涉罪未成年人", none, none, .entrust, "指定", "羁押场所集中羁押"⟩
theorem rule_56303d26da9f_39 (e : Evidence) (c : Claim) :
    review check_56303d26da9f_39 e c = .supported ↔ supported check_56303d26da9f_39 e c :=
  supported_iff check_56303d26da9f_39 e c
example : tests check_56303d26da9f_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十条（节选）　村民会议可以根据本村人口较多或者居住分散的实际情况，决定设立村民代表会议。
可选决策程序
-/
def check_338b9f9fd12f_20 : Rule := ⟨"村民会议", none, some "根据本村人口较多或者居住分散的实际情况", .decision, "决定", "设立村民代表会议"⟩
theorem rule_338b9f9fd12f_20 (e : Evidence) (c : Claim) :
    review check_338b9f9fd12f_20 e c = .supported ↔ supported check_338b9f9fd12f_20 e c :=
  supported_iff check_338b9f9fd12f_20 e c
example : tests check_338b9f9fd12f_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十八条（节选）　村务监督委员会、村民小组长、村民代表可以提出村民委员会职权范围内的议题建议，
可选申请及提议
-/
def check_338b9f9fd12f_28 : Rule := ⟨"村务监督委员会、村民小组长、村民代表", none, none, .request, "提出", "村民委员会职权范围内的议题建议"⟩
theorem rule_338b9f9fd12f_28 (e : Evidence) (c : Claim) :
    review check_338b9f9fd12f_28 e c = .supported ↔ supported check_338b9f9fd12f_28 e c :=
  supported_iff check_338b9f9fd12f_28 e c
example : tests check_338b9f9fd12f_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十三条（节选）　省广播电视行政主管部门在特殊情况下，可以作出停止播出、更换或者指定转播特定节目的决定。
可选决策程序
-/
def check_729dd2e81900_13 : Rule := ⟨"省广播电视行政主管部门在特殊情况下，", none, none, .decision, "作出", "停止播出、更换或者指定转播特定节目的决定"⟩
theorem rule_729dd2e81900_13 (e : Evidence) (c : Claim) :
    review check_729dd2e81900_13 e c = .supported ↔ supported check_729dd2e81900_13 e c :=
  supported_iff check_729dd2e81900_13 e c
example : tests check_729dd2e81900_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十一条（节选）　工业与民用建筑和市政工程的建设工程施工图设计文件审查，住房城乡建设行政主管部门可以委托建设工程施工图设计文件审查机构进行技术性审查。
可选委托、授权及邀请
-/
def check_15849bb47fa9_31 : Rule := ⟨"工业与民用建筑和市政工程的建设工程施工图设计文件审查，住房城乡建设行政主管部门", none, none, .entrust, "委托", "建设工程施工图设计文件审查机构进行技术性审查"⟩
theorem rule_15849bb47fa9_31 (e : Evidence) (c : Claim) :
    review check_15849bb47fa9_31 e c = .supported ↔ supported check_15849bb47fa9_31 e c :=
  supported_iff check_15849bb47fa9_31 e c
example : tests check_15849bb47fa9_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第八条（节选）　基金会、社会团体、社会服务机构等非营利性组织申请设立登记时，可以一并提出慈善组织登记申请，
可选申请及提议
-/
def check_df51939f6279_8 : Rule := ⟨"基金会、社会团体、社会服务机构等非营利性组织申请设立登记时，", none, some "一并", .request, "提出", "慈善组织登记申请"⟩
theorem rule_df51939f6279_8 (e : Evidence) (c : Claim) :
    review check_df51939f6279_8 e c = .supported ↔ supported check_df51939f6279_8 e c :=
  supported_iff check_df51939f6279_8 e c
example : tests check_df51939f6279_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十条（节选）　为技术贸易提供服务的中介方，可以收取合理的活动经费和佣金。
可选办理方式
-/
def check_082ac1a05497_20 : Rule := ⟨"为技术贸易提供服务的中介方，", none, none, .method, "收取", "合理的活动经费和佣金"⟩
theorem rule_082ac1a05497_20 (e : Evidence) (c : Claim) :
    review check_082ac1a05497_20 e c = .supported ↔ supported check_082ac1a05497_20 e c :=
  supported_iff check_082ac1a05497_20 e c
example : tests check_082ac1a05497_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十一条（节选）　已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，可以进行必要的修缮，
可选办理方式
-/
def check_825220ef7a38_21 : Rule := ⟨"已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，", none, none, .method, "进行", "必要的修缮"⟩
theorem rule_825220ef7a38_21 (e : Evidence) (c : Claim) :
    review check_825220ef7a38_21 e c = .supported ↔ supported check_825220ef7a38_21 e c :=
  supported_iff check_825220ef7a38_21 e c
example : tests check_825220ef7a38_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第十一条（节选）　不在本村居住的选民，可以委托其他选民进行登记。
可选委托、授权及邀请
-/
def check_b17795a7fa49_11 : Rule := ⟨"不在本村居住的选民，", none, none, .entrust, "委托", "其他选民进行登记"⟩
theorem rule_b17795a7fa49_11 (e : Evidence) (c : Claim) :
    review check_b17795a7fa49_11 e c = .supported ↔ supported check_b17795a7fa49_11 e c :=
  supported_iff check_b17795a7fa49_11 e c
example : tests check_b17795a7fa49_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十条（节选）　暂不具备退出条件的，严格管控，可以开展必要的房屋修缮和污水处理等配套公共设施建设，
可选组织及规划
-/
def check_3987c82b6028_20 : Rule := ⟨"暂不具备退出条件的，严格管控，", none, none, .organization, "开展", "必要的房屋修缮和污水处理等配套公共设施建设"⟩
theorem rule_3987c82b6028_20 (e : Evidence) (c : Claim) :
    review check_3987c82b6028_20 e c = .supported ↔ supported check_3987c82b6028_20 e c :=
  supported_iff check_3987c82b6028_20 e c
example : tests check_3987c82b6028_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十二条（节选）　已建成的商品住宅，在不扩大原有规模的前提下，可以进行必要的修缮，
可选办理方式
-/
def check_3987c82b6028_22 : Rule := ⟨"已建成的商品住宅，在不扩大原有规模的前提下，", none, none, .method, "进行", "必要的修缮"⟩
theorem rule_3987c82b6028_22 (e : Evidence) (c : Claim) :
    review check_3987c82b6028_22 e c = .supported ↔ supported check_3987c82b6028_22 e c :=
  supported_iff check_3987c82b6028_22 e c
example : tests check_3987c82b6028_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十条（节选）　取得林地使用权的单位或者个人，依法享有占有、使用和收益权，可以办理融资、抵押贷款；
可选组织及规划
-/
def check_728fa0ad8392_30 : Rule := ⟨"取得林地使用权的单位或者个人，依法享有占有、使用和收益权，", none, none, .organization, "办理", "融资、抵押贷款"⟩
theorem rule_728fa0ad8392_30 (e : Evidence) (c : Claim) :
    review check_728fa0ad8392_30 e c = .supported ↔ supported check_728fa0ad8392_30 e c :=
  supported_iff check_728fa0ad8392_30 e c
example : tests check_728fa0ad8392_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十五条（节选）　在森林火灾现场可以根据需要设立扑火前线指挥部。
可选组织及规划
-/
def check_329dec0875f5_35 : Rule := ⟨"在森林火灾现场", none, some "根据需要", .organization, "设立", "扑火前线指挥部"⟩
theorem rule_329dec0875f5_35 (e : Evidence) (c : Claim) :
    review check_329dec0875f5_35 e c = .supported ↔ supported check_329dec0875f5_35 e c :=
  supported_iff check_329dec0875f5_35 e c
example : tests check_329dec0875f5_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十五条（节选）　民办学校可以通过投资、合作、贷款等方式筹措办学经费，
可选办理方式
-/
def check_3235798723b2_15 : Rule := ⟨"民办学校", none, none, .method, "通过", "投资、合作、贷款等方式筹措办学经费"⟩
theorem rule_3235798723b2_15 (e : Evidence) (c : Claim) :
    review check_3235798723b2_15 e c = .supported ↔ supported check_3235798723b2_15 e c :=
  supported_iff check_3235798723b2_15 e c
example : tests check_3235798723b2_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十一条（节选）　气象台（站）在确保公益性气象无偿服务的前提下，可以根据用户需求开展气象有偿服务。
可选组织及规划
-/
def check_c062fce615cc_21 : Rule := ⟨"气象台（站）在确保公益性气象无偿服务的前提下，", none, some "根据用户需求", .organization, "开展", "气象有偿服务"⟩
theorem rule_c062fce615cc_21 (e : Evidence) (c : Claim) :
    review check_c062fce615cc_21 e c = .supported ↔ supported check_c062fce615cc_21 e c :=
  supported_iff check_c062fce615cc_21 e c
example : tests check_c062fce615cc_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十九条（节选）　在符合法律法规前提下，经市人民政府批准可以开展地质灾害防治工程、防洪防护安全工程、生态工程、码头和步道、廊道、绿道等公共设施建设。
可选组织及规划
-/
def check_73344a18beca_19 : Rule := ⟨"在符合法律法规前提下，经市人民政府批准", some "经市人民政府批准", none, .organization, "开展", "地质灾害防治工程、防洪防护安全工程、生态工程、码头和步道、廊道、绿道等公共设施建设"⟩
theorem rule_73344a18beca_19 (e : Evidence) (c : Claim) :
    review check_73344a18beca_19 e c = .supported ↔ supported check_73344a18beca_19 e c :=
  supported_iff check_73344a18beca_19 e c
example : tests check_73344a18beca_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十四条（节选）　《云南省居住证》持有人在居住地有合法稳定住所或者有稳定生活来源，符合省或者州（市）人民政府规定条件的，可以申请常住户口。
可选申请及提议
-/
def check_9b5ad3b45515_24 : Rule := ⟨"《云南省居住证》持有人在居住地有合法稳定住所或者有稳定生活来源，符合省或者州（市）人民政府规定条件的，", none, none, .request, "申请", "常住户口"⟩
theorem rule_9b5ad3b45515_24 (e : Evidence) (c : Claim) :
    review check_9b5ad3b45515_24 e c = .supported ↔ supported check_9b5ad3b45515_24 e c :=
  supported_iff check_9b5ad3b45515_24 e c
example : tests check_9b5ad3b45515_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十二条（节选）　合法合规保留和暂不具备退出条件的，严格管控，可以开展必要的房屋修缮和污水处理等配套公共设施建设，
可选组织及规划
-/
def check_d6c95ee6fdca_22 : Rule := ⟨"合法合规保留和暂不具备退出条件的，严格管控，", none, none, .organization, "开展", "必要的房屋修缮和污水处理等配套公共设施建设"⟩
theorem rule_d6c95ee6fdca_22 (e : Evidence) (c : Claim) :
    review check_d6c95ee6fdca_22 e c = .supported ↔ supported check_d6c95ee6fdca_22 e c :=
  supported_iff check_d6c95ee6fdca_22 e c
example : tests check_d6c95ee6fdca_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十四条（节选）　已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，可以进行必要的修缮，
可选办理方式
-/
def check_d6c95ee6fdca_24 : Rule := ⟨"已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，", none, none, .method, "进行", "必要的修缮"⟩
theorem rule_d6c95ee6fdca_24 (e : Evidence) (c : Claim) :
    review check_d6c95ee6fdca_24 e c = .supported ↔ supported check_d6c95ee6fdca_24 e c :=
  supported_iff check_d6c95ee6fdca_24 e c
example : tests check_d6c95ee6fdca_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十二条（节选）　具备实施条件且在1年内无正当理由没有实施的，项目管理机构可以依法组织无偿实施，
可选组织及规划
-/
def check_44be6c3b5df0_12 : Rule := ⟨"具备实施条件且在1年内无正当理由没有实施的，项目管理机构", none, some "依法", .organization, "组织", "无偿实施"⟩
theorem rule_44be6c3b5df0_12 (e : Evidence) (c : Claim) :
    review check_44be6c3b5df0_12 e c = .supported ↔ supported check_44be6c3b5df0_12 e c :=
  supported_iff check_44be6c3b5df0_12 e c
example : tests check_44be6c3b5df0_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十八条（节选）　合法合规保留和暂不具备退出条件的，严格管控，可以开展必要的房屋修缮和污水处理等配套公共设施建设，
可选组织及规划
-/
def check_aa0082819e1f_18 : Rule := ⟨"合法合规保留和暂不具备退出条件的，严格管控，", none, none, .organization, "开展", "必要的房屋修缮和污水处理等配套公共设施建设"⟩
theorem rule_aa0082819e1f_18 (e : Evidence) (c : Claim) :
    review check_aa0082819e1f_18 e c = .supported ↔ supported check_aa0082819e1f_18 e c :=
  supported_iff check_aa0082819e1f_18 e c
example : tests check_aa0082819e1f_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第七条（节选）　机关、企业事业单位以及有关团体可以依照中国红十字会章程申请参加红十字会，
可选议事与提交程序
-/
def check_73c3d006b287_7 : Rule := ⟨"机关、企业事业单位以及有关团体", none, some "依照中国红十字会章程申请", .convene, "参加", "红十字会"⟩
theorem rule_73c3d006b287_7 (e : Evidence) (c : Claim) :
    review check_73c3d006b287_7 e c = .supported ↔ supported check_73c3d006b287_7 e c :=
  supported_iff check_73c3d006b287_7 e c
example : tests check_73c3d006b287_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十六条（节选）　省红十字会可以依法建立基金会，
可选组织及规划
-/
def check_73c3d006b287_26 : Rule := ⟨"省红十字会", none, some "依法", .organization, "建立", "基金会"⟩
theorem rule_73c3d006b287_26 (e : Evidence) (c : Claim) :
    review check_73c3d006b287_26 e c = .supported ↔ supported check_73c3d006b287_26 e c :=
  supported_iff check_73c3d006b287_26 e c
example : tests check_73c3d006b287_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十六条（节选）　考评员可以参加初、中、高级职业技能鉴定；
可选议事与提交程序
-/
def check_e4a7f96d9fec_16 : Rule := ⟨"考评员", none, none, .convene, "参加", "初、中、高级职业技能鉴定"⟩
theorem rule_e4a7f96d9fec_16 (e : Evidence) (c : Claim) :
    review check_e4a7f96d9fec_16 e c = .supported ↔ supported check_e4a7f96d9fec_16 e c :=
  supported_iff check_e4a7f96d9fec_16 e c
example : tests check_e4a7f96d9fec_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十二条（节选）　普通初中、普通高中和高等学校，可以根据教育行政部门的统筹规划，实施同层次的职业教育。
可选办理方式
-/
def check_89cfef37425b_12 : Rule := ⟨"普通初中、普通高中和高等学校，", none, some "根据教育行政部门的统筹规划", .method, "实施", "同层次的职业教育"⟩
theorem rule_89cfef37425b_12 (e : Evidence) (c : Claim) :
    review check_89cfef37425b_12 e c = .supported ↔ supported check_89cfef37425b_12 e c :=
  supported_iff check_89cfef37425b_12 e c
example : tests check_89cfef37425b_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十七条（节选）　职工代表大会根据需要可以设立若干职工代表团（组）、专门委员会或者专门小组，
可选组织及规划
-/
def check_70e25de10976_27 : Rule := ⟨"职工代表大会根据需要", none, none, .organization, "设立", "若干职工代表团（组）、专门委员会或者专门小组"⟩
theorem rule_70e25de10976_27 (e : Evidence) (c : Claim) :
    review check_70e25de10976_27 e c = .supported ↔ supported check_70e25de10976_27 e c :=
  supported_iff check_70e25de10976_27 e c
example : tests check_70e25de10976_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十三条（节选）　采用先进工艺、技术、设备、材料的节能技术进步项目，节能高新技术转化项目，可以享受国家和省制定的优惠和奖励政策。
可选办理方式
-/
def check_cd5dce7ffe4d_13 : Rule := ⟨"采用先进工艺、技术、设备、材料的节能技术进步项目，节能高新技术转化项目，", none, none, .method, "享受", "国家和省制定的优惠和奖励政策"⟩
theorem rule_cd5dce7ffe4d_13 (e : Evidence) (c : Claim) :
    review check_cd5dce7ffe4d_13 e c = .supported ↔ supported check_cd5dce7ffe4d_13 e c :=
  supported_iff check_cd5dce7ffe4d_13 e c
example : tests check_cd5dce7ffe4d_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十五条（节选）　行业协会会员对行业协会实施行业规则或者其他决定有异议的，可以提请行业协会进行复核，
可选议事与提交程序
-/
def check_a92ef30ec1ab_35 : Rule := ⟨"行业协会会员对行业协会实施行业规则或者其他决定有异议的，", none, none, .convene, "提请", "行业协会进行复核"⟩
theorem rule_a92ef30ec1ab_35 (e : Evidence) (c : Claim) :
    review check_a92ef30ec1ab_35 e c = .supported ↔ supported check_a92ef30ec1ab_35 e c :=
  supported_iff check_a92ef30ec1ab_35 e c
example : tests check_a92ef30ec1ab_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十一条（节选）　已建成的居民楼、住宅小区未设置信报箱的，由产权所有者、物业管理服务机构或者邮政企业负责设置，当地人民政府可以给予适当补助。
可选办理方式
-/
def check_5332dcce0624_11 : Rule := ⟨"已建成的居民楼、住宅小区未设置信报箱的，由产权所有者、物业管理服务机构或者邮政企业负责设置，当地人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_5332dcce0624_11 (e : Evidence) (c : Claim) :
    review check_5332dcce0624_11 e c = .supported ↔ supported check_5332dcce0624_11 e c :=
  supported_iff check_5332dcce0624_11 e c
example : tests check_5332dcce0624_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十二条（节选）　已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，可以进行必要的修缮，
可选办理方式
-/
def check_a6c1c93fcfac_22 : Rule := ⟨"已建成的商品住宅、宾馆、酒店，在不扩大原有规模的前提下，", none, none, .method, "进行", "必要的修缮"⟩
theorem rule_a6c1c93fcfac_22 (e : Evidence) (c : Claim) :
    review check_a6c1c93fcfac_22 e c = .supported ↔ supported check_a6c1c93fcfac_22 e c :=
  supported_iff check_a6c1c93fcfac_22 e c
example : tests check_a6c1c93fcfac_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十六条（节选）　非物质文化遗产资源丰富的地区的县级以上人民政府文化行政主管部门根据工作需要，经机构编制管理机关批准，可以设立非物质文化遗产保护机构，
可选组织及规划
-/
def check_f5ea3bef7e3b_36 : Rule := ⟨"非物质文化遗产资源丰富的地区的县级以上人民政府文化行政主管部门根据工作需要，经机构编制管理机关批准，", some "经机构编制管理机关批准", none, .organization, "设立", "非物质文化遗产保护机构"⟩
theorem rule_f5ea3bef7e3b_36 (e : Evidence) (c : Claim) :
    review check_f5ea3bef7e3b_36 e c = .supported ↔ supported check_f5ea3bef7e3b_36 e c :=
  supported_iff check_f5ea3bef7e3b_36 e c
example : tests check_f5ea3bef7e3b_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十三条（节选）　省风景名胜区主管部门可以委托有关机构按照相关的技术规范和标准，
可选委托、授权及邀请
-/
def check_4527826d65d0_13 : Rule := ⟨"省风景名胜区主管部门", none, none, .entrust, "委托", "有关机构按照相关的技术规范和标准"⟩
theorem rule_4527826d65d0_13 (e : Evidence) (c : Claim) :
    review check_4527826d65d0_13 e c = .supported ↔ supported check_4527826d65d0_13 e c :=
  supported_iff check_4527826d65d0_13 e c
example : tests check_4527826d65d0_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
