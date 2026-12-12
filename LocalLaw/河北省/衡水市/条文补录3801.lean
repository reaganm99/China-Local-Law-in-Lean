import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第三条（节选）　生态环境教育应当坚持统一规划、全民参与、分类实施、注重实效的原则。
原则适用核对
-/
def check_64c2593cbcf4_3 : Rule := ⟨"生态环境教育", none, .principle, "统一规划、全民参与、分类实施、注重实效的原则",
    "统一规划、全民参与、分类实施、注重实效的原则", [], none⟩
theorem rule_64c2593cbcf4_3 (e : Evidence) :
    review check_64c2593cbcf4_3 e = .unmet ↔ gap check_64c2593cbcf4_3 e :=
  gap_iff check_64c2593cbcf4_3 e
example : tests check_64c2593cbcf4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第三条（节选）　电梯安全工作应当遵守安全第一、预防为主、权责明确、便民高效、综合治理的原则。
遵守执行核对
-/
def check_3c3275fb22f5_3 : Rule := ⟨"电梯安全工作", none, .observe, "安全第一、预防为主、权责明确、便民高效、综合治理的原则",
    "安全第一、预防为主、权责明确、便民高效、综合治理的原则", [], none⟩
theorem rule_3c3275fb22f5_3 (e : Evidence) :
    review check_3c3275fb22f5_3 e = .unmet ↔ gap check_3c3275fb22f5_3 e :=
  gap_iff check_3c3275fb22f5_3 e
example : tests check_3c3275fb22f5_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
