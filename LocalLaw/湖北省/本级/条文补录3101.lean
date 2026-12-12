import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十条（节选）　境外货物进入海关特殊监管区域、保税监管场所（以下统称围网区域），可以实行先入区、再报关的通关模式；
可选办理方式
-/
def check_42a3bf1a96dd_20 : Rule := ⟨"境外货物进入海关特殊监管区域、保税监管场所（以下统称围网区域），", none, none, .method, "实行", "先入区、再报关的通关模式"⟩
theorem rule_42a3bf1a96dd_20 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_20 e c = .supported ↔ supported check_42a3bf1a96dd_20 e c :=
  supported_iff check_42a3bf1a96dd_20 e c
example : tests check_42a3bf1a96dd_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十六条（节选）　行业协会、商会以及调解组织等可以参与自贸试验区商事纠纷调解，
可选组织及规划
-/
def check_42a3bf1a96dd_66 : Rule := ⟨"行业协会、商会以及调解组织等", none, none, .organization, "参与", "自贸试验区商事纠纷调解"⟩
theorem rule_42a3bf1a96dd_66 (e : Evidence) (c : Claim) :
    review check_42a3bf1a96dd_66 e c = .supported ↔ supported check_42a3bf1a96dd_66 e c :=
  supported_iff check_42a3bf1a96dd_66 e c
example : tests check_42a3bf1a96dd_66 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十一条（节选）　专利管理部门在处理专利侵权纠纷时，根据当事人申请或者案件审理需要，可以组织专家咨询论证或者委托具备资格的鉴定机构进行技术鉴定。
可选组织及规划
-/
def check_5516b293877e_31 : Rule := ⟨"专利管理部门在处理专利侵权纠纷时，根据当事人申请或者案件审理需要，", none, none, .organization, "组织", "专家咨询论证或者委托具备资格的鉴定机构进行技术鉴定"⟩
theorem rule_5516b293877e_31 (e : Evidence) (c : Claim) :
    review check_5516b293877e_31 e c = .supported ↔ supported check_5516b293877e_31 e c :=
  supported_iff check_5516b293877e_31 e c
example : tests check_5516b293877e_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第九条（节选）　专门委员会下设综合性办事机构，可以根据工作需要设立相关专业性办事机构，
可选组织及规划
-/
def check_d82efa15a255_9 : Rule := ⟨"专门委员会下设综合性办事机构，", none, some "根据工作需要", .organization, "设立", "相关专业性办事机构"⟩
theorem rule_d82efa15a255_9 (e : Evidence) (c : Claim) :
    review check_d82efa15a255_9 e c = .supported ↔ supported check_d82efa15a255_9 e c :=
  supported_iff check_d82efa15a255_9 e c
example : tests check_d82efa15a255_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十二条（节选）　省人民代表大会相关专门委员会或者常务委员会工作机构可以选择部分重点办理的代表建议、批评和意见，
可选办理方式
-/
def check_b3036c6a0651_22 : Rule := ⟨"省人民代表大会相关专门委员会或者常务委员会工作机构", none, none, .method, "选择", "部分重点办理的代表建议、批评和意见"⟩
theorem rule_b3036c6a0651_22 (e : Evidence) (c : Claim) :
    review check_b3036c6a0651_22 e c = .supported ↔ supported check_b3036c6a0651_22 e c :=
  supported_iff check_b3036c6a0651_22 e c
example : tests check_b3036c6a0651_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十八条（节选）　列入省人民代表大会会议议程的法规案，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_52bf21deac90_28 : Rule := ⟨"列入省人民代表大会会议议程的法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_52bf21deac90_28 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_28 e c = .supported ↔ supported check_52bf21deac90_28 e c :=
  supported_iff check_52bf21deac90_28 e c
example : tests check_52bf21deac90_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_52bf21deac90_30 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_52bf21deac90_30 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_30 e c = .supported ↔ supported check_52bf21deac90_30 e c :=
  supported_iff check_52bf21deac90_30 e c
