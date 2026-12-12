import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处按照属地原则做好木拱廊桥的保护管理，承担以下工作职责：（一）落实木拱廊桥防火、防洪、防虫、防盗等安全责任和措施，定期组织开展安全隐患排查整治和应急演练；（二）依法制止违反木拱廊桥保护管理规定的行为；
列举前两项归类核对
-/
def check_1f7454a102f4_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处按照属地原则做好木拱廊桥的保护管理，承担以下工作职责", .member, "落实木拱廊桥防火、防洪、防虫、防盗等安全责任和措施，定期组织开展安全隐患排查整治和应急演练", "依法制止违反木拱廊桥保护管理规定的行为"⟩
theorem rule_1f7454a102f4_7 (e : Evidence) (i : Position) :
    review check_1f7454a102f4_7 e i = .listed ↔
    e.applies check_1f7454a102f4_7 i (words check_1f7454a102f4_7 i) = .yes ∧
    e.fact check_1f7454a102f4_7 i (words check_1f7454a102f4_7 i) = .yes :=
  positive_iff check_1f7454a102f4_7 e i
example : tests check_1f7454a102f4_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第九条（节选）　安全管理员承担以下工作职责：（一）进行日常养护和安全巡查、检查，保持木拱廊桥整洁；（二）发现危及木拱廊桥安全险情时，立即向当地村（居）民委员会或者乡（镇）人民政府、街道办事处报告；
列举前两项归类核对
-/
def check_1f7454a102f4_9 : Rule :=
  ⟨"安全管理员承担以下工作职责", .member, "进行日常养护和安全巡查、检查，保持木拱廊桥整洁", "发现危及木拱廊桥安全险情时，立即向当地村（居）民委员会或者乡（镇）人民政府、街道办事处报告"⟩
theorem rule_1f7454a102f4_9 (e : Evidence) (i : Position) :
    review check_1f7454a102f4_9 e i = .listed ↔
    e.applies check_1f7454a102f4_9 i (words check_1f7454a102f4_9 i) = .yes ∧
    e.fact check_1f7454a102f4_9 i (words check_1f7454a102f4_9 i) = .yes :=
  positive_iff check_1f7454a102f4_9 e i
example : tests check_1f7454a102f4_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
