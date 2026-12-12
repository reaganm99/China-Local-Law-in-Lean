import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十六条（节选）　专利管理部门在调解、处理专利纠纷或者查处假冒他人专利、冒充专利行为时，根据当事人申请或者案件审理的需要，可以委托有关单位或者专家进行技术鉴定。
可选委托、授权及邀请
-/
def check_5798946539f6_26 : Rule := ⟨"专利管理部门在调解、处理专利纠纷或者查处假冒他人专利、冒充专利行为时，根据当事人申请或者案件审理的需要，", none, none, .entrust, "委托", "有关单位或者专家进行技术鉴定"⟩
theorem rule_5798946539f6_26 (e : Evidence) (c : Claim) :
    review check_5798946539f6_26 e c = .supported ↔ supported check_5798946539f6_26 e c :=
  supported_iff check_5798946539f6_26 e c
example : tests check_5798946539f6_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十二条（节选）　专门委员会审议主席团交付的代表联名提出的议案，可以邀请提出议案的代表列席会议，
可选委托、授权及邀请
-/
def check_0637f9d1bc83_22 : Rule := ⟨"专门委员会审议主席团交付的代表联名提出的议案，", none, none, .entrust, "邀请", "提出议案的代表列席会议"⟩
theorem rule_0637f9d1bc83_22 (e : Evidence) (c : Claim) :
    review check_0637f9d1bc83_22 e c = .supported ↔ supported check_0637f9d1bc83_22 e c :=
  supported_iff check_0637f9d1bc83_22 e c
example : tests check_0637f9d1bc83_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第六条（节选）　代表建议、批评和意见可以通过网络提出、交办和办理。
可选办理方式
-/
def check_9ec88050963a_6 : Rule := ⟨"代表建议、批评和意见", none, none, .method, "通过", "网络提出、交办和办理"⟩
theorem rule_9ec88050963a_6 (e : Evidence) (c : Claim) :
    review check_9ec88050963a_6 e c = .supported ↔ supported check_9ec88050963a_6 e c :=
  supported_iff check_9ec88050963a_6 e c
example : tests check_9ec88050963a_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十三条（节选）　省和设区的市可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_56ec4f7d4708_13 : Rule := ⟨"省和设区的市", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_56ec4f7d4708_13 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_13 e c = .supported ↔ supported check_56ec4f7d4708_13 e c :=
  supported_iff check_56ec4f7d4708_13 e c
example : tests check_56ec4f7d4708_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十一条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定。
可选决策程序
-/
def check_56ec4f7d4708_21 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定"⟩
theorem rule_56ec4f7d4708_21 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_21 e c = .supported ↔ supported check_56ec4f7d4708_21 e c :=
  supported_iff check_56ec4f7d4708_21 e c
example : tests check_56ec4f7d4708_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十四条（节选）　起草法规草案，可以根据需要征求立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_56ec4f7d4708_34 : Rule := ⟨"起草法规草案，", none, some "根据需要", .method, "征求", "立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_56ec4f7d4708_34 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_34 e c = .supported ↔ supported check_56ec4f7d4708_34 e c :=
  supported_iff check_56ec4f7d4708_34 e c
example : tests check_56ec4f7d4708_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十八条（节选）　省人民代表大会专门委员会和常务委员会工作机构进行立法调研，可以邀请相关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_56ec4f7d4708_38 : Rule := ⟨"省人民代表大会专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "相关的省人民代表大会代表参加"⟩
theorem rule_56ec4f7d4708_38 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_38 e c = .supported ↔ supported check_56ec4f7d4708_38 e c :=
  supported_iff check_56ec4f7d4708_38 e c
example : tests check_56ec4f7d4708_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十三条（节选）　省人民代表大会会议审议法规案时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_56ec4f7d4708_43 : Rule := ⟨"省人民代表大会会议审议法规案时，主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_56ec4f7d4708_43 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_43 e c = .supported ↔ supported check_56ec4f7d4708_43 e c :=
  supported_iff check_56ec4f7d4708_43 e c
