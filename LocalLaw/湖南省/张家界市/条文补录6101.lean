import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十三条（节选）　混凝土搅拌站应当符合下列扬尘污染防治要求：（一）建立扬尘污染防治管理制度，定区域、定岗位、定职责、定操作流程，落实专人负责扬尘污染防治工作；（二）粉料仓上料口应当采用密闭性良好的接口装置，加强对粉料仓收尘装置的维护保养，切实发挥收尘作用；
列举前两项分别核对
-/
def check_9cc4ad6b4b80_23 : Rule :=
  ⟨"混凝土搅拌站应当符合下列扬尘污染防治要求", .must, "建立扬尘污染防治管理制度，定区域、定岗位、定职责、定操作流程，落实专人负责扬尘污染防治工作", "粉料仓上料口应当采用密闭性良好的接口装置，加强对粉料仓收尘装置的维护保养，切实发挥收尘作用"⟩
theorem rule_9cc4ad6b4b80_23 (e : Evidence) (i : Position) :
    review check_9cc4ad6b4b80_23 e i = .fulfilled ↔
    e.applies check_9cc4ad6b4b80_23 i (words check_9cc4ad6b4b80_23 i) = .yes ∧
    e.fact check_9cc4ad6b4b80_23 i (words check_9cc4ad6b4b80_23 i) = .yes :=
  positive_iff check_9cc4ad6b4b80_23 e i
example : tests check_9cc4ad6b4b80_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第九条（节选）　公民应当遵守的公共环境文明行为规范：（一）不随地吐痰、吐槟榔渣、吐口香糖、便溺，不乱扔果皮、纸屑、烟蒂、饮料瓶（罐）、包装物等废弃物，不乱倒垃圾、污水，及时清理宠物粪便；（二）不在禁止的区域内露天烧烤或者露天焚烧秸秆、落叶、垃圾等产生烟尘污染的物质；
列举前两项分别核对
-/
def check_6ec67b33b8f9_9 : Rule :=
  ⟨"公民应当遵守的公共环境文明行为规范", .must, "不随地吐痰、吐槟榔渣、吐口香糖、便溺，不乱扔果皮、纸屑、烟蒂、饮料瓶（罐）、包装物等废弃物，不乱倒垃圾、污水，及时清理宠物粪便", "不在禁止的区域内露天烧烤或者露天焚烧秸秆、落叶、垃圾等产生烟尘污染的物质"⟩
theorem rule_6ec67b33b8f9_9 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_9 e i = .fulfilled ↔
    e.applies check_6ec67b33b8f9_9 i (words check_6ec67b33b8f9_9 i) = .yes ∧
    e.fact check_6ec67b33b8f9_9 i (words check_6ec67b33b8f9_9 i) = .yes :=
  positive_iff check_6ec67b33b8f9_9 e i
example : tests check_6ec67b33b8f9_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十一条（节选）　公民应当遵守的居民小区公共文明行为规范：（一）邻里之间和睦相处、互帮互助，依法、文明处理矛盾纠纷；（二）不践踏、占用、损坏绿地，不用树木晾晒衣物、被褥等物品，不在绿化范围内堆放物品；
列举前两项分别核对
-/
def check_6ec67b33b8f9_11 : Rule :=
  ⟨"公民应当遵守的居民小区公共文明行为规范", .must, "邻里之间和睦相处、互帮互助，依法、文明处理矛盾纠纷", "不践踏、占用、损坏绿地，不用树木晾晒衣物、被褥等物品，不在绿化范围内堆放物品"⟩
theorem rule_6ec67b33b8f9_11 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_11 e i = .fulfilled ↔
    e.applies check_6ec67b33b8f9_11 i (words check_6ec67b33b8f9_11 i) = .yes ∧
    e.fact check_6ec67b33b8f9_11 i (words check_6ec67b33b8f9_11 i) = .yes :=
  positive_iff check_6ec67b33b8f9_11 e i
example : tests check_6ec67b33b8f9_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十二条（节选）　公民应当遵守的生态文明行为规范：（一）保护独特的张家界地貌以及森林、河流等生态系统；（二）保护珍稀、濒危的野生动植物，不食用国家、省重点保护的野生动物及其制品；
列举前两项分别核对
-/
def check_6ec67b33b8f9_12 : Rule :=
  ⟨"公民应当遵守的生态文明行为规范", .must, "保护独特的张家界地貌以及森林、河流等生态系统", "保护珍稀、濒危的野生动植物，不食用国家、省重点保护的野生动物及其制品"⟩
theorem rule_6ec67b33b8f9_12 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_12 e i = .fulfilled ↔
    e.applies check_6ec67b33b8f9_12 i (words check_6ec67b33b8f9_12 i) = .yes ∧
    e.fact check_6ec67b33b8f9_12 i (words check_6ec67b33b8f9_12 i) = .yes :=
  positive_iff check_6ec67b33b8f9_12 e i
example : tests check_6ec67b33b8f9_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十八条（节选）　旅游从业人员应当遵守的文明行为规范：（一）爱岗敬业，友善豁达，尊重旅游者生活习俗和宗教信仰；（二）恪守契约，服务热情，不擅自改变旅游合同内容，随意变更游览行程或擅自增加自费项目；
列举前两项分别核对
-/
def check_6ec67b33b8f9_28 : Rule :=
  ⟨"旅游从业人员应当遵守的文明行为规范", .must, "爱岗敬业，友善豁达，尊重旅游者生活习俗和宗教信仰", "恪守契约，服务热情，不擅自改变旅游合同内容，随意变更游览行程或擅自增加自费项目"⟩
theorem rule_6ec67b33b8f9_28 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_28 e i = .fulfilled ↔
    e.applies check_6ec67b33b8f9_28 i (words check_6ec67b33b8f9_28 i) = .yes ∧
    e.fact check_6ec67b33b8f9_28 i (words check_6ec67b33b8f9_28 i) = .yes :=
  positive_iff check_6ec67b33b8f9_28 e i
example : tests check_6ec67b33b8f9_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
