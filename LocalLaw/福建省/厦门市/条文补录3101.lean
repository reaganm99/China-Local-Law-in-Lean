import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十二条（节选）　专业性较强的立法项目，可以邀请相关领域的专家参与起草，
可选委托、授权及邀请
-/
def check_1da5582e4105_12 : Rule := ⟨"专业性较强的立法项目，", none, none, .entrust, "邀请", "相关领域的专家参与起草"⟩
theorem rule_1da5582e4105_12 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_12 e c = .supported ↔ supported check_1da5582e4105_12 e c :=
  supported_iff check_1da5582e4105_12 e c
example : tests check_1da5582e4105_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1da5582e4105_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1da5582e4105_24 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_24 e c = .supported ↔ supported check_1da5582e4105_24 e c :=
  supported_iff check_1da5582e4105_24 e c
example : tests check_1da5582e4105_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1da5582e4105_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1da5582e4105_26 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_26 e c = .supported ↔ supported check_1da5582e4105_26 e c :=
  supported_iff check_1da5582e4105_26 e c
example : tests check_1da5582e4105_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十七条（节选）　常务委员会第一次审议法规案时，负责法规草案审议的有关专门委员会可以组织起草部门和有关单位人员，
可选组织及规划
-/
def check_1da5582e4105_37 : Rule := ⟨"常务委员会第一次审议法规案时，负责法规草案审议的有关专门委员会", none, none, .organization, "组织", "起草部门和有关单位人员"⟩
theorem rule_1da5582e4105_37 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_37 e c = .supported ↔ supported check_1da5582e4105_37 e c :=
  supported_iff check_1da5582e4105_37 e c
example : tests check_1da5582e4105_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十五条（节选）　法规案搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1da5582e4105_45 : Rule := ⟨"法规案搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1da5582e4105_45 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_45 e c = .supported ↔ supported check_1da5582e4105_45 e c :=
  supported_iff check_1da5582e4105_45 e c
example : tests check_1da5582e4105_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十六条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_1da5582e4105_46 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_1da5582e4105_46 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_46 e c = .supported ↔ supported check_1da5582e4105_46 e c :=
  supported_iff check_1da5582e4105_46 e c
example : tests check_1da5582e4105_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十七条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1da5582e4105_47 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1da5582e4105_47 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_47 e c = .supported ↔ supported check_1da5582e4105_47 e c :=
  supported_iff check_1da5582e4105_47 e c
example : tests check_1da5582e4105_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用法规的部分规定。
可选决策程序
-/
def check_1da5582e4105_53 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用法规的部分规定"⟩
theorem rule_1da5582e4105_53 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_53 e c = .supported ↔ supported check_1da5582e4105_53 e c :=
  supported_iff check_1da5582e4105_53 e c
example : tests check_1da5582e4105_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十八条（节选）　对涉及到劳动者生活保障、工伤医疗保障等劳动争议，劳动者在劳动争议仲裁中可以申请先行部分裁决。
可选申请及提议
-/
def check_6a04c9e59538_38 : Rule := ⟨"对涉及到劳动者生活保障、工伤医疗保障等劳动争议，劳动者在劳动争议仲裁中", none, none, .request, "申请", "先行部分裁决"⟩
theorem rule_6a04c9e59538_38 (e : Evidence) (c : Claim) :
    review check_6a04c9e59538_38 e c = .supported ↔ supported check_6a04c9e59538_38 e c :=
  supported_iff check_6a04c9e59538_38 e c
example : tests check_6a04c9e59538_38 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十三条（节选）　捐赠人可以按照本市户籍管理的相关规定办理国内亲属入户。
可选组织及规划
-/
def check_0d49b7259674_13 : Rule := ⟨"捐赠人", none, some "按照本市户籍管理的相关规定", .organization, "办理", "国内亲属入户"⟩
theorem rule_0d49b7259674_13 (e : Evidence) (c : Claim) :
    review check_0d49b7259674_13 e c = .supported ↔ supported check_0d49b7259674_13 e c :=
  supported_iff check_0d49b7259674_13 e c
