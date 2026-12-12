import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6a796ffe9ec2_28 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_6a796ffe9ec2_28 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_28 e c = .supported ↔ supported check_6a796ffe9ec2_28 e c :=
  supported_iff check_6a796ffe9ec2_28 e c
example : tests check_6a796ffe9ec2_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6a796ffe9ec2_33 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6a796ffe9ec2_33 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_33 e c = .supported ↔ supported check_6a796ffe9ec2_33 e c :=
  supported_iff check_6a796ffe9ec2_33 e c
example : tests check_6a796ffe9ec2_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6a796ffe9ec2_35 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6a796ffe9ec2_35 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_35 e c = .supported ↔ supported check_6a796ffe9ec2_35 e c :=
  supported_iff check_6a796ffe9ec2_35 e c
example : tests check_6a796ffe9ec2_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_6a796ffe9ec2_41 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_6a796ffe9ec2_41 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_41 e c = .supported ↔ supported check_6a796ffe9ec2_41 e c :=
  supported_iff check_6a796ffe9ec2_41 e c
example : tests check_6a796ffe9ec2_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十五条（节选）　列入常务委员会会议议程继续审议的地方性法规案，有关的专门委员会或者常务委员会工作机构可以提出审议意见、审查意见，
可选申请及提议
-/
def check_6a796ffe9ec2_45 : Rule := ⟨"列入常务委员会会议议程继续审议的地方性法规案，有关的专门委员会或者常务委员会工作机构", none, none, .request, "提出", "审议意见、审查意见"⟩
theorem rule_6a796ffe9ec2_45 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_45 e c = .supported ↔ supported check_6a796ffe9ec2_45 e c :=
  supported_iff check_6a796ffe9ec2_45 e c
example : tests check_6a796ffe9ec2_45 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决，
可选决策程序
-/
def check_6a796ffe9ec2_54 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_6a796ffe9ec2_54 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_54 e c = .supported ↔ supported check_6a796ffe9ec2_54 e c :=
  supported_iff check_6a796ffe9ec2_54 e c
example : tests check_6a796ffe9ec2_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十五条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_6a796ffe9ec2_55 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_6a796ffe9ec2_55 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_55 e c = .supported ↔ supported check_6a796ffe9ec2_55 e c :=
  supported_iff check_6a796ffe9ec2_55 e c
example : tests check_6a796ffe9ec2_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6a796ffe9ec2_56 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6a796ffe9ec2_56 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_56 e c = .supported ↔ supported check_6a796ffe9ec2_56 e c :=
  supported_iff check_6a796ffe9ec2_56 e c
example : tests check_6a796ffe9ec2_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第五条（节选）　市、县（区）人民政府根据依法批准的流域水生态环境保护规划和实际需要，可以组织编制本行政区域的青衣江流域水生态环境保护规划，
可选组织及规划
-/
def check_8eb83104e554_5 : Rule := ⟨"市、县（区）人民政府根据依法批准的流域水生态环境保护规划和实际需要，", none, none, .organization, "组织编制", "本行政区域的青衣江流域水生态环境保护规划"⟩
theorem rule_8eb83104e554_5 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_5 e c = .supported ↔ supported check_8eb83104e554_5 e c :=
  supported_iff check_8eb83104e554_5 e c
example : tests check_8eb83104e554_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
