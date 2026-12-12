import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十二条（节选）　市、县（市、区）人民政府可以利用待建土地、空闲厂区、边角空地、桥下空间等闲置建设用地设置临时停车场，
可选办理方式
-/
def check_03b784ddc9c4_12 : Rule := ⟨"市、县（市、区）人民政府", none, none, .method, "利用", "待建土地、空闲厂区、边角空地、桥下空间等闲置建设用地设置临时停车场"⟩
theorem rule_03b784ddc9c4_12 (e : Evidence) (c : Claim) :
    review check_03b784ddc9c4_12 e c = .supported ↔ supported check_03b784ddc9c4_12 e c :=
  supported_iff check_03b784ddc9c4_12 e c
example : tests check_03b784ddc9c4_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3cc0e546483a_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3cc0e546483a_32 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_32 e c = .supported ↔ supported check_3cc0e546483a_32 e c :=
  supported_iff check_3cc0e546483a_32 e c
example : tests check_3cc0e546483a_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十二条（节选）　有关专门委员会或者常务委员会工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_3cc0e546483a_42 : Rule := ⟨"有关专门委员会或者常务委员会工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会工作机构负责人列席会议"⟩
theorem rule_3cc0e546483a_42 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_42 e c = .supported ↔ supported check_3cc0e546483a_42 e c :=
  supported_iff check_3cc0e546483a_42 e c
example : tests check_3cc0e546483a_42 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第五十一条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_3cc0e546483a_51 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_3cc0e546483a_51 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_51 e c = .supported ↔ supported check_3cc0e546483a_51 e c :=
  supported_iff check_3cc0e546483a_51 e c
example : tests check_3cc0e546483a_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第五十二条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_3cc0e546483a_52 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3cc0e546483a_52 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_52 e c = .supported ↔ supported check_3cc0e546483a_52 e c :=
  supported_iff check_3cc0e546483a_52 e c
example : tests check_3cc0e546483a_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不交付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_3cc0e546483a_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不交付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3cc0e546483a_53 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_53 e c = .supported ↔ supported check_3cc0e546483a_53 e c :=
  supported_iff check_3cc0e546483a_53 e c
example : tests check_3cc0e546483a_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十四条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_3cc0e546483a_64 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_3cc0e546483a_64 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_64 e c = .supported ↔ supported check_3cc0e546483a_64 e c :=
  supported_iff check_3cc0e546483a_64 e c
example : tests check_3cc0e546483a_64 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十四条（节选）　已建成投入使用的多层住宅等建筑物的业主，可以申请加装电梯等附属设施，
可选申请及提议
-/
def check_28c886dec12c_34 : Rule := ⟨"已建成投入使用的多层住宅等建筑物的业主，", none, none, .request, "申请", "加装电梯等附属设施"⟩
theorem rule_28c886dec12c_34 (e : Evidence) (c : Claim) :
    review check_28c886dec12c_34 e c = .supported ↔ supported check_28c886dec12c_34 e c :=
  supported_iff check_28c886dec12c_34 e c
example : tests check_28c886dec12c_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十九条（节选）　市、县（市、区）人民政府分别负责调查较大事故、一般事故，可以直接组织事故调查组进行调查，
可选组织及规划
-/
def check_0919c8706069_59 : Rule := ⟨"市、县（市、区）人民政府分别负责调查较大事故、一般事故，", none, some "直接", .organization, "组织", "事故调查组进行调查"⟩
theorem rule_0919c8706069_59 (e : Evidence) (c : Claim) :
    review check_0919c8706069_59 e c = .supported ↔ supported check_0919c8706069_59 e c :=
  supported_iff check_0919c8706069_59 e c
example : tests check_0919c8706069_59 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十五条（节选）　根据适龄残疾儿童、少年的学习、生活能力，可以采取就近到普通学校入学、到特殊教育学校就读、送教上门或者远程教育等方式实施义务教育。
可选办理方式
-/
def check_2b8fd40a3316_25 : Rule := ⟨"根据适龄残疾儿童、少年的学习、生活能力，", none, none, .method, "采取", "就近到普通学校入学、到特殊教育学校就读、送教上门或者远程教育等方式实施义务教育"⟩
theorem rule_2b8fd40a3316_25 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_25 e c = .supported ↔ supported check_2b8fd40a3316_25 e c :=
  supported_iff check_2b8fd40a3316_25 e c
example : tests check_2b8fd40a3316_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十七条（节选）　造成人员死亡或者产生社会影响的一般火灾事故调查报告批复结案后，负责组织调查处理的县（市、区）人民政府可以组织开展火灾防范和整改措施落实情况评估工作。
可选组织及规划
-/
def check_95551916b0be_37 : Rule := ⟨"造成人员死亡或者产生社会影响的一般火灾事故调查报告批复结案后，负责组织调查处理的县（市、区）人民政府", none, none, .organization, "组织开展", "火灾防范和整改措施落实情况评估工作"⟩
theorem rule_95551916b0be_37 (e : Evidence) (c : Claim) :
    review check_95551916b0be_37 e c = .supported ↔ supported check_95551916b0be_37 e c :=
  supported_iff check_95551916b0be_37 e c
example : tests check_95551916b0be_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十七条（节选）　专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主书面提议对公共收益收支情况进行审计的，业主大会或者经授权的业主委员会可以决定委托有相应资质的第三方机构进行审计，
可选决策程序
-/
def check_f185a5f37f86_47 : Rule := ⟨"专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主书面提议对公共收益收支情况进行审计的，业主大会或者经授权的业主委员会", none, none, .decision, "决定", "委托有相应资质的第三方机构进行审计"⟩
theorem rule_f185a5f37f86_47 (e : Evidence) (c : Claim) :
    review check_f185a5f37f86_47 e c = .supported ↔ supported check_f185a5f37f86_47 e c :=
  supported_iff check_f185a5f37f86_47 e c
example : tests check_f185a5f37f86_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十四条（节选）　旧住宅小区改造整治中，经有利害关系的业主同意，并依法经自然资源和规划等行政主管部门批准，可以建设物业服务用房和一定比例的物业服务经营性用房。
可选组织及规划
-/
def check_f185a5f37f86_54 : Rule := ⟨"旧住宅小区改造整治中，经有利害关系的业主同意，并依法经自然资源和规划等行政主管部门批准，", some "经有利害关系的业主同意", none, .organization, "建设", "物业服务用房和一定比例的物业服务经营性用房"⟩
theorem rule_f185a5f37f86_54 (e : Evidence) (c : Claim) :
    review check_f185a5f37f86_54 e c = .supported ↔ supported check_f185a5f37f86_54 e c :=
  supported_iff check_f185a5f37f86_54 e c
example : tests check_f185a5f37f86_54 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十条（节选）　车站、机场、医院、学校、商场、宾馆、饭店等人员密集场所，电梯使用单位可以优先委托电梯生产单位实施维护保养，
可选委托、授权及邀请
-/
def check_47ce0af61449_30 : Rule := ⟨"车站、机场、医院、学校、商场、宾馆、饭店等人员密集场所，电梯使用单位", none, some "优先", .entrust, "委托", "电梯生产单位实施维护保养"⟩
theorem rule_47ce0af61449_30 (e : Evidence) (c : Claim) :
    review check_47ce0af61449_30 e c = .supported ↔ supported check_47ce0af61449_30 e c :=
  supported_iff check_47ce0af61449_30 e c
example : tests check_47ce0af61449_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
