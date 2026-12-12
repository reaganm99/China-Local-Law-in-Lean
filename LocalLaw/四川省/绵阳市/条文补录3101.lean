import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_72594047bd5b_28 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_72594047bd5b_28 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_28 e c = .supported ↔ supported check_72594047bd5b_28 e c :=
  supported_iff check_72594047bd5b_28 e c
example : tests check_72594047bd5b_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_72594047bd5b_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_72594047bd5b_30 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_30 e c = .supported ↔ supported check_72594047bd5b_30 e c :=
  supported_iff check_72594047bd5b_30 e c
example : tests check_72594047bd5b_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三十七条（节选）　常务委员会审议法规案时，根据实际需要，可以召开全体会议，
可选议事与提交程序
-/
def check_72594047bd5b_37 : Rule := ⟨"常务委员会审议法规案时，根据实际需要，", some "根据实际需要", none, .convene, "召开", "全体会议"⟩
theorem rule_72594047bd5b_37 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_37 e c = .supported ↔ supported check_72594047bd5b_37 e c :=
  supported_iff check_72594047bd5b_37 e c
example : tests check_72594047bd5b_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十一条（节选）　有关的专门委员会审议地方性法规案或者有关的常务委员会工作机构审查地方性法规案时，可以邀请其他专门委员会、常务委员会工作机构的成员和市人民代表大会代表列席会议，
可选委托、授权及邀请
-/
def check_72594047bd5b_41 : Rule := ⟨"有关的专门委员会审议地方性法规案或者有关的常务委员会工作机构审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会、常务委员会工作机构的成员和市人民代表大会代表列席会议"⟩
theorem rule_72594047bd5b_41 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_41 e c = .supported ↔ supported check_72594047bd5b_41 e c :=
  supported_iff check_72594047bd5b_41 e c
example : tests check_72594047bd5b_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十三条（节选）　常务委员会工作机构审查地方性法规案时，根据实际需要，可以要求有关机关、组织派有关负责人说明情况。
可选申请及提议
-/
def check_72594047bd5b_43 : Rule := ⟨"常务委员会工作机构审查地方性法规案时，根据实际需要，", some "根据实际需要", none, .request, "要求", "有关机关、组织派有关负责人说明情况"⟩
theorem rule_72594047bd5b_43 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_43 e c = .supported ↔ supported check_72594047bd5b_43 e c :=
  supported_iff check_72594047bd5b_43 e c
example : tests check_72594047bd5b_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十九条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_72594047bd5b_49 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_72594047bd5b_49 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_49 e c = .supported ↔ supported check_72594047bd5b_49 e c :=
  supported_iff check_72594047bd5b_49 e c
example : tests check_72594047bd5b_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十二条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_72594047bd5b_52 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_72594047bd5b_52 (e : Evidence) (c : Claim) :
    review check_72594047bd5b_52 e c = .supported ↔ supported check_72594047bd5b_52 e c :=
  supported_iff check_72594047bd5b_52 e c
example : tests check_72594047bd5b_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十八条（节选）　距离管网较远、人口密集的农村地区，可以建设农村生活污水集中处理设施；
可选组织及规划
-/
def check_958467b713fd_18 : Rule := ⟨"距离管网较远、人口密集的农村地区，", none, none, .organization, "建设", "农村生活污水集中处理设施"⟩
theorem rule_958467b713fd_18 (e : Evidence) (c : Claim) :
    review check_958467b713fd_18 e c = .supported ↔ supported check_958467b713fd_18 e c :=
  supported_iff check_958467b713fd_18 e c
example : tests check_958467b713fd_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十条（节选）　对建设年限较长、配套设施不健全、不具备实施市场化物业服务条件的老旧住宅小区，可以组织实施基本物业服务。
可选组织及规划
-/
def check_f64256987074_40 : Rule := ⟨"对建设年限较长、配套设施不健全、不具备实施市场化物业服务条件的老旧住宅小区，", none, none, .organization, "组织实施", "基本物业服务"⟩
theorem rule_f64256987074_40 (e : Evidence) (c : Claim) :
    review check_f64256987074_40 e c = .supported ↔ supported check_f64256987074_40 e c :=
  supported_iff check_f64256987074_40 e c
example : tests check_f64256987074_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
