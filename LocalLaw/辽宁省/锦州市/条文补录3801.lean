import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第一条（节选）　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其监督管理等活动，应当遵守《中华人民共和国生态环境法典》等法律、法规和本条例。
遵守执行核对
-/
def check_ca5b42bc3595_1 : Rule := ⟨"本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其监督管理等活动，", some "本市行政区域内", .observe, "《中华人民共和国生态环境法典》等法律、法规和本条例",
    "《中华人民共和国生态环境法典》等法律、法规和本条例", [], none⟩
theorem rule_ca5b42bc3595_1 (e : Evidence) :
    review check_ca5b42bc3595_1 e = .unmet ↔ gap check_ca5b42bc3595_1 e :=
  gap_iff check_ca5b42bc3595_1 e
example : tests check_ca5b42bc3595_1 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十条（节选）　向环境排放经过处理的畜禽养殖废弃物，应当符合排放标准和要求。
符合要求核对
-/
def check_8141e4b42705_10 : Rule := ⟨"向环境排放经过处理的畜禽养殖废弃物，", none, .matchRule, "排放标准和要求",
    "排放标准和要求", [], none⟩
theorem rule_8141e4b42705_10 (e : Evidence) :
    review check_8141e4b42705_10 e = .unmet ↔ gap check_8141e4b42705_10 e :=
  gap_iff check_8141e4b42705_10 e
example : tests check_8141e4b42705_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
