import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第十六条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_c0867edde735_16 : Rule := ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_c0867edde735_16 (e : Evidence) :
    review check_c0867edde735_16 e = .met ↔ fulfilled check_c0867edde735_16 e :=
  met_iff check_c0867edde735_16 e
example : tests check_c0867edde735_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十条（节选）　应当将扬尘污染防治费用列入工程造价，在施工承包合同、工程监理合同中明确施工单位、监理单位的扬尘污染防治责任，并监督落实。
并列行为核对
-/
def check_fa9499f38c15_10 : Rule := ⟨"", "将扬尘污染防治费用列入工程造价，在施工承包合同、工程监理合同中明确施工单位、监理单位的扬尘污染防治责任", .none, "监督落实"⟩
theorem rule_fa9499f38c15_10 (e : Evidence) :
    review check_fa9499f38c15_10 e = .met ↔ fulfilled check_fa9499f38c15_10 e :=
  met_iff check_fa9499f38c15_10 e
example : tests check_fa9499f38c15_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、砂浆、水泥等散装、流体物料的车辆，应当采取密闭、覆盖等措施防止物料遗撒造成扬尘污染，并按照规定时间和路线行驶。
并列行为核对
-/
def check_fa9499f38c15_19 : Rule := ⟨"运输煤炭、垃圾、渣土、砂石、土方、砂浆、水泥等散装、流体物料的车辆，", "采取密闭、覆盖等措施防止物料遗撒造成扬尘污染", .none, "按照规定时间和路线行驶"⟩
theorem rule_fa9499f38c15_19 (e : Evidence) :
    review check_fa9499f38c15_19 e = .met ↔ fulfilled check_fa9499f38c15_19 e :=
  met_iff check_fa9499f38c15_19 e
example : tests check_fa9499f38c15_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
