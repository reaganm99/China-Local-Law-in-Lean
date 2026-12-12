import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十九条（节选）　在亚鲁王非物质文化遗产代表性项目集中、资源丰富、特色鲜明、历史文化积淀丰厚、具有重要价值，形式和内涵保持相对完整的县（自治县、区）、乡镇和村寨，可以设立亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村，
可选组织及规划
-/
def check_4ffdf117a502_19 : Rule := ⟨"在亚鲁王非物质文化遗产代表性项目集中、资源丰富、特色鲜明、历史文化积淀丰厚、具有重要价值，形式和内涵保持相对完整的县（自治县、区）、乡镇和村寨，", none, none, .organization, "设立", "亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村"⟩
theorem rule_4ffdf117a502_19 (e : Evidence) (c : Claim) :
    review check_4ffdf117a502_19 e c = .supported ↔ supported check_4ffdf117a502_19 e c :=
  supported_iff check_4ffdf117a502_19 e c
example : tests check_4ffdf117a502_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十六条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_f014f29b09b3_16 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_f014f29b09b3_16 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_16 e c = .supported ↔ supported check_f014f29b09b3_16 e c :=
  supported_iff check_f014f29b09b3_16 e c
example : tests check_f014f29b09b3_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十七条（节选）　专门委员会和法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f014f29b09b3_17 : Rule := ⟨"专门委员会和法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_f014f29b09b3_17 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_17 e c = .supported ↔ supported check_f014f29b09b3_17 e c :=
  supported_iff check_f014f29b09b3_17 e c
example : tests check_f014f29b09b3_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f014f29b09b3_21 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f014f29b09b3_21 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_21 e c = .supported ↔ supported check_f014f29b09b3_21 e c :=
  supported_iff check_f014f29b09b3_21 e c
example : tests check_f014f29b09b3_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十四条（节选）　法规案在审议中有重大问题需进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f014f29b09b3_24 : Rule := ⟨"法规案在审议中有重大问题需进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f014f29b09b3_24 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_24 e c = .supported ↔ supported check_f014f29b09b3_24 e c :=
  supported_iff check_f014f29b09b3_24 e c
example : tests check_f014f29b09b3_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f014f29b09b3_39 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f014f29b09b3_39 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_39 e c = .supported ↔ supported check_f014f29b09b3_39 e c :=
  supported_iff check_f014f29b09b3_39 e c
example : tests check_f014f29b09b3_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十二条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_f014f29b09b3_42 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_f014f29b09b3_42 (e : Evidence) (c : Claim) :
    review check_f014f29b09b3_42 e c = .supported ↔ supported check_f014f29b09b3_42 e c :=
  supported_iff check_f014f29b09b3_42 e c
example : tests check_f014f29b09b3_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第七条（节选）　对在虹山湖公园保护和管理工作中做出显著贡献的单位和个人，市、区人民政府可以依照国家有关规定给予表彰和奖励。
可选办理方式
-/
def check_5948e66cd92b_7 : Rule := ⟨"对在虹山湖公园保护和管理工作中做出显著贡献的单位和个人，市、区人民政府", none, some "依照国家有关规定", .method, "给予", "表彰和奖励"⟩
theorem rule_5948e66cd92b_7 (e : Evidence) (c : Claim) :
    review check_5948e66cd92b_7 e c = .supported ↔ supported check_5948e66cd92b_7 e c :=
  supported_iff check_5948e66cd92b_7 e c
example : tests check_5948e66cd92b_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
