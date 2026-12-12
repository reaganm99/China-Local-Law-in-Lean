import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_39c4f781ddd1_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_39c4f781ddd1_30 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_30 e c = .supported ↔ supported check_39c4f781ddd1_30 e c :=
  supported_iff check_39c4f781ddd1_30 e c
example : tests check_39c4f781ddd1_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十二条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_39c4f781ddd1_32 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_39c4f781ddd1_32 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_32 e c = .supported ↔ supported check_39c4f781ddd1_32 e c :=
  supported_iff check_39c4f781ddd1_32 e c
example : tests check_39c4f781ddd1_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十八条（节选）　有关的专门委员会审议或者常务委员会有关工作机构审查时，可以邀请其他有关委员会的成员列席会议，
可选委托、授权及邀请
-/
def check_39c4f781ddd1_38 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关工作机构审查时，", none, none, .entrust, "邀请", "其他有关委员会的成员列席会议"⟩
theorem rule_39c4f781ddd1_38 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_38 e c = .supported ↔ supported check_39c4f781ddd1_38 e c :=
  supported_iff check_39c4f781ddd1_38 e c
example : tests check_39c4f781ddd1_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_39c4f781ddd1_46 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_39c4f781ddd1_46 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_46 e c = .supported ↔ supported check_39c4f781ddd1_46 e c :=
  supported_iff check_39c4f781ddd1_46 e c
example : tests check_39c4f781ddd1_46 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十四条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_39c4f781ddd1_54 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_39c4f781ddd1_54 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_54 e c = .supported ↔ supported check_39c4f781ddd1_54 e c :=
  supported_iff check_39c4f781ddd1_54 e c
example : tests check_39c4f781ddd1_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_39c4f781ddd1_55 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_39c4f781ddd1_55 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_55 e c = .supported ↔ supported check_39c4f781ddd1_55 e c :=
  supported_iff check_39c4f781ddd1_55 e c
example : tests check_39c4f781ddd1_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_39c4f781ddd1_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_39c4f781ddd1_56 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_56 e c = .supported ↔ supported check_39c4f781ddd1_56 e c :=
  supported_iff check_39c4f781ddd1_56 e c
example : tests check_39c4f781ddd1_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七十一条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_39c4f781ddd1_71 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "教学科研单位、社会组织等进行"⟩
theorem rule_39c4f781ddd1_71 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_71 e c = .supported ↔ supported check_39c4f781ddd1_71 e c :=
  supported_iff check_39c4f781ddd1_71 e c
example : tests check_39c4f781ddd1_71 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第二十六条（节选）　镇人民政府、街道办事处可以选聘网格管理员、志愿者、小区物业服务人员、居（村）民代表、人大代表、政协委员等作为社会监督员。
可选委托、授权及邀请
-/
def check_adb7afb56c52_26 : Rule := ⟨"镇人民政府、街道办事处", none, none, .entrust, "选聘", "网格管理员、志愿者、小区物业服务人员、居（村）民代表、人大代表、政协委员等作为社会监督员"⟩
theorem rule_adb7afb56c52_26 (e : Evidence) (c : Claim) :
    review check_adb7afb56c52_26 e c = .supported ↔ supported check_adb7afb56c52_26 e c :=
  supported_iff check_adb7afb56c52_26 e c
example : tests check_adb7afb56c52_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第二十九条（节选）　对污染漠阳江流域水环境、破坏漠阳江流域水生态，损害社会公共利益的行为，符合法律规定的国家机关和社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_324fa73f4996_29 : Rule := ⟨"对污染漠阳江流域水环境、破坏漠阳江流域水生态，损害社会公共利益的行为，符合法律规定的国家机关和社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_324fa73f4996_29 (e : Evidence) (c : Claim) :
    review check_324fa73f4996_29 e c = .supported ↔ supported check_324fa73f4996_29 e c :=
  supported_iff check_324fa73f4996_29 e c
example : tests check_324fa73f4996_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
