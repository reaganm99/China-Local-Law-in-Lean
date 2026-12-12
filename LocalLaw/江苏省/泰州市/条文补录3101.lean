import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十六条（节选）　已建住宅小区内，经业主大会或者业主大会授权的业主委员会同意，可以通过改造、加装等方式建设车辆充电设施，
可选办理方式
-/
def check_c919c7221288_46 : Rule := ⟨"已建住宅小区内，经业主大会或者业主大会授权的业主委员会同意，", none, none, .method, "通过", "改造、加装等方式建设车辆充电设施"⟩
theorem rule_c919c7221288_46 (e : Evidence) (c : Claim) :
    review check_c919c7221288_46 e c = .supported ↔ supported check_c919c7221288_46 e c :=
  supported_iff check_c919c7221288_46 e c
example : tests check_c919c7221288_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十七条（节选）　起草地方性法规，可以成立由有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门和单位等参加的起草工作领导小组，
可选组织及规划
-/
def check_d069e9d7b926_17 : Rule := ⟨"起草地方性法规，", none, none, .organization, "成立", "由有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门和单位等参加的起草工作领导小组"⟩
theorem rule_d069e9d7b926_17 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_17 e c = .supported ↔ supported check_d069e9d7b926_17 e c :=
  supported_iff check_d069e9d7b926_17 e c
example : tests check_d069e9d7b926_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d069e9d7b926_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d069e9d7b926_30 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_30 e c = .supported ↔ supported check_d069e9d7b926_30 e c :=
  supported_iff check_d069e9d7b926_30 e c
example : tests check_d069e9d7b926_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十二条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d069e9d7b926_32 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d069e9d7b926_32 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_32 e c = .supported ↔ supported check_d069e9d7b926_32 e c :=
  supported_iff check_d069e9d7b926_32 e c
example : tests check_d069e9d7b926_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_d069e9d7b926_40 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_d069e9d7b926_40 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_40 e c = .supported ↔ supported check_d069e9d7b926_40 e c :=
  supported_iff check_d069e9d7b926_40 e c
example : tests check_d069e9d7b926_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十四条（节选）　有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_d069e9d7b926_44 : Rule := ⟨"有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会工作机构负责人列席会议"⟩
theorem rule_d069e9d7b926_44 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_44 e c = .supported ↔ supported check_d069e9d7b926_44 e c :=
  supported_iff check_d069e9d7b926_44 e c
example : tests check_d069e9d7b926_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_d069e9d7b926_54 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_d069e9d7b926_54 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_54 e c = .supported ↔ supported check_d069e9d7b926_54 e c :=
  supported_iff check_d069e9d7b926_54 e c
example : tests check_d069e9d7b926_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d069e9d7b926_55 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d069e9d7b926_55 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_55 e c = .supported ↔ supported check_d069e9d7b926_55 e c :=
  supported_iff check_d069e9d7b926_55 e c
example : tests check_d069e9d7b926_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d069e9d7b926_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d069e9d7b926_56 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_56 e c = .supported ↔ supported check_d069e9d7b926_56 e c :=
  supported_iff check_d069e9d7b926_56 e c
example : tests check_d069e9d7b926_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十九条（节选）　制定立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_d069e9d7b926_69 : Rule := ⟨"制定立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_d069e9d7b926_69 (e : Evidence) (c : Claim) :
    review check_d069e9d7b926_69 e c = .supported ↔ supported check_d069e9d7b926_69 e c :=
  supported_iff check_d069e9d7b926_69 e c
example : tests check_d069e9d7b926_69 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十九条（节选）　集体所有土地上的历史建筑和历史文化名镇、传统村落保护范围内的建筑物、构筑物，可以采用保留其原有集体建设用地性质的方式依法流转利用，
可选办理方式
-/
def check_906544868dc1_39 : Rule := ⟨"集体所有土地上的历史建筑和历史文化名镇、传统村落保护范围内的建筑物、构筑物，", none, none, .method, "采用", "保留其原有集体建设用地性质的方式依法流转利用"⟩
theorem rule_906544868dc1_39 (e : Evidence) (c : Claim) :
    review check_906544868dc1_39 e c = .supported ↔ supported check_906544868dc1_39 e c :=
  supported_iff check_906544868dc1_39 e c
example : tests check_906544868dc1_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第四十二条（节选）　承担文明行为规范与倡导工作职责的有关部门、单位，可以聘请文明行为监督员、劝导员，
可选委托、授权及邀请
-/
def check_d81e3b84bb66_42 : Rule := ⟨"承担文明行为规范与倡导工作职责的有关部门、单位，", none, none, .entrust, "聘请", "文明行为监督员、劝导员"⟩
theorem rule_d81e3b84bb66_42 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_42 e c = .supported ↔ supported check_d81e3b84bb66_42 e c :=
  supported_iff check_d81e3b84bb66_42 e c
example : tests check_d81e3b84bb66_42 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第三条（节选）　既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄可以延长至六十周岁。
可选决策程序
-/
def check_75d69d44958f_3 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_75d69d44958f_3 (e : Evidence) (c : Claim) :
    review check_75d69d44958f_3 e c = .supported ↔ supported check_75d69d44958f_3 e c :=
  supported_iff check_75d69d44958f_3 e c
example : tests check_75d69d44958f_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
