import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第八条（节选）　地方立法应当从本市实际出发，体现地方特色。
应为事项正反记录核对
-/
def check_a4c7a87c16d3_8 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，体现地方特色"⟩
theorem rule_a4c7a87c16d3_8 (e : Evidence) :
    (review check_a4c7a87c16d3_8 e = present check_a4c7a87c16d3_8.mode ↔ eligible check_a4c7a87c16d3_8 e ∧
      e.confirms check_a4c7a87c16d3_8.conduct = .yes ∧ e.refutes check_a4c7a87c16d3_8.conduct = .no) ∧
    (review check_a4c7a87c16d3_8 e = absent check_a4c7a87c16d3_8.mode ↔ eligible check_a4c7a87c16d3_8 e ∧
      e.confirms check_a4c7a87c16d3_8.conduct = .no ∧ e.refutes check_a4c7a87c16d3_8.conduct = .yes) ∧
    (review check_a4c7a87c16d3_8 e = .conflict ↔ eligible check_a4c7a87c16d3_8 e ∧
      e.confirms check_a4c7a87c16d3_8.conduct = .yes ∧ e.refutes check_a4c7a87c16d3_8.conduct = .yes) :=
  outcomes check_a4c7a87c16d3_8 e
example : tests check_a4c7a87c16d3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六十条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_a4c7a87c16d3_60 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_a4c7a87c16d3_60 (e : Evidence) :
    (review check_a4c7a87c16d3_60 e = present check_a4c7a87c16d3_60.mode ↔ eligible check_a4c7a87c16d3_60 e ∧
      e.confirms check_a4c7a87c16d3_60.conduct = .yes ∧ e.refutes check_a4c7a87c16d3_60.conduct = .no) ∧
    (review check_a4c7a87c16d3_60 e = absent check_a4c7a87c16d3_60.mode ↔ eligible check_a4c7a87c16d3_60 e ∧
      e.confirms check_a4c7a87c16d3_60.conduct = .no ∧ e.refutes check_a4c7a87c16d3_60.conduct = .yes) ∧
    (review check_a4c7a87c16d3_60 e = .conflict ↔ eligible check_a4c7a87c16d3_60 e ∧
      e.confirms check_a4c7a87c16d3_60.conduct = .yes ∧ e.refutes check_a4c7a87c16d3_60.conduct = .yes) :=
  outcomes check_a4c7a87c16d3_60 e
example : tests check_a4c7a87c16d3_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十四条（节选）　热用户认为室内温度低于本条例规定最低温度或者合同约定温度的，可以要求供热单位测温。
可选事项正反记录核对
-/
def check_61d3247671f5_24 : Rule :=
  ⟨"热用户认为室内温度低于本条例规定最低温度或者合同约定温度的，", .choice, "要求供热单位测温"⟩
theorem rule_61d3247671f5_24 (e : Evidence) :
    (review check_61d3247671f5_24 e = present check_61d3247671f5_24.mode ↔ eligible check_61d3247671f5_24 e ∧
      e.confirms check_61d3247671f5_24.conduct = .yes ∧ e.refutes check_61d3247671f5_24.conduct = .no) ∧
    (review check_61d3247671f5_24 e = absent check_61d3247671f5_24.mode ↔ eligible check_61d3247671f5_24 e ∧
      e.confirms check_61d3247671f5_24.conduct = .no ∧ e.refutes check_61d3247671f5_24.conduct = .yes) ∧
    (review check_61d3247671f5_24 e = .conflict ↔ eligible check_61d3247671f5_24 e ∧
      e.confirms check_61d3247671f5_24.conduct = .yes ∧ e.refutes check_61d3247671f5_24.conduct = .yes) :=
  outcomes check_61d3247671f5_24 e
example : tests check_61d3247671f5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十六条（节选）　房地产开发企业在申请商品房预售许可前，应当到银行开立商品房预售资金专用存款账户，同时与银行、住房和城乡建设行政主管部门签订预售资金监管协议，将预售商品房款项全部存入专用存款账户接受监管。
应为事项正反记录核对
-/
def check_40da93d32d88_16 : Rule :=
  ⟨"房地产开发企业在申请商品房预售许可前，", .duty, "到银行开立商品房预售资金专用存款账户，同时与银行、住房和城乡建设行政主管部门签订预售资金监管协议，将预售商品房款项全部存入专用存款账户接受监管"⟩
theorem rule_40da93d32d88_16 (e : Evidence) :
    (review check_40da93d32d88_16 e = present check_40da93d32d88_16.mode ↔ eligible check_40da93d32d88_16 e ∧
      e.confirms check_40da93d32d88_16.conduct = .yes ∧ e.refutes check_40da93d32d88_16.conduct = .no) ∧
    (review check_40da93d32d88_16 e = absent check_40da93d32d88_16.mode ↔ eligible check_40da93d32d88_16 e ∧
      e.confirms check_40da93d32d88_16.conduct = .no ∧ e.refutes check_40da93d32d88_16.conduct = .yes) ∧
    (review check_40da93d32d88_16 e = .conflict ↔ eligible check_40da93d32d88_16 e ∧
      e.confirms check_40da93d32d88_16.conduct = .yes ∧ e.refutes check_40da93d32d88_16.conduct = .yes) :=
  outcomes check_40da93d32d88_16 e
example : tests check_40da93d32d88_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