example : tests check_52bf21deac90_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十五条（节选）　常务委员会会议审议法规案，可以组织公民旁听和新闻媒体报道。
可选组织及规划
-/
def check_52bf21deac90_45 : Rule := ⟨"常务委员会会议审议法规案，", none, none, .organization, "组织", "公民旁听和新闻媒体报道"⟩
theorem rule_52bf21deac90_45 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_45 e c = .supported ↔ supported check_52bf21deac90_45 e c :=
  supported_iff check_52bf21deac90_45 e c
example : tests check_52bf21deac90_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十八条（节选）　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，主任会议可以决定暂不付表决，
可选决策程序
-/
def check_52bf21deac90_48 : Rule := ⟨"法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，主任会议", none, none, .decision, "决定", "暂不付表决"⟩
theorem rule_52bf21deac90_48 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_48 e c = .supported ↔ supported check_52bf21deac90_48 e c :=
  supported_iff check_52bf21deac90_48 e c
example : tests check_52bf21deac90_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_52bf21deac90_50 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_52bf21deac90_50 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_50 e c = .supported ↔ supported check_52bf21deac90_50 e c :=
  supported_iff check_52bf21deac90_50 e c
example : tests check_52bf21deac90_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十二条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_52bf21deac90_52 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_52bf21deac90_52 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_52 e c = .supported ↔ supported check_52bf21deac90_52 e c :=
  supported_iff check_52bf21deac90_52 e c
example : tests check_52bf21deac90_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十五条（节选）　必要时，可以开展立法调研，
可选组织及规划
-/
def check_52bf21deac90_55 : Rule := ⟨"必要时，", some "必要时", none, .organization, "开展", "立法调研"⟩
theorem rule_52bf21deac90_55 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_55 e c = .supported ↔ supported check_52bf21deac90_55 e c :=
  supported_iff check_52bf21deac90_55 e c
example : tests check_52bf21deac90_55 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第五条（节选）　遇有特殊情况，主任会议可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_38997af1f283_5 : Rule := ⟨"遇有特殊情况，主任会议", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_38997af1f283_5 (e : Evidence) (c : Claim) :
    review check_38997af1f283_5 e c = .supported ↔ supported check_38997af1f283_5 e c :=
  supported_iff check_38997af1f283_5 e c
example : tests check_38997af1f283_5 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十三条（节选）　事先提出要求，经会议主持人同意的，可以延长发言时间。
可选决策程序
-/
def check_38997af1f283_43 : Rule := ⟨"事先提出要求，经会议主持人同意的，", some "经会议主持人同意的", none, .decision, "延长", "发言时间"⟩
theorem rule_38997af1f283_43 (e : Evidence) (c : Claim) :
    review check_38997af1f283_43 e c = .supported ↔ supported check_38997af1f283_43 e c :=
  supported_iff check_38997af1f283_43 e c
example : tests check_38997af1f283_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四条（节选）　遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。
可选决策程序
-/
def check_84590a6880d3_4 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "提前或者推迟召开会议"⟩
theorem rule_84590a6880d3_4 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_4 e c = .supported ↔ supported check_84590a6880d3_4 e c :=
  supported_iff check_84590a6880d3_4 e c
example : tests check_84590a6880d3_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十五条（节选）　主席团会议讨论重大的专门性问题时，主席团常务主席可以召集有关机关负责人参加会议，
可选议事与提交程序
-/
def check_84590a6880d3_15 : Rule := ⟨"主席团会议讨论重大的专门性问题时，主席团常务主席", none, none, .convene, "召集", "有关机关负责人参加会议"⟩
theorem rule_84590a6880d3_15 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_15 e c = .supported ↔ supported check_84590a6880d3_15 e c :=
  supported_iff check_84590a6880d3_15 e c
example : tests check_84590a6880d3_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十六条（节选）　秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_84590a6880d3_16 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_84590a6880d3_16 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_16 e c = .supported ↔ supported check_84590a6880d3_16 e c :=
  supported_iff check_84590a6880d3_16 e c
example : tests check_84590a6880d3_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十九条（节选）　必要时，由主席团征求各代表团意见后，可以决定举行秘密会议。
可选决策程序
-/
def check_84590a6880d3_19 : Rule := ⟨"必要时，由主席团征求各代表团意见后，", some "必要时", none, .decision, "决定", "举行秘密会议"⟩
theorem rule_84590a6880d3_19 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_19 e c = .supported ↔ supported check_84590a6880d3_19 e c :=
  supported_iff check_84590a6880d3_19 e c
