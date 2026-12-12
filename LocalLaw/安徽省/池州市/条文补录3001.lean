import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第九条（节选）　法规草案的说明应当包括制定该法规的必要性、立法依据和主要内容。
明确事项核对
-/
def check_1f3ec6511c3a_9 : Rule := ⟨"法规草案的说明", .specify, none, "包括", "制定该法规的必要性、立法依据和主要内容", []⟩
theorem rule_1f3ec6511c3a_9 (e : Evidence) :
    review check_1f3ec6511c3a_9 e = .unmet ↔ deficient check_1f3ec6511c3a_9 e :=
  gap_iff check_1f3ec6511c3a_9 e
example : tests check_1f3ec6511c3a_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十四条（节选）　农村供水工程应当明确供水单位，
明确事项核对
-/
def check_6ff258f3d1be_14 : Rule := ⟨"农村供水工程", .specify, none, "明确", "供水单位", []⟩
theorem rule_6ff258f3d1be_14 (e : Evidence) :
    review check_6ff258f3d1be_14 e = .unmet ↔ deficient check_6ff258f3d1be_14 e :=
  gap_iff check_6ff258f3d1be_14 e
example : tests check_6ff258f3d1be_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十二条（节选）　在A级景区、历史文化街区、省级以上乡村旅游重点村等区域开展节庆、会展、露营、演出等活动，举办者提交申请应当包括旅游垃圾处置的内容。
明确事项核对
-/
def check_258bd5866c6b_12 : Rule := ⟨"在A级景区、历史文化街区、省级以上乡村旅游重点村等区域开展节庆、会展、露营、演出等活动，举办者提交申请", .specify, none, "包括", "旅游垃圾处置的内容", []⟩
theorem rule_258bd5866c6b_12 (e : Evidence) :
    review check_258bd5866c6b_12 e = .unmet ↔ deficient check_258bd5866c6b_12 e :=
  gap_iff check_258bd5866c6b_12 e
example : tests check_258bd5866c6b_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