example : tests check_56ec4f7d4708_43 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_56ec4f7d4708_44 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_56ec4f7d4708_44 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_44 e c = .supported ↔ supported check_56ec4f7d4708_44 e c :=
  supported_iff check_56ec4f7d4708_44 e c
example : tests check_56ec4f7d4708_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十二条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_56ec4f7d4708_62 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_56ec4f7d4708_62 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_62 e c = .supported ↔ supported check_56ec4f7d4708_62 e c :=
  supported_iff check_56ec4f7d4708_62 e c
example : tests check_56ec4f7d4708_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十一条（节选）　法制委员会和有关专门委员会审议法规案时，可以组织听证会或者论证会，
可选组织及规划
-/
def check_56ec4f7d4708_71 : Rule := ⟨"法制委员会和有关专门委员会审议法规案时，", none, none, .organization, "组织", "听证会或者论证会"⟩
theorem rule_56ec4f7d4708_71 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_71 e c = .supported ↔ supported check_56ec4f7d4708_71 e c :=
  supported_iff check_56ec4f7d4708_71 e c
example : tests check_56ec4f7d4708_71 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十三条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_56ec4f7d4708_73 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_56ec4f7d4708_73 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_73 e c = .supported ↔ supported check_56ec4f7d4708_73 e c :=
  supported_iff check_56ec4f7d4708_73 e c
example : tests check_56ec4f7d4708_73 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十四条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_56ec4f7d4708_74 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_56ec4f7d4708_74 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_74 e c = .supported ↔ supported check_56ec4f7d4708_74 e c :=
  supported_iff check_56ec4f7d4708_74 e c
example : tests check_56ec4f7d4708_74 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十六条（节选）　省人大常委会对其任命的国家机关工作人员，可以依照《中华人民共和国各级人民代表大会常务委员会监督法》等有关规定进行监督。
可选办理方式
-/
def check_95416d903dba_26 : Rule := ⟨"省人大常委会对其任命的国家机关工作人员，", none, some "依照《中华人民共和国各级人民代表大会常务委员会监督法》等有关规定", .method, "进行", "监督"⟩
theorem rule_95416d903dba_26 (e : Evidence) (c : Claim) :
    review check_95416d903dba_26 e c = .supported ↔ supported check_95416d903dba_26 e c :=
  supported_iff check_95416d903dba_26 e c
example : tests check_95416d903dba_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十一条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_7e6495edd671_11 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_7e6495edd671_11 (e : Evidence) (c : Claim) :
    review check_7e6495edd671_11 e c = .supported ↔ supported check_7e6495edd671_11 e c :=
  supported_iff check_7e6495edd671_11 e c
example : tests check_7e6495edd671_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十四条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_7e6495edd671_14 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_7e6495edd671_14 (e : Evidence) (c : Claim) :
    review check_7e6495edd671_14 e c = .supported ↔ supported check_7e6495edd671_14 e c :=
  supported_iff check_7e6495edd671_14 e c
example : tests check_7e6495edd671_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_7e6495edd671_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_7e6495edd671_24 (e : Evidence) (c : Claim) :
    review check_7e6495edd671_24 e c = .supported ↔ supported check_7e6495edd671_24 e c :=
  supported_iff check_7e6495edd671_24 e c
example : tests check_7e6495edd671_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_7e6495edd671_40 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关法规问题或者重大问题的决定的议案"⟩
theorem rule_7e6495edd671_40 (e : Evidence) (c : Claim) :
    review check_7e6495edd671_40 e c = .supported ↔ supported check_7e6495edd671_40 e c :=
  supported_iff check_7e6495edd671_40 e c
example : tests check_7e6495edd671_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十条（节选）　事先提出要求，经会议主持人同意的，可以延长发言时间。
可选决策程序
-/
def check_7e6495edd671_50 : Rule := ⟨"事先提出要求，经会议主持人同意的，", some "经会议主持人同意的", none, .decision, "延长", "发言时间"⟩
theorem rule_7e6495edd671_50 (e : Evidence) (c : Claim) :
    review check_7e6495edd671_50 e c = .supported ↔ supported check_7e6495edd671_50 e c :=
  supported_iff check_7e6495edd671_50 e c
