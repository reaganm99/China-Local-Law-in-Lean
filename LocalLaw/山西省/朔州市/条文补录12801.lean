import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止和解释本市地方性法规；（二）需要由市人民代表大会决定的有关法规实施的重大问题；（三）市人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_14f0b318237e_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止和解释本市地方性法规", "需要由市人民代表大会决定的有关法规实施的重大问题", "市人民代表大会职权范围内的其他事项"]⟩
theorem rule_14f0b318237e_5 (e : Evidence) :
    confirmed check_14f0b318237e_5 e = true ↔ e.sameCase = true ∧ e.common check_14f0b318237e_5.head = .yes ∧
      (∃ s ∈ check_14f0b318237e_5.items, matched check_14f0b318237e_5 e s = true) ∧
      (requiresAll check_14f0b318237e_5.mode = true → ∀ s ∈ check_14f0b318237e_5.items, accounted check_14f0b318237e_5 e s = true) :=
  confirmed_iff check_14f0b318237e_5 e
set_option maxRecDepth 4096 in
example : tests check_14f0b318237e_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十二条（节选）　代表团团长的职责：（一）召集并主持本代表团全体会议；（二）组织本代表团审议议案和有关报告；（三）报告本代表团对议案和有关报告的审议情况；（四）主持在本代表团会议上的询问和质询；（五）传达贯彻召集人会议精神、主席团会议决定的有关事项；（六）处理本代表团的其他事项。
职责清单中适用项目的记录
-/
def check_6dfd6f3d15ff_12 : Rule :=
  ⟨"代表团团长的职责：", .role, ["召集并主持本代表团全体会议", "组织本代表团审议议案和有关报告", "报告本代表团对议案和有关报告的审议情况", "主持在本代表团会议上的询问和质询", "传达贯彻召集人会议精神、主席团会议决定的有关事项", "处理本代表团的其他事项"]⟩
theorem rule_6dfd6f3d15ff_12 (e : Evidence) :
    confirmed check_6dfd6f3d15ff_12 e = true ↔ e.sameCase = true ∧ e.common check_6dfd6f3d15ff_12.head = .yes ∧
      (∃ s ∈ check_6dfd6f3d15ff_12.items, matched check_6dfd6f3d15ff_12 e s = true) ∧
      (requiresAll check_6dfd6f3d15ff_12.mode = true → ∀ s ∈ check_6dfd6f3d15ff_12.items, accounted check_6dfd6f3d15ff_12 e s = true) :=
  confirmed_iff check_6dfd6f3d15ff_12 e
set_option maxRecDepth 4096 in
example : tests check_6dfd6f3d15ff_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十三条（节选）　市人民代表大会会议举行前，代表团全体会议或代表小组会议讨论召开代表大会的有关事项：(一)常务委员会准备提请市人民代表大会预备会议通过的会议议程草案；(二)常务委员会准备向市人民代表大会预备会议提出的主席团和秘书长，议案审查委员会、计划和预算审查委员会等需要设立的委员会组成人员名单草案；(三)准备提请代表大会会议审议的工作报告征求意见稿和地方性法规草案稿；(四)在代表大会会议有选举议程时，讨论选举的准备工作；(五)提出或准备向代表大会会议提出议案和建议、批评、意见；(六)其他事项。
列举事项的分项归属
-/
def check_6dfd6f3d15ff_13 : Rule :=
  ⟨"市人民代表大会会议举行前，代表团全体会议或代表小组会议讨论召开代表大会的有关事项：", .candidate, ["常务委员会准备提请市人民代表大会预备会议通过的会议议程草案", "常务委员会准备向市人民代表大会预备会议提出的主席团和秘书长，议案审查委员会、计划和预算审查委员会等需要设立的委员会组成人员名单草案", "准备提请代表大会会议审议的工作报告征求意见稿和地方性法规草案稿", "在代表大会会议有选举议程时，讨论选举的准备工作", "提出或准备向代表大会会议提出议案和建议、批评、意见", "其他事项"]⟩
theorem rule_6dfd6f3d15ff_13 (e : Evidence) :
    confirmed check_6dfd6f3d15ff_13 e = true ↔ e.sameCase = true ∧ e.common check_6dfd6f3d15ff_13.head = .yes ∧
      (∃ s ∈ check_6dfd6f3d15ff_13.items, matched check_6dfd6f3d15ff_13 e s = true) ∧
      (requiresAll check_6dfd6f3d15ff_13.mode = true → ∀ s ∈ check_6dfd6f3d15ff_13.items, accounted check_6dfd6f3d15ff_13 e s = true) :=
  confirmed_iff check_6dfd6f3d15ff_13 e
set_option maxRecDepth 4096 in
example : tests check_6dfd6f3d15ff_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十一条（节选）　主席团常务主席会议的职责：（一）向主席团提出属于主席团职权范围内的建议；（二）根据会议进展情况，可以对会议日程安排作必要的调整；（三）召开各代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；（四）就重大的专门性问题召集有关代表进行讨论，并将讨论的情况和意见向主席团报告；（五）根据主席团的授权，处理主席团职责范围内的其他事项。
职责清单中适用项目的记录
-/
def check_6dfd6f3d15ff_21 : Rule :=
  ⟨"主席团常务主席会议的职责：", .role, ["向主席团提出属于主席团职权范围内的建议", "根据会议进展情况，可以对会议日程安排作必要的调整", "召开各代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", "就重大的专门性问题召集有关代表进行讨论，并将讨论的情况和意见向主席团报告", "根据主席团的授权，处理主席团职责范围内的其他事项"]⟩
theorem rule_6dfd6f3d15ff_21 (e : Evidence) :
    confirmed check_6dfd6f3d15ff_21 e = true ↔ e.sameCase = true ∧ e.common check_6dfd6f3d15ff_21.head = .yes ∧
      (∃ s ∈ check_6dfd6f3d15ff_21.items, matched check_6dfd6f3d15ff_21 e s = true) ∧
      (requiresAll check_6dfd6f3d15ff_21.mode = true → ∀ s ∈ check_6dfd6f3d15ff_21.items, accounted check_6dfd6f3d15ff_21 e s = true) :=
  confirmed_iff check_6dfd6f3d15ff_21 e
set_option maxRecDepth 4096 in
example : tests check_6dfd6f3d15ff_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十二条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员；（四）选聘和解聘物业服务人；（五）筹集和使用专项维修资金；（六）改建、重建建筑物及其附属设施；（七）改变共有部分的用途或者利用共有部分进行经营活动；（八）法律法规或者管理规约确定应当由业主共同决定的事项。
列举事项的分项归属
-/
def check_038f39fadb8d_22 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员", "选聘和解聘物业服务人", "筹集和使用专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分进行经营活动", "法律法规或者管理规约确定应当由业主共同决定的事项"]⟩
theorem rule_038f39fadb8d_22 (e : Evidence) :
    confirmed check_038f39fadb8d_22 e = true ↔ e.sameCase = true ∧ e.common check_038f39fadb8d_22.head = .yes ∧
      (∃ s ∈ check_038f39fadb8d_22.items, matched check_038f39fadb8d_22 e s = true) ∧
      (requiresAll check_038f39fadb8d_22.mode = true → ∀ s ∈ check_038f39fadb8d_22.items, accounted check_038f39fadb8d_22 e s = true) :=
  confirmed_iff check_038f39fadb8d_22 e
set_option maxRecDepth 4096 in
example : tests check_038f39fadb8d_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
