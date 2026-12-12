import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第六条（节选）　专项工作评议可以邀请有关人民代表大会代表列席，
可选委托、授权及邀请
-/
def check_015693da6be6_6 : Rule := ⟨"专项工作评议", none, none, .entrust, "邀请", "有关人民代表大会代表列席"⟩
theorem rule_015693da6be6_6 (e : Evidence) (c : Claim) :
    review check_015693da6be6_6 e c = .supported ↔ supported check_015693da6be6_6 e c :=
  supported_iff check_015693da6be6_6 e c
example : tests check_015693da6be6_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十四条（节选）　必要时自治区人民代表大会常务委员会可以邀请有关部门负责人和有关专家列席专项工作评议会议。
可选委托、授权及邀请
-/
def check_015693da6be6_14 : Rule := ⟨"必要时自治区人民代表大会常务委员会", none, none, .entrust, "邀请", "有关部门负责人和有关专家列席专项工作评议会议"⟩
theorem rule_015693da6be6_14 (e : Evidence) (c : Claim) :
    review check_015693da6be6_14 e c = .supported ↔ supported check_015693da6be6_14 e c :=
  supported_iff check_015693da6be6_14 e c
example : tests check_015693da6be6_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第九条（节选）　人大地区工作委员会召开委员会会议时，邀请地区行政公署及其有关部门、地区中级人民法院、地区检察分院负责人列席会议，根据需要可以邀请在本地区的全国人民代表大会代表和自治区人民代表大会代表、本地区县（市）人民代表大会常务委员会主任或副主任列席会议。
可选委托、授权及邀请
-/
def check_0e96f363da99_9 : Rule := ⟨"人大地区工作委员会召开委员会会议时，邀请地区行政公署及其有关部门、地区中级人民法院、地区检察分院负责人列席会议，根据需要", some "根据需要", none, .entrust, "邀请", "在本地区的全国人民代表大会代表和自治区人民代表大会代表、本地区县（市）人民代表大会常务委员会主任或副主任列席会议"⟩
theorem rule_0e96f363da99_9 (e : Evidence) (c : Claim) :
    review check_0e96f363da99_9 e c = .supported ↔ supported check_0e96f363da99_9 e c :=
  supported_iff check_0e96f363da99_9 e c
example : tests check_0e96f363da99_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第九条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_fa0928595963_9 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_fa0928595963_9 (e : Evidence) (c : Claim) :
    review check_fa0928595963_9 e c = .supported ↔ supported check_fa0928595963_9 e c :=
  supported_iff check_fa0928595963_9 e c
example : tests check_fa0928595963_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十条（节选）　主任会议认为必要时，可以邀请公民或者社会组织代表旁听常务委员会全体会议。
可选委托、授权及邀请
-/
def check_fa0928595963_10 : Rule := ⟨"主任会议认为必要时，", none, none, .entrust, "邀请", "公民或者社会组织代表旁听常务委员会全体会议"⟩
theorem rule_fa0928595963_10 (e : Evidence) (c : Claim) :
    review check_fa0928595963_10 e c = .supported ↔ supported check_fa0928595963_10 e c :=
  supported_iff check_fa0928595963_10 e c
example : tests check_fa0928595963_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十一条（节选）　常务委员会会议期间，常务委员会主任或者副主任可以召集列席会议的自治区人民代表大会代表、县（区）人民代表大会常务委员会负责人进行座谈。
可选议事与提交程序
-/
def check_fa0928595963_11 : Rule := ⟨"常务委员会会议期间，常务委员会主任或者副主任", none, none, .convene, "召集", "列席会议的自治区人民代表大会代表、县（区）人民代表大会常务委员会负责人进行座谈"⟩
theorem rule_fa0928595963_11 (e : Evidence) (c : Claim) :
    review check_fa0928595963_11 e c = .supported ↔ supported check_fa0928595963_11 e c :=
  supported_iff check_fa0928595963_11 e c
example : tests check_fa0928595963_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十三条（节选）　提出质询案的过半数常务委员会组成人员对受质询机关的答复不满意时，经主任会议决定，可以要求受质询机关再作答复。
可选申请及提议
-/
def check_fa0928595963_33 : Rule := ⟨"提出质询案的过半数常务委员会组成人员对受质询机关的答复不满意时，经主任会议决定，", some "经主任会议决定", none, .request, "要求", "受质询机关再作答复"⟩
theorem rule_fa0928595963_33 (e : Evidence) (c : Claim) :
    review check_fa0928595963_33 e c = .supported ↔ supported check_fa0928595963_33 e c :=
  supported_iff check_fa0928595963_33 e c
