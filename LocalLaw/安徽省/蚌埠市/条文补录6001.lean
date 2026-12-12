import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第三十九条（节选）　生活垃圾应当分类投放、收集、运输、处置，不得随意倾倒、抛撒、堆放、丢弃、遗撒或者焚烧。
同案履行及禁止核对
-/
def check_06a49b6dc57f_39 : Rule :=
  ⟨"生活垃圾应当", "分类投放、收集、运输、处置", "不得", "随意倾倒、抛撒、堆放、丢弃、遗撒或者焚烧", .mustNot⟩
theorem rule_06a49b6dc57f_39 (e : Evidence) :
    review check_06a49b6dc57f_39 e = .met ↔ complete check_06a49b6dc57f_39 e :=
  met_iff check_06a49b6dc57f_39 e
example : tests check_06a49b6dc57f_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十一条（节选）　政务大厅、车站、医院、景区、大型商场等场所应当设置母婴室和无障碍设施，鼓励设置第三卫生间、配备自动体外除颤器等急救设备。
并列行动分别核对
-/
def check_21fdee3ac3dc_31 : Rule :=
  ⟨"政务大厅、车站、医院、景区、大型商场等场所应当", "设置母婴室和无障碍设施", "", "鼓励设置第三卫生间、配备自动体外除颤器等急救设备", .must⟩
theorem rule_21fdee3ac3dc_31 (e : Evidence) :
    review check_21fdee3ac3dc_31 e = .met ↔ complete check_21fdee3ac3dc_31 e :=
  met_iff check_21fdee3ac3dc_31 e
example : tests check_21fdee3ac3dc_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