example : tests check_7e6495edd671_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十六条（节选）　秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_812790524f39_26 : Rule := ⟨"秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_812790524f39_26 (e : Evidence) (c : Claim) :
    review check_812790524f39_26 e c = .supported ↔ supported check_812790524f39_26 e c :=
  supported_iff check_812790524f39_26 e c
example : tests check_812790524f39_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十三条（节选）　企业、事业单位可以根据本条例的规定，制定公开管理的规章制度。
可选组织及规划
-/
def check_ee18577bbcff_13 : Rule := ⟨"企业、事业单位", none, some "根据本条例的规定", .organization, "制定", "公开管理的规章制度"⟩
theorem rule_ee18577bbcff_13 (e : Evidence) (c : Claim) :
    review check_ee18577bbcff_13 e c = .supported ↔ supported check_ee18577bbcff_13 e c :=
  supported_iff check_ee18577bbcff_13 e c
example : tests check_ee18577bbcff_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十七条（节选）　新建的非营利性体育设施，各级人民政府可以采用划拨的方式提供用地。
可选办理方式
-/
def check_bb38994544c2_17 : Rule := ⟨"新建的非营利性体育设施，各级人民政府", none, none, .method, "采用", "划拨的方式提供用地"⟩
theorem rule_bb38994544c2_17 (e : Evidence) (c : Claim) :
    review check_bb38994544c2_17 e c = .supported ↔ supported check_bb38994544c2_17 e c :=
  supported_iff check_bb38994544c2_17 e c
example : tests check_bb38994544c2_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十一条（节选）　对本省在奥运会、世界锦标赛、世界杯赛中取得前六名或者在亚洲运动会和国家体育行政部门认定的全国最高水平比赛中取得冠军的退役优秀运动员，可以给予一次货币性安置。
可选办理方式
-/
def check_bb38994544c2_31 : Rule := ⟨"对本省在奥运会、世界锦标赛、世界杯赛中取得前六名或者在亚洲运动会和国家体育行政部门认定的全国最高水平比赛中取得冠军的退役优秀运动员，", none, none, .method, "给予", "一次货币性安置"⟩
theorem rule_bb38994544c2_31 (e : Evidence) (c : Claim) :
    review check_bb38994544c2_31 e c = .supported ↔ supported check_bb38994544c2_31 e c :=
  supported_iff check_bb38994544c2_31 e c
example : tests check_bb38994544c2_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十七条（节选）　自然人、法人和非法人组织依法可以利用公共数据进行产品和技术的创新，
可选办理方式
-/
def check_c60da1b0126d_27 : Rule := ⟨"自然人、法人和非法人组织依法", none, none, .method, "利用", "公共数据进行产品和技术的创新"⟩
theorem rule_c60da1b0126d_27 (e : Evidence) (c : Claim) :
    review check_c60da1b0126d_27 e c = .supported ↔ supported check_c60da1b0126d_27 e c :=
  supported_iff check_c60da1b0126d_27 e c
example : tests check_c60da1b0126d_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十七条（节选）　景区可以聘请专家学者和社会知名人士担任讲解员，
可选委托、授权及邀请
-/
def check_1d49744e4d96_47 : Rule := ⟨"景区", none, none, .entrust, "聘请", "专家学者和社会知名人士担任讲解员"⟩
theorem rule_1d49744e4d96_47 (e : Evidence) (c : Claim) :
    review check_1d49744e4d96_47 e c = .supported ↔ supported check_1d49744e4d96_47 e c :=
  supported_iff check_1d49744e4d96_47 e c
example : tests check_1d49744e4d96_47 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第二十一条（节选）　国家设立的研究开发机构、高等学校可以设立一定比例的流动岗位，
可选组织及规划
-/
def check_e2406d99cb28_21 : Rule := ⟨"国家设立的研究开发机构、高等学校", none, none, .organization, "设立", "一定比例的流动岗位"⟩
theorem rule_e2406d99cb28_21 (e : Evidence) (c : Claim) :
    review check_e2406d99cb28_21 e c = .supported ↔ supported check_e2406d99cb28_21 e c :=
  supported_iff check_e2406d99cb28_21 e c
