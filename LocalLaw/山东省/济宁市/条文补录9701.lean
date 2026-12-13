import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十一条（节选）　市场主体应当遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序。
应为事项正反记录核对
-/
def check_51c0390a6eaf_11 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序"⟩
theorem rule_51c0390a6eaf_11 (e : Evidence) :
    (review check_51c0390a6eaf_11 e = present check_51c0390a6eaf_11.mode ↔ eligible check_51c0390a6eaf_11 e ∧
      e.confirms check_51c0390a6eaf_11.conduct = .yes ∧ e.refutes check_51c0390a6eaf_11.conduct = .no) ∧
    (review check_51c0390a6eaf_11 e = absent check_51c0390a6eaf_11.mode ↔ eligible check_51c0390a6eaf_11 e ∧
      e.confirms check_51c0390a6eaf_11.conduct = .no ∧ e.refutes check_51c0390a6eaf_11.conduct = .yes) ∧
    (review check_51c0390a6eaf_11 e = .conflict ↔ eligible check_51c0390a6eaf_11 e ∧
      e.confirms check_51c0390a6eaf_11.conduct = .yes ∧ e.refutes check_51c0390a6eaf_11.conduct = .yes) :=
  outcomes check_51c0390a6eaf_11 e
example : tests check_51c0390a6eaf_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十六条（节选）　供水、供电、供气、供热、通信等公用企业应当推行业务网上办理，在一体化在线政务服务平台开设服务专窗，简化报装手续，优化办理流程，降低报装成本。
应为事项正反记录核对
-/
def check_51c0390a6eaf_16 : Rule :=
  ⟨"供水、供电、供气、供热、通信等公用企业", .duty, "推行业务网上办理，在一体化在线政务服务平台开设服务专窗，简化报装手续，优化办理流程，降低报装成本"⟩
theorem rule_51c0390a6eaf_16 (e : Evidence) :
    (review check_51c0390a6eaf_16 e = present check_51c0390a6eaf_16.mode ↔ eligible check_51c0390a6eaf_16 e ∧
      e.confirms check_51c0390a6eaf_16.conduct = .yes ∧ e.refutes check_51c0390a6eaf_16.conduct = .no) ∧
    (review check_51c0390a6eaf_16 e = absent check_51c0390a6eaf_16.mode ↔ eligible check_51c0390a6eaf_16 e ∧
      e.confirms check_51c0390a6eaf_16.conduct = .no ∧ e.refutes check_51c0390a6eaf_16.conduct = .yes) ∧
    (review check_51c0390a6eaf_16 e = .conflict ↔ eligible check_51c0390a6eaf_16 e ∧
      e.confirms check_51c0390a6eaf_16.conduct = .yes ∧ e.refutes check_51c0390a6eaf_16.conduct = .yes) :=
  outcomes check_51c0390a6eaf_16 e
example : tests check_51c0390a6eaf_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三十五条（节选）　社会犬只救助机构不得从事犬只经营活动。
禁止事项正反记录核对
-/
def check_1d38b14489e8_35 : Rule :=
  ⟨"社会犬只救助机构", .ban, "从事犬只经营活动"⟩
theorem rule_1d38b14489e8_35 (e : Evidence) :
    (review check_1d38b14489e8_35 e = present check_1d38b14489e8_35.mode ↔ eligible check_1d38b14489e8_35 e ∧
      e.confirms check_1d38b14489e8_35.conduct = .yes ∧ e.refutes check_1d38b14489e8_35.conduct = .no) ∧
    (review check_1d38b14489e8_35 e = absent check_1d38b14489e8_35.mode ↔ eligible check_1d38b14489e8_35 e ∧
      e.confirms check_1d38b14489e8_35.conduct = .no ∧ e.refutes check_1d38b14489e8_35.conduct = .yes) ∧
    (review check_1d38b14489e8_35 e = .conflict ↔ eligible check_1d38b14489e8_35 e ∧
      e.confirms check_1d38b14489e8_35.conduct = .yes ∧ e.refutes check_1d38b14489e8_35.conduct = .yes) :=
  outcomes check_1d38b14489e8_35 e
example : tests check_1d38b14489e8_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十八条（节选）　村庄规划和建设应当突出孔孟之乡、运河之都等地域和人文特色，注重保护传统村落、古建筑、古树名木、历史文化名镇名村，延续乡村历史文脉。
应为事项正反记录核对
-/
def check_83908b107ac3_38 : Rule :=
  ⟨"村庄规划和建设", .duty, "突出孔孟之乡、运河之都等地域和人文特色，注重保护传统村落、古建筑、古树名木、历史文化名镇名村，延续乡村历史文脉"⟩
