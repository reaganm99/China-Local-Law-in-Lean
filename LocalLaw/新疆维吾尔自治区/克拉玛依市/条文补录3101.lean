import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五条（节选）　遇有特殊情况，常务委员会可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_7867c84ff0fc_5 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_7867c84ff0fc_5 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_5 e c = .supported ↔ supported check_7867c84ff0fc_5 e c :=
  supported_iff check_7867c84ff0fc_5 e c
example : tests check_7867c84ff0fc_5 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第十九条（节选）　大会秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_7867c84ff0fc_19 : Rule := ⟨"大会秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_7867c84ff0fc_19 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_19 e c = .supported ↔ supported check_7867c84ff0fc_19 e c :=
  supported_iff check_7867c84ff0fc_19 e c
example : tests check_7867c84ff0fc_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十七条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_7867c84ff0fc_27 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_7867c84ff0fc_27 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_27 e c = .supported ↔ supported check_7867c84ff0fc_27 e c :=
  supported_iff check_7867c84ff0fc_27 e c
example : tests check_7867c84ff0fc_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_cfaec50ad22c_16 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_cfaec50ad22c_16 (e : Evidence) (c : Claim) :
    review check_cfaec50ad22c_16 e c = .supported ↔ supported check_cfaec50ad22c_16 e c :=
  supported_iff check_cfaec50ad22c_16 e c
example : tests check_cfaec50ad22c_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_cfaec50ad22c_18 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_cfaec50ad22c_18 (e : Evidence) (c : Claim) :
    review check_cfaec50ad22c_18 e c = .supported ↔ supported check_cfaec50ad22c_18 e c :=
  supported_iff check_cfaec50ad22c_18 e c
example : tests check_cfaec50ad22c_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十二条（节选）　列入常务委员会会议审议的地方性法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_cfaec50ad22c_32 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_cfaec50ad22c_32 (e : Evidence) (c : Claim) :
    review check_cfaec50ad22c_32 e c = .supported ↔ supported check_cfaec50ad22c_32 e c :=
  supported_iff check_cfaec50ad22c_32 e c
example : tests check_cfaec50ad22c_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十三条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_cfaec50ad22c_33 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_cfaec50ad22c_33 (e : Evidence) (c : Claim) :
    review check_cfaec50ad22c_33 e c = .supported ↔ supported check_cfaec50ad22c_33 e c :=
  supported_iff check_cfaec50ad22c_33 e c
example : tests check_cfaec50ad22c_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十一条（节选）　街道议事代表会议每半年至少召开一次，由人大街道工委召集和主持，可以听取人大街道工委、街道办事处的年度工作和专项工作报告，
可选议事与提交程序
-/
def check_896356ca6346_11 : Rule := ⟨"街道议事代表会议每半年至少召开一次，由人大街道工委召集和主持，", none, none, .convene, "听取", "人大街道工委、街道办事处的年度工作和专项工作报告"⟩
theorem rule_896356ca6346_11 (e : Evidence) (c : Claim) :
    review check_896356ca6346_11 e c = .supported ↔ supported check_896356ca6346_11 e c :=
  supported_iff check_896356ca6346_11 e c
example : tests check_896356ca6346_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十五条（节选）　人大街道工委可以组织本辖区内各级人大代表，
可选组织及规划
-/
def check_896356ca6346_15 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "本辖区内各级人大代表"⟩
theorem rule_896356ca6346_15 (e : Evidence) (c : Claim) :
    review check_896356ca6346_15 e c = .supported ↔ supported check_896356ca6346_15 e c :=
  supported_iff check_896356ca6346_15 e c
example : tests check_896356ca6346_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
