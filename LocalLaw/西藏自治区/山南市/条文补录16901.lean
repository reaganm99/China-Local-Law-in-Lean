import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十六条（节选）　公民应当文明饲养犬只等宠物，不得实施下列不文明行为：（一）不办理许可登记手续，违反规定饲养烈性犬等宠物；（二）影响环境卫生，不及时清理所携犬只等宠物在公共场所排泄的粪便；
按共同前提逐项核对前两项归属
-/
def check_7e072be06668_16 : Rule :=
  ⟨"公民应当文明饲养犬只等宠物，不得实施下列不文明行为", .member, "不办理许可登记手续，违反规定饲养烈性犬等宠物", "影响环境卫生，不及时清理所携犬只等宠物在公共场所排泄的粪便"⟩
theorem rule_7e072be06668_16 (e : Evidence) (i : Position) :
    review check_7e072be06668_16 e i = .listed ↔
    e.applies check_7e072be06668_16 i (words check_7e072be06668_16 i) = .yes ∧
    e.fact check_7e072be06668_16 i (words check_7e072be06668_16 i) = .yes :=
  positive_iff check_7e072be06668_16 e i
example : tests check_7e072be06668_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十四条（节选）　禁止在下列区域开采砂石料矿产资源：（一）国家、自治区划定的自然保护区、风景名胜区、森林公园、重要湿地、地质遗迹保护区、重点历史文物保护区、基本农田保护区、基本草原保护区、公益林地、古树木保护范围及饮用水水源地保护区、地质灾害高危区；（二）机场、国防工程设施圈定地区以内；
按共同前提逐项核对前两项归属
-/
def check_ad216f7c397d_14 : Rule :=
  ⟨"禁止在下列区域开采砂石料矿产资源", .member, "国家、自治区划定的自然保护区、风景名胜区、森林公园、重要湿地、地质遗迹保护区、重点历史文物保护区、基本农田保护区、基本草原保护区、公益林地、古树木保护范围及饮用水水源地保护区、地质灾害高危区", "机场、国防工程设施圈定地区以内"⟩
theorem rule_ad216f7c397d_14 (e : Evidence) (i : Position) :
    review check_ad216f7c397d_14 e i = .listed ↔
    e.applies check_ad216f7c397d_14 i (words check_ad216f7c397d_14 i) = .yes ∧
    e.fact check_ad216f7c397d_14 i (words check_ad216f7c397d_14 i) = .yes :=
  positive_iff check_ad216f7c397d_14 e i
example : tests check_ad216f7c397d_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
