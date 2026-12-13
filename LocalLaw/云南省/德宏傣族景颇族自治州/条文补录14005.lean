import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第七条（节选）　停留期限拟超过3个月的，应当自居住之日起15日内办理养犬登记。
登记备案要求
-/
def check_a0f84fdbd3e2_7 : Rule := ⟨"停留期限拟超过3个月的，", none, "自居住之日起15日内办理养犬", none, .register, "登记", ""⟩
theorem rule_a0f84fdbd3e2_7 (e : Evidence) :
    review check_a0f84fdbd3e2_7 e = .missing ↔ gap check_a0f84fdbd3e2_7 e :=
  gap_iff check_a0f84fdbd3e2_7 e
example : tests check_a0f84fdbd3e2_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
