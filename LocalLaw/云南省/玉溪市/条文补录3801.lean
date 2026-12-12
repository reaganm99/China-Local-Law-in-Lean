import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第二条（节选）　本市行政区域内纳入名录管理的泉域水资源的保护、管理、利用、监督等活动，应当遵守本条例。
遵守执行核对
-/
def check_aa6ea792ce09_2 : Rule := ⟨"本市行政区域内纳入名录管理的泉域水资源的保护、管理、利用、监督等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aa6ea792ce09_2 (e : Evidence) :
    review check_aa6ea792ce09_2 e = .unmet ↔ gap check_aa6ea792ce09_2 e :=
  gap_iff check_aa6ea792ce09_2 e
example : tests check_aa6ea792ce09_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第三条（节选）　集中式饮用水水源地保护应当遵循保护优先、科学规划、系统治理、属地管理、社会参与、确保安全的原则。
原则适用核对
-/
def check_db6e3f0fe175_3 : Rule := ⟨"集中式饮用水水源地保护", none, .principle, "保护优先、科学规划、系统治理、属地管理、社会参与、确保安全的原则",
    "保护优先、科学规划、系统治理、属地管理、社会参与、确保安全的原则", [], none⟩
theorem rule_db6e3f0fe175_3 (e : Evidence) :
    review check_db6e3f0fe175_3 e = .unmet ↔ gap check_db6e3f0fe175_3 e :=
  gap_iff check_db6e3f0fe175_3 e
example : tests check_db6e3f0fe175_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
