import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十五条（节选）　房屋室内装饰装修造成重大安全隐患的，市房产行政主管部门应当会同工程所在地人民政府采取紧急排险措施：（一）组织人员撤离；（二）封闭施工现场；
按共同前提逐项核对前两项归属
-/
def check_41179af19f2f_25 : Rule :=
  ⟨"房屋室内装饰装修造成重大安全隐患的，市房产行政主管部门应当会同工程所在地人民政府采取紧急排险措施", .member, "组织人员撤离", "封闭施工现场"⟩
theorem rule_41179af19f2f_25 (e : Evidence) (i : Position) :
    review check_41179af19f2f_25 e i = .listed ↔
    e.applies check_41179af19f2f_25 i (words check_41179af19f2f_25 i) = .yes ∧
    e.fact check_41179af19f2f_25 i (words check_41179af19f2f_25 i) = .yes :=
  positive_iff check_41179af19f2f_25 e i
example : tests check_41179af19f2f_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十六条（节选）　任何单位和个人，不得有下列损坏城市排水设施的行为：（一）向城市排水设施内倾倒垃圾、渣土、施工泥浆、残土、积雪等易堵物或者排放剧毒、易燃易爆物质和有害气体等；（二）擅自将自建排水管网接入城市公共排水管网、沟渠或者改变排水流向；
按共同前提逐项核对前两项归属
-/
def check_e302e78354fc_36 : Rule :=
  ⟨"任何单位和个人，不得有下列损坏城市排水设施的行为", .member, "向城市排水设施内倾倒垃圾、渣土、施工泥浆、残土、积雪等易堵物或者排放剧毒、易燃易爆物质和有害气体等", "擅自将自建排水管网接入城市公共排水管网、沟渠或者改变排水流向"⟩
theorem rule_e302e78354fc_36 (e : Evidence) (i : Position) :
    review check_e302e78354fc_36 e i = .listed ↔
    e.applies check_e302e78354fc_36 i (words check_e302e78354fc_36 i) = .yes ∧
    e.fact check_e302e78354fc_36 i (words check_e302e78354fc_36 i) = .yes :=
  positive_iff check_e302e78354fc_36 e i
example : tests check_e302e78354fc_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十七条（节选）　禁止向地表水体及其保护区排放、倾倒下列物质：（一）工业废渣、垃圾和其他废弃物；（二）油类、酸类、碱液或者剧毒废液；
按共同前提逐项核对前两项归属
-/
def check_cc71a3922a2c_37 : Rule :=
  ⟨"禁止向地表水体及其保护区排放、倾倒下列物质", .member, "工业废渣、垃圾和其他废弃物", "油类、酸类、碱液或者剧毒废液"⟩
theorem rule_cc71a3922a2c_37 (e : Evidence) (i : Position) :
    review check_cc71a3922a2c_37 e i = .listed ↔
    e.applies check_cc71a3922a2c_37 i (words check_cc71a3922a2c_37 i) = .yes ∧
    e.fact check_cc71a3922a2c_37 i (words check_cc71a3922a2c_37 i) = .yes :=
  positive_iff check_cc71a3922a2c_37 e i
example : tests check_cc71a3922a2c_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
