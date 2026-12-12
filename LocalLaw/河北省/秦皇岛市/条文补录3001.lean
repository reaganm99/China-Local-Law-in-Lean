import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十六条（节选）　犬只销售、诊疗等经营单位办理养犬登记时，应当提交单位主体资格证明、法定代表人和经办人身份证明，
文书及材料核对
-/
def check_f0827efcffa1_16 : Rule := ⟨"犬只销售、诊疗等经营单位办理养犬登记时，", .submit, none, "提交", "单位主体资格证明、法定代表人和经办人身份证明", []⟩
theorem rule_f0827efcffa1_16 (e : Evidence) :
    review check_f0827efcffa1_16 e = .unmet ↔ deficient check_f0827efcffa1_16 e :=
  gap_iff check_f0827efcffa1_16 e
example : tests check_f0827efcffa1_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十五条（节选）　地方性法规一般应当包括立法目的、立法依据、适用范围、主管机关、调整对象、行为规范、法律责任等内容。
明确事项核对
-/
def check_cc8a510eee99_65 : Rule := ⟨"地方性法规一般", .specify, none, "包括", "立法目的、立法依据、适用范围、主管机关、调整对象、行为规范、法律责任等内容", []⟩
theorem rule_cc8a510eee99_65 (e : Evidence) :
    review check_cc8a510eee99_65 e = .unmet ↔ deficient check_cc8a510eee99_65 e :=
  gap_iff check_cc8a510eee99_65 e
example : tests check_cc8a510eee99_65 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第七条（节选）　海水浴场规划应当包括海水浴场的空间管制、功能规划、景观规划。
明确事项核对
-/
def check_89e5066661fc_7 : Rule := ⟨"海水浴场规划", .specify, none, "包括", "海水浴场的空间管制、功能规划、景观规划", []⟩
theorem rule_89e5066661fc_7 (e : Evidence) :
    review check_89e5066661fc_7 e = .unmet ↔ deficient check_89e5066661fc_7 e :=
  gap_iff check_89e5066661fc_7 e
example : tests check_89e5066661fc_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十条（节选）　海水浴场标准应当包括海水水质、配套设施设备、安全设施设备、安全人员、景观、环境卫生和管理服务等内容。
明确事项核对
-/
def check_89e5066661fc_10 : Rule := ⟨"海水浴场标准", .specify, none, "包括", "海水水质、配套设施设备、安全设施设备、安全人员、景观、环境卫生和管理服务等内容", []⟩
theorem rule_89e5066661fc_10 (e : Evidence) :
    review check_89e5066661fc_10 e = .unmet ↔ deficient check_89e5066661fc_10 e :=
  gap_iff check_89e5066661fc_10 e
example : tests check_89e5066661fc_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
