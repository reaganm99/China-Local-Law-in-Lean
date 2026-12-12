import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十四条（节选）　业主公共收入包括：（一）利用物业管理区域内业主共有的道路或者其他场地设置停车泊位收取的停车场地使用费；（二）利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入；
列举前两项归类核对
-/
def check_abd2098a1b60_34 : Rule :=
  ⟨"业主公共收入包括", .member, "利用物业管理区域内业主共有的道路或者其他场地设置停车泊位收取的停车场地使用费", "利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入"⟩
theorem rule_abd2098a1b60_34 (e : Evidence) (i : Position) :
    review check_abd2098a1b60_34 e i = .listed ↔
    e.applies check_abd2098a1b60_34 i (words check_abd2098a1b60_34 i) = .yes ∧
    e.fact check_abd2098a1b60_34 i (words check_abd2098a1b60_34 i) = .yes :=
  positive_iff check_abd2098a1b60_34 e i
example : tests check_abd2098a1b60_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十九条（节选）　市场监管部门应当对下列电梯实施重点安全监督检查：（一）公众聚集场所的电梯；（二）多次发生故障或者困人事故的电梯；
列举前两项分别核对
-/
def check_c3bd49e4f748_19 : Rule :=
  ⟨"市场监管部门应当对下列电梯实施重点安全监督检查", .must, "公众聚集场所的电梯", "多次发生故障或者困人事故的电梯"⟩
theorem rule_c3bd49e4f748_19 (e : Evidence) (i : Position) :
    review check_c3bd49e4f748_19 e i = .fulfilled ↔
    e.applies check_c3bd49e4f748_19 i (words check_c3bd49e4f748_19 i) = .yes ∧
    e.fact check_c3bd49e4f748_19 i (words check_c3bd49e4f748_19 i) = .yes :=
  positive_iff check_c3bd49e4f748_19 e i
example : tests check_c3bd49e4f748_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
