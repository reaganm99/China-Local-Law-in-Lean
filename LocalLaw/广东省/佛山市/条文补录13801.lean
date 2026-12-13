import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十八条（节选）　鉴别结论应当作为建设项目竣工环境保护自主验收、排污许可管理等日常环境监管依据。
适用语境与履行义务
-/
def check_db5909ecc6ec_18 : Rule :=
  ⟨"鉴别结论", "鉴别结论", "", "作为建设项目竣工环境保护自主验收、排污许可管理等日常环境监管依据", .duty⟩
theorem rule_db5909ecc6ec_18 (e : Evidence) :
    review check_db5909ecc6ec_18 e = outcome check_db5909ecc6ec_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_db5909ecc6ec_18.context = .yes ∧ e.party check_db5909ecc6ec_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db5909ecc6ec_18.action = .yes ∧ qualification check_db5909ecc6ec_18 e = .yes :=
  review_iff check_db5909ecc6ec_18 e
example : tests check_db5909ecc6ec_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十九条（节选）　残疾人从事个体经营或者申办各类企业，市场监督管理部门应当提供绿色通道服务。
适用语境与履行义务
-/
def check_ad368ed28607_29 : Rule :=
  ⟨"残疾人从事个体经营或者申办各类企业", "市场监督管理部门", "", "提供绿色通道服务", .duty⟩
theorem rule_ad368ed28607_29 (e : Evidence) :
    review check_ad368ed28607_29 e = outcome check_ad368ed28607_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad368ed28607_29.context = .yes ∧ e.party check_ad368ed28607_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad368ed28607_29.action = .yes ∧ qualification check_ad368ed28607_29 e = .yes :=
  review_iff check_ad368ed28607_29 e
example : tests check_ad368ed28607_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十条（节选）　海绵城市建设管控指标豁免清单应当符合海绵城市建设的总体要求和基本原则，综合考虑项目类型、功能、规模、影响、可行性、安全性、本市降雨条件及水文地质特点等因素。
适用语境与履行义务
-/
def check_8bd2d2edc5cc_10 : Rule :=
  ⟨"海绵城市建设管控指标豁免清单", "海绵城市建设管控指标豁免清单", "", "符合海绵城市建设的总体要求和基本原则，综合考虑项目类型、功能、规模、影响、可行性、安全性、本市降雨条件及水文地质特点等因素", .duty⟩
theorem rule_8bd2d2edc5cc_10 (e : Evidence) :
    review check_8bd2d2edc5cc_10 e = outcome check_8bd2d2edc5cc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bd2d2edc5cc_10.context = .yes ∧ e.party check_8bd2d2edc5cc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bd2d2edc5cc_10.action = .yes ∧ qualification check_8bd2d2edc5cc_10 e = .yes :=
  review_iff check_8bd2d2edc5cc_10 e
example : tests check_8bd2d2edc5cc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第六条（节选）　所有权人不得以与管理人、实际使用人之间的约定为由拒绝承担经营性自建房使用安全责任。
适用语境与禁止行为
-/
def check_e9b4d559a1b3_6 : Rule :=
  ⟨"所有权人", "所有权人", "", "以与管理人、实际使用人之间的约定为由拒绝承担经营性自建房使用安全责任", .ban⟩
theorem rule_e9b4d559a1b3_6 (e : Evidence) :
    review check_e9b4d559a1b3_6 e = outcome check_e9b4d559a1b3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9b4d559a1b3_6.context = .yes ∧ e.party check_e9b4d559a1b3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9b4d559a1b3_6.action = .yes ∧ qualification check_e9b4d559a1b3_6 e = .yes :=
  review_iff check_e9b4d559a1b3_6 e
example : tests check_e9b4d559a1b3_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十条（节选）　居所报送人和旅馆业、学校应当为非本市户籍人口申报居住登记、居住变更登记和申领居住证如实提供、出具相关证明材料。
适用语境与履行义务
-/
def check_3f45855cd70b_20 : Rule :=
  ⟨"居所报送人和旅馆业、学校", "居所报送人和旅馆业、学校", "", "为非本市户籍人口申报居住登记、居住变更登记和申领居住证如实提供、出具相关证明材料", .duty⟩
theorem rule_3f45855cd70b_20 (e : Evidence) :
    review check_3f45855cd70b_20 e = outcome check_3f45855cd70b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f45855cd70b_20.context = .yes ∧ e.party check_3f45855cd70b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f45855cd70b_20.action = .yes ∧ qualification check_3f45855cd70b_20 e = .yes :=
  review_iff check_3f45855cd70b_20 e
example : tests check_3f45855cd70b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
