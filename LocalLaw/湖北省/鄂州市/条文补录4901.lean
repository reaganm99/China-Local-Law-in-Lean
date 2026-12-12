import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第十三条（节选）　施工现场建筑垃圾管理单位应当加强施工现场管理，在施工现场划定建筑垃圾分类贮存场所，分类收集建筑垃圾，不得混入生活垃圾或者其他固体废物。
先义务后禁止分句核对
-/
def check_e953b6735b21_13 : Rule :=
  ⟨⟨"施工现场建筑垃圾管理单位", .must, "加强施工现场管理，在施工现场划定建筑垃圾分类贮存场所，分类收集建筑垃圾"⟩, ⟨"施工现场建筑垃圾管理单位", .mustNot, "混入生活垃圾或者其他固体废物"⟩⟩
theorem rule_e953b6735b21_13 (e : Evidence) :
    review check_e953b6735b21_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e953b6735b21_13.first = .yes ∧ e.happened true check_e953b6735b21_13.first = desired .must) ∧
      (e.applies false check_e953b6735b21_13.second = .yes ∧ e.happened false check_e953b6735b21_13.second = desired .mustNot) :=
  both_iff check_e953b6735b21_13 e
example : tests check_e953b6735b21_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
