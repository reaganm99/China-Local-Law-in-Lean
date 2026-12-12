import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_2b25cd94db11_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关市人民代表大会代表参加"⟩
theorem rule_2b25cd94db11_22 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_22 e c = .supported ↔ supported check_2b25cd94db11_22 e c :=
  supported_iff check_2b25cd94db11_22 e c
example : tests check_2b25cd94db11_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2b25cd94db11_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2b25cd94db11_26 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_26 e c = .supported ↔ supported check_2b25cd94db11_26 e c :=
  supported_iff check_2b25cd94db11_26 e c
example : tests check_2b25cd94db11_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2b25cd94db11_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2b25cd94db11_28 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_28 e c = .supported ↔ supported check_2b25cd94db11_28 e c :=
  supported_iff check_2b25cd94db11_28 e c
example : tests check_2b25cd94db11_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十九条（节选）　列入常务委员会会议议程继续审议的地方性法规案，有关的专门委员会可以提出审议意见，
可选申请及提议
-/
def check_2b25cd94db11_39 : Rule := ⟨"列入常务委员会会议议程继续审议的地方性法规案，有关的专门委员会", none, none, .request, "提出", "审议意见"⟩
theorem rule_2b25cd94db11_39 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_39 e c = .supported ↔ supported check_2b25cd94db11_39 e c :=
  supported_iff check_2b25cd94db11_39 e c
example : tests check_2b25cd94db11_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_2b25cd94db11_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_2b25cd94db11_47 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_47 e c = .supported ↔ supported check_2b25cd94db11_47 e c :=
  supported_iff check_2b25cd94db11_47 e c
example : tests check_2b25cd94db11_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_2b25cd94db11_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_2b25cd94db11_50 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_50 e c = .supported ↔ supported check_2b25cd94db11_50 e c :=
  supported_iff check_2b25cd94db11_50 e c
example : tests check_2b25cd94db11_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第八条（节选）　对观音湖保护做出显著成绩的单位和个人，可以给予表彰和奖励。
可选办理方式
-/
def check_9e0923b58264_8 : Rule := ⟨"对观音湖保护做出显著成绩的单位和个人，", none, none, .method, "给予", "表彰和奖励"⟩
theorem rule_9e0923b58264_8 (e : Evidence) (c : Claim) :
    review check_9e0923b58264_8 e c = .supported ↔ supported check_9e0923b58264_8 e c :=
  supported_iff check_9e0923b58264_8 e c
example : tests check_9e0923b58264_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三十五条（节选）　对破坏、污染集中式饮用水水源生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_8b097fe53623_35 : Rule := ⟨"对破坏、污染集中式饮用水水源生态环境的行为，检察机关、法律规定的其他机关和符合条件的社会组织，", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_8b097fe53623_35 (e : Evidence) (c : Claim) :
    review check_8b097fe53623_35 e c = .supported ↔ supported check_8b097fe53623_35 e c :=
  supported_iff check_8b097fe53623_35 e c
example : tests check_8b097fe53623_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