example : tests check_84590a6880d3_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十六条（节选）　专门委员会审议或者议案审查委员会审查代表提出的议案时，可以根据具体情况邀请议案的领衔人、提案人、有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_84590a6880d3_26 : Rule := ⟨"专门委员会审议或者议案审查委员会审查代表提出的议案时，", none, some "根据具体情况", .entrust, "邀请", "议案的领衔人、提案人、有关方面的代表和专家列席会议"⟩
theorem rule_84590a6880d3_26 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_26 e c = .supported ↔ supported check_84590a6880d3_26 e c :=
  supported_iff check_84590a6880d3_26 e c
example : tests check_84590a6880d3_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十条（节选）　提出质询案的代表半数以上对受质询机关的答复不满意的，可以提出重新答复的要求，
可选申请及提议
-/
def check_84590a6880d3_60 : Rule := ⟨"提出质询案的代表半数以上对受质询机关的答复不满意的，", none, none, .request, "提出", "重新答复的要求"⟩
theorem rule_84590a6880d3_60 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_60 e c = .supported ↔ supported check_84590a6880d3_60 e c :=
  supported_iff check_84590a6880d3_60 e c
example : tests check_84590a6880d3_60 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五条（节选）　具备条件的县级人民政府，可以设置独立的国有资产监督管理机构，
可选组织及规划
-/
def check_1607f82761db_5 : Rule := ⟨"具备条件的县级人民政府，", none, none, .organization, "设置", "独立的国有资产监督管理机构"⟩
theorem rule_1607f82761db_5 (e : Evidence) (c : Claim) :
    review check_1607f82761db_5 e c = .supported ↔ supported check_1607f82761db_5 e c :=
  supported_iff check_1607f82761db_5 e c
example : tests check_1607f82761db_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十六条（节选）　乡镇、街道、村、社区、开发区、科技园区、工业园区等同一区域，或者同一行业以及在性质相近的几个行业内，规模较小、职工人数较少而又比较集中的企业，可以联合建立区域性或者行业性职工代表大会，
可选组织及规划
-/
def check_b9e68fa0a43b_16 : Rule := ⟨"乡镇、街道、村、社区、开发区、科技园区、工业园区等同一区域，或者同一行业以及在性质相近的几个行业内，规模较小、职工人数较少而又比较集中的企业，", none, some "联合", .organization, "建立", "区域性或者行业性职工代表大会"⟩
theorem rule_b9e68fa0a43b_16 (e : Evidence) (c : Claim) :
    review check_b9e68fa0a43b_16 e c = .supported ↔ supported check_b9e68fa0a43b_16 e c :=
  supported_iff check_b9e68fa0a43b_16 e c
example : tests check_b9e68fa0a43b_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十一条（节选）　对等级较低、自然条件特殊、养护困难的农村公路，可以委托国道、省道养护单位养护，
可选委托、授权及邀请
-/
def check_d1ff492bedb4_21 : Rule := ⟨"对等级较低、自然条件特殊、养护困难的农村公路，", none, none, .entrust, "委托", "国道、省道养护单位养护"⟩
theorem rule_d1ff492bedb4_21 (e : Evidence) (c : Claim) :
    review check_d1ff492bedb4_21 e c = .supported ↔ supported check_d1ff492bedb4_21 e c :=
  supported_iff check_d1ff492bedb4_21 e c
example : tests check_d1ff492bedb4_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十一条（节选）　选举委员会根据工作需要，可以设立选举工作组，
可选组织及规划
-/
def check_1baae04b3e56_11 : Rule := ⟨"选举委员会根据工作需要，", none, none, .organization, "设立", "选举工作组"⟩
theorem rule_1baae04b3e56_11 (e : Evidence) (c : Claim) :
    review check_1baae04b3e56_11 e c = .supported ↔ supported check_1baae04b3e56_11 e c :=
  supported_iff check_1baae04b3e56_11 e c
