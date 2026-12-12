import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a743fc9b5b9e_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a743fc9b5b9e_12 (e : Evidence) (c : Claim) :
    review check_a743fc9b5b9e_12 e c = .supported ↔ supported check_a743fc9b5b9e_12 e c :=
  supported_iff check_a743fc9b5b9e_12 e c
example : tests check_a743fc9b5b9e_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a743fc9b5b9e_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a743fc9b5b9e_14 (e : Evidence) (c : Claim) :
    review check_a743fc9b5b9e_14 e c = .supported ↔ supported check_a743fc9b5b9e_14 e c :=
  supported_iff check_a743fc9b5b9e_14 e c
example : tests check_a743fc9b5b9e_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十六条（节选）　农村垃圾的清扫、收集、运输和处置活动，可以通过公开招标等市场竞争方式确定专业企业具体实施。
可选办理方式
-/
def check_224267fe70b0_26 : Rule := ⟨"农村垃圾的清扫、收集、运输和处置活动，", none, none, .method, "通过", "公开招标等市场竞争方式确定专业企业具体实施"⟩
theorem rule_224267fe70b0_26 (e : Evidence) (c : Claim) :
    review check_224267fe70b0_26 e c = .supported ↔ supported check_224267fe70b0_26 e c :=
  supported_iff check_224267fe70b0_26 e c
example : tests check_224267fe70b0_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第五条（节选）　市、县（区）可以设立市容治理综合协调机构，
可选组织及规划
-/
def check_14f988fc7124_5 : Rule := ⟨"市、县（区）", none, none, .organization, "设立", "市容治理综合协调机构"⟩
theorem rule_14f988fc7124_5 (e : Evidence) (c : Claim) :
    review check_14f988fc7124_5 e c = .supported ↔ supported check_14f988fc7124_5 e c :=
  supported_iff check_14f988fc7124_5 e c
example : tests check_14f988fc7124_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