example : tests check_e2406d99cb28_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第八条（节选）　市（地，下同）、县（县级市、区，下同）可以根据当地气候条件确定具体的义务植树活动时间。
可选决策程序
-/
def check_b4b01a578af5_8 : Rule := ⟨"市（地，下同）、县（县级市、区，下同）", none, some "根据当地气候条件", .decision, "确定", "具体的义务植树活动时间"⟩
theorem rule_b4b01a578af5_8 (e : Evidence) (c : Claim) :
    review check_b4b01a578af5_8 e c = .supported ↔ supported check_b4b01a578af5_8 e c :=
  supported_iff check_b4b01a578af5_8 e c
example : tests check_b4b01a578af5_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第四条（节选）　市（行署）、县（市、区）农业行政主管部门负责本行政区域内的农村可再生能源开发利用和管理工作，具体工作可以委托已设立的农村能源管理机构负责。
可选委托、授权及邀请
-/
def check_fbffbd5cd8bd_4 : Rule := ⟨"市（行署）、县（市、区）农业行政主管部门负责本行政区域内的农村可再生能源开发利用和管理工作，具体工作", none, none, .entrust, "委托", "已设立的农村能源管理机构负责"⟩
theorem rule_fbffbd5cd8bd_4 (e : Evidence) (c : Claim) :
    review check_fbffbd5cd8bd_4 e c = .supported ↔ supported check_fbffbd5cd8bd_4 e c :=
  supported_iff check_fbffbd5cd8bd_4 e c
example : tests check_fbffbd5cd8bd_4 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十一条（节选）　人力资源和社会保障行政部门对本行政区域内重大的案件可以实行指定管辖。
可选办理方式
-/
def check_87247e0a3ac6_11 : Rule := ⟨"人力资源和社会保障行政部门对本行政区域内重大的案件", none, none, .method, "实行", "指定管辖"⟩
theorem rule_87247e0a3ac6_11 (e : Evidence) (c : Claim) :
    review check_87247e0a3ac6_11 e c = .supported ↔ supported check_87247e0a3ac6_11 e c :=
  supported_iff check_87247e0a3ac6_11 e c
example : tests check_87247e0a3ac6_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第十一条（节选）　在法定劳动年龄内，有劳动能力且有就业要求的城镇失业人员，可以进行失业登记。
可选办理方式
-/
def check_84da2867285b_11 : Rule := ⟨"在法定劳动年龄内，有劳动能力且有就业要求的城镇失业人员，", none, none, .method, "进行", "失业登记"⟩
theorem rule_84da2867285b_11 (e : Evidence) (c : Claim) :
    review check_84da2867285b_11 e c = .supported ↔ supported check_84da2867285b_11 e c :=
  supported_iff check_84da2867285b_11 e c
example : tests check_84da2867285b_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十二条（节选）　旅居国外的中华人民共和国公民，在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
可选议事与提交程序
-/
def check_187968d4aeae_32 : Rule := ⟨"旅居国外的中华人民共和国公民，在县级以下人民代表大会代表选举期间在国内的，", none, none, .convene, "参加", "原籍地或者出国前居住地的选举"⟩
theorem rule_187968d4aeae_32 (e : Evidence) (c : Claim) :
    review check_187968d4aeae_32 e c = .supported ↔ supported check_187968d4aeae_32 e c :=
  supported_iff check_187968d4aeae_32 e c
example : tests check_187968d4aeae_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十五条（节选）　在开展依申请审查、主动审查、移送审查过程中，发现其他规范性文件存在共性问题的，可以一并进行专项审查。
可选办理方式
-/
def check_f488c3c61add_25 : Rule := ⟨"在开展依申请审查、主动审查、移送审查过程中，发现其他规范性文件存在共性问题的，", none, some "一并", .method, "进行", "专项审查"⟩
theorem rule_f488c3c61add_25 (e : Evidence) (c : Claim) :
    review check_f488c3c61add_25 e c = .supported ↔ supported check_f488c3c61add_25 e c :=
  supported_iff check_f488c3c61add_25 e c