example : tests check_1baae04b3e56_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十五条（节选）　特殊情况致使选举无法如期举行的，经选举委员会批准，可以延期举行。
可选决策程序
-/
def check_1baae04b3e56_35 : Rule := ⟨"特殊情况致使选举无法如期举行的，经选举委员会批准，", some "经选举委员会批准", none, .decision, "延期", "举行"⟩
theorem rule_1baae04b3e56_35 (e : Evidence) (c : Claim) :
    review check_1baae04b3e56_35 e c = .supported ↔ supported check_1baae04b3e56_35 e c :=
  supported_iff check_1baae04b3e56_35 e c
example : tests check_1baae04b3e56_35 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十二条（节选）　根据主任会议授权，必要时，可以组织到提请机关了解拟任命人员任职资格、条件及任前公示等有关情况。
可选组织及规划
-/
def check_6d0701d9bc1f_32 : Rule := ⟨"根据主任会议授权，必要时，", some "必要时", none, .organization, "组织", "到提请机关了解拟任命人员任职资格、条件及任前公示等有关情况"⟩
theorem rule_6d0701d9bc1f_32 (e : Evidence) (c : Claim) :
    review check_6d0701d9bc1f_32 e c = .supported ↔ supported check_6d0701d9bc1f_32 e c :=
  supported_iff check_6d0701d9bc1f_32 e c
example : tests check_6d0701d9bc1f_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十六条（节选）　审议人事任免议案时，发现可能存在影响拟任命人员任命的重要问题的，主任会议可以决定暂缓提请表决，
可选决策程序
-/
def check_6d0701d9bc1f_36 : Rule := ⟨"审议人事任免议案时，发现可能存在影响拟任命人员任命的重要问题的，主任会议", none, none, .decision, "决定", "暂缓提请表决"⟩
theorem rule_6d0701d9bc1f_36 (e : Evidence) (c : Claim) :
    review check_6d0701d9bc1f_36 e c = .supported ↔ supported check_6d0701d9bc1f_36 e c :=
  supported_iff check_6d0701d9bc1f_36 e c
example : tests check_6d0701d9bc1f_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十五条（节选）　开展国防教育可以利用民兵预备役训练基地、革命历史纪念馆、革命历史旧址、烈士陵园、体育馆和民兵青年之家等场所。
可选办理方式
-/
def check_767fbe7d3fb1_15 : Rule := ⟨"开展国防教育", none, none, .method, "利用", "民兵预备役训练基地、革命历史纪念馆、革命历史旧址、烈士陵园、体育馆和民兵青年之家等场所"⟩
theorem rule_767fbe7d3fb1_15 (e : Evidence) (c : Claim) :
    review check_767fbe7d3fb1_15 e c = .supported ↔ supported check_767fbe7d3fb1_15 e c :=
  supported_iff check_767fbe7d3fb1_15 e c
example : tests check_767fbe7d3fb1_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二十条（节选）　各级人民政府对面积大、分布相对集中和防火、禁伐、禁牧任务重的天然林，可以采取购买专业管护服务或者专业承包管护的方式进行管护。
可选办理方式
-/
def check_a4ed74d30762_20 : Rule := ⟨"各级人民政府对面积大、分布相对集中和防火、禁伐、禁牧任务重的天然林，", none, none, .method, "采取", "购买专业管护服务或者专业承包管护的方式进行管护"⟩
theorem rule_a4ed74d30762_20 (e : Evidence) (c : Claim) :
    review check_a4ed74d30762_20 e c = .supported ↔ supported check_a4ed74d30762_20 e c :=
  supported_iff check_a4ed74d30762_20 e c
example : tests check_a4ed74d30762_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十九条（节选）　宗教团体、宗教院校或者宗教活动场所可以选择货币补偿，
可选办理方式
-/
def check_eb60720ae008_49 : Rule := ⟨"宗教团体、宗教院校或者宗教活动场所", none, none, .method, "选择", "货币补偿"⟩
theorem rule_eb60720ae008_49 (e : Evidence) (c : Claim) :
    review check_eb60720ae008_49 e c = .supported ↔ supported check_eb60720ae008_49 e c :=
  supported_iff check_eb60720ae008_49 e c
