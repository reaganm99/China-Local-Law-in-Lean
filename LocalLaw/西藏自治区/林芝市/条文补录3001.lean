import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十条（节选）　向常务委员会提出议案，应当同时报送议案文本和说明。
文书及材料核对
-/
def check_31051b4ec6b7_20 : Rule := ⟨"向常务委员会提出议案，", .submit, some "同时", "报送", "议案文本和说明", []⟩
theorem rule_31051b4ec6b7_20 (e : Evidence) :
    review check_31051b4ec6b7_20 e = .unmet ↔ deficient check_31051b4ec6b7_20 e :=
  gap_iff check_31051b4ec6b7_20 e
example : tests check_31051b4ec6b7_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十七条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_bbf407120c28_47 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_bbf407120c28_47 (e : Evidence) :
    review check_bbf407120c28_47 e = .unmet ↔ deficient check_bbf407120c28_47 e :=
  gap_iff check_bbf407120c28_47 e
example : tests check_bbf407120c28_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十一条（节选）　质询案应当写明质询对象、质询问题和内容。
明示记载内容核对
-/
def check_bbf407120c28_51 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询问题和内容", []⟩
theorem rule_bbf407120c28_51 (e : Evidence) :
    review check_bbf407120c28_51 e = .unmet ↔ deficient check_bbf407120c28_51 e :=
  gap_iff check_bbf407120c28_51 e
example : tests check_bbf407120c28_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
