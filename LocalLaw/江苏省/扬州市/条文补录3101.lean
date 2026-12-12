import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十二条（节选）　扬州古城内私有产权的传统民居，经批准按照扬州古城传统格局和历史风貌要求修缮、改建的，市人民政府或者所在地的区人民政府、蜀冈-瘦西湖风景名胜区管理委员会可以给予技术支持和适当资金补助。
可选办理方式
-/
def check_234192e19514_32 : Rule := ⟨"扬州古城内私有产权的传统民居，经批准按照扬州古城传统格局和历史风貌要求修缮、改建的，市人民政府或者所在地的区人民政府、蜀冈-瘦西湖风景名胜区管理委员会", none, none, .method, "给予", "技术支持和适当资金补助"⟩
theorem rule_234192e19514_32 (e : Evidence) (c : Claim) :
    review check_234192e19514_32 e c = .supported ↔ supported check_234192e19514_32 e c :=
  supported_iff check_234192e19514_32 e c
example : tests check_234192e19514_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十条（节选）　电梯维护保养可以实行线上检查维护和现场维护保养相结合的维护保养模式。
可选办理方式
-/
def check_a3a0b2eb69ac_30 : Rule := ⟨"电梯维护保养", none, none, .method, "实行", "线上检查维护和现场维护保养相结合的维护保养模式"⟩
theorem rule_a3a0b2eb69ac_30 (e : Evidence) (c : Claim) :
    review check_a3a0b2eb69ac_30 e c = .supported ↔ supported check_a3a0b2eb69ac_30 e c :=
  supported_iff check_a3a0b2eb69ac_30 e c
example : tests check_a3a0b2eb69ac_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十九条（节选）　列入会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3416fc61315e_29 : Rule := ⟨"列入会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3416fc61315e_29 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_29 e c = .supported ↔ supported check_3416fc61315e_29 e c :=
  supported_iff check_3416fc61315e_29 e c
example : tests check_3416fc61315e_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3416fc61315e_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3416fc61315e_31 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_31 e c = .supported ↔ supported check_3416fc61315e_31 e c :=
  supported_iff check_3416fc61315e_31 e c
example : tests check_3416fc61315e_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_3416fc61315e_40 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_3416fc61315e_40 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_40 e c = .supported ↔ supported check_3416fc61315e_40 e c :=
  supported_iff check_3416fc61315e_40 e c
example : tests check_3416fc61315e_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十四条（节选）　有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_3416fc61315e_44 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议"⟩
theorem rule_3416fc61315e_44 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_44 e c = .supported ↔ supported check_3416fc61315e_44 e c :=
  supported_iff check_3416fc61315e_44 e c
example : tests check_3416fc61315e_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十五条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_3416fc61315e_55 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_3416fc61315e_55 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_55 e c = .supported ↔ supported check_3416fc61315e_55 e c :=
  supported_iff check_3416fc61315e_55 e c
example : tests check_3416fc61315e_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_3416fc61315e_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3416fc61315e_56 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_56 e c = .supported ↔ supported check_3416fc61315e_56 e c :=
  supported_iff check_3416fc61315e_56 e c
example : tests check_3416fc61315e_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十六条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_3416fc61315e_76 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_3416fc61315e_76 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_76 e c = .supported ↔ supported check_3416fc61315e_76 e c :=
  supported_iff check_3416fc61315e_76 e c
example : tests check_3416fc61315e_76 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十六条（节选）　在不影响使用功能的前提下，可以依法利用符合条件的城市广场、公园绿地、学校操场、公交场站等场所的地下空间建设公共停车场。
可选办理方式
-/
def check_0512061ac914_16 : Rule := ⟨"在不影响使用功能的前提下，", none, some "依法", .method, "利用", "符合条件的城市广场、公园绿地、学校操场、公交场站等场所的地下空间建设公共停车场"⟩
theorem rule_0512061ac914_16 (e : Evidence) (c : Claim) :
    review check_0512061ac914_16 e c = .supported ↔ supported check_0512061ac914_16 e c :=
  supported_iff check_0512061ac914_16 e c
example : tests check_0512061ac914_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第六条（节选）　村（居）民委员会可以依法组织制定有关畜禽养殖污染防治的村规民约（居民公约），
可选组织及规划
-/
def check_71acaa7a4db3_6 : Rule := ⟨"村（居）民委员会", none, some "依法", .organization, "组织", "制定有关畜禽养殖污染防治的村规民约（居民公约）"⟩
theorem rule_71acaa7a4db3_6 (e : Evidence) (c : Claim) :
    review check_71acaa7a4db3_6 e c = .supported ↔ supported check_71acaa7a4db3_6 e c :=
  supported_iff check_71acaa7a4db3_6 e c
example : tests check_71acaa7a4db3_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
