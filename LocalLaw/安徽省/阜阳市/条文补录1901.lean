import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十四条（节选）　鼓励燃气用户使用防损、抗老化的连接管，安装使用带有熄火保护装置的燃气燃烧器具、燃气泄漏报警器和燃气切断阀。
政策表述与事项
-/
def check_20b1da958355_24 : Rule := ⟨"", [.encourage], .none, "燃气用户使用防损、抗老化的连接管，安装使用带有熄火保护装置的燃气燃烧器具、燃气泄漏报警器和燃气切断阀"⟩
theorem rule_20b1da958355_24 (e : Evidence) (cs : List Claim) :
    review check_20b1da958355_24 e cs = .matchesText ↔ applies check_20b1da958355_24 e cs :=
  matches_iff check_20b1da958355_24 e cs
example : tests check_20b1da958355_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十八条（节选）　鼓励单位和个人购买、使用再生产品和可重复利用产品，减少使用或者不使用一次性用品，实现从源头上减少、控制生活垃圾的产生量。
政策表述与事项
-/
def check_3e9bab3be2d2_18 : Rule := ⟨"", [.encourage], .none, "单位和个人购买、使用再生产品和可重复利用产品，减少使用或者不使用一次性用品，实现从源头上减少、控制生活垃圾的产生量"⟩
theorem rule_3e9bab3be2d2_18 (e : Evidence) (cs : List Claim) :
    review check_3e9bab3be2d2_18 e cs = .matchesText ↔ applies check_3e9bab3be2d2_18 e cs :=
  matches_iff check_3e9bab3be2d2_18 e cs
example : tests check_3e9bab3be2d2_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第六条（节选）　鼓励职业院校、电梯企业开展电梯修理、维护保养人员技能培训，建立实习基地，培养专业化人才。
政策表述与事项
-/
def check_c3bd49e4f748_6 : Rule := ⟨"", [.encourage], .none, "职业院校、电梯企业开展电梯修理、维护保养人员技能培训，建立实习基地，培养专业化人才"⟩
theorem rule_c3bd49e4f748_6 (e : Evidence) (cs : List Claim) :
    review check_c3bd49e4f748_6 e cs = .matchesText ↔ applies check_c3bd49e4f748_6 e cs :=
  matches_iff check_c3bd49e4f748_6 e cs
example : tests check_c3bd49e4f748_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