example : tests check_fa0928595963_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十七条（节选）　常务委员会会议对审议的议案，可以作出决议、决定。
可选决策程序
-/
def check_fa0928595963_37 : Rule := ⟨"常务委员会会议对审议的议案，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_fa0928595963_37 (e : Evidence) (c : Claim) :
    review check_fa0928595963_37 e c = .supported ↔ supported check_fa0928595963_37 e c :=
  supported_iff check_fa0928595963_37 e c
example : tests check_fa0928595963_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十七条（节选）　秘书处由秘书长和副秘书长若干人组成，可以设立若干工作机构。
可选组织及规划
-/
def check_e0f536742ce6_17 : Rule := ⟨"秘书处由秘书长和副秘书长若干人组成，", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_e0f536742ce6_17 (e : Evidence) (c : Claim) :
    review check_e0f536742ce6_17 e c = .supported ↔ supported check_e0f536742ce6_17 e c :=
  supported_iff check_e0f536742ce6_17 e c
example : tests check_e0f536742ce6_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十五条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_e0f536742ce6_25 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_e0f536742ce6_25 (e : Evidence) (c : Claim) :
    review check_e0f536742ce6_25 e c = .supported ↔ supported check_e0f536742ce6_25 e c :=
  supported_iff check_e0f536742ce6_25 e c
example : tests check_e0f536742ce6_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十五条（节选）　对重要的招商引资项目，可以指定专人为市场主体在企业注册、项目审批、生产要素兑现等方面提供服务。
可选委托、授权及邀请
-/
def check_dcc6233eef38_15 : Rule := ⟨"对重要的招商引资项目，", none, none, .entrust, "指定", "专人为市场主体在企业注册、项目审批、生产要素兑现等方面提供服务"⟩
theorem rule_dcc6233eef38_15 (e : Evidence) (c : Claim) :
    review check_dcc6233eef38_15 e c = .supported ↔ supported check_dcc6233eef38_15 e c :=
  supported_iff check_dcc6233eef38_15 e c
example : tests check_dcc6233eef38_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第十九条（节选）　国家安全机关依法执行紧急任务时，经出示相应证件或者凭国家安全部制发的特别通行标志，人员及所乘车辆可以享受通行便利。
可选办理方式
-/
def check_2e27e3878e01_19 : Rule := ⟨"国家安全机关依法执行紧急任务时，经出示相应证件或者凭国家安全部制发的特别通行标志，人员及所乘车辆", none, none, .method, "享受", "通行便利"⟩
theorem rule_2e27e3878e01_19 (e : Evidence) (c : Claim) :
    review check_2e27e3878e01_19 e c = .supported ↔ supported check_2e27e3878e01_19 e c :=
  supported_iff check_2e27e3878e01_19 e c
example : tests check_2e27e3878e01_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十五条（节选）　对于涉及重大案件或者特别复杂、疑难、特殊技术问题或者多个鉴定类别的司法鉴定事项，委托人可以委托司法鉴定协会组织协调多个司法鉴定机构进行鉴定。
可选委托、授权及邀请
-/
def check_81acc089d611_35 : Rule := ⟨"对于涉及重大案件或者特别复杂、疑难、特殊技术问题或者多个鉴定类别的司法鉴定事项，委托人", none, none, .entrust, "委托", "司法鉴定协会组织协调多个司法鉴定机构进行鉴定"⟩
theorem rule_81acc089d611_35 (e : Evidence) (c : Claim) :
    review check_81acc089d611_35 e c = .supported ↔ supported check_81acc089d611_35 e c :=
  supported_iff check_81acc089d611_35 e c
example : tests check_81acc089d611_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十三条（节选）　人大常委会的组成人员或办事机构可以提出对特定问题进行调查的建议以及调查委员会组成人员的名单，
可选申请及提议
-/
def check_89497bbd3ef3_13 : Rule := ⟨"人大常委会的组成人员或办事机构", none, none, .request, "提出", "对特定问题进行调查的建议以及调查委员会组成人员的名单"⟩
theorem rule_89497bbd3ef3_13 (e : Evidence) (c : Claim) :
    review check_89497bbd3ef3_13 e c = .supported ↔ supported check_89497bbd3ef3_13 e c :=
  supported_iff check_89497bbd3ef3_13 e c
