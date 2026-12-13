import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四十四条（节选）　物业服务企业应当将下列信息在物业管理区域内显著位置公布并及时更新：（一）物业服务企业的营业执照，项目负责人的基本情况、联系方式，客服、工程维修等电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
按引导语核对前两项的归属
-/
def check_59faf37ad97a_44 : Rule :=
  ⟨"物业服务企业应当将下列信息在物业管理区域内显著位置公布并及时更新", .member, "物业服务企业的营业执照，项目负责人的基本情况、联系方式，客服、工程维修等电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_59faf37ad97a_44 (e : Evidence) (i : Position) :
    review check_59faf37ad97a_44 e i = .listed ↔
    e.applies check_59faf37ad97a_44 i (words check_59faf37ad97a_44 i) = .yes ∧
    e.fact check_59faf37ad97a_44 i (words check_59faf37ad97a_44 i) = .yes :=
  positive_iff check_59faf37ad97a_44 e i
example : tests check_59faf37ad97a_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十九条（节选）　禁止下列影响城市容貌、环境卫生、道路通行和消防安全的行为：（一）随地吐痰、便溺，乱倒污水，乱扔瓶罐、果皮、纸屑、烟蒂、塑料袋、宣传单等废弃物；（二）在城市道路和公共场所堆放杂物、晾晒物品和兜售、散发物品及宣传单；
按引导语核对前两项禁止事项
-/
def check_b173d151d448_39 : Rule :=
  ⟨"禁止下列影响城市容貌、环境卫生、道路通行和消防安全的行为", .ban, "随地吐痰、便溺，乱倒污水，乱扔瓶罐、果皮、纸屑、烟蒂、塑料袋、宣传单等废弃物", "在城市道路和公共场所堆放杂物、晾晒物品和兜售、散发物品及宣传单"⟩
theorem rule_b173d151d448_39 (e : Evidence) (i : Position) :
    review check_b173d151d448_39 e i = .prohibited ↔
    e.applies check_b173d151d448_39 i (words check_b173d151d448_39 i) = .yes ∧
    e.fact check_b173d151d448_39 i (words check_b173d151d448_39 i) = .yes :=
  positive_iff check_b173d151d448_39 e i
example : tests check_b173d151d448_39 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
