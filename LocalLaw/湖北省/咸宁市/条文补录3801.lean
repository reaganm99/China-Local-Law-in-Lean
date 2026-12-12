import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第三条（节选）　古桂花树保护应当遵循政府主导、社会参与、属地管理、原地保护、科学管护的原则。
原则适用核对
-/
def check_1d395759dc42_3 : Rule := ⟨"古桂花树保护", none, .principle, "政府主导、社会参与、属地管理、原地保护、科学管护的原则",
    "政府主导、社会参与、属地管理、原地保护、科学管护的原则", [], none⟩
theorem rule_1d395759dc42_3 (e : Evidence) :
    review check_1d395759dc42_3 e = .unmet ↔ gap check_1d395759dc42_3 e :=
  gap_iff check_1d395759dc42_3 e
example : tests check_1d395759dc42_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第三条（节选）　既有住宅加装电梯工作应当遵循政府引导、业主自愿、协商共治、建管并重、保障安全的原则。
原则适用核对
-/
def check_d9457914818a_3 : Rule := ⟨"既有住宅加装电梯工作", none, .principle, "政府引导、业主自愿、协商共治、建管并重、保障安全的原则",
    "政府引导、业主自愿、协商共治、建管并重、保障安全的原则", [], none⟩
theorem rule_d9457914818a_3 (e : Evidence) :
    review check_d9457914818a_3 e = .unmet ↔ gap check_d9457914818a_3 e :=
  gap_iff check_d9457914818a_3 e
example : tests check_d9457914818a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二条（节选）　在淦河流域开展生态环境保护和修复以及淦河流域各类生产生活、开发建设活动，应当遵守本条例。
遵守执行核对
-/
def check_a89886fb643f_2 : Rule := ⟨"在淦河流域开展生态环境保护和修复以及淦河流域各类生产生活、开发建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a89886fb643f_2 (e : Evidence) :
    review check_a89886fb643f_2 e = .unmet ↔ gap check_a89886fb643f_2 e :=
  gap_iff check_a89886fb643f_2 e
example : tests check_a89886fb643f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第二条（节选）　在西凉湖流域开展西凉湖保护以及从事各类生产生活、开发建设等活动，应当遵守本条例。
遵守执行核对
-/
def check_d9d13e4a2565_2 : Rule := ⟨"在西凉湖流域开展西凉湖保护以及从事各类生产生活、开发建设等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d9d13e4a2565_2 (e : Evidence) :
    review check_d9d13e4a2565_2 e = .unmet ↔ gap check_d9d13e4a2565_2 e :=
  gap_iff check_d9d13e4a2565_2 e
example : tests check_d9d13e4a2565_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