example : tests check_89497bbd3ef3_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十六条（节选）　宜林宜草地可以采取先造后补、以奖代补、赎买租赁、以地换绿等方式开展植树种草。
可选办理方式
-/
def check_1c5e40ec8ca9_26 : Rule := ⟨"宜林宜草地", none, none, .method, "采取", "先造后补、以奖代补、赎买租赁、以地换绿等方式开展植树种草"⟩
theorem rule_1c5e40ec8ca9_26 (e : Evidence) (c : Claim) :
    review check_1c5e40ec8ca9_26 e c = .supported ↔ supported check_1c5e40ec8ca9_26 e c :=
  supported_iff check_1c5e40ec8ca9_26 e c
example : tests check_1c5e40ec8ca9_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十五条（节选）　成员行使选举权和表决权，因故不能亲自参加投票的，可以依法委托他人代为投票。
可选委托、授权及邀请
-/
def check_d65b11640eb8_15 : Rule := ⟨"成员行使选举权和表决权，因故不能亲自参加投票的，", none, some "依法", .entrust, "委托", "他人代为投票"⟩
theorem rule_d65b11640eb8_15 (e : Evidence) (c : Claim) :
    review check_d65b11640eb8_15 e c = .supported ↔ supported check_d65b11640eb8_15 e c :=
  supported_iff check_d65b11640eb8_15 e c
example : tests check_d65b11640eb8_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十三条（节选）　常委会可以邀请参加视察或者专题调研的人大代表列席会议，
可选委托、授权及邀请
-/
def check_f88e84215aea_13 : Rule := ⟨"常委会", none, none, .entrust, "邀请", "参加视察或者专题调研的人大代表列席会议"⟩
theorem rule_f88e84215aea_13 (e : Evidence) (c : Claim) :
    review check_f88e84215aea_13 e c = .supported ↔ supported check_f88e84215aea_13 e c :=
  supported_iff check_f88e84215aea_13 e c
example : tests check_f88e84215aea_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十八条（节选）　人大常委会开展专题询问前，可以组织开展专题调查研究，
可选组织及规划
-/
def check_f88e84215aea_38 : Rule := ⟨"人大常委会开展专题询问前，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_f88e84215aea_38 (e : Evidence) (c : Claim) :
    review check_f88e84215aea_38 e c = .supported ↔ supported check_f88e84215aea_38 e c :=
  supported_iff check_f88e84215aea_38 e c
example : tests check_f88e84215aea_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十八条（节选）　人大常委会听取和审议专项工作报告、开展执法检查、进行专题询问，根据需要，可以组织开展满意度测评。
可选组织及规划
-/
def check_f88e84215aea_48 : Rule := ⟨"人大常委会听取和审议专项工作报告、开展执法检查、进行专题询问，根据需要，", some "根据需要", none, .organization, "组织开展", "满意度测评"⟩
theorem rule_f88e84215aea_48 (e : Evidence) (c : Claim) :
    review check_f88e84215aea_48 e c = .supported ↔ supported check_f88e84215aea_48 e c :=
  supported_iff check_f88e84215aea_48 e c
example : tests check_f88e84215aea_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十条（节选）　藏族以外的其它少数民族聚居区，可以单独设立居民委员会，
可选组织及规划
-/
def check_67c994c5df06_10 : Rule := ⟨"藏族以外的其它少数民族聚居区，", none, some "单独", .organization, "设立", "居民委员会"⟩
theorem rule_67c994c5df06_10 (e : Evidence) (c : Claim) :
    review check_67c994c5df06_10 e c = .supported ↔ supported check_67c994c5df06_10 e c :=
  supported_iff check_67c994c5df06_10 e c
example : tests check_67c994c5df06_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十二条（节选）　其家属聚居的地区可以单独设立家属委员会，
可选组织及规划
-/
def check_67c994c5df06_22 : Rule := ⟨"其家属聚居的地区", none, some "单独", .organization, "设立", "家属委员会"⟩
theorem rule_67c994c5df06_22 (e : Evidence) (c : Claim) :
    review check_67c994c5df06_22 e c = .supported ↔ supported check_67c994c5df06_22 e c :=
  supported_iff check_67c994c5df06_22 e c
