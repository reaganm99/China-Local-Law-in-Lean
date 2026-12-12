import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第八条（节选）　法规草案的说明应当包括制定该法规的必要性、立法依据和主要内容。
明确事项核对
-/
def check_db41dffc243e_8 : Rule := ⟨"法规草案的说明", .specify, none, "包括", "制定该法规的必要性、立法依据和主要内容", []⟩
theorem rule_db41dffc243e_8 (e : Evidence) :
    review check_db41dffc243e_8 e = .unmet ↔ deficient check_db41dffc243e_8 e :=
  gap_iff check_db41dffc243e_8 e
example : tests check_db41dffc243e_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十五条（节选）　实行行政审批告知承诺的，相关部门应当一次性告知申请人审批条件和需要提交的材料，
说明与告知内容核对
-/
def check_48e94eece620_15 : Rule := ⟨"实行行政审批告知承诺的，相关部门", .explain, some "一次性", "告知", "申请人审批条件和需要提交的材料", []⟩
theorem rule_48e94eece620_15 (e : Evidence) :
    review check_48e94eece620_15 e = .unmet ↔ deficient check_48e94eece620_15 e :=
  gap_iff check_48e94eece620_15 e
example : tests check_48e94eece620_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十六条（节选）　申请人在规定时限内补齐材料，经审查符合法定要求的，应当作出登记、审批决定。
文书及材料核对
-/
def check_48e94eece620_16 : Rule := ⟨"申请人在规定时限内补齐材料，经审查符合法定要求的，", .submit, none, "作出", "登记、审批决定", []⟩
theorem rule_48e94eece620_16 (e : Evidence) :
    review check_48e94eece620_16 e = .unmet ↔ deficient check_48e94eece620_16 e :=
  gap_iff check_48e94eece620_16 e
example : tests check_48e94eece620_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十三条（节选）　政府投资建设项目的可行性研究报告、初步设计应当明确海绵城市建设相关要求和内容。
明确事项核对
-/
def check_f5a665315370_13 : Rule := ⟨"政府投资建设项目的可行性研究报告、初步设计", .specify, none, "明确", "海绵城市建设相关要求和内容", []⟩
theorem rule_f5a665315370_13 (e : Evidence) :
    review check_f5a665315370_13 e = .unmet ↔ deficient check_f5a665315370_13 e :=
  gap_iff check_f5a665315370_13 e
example : tests check_f5a665315370_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