example : tests check_eb60720ae008_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十八条（节选）　台湾同胞投资企业集中的地区，可以依法申请设立台湾同胞子女学校。
可选申请及提议
-/
def check_fad502b8d07c_18 : Rule := ⟨"台湾同胞投资企业集中的地区，", none, some "依法", .request, "申请", "设立台湾同胞子女学校"⟩
theorem rule_fad502b8d07c_18 (e : Evidence) (c : Claim) :
    review check_fad502b8d07c_18 e c = .supported ↔ supported check_fad502b8d07c_18 e c :=
  supported_iff check_fad502b8d07c_18 e c
example : tests check_fad502b8d07c_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十条（节选）　在本省投资的台湾同胞及其眷属可以根据有关规定申请在我省定居。
可选申请及提议
-/
def check_fad502b8d07c_20 : Rule := ⟨"在本省投资的台湾同胞及其眷属", none, some "根据有关规定", .request, "申请", "在我省定居"⟩
theorem rule_fad502b8d07c_20 (e : Evidence) (c : Claim) :
    review check_fad502b8d07c_20 e c = .supported ↔ supported check_fad502b8d07c_20 e c :=
  supported_iff check_fad502b8d07c_20 e c
example : tests check_fad502b8d07c_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十一条（节选）　台湾同胞投资企业集中的地区，可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_fad502b8d07c_21 : Rule := ⟨"台湾同胞投资企业集中的地区，", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_fad502b8d07c_21 (e : Evidence) (c : Claim) :
    review check_fad502b8d07c_21 e c = .supported ↔ supported check_fad502b8d07c_21 e c :=
  supported_iff check_fad502b8d07c_21 e c
example : tests check_fad502b8d07c_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十一条（节选）　常务委员会听取和审议专项工作报告，可以组织常务委员会组成人员、人大代表对报告机关的专项工作进行工作评议。
可选组织及规划
-/
def check_7398f4c8ec8c_11 : Rule := ⟨"常务委员会听取和审议专项工作报告，", none, none, .organization, "组织", "常务委员会组成人员、人大代表对报告机关的专项工作进行工作评议"⟩
theorem rule_7398f4c8ec8c_11 (e : Evidence) (c : Claim) :
    review check_7398f4c8ec8c_11 e c = .supported ↔ supported check_7398f4c8ec8c_11 e c :=
  supported_iff check_7398f4c8ec8c_11 e c
example : tests check_7398f4c8ec8c_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十三条（节选）　对审计工作报告中反映的重点问题及其整改情况，可以交由财政经济委员会或者常务委员会有关工作机构开展跟踪监督。
可选委托、授权及邀请
-/
def check_7398f4c8ec8c_23 : Rule := ⟨"对审计工作报告中反映的重点问题及其整改情况，", none, none, .entrust, "交由", "财政经济委员会或者常务委员会有关工作机构开展跟踪监督"⟩
theorem rule_7398f4c8ec8c_23 (e : Evidence) (c : Claim) :
    review check_7398f4c8ec8c_23 e c = .supported ↔ supported check_7398f4c8ec8c_23 e c :=
  supported_iff check_7398f4c8ec8c_23 e c
example : tests check_7398f4c8ec8c_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十四条（节选）　意见分歧较大，可以提交居民会议讨论决定。
可选议事与提交程序
-/
def check_8fce6ce59e44_14 : Rule := ⟨"意见分歧较大，", none, none, .convene, "提交", "居民会议讨论决定"⟩
theorem rule_8fce6ce59e44_14 (e : Evidence) (c : Claim) :
    review check_8fce6ce59e44_14 e c = .supported ↔ supported check_8fce6ce59e44_14 e c :=
  supported_iff check_8fce6ce59e44_14 e c
example : tests check_8fce6ce59e44_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十六条（节选）　妇女在农村集体经济组织成员身份确认等方面权益受到侵害的，可以申请乡镇人民政府、街道办事处等进行协调，
可选申请及提议
-/
def check_404c86af48be_56 : Rule := ⟨"妇女在农村集体经济组织成员身份确认等方面权益受到侵害的，", none, none, .request, "申请", "乡镇人民政府、街道办事处等进行协调"⟩
theorem rule_404c86af48be_56 (e : Evidence) (c : Claim) :
    review check_404c86af48be_56 e c = .supported ↔ supported check_404c86af48be_56 e c :=
  supported_iff check_404c86af48be_56 e c