example : tests check_0d49b7259674_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第三十七条（节选）　对城市景观有特殊要求的重点建设工程，经依法批准，可以采取邀请招标的方式征集优秀设计方案。
可选办理方式
-/
def check_480b70ef33e5_37 : Rule := ⟨"对城市景观有特殊要求的重点建设工程，经依法批准，", some "经依法批准", none, .method, "采取", "邀请招标的方式征集优秀设计方案"⟩
theorem rule_480b70ef33e5_37 (e : Evidence) (c : Claim) :
    review check_480b70ef33e5_37 e c = .supported ↔ supported check_480b70ef33e5_37 e c :=
  supported_iff check_480b70ef33e5_37 e c
example : tests check_480b70ef33e5_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第五条（节选）　各级归国华侨联合会可以参与同级人民代表大会归侨、侨眷代表名额的协商和人选的推荐。
可选组织及规划
-/
def check_7d9ddf058f06_5 : Rule := ⟨"各级归国华侨联合会", none, none, .organization, "参与", "同级人民代表大会归侨、侨眷代表名额的协商和人选的推荐"⟩
theorem rule_7d9ddf058f06_5 (e : Evidence) (c : Claim) :
    review check_7d9ddf058f06_5 e c = .supported ↔ supported check_7d9ddf058f06_5 e c :=
  supported_iff check_7d9ddf058f06_5 e c
example : tests check_7d9ddf058f06_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第十七条（节选）　督导机构对在教育工作中取得显著成绩的单位和个人，可以建议有关部门给予表彰和奖励。
可选申请及提议
-/
def check_1a50c49f72fd_17 : Rule := ⟨"督导机构对在教育工作中取得显著成绩的单位和个人，", none, none, .request, "建议", "有关部门给予表彰和奖励"⟩
theorem rule_1a50c49f72fd_17 (e : Evidence) (c : Claim) :
    review check_1a50c49f72fd_17 e c = .supported ↔ supported check_1a50c49f72fd_17 e c :=
  supported_iff check_1a50c49f72fd_17 e c
example : tests check_1a50c49f72fd_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二十条（节选）　业主委员会无法召开会议的，街道办事处（镇人民政府）可以直接组织召开业主大会，
可选议事与提交程序
-/
def check_19c266686d9d_20 : Rule := ⟨"业主委员会无法召开会议的，街道办事处（镇人民政府）", none, some "直接", .convene, "组织召开", "业主大会"⟩
theorem rule_19c266686d9d_20 (e : Evidence) (c : Claim) :
    review check_19c266686d9d_20 e c = .supported ↔ supported check_19c266686d9d_20 e c :=
  supported_iff check_19c266686d9d_20 e c
example : tests check_19c266686d9d_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十六条（节选）　因重大疾病、意外事故等造成经济特别困难，没有能力缴交租金的承租家庭，可以申请特殊租金补助。
可选申请及提议
-/
def check_8714938a5e45_26 : Rule := ⟨"因重大疾病、意外事故等造成经济特别困难，没有能力缴交租金的承租家庭，", none, none, .request, "申请", "特殊租金补助"⟩
theorem rule_8714938a5e45_26 (e : Evidence) (c : Claim) :
    review check_8714938a5e45_26 e c = .supported ↔ supported check_8714938a5e45_26 e c :=
  supported_iff check_8714938a5e45_26 e c
example : tests check_8714938a5e45_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第五十一条（节选）　符合条件的低收入、中等偏下收入住房困难家庭，可以按照市人民政府规定申请租赁补贴。
可选申请及提议
-/
def check_8714938a5e45_51 : Rule := ⟨"符合条件的低收入、中等偏下收入住房困难家庭，", none, some "按照市人民政府规定", .request, "申请", "租赁补贴"⟩
theorem rule_8714938a5e45_51 (e : Evidence) (c : Claim) :
    review check_8714938a5e45_51 e c = .supported ↔ supported check_8714938a5e45_51 e c :=
  supported_iff check_8714938a5e45_51 e c
example : tests check_8714938a5e45_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