example : tests check_f488c3c61add_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十六条（节选）　对新区产业发展产生重要推动作用的科研项目，可以给予相关研发机构或者人员奖励。
可选办理方式
-/
def check_f25e31399f35_46 : Rule := ⟨"对新区产业发展产生重要推动作用的科研项目，", none, none, .method, "给予", "相关研发机构或者人员奖励"⟩
theorem rule_f25e31399f35_46 (e : Evidence) (c : Claim) :
    review check_f25e31399f35_46 e c = .supported ↔ supported check_f25e31399f35_46 e c :=
  supported_iff check_f25e31399f35_46 e c
example : tests check_f25e31399f35_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三十七条（节选）　设区的市可以结合本地实际，制定生活垃圾具体管理办法。
可选组织及规划
-/
def check_9e85cf7fb87a_37 : Rule := ⟨"设区的市", none, some "结合本地实际", .organization, "制定", "生活垃圾具体管理办法"⟩
theorem rule_9e85cf7fb87a_37 (e : Evidence) (c : Claim) :
    review check_9e85cf7fb87a_37 e c = .supported ↔ supported check_9e85cf7fb87a_37 e c :=
  supported_iff check_9e85cf7fb87a_37 e c
example : tests check_9e85cf7fb87a_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十五条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，征收永久基本农田以外的耕地三十五公顷以下，其他土地七十公顷以下的，省人民政府可以委托市级人民政府批准。
可选委托、授权及邀请
-/
def check_c35184502caf_35 : Rule := ⟨"在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，征收永久基本农田以外的耕地三十五公顷以下，其他土地七十公顷以下的，省人民政府", none, none, .entrust, "委托", "市级人民政府批准"⟩
theorem rule_c35184502caf_35 (e : Evidence) (c : Claim) :
    review check_c35184502caf_35 e c = .supported ↔ supported check_c35184502caf_35 e c :=
  supported_iff check_c35184502caf_35 e c
example : tests check_c35184502caf_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十四条（节选）　产权单位无力经营的公有房产，可以委托当地房产经营单位或其他单位代管，
可选委托、授权及邀请
-/
def check_3cb78e362f64_24 : Rule := ⟨"产权单位无力经营的公有房产，", none, none, .entrust, "委托", "当地房产经营单位或其他单位代管"⟩
theorem rule_3cb78e362f64_24 (e : Evidence) (c : Claim) :
    review check_3cb78e362f64_24 e c = .supported ↔ supported check_3cb78e362f64_24 e c :=
  supported_iff check_3cb78e362f64_24 e c
example : tests check_3cb78e362f64_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十五条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_4c1bc09cc0a7_15 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_4c1bc09cc0a7_15 (e : Evidence) (c : Claim) :
    review check_4c1bc09cc0a7_15 e c = .supported ↔ supported check_4c1bc09cc0a7_15 e c :=
  supported_iff check_4c1bc09cc0a7_15 e c
example : tests check_4c1bc09cc0a7_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十一条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_4c1bc09cc0a7_21 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_4c1bc09cc0a7_21 (e : Evidence) (c : Claim) :
    review check_4c1bc09cc0a7_21 e c = .supported ↔ supported check_4c1bc09cc0a7_21 e c :=
  supported_iff check_4c1bc09cc0a7_21 e c
example : tests check_4c1bc09cc0a7_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第三十八条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_4c1bc09cc0a7_38 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_4c1bc09cc0a7_38 (e : Evidence) (c : Claim) :
    review check_4c1bc09cc0a7_38 e c = .supported ↔ supported check_4c1bc09cc0a7_38 e c :=
  supported_iff check_4c1bc09cc0a7_38 e c
example : tests check_4c1bc09cc0a7_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十一条（节选）　常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_4c1bc09cc0a7_51 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_4c1bc09cc0a7_51 (e : Evidence) (c : Claim) :
    review check_4c1bc09cc0a7_51 e c = .supported ↔ supported check_4c1bc09cc0a7_51 e c :=
  supported_iff check_4c1bc09cc0a7_51 e c
