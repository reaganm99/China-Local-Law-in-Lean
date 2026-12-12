import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进行审议，
可选委托、授权及邀请
-/
def check_7e740532c39c_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进行审议"⟩
theorem rule_7e740532c39c_20 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_20 e c = .supported ↔ supported check_7e740532c39c_20 e c :=
  supported_iff check_7e740532c39c_20 e c
example : tests check_7e740532c39c_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，可以根据需要召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_7e740532c39c_29 : Rule := ⟨"常务委员会会议审议地方性法规案时，", none, some "根据需要", .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_7e740532c39c_29 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_29 e c = .supported ↔ supported check_7e740532c39c_29 e c :=
  supported_iff check_7e740532c39c_29 e c
example : tests check_7e740532c39c_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_7e740532c39c_37 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_7e740532c39c_37 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_37 e c = .supported ↔ supported check_7e740532c39c_37 e c :=
  supported_iff check_7e740532c39c_37 e c
example : tests check_7e740532c39c_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十八条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_7e740532c39c_38 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_7e740532c39c_38 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_38 e c = .supported ↔ supported check_7e740532c39c_38 e c :=
  supported_iff check_7e740532c39c_38 e c
example : tests check_7e740532c39c_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_7e740532c39c_39 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_7e740532c39c_39 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_39 e c = .supported ↔ supported check_7e740532c39c_39 e c :=
  supported_iff check_7e740532c39c_39 e c
example : tests check_7e740532c39c_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十五条（节选）　立法调研、座谈、论证、听证等活动可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_7e740532c39c_45 : Rule := ⟨"立法调研、座谈、论证、听证等活动", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_7e740532c39c_45 (e : Evidence) (c : Claim) :
    review check_7e740532c39c_45 e c = .supported ↔ supported check_7e740532c39c_45 e c :=
  supported_iff check_7e740532c39c_45 e c
example : tests check_7e740532c39c_45 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第二十一条（节选）　业主大会可以委托街道办事处、乡（镇）人民政府或者社区居（村）民委员会代为保管业主大会印章；
可选委托、授权及邀请
-/
def check_0e50ab69a8e7_21 : Rule := ⟨"业主大会", none, none, .entrust, "委托", "街道办事处、乡（镇）人民政府或者社区居（村）民委员会代为保管业主大会印章"⟩
theorem rule_0e50ab69a8e7_21 (e : Evidence) (c : Claim) :
    review check_0e50ab69a8e7_21 e c = .supported ↔ supported check_0e50ab69a8e7_21 e c :=
  supported_iff check_0e50ab69a8e7_21 e c
example : tests check_0e50ab69a8e7_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十一条（节选）　土壤污染责任人或者土地使用权人可以委托具备相应专业能力的单位开展土壤污染风险管控和修复。
可选委托、授权及邀请
-/
def check_666ea80f18bf_41 : Rule := ⟨"土壤污染责任人或者土地使用权人", none, none, .entrust, "委托", "具备相应专业能力的单位开展土壤污染风险管控和修复"⟩
theorem rule_666ea80f18bf_41 (e : Evidence) (c : Claim) :
    review check_666ea80f18bf_41 e c = .supported ↔ supported check_666ea80f18bf_41 e c :=
  supported_iff check_666ea80f18bf_41 e c
example : tests check_666ea80f18bf_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
