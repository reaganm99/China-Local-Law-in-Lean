import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第九条（节选）　法律规定的机关和有关组织对三都澳海域内污染环境、破坏生态，损害社会公共利益的行为可以依法提起公益诉讼。
可选申请及提议
-/
def check_a22f20a4fa58_9 : Rule := ⟨"法律规定的机关和有关组织对三都澳海域内污染环境、破坏生态，损害社会公共利益的行为", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_a22f20a4fa58_9 (e : Evidence) (c : Claim) :
    review check_a22f20a4fa58_9 e c = .supported ↔ supported check_a22f20a4fa58_9 e c :=
  supported_iff check_a22f20a4fa58_9 e c
example : tests check_a22f20a4fa58_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_be098a8d2e5b_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_be098a8d2e5b_24 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_24 e c = .supported ↔ supported check_be098a8d2e5b_24 e c :=
  supported_iff check_be098a8d2e5b_24 e c
example : tests check_be098a8d2e5b_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_be098a8d2e5b_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_be098a8d2e5b_26 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_26 e c = .supported ↔ supported check_be098a8d2e5b_26 e c :=
  supported_iff check_be098a8d2e5b_26 e c
example : tests check_be098a8d2e5b_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第二十九条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_be098a8d2e5b_29 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_be098a8d2e5b_29 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_29 e c = .supported ↔ supported check_be098a8d2e5b_29 e c :=
  supported_iff check_be098a8d2e5b_29 e c
example : tests check_be098a8d2e5b_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十六条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_be098a8d2e5b_36 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_be098a8d2e5b_36 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_36 e c = .supported ↔ supported check_be098a8d2e5b_36 e c :=
  supported_iff check_be098a8d2e5b_36 e c
example : tests check_be098a8d2e5b_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十八条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_be098a8d2e5b_38 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_be098a8d2e5b_38 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_38 e c = .supported ↔ supported check_be098a8d2e5b_38 e c :=
  supported_iff check_be098a8d2e5b_38 e c
example : tests check_be098a8d2e5b_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十六条（节选）　在符合土地利用总体规划和城市总体规划前提下，经市、县（市）人民政府批准，农村集体经济组织可以使用存量集体建设用地建设公共停车场。
可选办理方式
-/
def check_9fa9361329b2_16 : Rule := ⟨"在符合土地利用总体规划和城市总体规划前提下，经市、县（市）人民政府批准，农村集体经济组织", some "经市、县（市）人民政府批准", none, .method, "使用", "存量集体建设用地建设公共停车场"⟩
theorem rule_9fa9361329b2_16 (e : Evidence) (c : Claim) :
    review check_9fa9361329b2_16 e c = .supported ↔ supported check_9fa9361329b2_16 e c :=
  supported_iff check_9fa9361329b2_16 e c
example : tests check_9fa9361329b2_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第十九条（节选）　大型户外广告在设置许可有效期内，因户外广告设置专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，城市管理主管部门可以撤回设置许可，
可选决策程序
-/
def check_8469af3207e6_19 : Rule := ⟨"大型户外广告在设置许可有效期内，因户外广告设置专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，城市管理主管部门", none, none, .decision, "撤回", "设置许可"⟩
theorem rule_8469af3207e6_19 (e : Evidence) (c : Claim) :
    review check_8469af3207e6_19 e c = .supported ↔ supported check_8469af3207e6_19 e c :=
  supported_iff check_8469af3207e6_19 e c
example : tests check_8469af3207e6_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第二十一条（节选）　新建公益性的木拱廊桥，县（市、区）人民政府、乡（镇）人民政府和街道办事处可以给予财政奖补。
可选办理方式
-/
def check_1f7454a102f4_21 : Rule := ⟨"新建公益性的木拱廊桥，县（市、区）人民政府、乡（镇）人民政府和街道办事处", none, none, .method, "给予", "财政奖补"⟩
theorem rule_1f7454a102f4_21 (e : Evidence) (c : Claim) :
    review check_1f7454a102f4_21 e c = .supported ↔ supported check_1f7454a102f4_21 e c :=
  supported_iff check_1f7454a102f4_21 e c
example : tests check_1f7454a102f4_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
