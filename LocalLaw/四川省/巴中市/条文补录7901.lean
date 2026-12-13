import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第九条（节选）　在公共场所应当遵循文明礼仪、维护公共秩序，遵守下列规定：（一）衣着整洁得体，不大声喧哗，不争吵谩骂，不使用粗言秽语；（二）等候服务有序排队，乘坐升降电梯先出后进，上下楼梯靠右通行；（三）观看文艺演出、体育比赛以及参加其他群众性活动时，遵守活动规定，服从现场管理；（四）开展广场舞、文艺表演、体育锻炼、商业促销等露天活动时，合理使用场地、设施并控制音量，不影响他人正常生活、学习和工作；（五）合理使用公共设施，不霸占、躺卧公共座椅。
逐项履行和适用性核对
-/
def check_fcefaa2f431f_9 : Rule :=
  ⟨"在公共场所应当遵循文明礼仪、维护公共秩序，遵守下列规定：", .joint, "衣着整洁得体，不大声喧哗，不争吵谩骂，不使用粗言秽语", "等候服务有序排队，乘坐升降电梯先出后进，上下楼梯靠右通行", ["观看文艺演出、体育比赛以及参加其他群众性活动时，遵守活动规定，服从现场管理",
   "开展广场舞、文艺表演、体育锻炼、商业促销等露天活动时，合理使用场地、设施并控制音量，不影响他人正常生活、学习和工作",
   "合理使用公共设施，不霸占、躺卧公共座椅"]⟩
theorem rule_fcefaa2f431f_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fcefaa2f431f_9 s xs = hit check_fcefaa2f431f_9.mode ↔
      s = .yes ∧ xs.length = count check_fcefaa2f431f_9 ∧ witness check_fcefaa2f431f_9.mode ∈ xs :=
  hit_iff check_fcefaa2f431f_9 s xs
example : tests check_fcefaa2f431f_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第十三条（节选）　饲养宠物应当符合相关规定，不妨害他人人身安全和正常生活，不影响环境卫生，遵守下列规定：（一）不携带宠物进入禁止宠物进入的场所；（二）携带宠物出户须束链牵引并主动避让他人；（三）即时清除宠物在户外的排泄物；（四）采取有效措施消除宠物妨碍他人休息或者生活的不利影响；（五）不虐待、遗弃宠物。
逐项履行和适用性核对
-/
def check_fcefaa2f431f_13 : Rule :=
  ⟨"饲养宠物应当符合相关规定，不妨害他人人身安全和正常生活，不影响环境卫生，遵守下列规定：", .joint, "不携带宠物进入禁止宠物进入的场所", "携带宠物出户须束链牵引并主动避让他人", ["即时清除宠物在户外的排泄物",
   "采取有效措施消除宠物妨碍他人休息或者生活的不利影响",
   "不虐待、遗弃宠物"]⟩
theorem rule_fcefaa2f431f_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fcefaa2f431f_13 s xs = hit check_fcefaa2f431f_13.mode ↔
      s = .yes ∧ xs.length = count check_fcefaa2f431f_13 ∧ witness check_fcefaa2f431f_13.mode ∈ xs :=
  hit_iff check_fcefaa2f431f_13 s xs
example : tests check_fcefaa2f431f_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