example : tests check_67c994c5df06_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十九条（节选）　用人单位当年新增就业岗位招用就业困难人员，与其签订1年以上劳动合同，并按规定缴纳社会保险费的，可以申请社会保险补贴。
可选申请及提议
-/
def check_c2c340bb3ca0_29 : Rule := ⟨"用人单位当年新增就业岗位招用就业困难人员，与其签订1年以上劳动合同，并按规定缴纳社会保险费的，", none, none, .request, "申请", "社会保险补贴"⟩
theorem rule_c2c340bb3ca0_29 (e : Evidence) (c : Claim) :
    review check_c2c340bb3ca0_29 e c = .supported ↔ supported check_c2c340bb3ca0_29 e c :=
  supported_iff check_c2c340bb3ca0_29 e c
example : tests check_c2c340bb3ca0_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十三条（节选）　各级各类档案馆可以实行档案异地备份。
可选办理方式
-/
def check_2baa97a9bbce_33 : Rule := ⟨"各级各类档案馆", none, none, .method, "实行", "档案异地备份"⟩
theorem rule_2baa97a9bbce_33 (e : Evidence) (c : Claim) :
    review check_2baa97a9bbce_33 e c = .supported ↔ supported check_2baa97a9bbce_33 e c :=
  supported_iff check_2baa97a9bbce_33 e c
example : tests check_2baa97a9bbce_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十七条（节选）　消费者受上述承诺引导而购买商品或者接受服务的，消费者可以要求经营者将该承诺作为约定的内容。
可选申请及提议
-/
def check_eb986fca3ed3_17 : Rule := ⟨"消费者受上述承诺引导而购买商品或者接受服务的，消费者", none, none, .request, "要求", "经营者将该承诺作为约定的内容"⟩
theorem rule_eb986fca3ed3_17 (e : Evidence) (c : Claim) :
    review check_eb986fca3ed3_17 e c = .supported ↔ supported check_eb986fca3ed3_17 e c :=
  supported_iff check_eb986fca3ed3_17 e c
example : tests check_eb986fca3ed3_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第八条（节选）　对投资利用荒水、荒滩和低洼荒地发展水产养殖业的，坚持谁开发、谁受益的原则，开发后的土地可以依法确定给开发单位或个人使用，
可选决策程序
-/
def check_aa2f8c3a4e9c_8 : Rule := ⟨"对投资利用荒水、荒滩和低洼荒地发展水产养殖业的，坚持谁开发、谁受益的原则，开发后的土地", none, some "依法", .decision, "确定", "给开发单位或个人使用"⟩
theorem rule_aa2f8c3a4e9c_8 (e : Evidence) (c : Claim) :
    review check_aa2f8c3a4e9c_8 e c = .supported ↔ supported check_aa2f8c3a4e9c_8 e c :=
  supported_iff check_aa2f8c3a4e9c_8 e c
example : tests check_aa2f8c3a4e9c_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十八条（节选）　红十字会可以依法设立基金会或者专项基金，
可选组织及规划
-/
def check_6a78d5be8e88_18 : Rule := ⟨"红十字会", none, some "依法", .organization, "设立", "基金会或者专项基金"⟩
theorem rule_6a78d5be8e88_18 (e : Evidence) (c : Claim) :
    review check_6a78d5be8e88_18 e c = .supported ↔ supported check_6a78d5be8e88_18 e c :=
  supported_iff check_6a78d5be8e88_18 e c
example : tests check_6a78d5be8e88_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十六条（节选）　老年人与家庭成员因赡养、扶养或者住房、财产发生纠纷，可以要求家庭成员所在单位或者居民委员会、村民委员会调解，
可选申请及提议
-/
def check_d526e8aaf9ea_26 : Rule := ⟨"老年人与家庭成员因赡养、扶养或者住房、财产发生纠纷，", none, none, .request, "要求", "家庭成员所在单位或者居民委员会、村民委员会调解"⟩
theorem rule_d526e8aaf9ea_26 (e : Evidence) (c : Claim) :
    review check_d526e8aaf9ea_26 e c = .supported ↔ supported check_d526e8aaf9ea_26 e c :=
  supported_iff check_d526e8aaf9ea_26 e c
