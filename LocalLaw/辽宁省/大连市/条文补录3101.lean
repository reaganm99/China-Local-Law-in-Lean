import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第三十条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人大代表参加。
可选委托、授权及邀请
-/
def check_36c6976a8d08_30 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表参加"⟩
theorem rule_36c6976a8d08_30 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_30 e c = .supported ↔ supported check_36c6976a8d08_30 e c :=
  supported_iff check_36c6976a8d08_30 e c
example : tests check_36c6976a8d08_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第三十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_36c6976a8d08_36 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_36c6976a8d08_36 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_36 e c = .supported ↔ supported check_36c6976a8d08_36 e c :=
  supported_iff check_36c6976a8d08_36 e c
example : tests check_36c6976a8d08_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第三十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_36c6976a8d08_38 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人大代表的意见进一步审议"⟩
theorem rule_36c6976a8d08_38 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_38 e c = .supported ↔ supported check_36c6976a8d08_38 e c :=
  supported_iff check_36c6976a8d08_38 e c
example : tests check_36c6976a8d08_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六十二条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_36c6976a8d08_62 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_36c6976a8d08_62 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_62 e c = .supported ↔ supported check_36c6976a8d08_62 e c :=
  supported_iff check_36c6976a8d08_62 e c
example : tests check_36c6976a8d08_62 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六十三条（节选）　常务委员会会议审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该法规的必要性、可行性等方面存在重大问题，可以提出搁置审议的动议，
可选申请及提议
-/
def check_36c6976a8d08_63 : Rule := ⟨"常务委员会会议审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该法规的必要性、可行性等方面存在重大问题，", none, none, .request, "提出", "搁置审议的动议"⟩
theorem rule_36c6976a8d08_63 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_63 e c = .supported ↔ supported check_36c6976a8d08_63 e c :=
  supported_iff check_36c6976a8d08_63 e c
example : tests check_36c6976a8d08_63 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六十四条（节选）　法规案搁置审议满两年的，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_36c6976a8d08_64 : Rule := ⟨"法规案搁置审议满两年的，或者因暂不付表决满两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_36c6976a8d08_64 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_64 e c = .supported ↔ supported check_36c6976a8d08_64 e c :=
  supported_iff check_36c6976a8d08_64 e c
example : tests check_36c6976a8d08_64 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十三条（节选）　市人大常委会讨论、决定重大事项前，主任会议可以组织市人大常委会组成人员、人大代表视察或者调查研究，
可选组织及规划
-/
def check_99d4e1d7223e_13 : Rule := ⟨"市人大常委会讨论、决定重大事项前，主任会议", none, none, .organization, "组织", "市人大常委会组成人员、人大代表视察或者调查研究"⟩
theorem rule_99d4e1d7223e_13 (e : Evidence) (c : Claim) :
    review check_99d4e1d7223e_13 e c = .supported ↔ supported check_99d4e1d7223e_13 e c :=
  supported_iff check_99d4e1d7223e_13 e c
example : tests check_99d4e1d7223e_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十五条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以提出调整意见，
可选申请及提议
-/
def check_212099df0f53_15 : Rule := ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", none, none, .request, "提出", "调整意见"⟩
theorem rule_212099df0f53_15 (e : Evidence) (c : Claim) :
    review check_212099df0f53_15 e c = .supported ↔ supported check_212099df0f53_15 e c :=
  supported_iff check_212099df0f53_15 e c
example : tests check_212099df0f53_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十九条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_212099df0f53_29 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_212099df0f53_29 (e : Evidence) (c : Claim) :
    review check_212099df0f53_29 e c = .supported ↔ supported check_212099df0f53_29 e c :=
  supported_iff check_212099df0f53_29 e c
example : tests check_212099df0f53_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十八条（节选）　市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_212099df0f53_38 : Rule := ⟨"市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_212099df0f53_38 (e : Evidence) (c : Claim) :
    review check_212099df0f53_38 e c = .supported ↔ supported check_212099df0f53_38 e c :=
  supported_iff check_212099df0f53_38 e c
example : tests check_212099df0f53_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十七条（节选）　市人民代表大会进行预选时，可以举行大会全体会议进行，
可选议事与提交程序
-/
def check_212099df0f53_47 : Rule := ⟨"市人民代表大会进行预选时，", none, none, .convene, "举行", "大会全体会议进行"⟩
theorem rule_212099df0f53_47 (e : Evidence) (c : Claim) :
    review check_212099df0f53_47 e c = .supported ↔ supported check_212099df0f53_47 e c :=
  supported_iff check_212099df0f53_47 e c
example : tests check_212099df0f53_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十七条（节选）　市人民代表大会认为必要时，可以组织特定问题的调查委员会。
可选组织及规划
-/
def check_212099df0f53_57 : Rule := ⟨"市人民代表大会认为必要时，", none, none, .organization, "组织", "特定问题的调查委员会"⟩
theorem rule_212099df0f53_57 (e : Evidence) (c : Claim) :
    review check_212099df0f53_57 e c = .supported ↔ supported check_212099df0f53_57 e c :=
  supported_iff check_212099df0f53_57 e c
example : tests check_212099df0f53_57 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十条（节选）　用户改动用热设施或者改变用热热量、用热用途，可以委托供热单位进行。
可选委托、授权及邀请
-/
def check_374104cb7bb5_30 : Rule := ⟨"用户改动用热设施或者改变用热热量、用热用途，", none, none, .entrust, "委托", "供热单位进行"⟩
theorem rule_374104cb7bb5_30 (e : Evidence) (c : Claim) :
    review check_374104cb7bb5_30 e c = .supported ↔ supported check_374104cb7bb5_30 e c :=
  supported_iff check_374104cb7bb5_30 e c
