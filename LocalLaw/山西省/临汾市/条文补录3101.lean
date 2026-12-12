import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十四条（节选）　秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_b6a7b4277352_24 : Rule := ⟨"秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_b6a7b4277352_24 (e : Evidence) (c : Claim) :
    review check_b6a7b4277352_24 e c = .supported ↔ supported check_b6a7b4277352_24 e c :=
  supported_iff check_b6a7b4277352_24 e c
example : tests check_b6a7b4277352_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_832ca0ef4d41_33 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_832ca0ef4d41_33 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_33 e c = .supported ↔ supported check_832ca0ef4d41_33 e c :=
  supported_iff check_832ca0ef4d41_33 e c
example : tests check_832ca0ef4d41_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_832ca0ef4d41_35 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会进一步审议后作出决定"⟩
theorem rule_832ca0ef4d41_35 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_35 e c = .supported ↔ supported check_832ca0ef4d41_35 e c :=
  supported_iff check_832ca0ef4d41_35 e c
example : tests check_832ca0ef4d41_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十条（节选）　专门委员会审议或者常务委员会有关工作机构研究时，可以邀请其它有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_832ca0ef4d41_40 : Rule := ⟨"专门委员会审议或者常务委员会有关工作机构研究时，", none, none, .entrust, "邀请", "其它有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_832ca0ef4d41_40 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_40 e c = .supported ↔ supported check_832ca0ef4d41_40 e c :=
  supported_iff check_832ca0ef4d41_40 e c
example : tests check_832ca0ef4d41_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十九条（节选）　常务委员会在审议法规案时，根据需要，可以召开分组会议或者联组会议，
可选议事与提交程序
-/
def check_832ca0ef4d41_49 : Rule := ⟨"常务委员会在审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "分组会议或者联组会议"⟩
theorem rule_832ca0ef4d41_49 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_49 e c = .supported ↔ supported check_832ca0ef4d41_49 e c :=
  supported_iff check_832ca0ef4d41_49 e c
example : tests check_832ca0ef4d41_49 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_832ca0ef4d41_60 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_832ca0ef4d41_60 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_60 e c = .supported ↔ supported check_832ca0ef4d41_60 e c :=
  supported_iff check_832ca0ef4d41_60 e c
example : tests check_832ca0ef4d41_60 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第八十条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估，
可选组织及规划
-/
def check_832ca0ef4d41_80 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", none, some "适时", .organization, "组织", "对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_832ca0ef4d41_80 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_80 e c = .supported ↔ supported check_832ca0ef4d41_80 e c :=
  supported_iff check_832ca0ef4d41_80 e c
example : tests check_832ca0ef4d41_80 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十二条（节选）　市人民政府可以根据本条例规定，制定具体实施办法。
可选组织及规划
-/
def check_f2d790909ac1_42 : Rule := ⟨"市人民政府", none, some "根据本条例规定", .organization, "制定", "具体实施办法"⟩
theorem rule_f2d790909ac1_42 (e : Evidence) (c : Claim) :
    review check_f2d790909ac1_42 e c = .supported ↔ supported check_f2d790909ac1_42 e c :=
  supported_iff check_f2d790909ac1_42 e c
example : tests check_f2d790909ac1_42 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十四条（节选）　市、县（市、区）人民政府对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，在尊重当地居民意愿的前提下，可以设立文化生态保护区，
可选组织及规划
-/
def check_b15b918371c3_14 : Rule := ⟨"市、县（市、区）人民政府对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，在尊重当地居民意愿的前提下，", none, none, .organization, "设立", "文化生态保护区"⟩
theorem rule_b15b918371c3_14 (e : Evidence) (c : Claim) :
    review check_b15b918371c3_14 e c = .supported ↔ supported check_b15b918371c3_14 e c :=
  supported_iff check_b15b918371c3_14 e c
example : tests check_b15b918371c3_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
