import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十九条（节选）　市、区（县级市）住房城乡建设部门可以组织传统村落保护专家，
可选组织及规划
-/
def check_820066c043cf_39 : Rule := ⟨"市、区（县级市）住房城乡建设部门", none, none, .organization, "组织", "传统村落保护专家"⟩
theorem rule_820066c043cf_39 (e : Evidence) (c : Claim) :
    review check_820066c043cf_39 e c = .supported ↔ supported check_820066c043cf_39 e c :=
  supported_iff check_820066c043cf_39 e c
example : tests check_820066c043cf_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十七条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_8dabf71afec6_17 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_8dabf71afec6_17 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_17 e c = .supported ↔ supported check_8dabf71afec6_17 e c :=
  supported_iff check_8dabf71afec6_17 e c
example : tests check_8dabf71afec6_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行制定地方性法规调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_8dabf71afec6_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行制定地方性法规调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_8dabf71afec6_18 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_18 e c = .supported ↔ supported check_8dabf71afec6_18 e c :=
  supported_iff check_8dabf71afec6_18 e c
example : tests check_8dabf71afec6_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8dabf71afec6_23 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8dabf71afec6_23 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_23 e c = .supported ↔ supported check_8dabf71afec6_23 e c :=
  supported_iff check_8dabf71afec6_23 e c
example : tests check_8dabf71afec6_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8dabf71afec6_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8dabf71afec6_25 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_25 e c = .supported ↔ supported check_8dabf71afec6_25 e c :=
  supported_iff check_8dabf71afec6_25 e c
example : tests check_8dabf71afec6_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_8dabf71afec6_32 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_8dabf71afec6_32 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_32 e c = .supported ↔ supported check_8dabf71afec6_32 e c :=
  supported_iff check_8dabf71afec6_32 e c
example : tests check_8dabf71afec6_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第四十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_8dabf71afec6_43 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_8dabf71afec6_43 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_43 e c = .supported ↔ supported check_8dabf71afec6_43 e c :=
  supported_iff check_8dabf71afec6_43 e c
example : tests check_8dabf71afec6_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第四十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8dabf71afec6_44 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8dabf71afec6_44 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_44 e c = .supported ↔ supported check_8dabf71afec6_44 e c :=
  supported_iff check_8dabf71afec6_44 e c
example : tests check_8dabf71afec6_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十一条（节选）　没有自行起草能力和条件的，可以提出制定地方性法规的建议，
可选申请及提议
-/
def check_8dabf71afec6_51 : Rule := ⟨"没有自行起草能力和条件的，", none, none, .request, "提出", "制定地方性法规的建议"⟩
theorem rule_8dabf71afec6_51 (e : Evidence) (c : Claim) :
    review check_8dabf71afec6_51 e c = .supported ↔ supported check_8dabf71afec6_51 e c :=
  supported_iff check_8dabf71afec6_51 e c
example : tests check_8dabf71afec6_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十六条（节选）　外籍人员在本市行政区域内合法权益受到侵害，因生活困难或者其他原因无法通过正常渠道维护其合法权益的，有关部门可以给予必要的法律帮助。
可选办理方式
-/
def check_7ab13944d29f_16 : Rule := ⟨"外籍人员在本市行政区域内合法权益受到侵害，因生活困难或者其他原因无法通过正常渠道维护其合法权益的，有关部门", none, none, .method, "给予", "必要的法律帮助"⟩
theorem rule_7ab13944d29f_16 (e : Evidence) (c : Claim) :
    review check_7ab13944d29f_16 e c = .supported ↔ supported check_7ab13944d29f_16 e c :=
  supported_iff check_7ab13944d29f_16 e c
example : tests check_7ab13944d29f_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十三条（节选）　市、区（县级市）人民政府对保养、维护、修复、修缮城市风貌保护项目的活动可以给予资金补助。
可选办理方式
-/
def check_aa6d0d64f364_43 : Rule := ⟨"市、区（县级市）人民政府对保养、维护、修复、修缮城市风貌保护项目的活动", none, none, .method, "给予", "资金补助"⟩
theorem rule_aa6d0d64f364_43 (e : Evidence) (c : Claim) :
    review check_aa6d0d64f364_43 e c = .supported ↔ supported check_aa6d0d64f364_43 e c :=
  supported_iff check_aa6d0d64f364_43 e c
example : tests check_aa6d0d64f364_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十三条（节选）　鼓励市民以多种形式参与城市管理，对发现的问题，可以通过政务服务热线以及其他公共服务网络反映，
可选办理方式
-/
def check_a351da003a05_33 : Rule := ⟨"鼓励市民以多种形式参与城市管理，对发现的问题，", none, none, .method, "通过", "政务服务热线以及其他公共服务网络反映"⟩
theorem rule_a351da003a05_33 (e : Evidence) (c : Claim) :
    review check_a351da003a05_33 e c = .supported ↔ supported check_a351da003a05_33 e c :=
  supported_iff check_a351da003a05_33 e c
example : tests check_a351da003a05_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十条（节选）　因自然灾害、突发事件等原因影响正常供水时，市、区（县级市）人民政府可以采取限制用水措施，
可选办理方式
-/
def check_96c2df1d4fe3_30 : Rule := ⟨"因自然灾害、突发事件等原因影响正常供水时，市、区（县级市）人民政府", none, none, .method, "采取", "限制用水措施"⟩
theorem rule_96c2df1d4fe3_30 (e : Evidence) (c : Claim) :
    review check_96c2df1d4fe3_30 e c = .supported ↔ supported check_96c2df1d4fe3_30 e c :=
  supported_iff check_96c2df1d4fe3_30 e c
example : tests check_96c2df1d4fe3_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
