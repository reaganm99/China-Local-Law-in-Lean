import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第十七条（节选）　校园文明建设应当自觉遵守下列行为规范：（一）坚持立德树人、尊师重教，树立优良校风、教风、学风；（二）弘扬中华优秀传统文化，加强学生思想品德教育、健康教育、劳动教育、绿色教育、安全教育，促进文明行为习惯养成；（三）教师遵守职业道德规范，不得歧视、谩骂、体罚、变相体罚学生，严禁虐待伤害学生；（四）学生遵守学生守则，尊敬师长，友爱互助，不得欺凌同学，不得沉迷网络游戏；（五）家长和社会关心支持教育，关爱师生，不得扰乱教育教学秩序和危害师生人身安全；（六）加强法治宣传教育，依法治教治校，防止校园欺凌霸凌和各类伤害事件的发生，建设平安校园；（七）其他应当遵守的校园文明行为规范。
逐项履行和适用性核对
-/
def check_230b6b215b5e_17 : Rule :=
  ⟨"校园文明建设应当自觉遵守下列行为规范：", .joint, "坚持立德树人、尊师重教，树立优良校风、教风、学风", "弘扬中华优秀传统文化，加强学生思想品德教育、健康教育、劳动教育、绿色教育、安全教育，促进文明行为习惯养成", ["教师遵守职业道德规范，不得歧视、谩骂、体罚、变相体罚学生，严禁虐待伤害学生",
   "学生遵守学生守则，尊敬师长，友爱互助，不得欺凌同学，不得沉迷网络游戏",
   "家长和社会关心支持教育，关爱师生，不得扰乱教育教学秩序和危害师生人身安全",
   "加强法治宣传教育，依法治教治校，防止校园欺凌霸凌和各类伤害事件的发生，建设平安校园",
   "其他应当遵守的校园文明行为规范"]⟩
theorem rule_230b6b215b5e_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_230b6b215b5e_17 s xs = hit check_230b6b215b5e_17.mode ↔
      s = .yes ∧ xs.length = count check_230b6b215b5e_17 ∧ witness check_230b6b215b5e_17.mode ∈ xs :=
  hit_iff check_230b6b215b5e_17 s xs
example : tests check_230b6b215b5e_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
