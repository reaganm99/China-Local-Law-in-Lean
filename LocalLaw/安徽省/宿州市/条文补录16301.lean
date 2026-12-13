import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第三十六条（节选）　本条例下列用语的含义：（一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物；（二）可回收物，是指适宜回收和资源利用的垃圾，包括纸类、塑料、橡胶、金属、玻璃、木料和织物等；
按引导语核对前两项的归属
-/
def check_224267fe70b0_36 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物", "可回收物，是指适宜回收和资源利用的垃圾，包括纸类、塑料、橡胶、金属、玻璃、木料和织物等"⟩
theorem rule_224267fe70b0_36 (e : Evidence) (i : Position) :
    review check_224267fe70b0_36 e i = .listed ↔
    e.applies check_224267fe70b0_36 i (words check_224267fe70b0_36 i) = .yes ∧
    e.fact check_224267fe70b0_36 i (words check_224267fe70b0_36 i) = .yes :=
  positive_iff check_224267fe70b0_36 e i
example : tests check_224267fe70b0_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十三条（节选）　公民应当爱护公共环境卫生，并自觉遵守下列规定：（一）不在未成年人集中活动的场所以及其他禁止吸烟的场所吸烟；（二）分类投放生活垃圾，在公共场所不随地吐痰、便溺，不乱扔烟头、果皮、纸屑等废弃物；
按引导语核对前两项的归属
-/
def check_144c768c5c3d_13 : Rule :=
  ⟨"公民应当爱护公共环境卫生，并自觉遵守下列规定", .member, "不在未成年人集中活动的场所以及其他禁止吸烟的场所吸烟", "分类投放生活垃圾，在公共场所不随地吐痰、便溺，不乱扔烟头、果皮、纸屑等废弃物"⟩
theorem rule_144c768c5c3d_13 (e : Evidence) (i : Position) :
    review check_144c768c5c3d_13 e i = .listed ↔
    e.applies check_144c768c5c3d_13 i (words check_144c768c5c3d_13 i) = .yes ∧
    e.fact check_144c768c5c3d_13 i (words check_144c768c5c3d_13 i) = .yes :=
  positive_iff check_144c768c5c3d_13 e i
example : tests check_144c768c5c3d_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十条（节选）　公民应当维护城市社区文明，并自觉遵守下列规定：（一）不违法搭建建（构）筑物；（二）不在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、吊挂有碍观瞻、影响他人生活、危害他人安全的物品；
按引导语核对前两项义务
-/
def check_144c768c5c3d_20 : Rule :=
  ⟨"公民应当维护城市社区文明，并自觉遵守下列规定", .must, "不违法搭建建（构）筑物", "不在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、吊挂有碍观瞻、影响他人生活、危害他人安全的物品"⟩
theorem rule_144c768c5c3d_20 (e : Evidence) (i : Position) :
    review check_144c768c5c3d_20 e i = .fulfilled ↔
    e.applies check_144c768c5c3d_20 i (words check_144c768c5c3d_20 i) = .yes ∧
    e.fact check_144c768c5c3d_20 i (words check_144c768c5c3d_20 i) = .yes :=
  positive_iff check_144c768c5c3d_20 e i
example : tests check_144c768c5c3d_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