example : tests check_404c86af48be_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第五条（节选）　归侨、侨眷可以依法组织其他社会团体。
可选组织及规划
-/
def check_51376753f2ce_5 : Rule := ⟨"归侨、侨眷", none, some "依法", .organization, "组织", "其他社会团体"⟩
theorem rule_51376753f2ce_5 (e : Evidence) (c : Claim) :
    review check_51376753f2ce_5 e c = .supported ↔ supported check_51376753f2ce_5 e c :=
  supported_iff check_51376753f2ce_5 e c
example : tests check_51376753f2ce_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十一条（节选）　所有人具备修缮能力而拒不依法履行修缮义务的，县级以上人民政府可以给予抢救修缮，
可选办理方式
-/
def check_803b2cd5f430_11 : Rule := ⟨"所有人具备修缮能力而拒不依法履行修缮义务的，县级以上人民政府", none, none, .method, "给予", "抢救修缮"⟩
theorem rule_803b2cd5f430_11 (e : Evidence) (c : Claim) :
    review check_803b2cd5f430_11 e c = .supported ↔ supported check_803b2cd5f430_11 e c :=
  supported_iff check_803b2cd5f430_11 e c
example : tests check_803b2cd5f430_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第三十四条（节选）　养老服务机构可以利用自身设施和服务资源，
可选办理方式
-/
def check_ae7d3f2562ee_34 : Rule := ⟨"养老服务机构", none, none, .method, "利用", "自身设施和服务资源"⟩
theorem rule_ae7d3f2562ee_34 (e : Evidence) (c : Claim) :
    review check_ae7d3f2562ee_34 e c = .supported ↔ supported check_ae7d3f2562ee_34 e c :=
  supported_iff check_ae7d3f2562ee_34 e c
example : tests check_ae7d3f2562ee_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十一条（节选）　必要时，主管机关可以决定对个别路段实行临时交通管制。
可选决策程序
-/
def check_f5ce9bba9c43_21 : Rule := ⟨"必要时，主管机关", some "必要时", none, .decision, "决定", "对个别路段实行临时交通管制"⟩
theorem rule_f5ce9bba9c43_21 (e : Evidence) (c : Claim) :
    review check_f5ce9bba9c43_21 e c = .supported ↔ supported check_f5ce9bba9c43_21 e c :=
  supported_iff check_f5ce9bba9c43_21 e c
example : tests check_f5ce9bba9c43_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十条（节选）　未成年人经其监护人同意或者由其监护人陪同，可以参加与其年龄、身心状况等相适应的志愿服务。
可选议事与提交程序
-/
def check_2ea001829bc1_10 : Rule := ⟨"未成年人经其监护人同意或者由其监护人陪同，", none, none, .convene, "参加", "与其年龄、身心状况等相适应的志愿服务"⟩
theorem rule_2ea001829bc1_10 (e : Evidence) (c : Claim) :
    review check_2ea001829bc1_10 e c = .supported ↔ supported check_2ea001829bc1_10 e c :=
  supported_iff check_2ea001829bc1_10 e c
example : tests check_2ea001829bc1_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十三条（节选）　数据处理者对其合法持有的数据，依法或者依照约定享有数据使用权益，可以进行开发利用；
可选办理方式
-/
def check_20f8718c0a5b_13 : Rule := ⟨"数据处理者对其合法持有的数据，依法或者依照约定享有数据使用权益，", none, none, .method, "进行", "开发利用"⟩
theorem rule_20f8718c0a5b_13 (e : Evidence) (c : Claim) :
    review check_20f8718c0a5b_13 e c = .supported ↔ supported check_20f8718c0a5b_13 e c :=
  supported_iff check_20f8718c0a5b_13 e c
example : tests check_20f8718c0a5b_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第九条（节选）　县级以上人民政府根据旅游发展规划，可以编制重点旅游资源开发利用、重大旅游项目建设的专项规划，
可选组织及规划
-/
def check_f1ee77ccddae_9 : Rule := ⟨"县级以上人民政府根据旅游发展规划，", none, none, .organization, "编制", "重点旅游资源开发利用、重大旅游项目建设的专项规划"⟩
theorem rule_f1ee77ccddae_9 (e : Evidence) (c : Claim) :
    review check_f1ee77ccddae_9 e c = .supported ↔ supported check_f1ee77ccddae_9 e c :=
  supported_iff check_f1ee77ccddae_9 e c
