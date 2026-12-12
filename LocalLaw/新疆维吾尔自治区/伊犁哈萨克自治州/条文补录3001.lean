import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十四条（节选）　提出地方性法规修正案，应当附有法规修正草案。
附件内容核对
-/
def check_e565cc57b887_24 : Rule := ⟨"提出地方性法规修正案，", .attach, none, "附有", "法规修正草案", []⟩
theorem rule_e565cc57b887_24 (e : Evidence) :
    review check_e565cc57b887_24 e = .unmet ↔ deficient check_e565cc57b887_24 e :=
  gap_iff check_e565cc57b887_24 e
example : tests check_e565cc57b887_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十四条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_e565cc57b887_44 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_e565cc57b887_44 (e : Evidence) :
    review check_e565cc57b887_44 e = .unmet ↔ deficient check_e565cc57b887_44 e :=
  gap_iff check_e565cc57b887_44 e
example : tests check_e565cc57b887_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十一条（节选）　质询案必须写明质询对象和质询的问题、内容。
明示记载内容核对
-/
def check_e565cc57b887_51 : Rule := ⟨"质询案", .record, none, "写明", "质询对象和质询的问题、内容", []⟩
theorem rule_e565cc57b887_51 (e : Evidence) :
    review check_e565cc57b887_51 e = .unmet ↔ deficient check_e565cc57b887_51 e :=
  gap_iff check_e565cc57b887_51 e
example : tests check_e565cc57b887_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
