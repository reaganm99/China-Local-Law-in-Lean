import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第四条（节选）　明中都城和明皇陵遗址保护对象包括：（一）城门、城墙、护城河等遗址，宫殿、桥梁、道路及与之相关的各类建筑、遗迹等；（二）城砖及各类砖、石、琉璃等建筑构件和地下埋藏的其他文物；
列举前两项归类核对
-/
def check_71b5291fa827_4 : Rule :=
  ⟨"明中都城和明皇陵遗址保护对象包括", .member, "城门、城墙、护城河等遗址，宫殿、桥梁、道路及与之相关的各类建筑、遗迹等", "城砖及各类砖、石、琉璃等建筑构件和地下埋藏的其他文物"⟩
theorem rule_71b5291fa827_4 (e : Evidence) (i : Position) :
    review check_71b5291fa827_4 e i = .listed ↔
    e.applies check_71b5291fa827_4 i (words check_71b5291fa827_4 i) = .yes ∧
    e.fact check_71b5291fa827_4 i (words check_71b5291fa827_4 i) = .yes :=
  positive_iff check_71b5291fa827_4 e i
example : tests check_71b5291fa827_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十六条（节选）　住宅小区公共收益属于全体业主所有，包括：（一）利用配建用房、电梯轿厢、车位、车库等共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益；（二）共用部位被依法征收的补偿费；
列举前两项归类核对
-/
def check_a25b383dc692_26 : Rule :=
  ⟨"住宅小区公共收益属于全体业主所有，包括", .member, "利用配建用房、电梯轿厢、车位、车库等共用部位、共用设施设备经营产生的收入，在扣除合理成本之后所得收益", "共用部位被依法征收的补偿费"⟩
theorem rule_a25b383dc692_26 (e : Evidence) (i : Position) :
    review check_a25b383dc692_26 e i = .listed ↔
    e.applies check_a25b383dc692_26 i (words check_a25b383dc692_26 i) = .yes ∧
    e.fact check_a25b383dc692_26 i (words check_a25b383dc692_26 i) = .yes :=
  positive_iff check_a25b383dc692_26 e i
example : tests check_a25b383dc692_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第八条（节选）　滁州市历史文化名城的保护对象主要包括：（一）滁州古城、凤阳古城；（二）滁城北大街、金刚巷、遵阳街，凤阳门台子英美烟草公司旧址等历史文化街区；
列举前两项归类核对
-/
def check_1ee4ce11d046_8 : Rule :=
  ⟨"滁州市历史文化名城的保护对象主要包括", .member, "滁州古城、凤阳古城", "滁城北大街、金刚巷、遵阳街，凤阳门台子英美烟草公司旧址等历史文化街区"⟩
theorem rule_1ee4ce11d046_8 (e : Evidence) (i : Position) :
    review check_1ee4ce11d046_8 e i = .listed ↔
    e.applies check_1ee4ce11d046_8 i (words check_1ee4ce11d046_8 i) = .yes ∧
    e.fact check_1ee4ce11d046_8 i (words check_1ee4ce11d046_8 i) = .yes :=
  positive_iff check_1ee4ce11d046_8 e i
example : tests check_1ee4ce11d046_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
