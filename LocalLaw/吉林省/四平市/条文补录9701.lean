import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第三十四条（节选）　地方性法规修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_3315e9bdf69c_34 : Rule :=
  ⟨"地方性法规修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_3315e9bdf69c_34 (e : Evidence) :
    (review check_3315e9bdf69c_34 e = present check_3315e9bdf69c_34.mode ↔ eligible check_3315e9bdf69c_34 e ∧
      e.confirms check_3315e9bdf69c_34.conduct = .yes ∧ e.refutes check_3315e9bdf69c_34.conduct = .no) ∧
    (review check_3315e9bdf69c_34 e = absent check_3315e9bdf69c_34.mode ↔ eligible check_3315e9bdf69c_34 e ∧
      e.confirms check_3315e9bdf69c_34.conduct = .no ∧ e.refutes check_3315e9bdf69c_34.conduct = .yes) ∧
    (review check_3315e9bdf69c_34 e = .conflict ↔ eligible check_3315e9bdf69c_34 e ∧
      e.confirms check_3315e9bdf69c_34.conduct = .yes ∧ e.refutes check_3315e9bdf69c_34.conduct = .yes) :=
  outcomes check_3315e9bdf69c_34 e
example : tests check_3315e9bdf69c_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第八条（节选）　临时从事餐饮服务、小商品买卖的摊点经营者应当在当日经营结束后按照有关规定自行或者委托专业保洁人员收集、处置经营中产生的厨余垃圾等固体废物，保证经营场地整洁。
应为事项正反记录核对
-/
def check_9322af48ef0a_8 : Rule :=
  ⟨"临时从事餐饮服务、小商品买卖的摊点经营者", .duty, "在当日经营结束后按照有关规定自行或者委托专业保洁人员收集、处置经营中产生的厨余垃圾等固体废物，保证经营场地整洁"⟩
theorem rule_9322af48ef0a_8 (e : Evidence) :
    (review check_9322af48ef0a_8 e = present check_9322af48ef0a_8.mode ↔ eligible check_9322af48ef0a_8 e ∧
      e.confirms check_9322af48ef0a_8.conduct = .yes ∧ e.refutes check_9322af48ef0a_8.conduct = .no) ∧
    (review check_9322af48ef0a_8 e = absent check_9322af48ef0a_8.mode ↔ eligible check_9322af48ef0a_8 e ∧
      e.confirms check_9322af48ef0a_8.conduct = .no ∧ e.refutes check_9322af48ef0a_8.conduct = .yes) ∧
    (review check_9322af48ef0a_8 e = .conflict ↔ eligible check_9322af48ef0a_8 e ∧
      e.confirms check_9322af48ef0a_8.conduct = .yes ∧ e.refutes check_9322af48ef0a_8.conduct = .yes) :=
  outcomes check_9322af48ef0a_8 e
example : tests check_9322af48ef0a_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第三条（节选）　辽河流域协同保护应当上下游统筹、左右岸联动和干支流互补，水资源保护、水污染治理和水生态修复共治，政策协同、工作协同和省内协同、省际协同并举，水域保护与岸线保护共同推进，构建全面、系统、协同、高效工作格局。
应为事项正反记录核对
-/
def check_de4a95e35f95_3 : Rule :=
  ⟨"辽河流域协同保护", .duty, "上下游统筹、左右岸联动和干支流互补，水资源保护、水污染治理和水生态修复共治，政策协同、工作协同和省内协同、省际协同并举，水域保护与岸线保护共同推进，构建全面、系统、协同、高效工作格局"⟩
theorem rule_de4a95e35f95_3 (e : Evidence) :
    (review check_de4a95e35f95_3 e = present check_de4a95e35f95_3.mode ↔ eligible check_de4a95e35f95_3 e ∧
      e.confirms check_de4a95e35f95_3.conduct = .yes ∧ e.refutes check_de4a95e35f95_3.conduct = .no) ∧
    (review check_de4a95e35f95_3 e = absent check_de4a95e35f95_3.mode ↔ eligible check_de4a95e35f95_3 e ∧
      e.confirms check_de4a95e35f95_3.conduct = .no ∧ e.refutes check_de4a95e35f95_3.conduct = .yes) ∧
    (review check_de4a95e35f95_3 e = .conflict ↔ eligible check_de4a95e35f95_3 e ∧
      e.confirms check_de4a95e35f95_3.conduct = .yes ∧ e.refutes check_de4a95e35f95_3.conduct = .yes) :=
  outcomes check_de4a95e35f95_3 e
example : tests check_de4a95e35f95_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
