import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十条（节选）　爱护公共环境卫生，遵守下列行为规范：（一）不随地吐痰、便溺，不乱扔烟头、果皮、纸屑、饮料罐、包装盒等废弃物；（二）咳嗽、打喷嚏时遮掩口鼻，主动避开他人；
按引导语核对前两项的归属
-/
def check_dadf61f4a22f_10 : Rule :=
  ⟨"爱护公共环境卫生，遵守下列行为规范", .member, "不随地吐痰、便溺，不乱扔烟头、果皮、纸屑、饮料罐、包装盒等废弃物", "咳嗽、打喷嚏时遮掩口鼻，主动避开他人"⟩
theorem rule_dadf61f4a22f_10 (e : Evidence) (i : Position) :
    review check_dadf61f4a22f_10 e i = .listed ↔
    e.applies check_dadf61f4a22f_10 i (words check_dadf61f4a22f_10 i) = .yes ∧
    e.fact check_dadf61f4a22f_10 i (words check_dadf61f4a22f_10 i) = .yes :=
  positive_iff check_dadf61f4a22f_10 e i
example : tests check_dadf61f4a22f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十九条（节选）　维护社区文明，遵守下列行为规范：（一）遵守市民公约，邻里互助，和谐共处；（二）不私搭乱建，不私拉线缆，不在公共区域堆放、吊挂私人物品，不高空抛物；
按引导语核对前两项的归属
-/
def check_dadf61f4a22f_19 : Rule :=
  ⟨"维护社区文明，遵守下列行为规范", .member, "遵守市民公约，邻里互助，和谐共处", "不私搭乱建，不私拉线缆，不在公共区域堆放、吊挂私人物品，不高空抛物"⟩
theorem rule_dadf61f4a22f_19 (e : Evidence) (i : Position) :
    review check_dadf61f4a22f_19 e i = .listed ↔
    e.applies check_dadf61f4a22f_19 i (words check_dadf61f4a22f_19 i) = .yes ∧
    e.fact check_dadf61f4a22f_19 i (words check_dadf61f4a22f_19 i) = .yes :=
  positive_iff check_dadf61f4a22f_19 e i
example : tests check_dadf61f4a22f_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
