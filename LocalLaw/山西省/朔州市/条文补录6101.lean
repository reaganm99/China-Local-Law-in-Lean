import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十七条（节选）　主席团的主要职责是：（一）主持代表大会会议；（二）领导代表大会各委员会的工作；
列举前两项归类核对
-/
def check_6dfd6f3d15ff_17 : Rule :=
  ⟨"主席团的主要职责是", .member, "主持代表大会会议", "领导代表大会各委员会的工作"⟩
theorem rule_6dfd6f3d15ff_17 (e : Evidence) (i : Position) :
    review check_6dfd6f3d15ff_17 e i = .listed ↔
    e.applies check_6dfd6f3d15ff_17 i (words check_6dfd6f3d15ff_17 i) = .yes ∧
    e.fact check_6dfd6f3d15ff_17 i (words check_6dfd6f3d15ff_17 i) = .yes :=
  positive_iff check_6dfd6f3d15ff_17 e i
example : tests check_6dfd6f3d15ff_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十九条（节选）　业主委员会执行业主大会的决定事项，履行以下职责：（一）召集业主大会会议，报告物业管理实施情况；（二）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
列举前两项归类核对
-/
def check_038f39fadb8d_29 : Rule :=
  ⟨"业主委员会执行业主大会的决定事项，履行以下职责", .member, "召集业主大会会议，报告物业管理实施情况", "代表业主与业主大会选聘的物业服务企业签订物业服务合同"⟩
theorem rule_038f39fadb8d_29 (e : Evidence) (i : Position) :
    review check_038f39fadb8d_29 e i = .listed ↔
    e.applies check_038f39fadb8d_29 i (words check_038f39fadb8d_29 i) = .yes ∧
    e.fact check_038f39fadb8d_29 i (words check_038f39fadb8d_29 i) = .yes :=
  positive_iff check_038f39fadb8d_29 e i
example : tests check_038f39fadb8d_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十七条（节选）　立法计划建议应当以书面形式提出，并包括下列内容：（一）法规名称；（二）立法依据和目的；
列举前两项归类核对
-/
def check_c616770fb9e7_17 : Rule :=
  ⟨"立法计划建议应当以书面形式提出，并包括下列内容", .member, "法规名称", "立法依据和目的"⟩
theorem rule_c616770fb9e7_17 (e : Evidence) (i : Position) :
    review check_c616770fb9e7_17 e i = .listed ↔
    e.applies check_c616770fb9e7_17 i (words check_c616770fb9e7_17 i) = .yes ∧
    e.fact check_c616770fb9e7_17 i (words check_c616770fb9e7_17 i) = .yes :=
  positive_iff check_c616770fb9e7_17 e i
example : tests check_c616770fb9e7_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
