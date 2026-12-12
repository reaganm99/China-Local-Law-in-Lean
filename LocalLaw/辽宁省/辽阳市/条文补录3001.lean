import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十六条（节选）　县（市）区文物行政主管部门对一般不可移动文物的登记应当包括文物名称、文物年代、本体构成、文物地址、权属性质、保存现状、保护设施、责任主体、保护措施、管理和监管部门、登记日期、登记机关等内容。
明确事项核对
-/
def check_43395950b01d_16 : Rule := ⟨"县（市）区文物行政主管部门对一般不可移动文物的登记", .specify, none, "包括", "文物名称、文物年代、本体构成、文物地址、权属性质、保存现状、保护设施、责任主体、保护措施、管理和监管部门、登记日期、登记机关等内容", []⟩
theorem rule_43395950b01d_16 (e : Evidence) :
    review check_43395950b01d_16 e = .unmet ↔ deficient check_43395950b01d_16 e :=
  gap_iff check_43395950b01d_16 e
example : tests check_43395950b01d_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十七条（节选）　地方性法规应当明确施行日期。
明确事项核对
-/
def check_4aa6790e2e10_77 : Rule := ⟨"地方性法规", .specify, none, "明确", "施行日期", []⟩
theorem rule_4aa6790e2e10_77 (e : Evidence) :
    review check_4aa6790e2e10_77 e = .unmet ↔ deficient check_4aa6790e2e10_77 e :=
  gap_iff check_4aa6790e2e10_77 e
example : tests check_4aa6790e2e10_77 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十三条（节选）　历史文化名镇、历史文化名村、历史文化街区、历史地段的保护范围应当包括核心保护范围和建设控制地带。
明确事项核对
-/
def check_645ab9e87136_13 : Rule := ⟨"历史文化名镇、历史文化名村、历史文化街区、历史地段的保护范围", .specify, none, "包括", "核心保护范围和建设控制地带", []⟩
theorem rule_645ab9e87136_13 (e : Evidence) :
    review check_645ab9e87136_13 e = .unmet ↔ deficient check_645ab9e87136_13 e :=
  gap_iff check_645ab9e87136_13 e
example : tests check_645ab9e87136_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
