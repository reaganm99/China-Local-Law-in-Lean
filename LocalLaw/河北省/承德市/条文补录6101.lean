import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十二条（节选）　从事建设工程施工、建（构）筑物拆除等产生扬尘污染活动的，应当符合下列要求：（一）施工现场周边设置硬质封闭围挡或者围墙，位于城市核心区的，围挡高度不低于2.5米，位于一般区的，高度不低于1.8米；（二）施工现场的主要道路及材料加工区地面要进行硬化处理，路面要平整坚实；
列举前两项分别核对
-/
def check_6aecc2db863b_12 : Rule :=
  ⟨"从事建设工程施工、建（构）筑物拆除等产生扬尘污染活动的，应当符合下列要求", .must, "施工现场周边设置硬质封闭围挡或者围墙，位于城市核心区的，围挡高度不低于2.5米，位于一般区的，高度不低于1.8米", "施工现场的主要道路及材料加工区地面要进行硬化处理，路面要平整坚实"⟩
theorem rule_6aecc2db863b_12 (e : Evidence) (i : Position) :
    review check_6aecc2db863b_12 e i = .fulfilled ↔
    e.applies check_6aecc2db863b_12 i (words check_6aecc2db863b_12 i) = .yes ∧
    e.fact check_6aecc2db863b_12 i (words check_6aecc2db863b_12 i) = .yes :=
  positive_iff check_6aecc2db863b_12 e i
example : tests check_6aecc2db863b_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十三条（节选）　有关单位对城市建成区和主要交通道路应当采取扬尘等面源污染防治措施：（一）建成区范围内的城市道路、园林绿植、建筑工地、居民小区楼顶、办公楼顶及墙面定期进行全面冲洗、清扫，对市政设施进行擦拭清洗，垃圾应当及时清理；（二）破损的路面应当及时进行修复；
列举前两项分别核对
-/
def check_6aecc2db863b_13 : Rule :=
  ⟨"有关单位对城市建成区和主要交通道路应当采取扬尘等面源污染防治措施", .must, "建成区范围内的城市道路、园林绿植、建筑工地、居民小区楼顶、办公楼顶及墙面定期进行全面冲洗、清扫，对市政设施进行擦拭清洗，垃圾应当及时清理", "破损的路面应当及时进行修复"⟩
theorem rule_6aecc2db863b_13 (e : Evidence) (i : Position) :
    review check_6aecc2db863b_13 e i = .fulfilled ↔
    e.applies check_6aecc2db863b_13 i (words check_6aecc2db863b_13 i) = .yes ∧
    e.fact check_6aecc2db863b_13 i (words check_6aecc2db863b_13 i) = .yes :=
  positive_iff check_6aecc2db863b_13 e i
example : tests check_6aecc2db863b_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