example : tests check_4c1bc09cc0a7_51 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十条（节选）　年度监督工作计划可以根据实际需要作出适当调整。
可选决策程序
-/
def check_4c1bc09cc0a7_70 : Rule := ⟨"年度监督工作计划", none, some "根据实际需要", .decision, "作出", "适当调整"⟩
theorem rule_4c1bc09cc0a7_70 (e : Evidence) (c : Claim) :
    review check_4c1bc09cc0a7_70 e c = .supported ↔ supported check_4c1bc09cc0a7_70 e c :=
  supported_iff check_4c1bc09cc0a7_70 e c
example : tests check_4c1bc09cc0a7_70 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十条（节选）　对哺乳期的女职工，可以实行弹性工作制。
可选办理方式
-/
def check_2e9ac0e0265f_20 : Rule := ⟨"对哺乳期的女职工，", none, none, .method, "实行", "弹性工作制"⟩
theorem rule_2e9ac0e0265f_20 (e : Evidence) (c : Claim) :
    review check_2e9ac0e0265f_20 e c = .supported ↔ supported check_2e9ac0e0265f_20 e c :=
  supported_iff check_2e9ac0e0265f_20 e c
example : tests check_2e9ac0e0265f_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十二条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，
可选组织及规划
-/
def check_73d48fc7b4ed_12 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织开展的志愿服务活动"⟩
theorem rule_73d48fc7b4ed_12 (e : Evidence) (c : Claim) :
    review check_73d48fc7b4ed_12 e c = .supported ↔ supported check_73d48fc7b4ed_12 e c :=
  supported_iff check_73d48fc7b4ed_12 e c
example : tests check_73d48fc7b4ed_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十五条（节选）　县级以上人民政府机关事务主管部门对闲置办公用房，可以按照规定采取调剂使用、转换用途、置换、出租等方式及时处置利用。
可选办理方式
-/
def check_cfbe950072cf_15 : Rule := ⟨"县级以上人民政府机关事务主管部门对闲置办公用房，", none, some "按照规定", .method, "采取", "调剂使用、转换用途、置换、出租等方式及时处置利用"⟩
theorem rule_cfbe950072cf_15 (e : Evidence) (c : Claim) :
    review check_cfbe950072cf_15 e c = .supported ↔ supported check_cfbe950072cf_15 e c :=
  supported_iff check_cfbe950072cf_15 e c
example : tests check_cfbe950072cf_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十三条（节选）　向档案馆移交、捐献、寄存档案的单位和个人，可以优先利用该档案，
可选办理方式
-/
def check_ed81c7c294a7_33 : Rule := ⟨"向档案馆移交、捐献、寄存档案的单位和个人，", none, some "优先", .method, "利用", "该档案"⟩
theorem rule_ed81c7c294a7_33 (e : Evidence) (c : Claim) :
    review check_ed81c7c294a7_33 e c = .supported ↔ supported check_ed81c7c294a7_33 e c :=
  supported_iff check_ed81c7c294a7_33 e c
example : tests check_ed81c7c294a7_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第六十一条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，均可以提出信用修复申请。
可选申请及提议
-/
def check_ed5cd00fb3b2_61 : Rule := ⟨"民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，均", none, none, .request, "提出", "信用修复申请"⟩
theorem rule_ed5cd00fb3b2_61 (e : Evidence) (c : Claim) :
    review check_ed5cd00fb3b2_61 e c = .supported ↔ supported check_ed5cd00fb3b2_61 e c :=
  supported_iff check_ed5cd00fb3b2_61 e c
example : tests check_ed5cd00fb3b2_61 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十九条（节选）　省、设区的市级、县级人民政府可以直接组织事故调查组进行调查，
可选组织及规划
-/
def check_b3b514684164_49 : Rule := ⟨"省、设区的市级、县级人民政府", none, some "直接", .organization, "组织", "事故调查组进行调查"⟩
theorem rule_b3b514684164_49 (e : Evidence) (c : Claim) :
    review check_b3b514684164_49 e c = .supported ↔ supported check_b3b514684164_49 e c :=
  supported_iff check_b3b514684164_49 e c
