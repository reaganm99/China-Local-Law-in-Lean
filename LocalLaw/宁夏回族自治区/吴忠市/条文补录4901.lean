import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十八条（节选）　收集、运输生活垃圾的单位和个人应当文明作业，保持运输工具密闭、清洁，防止生活垃圾遗漏、撒落，不得混合收运、处理已分类的生活垃圾。
先义务后禁止分句核对
-/
def check_0ed34c737008_38 : Rule :=
  ⟨⟨"收集、运输生活垃圾的单位和个人", .must, "文明作业，保持运输工具密闭、清洁，防止生活垃圾遗漏、撒落"⟩, ⟨"收集、运输生活垃圾的单位和个人", .mustNot, "混合收运、处理已分类的生活垃圾"⟩⟩
theorem rule_0ed34c737008_38 (e : Evidence) :
    review check_0ed34c737008_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0ed34c737008_38.first = .yes ∧ e.happened true check_0ed34c737008_38.first = desired .must) ∧
      (e.applies false check_0ed34c737008_38.second = .yes ∧ e.happened false check_0ed34c737008_38.second = desired .mustNot) :=
  both_iff check_0ed34c737008_38 e
example : tests check_0ed34c737008_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
