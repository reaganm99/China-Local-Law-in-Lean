import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第二十六条（节选）　对符合条件的人才，市公共人才服务平台可以无偿提供相关人事档案、关系代理服务。
可选办理方式
-/
def check_cc1e4a14e134_26 : Rule := ⟨"对符合条件的人才，市公共人才服务平台", none, some "无偿", .method, "提供", "相关人事档案、关系代理服务"⟩
theorem rule_cc1e4a14e134_26 (e : Evidence) (c : Claim) :
    review check_cc1e4a14e134_26 e c = .supported ↔ supported check_cc1e4a14e134_26 e c :=
  supported_iff check_cc1e4a14e134_26 e c
example : tests check_cc1e4a14e134_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十条（节选）　社会资本投资建设的运营服务机构，符合条件的，可以给予财政资金补贴。
可选办理方式
-/
def check_cc1e4a14e134_40 : Rule := ⟨"社会资本投资建设的运营服务机构，符合条件的，", none, none, .method, "给予", "财政资金补贴"⟩
theorem rule_cc1e4a14e134_40 (e : Evidence) (c : Claim) :
    review check_cc1e4a14e134_40 e c = .supported ↔ supported check_cc1e4a14e134_40 e c :=
  supported_iff check_cc1e4a14e134_40 e c
example : tests check_cc1e4a14e134_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十三条（节选）　科技成果可以通过协议定价、技术市场挂牌交易、拍卖等方式转让转化。
可选办理方式
-/
def check_cc1e4a14e134_43 : Rule := ⟨"科技成果", none, none, .method, "通过", "协议定价、技术市场挂牌交易、拍卖等方式转让转化"⟩
theorem rule_cc1e4a14e134_43 (e : Evidence) (c : Claim) :
    review check_cc1e4a14e134_43 e c = .supported ↔ supported check_cc1e4a14e134_43 e c :=
  supported_iff check_cc1e4a14e134_43 e c
example : tests check_cc1e4a14e134_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十九条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_b88b5d80b6ad_19 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_b88b5d80b6ad_19 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_19 e c = .supported ↔ supported check_b88b5d80b6ad_19 e c :=
  supported_iff check_b88b5d80b6ad_19 e c
example : tests check_b88b5d80b6ad_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十条（节选）　市人民代表大会专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b88b5d80b6ad_20 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b88b5d80b6ad_20 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_20 e c = .supported ↔ supported check_b88b5d80b6ad_20 e c :=
  supported_iff check_b88b5d80b6ad_20 e c
example : tests check_b88b5d80b6ad_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b88b5d80b6ad_27 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b88b5d80b6ad_27 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_27 e c = .supported ↔ supported check_b88b5d80b6ad_27 e c :=
  supported_iff check_b88b5d80b6ad_27 e c
example : tests check_b88b5d80b6ad_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b88b5d80b6ad_29 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_b88b5d80b6ad_29 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_29 e c = .supported ↔ supported check_b88b5d80b6ad_29 e c :=
  supported_iff check_b88b5d80b6ad_29 e c
example : tests check_b88b5d80b6ad_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十九条（节选）　市人民代表大会常务委员会主任会议向常务委员会提出地方性法规案，可以委托常务委员会工作机构作说明。
可选委托、授权及邀请
-/
def check_b88b5d80b6ad_39 : Rule := ⟨"市人民代表大会常务委员会主任会议向常务委员会提出地方性法规案，", none, none, .entrust, "委托", "常务委员会工作机构作说明"⟩
theorem rule_b88b5d80b6ad_39 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_39 e c = .supported ↔ supported check_b88b5d80b6ad_39 e c :=
  supported_iff check_b88b5d80b6ad_39 e c
example : tests check_b88b5d80b6ad_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十四条（节选）　市人民代表大会常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b88b5d80b6ad_44 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b88b5d80b6ad_44 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_44 e c = .supported ↔ supported check_b88b5d80b6ad_44 e c :=
  supported_iff check_b88b5d80b6ad_44 e c
example : tests check_b88b5d80b6ad_44 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十三条（节选）　法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b88b5d80b6ad_53 : Rule := ⟨"法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b88b5d80b6ad_53 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_53 e c = .supported ↔ supported check_b88b5d80b6ad_53 e c :=
  supported_iff check_b88b5d80b6ad_53 e c
example : tests check_b88b5d80b6ad_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经市人民代表大会常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_b88b5d80b6ad_54 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经市人民代表大会常务委员会主任会议决定，", some "经市人民代表大会常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b88b5d80b6ad_54 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_54 e c = .supported ↔ supported check_b88b5d80b6ad_54 e c :=
  supported_iff check_b88b5d80b6ad_54 e c
example : tests check_b88b5d80b6ad_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十五条（节选）　列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b88b5d80b6ad_55 : Rule := ⟨"列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b88b5d80b6ad_55 (e : Evidence) (c : Claim) :
    review check_b88b5d80b6ad_55 e c = .supported ↔ supported check_b88b5d80b6ad_55 e c :=
  supported_iff check_b88b5d80b6ad_55 e c
example : tests check_b88b5d80b6ad_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第七条（节选）　政府投资方式建设的工业固体废物处理处置设施可以通过特许经营等方式开展设施运营。
可选办理方式
-/
def check_1d254aee1dd1_7 : Rule := ⟨"政府投资方式建设的工业固体废物处理处置设施", none, none, .method, "通过", "特许经营等方式开展设施运营"⟩
theorem rule_1d254aee1dd1_7 (e : Evidence) (c : Claim) :
    review check_1d254aee1dd1_7 e c = .supported ↔ supported check_1d254aee1dd1_7 e c :=
  supported_iff check_1d254aee1dd1_7 e c
example : tests check_1d254aee1dd1_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