example : tests check_b3b514684164_49 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十一条（节选）　国家和省人民政府确定的电力设施建设重点工程以及县级以上人民政府招商引资配套工程，经电力设施建设单位申请，由电力设施建设与保护工作领导小组同意后可以开展相关前期工作。
可选组织及规划
-/
def check_6609f2a8cf6b_11 : Rule := ⟨"国家和省人民政府确定的电力设施建设重点工程以及县级以上人民政府招商引资配套工程，经电力设施建设单位申请，由电力设施建设与保护工作领导小组同意后", none, none, .organization, "开展", "相关前期工作"⟩
theorem rule_6609f2a8cf6b_11 (e : Evidence) (c : Claim) :
    review check_6609f2a8cf6b_11 e c = .supported ↔ supported check_6609f2a8cf6b_11 e c :=
  supported_iff check_6609f2a8cf6b_11 e c
example : tests check_6609f2a8cf6b_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第十三条（节选）　在边远和交通不便的农村地区，经批准可以设置小型生猪屠宰场点。
可选组织及规划
-/
def check_3ad135230c5a_13 : Rule := ⟨"在边远和交通不便的农村地区，经批准", none, none, .organization, "设置", "小型生猪屠宰场点"⟩
theorem rule_3ad135230c5a_13 (e : Evidence) (c : Claim) :
    review check_3ad135230c5a_13 e c = .supported ↔ supported check_3ad135230c5a_13 e c :=
  supported_iff check_3ad135230c5a_13 e c
example : tests check_3ad135230c5a_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十九条（节选）　对当事人起诉到人民法院适宜调解的案件，登记立案前征得当事人同意，人民法院可以委托公证机构、特邀调解组织、特邀调解员进行调解。
可选委托、授权及邀请
-/
def check_982cf178c284_29 : Rule := ⟨"对当事人起诉到人民法院适宜调解的案件，登记立案前征得当事人同意，人民法院", none, none, .entrust, "委托", "公证机构、特邀调解组织、特邀调解员进行调解"⟩
theorem rule_982cf178c284_29 (e : Evidence) (c : Claim) :
    review check_982cf178c284_29 e c = .supported ↔ supported check_982cf178c284_29 e c :=
  supported_iff check_982cf178c284_29 e c
example : tests check_982cf178c284_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十条（节选）　审理过程中，人民法院认为适宜调解的案件，经当事人同意，可以委托特邀调解组织、特邀调解员或者人民法院专职调解员进行调解。
可选委托、授权及邀请
-/
def check_982cf178c284_30 : Rule := ⟨"审理过程中，人民法院认为适宜调解的案件，经当事人同意，", some "经当事人同意", none, .entrust, "委托", "特邀调解组织、特邀调解员或者人民法院专职调解员进行调解"⟩
theorem rule_982cf178c284_30 (e : Evidence) (c : Claim) :
    review check_982cf178c284_30 e c = .supported ↔ supported check_982cf178c284_30 e c :=
  supported_iff check_982cf178c284_30 e c
example : tests check_982cf178c284_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十七条（节选）　企业购买高等学校、科学技术研究开发机构科学技术成果，或者承接高等学校、科学技术研究开发机构重大科学技术成果在省内转化取得经济效益的，可以按照有关规定享受投资补助或者贷款贴息等政策。
可选办理方式
-/
def check_93e5f2919bfa_17 : Rule := ⟨"企业购买高等学校、科学技术研究开发机构科学技术成果，或者承接高等学校、科学技术研究开发机构重大科学技术成果在省内转化取得经济效益的，", none, some "按照有关规定", .method, "享受", "投资补助或者贷款贴息等政策"⟩
theorem rule_93e5f2919bfa_17 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_17 e c = .supported ↔ supported check_93e5f2919bfa_17 e c :=
  supported_iff check_93e5f2919bfa_17 e c