example : tests check_f1ee77ccddae_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十四条（节选）　对老、弱、病、残等不能到场投票的，经村民选举委员会决定可以设立流动投票箱，
可选组织及规划
-/
def check_1fce0984abe0_24 : Rule := ⟨"对老、弱、病、残等不能到场投票的，经村民选举委员会决定", some "经村民选举委员会决定", none, .organization, "设立", "流动投票箱"⟩
theorem rule_1fce0984abe0_24 (e : Evidence) (c : Claim) :
    review check_1fce0984abe0_24 e c = .supported ↔ supported check_1fce0984abe0_24 e c :=
  supported_iff check_1fce0984abe0_24 e c
example : tests check_1fce0984abe0_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十六条（节选）　林地使用者按照有关规定，可以通过承包、转包、联营、股份合作等方式经营林地，
可选办理方式
-/
def check_c5379a1fe1a7_16 : Rule := ⟨"林地使用者按照有关规定，", none, none, .method, "通过", "承包、转包、联营、股份合作等方式经营林地"⟩
theorem rule_c5379a1fe1a7_16 (e : Evidence) (c : Claim) :
    review check_c5379a1fe1a7_16 e c = .supported ↔ supported check_c5379a1fe1a7_16 e c :=
  supported_iff check_c5379a1fe1a7_16 e c
example : tests check_c5379a1fe1a7_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十八条（节选）　涉及国家安全或者重大利益以及其他到期不宜开放的档案，报经同级档案主管部门同意，可以延期开放。
可选决策程序
-/
def check_068a878dedaa_28 : Rule := ⟨"涉及国家安全或者重大利益以及其他到期不宜开放的档案，报经同级档案主管部门同意，", none, none, .decision, "延期", "开放"⟩
theorem rule_068a878dedaa_28 (e : Evidence) (c : Claim) :
    review check_068a878dedaa_28 e c = .supported ↔ supported check_068a878dedaa_28 e c :=
  supported_iff check_068a878dedaa_28 e c
example : tests check_068a878dedaa_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十条（节选）　档案馆可以根据需要建设灾难备份系统，
可选组织及规划
-/
def check_068a878dedaa_40 : Rule := ⟨"档案馆", none, some "根据需要", .organization, "建设", "灾难备份系统"⟩
theorem rule_068a878dedaa_40 (e : Evidence) (c : Claim) :
    review check_068a878dedaa_40 e c = .supported ↔ supported check_068a878dedaa_40 e c :=
  supported_iff check_068a878dedaa_40 e c
example : tests check_068a878dedaa_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十条（节选）　县级以上人民政府可以决定对本行政区域内的河道砂石资源按照政企分开的原则依法实行统一经营，
可选决策程序
-/
def check_4eae8bf072a2_20 : Rule := ⟨"县级以上人民政府", none, none, .decision, "决定", "对本行政区域内的河道砂石资源按照政企分开的原则依法实行统一经营"⟩
theorem rule_4eae8bf072a2_20 (e : Evidence) (c : Claim) :
    review check_4eae8bf072a2_20 e c = .supported ↔ supported check_4eae8bf072a2_20 e c :=
  supported_iff check_4eae8bf072a2_20 e c
example : tests check_4eae8bf072a2_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第十四条（节选）　对重大、疑难的价格认定事项，县级以上人民政府价格主管部门认为确有必要或者提出机关提出申请，可以通过听证会、座谈会等方式听取提出机关、当事人、利害关系人以及专家对价格认定事项的意见。
可选办理方式
-/
def check_b5ad06b48b6d_14 : Rule := ⟨"对重大、疑难的价格认定事项，县级以上人民政府价格主管部门认为确有必要或者提出机关提出申请，", none, none, .method, "通过", "听证会、座谈会等方式听取提出机关、当事人、利害关系人以及专家对价格认定事项的意见"⟩
theorem rule_b5ad06b48b6d_14 (e : Evidence) (c : Claim) :
    review check_b5ad06b48b6d_14 e c = .supported ↔ supported check_b5ad06b48b6d_14 e c :=
  supported_iff check_b5ad06b48b6d_14 e c
