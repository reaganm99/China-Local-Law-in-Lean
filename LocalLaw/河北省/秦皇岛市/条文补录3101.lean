import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_cc8a510eee99_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的人民代表大会代表参加"⟩
theorem rule_cc8a510eee99_25 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_25 e c = .supported ↔ supported check_cc8a510eee99_25 e c :=
  supported_iff check_cc8a510eee99_25 e c
example : tests check_cc8a510eee99_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_cc8a510eee99_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_cc8a510eee99_30 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_30 e c = .supported ↔ supported check_cc8a510eee99_30 e c :=
  supported_iff check_cc8a510eee99_30 e c
example : tests check_cc8a510eee99_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_cc8a510eee99_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_cc8a510eee99_31 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_31 e c = .supported ↔ supported check_cc8a510eee99_31 e c :=
  supported_iff check_cc8a510eee99_31 e c
example : tests check_cc8a510eee99_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十七条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开全体会议，
可选议事与提交程序
-/
def check_cc8a510eee99_37 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "全体会议"⟩
theorem rule_cc8a510eee99_37 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_37 e c = .supported ↔ supported check_cc8a510eee99_37 e c :=
  supported_iff check_cc8a510eee99_37 e c
example : tests check_cc8a510eee99_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十八条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_cc8a510eee99_48 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_cc8a510eee99_48 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_48 e c = .supported ↔ supported check_cc8a510eee99_48 e c :=
  supported_iff check_cc8a510eee99_48 e c
example : tests check_cc8a510eee99_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_cc8a510eee99_49 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_cc8a510eee99_49 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_49 e c = .supported ↔ supported check_cc8a510eee99_49 e c :=
  supported_iff check_cc8a510eee99_49 e c
example : tests check_cc8a510eee99_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_cc8a510eee99_50 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_cc8a510eee99_50 (e : Evidence) (c : Claim) :
    review check_cc8a510eee99_50 e c = .supported ↔ supported check_cc8a510eee99_50 e c :=
  supported_iff check_cc8a510eee99_50 e c
example : tests check_cc8a510eee99_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第八条（节选）　对破坏山海关古城文化遗产等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_0dc296fb761a_8 : Rule := ⟨"对破坏山海关古城文化遗产等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_0dc296fb761a_8 (e : Evidence) (c : Claim) :
    review check_0dc296fb761a_8 e c = .supported ↔ supported check_0dc296fb761a_8 e c :=
  supported_iff check_0dc296fb761a_8 e c
example : tests check_0dc296fb761a_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第三十条（节选）　海水浴场的管理可以实行考核和评级制度，
可选办理方式
-/
def check_89e5066661fc_30 : Rule := ⟨"海水浴场的管理", none, none, .method, "实行", "考核和评级制度"⟩
theorem rule_89e5066661fc_30 (e : Evidence) (c : Claim) :
    review check_89e5066661fc_30 e c = .supported ↔ supported check_89e5066661fc_30 e c :=
  supported_iff check_89e5066661fc_30 e c
example : tests check_89e5066661fc_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十一条（节选）　业主因故不能参加业主大会会议的，可以书面委托代理人参加，
可选委托、授权及邀请
-/
def check_a896823fe225_21 : Rule := ⟨"业主因故不能参加业主大会会议的，", none, some "书面", .entrust, "委托", "代理人参加"⟩
theorem rule_a896823fe225_21 (e : Evidence) (c : Claim) :
    review check_a896823fe225_21 e c = .supported ↔ supported check_a896823fe225_21 e c :=
  supported_iff check_a896823fe225_21 e c
example : tests check_a896823fe225_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十一条（节选）　业主委员会任期届满后或者业主委员会委员资格终止，拒不移交所保管的档案资料、印章以及其他属于全体业主所有的财物的，其他业主委员会委员可以请求街道办事处、乡（镇）人民政府协调解决。
可选申请及提议
-/
def check_a896823fe225_31 : Rule := ⟨"业主委员会任期届满后或者业主委员会委员资格终止，拒不移交所保管的档案资料、印章以及其他属于全体业主所有的财物的，其他业主委员会委员", none, none, .request, "请求", "街道办事处、乡（镇）人民政府协调解决"⟩
theorem rule_a896823fe225_31 (e : Evidence) (c : Claim) :
    review check_a896823fe225_31 e c = .supported ↔ supported check_a896823fe225_31 e c :=
  supported_iff check_a896823fe225_31 e c
example : tests check_a896823fe225_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
