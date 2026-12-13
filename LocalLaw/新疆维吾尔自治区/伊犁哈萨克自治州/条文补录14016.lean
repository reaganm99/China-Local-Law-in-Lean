import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十一条（节选）　自治州县（市）人民政府应当加强对本行政区域内乡村清洁工作的组织领导，主要职责是：（一）编制或修订村庄建设规划；（二）制定并组织实施乡村人居环境整治实施方案；（三）统筹规划并建设乡村垃圾无害化处置和污水处理设施；（四）扶持乡村清洁基础设施建设；（五）建立健全乡村垃圾、污水、废弃物等收运处置体系；（六）统筹协调、监督管理乡村清洁工作；（七）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_d069bc92b48a_11 : Rule :=
  ⟨"自治州县（市）人民政府应当加强对本行政区域内乡村清洁工作的组织领导，主要职责是：", .role, ["编制或修订村庄建设规划", "制定并组织实施乡村人居环境整治实施方案", "统筹规划并建设乡村垃圾无害化处置和污水处理设施", "扶持乡村清洁基础设施建设", "建立健全乡村垃圾、污水、废弃物等收运处置体系", "统筹协调、监督管理乡村清洁工作", "其他有关乡村清洁的事项"]⟩
theorem rule_d069bc92b48a_11 (e : Evidence) :
    confirmed check_d069bc92b48a_11 e = true ↔ e.sameCase = true ∧ e.common check_d069bc92b48a_11.head = .yes ∧
      (∃ s ∈ check_d069bc92b48a_11.items, matched check_d069bc92b48a_11 e s = true) ∧
      (requiresAll check_d069bc92b48a_11.mode = true → ∀ s ∈ check_d069bc92b48a_11.items, accounted check_d069bc92b48a_11 e s = true) :=
  confirmed_iff check_d069bc92b48a_11 e
set_option maxRecDepth 4096 in
example : tests check_d069bc92b48a_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十二条（节选）　乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是:（一）制定并组织实施本乡（镇）的乡村清洁工作计划;（二）结合村庄规划实施乡村清洁基础设施建设;（三）转运、处置乡村垃圾;（四）维护和管理乡（镇）清洁设施;（五）监督乡村清洁工作，督促有关单位履行乡村清洁工作职责;（六）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_d069bc92b48a_12 : Rule :=
  ⟨"乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是:", .role, ["制定并组织实施本乡（镇）的乡村清洁工作计划", "结合村庄规划实施乡村清洁基础设施建设", "转运、处置乡村垃圾", "维护和管理乡（镇）清洁设施", "监督乡村清洁工作，督促有关单位履行乡村清洁工作职责", "其他有关乡村清洁的事项"]⟩
theorem rule_d069bc92b48a_12 (e : Evidence) :
    confirmed check_d069bc92b48a_12 e = true ↔ e.sameCase = true ∧ e.common check_d069bc92b48a_12.head = .yes ∧
      (∃ s ∈ check_d069bc92b48a_12.items, matched check_d069bc92b48a_12 e s = true) ∧
      (requiresAll check_d069bc92b48a_12.mode = true → ∀ s ∈ check_d069bc92b48a_12.items, accounted check_d069bc92b48a_12 e s = true) :=
  confirmed_iff check_d069bc92b48a_12 e
set_option maxRecDepth 4096 in
example : tests check_d069bc92b48a_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
