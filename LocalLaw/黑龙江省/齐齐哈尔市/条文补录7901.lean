import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十七条（节选）　市、县（市）人民政府有关主管部门对城乡规划的实施情况进行监督检查时，有权采取以下措施：（一）要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制；（二）要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测；（三）责令有关单位和人员停止违反有关城乡规划的法律、法规的行为。
逐项可选行为核对
-/
def check_50564963874a_47 : Rule :=
  ⟨"市、县（市）人民政府有关主管部门对城乡规划的实施情况进行监督检查时，有权采取以下措施：", .option, "要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制", "要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测", ["责令有关单位和人员停止违反有关城乡规划的法律、法规的行为"]⟩
theorem rule_50564963874a_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_50564963874a_47 s xs = hit check_50564963874a_47.mode ↔
      s = .yes ∧ xs.length = count check_50564963874a_47 ∧ witness check_50564963874a_47.mode ∈ xs :=
  hit_iff check_50564963874a_47 s xs
example : tests check_50564963874a_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