theorem rule_83908b107ac3_38 (e : Evidence) :
    (review check_83908b107ac3_38 e = present check_83908b107ac3_38.mode ↔ eligible check_83908b107ac3_38 e ∧
      e.confirms check_83908b107ac3_38.conduct = .yes ∧ e.refutes check_83908b107ac3_38.conduct = .no) ∧
    (review check_83908b107ac3_38 e = absent check_83908b107ac3_38.mode ↔ eligible check_83908b107ac3_38 e ∧
      e.confirms check_83908b107ac3_38.conduct = .no ∧ e.refutes check_83908b107ac3_38.conduct = .yes) ∧
    (review check_83908b107ac3_38 e = .conflict ↔ eligible check_83908b107ac3_38 e ∧
      e.confirms check_83908b107ac3_38.conduct = .yes ∧ e.refutes check_83908b107ac3_38.conduct = .yes) :=
  outcomes check_83908b107ac3_38 e
example : tests check_83908b107ac3_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十六条（节选）　在大运河沿线可能存在地下文物的区域，市、县人民政府进行土地出让或者划拨前，应当报请省人民政府文物主管部门组织考古调查、勘探。
应为事项正反记录核对
-/
def check_1f90e138c4ab_16 : Rule :=
  ⟨"在大运河沿线可能存在地下文物的区域，市、县人民政府进行土地出让或者划拨前，", .duty, "报请省人民政府文物主管部门组织考古调查、勘探"⟩
theorem rule_1f90e138c4ab_16 (e : Evidence) :
    (review check_1f90e138c4ab_16 e = present check_1f90e138c4ab_16.mode ↔ eligible check_1f90e138c4ab_16 e ∧
      e.confirms check_1f90e138c4ab_16.conduct = .yes ∧ e.refutes check_1f90e138c4ab_16.conduct = .no) ∧
    (review check_1f90e138c4ab_16 e = absent check_1f90e138c4ab_16.mode ↔ eligible check_1f90e138c4ab_16 e ∧
      e.confirms check_1f90e138c4ab_16.conduct = .no ∧ e.refutes check_1f90e138c4ab_16.conduct = .yes) ∧
    (review check_1f90e138c4ab_16 e = .conflict ↔ eligible check_1f90e138c4ab_16 e ∧
      e.confirms check_1f90e138c4ab_16.conduct = .yes ∧ e.refutes check_1f90e138c4ab_16.conduct = .yes) :=
  outcomes check_1f90e138c4ab_16 e
example : tests check_1f90e138c4ab_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十二条（节选）　电梯经安全评估后，使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
应为事项正反记录核对
-/
def check_a42c22527636_22 : Rule :=
  ⟨"电梯经安全评估后，使用单位", .duty, "将评估结论张贴在电梯轿厢内或者出入口处的显著位置"⟩
theorem rule_a42c22527636_22 (e : Evidence) :
    (review check_a42c22527636_22 e = present check_a42c22527636_22.mode ↔ eligible check_a42c22527636_22 e ∧
      e.confirms check_a42c22527636_22.conduct = .yes ∧ e.refutes check_a42c22527636_22.conduct = .no) ∧
    (review check_a42c22527636_22 e = absent check_a42c22527636_22.mode ↔ eligible check_a42c22527636_22 e ∧
      e.confirms check_a42c22527636_22.conduct = .no ∧ e.refutes check_a42c22527636_22.conduct = .yes) ∧
    (review check_a42c22527636_22 e = .conflict ↔ eligible check_a42c22527636_22 e ∧
      e.confirms check_a42c22527636_22.conduct = .yes ∧ e.refutes check_a42c22527636_22.conduct = .yes) :=
  outcomes check_a42c22527636_22 e
example : tests check_a42c22527636_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十条（节选）　市、鱼台县人民政府应当培育壮大鱼台大米产业，支持鱼台大米产业整合集聚优化，延长产业链，推进鱼台大米生产标准化、规模化、集约化发展。
应为事项正反记录核对
-/
def check_5592ea641fa4_10 : Rule :=
  ⟨"市、鱼台县人民政府", .duty, "培育壮大鱼台大米产业，支持鱼台大米产业整合集聚优化，延长产业链，推进鱼台大米生产标准化、规模化、集约化发展"⟩
theorem rule_5592ea641fa4_10 (e : Evidence) :
    (review check_5592ea641fa4_10 e = present check_5592ea641fa4_10.mode ↔ eligible check_5592ea641fa4_10 e ∧
      e.confirms check_5592ea641fa4_10.conduct = .yes ∧ e.refutes check_5592ea641fa4_10.conduct = .no) ∧
    (review check_5592ea641fa4_10 e = absent check_5592ea641fa4_10.mode ↔ eligible check_5592ea641fa4_10 e ∧
      e.confirms check_5592ea641fa4_10.conduct = .no ∧ e.refutes check_5592ea641fa4_10.conduct = .yes) ∧
    (review check_5592ea641fa4_10 e = .conflict ↔ eligible check_5592ea641fa4_10 e ∧
      e.confirms check_5592ea641fa4_10.conduct = .yes ∧ e.refutes check_5592ea641fa4_10.conduct = .yes) :=
  outcomes check_5592ea641fa4_10 e
example : tests check_5592ea641fa4_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
