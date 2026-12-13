import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_e95efa563557_56 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_e95efa563557_56 (e : Evidence) :
    (review check_e95efa563557_56 e = present check_e95efa563557_56.mode ↔ eligible check_e95efa563557_56 e ∧
      e.confirms check_e95efa563557_56.conduct = .yes ∧ e.refutes check_e95efa563557_56.conduct = .no) ∧
    (review check_e95efa563557_56 e = absent check_e95efa563557_56.mode ↔ eligible check_e95efa563557_56 e ∧
      e.confirms check_e95efa563557_56.conduct = .no ∧ e.refutes check_e95efa563557_56.conduct = .yes) ∧
    (review check_e95efa563557_56 e = .conflict ↔ eligible check_e95efa563557_56 e ∧
      e.confirms check_e95efa563557_56.conduct = .yes ∧ e.refutes check_e95efa563557_56.conduct = .yes) :=
  outcomes check_e95efa563557_56 e
example : tests check_e95efa563557_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第十一条（节选）　公园建设应当应用绿色照明、清洁能源、雨水收集、中水利用、园林垃圾资源化利用等环保节能技术和新产品。
应为事项正反记录核对
-/
def check_88088082a1b0_11 : Rule :=
  ⟨"公园建设", .duty, "应用绿色照明、清洁能源、雨水收集、中水利用、园林垃圾资源化利用等环保节能技术和新产品"⟩
theorem rule_88088082a1b0_11 (e : Evidence) :
    (review check_88088082a1b0_11 e = present check_88088082a1b0_11.mode ↔ eligible check_88088082a1b0_11 e ∧
      e.confirms check_88088082a1b0_11.conduct = .yes ∧ e.refutes check_88088082a1b0_11.conduct = .no) ∧
    (review check_88088082a1b0_11 e = absent check_88088082a1b0_11.mode ↔ eligible check_88088082a1b0_11 e ∧
      e.confirms check_88088082a1b0_11.conduct = .no ∧ e.refutes check_88088082a1b0_11.conduct = .yes) ∧
    (review check_88088082a1b0_11 e = .conflict ↔ eligible check_88088082a1b0_11 e ∧
      e.confirms check_88088082a1b0_11.conduct = .yes ∧ e.refutes check_88088082a1b0_11.conduct = .yes) :=
  outcomes check_88088082a1b0_11 e
example : tests check_88088082a1b0_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二十一条（节选）　特殊情况需要变更开放时间或者停止开放的，应当提前公告，并在公园主要入口处公示。
应为事项正反记录核对
-/
def check_88088082a1b0_21 : Rule :=
  ⟨"特殊情况需要变更开放时间或者停止开放的，", .duty, "提前公告，并在公园主要入口处公示"⟩
theorem rule_88088082a1b0_21 (e : Evidence) :
    (review check_88088082a1b0_21 e = present check_88088082a1b0_21.mode ↔ eligible check_88088082a1b0_21 e ∧
      e.confirms check_88088082a1b0_21.conduct = .yes ∧ e.refutes check_88088082a1b0_21.conduct = .no) ∧
    (review check_88088082a1b0_21 e = absent check_88088082a1b0_21.mode ↔ eligible check_88088082a1b0_21 e ∧
      e.confirms check_88088082a1b0_21.conduct = .no ∧ e.refutes check_88088082a1b0_21.conduct = .yes) ∧
    (review check_88088082a1b0_21 e = .conflict ↔ eligible check_88088082a1b0_21 e ∧
      e.confirms check_88088082a1b0_21.conduct = .yes ∧ e.refutes check_88088082a1b0_21.conduct = .yes) :=
  outcomes check_88088082a1b0_21 e
example : tests check_88088082a1b0_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第十五条（节选）　产生煤矸石的单位委托他人运输、利用、处置煤矸石的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求。
应为事项正反记录核对
-/
def check_4ebd1e790f6a_15 : Rule :=
  ⟨"产生煤矸石的单位委托他人运输、利用、处置煤矸石的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求"⟩
theorem rule_4ebd1e790f6a_15 (e : Evidence) :
    (review check_4ebd1e790f6a_15 e = present check_4ebd1e790f6a_15.mode ↔ eligible check_4ebd1e790f6a_15 e ∧
      e.confirms check_4ebd1e790f6a_15.conduct = .yes ∧ e.refutes check_4ebd1e790f6a_15.conduct = .no) ∧
    (review check_4ebd1e790f6a_15 e = absent check_4ebd1e790f6a_15.mode ↔ eligible check_4ebd1e790f6a_15 e ∧
      e.confirms check_4ebd1e790f6a_15.conduct = .no ∧ e.refutes check_4ebd1e790f6a_15.conduct = .yes) ∧
    (review check_4ebd1e790f6a_15 e = .conflict ↔ eligible check_4ebd1e790f6a_15 e ∧
      e.confirms check_4ebd1e790f6a_15.conduct = .yes ∧ e.refutes check_4ebd1e790f6a_15.conduct = .yes) :=
  outcomes check_4ebd1e790f6a_15 e
example : tests check_4ebd1e790f6a_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
