import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十八条（节选）　地方性法规案的提出、审议，按照本市制定地方性法规有关规定办理。
按明文援引核对办理
-/
def check_7088bbed4a44_28 : Rule :=
  ⟨"地方性法规案的提出、审议，", "按照", "本市制定地方性法规有关规定", "办理", .direct⟩
theorem rule_7088bbed4a44_28 (e : Evidence) :
    review check_7088bbed4a44_28 e = success check_7088bbed4a44_28.mode ↔
    e.scope check_7088bbed4a44_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7088bbed4a44_28.authority = .yes ∧ e.version check_7088bbed4a44_28.authority = .yes ∧
    route check_7088bbed4a44_28 e = .yes ∧ e.performed check_7088bbed4a44_28.act = .yes ∧
    e.conformity check_7088bbed4a44_28.authority check_7088bbed4a44_28.act = .yes :=
  success_iff check_7088bbed4a44_28 e
example : tests check_7088bbed4a44_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十五条（节选）　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当根据法律法规或者有关规定将调整方案提请常务委员会审查和批准，并予以公布。
按明文援引核对办理
-/
def check_7088bbed4a44_35 : Rule :=
  ⟨"国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当", "根据", "法律法规或者有关规定", "将调整方案提请常务委员会审查和批准，并予以公布", .direct⟩
theorem rule_7088bbed4a44_35 (e : Evidence) :
    review check_7088bbed4a44_35 e = success check_7088bbed4a44_35.mode ↔
    e.scope check_7088bbed4a44_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7088bbed4a44_35.authority = .yes ∧ e.version check_7088bbed4a44_35.authority = .yes ∧
    route check_7088bbed4a44_35 e = .yes ∧ e.performed check_7088bbed4a44_35.act = .yes ∧
    e.conformity check_7088bbed4a44_35.authority check_7088bbed4a44_35.act = .yes :=
  success_iff check_7088bbed4a44_35 e
example : tests check_7088bbed4a44_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十六条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_7088bbed4a44_36 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_7088bbed4a44_36 (e : Evidence) :
    review check_7088bbed4a44_36 e = success check_7088bbed4a44_36.mode ↔
    e.scope check_7088bbed4a44_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7088bbed4a44_36.authority = .yes ∧ e.version check_7088bbed4a44_36.authority = .yes ∧
    route check_7088bbed4a44_36 e = .yes ∧ e.performed check_7088bbed4a44_36.act = .yes ∧
    e.conformity check_7088bbed4a44_36.authority check_7088bbed4a44_36.act = .yes :=
  success_iff check_7088bbed4a44_36 e
example : tests check_7088bbed4a44_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十条（节选）　市人民代表大会会议选举、补选常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，海南省人民代表大会代表，表决通过专门委员会主任委员、副主任委员和委员，按照会议选举办法和通过人选办法的规定进行。
按明文援引核对办理
-/
def check_7088bbed4a44_40 : Rule :=
  ⟨"市人民代表大会会议选举、补选常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，海南省人民代表大会代表，表决通过专门委员会主任委员、副主任委员和委员，", "按照", "会议选举办法和通过人选办法的规定", "进行", .direct⟩
theorem rule_7088bbed4a44_40 (e : Evidence) :
    review check_7088bbed4a44_40 e = success check_7088bbed4a44_40.mode ↔
    e.scope check_7088bbed4a44_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7088bbed4a44_40.authority = .yes ∧ e.version check_7088bbed4a44_40.authority = .yes ∧
    route check_7088bbed4a44_40 e = .yes ∧ e.performed check_7088bbed4a44_40.act = .yes ∧
    e.conformity check_7088bbed4a44_40.authority check_7088bbed4a44_40.act = .yes :=
  success_iff check_7088bbed4a44_40 e
example : tests check_7088bbed4a44_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