example : tests check_d526e8aaf9ea_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第七条（节选）　初中、高中及高等学校，可以按照教育行政部门的统筹规划，开展面向社会不同层次、多种形式的职业教育。
可选组织及规划
-/
def check_35d7427320a8_7 : Rule := ⟨"初中、高中及高等学校，", none, some "按照教育行政部门的统筹规划", .organization, "开展", "面向社会不同层次、多种形式的职业教育"⟩
theorem rule_35d7427320a8_7 (e : Evidence) (c : Claim) :
    review check_35d7427320a8_7 e c = .supported ↔ supported check_35d7427320a8_7 e c :=
  supported_iff check_35d7427320a8_7 e c
example : tests check_35d7427320a8_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十条（节选）　主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，可能对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，
可选决策程序
-/
def check_c081b77cdcfa_10 : Rule := ⟨"主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，可能对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的时间、地点、路线"⟩
theorem rule_c081b77cdcfa_10 (e : Evidence) (c : Claim) :
    review check_c081b77cdcfa_10 e c = .supported ↔ supported check_c081b77cdcfa_10 e c :=
  supported_iff check_c081b77cdcfa_10 e c
example : tests check_c081b77cdcfa_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十二条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请，
可选决策程序
-/
def check_c081b77cdcfa_12 : Rule := ⟨"集会、游行、示威的负责人在提出申请后接到主管机关通知前，", none, none, .decision, "撤回", "申请"⟩
theorem rule_c081b77cdcfa_12 (e : Evidence) (c : Claim) :
    review check_c081b77cdcfa_12 e c = .supported ↔ supported check_c081b77cdcfa_12 e c :=
  supported_iff check_c081b77cdcfa_12 e c
example : tests check_c081b77cdcfa_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十六条（节选）　对非物质文化遗产代表性项目相对集中、特色鲜明、形式和内涵保持完整的特定区域，县级以上人民政府文化主管部门可以制定专项保护规划，
可选组织及规划
-/
def check_2f78473c90f6_26 : Rule := ⟨"对非物质文化遗产代表性项目相对集中、特色鲜明、形式和内涵保持完整的特定区域，县级以上人民政府文化主管部门", none, none, .organization, "制定", "专项保护规划"⟩
theorem rule_2f78473c90f6_26 (e : Evidence) (c : Claim) :
    review check_2f78473c90f6_26 e c = .supported ↔ supported check_2f78473c90f6_26 e c :=
  supported_iff check_2f78473c90f6_26 e c
example : tests check_2f78473c90f6_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十三条（节选）　县级以上行政区域可以依法设立志愿服务联合会，
可选组织及规划
-/
def check_4981980315b6_13 : Rule := ⟨"县级以上行政区域", none, some "依法", .organization, "设立", "志愿服务联合会"⟩
theorem rule_4981980315b6_13 (e : Evidence) (c : Claim) :
    review check_4981980315b6_13 e c = .supported ↔ supported check_4981980315b6_13 e c :=
  supported_iff check_4981980315b6_13 e c
example : tests check_4981980315b6_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四十八条（节选）　在文物相对集中或者有重要文物的乡镇，可以设置基层文物保护组织或者专（兼）职文物保护管理人员。
可选组织及规划
-/
def check_51bd77633b37_48 : Rule := ⟨"在文物相对集中或者有重要文物的乡镇，", none, none, .organization, "设置", "基层文物保护组织或者专（兼）职文物保护管理人员"⟩
theorem rule_51bd77633b37_48 (e : Evidence) (c : Claim) :
    review check_51bd77633b37_48 e c = .supported ↔ supported check_51bd77633b37_48 e c :=
  supported_iff check_51bd77633b37_48 e c
example : tests check_51bd77633b37_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十九条（节选）　旅游景区(点)可以实行淡、旺季门票价格。
可选办理方式
-/
def check_88912db05c36_69 : Rule := ⟨"旅游景区(点)", none, none, .method, "实行", "淡、旺季门票价格"⟩
theorem rule_88912db05c36_69 (e : Evidence) (c : Claim) :
    review check_88912db05c36_69 e c = .supported ↔ supported check_88912db05c36_69 e c :=
  supported_iff check_88912db05c36_69 e c
example : tests check_88912db05c36_69 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十九条（节选）　在确保水利工程安全及其功能不变和资产保值增值的前提下，对国家所有的经营性水利工程可以实行股份合作经营；
可选办理方式
-/
def check_f40b13485c62_29 : Rule := ⟨"在确保水利工程安全及其功能不变和资产保值增值的前提下，对国家所有的经营性水利工程", none, none, .method, "实行", "股份合作经营"⟩
theorem rule_f40b13485c62_29 (e : Evidence) (c : Claim) :
    review check_f40b13485c62_29 e c = .supported ↔ supported check_f40b13485c62_29 e c :=
  supported_iff check_f40b13485c62_29 e c
