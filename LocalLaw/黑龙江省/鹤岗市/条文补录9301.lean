import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第十五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：（一）为实施法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的；（二）属于本市的地方性事务，需要用地方性法规加以规范和调整的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的。
按项核对地方立法事项
-/
def check_b2cfa1cf6481_15 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：", .legislation, ["为实施法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的", "属于本市的地方性事务，需要用地方性法规加以规范和调整的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的"]⟩
theorem rule_b2cfa1cf6481_15 (i : Nat) (e : Evidence) :
    review check_b2cfa1cf6481_15 i e = positive check_b2cfa1cf6481_15.mode ↔
    e.scope check_b2cfa1cf6481_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2cfa1cf6481_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2cfa1cf6481_15 i e
example : tests check_b2cfa1cf6481_15 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十条（节选）　下列区域和场所应当按照规定设置城市公厕:（一）公园、广场、旅游景区、车站、文化体育场所、商业网点、加油（气）站等人员流动量大的场所；（二）城市主要交通干道两侧；（三）已建成且规模较大、容纳人口较多的无公厕住宅小区；（四）其他应当设置城市公厕的场所。
按项核对办理要求
-/
def check_1f9db7944e8a_10 : Rule :=
  ⟨"下列区域和场所应当按照规定设置城市公厕:", .duty, ["公园、广场、旅游景区、车站、文化体育场所、商业网点、加油（气）站等人员流动量大的场所", "城市主要交通干道两侧", "已建成且规模较大、容纳人口较多的无公厕住宅小区", "其他应当设置城市公厕的场所"]⟩
theorem rule_1f9db7944e8a_10 (i : Nat) (e : Evidence) :
    review check_1f9db7944e8a_10 i e = positive check_1f9db7944e8a_10.mode ↔
    e.scope check_1f9db7944e8a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f9db7944e8a_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f9db7944e8a_10 i e
example : tests check_1f9db7944e8a_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
