import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第十二条（节选）　法规草案的说明应当包括制定该法规的必要性、立法依据和主要内容。
明确事项核对
-/
def check_fd452a2f425b_12 : Rule := ⟨"法规草案的说明", .specify, none, "包括", "制定该法规的必要性、立法依据和主要内容", []⟩
theorem rule_fd452a2f425b_12 (e : Evidence) :
    review check_fd452a2f425b_12 e = .unmet ↔ deficient check_fd452a2f425b_12 e :=
  gap_iff check_fd452a2f425b_12 e
example : tests check_fd452a2f425b_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十二条（节选）　申请人在规定时限内补齐所有材料，经审查符合法定要求的，应当作出决定。
文书及材料核对
-/
def check_10063d1d9c6d_22 : Rule := ⟨"申请人在规定时限内补齐所有材料，经审查符合法定要求的，", .submit, none, "作出", "决定", []⟩
theorem rule_10063d1d9c6d_22 (e : Evidence) :
    review check_10063d1d9c6d_22 e = .unmet ↔ deficient check_10063d1d9c6d_22 e :=
  gap_iff check_10063d1d9c6d_22 e
example : tests check_10063d1d9c6d_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第八条（节选）　户外广告设置规划应当明确禁设区、控设区以及相应的管理要求。
明确事项核对
-/
def check_5ccb4ed885ae_8 : Rule := ⟨"户外广告设置规划", .specify, none, "明确", "禁设区、控设区以及相应的管理要求", []⟩
theorem rule_5ccb4ed885ae_8 (e : Evidence) :
    review check_5ccb4ed885ae_8 e = .unmet ↔ deficient check_5ccb4ed885ae_8 e :=
  gap_iff check_5ccb4ed885ae_8 e
example : tests check_5ccb4ed885ae_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十九条（节选）　需要绿化的建设工程项目，其基本建设投资中应当包括配套绿化的建设投资。
明确事项核对
-/
def check_846c0842bf23_19 : Rule := ⟨"需要绿化的建设工程项目，其基本建设投资中", .specify, none, "包括", "配套绿化的建设投资", []⟩
theorem rule_846c0842bf23_19 (e : Evidence) :
    review check_846c0842bf23_19 e = .unmet ↔ deficient check_846c0842bf23_19 e :=
  gap_iff check_846c0842bf23_19 e
example : tests check_846c0842bf23_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