example : tests check_f40b13485c62_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十三条（节选）　立法建议项目的论证可以邀请相关领域专家学者、实务工作者、人民代表大会代表和有关单位负责人参加。
可选委托、授权及邀请
-/
def check_53969ad9ee78_13 : Rule := ⟨"立法建议项目的论证", none, none, .entrust, "邀请", "相关领域专家学者、实务工作者、人民代表大会代表和有关单位负责人参加"⟩
theorem rule_53969ad9ee78_13 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_13 e c = .supported ↔ supported check_53969ad9ee78_13 e c :=
  supported_iff check_53969ad9ee78_13 e c
example : tests check_53969ad9ee78_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十六条（节选）　列入自治区人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_53969ad9ee78_26 : Rule := ⟨"列入自治区人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_53969ad9ee78_26 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_26 e c = .supported ↔ supported check_53969ad9ee78_26 e c :=
  supported_iff check_53969ad9ee78_26 e c
example : tests check_53969ad9ee78_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_53969ad9ee78_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_53969ad9ee78_28 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_28 e c = .supported ↔ supported check_53969ad9ee78_28 e c :=
  supported_iff check_53969ad9ee78_28 e c
example : tests check_53969ad9ee78_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十二条（节选）　常务委员会会议审议法规案，可以邀请有关的自治区人民代表大会代表、自治区人民代表大会常务委员会立法咨询专家库专家列席会议，
可选委托、授权及邀请
-/
def check_53969ad9ee78_42 : Rule := ⟨"常务委员会会议审议法规案，", none, none, .entrust, "邀请", "有关的自治区人民代表大会代表、自治区人民代表大会常务委员会立法咨询专家库专家列席会议"⟩
theorem rule_53969ad9ee78_42 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_42 e c = .supported ↔ supported check_53969ad9ee78_42 e c :=
  supported_iff check_53969ad9ee78_42 e c
example : tests check_53969ad9ee78_42 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十七条（节选）　小型非国家出资企业、个体经济组织集中的区域，可以建立区域、行业职工代表大会制度。
可选组织及规划
-/
def check_573444d651a1_27 : Rule := ⟨"小型非国家出资企业、个体经济组织集中的区域，", none, none, .organization, "建立", "区域、行业职工代表大会制度"⟩
theorem rule_573444d651a1_27 (e : Evidence) (c : Claim) :
    review check_573444d651a1_27 e c = .supported ↔ supported check_573444d651a1_27 e c :=
  supported_iff check_573444d651a1_27 e c
example : tests check_573444d651a1_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十一条（节选）　县级以上人民代表大会会议期间，本级人民代表大会主席团、常务委员会、本级人民政府、本级人民代表大会各专门委员会、各代表团、代表十人以上联名可以依法提出修正本级预算草案的议案。
可选申请及提议
-/
def check_fff913ea8e78_21 : Rule := ⟨"县级以上人民代表大会会议期间，本级人民代表大会主席团、常务委员会、本级人民政府、本级人民代表大会各专门委员会、各代表团、代表十人以上联名", none, some "依法", .request, "提出", "修正本级预算草案的议案"⟩
theorem rule_fff913ea8e78_21 (e : Evidence) (c : Claim) :
    review check_fff913ea8e78_21 e c = .supported ↔ supported check_fff913ea8e78_21 e c :=
  supported_iff check_fff913ea8e78_21 e c
example : tests check_fff913ea8e78_21 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十五条（节选）　县级以上人民代表大会常务委员会听取和审议本级人民政府提出的审计查出问题整改情况报告时，可以要求被审计单位报告本单位的审计查出问题的整改情况，
可选申请及提议
-/
def check_fff913ea8e78_45 : Rule := ⟨"县级以上人民代表大会常务委员会听取和审议本级人民政府提出的审计查出问题整改情况报告时，", none, none, .request, "要求", "被审计单位报告本单位的审计查出问题的整改情况"⟩
theorem rule_fff913ea8e78_45 (e : Evidence) (c : Claim) :
    review check_fff913ea8e78_45 e c = .supported ↔ supported check_fff913ea8e78_45 e c :=
  supported_iff check_fff913ea8e78_45 e c
example : tests check_fff913ea8e78_45 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
