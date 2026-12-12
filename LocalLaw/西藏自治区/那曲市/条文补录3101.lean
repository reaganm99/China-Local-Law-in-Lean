import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第七条（节选）　因特殊需要，经市人民代表大会常务委员会主任会议（以下简称主任会议）决定，可以临时召集会议。
可选议事与提交程序
-/
def check_a5cd4a92aa86_7 : Rule := ⟨"因特殊需要，经市人民代表大会常务委员会主任会议（以下简称主任会议）决定，", some "经市人民代表大会常务委员会主任会议（以下简称主任会议）决定", some "临时", .convene, "召集", "会议"⟩
theorem rule_a5cd4a92aa86_7 (e : Evidence) (c : Claim) :
    review check_a5cd4a92aa86_7 e c = .supported ↔ supported check_a5cd4a92aa86_7 e c :=
  supported_iff check_a5cd4a92aa86_7 e c
example : tests check_a5cd4a92aa86_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十一条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_a5cd4a92aa86_11 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_a5cd4a92aa86_11 (e : Evidence) (c : Claim) :
    review check_a5cd4a92aa86_11 e c = .supported ↔ supported check_a5cd4a92aa86_11 e c :=
  supported_iff check_a5cd4a92aa86_11 e c
example : tests check_a5cd4a92aa86_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十二条（节选）　主任会议认为必要时，可以邀请公民或者社会组织代表旁听常务委员会全体会议。
可选委托、授权及邀请
-/
def check_a5cd4a92aa86_12 : Rule := ⟨"主任会议认为必要时，", none, none, .entrust, "邀请", "公民或者社会组织代表旁听常务委员会全体会议"⟩
theorem rule_a5cd4a92aa86_12 (e : Evidence) (c : Claim) :
    review check_a5cd4a92aa86_12 e c = .supported ↔ supported check_a5cd4a92aa86_12 e c :=
  supported_iff check_a5cd4a92aa86_12 e c
example : tests check_a5cd4a92aa86_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十三条（节选）　常务委员会会议期间，常务委员会主任或者副主任可以召集列席会议的市人民代表大会代表、县（区）人民代表大会常务委员会负责人、乡镇人大主席进行座谈。
可选议事与提交程序
-/
def check_a5cd4a92aa86_13 : Rule := ⟨"常务委员会会议期间，常务委员会主任或者副主任", none, none, .convene, "召集", "列席会议的市人民代表大会代表、县（区）人民代表大会常务委员会负责人、乡镇人大主席进行座谈"⟩
theorem rule_a5cd4a92aa86_13 (e : Evidence) (c : Claim) :
    review check_a5cd4a92aa86_13 e c = .supported ↔ supported check_a5cd4a92aa86_13 e c :=
  supported_iff check_a5cd4a92aa86_13 e c
example : tests check_a5cd4a92aa86_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第三十六条（节选）　常务委员会会议对审议的议案，可以作出决议、决定。
可选决策程序
-/
def check_a5cd4a92aa86_36 : Rule := ⟨"常务委员会会议对审议的议案，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_a5cd4a92aa86_36 (e : Evidence) (c : Claim) :
    review check_a5cd4a92aa86_36 e c = .supported ↔ supported check_a5cd4a92aa86_36 e c :=
  supported_iff check_a5cd4a92aa86_36 e c
example : tests check_a5cd4a92aa86_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十五条（节选）　市人民代表大会专门委员会、常务委员会工作机构开展立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ad4a4313dbf9_25 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构开展立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ad4a4313dbf9_25 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_25 e c = .supported ↔ supported check_ad4a4313dbf9_25 e c :=
  supported_iff check_ad4a4313dbf9_25 e c
example : tests check_ad4a4313dbf9_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ad4a4313dbf9_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ad4a4313dbf9_30 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_30 e c = .supported ↔ supported check_ad4a4313dbf9_30 e c :=
  supported_iff check_ad4a4313dbf9_30 e c
example : tests check_ad4a4313dbf9_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十二条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ad4a4313dbf9_32 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_ad4a4313dbf9_32 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_32 e c = .supported ↔ supported check_ad4a4313dbf9_32 e c :=
  supported_iff check_ad4a4313dbf9_32 e c
example : tests check_ad4a4313dbf9_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十九条（节选）　地方性法规案经市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，主任会议可以决定暂不付表决，
可选决策程序
-/
def check_ad4a4313dbf9_39 : Rule := ⟨"地方性法规案经市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，主任会议", none, none, .decision, "决定", "暂不付表决"⟩
theorem rule_ad4a4313dbf9_39 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_39 e c = .supported ↔ supported check_ad4a4313dbf9_39 e c :=
  supported_iff check_ad4a4313dbf9_39 e c
example : tests check_ad4a4313dbf9_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十条（节选）　市人民代表大会常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_ad4a4313dbf9_40 : Rule := ⟨"市人民代表大会常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_ad4a4313dbf9_40 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_40 e c = .supported ↔ supported check_ad4a4313dbf9_40 e c :=
  supported_iff check_ad4a4313dbf9_40 e c
example : tests check_ad4a4313dbf9_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十条（节选）　地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决。
可选决策程序
-/
def check_ad4a4313dbf9_50 : Rule := ⟨"地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决"⟩
theorem rule_ad4a4313dbf9_50 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_50 e c = .supported ↔ supported check_ad4a4313dbf9_50 e c :=
  supported_iff check_ad4a4313dbf9_50 e c
example : tests check_ad4a4313dbf9_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十一条（节选）　列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入市人民代表大会常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ad4a4313dbf9_51 : Rule := ⟨"列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入市人民代表大会常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ad4a4313dbf9_51 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_51 e c = .supported ↔ supported check_ad4a4313dbf9_51 e c :=
  supported_iff check_ad4a4313dbf9_51 e c
example : tests check_ad4a4313dbf9_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十二条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ad4a4313dbf9_52 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ad4a4313dbf9_52 (e : Evidence) (c : Claim) :
    review check_ad4a4313dbf9_52 e c = .supported ↔ supported check_ad4a4313dbf9_52 e c :=
  supported_iff check_ad4a4313dbf9_52 e c
example : tests check_ad4a4313dbf9_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十五条（节选）　市、县（区）精神文明建设工作机构，市、县（区）人民政府及其有关部门可以聘请文明行为义务协管员、监督员，
可选委托、授权及邀请
-/
def check_ab5c970de08e_25 : Rule := ⟨"市、县（区）精神文明建设工作机构，市、县（区）人民政府及其有关部门", none, none, .entrust, "聘请", "文明行为义务协管员、监督员"⟩
theorem rule_ab5c970de08e_25 (e : Evidence) (c : Claim) :
    review check_ab5c970de08e_25 e c = .supported ↔ supported check_ab5c970de08e_25 e c :=
  supported_iff check_ab5c970de08e_25 e c
example : tests check_ab5c970de08e_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处可以根据实际需要，设置水源保护公益岗位，
可选组织及规划
-/
def check_fad54f77c27e_24 : Rule := ⟨"乡镇人民政府、街道办事处", none, some "根据实际需要", .organization, "设置", "水源保护公益岗位"⟩
theorem rule_fad54f77c27e_24 (e : Evidence) (c : Claim) :
    review check_fad54f77c27e_24 e c = .supported ↔ supported check_fad54f77c27e_24 e c :=
  supported_iff check_fad54f77c27e_24 e c
example : tests check_fad54f77c27e_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