example : tests check_b5ad06b48b6d_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十九条（节选）　业主人数超过三百人的物业区域可以成立业主代表大会，
可选组织及规划
-/
def check_298c3d502484_19 : Rule := ⟨"业主人数超过三百人的物业区域", none, none, .organization, "成立", "业主代表大会"⟩
theorem rule_298c3d502484_19 (e : Evidence) (c : Claim) :
    review check_298c3d502484_19 e c = .supported ↔ supported check_298c3d502484_19 e c :=
  supported_iff check_298c3d502484_19 e c
example : tests check_298c3d502484_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第四条（节选）　鼓励大中型企业事业单位、科技园区设立科协基层组织，具备条件的乡（镇）、街道（社区）可以建立科协基层组织。
可选组织及规划
-/
def check_bdaaecb9f166_4 : Rule := ⟨"鼓励大中型企业事业单位、科技园区设立科协基层组织，具备条件的乡（镇）、街道（社区）", none, none, .organization, "建立", "科协基层组织"⟩
theorem rule_bdaaecb9f166_4 (e : Evidence) (c : Claim) :
    review check_bdaaecb9f166_4 e c = .supported ↔ supported check_bdaaecb9f166_4 e c :=
  supported_iff check_bdaaecb9f166_4 e c
example : tests check_bdaaecb9f166_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第四十三条（节选）　对侵害英雄烈士的姓名、肖像、名誉、荣誉，损害社会公共利益的行为，检察机关可以依法提起公益诉讼。
可选申请及提议
-/
def check_ebb28f10c8a3_43 : Rule := ⟨"对侵害英雄烈士的姓名、肖像、名誉、荣誉，损害社会公共利益的行为，检察机关", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_ebb28f10c8a3_43 (e : Evidence) (c : Claim) :
    review check_ebb28f10c8a3_43 e c = .supported ↔ supported check_ebb28f10c8a3_43 e c :=
  supported_iff check_ebb28f10c8a3_43 e c
example : tests check_ebb28f10c8a3_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第八条（节选）　县级以上人民政府财政部门可以依法委托有关部门或者单位实施部分行政事业性国有资产管理工作，
可选委托、授权及邀请
-/
def check_c95021a4b8fc_8 : Rule := ⟨"县级以上人民政府财政部门", none, some "依法", .entrust, "委托", "有关部门或者单位实施部分行政事业性国有资产管理工作"⟩
theorem rule_c95021a4b8fc_8 (e : Evidence) (c : Claim) :
    review check_c95021a4b8fc_8 e c = .supported ↔ supported check_c95021a4b8fc_8 e c :=
  supported_iff check_c95021a4b8fc_8 e c
example : tests check_c95021a4b8fc_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十五条（节选）　法律、法规、规章对行政执法程序未作规定或者规定不具体的，省人民政府的有关工作部门可以根据工作实际，制定相应的行政执法具体程序，
可选组织及规划
-/
def check_5c25e84629db_15 : Rule := ⟨"法律、法规、规章对行政执法程序未作规定或者规定不具体的，省人民政府的有关工作部门", none, some "根据工作实际", .organization, "制定", "相应的行政执法具体程序"⟩
theorem rule_5c25e84629db_15 (e : Evidence) (c : Claim) :
    review check_5c25e84629db_15 e c = .supported ↔ supported check_5c25e84629db_15 e c :=
  supported_iff check_5c25e84629db_15 e c
example : tests check_5c25e84629db_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十五条（节选）　对非物质文化遗产代表性项目数量集中、特色鲜明，形式和内涵保持完整的村镇、街区或者特定区域，可以依法设立文化生态保护区，
可选组织及规划
-/
def check_2bdfbe7f95fd_45 : Rule := ⟨"对非物质文化遗产代表性项目数量集中、特色鲜明，形式和内涵保持完整的村镇、街区或者特定区域，", none, some "依法", .organization, "设立", "文化生态保护区"⟩
theorem rule_2bdfbe7f95fd_45 (e : Evidence) (c : Claim) :
    review check_2bdfbe7f95fd_45 e c = .supported ↔ supported check_2bdfbe7f95fd_45 e c :=
  supported_iff check_2bdfbe7f95fd_45 e c
example : tests check_2bdfbe7f95fd_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
