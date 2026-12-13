import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第十六条（节选）　市、县（市、区）人民政府应当针对重污染天气预警等级，及时启动应急预案，可以采取以下应急措施，相关单位和个人应当予以配合：（一）责令有关企业停产或者限产；（二）限制部分机动车行驶、限制使用部分非道路移动机械；
按引导语核对前两项的归属
-/
def check_cb3c27fdc79d_16 : Rule :=
  ⟨"市、县（市、区）人民政府应当针对重污染天气预警等级，及时启动应急预案，可以采取以下应急措施，相关单位和个人应当予以配合", .member, "责令有关企业停产或者限产", "限制部分机动车行驶、限制使用部分非道路移动机械"⟩
theorem rule_cb3c27fdc79d_16 (e : Evidence) (i : Position) :
    review check_cb3c27fdc79d_16 e i = .listed ↔
    e.applies check_cb3c27fdc79d_16 i (words check_cb3c27fdc79d_16 i) = .yes ∧
    e.fact check_cb3c27fdc79d_16 i (words check_cb3c27fdc79d_16 i) = .yes :=
  positive_iff check_cb3c27fdc79d_16 e i
example : tests check_cb3c27fdc79d_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十四条（节选）　生活垃圾分为下列四类：（一）可回收物。是指宜回收、可利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等。（二）有害垃圾。是指对人体健康或者自然环境造成危害的生活废弃物，包括废灯管、废药品、废电池等。
按引导语核对前两项的归属
-/
def check_b9067eec8956_14 : Rule :=
  ⟨"生活垃圾分为下列四类", .member, "可回收物。是指宜回收、可利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等", "有害垃圾。是指对人体健康或者自然环境造成危害的生活废弃物，包括废灯管、废药品、废电池等"⟩
theorem rule_b9067eec8956_14 (e : Evidence) (i : Position) :
    review check_b9067eec8956_14 e i = .listed ↔
    e.applies check_b9067eec8956_14 i (words check_b9067eec8956_14 i) = .yes ∧
    e.fact check_b9067eec8956_14 i (words check_b9067eec8956_14 i) = .yes :=
  positive_iff check_b9067eec8956_14 e i
example : tests check_b9067eec8956_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