example : tests check_374104cb7bb5_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十一条（节选）　从事科技中介服务的单位和个人，符合条件的，可以按照规定申请大连市民营和中小企业发展专项基金支持。
可选申请及提议
-/
def check_48f4f5e7cbf3_11 : Rule := ⟨"从事科技中介服务的单位和个人，符合条件的，", none, some "按照规定", .request, "申请", "大连市民营和中小企业发展专项基金支持"⟩
theorem rule_48f4f5e7cbf3_11 (e : Evidence) (c : Claim) :
    review check_48f4f5e7cbf3_11 e c = .supported ↔ supported check_48f4f5e7cbf3_11 e c :=
  supported_iff check_48f4f5e7cbf3_11 e c
example : tests check_48f4f5e7cbf3_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十四条（节选）　华侨在本市从事专业技术工作的，可以参加专业技术职务任职资格评审和专业技术人员资格考试，
可选议事与提交程序
-/
def check_54ae7fbd9045_14 : Rule := ⟨"华侨在本市从事专业技术工作的，", none, none, .convene, "参加", "专业技术职务任职资格评审和专业技术人员资格考试"⟩
theorem rule_54ae7fbd9045_14 (e : Evidence) (c : Claim) :
    review check_54ae7fbd9045_14 e c = .supported ↔ supported check_54ae7fbd9045_14 e c :=
  supported_iff check_54ae7fbd9045_14 e c
example : tests check_54ae7fbd9045_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十九条（节选）　华侨在本市居住期间，因自然灾害或者意外事件,导致基本生活出现严重困难的，可以依法申请社会救助，
可选申请及提议
-/
def check_54ae7fbd9045_19 : Rule := ⟨"华侨在本市居住期间，因自然灾害或者意外事件,导致基本生活出现严重困难的，", none, some "依法", .request, "申请", "社会救助"⟩
theorem rule_54ae7fbd9045_19 (e : Evidence) (c : Claim) :
    review check_54ae7fbd9045_19 e c = .supported ↔ supported check_54ae7fbd9045_19 e c :=
  supported_iff check_54ae7fbd9045_19 e c
example : tests check_54ae7fbd9045_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十六条（节选）　华侨回国创新创业，可以按照规定参与本市人才创新创业类的计划或者项目，
可选组织及规划
-/
def check_54ae7fbd9045_26 : Rule := ⟨"华侨回国创新创业，", none, some "按照规定", .organization, "参与", "本市人才创新创业类的计划或者项目"⟩
theorem rule_54ae7fbd9045_26 (e : Evidence) (c : Claim) :
    review check_54ae7fbd9045_26 e c = .supported ↔ supported check_54ae7fbd9045_26 e c :=
  supported_iff check_54ae7fbd9045_26 e c
example : tests check_54ae7fbd9045_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十二条（节选）　市场开办者可以采取招投标、拍卖或者双方协议的方式出售或者租赁商位，
可选办理方式
-/
def check_ba7d9dd75abb_12 : Rule := ⟨"市场开办者", none, none, .method, "采取", "招投标、拍卖或者双方协议的方式出售或者租赁商位"⟩
theorem rule_ba7d9dd75abb_12 (e : Evidence) (c : Claim) :
    review check_ba7d9dd75abb_12 e c = .supported ↔ supported check_ba7d9dd75abb_12 e c :=
  supported_iff check_ba7d9dd75abb_12 e c
example : tests check_ba7d9dd75abb_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第八条（节选）　餐饮服务场所、住宿休息服务场所和公共娱乐场所可以设置室内吸烟室。
可选组织及规划
-/
def check_5201e509f8de_8 : Rule := ⟨"餐饮服务场所、住宿休息服务场所和公共娱乐场所", none, none, .organization, "设置", "室内吸烟室"⟩
theorem rule_5201e509f8de_8 (e : Evidence) (c : Claim) :
    review check_5201e509f8de_8 e c = .supported ↔ supported check_5201e509f8de_8 e c :=
  supported_iff check_5201e509f8de_8 e c
example : tests check_5201e509f8de_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第三十一条（节选）　海域使用金可以依法申请减缴或者免缴。
可选申请及提议
-/
def check_b0d9c219fc9c_31 : Rule := ⟨"海域使用金", none, some "依法", .request, "申请", "减缴或者免缴"⟩
theorem rule_b0d9c219fc9c_31 (e : Evidence) (c : Claim) :
    review check_b0d9c219fc9c_31 e c = .supported ↔ supported check_b0d9c219fc9c_31 e c :=
  supported_iff check_b0d9c219fc9c_31 e c
example : tests check_b0d9c219fc9c_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十五条（节选）　国家、省环境质量标准和污染物排放标准未作规定的项目，市人民政府可以根据本市环境质量状况，提请省人民政府制定并组织实施。
可选议事与提交程序
-/
def check_320925f3caed_15 : Rule := ⟨"国家、省环境质量标准和污染物排放标准未作规定的项目，市人民政府", none, some "根据本市环境质量状况", .convene, "提请", "省人民政府制定并组织实施"⟩
theorem rule_320925f3caed_15 (e : Evidence) (c : Claim) :
    review check_320925f3caed_15 e c = .supported ↔ supported check_320925f3caed_15 e c :=
  supported_iff check_320925f3caed_15 e c
example : tests check_320925f3caed_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
