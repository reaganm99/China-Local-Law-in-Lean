import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第十五条（节选）　公安机关应当建立养犬管理电子档案，记载下列事项：（一）养犬人姓名、身份证号码、地址、联系方式；（二）犬只的品种、出生日期、主要体貌特征，犬只近照；
按引导语核对前两项的归属
-/
def check_95e45d76a4ab_15 : Rule :=
  ⟨"公安机关应当建立养犬管理电子档案，记载下列事项", .member, "养犬人姓名、身份证号码、地址、联系方式", "犬只的品种、出生日期、主要体貌特征，犬只近照"⟩
theorem rule_95e45d76a4ab_15 (e : Evidence) (i : Position) :
    review check_95e45d76a4ab_15 e i = .listed ↔
    e.applies check_95e45d76a4ab_15 i (words check_95e45d76a4ab_15 i) = .yes ∧
    e.fact check_95e45d76a4ab_15 i (words check_95e45d76a4ab_15 i) = .yes :=
  positive_iff check_95e45d76a4ab_15 e i
example : tests check_95e45d76a4ab_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第三十二条（节选）　公民、法人或者其他组织有下列行为之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）阻碍执法人员依法履行职责的；（二）破坏执法车辆、执法设备的；
按引导语核对前两项的归属
-/
def check_081176c8c6fd_32 : Rule :=
  ⟨"公民、法人或者其他组织有下列行为之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "阻碍执法人员依法履行职责的", "破坏执法车辆、执法设备的"⟩
theorem rule_081176c8c6fd_32 (e : Evidence) (i : Position) :
    review check_081176c8c6fd_32 e i = .listed ↔
    e.applies check_081176c8c6fd_32 i (words check_081176c8c6fd_32 i) = .yes ∧
    e.fact check_081176c8c6fd_32 i (words check_081176c8c6fd_32 i) = .yes :=
  positive_iff check_081176c8c6fd_32 e i
example : tests check_081176c8c6fd_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第八条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）言谈举止文明，不得大声喧哗、言语粗俗；（二）着装干净整洁，遵守相关场所对着装的要求；
按引导语核对前两项的归属
-/
def check_bc323a212755_8 : Rule :=
  ⟨"公民应当遵守下列公共秩序文明行为规范", .member, "言谈举止文明，不得大声喧哗、言语粗俗", "着装干净整洁，遵守相关场所对着装的要求"⟩
theorem rule_bc323a212755_8 (e : Evidence) (i : Position) :
    review check_bc323a212755_8 e i = .listed ↔
    e.applies check_bc323a212755_8 i (words check_bc323a212755_8 i) = .yes ∧
    e.fact check_bc323a212755_8 i (words check_bc323a212755_8 i) = .yes :=
  positive_iff check_bc323a212755_8 e i
example : tests check_bc323a212755_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
