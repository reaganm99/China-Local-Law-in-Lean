import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第九条（节选）　申报工业遗产，应当如实提供以下材料：（一）产权证明或者其他权属证明；（二）文字、图片、图纸、音像等资料；
列举前两项分别核对
-/
def check_5d52a1278cf9_9 : Rule :=
  ⟨"申报工业遗产，应当如实提供以下材料", .must, "产权证明或者其他权属证明", "文字、图片、图纸、音像等资料"⟩
theorem rule_5d52a1278cf9_9 (e : Evidence) (i : Position) :
    review check_5d52a1278cf9_9 e i = .fulfilled ↔
    e.applies check_5d52a1278cf9_9 i (words check_5d52a1278cf9_9 i) = .yes ∧
    e.fact check_5d52a1278cf9_9 i (words check_5d52a1278cf9_9 i) = .yes :=
  positive_iff check_5d52a1278cf9_9 e i
example : tests check_5d52a1278cf9_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
