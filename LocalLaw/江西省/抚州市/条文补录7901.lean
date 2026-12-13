import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十二条（节选）　门前三包责任人应当维护责任区内环境卫生，遵守下列规定：（一）生活垃圾依法定点分类投放，不得随意倾倒、抛撒、堆放或者焚烧；（二）建筑垃圾按照规定及时清运，不得混入生活垃圾中投放；（三）污水、油污等液体废弃物按照规定排放、处置，不得随意遗撒或者倾倒；（四）自备生活垃圾储备容器、清扫工具，及时清扫保洁责任区；（五）不得损坏或者擅自拆除环境卫生设施及其附属设施；（六）餐饮服务中采取油烟净化措施，达标排放油烟；（七）法律、法规规定的其他环境卫生维护义务。
逐项履行和适用性核对
-/
def check_8a5e562fd23f_12 : Rule :=
  ⟨"门前三包责任人应当维护责任区内环境卫生，遵守下列规定：", .joint, "生活垃圾依法定点分类投放，不得随意倾倒、抛撒、堆放或者焚烧", "建筑垃圾按照规定及时清运，不得混入生活垃圾中投放", ["污水、油污等液体废弃物按照规定排放、处置，不得随意遗撒或者倾倒",
   "自备生活垃圾储备容器、清扫工具，及时清扫保洁责任区",
   "不得损坏或者擅自拆除环境卫生设施及其附属设施",
   "餐饮服务中采取油烟净化措施，达标排放油烟",
   "法律、法规规定的其他环境卫生维护义务"]⟩
theorem rule_8a5e562fd23f_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8a5e562fd23f_12 s xs = hit check_8a5e562fd23f_12.mode ↔
      s = .yes ∧ xs.length = count check_8a5e562fd23f_12 ∧ witness check_8a5e562fd23f_12.mode ∈ xs :=
  hit_iff check_8a5e562fd23f_12 s xs
example : tests check_8a5e562fd23f_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十三条（节选）　门前三包责任人应当维护责任区内绿化，遵守下列规定：（一）不得实施攀摘树枝花果、剥取树皮、浇灌堆放有害物质、擅自硬化树池等损坏城市树木花草的行为；（二）不得擅自砍伐城市树木；（三）不得借助城市树木架线、拴系物品；（四）不得损坏绿地围栏、标牌等城市绿化设施；（五）法律、法规规定的其他绿化维护义务。
逐项履行和适用性核对
-/
def check_8a5e562fd23f_13 : Rule :=
  ⟨"门前三包责任人应当维护责任区内绿化，遵守下列规定：", .joint, "不得实施攀摘树枝花果、剥取树皮、浇灌堆放有害物质、擅自硬化树池等损坏城市树木花草的行为", "不得擅自砍伐城市树木", ["不得借助城市树木架线、拴系物品",
   "不得损坏绿地围栏、标牌等城市绿化设施",
   "法律、法规规定的其他绿化维护义务"]⟩
theorem rule_8a5e562fd23f_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8a5e562fd23f_13 s xs = hit check_8a5e562fd23f_13.mode ↔
      s = .yes ∧ xs.length = count check_8a5e562fd23f_13 ∧ witness check_8a5e562fd23f_13.mode ∈ xs :=
  hit_iff check_8a5e562fd23f_13 s xs
example : tests check_8a5e562fd23f_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
