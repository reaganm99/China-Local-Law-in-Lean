import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四条（节选）　市、区县人民政府应当转变经济发展方式，优化产业结构和布局，加大对大气污染防治的财政投入，建立健全大气污染防治协调机制，督促有关部门依法履行监督管理职责。开发区管理委员会应当做好本开发区范围内的大气污染防治工作。
两项义务分句核对
-/
def check_cb6296618fdc_4 : Rule :=
  ⟨⟨"市、区县人民政府", .must, "转变经济发展方式，优化产业结构和布局，加大对大气污染防治的财政投入，建立健全大气污染防治协调机制，督促有关部门依法履行监督管理职责"⟩, ⟨"开发区管理委员会", .must, "做好本开发区范围内的大气污染防治工作"⟩⟩
theorem rule_cb6296618fdc_4 (e : Evidence) :
    review check_cb6296618fdc_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cb6296618fdc_4.first = .yes ∧ e.happened true check_cb6296618fdc_4.first = desired .must) ∧
      (e.applies false check_cb6296618fdc_4.second = .yes ∧ e.happened false check_cb6296618fdc_4.second = desired .must) :=
  both_iff check_cb6296618fdc_4 e
example : tests check_cb6296618fdc_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
