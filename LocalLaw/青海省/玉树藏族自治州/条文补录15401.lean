import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第七条（节选）　传统村落所在地村民委员会依法开展下列工作：（一）参与传统村落保护发展规划的编制和实施；（二）宣传传统村落保护相关法律、法规，引导村民自主参与传统村落的保护，合理使用传统建筑；（三）对违反传统村落保护规定的行为进行劝阻，并向乡（镇）人民政府报告；（四）收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物等及时登记并向乡（镇）人民政府报告；（五）落实消防安全责任，开展消防安全巡查，建立健全群众性消防组织，做好群众性自防自救工作；（六）搜集、整理传统村落相关资料；（七）做好传统村落保护的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_2523b0ec3d4b_7 : Rule :=
  ⟨"传统村落所在地村民委员会依法开展下列工作：", .candidate, ["参与传统村落保护发展规划的编制和实施", "宣传传统村落保护相关法律、法规，引导村民自主参与传统村落的保护，合理使用传统建筑", "对违反传统村落保护规定的行为进行劝阻，并向乡（镇）人民政府报告", "收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物等及时登记并向乡（镇）人民政府报告", "落实消防安全责任，开展消防安全巡查，建立健全群众性消防组织，做好群众性自防自救工作", "搜集、整理传统村落相关资料", "做好传统村落保护的其他工作"]⟩
theorem rule_2523b0ec3d4b_7 (e : Evidence) :
    confirmed check_2523b0ec3d4b_7 e = true ↔ e.sameCase = true ∧ e.common check_2523b0ec3d4b_7.head = .yes ∧
      (∃ s ∈ check_2523b0ec3d4b_7.items, matched check_2523b0ec3d4b_7 e s = true) ∧
      (requiresAll check_2523b0ec3d4b_7.mode = true → ∀ s ∈ check_2523b0ec3d4b_7.items, accounted check_2523b0ec3d4b_7 e s = true) :=
  confirmed_iff check_2523b0ec3d4b_7 e
set_option maxRecDepth 4096 in
example : tests check_2523b0ec3d4b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十二条（节选）　具备下列条件的村落，经村民会议或者村民代表会议讨论同意，可以申报县级以上传统村落：（一）文物古迹、传统建筑集中连片分布，或者有较为完整的传统院落结构，主体风貌保存完整，体现一定历史时期的传统风貌；（二）村落主体形成年代较早，村落选址、规划和营造具有较高科学、文化、历史、文物价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰反映原有选址理念；（三）历史文化积淀较为深厚，拥有较为丰富的历史遗存和非物质文化遗产资源，有代表性的传统文化、传统生产和生活方式，民族或者地域特色鲜明，至今仍在村民中活态传承。
连续编号分项核对·列举事项的分项归属
-/
def check_2523b0ec3d4b_12 : Rule :=
  ⟨"具备下列条件的村落，经村民会议或者村民代表会议讨论同意，可以申报县级以上传统村落：", .candidate, ["文物古迹、传统建筑集中连片分布，或者有较为完整的传统院落结构，主体风貌保存完整，体现一定历史时期的传统风貌", "村落主体形成年代较早，村落选址、规划和营造具有较高科学、文化、历史、文物价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰反映原有选址理念", "历史文化积淀较为深厚，拥有较为丰富的历史遗存和非物质文化遗产资源，有代表性的传统文化、传统生产和生活方式，民族或者地域特色鲜明，至今仍在村民中活态传承"]⟩
theorem rule_2523b0ec3d4b_12 (e : Evidence) :
    confirmed check_2523b0ec3d4b_12 e = true ↔ e.sameCase = true ∧ e.common check_2523b0ec3d4b_12.head = .yes ∧
      (∃ s ∈ check_2523b0ec3d4b_12.items, matched check_2523b0ec3d4b_12 e s = true) ∧
      (requiresAll check_2523b0ec3d4b_12.mode = true → ∀ s ∈ check_2523b0ec3d4b_12.items, accounted check_2523b0ec3d4b_12 e s = true) :=
  confirmed_iff check_2523b0ec3d4b_12 e
set_option maxRecDepth 4096 in
example : tests check_2523b0ec3d4b_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
