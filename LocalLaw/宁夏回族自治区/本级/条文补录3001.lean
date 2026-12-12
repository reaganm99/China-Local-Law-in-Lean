import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十五条（节选）　列入会议议程的议案，提案人和有关的自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构应当提供相关的资料。
文书及材料核对
-/
def check_86c365e18969_25 : Rule := ⟨"列入会议议程的议案，提案人和有关的自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构", .submit, none, "提供", "相关的资料", []⟩
theorem rule_86c365e18969_25 (e : Evidence) :
    review check_86c365e18969_25 e = .unmet ↔ deficient check_86c365e18969_25 e :=
  gap_iff check_86c365e18969_25 e
example : tests check_86c365e18969_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十六条（节选）　罢免案的提出采用书面形式，应当写明罢免的理由，
明示记载内容核对
-/
def check_86c365e18969_46 : Rule := ⟨"罢免案的提出采用书面形式，", .record, none, "写明", "罢免的理由", []⟩
theorem rule_86c365e18969_46 (e : Evidence) :
    review check_86c365e18969_46 e = .unmet ↔ deficient check_86c365e18969_46 e :=
  gap_iff check_86c365e18969_46 e
example : tests check_86c365e18969_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十三条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_86c365e18969_53 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_86c365e18969_53 (e : Evidence) :
    review check_86c365e18969_53 e = .unmet ↔ deficient check_86c365e18969_53 e :=
  gap_iff check_86c365e18969_53 e
example : tests check_86c365e18969_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
