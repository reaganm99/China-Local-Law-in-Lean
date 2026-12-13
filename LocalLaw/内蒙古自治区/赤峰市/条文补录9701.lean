import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_68191288a642_56 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_68191288a642_56 (e : Evidence) :
    (review check_68191288a642_56 e = present check_68191288a642_56.mode ↔ eligible check_68191288a642_56 e ∧
      e.confirms check_68191288a642_56.conduct = .yes ∧ e.refutes check_68191288a642_56.conduct = .no) ∧
    (review check_68191288a642_56 e = absent check_68191288a642_56.mode ↔ eligible check_68191288a642_56 e ∧
      e.confirms check_68191288a642_56.conduct = .no ∧ e.refutes check_68191288a642_56.conduct = .yes) ∧
    (review check_68191288a642_56 e = .conflict ↔ eligible check_68191288a642_56 e ∧
      e.confirms check_68191288a642_56.conduct = .yes ∧ e.refutes check_68191288a642_56.conduct = .yes) :=
  outcomes check_68191288a642_56 e
example : tests check_68191288a642_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十三条（节选）　市、旗县区人民政府有关部门应当建立高效、便利、有序的市场主体退出机制，强化市场主体破产、变更、注销登记的有机衔接，提供相关法律咨询服务，畅通退出渠道，降低退出成本。
应为事项正反记录核对
-/
def check_f5e52353b555_13 : Rule :=
  ⟨"市、旗县区人民政府有关部门", .duty, "建立高效、便利、有序的市场主体退出机制，强化市场主体破产、变更、注销登记的有机衔接，提供相关法律咨询服务，畅通退出渠道，降低退出成本"⟩
theorem rule_f5e52353b555_13 (e : Evidence) :
    (review check_f5e52353b555_13 e = present check_f5e52353b555_13.mode ↔ eligible check_f5e52353b555_13 e ∧
      e.confirms check_f5e52353b555_13.conduct = .yes ∧ e.refutes check_f5e52353b555_13.conduct = .no) ∧
    (review check_f5e52353b555_13 e = absent check_f5e52353b555_13.mode ↔ eligible check_f5e52353b555_13 e ∧
      e.confirms check_f5e52353b555_13.conduct = .no ∧ e.refutes check_f5e52353b555_13.conduct = .yes) ∧
    (review check_f5e52353b555_13 e = .conflict ↔ eligible check_f5e52353b555_13 e ∧
      e.confirms check_f5e52353b555_13.conduct = .yes ∧ e.refutes check_f5e52353b555_13.conduct = .yes) :=
  outcomes check_f5e52353b555_13 e
example : tests check_f5e52353b555_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十八条（节选）　供热期内，供热企业应当保证符合国家建筑节能标准的民用建筑室内温度达到18℃以上。
应为事项正反记录核对
-/
def check_8cfeb20a30c7_18 : Rule :=
  ⟨"供热期内，供热企业", .duty, "保证符合国家建筑节能标准的民用建筑室内温度达到18℃以上"⟩
theorem rule_8cfeb20a30c7_18 (e : Evidence) :
    (review check_8cfeb20a30c7_18 e = present check_8cfeb20a30c7_18.mode ↔ eligible check_8cfeb20a30c7_18 e ∧
      e.confirms check_8cfeb20a30c7_18.conduct = .yes ∧ e.refutes check_8cfeb20a30c7_18.conduct = .no) ∧
    (review check_8cfeb20a30c7_18 e = absent check_8cfeb20a30c7_18.mode ↔ eligible check_8cfeb20a30c7_18 e ∧
      e.confirms check_8cfeb20a30c7_18.conduct = .no ∧ e.refutes check_8cfeb20a30c7_18.conduct = .yes) ∧
    (review check_8cfeb20a30c7_18 e = .conflict ↔ eligible check_8cfeb20a30c7_18 e ∧
      e.confirms check_8cfeb20a30c7_18.conduct = .yes ∧ e.refutes check_8cfeb20a30c7_18.conduct = .yes) :=
  outcomes check_8cfeb20a30c7_18 e
example : tests check_8cfeb20a30c7_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十二条（节选）　调整居民供热价格，价格主管部门应当通过举行听证会和向社会公示等方式听取意见。
应为事项正反记录核对
-/
def check_8cfeb20a30c7_22 : Rule :=
  ⟨"调整居民供热价格，价格主管部门", .duty, "通过举行听证会和向社会公示等方式听取意见"⟩
