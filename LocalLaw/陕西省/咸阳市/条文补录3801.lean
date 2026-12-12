import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第四条（节选）　东庄水库库区周边管理应当坚持生态优先、绿色发展、政府主导、部门共治、社会参与、协同治理、综合利用的原则。
原则适用核对
-/
def check_02bd70752234_4 : Rule := ⟨"东庄水库库区周边管理", none, .principle, "生态优先、绿色发展、政府主导、部门共治、社会参与、协同治理、综合利用的原则",
    "生态优先、绿色发展、政府主导、部门共治、社会参与、协同治理、综合利用的原则", [], none⟩
theorem rule_02bd70752234_4 (e : Evidence) :
    review check_02bd70752234_4 e = .unmet ↔ gap check_02bd70752234_4 e :=
  gap_iff check_02bd70752234_4 e
example : tests check_02bd70752234_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二条（节选）　大佛寺石窟的保护、管理和合理利用以及在大佛寺石窟保护区划内游览、考察或者进行其他活动，应当遵守本条例。
遵守执行核对
-/
def check_09534db470f8_2 : Rule := ⟨"大佛寺石窟的保护、管理和合理利用以及在大佛寺石窟保护区划内游览、考察或者进行其他活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_09534db470f8_2 (e : Evidence) :
    review check_09534db470f8_2 e = .unmet ↔ gap check_09534db470f8_2 e :=
  gap_iff check_09534db470f8_2 e
example : tests check_09534db470f8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
