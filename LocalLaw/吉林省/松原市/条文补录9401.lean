import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十三条（节选）　立法规划立项论证评估、征求意见以及立法规划的通过、调整等，参照本章编制立法计划有关规定执行。
按参照援引核对办理
-/
def check_d308f6e77b95_13 : Rule :=
  ⟨"立法规划立项论证评估、征求意见以及立法规划的通过、调整等，", "参照", "本章编制立法计划有关规定", "执行", .analogous⟩
theorem rule_d308f6e77b95_13 (e : Evidence) :
    review check_d308f6e77b95_13 e = success check_d308f6e77b95_13.mode ↔
    e.scope check_d308f6e77b95_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d308f6e77b95_13.authority = .yes ∧ e.version check_d308f6e77b95_13.authority = .yes ∧
    route check_d308f6e77b95_13 e = .yes ∧ e.performed check_d308f6e77b95_13.act = .yes ∧
    e.conformity check_d308f6e77b95_13.authority check_d308f6e77b95_13.act = .yes :=
  success_iff check_d308f6e77b95_13 e
example : tests check_d308f6e77b95_13 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十七条（节选）　本条例所称建设项目，限于应当按照本条例规定落实海绵城市建设要求及相关标准和技术规范的新建、改建、扩建项目。
按明文援引核对办理
-/
def check_cf90b48eede3_37 : Rule :=
  ⟨"本条例所称建设项目，限于应当", "按照", "本条例规定", "落实海绵城市建设要求及相关标准和技术规范的新建、改建、扩建项目", .direct⟩
theorem rule_cf90b48eede3_37 (e : Evidence) :
    review check_cf90b48eede3_37 e = success check_cf90b48eede3_37.mode ↔
    e.scope check_cf90b48eede3_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cf90b48eede3_37.authority = .yes ∧ e.version check_cf90b48eede3_37.authority = .yes ∧
    route check_cf90b48eede3_37 e = .yes ∧ e.performed check_cf90b48eede3_37.act = .yes ∧
    e.conformity check_cf90b48eede3_37.authority check_cf90b48eede3_37.act = .yes :=
  success_iff check_cf90b48eede3_37 e
example : tests check_cf90b48eede3_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
