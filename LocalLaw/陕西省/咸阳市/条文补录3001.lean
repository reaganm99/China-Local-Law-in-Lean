import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十条（节选）　技术交易应当依法订立书面合同。
签署事项核对
-/
def check_736701d5a470_30 : Rule := ⟨"技术交易", .sign, some "依法", "订立", "书面合同", []⟩
theorem rule_736701d5a470_30 (e : Evidence) :
    review check_736701d5a470_30 e = .unmet ↔ deficient check_736701d5a470_30 e :=
  gap_iff check_736701d5a470_30 e
example : tests check_736701d5a470_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十一条（节选）　县（市、区）人民政府应当明确秸秆清收转运责任，
明确事项核对
-/
def check_c3614a2155ae_11 : Rule := ⟨"县（市、区）人民政府", .specify, none, "明确", "秸秆清收转运责任", []⟩
theorem rule_c3614a2155ae_11 (e : Evidence) :
    review check_c3614a2155ae_11 e = .unmet ↔ deficient check_c3614a2155ae_11 e :=
  gap_iff check_c3614a2155ae_11 e
example : tests check_c3614a2155ae_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
