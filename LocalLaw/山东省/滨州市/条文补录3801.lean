import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二条（节选）　本市城乡规划的制定、实施、修改、监督管理，以及在规划区内进行的建设活动，应当遵守本条例。
遵守执行核对
-/
def check_0c9ba6bfcf7f_2 : Rule := ⟨"本市城乡规划的制定、实施、修改、监督管理，以及在规划区内进行的建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0c9ba6bfcf7f_2 (e : Evidence) :
    review check_0c9ba6bfcf7f_2 e = .unmet ↔ gap check_0c9ba6bfcf7f_2 e :=
  gap_iff check_0c9ba6bfcf7f_2 e
example : tests check_0c9ba6bfcf7f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第四条（节选）　海岸带的生态保护与利用应当遵循保护优先、节约利用、陆海统筹、科学整治、绿色共享原则。
原则适用核对
-/
def check_f21cdff5701b_4 : Rule := ⟨"海岸带的生态保护与利用", none, .principle, "保护优先、节约利用、陆海统筹、科学整治、绿色共享原则",
    "保护优先、节约利用、陆海统筹、科学整治、绿色共享原则", [], none⟩
theorem rule_f21cdff5701b_4 (e : Evidence) :
    review check_f21cdff5701b_4 e = .unmet ↔ gap check_f21cdff5701b_4 e :=
  gap_iff check_f21cdff5701b_4 e
example : tests check_f21cdff5701b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第三条（节选）　生活垃圾分类管理工作应当坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
原则适用核对
-/
def check_d22a4a909097_3 : Rule := ⟨"生活垃圾分类管理工作", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则",
    "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则", [], none⟩
theorem rule_d22a4a909097_3 (e : Evidence) :
    review check_d22a4a909097_3 e = .unmet ↔ gap check_d22a4a909097_3 e :=
  gap_iff check_d22a4a909097_3 e
example : tests check_d22a4a909097_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第四条（节选）　社会心理服务工作应当坚持预防为主、突出重点、问题导向、注重实效的原则。
原则适用核对
-/
def check_c22166a9042d_4 : Rule := ⟨"社会心理服务工作", none, .principle, "预防为主、突出重点、问题导向、注重实效的原则",
    "预防为主、突出重点、问题导向、注重实效的原则", [], none⟩
theorem rule_c22166a9042d_4 (e : Evidence) :
    review check_c22166a9042d_4 e = .unmet ↔ gap check_c22166a9042d_4 e :=
  gap_iff check_c22166a9042d_4 e
example : tests check_c22166a9042d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第四条（节选）　网格化服务管理工作应当坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_bdce0a67b747_4 : Rule := ⟨"网格化服务管理工作", none, .principle, "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_bdce0a67b747_4 (e : Evidence) :
    review check_bdce0a67b747_4 e = .unmet ↔ gap check_bdce0a67b747_4 e :=
  gap_iff check_bdce0a67b747_4 e
example : tests check_bdce0a67b747_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