example : tests check_93e5f2919bfa_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十八条（节选）　约定的实施转化期限届满之日起两年内未实施转化的，政府为了国家安全、国家利益和重大社会公共利益的需要，可以无偿实施转化，
可选办理方式
-/
def check_93e5f2919bfa_18 : Rule := ⟨"约定的实施转化期限届满之日起两年内未实施转化的，政府为了国家安全、国家利益和重大社会公共利益的需要，", none, some "无偿", .method, "实施", "转化"⟩
theorem rule_93e5f2919bfa_18 (e : Evidence) (c : Claim) :
    review check_93e5f2919bfa_18 e c = .supported ↔ supported check_93e5f2919bfa_18 e c :=
  supported_iff check_93e5f2919bfa_18 e c
example : tests check_93e5f2919bfa_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十五条（节选）　人民法院在案件审理过程中，对适宜委托调解的案件，在征得当事人同意后，可以委托依法成立的调解组织进行调解。
可选委托、授权及邀请
-/
def check_018ffe94b876_35 : Rule := ⟨"人民法院在案件审理过程中，对适宜委托调解的案件，在征得当事人同意后，", none, none, .entrust, "委托", "依法成立的调解组织进行调解"⟩
theorem rule_018ffe94b876_35 (e : Evidence) (c : Claim) :
    review check_018ffe94b876_35 e c = .supported ↔ supported check_018ffe94b876_35 e c :=
  supported_iff check_018ffe94b876_35 e c
example : tests check_018ffe94b876_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十六条（节选）　对其他刑事案件中的人身财产损害赔偿纠纷，可以委托调解组织进行调解。
可选委托、授权及邀请
-/
def check_018ffe94b876_36 : Rule := ⟨"对其他刑事案件中的人身财产损害赔偿纠纷，", none, none, .entrust, "委托", "调解组织进行调解"⟩
theorem rule_018ffe94b876_36 (e : Evidence) (c : Claim) :
    review check_018ffe94b876_36 e c = .supported ↔ supported check_018ffe94b876_36 e c :=
  supported_iff check_018ffe94b876_36 e c
example : tests check_018ffe94b876_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第二十九条（节选）　集体合同有效期满前五十日内，职工一方和用人单位均可以提出续签或者重新签订的要求。
可选申请及提议
-/
def check_13379cd1c1cf_29 : Rule := ⟨"集体合同有效期满前五十日内，职工一方和用人单位均", none, none, .request, "提出", "续签或者重新签订的要求"⟩
theorem rule_13379cd1c1cf_29 (e : Evidence) (c : Claim) :
    review check_13379cd1c1cf_29 e c = .supported ↔ supported check_13379cd1c1cf_29 e c :=
  supported_iff check_13379cd1c1cf_29 e c
example : tests check_13379cd1c1cf_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十六条（节选）　公民、法人和其他组织在有效保护的基础上，可以通过融资、合作、入股等方式合理利用非物质文化遗产资源，
可选办理方式
-/
def check_6ca64c738f2d_36 : Rule := ⟨"公民、法人和其他组织在有效保护的基础上，", none, none, .method, "通过", "融资、合作、入股等方式合理利用非物质文化遗产资源"⟩
theorem rule_6ca64c738f2d_36 (e : Evidence) (c : Claim) :
    review check_6ca64c738f2d_36 e c = .supported ↔ supported check_6ca64c738f2d_36 e c :=
  supported_iff check_6ca64c738f2d_36 e c
example : tests check_6ca64c738f2d_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十五条（节选）　对破坏黑土地生态环境和资源保护等损害社会公共利益的行为，国家规定的机关或者法律规定的组织可以依法提起诉讼。
可选申请及提议
-/
def check_66727f392d76_65 : Rule := ⟨"对破坏黑土地生态环境和资源保护等损害社会公共利益的行为，国家规定的机关或者法律规定的组织", none, some "依法", .request, "提起", "诉讼"⟩
theorem rule_66727f392d76_65 (e : Evidence) (c : Claim) :
    review check_66727f392d76_65 e c = .supported ↔ supported check_66727f392d76_65 e c :=
  supported_iff check_66727f392d76_65 e c
example : tests check_66727f392d76_65 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