theorem rule_8cfeb20a30c7_22 (e : Evidence) :
    (review check_8cfeb20a30c7_22 e = present check_8cfeb20a30c7_22.mode ↔ eligible check_8cfeb20a30c7_22 e ∧
      e.confirms check_8cfeb20a30c7_22.conduct = .yes ∧ e.refutes check_8cfeb20a30c7_22.conduct = .no) ∧
    (review check_8cfeb20a30c7_22 e = absent check_8cfeb20a30c7_22.mode ↔ eligible check_8cfeb20a30c7_22 e ∧
      e.confirms check_8cfeb20a30c7_22.conduct = .no ∧ e.refutes check_8cfeb20a30c7_22.conduct = .yes) ∧
    (review check_8cfeb20a30c7_22 e = .conflict ↔ eligible check_8cfeb20a30c7_22 e ∧
      e.confirms check_8cfeb20a30c7_22.conduct = .yes ∧ e.refutes check_8cfeb20a30c7_22.conduct = .yes) :=
  outcomes check_8cfeb20a30c7_22 e
example : tests check_8cfeb20a30c7_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第四十条（节选）　市、旗县区精神文明建设委员会工作机构和人民政府，应当不定期组织行政执法部门开展联合执法，建立常态执法模式，提高执法效能。
应为事项正反记录核对
-/
def check_ca1911cce052_40 : Rule :=
  ⟨"市、旗县区精神文明建设委员会工作机构和人民政府，", .duty, "不定期组织行政执法部门开展联合执法，建立常态执法模式，提高执法效能"⟩
theorem rule_ca1911cce052_40 (e : Evidence) :
    (review check_ca1911cce052_40 e = present check_ca1911cce052_40.mode ↔ eligible check_ca1911cce052_40 e ∧
      e.confirms check_ca1911cce052_40.conduct = .yes ∧ e.refutes check_ca1911cce052_40.conduct = .no) ∧
    (review check_ca1911cce052_40 e = absent check_ca1911cce052_40.mode ↔ eligible check_ca1911cce052_40 e ∧
      e.confirms check_ca1911cce052_40.conduct = .no ∧ e.refutes check_ca1911cce052_40.conduct = .yes) ∧
    (review check_ca1911cce052_40 e = .conflict ↔ eligible check_ca1911cce052_40 e ∧
      e.confirms check_ca1911cce052_40.conduct = .yes ∧ e.refutes check_ca1911cce052_40.conduct = .yes) :=
  outcomes check_ca1911cce052_40 e
example : tests check_ca1911cce052_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第二十二条（节选）　各级人民政府未严格执行本条例规定，禁牧休牧和草畜平衡工作不力，对主要责任人员应当由有关部门依法问责。
应为事项正反记录核对
-/
def check_eb9d6bd10dd5_22 : Rule :=
  ⟨"各级人民政府未严格执行本条例规定，禁牧休牧和草畜平衡工作不力，对主要责任人员", .duty, "由有关部门依法问责"⟩
theorem rule_eb9d6bd10dd5_22 (e : Evidence) :
    (review check_eb9d6bd10dd5_22 e = present check_eb9d6bd10dd5_22.mode ↔ eligible check_eb9d6bd10dd5_22 e ∧
      e.confirms check_eb9d6bd10dd5_22.conduct = .yes ∧ e.refutes check_eb9d6bd10dd5_22.conduct = .no) ∧
    (review check_eb9d6bd10dd5_22 e = absent check_eb9d6bd10dd5_22.mode ↔ eligible check_eb9d6bd10dd5_22 e ∧
      e.confirms check_eb9d6bd10dd5_22.conduct = .no ∧ e.refutes check_eb9d6bd10dd5_22.conduct = .yes) ∧
    (review check_eb9d6bd10dd5_22 e = .conflict ↔ eligible check_eb9d6bd10dd5_22 e ∧
      e.confirms check_eb9d6bd10dd5_22.conduct = .yes ∧ e.refutes check_eb9d6bd10dd5_22.conduct = .yes) :=
  outcomes check_eb9d6bd10dd5_22 e
example : tests check_eb9d6bd10dd5_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
