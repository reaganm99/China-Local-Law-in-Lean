import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十一条（节选）　取用地下水的单位和个人，应当厉行节约用水，使用先进节水技术、工艺和设备，采取循环用水、综合利用以及废水处理回用等措施，减少地下水使用，降低地下水消耗。
应为事项正反记录核对
-/
def check_c03a27a1bde6_21 : Rule :=
  ⟨"取用地下水的单位和个人，", .duty, "厉行节约用水，使用先进节水技术、工艺和设备，采取循环用水、综合利用以及废水处理回用等措施，减少地下水使用，降低地下水消耗"⟩
theorem rule_c03a27a1bde6_21 (e : Evidence) :
    (review check_c03a27a1bde6_21 e = present check_c03a27a1bde6_21.mode ↔ eligible check_c03a27a1bde6_21 e ∧
      e.confirms check_c03a27a1bde6_21.conduct = .yes ∧ e.refutes check_c03a27a1bde6_21.conduct = .no) ∧
    (review check_c03a27a1bde6_21 e = absent check_c03a27a1bde6_21.mode ↔ eligible check_c03a27a1bde6_21 e ∧
      e.confirms check_c03a27a1bde6_21.conduct = .no ∧ e.refutes check_c03a27a1bde6_21.conduct = .yes) ∧
    (review check_c03a27a1bde6_21 e = .conflict ↔ eligible check_c03a27a1bde6_21 e ∧
      e.confirms check_c03a27a1bde6_21.conduct = .yes ∧ e.refutes check_c03a27a1bde6_21.conduct = .yes) :=
  outcomes check_c03a27a1bde6_21 e
example : tests check_c03a27a1bde6_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十条（节选）　建设单位编制或者组织编制建设项目申请报告、项目建议书、可行性研究报告、方案设计、初步设计以及施工图设计时，应当按照海绵城市专项规划要求和有关规范、标准，明确工程措施、工程造价等内容，落实海绵城市建设管控指标。
应为事项正反记录核对
-/
def check_a9f786702985_10 : Rule :=
  ⟨"建设单位编制或者组织编制建设项目申请报告、项目建议书、可行性研究报告、方案设计、初步设计以及施工图设计时，", .duty, "按照海绵城市专项规划要求和有关规范、标准，明确工程措施、工程造价等内容，落实海绵城市建设管控指标"⟩
theorem rule_a9f786702985_10 (e : Evidence) :
    (review check_a9f786702985_10 e = present check_a9f786702985_10.mode ↔ eligible check_a9f786702985_10 e ∧
      e.confirms check_a9f786702985_10.conduct = .yes ∧ e.refutes check_a9f786702985_10.conduct = .no) ∧
    (review check_a9f786702985_10 e = absent check_a9f786702985_10.mode ↔ eligible check_a9f786702985_10 e ∧
      e.confirms check_a9f786702985_10.conduct = .no ∧ e.refutes check_a9f786702985_10.conduct = .yes) ∧
    (review check_a9f786702985_10 e = .conflict ↔ eligible check_a9f786702985_10 e ∧
      e.confirms check_a9f786702985_10.conduct = .yes ∧ e.refutes check_a9f786702985_10.conduct = .yes) :=
  outcomes check_a9f786702985_10 e
example : tests check_a9f786702985_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第七条（节选）　实施现场检查的部门及其工作人员应当为被检查者保守商业秘密。
应为事项正反记录核对
-/
def check_30e576357e9a_7 : Rule :=
  ⟨"实施现场检查的部门及其工作人员", .duty, "为被检查者保守商业秘密"⟩
theorem rule_30e576357e9a_7 (e : Evidence) :
    (review check_30e576357e9a_7 e = present check_30e576357e9a_7.mode ↔ eligible check_30e576357e9a_7 e ∧
      e.confirms check_30e576357e9a_7.conduct = .yes ∧ e.refutes check_30e576357e9a_7.conduct = .no) ∧
    (review check_30e576357e9a_7 e = absent check_30e576357e9a_7.mode ↔ eligible check_30e576357e9a_7 e ∧
      e.confirms check_30e576357e9a_7.conduct = .no ∧ e.refutes check_30e576357e9a_7.conduct = .yes) ∧
    (review check_30e576357e9a_7 e = .conflict ↔ eligible check_30e576357e9a_7 e ∧
      e.confirms check_30e576357e9a_7.conduct = .yes ∧ e.refutes check_30e576357e9a_7.conduct = .yes) :=
  outcomes check_30e576357e9a_7 e
example : tests check_30e576357e9a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十四条（节选）　发展改革、住房和城乡建设、自然资源和规划、城市管理、水利、交通运输等负有生态环境监督管理职责的部门，应当在各自职责范围内开展生态环境宣传教育和技术培训活动。
应为事项正反记录核对
-/
def check_64c2593cbcf4_14 : Rule :=
  ⟨"发展改革、住房和城乡建设、自然资源和规划、城市管理、水利、交通运输等负有生态环境监督管理职责的部门，", .duty, "在各自职责范围内开展生态环境宣传教育和技术培训活动"⟩
theorem rule_64c2593cbcf4_14 (e : Evidence) :
    (review check_64c2593cbcf4_14 e = present check_64c2593cbcf4_14.mode ↔ eligible check_64c2593cbcf4_14 e ∧
      e.confirms check_64c2593cbcf4_14.conduct = .yes ∧ e.refutes check_64c2593cbcf4_14.conduct = .no) ∧
    (review check_64c2593cbcf4_14 e = absent check_64c2593cbcf4_14.mode ↔ eligible check_64c2593cbcf4_14 e ∧
      e.confirms check_64c2593cbcf4_14.conduct = .no ∧ e.refutes check_64c2593cbcf4_14.conduct = .yes) ∧
    (review check_64c2593cbcf4_14 e = .conflict ↔ eligible check_64c2593cbcf4_14 e ∧
      e.confirms check_64c2593cbcf4_14.conduct = .yes ∧ e.refutes check_64c2593cbcf4_14.conduct = .yes) :=
  outcomes check_64c2593cbcf4_14 e
example : tests check_64c2593cbcf4_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十五条（节选）　确需取用地下水的，应当按照新增取水量的两倍同步核减其他用水单位的地下水开采量。
应为事项正反记录核对
-/
def check_3c866d3e024b_15 : Rule :=
  ⟨"确需取用地下水的，", .duty, "按照新增取水量的两倍同步核减其他用水单位的地下水开采量"⟩
theorem rule_3c866d3e024b_15 (e : Evidence) :
    (review check_3c866d3e024b_15 e = present check_3c866d3e024b_15.mode ↔ eligible check_3c866d3e024b_15 e ∧
      e.confirms check_3c866d3e024b_15.conduct = .yes ∧ e.refutes check_3c866d3e024b_15.conduct = .no) ∧
    (review check_3c866d3e024b_15 e = absent check_3c866d3e024b_15.mode ↔ eligible check_3c866d3e024b_15 e ∧
      e.confirms check_3c866d3e024b_15.conduct = .no ∧ e.refutes check_3c866d3e024b_15.conduct = .yes) ∧
    (review check_3c866d3e024b_15 e = .conflict ↔ eligible check_3c866d3e024b_15 e ∧
      e.confirms check_3c866d3e024b_15.conduct = .yes ∧ e.refutes check_3c866d3e024b_15.conduct = .yes) :=
  outcomes check_3c866d3e024b_15 e
example : tests check_3c866d3e024b_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
