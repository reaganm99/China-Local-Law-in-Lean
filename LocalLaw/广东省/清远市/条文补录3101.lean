import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三十四条（节选）　前期物业服务合同期间，物业服务人因被吊销营业执照、被依法解散或者无法正常经营导致前期物业服务合同终止或者解除的，建设单位可以通过招投标方式选取物业服务人提供物业服务。
可选办理方式
-/
def check_5f4a28452e50_34 : Rule := ⟨"前期物业服务合同期间，物业服务人因被吊销营业执照、被依法解散或者无法正常经营导致前期物业服务合同终止或者解除的，建设单位", none, none, .method, "通过", "招投标方式选取物业服务人提供物业服务"⟩
theorem rule_5f4a28452e50_34 (e : Evidence) (c : Claim) :
    review check_5f4a28452e50_34 e c = .supported ↔ supported check_5f4a28452e50_34 e c :=
  supported_iff check_5f4a28452e50_34 e c
example : tests check_5f4a28452e50_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_90a8829823c6_11 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_90a8829823c6_11 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_11 e c = .supported ↔ supported check_90a8829823c6_11 e c :=
  supported_iff check_90a8829823c6_11 e c
example : tests check_90a8829823c6_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十六条（节选）　有关的专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_90a8829823c6_26 : Rule := ⟨"有关的专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_90a8829823c6_26 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_26 e c = .supported ↔ supported check_90a8829823c6_26 e c :=
  supported_iff check_90a8829823c6_26 e c
example : tests check_90a8829823c6_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十七条（节选）　市人民代表大会专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_90a8829823c6_27 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_90a8829823c6_27 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_27 e c = .supported ↔ supported check_90a8829823c6_27 e c :=
  supported_iff check_90a8829823c6_27 e c
example : tests check_90a8829823c6_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_90a8829823c6_34 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_90a8829823c6_34 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_34 e c = .supported ↔ supported check_90a8829823c6_34 e c :=
  supported_iff check_90a8829823c6_34 e c
example : tests check_90a8829823c6_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_90a8829823c6_36 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_90a8829823c6_36 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_36 e c = .supported ↔ supported check_90a8829823c6_36 e c :=
  supported_iff check_90a8829823c6_36 e c
example : tests check_90a8829823c6_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十二条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_90a8829823c6_52 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_90a8829823c6_52 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_52 e c = .supported ↔ supported check_90a8829823c6_52 e c :=
  supported_iff check_90a8829823c6_52 e c
example : tests check_90a8829823c6_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_90a8829823c6_53 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_90a8829823c6_53 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_53 e c = .supported ↔ supported check_90a8829823c6_53 e c :=
  supported_iff check_90a8829823c6_53 e c
example : tests check_90a8829823c6_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_90a8829823c6_62 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_90a8829823c6_62 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_62 e c = .supported ↔ supported check_90a8829823c6_62 e c :=
  supported_iff check_90a8829823c6_62 e c
example : tests check_90a8829823c6_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十八条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_90a8829823c6_78 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_90a8829823c6_78 (e : Evidence) (c : Claim) :
    review check_90a8829823c6_78 e c = .supported ↔ supported check_90a8829823c6_78 e c :=
  supported_iff check_90a8829823c6_78 e c
example : tests check_90a8829823c6_78 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第十六条（节选）　城乡基层网格化服务管理工作主管部门（机构）可以建立相对固定的信息员队伍，
可选组织及规划
-/
def check_8b3dcc4daedd_16 : Rule := ⟨"城乡基层网格化服务管理工作主管部门（机构）", none, none, .organization, "建立", "相对固定的信息员队伍"⟩
theorem rule_8b3dcc4daedd_16 (e : Evidence) (c : Claim) :
    review check_8b3dcc4daedd_16 e c = .supported ↔ supported check_8b3dcc4daedd_16 e c :=
  supported_iff check_8b3dcc4daedd_16 e c
example : tests check_8b3dcc4daedd_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
