import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十一条（节选）　城乡建筑风貌专项规划应当深化城乡建筑风貌特色设计，对城乡空间以及特定要素进行引导和管控。
应为事项正反记录核对
-/
def check_bad13381ab3a_11 : Rule :=
  ⟨"城乡建筑风貌专项规划", .duty, "深化城乡建筑风貌特色设计，对城乡空间以及特定要素进行引导和管控"⟩
theorem rule_bad13381ab3a_11 (e : Evidence) :
    (review check_bad13381ab3a_11 e = present check_bad13381ab3a_11.mode ↔ eligible check_bad13381ab3a_11 e ∧
      e.confirms check_bad13381ab3a_11.conduct = .yes ∧ e.refutes check_bad13381ab3a_11.conduct = .no) ∧
    (review check_bad13381ab3a_11 e = absent check_bad13381ab3a_11.mode ↔ eligible check_bad13381ab3a_11 e ∧
      e.confirms check_bad13381ab3a_11.conduct = .no ∧ e.refutes check_bad13381ab3a_11.conduct = .yes) ∧
    (review check_bad13381ab3a_11 e = .conflict ↔ eligible check_bad13381ab3a_11 e ∧
      e.confirms check_bad13381ab3a_11.conduct = .yes ∧ e.refutes check_bad13381ab3a_11.conduct = .yes) :=
  outcomes check_bad13381ab3a_11 e
example : tests check_bad13381ab3a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第九条（节选）　市、区县人民政府应当在绿地区域设置显著标识予以公示。
应为事项正反记录核对
-/
def check_2a96f01a021d_9 : Rule :=
  ⟨"市、区县人民政府", .duty, "在绿地区域设置显著标识予以公示"⟩
theorem rule_2a96f01a021d_9 (e : Evidence) :
    (review check_2a96f01a021d_9 e = present check_2a96f01a021d_9.mode ↔ eligible check_2a96f01a021d_9 e ∧
      e.confirms check_2a96f01a021d_9.conduct = .yes ∧ e.refutes check_2a96f01a021d_9.conduct = .no) ∧
    (review check_2a96f01a021d_9 e = absent check_2a96f01a021d_9.mode ↔ eligible check_2a96f01a021d_9 e ∧
      e.confirms check_2a96f01a021d_9.conduct = .no ∧ e.refutes check_2a96f01a021d_9.conduct = .yes) ∧
    (review check_2a96f01a021d_9 e = .conflict ↔ eligible check_2a96f01a021d_9 e ∧
      e.confirms check_2a96f01a021d_9.conduct = .yes ∧ e.refutes check_2a96f01a021d_9.conduct = .yes) :=
  outcomes check_2a96f01a021d_9 e
example : tests check_2a96f01a021d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第八条（节选）　编制户外广告和招牌设置专项规划应当依据国土空间总体规划，结合本市旅游特色，符合城市容貌标准，与区域人文环境相协调。
应为事项正反记录核对
-/
def check_e14654e20914_8 : Rule :=
  ⟨"编制户外广告和招牌设置专项规划", .duty, "依据国土空间总体规划，结合本市旅游特色，符合城市容貌标准，与区域人文环境相协调"⟩
theorem rule_e14654e20914_8 (e : Evidence) :
    (review check_e14654e20914_8 e = present check_e14654e20914_8.mode ↔ eligible check_e14654e20914_8 e ∧
      e.confirms check_e14654e20914_8.conduct = .yes ∧ e.refutes check_e14654e20914_8.conduct = .no) ∧
    (review check_e14654e20914_8 e = absent check_e14654e20914_8.mode ↔ eligible check_e14654e20914_8 e ∧
      e.confirms check_e14654e20914_8.conduct = .no ∧ e.refutes check_e14654e20914_8.conduct = .yes) ∧
    (review check_e14654e20914_8 e = .conflict ↔ eligible check_e14654e20914_8 e ∧
      e.confirms check_e14654e20914_8.conduct = .yes ∧ e.refutes check_e14654e20914_8.conduct = .yes) :=
  outcomes check_e14654e20914_8 e
example : tests check_e14654e20914_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际积极参与文明行为促进工作。
应为事项正反记录核对
-/
def check_6ec67b33b8f9_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，", .duty, "结合自身实际积极参与文明行为促进工作"⟩
theorem rule_6ec67b33b8f9_6 (e : Evidence) :
    (review check_6ec67b33b8f9_6 e = present check_6ec67b33b8f9_6.mode ↔ eligible check_6ec67b33b8f9_6 e ∧
      e.confirms check_6ec67b33b8f9_6.conduct = .yes ∧ e.refutes check_6ec67b33b8f9_6.conduct = .no) ∧
    (review check_6ec67b33b8f9_6 e = absent check_6ec67b33b8f9_6.mode ↔ eligible check_6ec67b33b8f9_6 e ∧
      e.confirms check_6ec67b33b8f9_6.conduct = .no ∧ e.refutes check_6ec67b33b8f9_6.conduct = .yes) ∧
    (review check_6ec67b33b8f9_6 e = .conflict ↔ eligible check_6ec67b33b8f9_6 e ∧
      e.confirms check_6ec67b33b8f9_6.conduct = .yes ∧ e.refutes check_6ec67b33b8f9_6.conduct = .yes) :=
  outcomes check_6ec67b33b8f9_6 e
example : tests check_6ec67b33b8f9_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
