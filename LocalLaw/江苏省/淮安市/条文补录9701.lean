import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第四十四条（节选）　开展国家和省城市主题创建活动应当服务优化营商环境工作，让市场主体在创建活动中获得更多的发展机会。
应为事项正反记录核对
-/
def check_86e46b5115c1_44 : Rule :=
  ⟨"开展国家和省城市主题创建活动", .duty, "服务优化营商环境工作，让市场主体在创建活动中获得更多的发展机会"⟩
theorem rule_86e46b5115c1_44 (e : Evidence) :
    (review check_86e46b5115c1_44 e = present check_86e46b5115c1_44.mode ↔ eligible check_86e46b5115c1_44 e ∧
      e.confirms check_86e46b5115c1_44.conduct = .yes ∧ e.refutes check_86e46b5115c1_44.conduct = .no) ∧
    (review check_86e46b5115c1_44 e = absent check_86e46b5115c1_44.mode ↔ eligible check_86e46b5115c1_44 e ∧
      e.confirms check_86e46b5115c1_44.conduct = .no ∧ e.refutes check_86e46b5115c1_44.conduct = .yes) ∧
    (review check_86e46b5115c1_44 e = .conflict ↔ eligible check_86e46b5115c1_44 e ∧
      e.confirms check_86e46b5115c1_44.conduct = .yes ∧ e.refutes check_86e46b5115c1_44.conduct = .yes) :=
  outcomes check_86e46b5115c1_44 e
example : tests check_86e46b5115c1_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第四十三条（节选）　物业服务企业承接物业前，建设单位与物业服务企业应当共同对物业共用部分、共用设施设备进行承接查验。
应为事项正反记录核对
-/
def check_103ab5ba880e_43 : Rule :=
  ⟨"物业服务企业承接物业前，建设单位与物业服务企业", .duty, "共同对物业共用部分、共用设施设备进行承接查验"⟩
theorem rule_103ab5ba880e_43 (e : Evidence) :
    (review check_103ab5ba880e_43 e = present check_103ab5ba880e_43.mode ↔ eligible check_103ab5ba880e_43 e ∧
      e.confirms check_103ab5ba880e_43.conduct = .yes ∧ e.refutes check_103ab5ba880e_43.conduct = .no) ∧
    (review check_103ab5ba880e_43 e = absent check_103ab5ba880e_43.mode ↔ eligible check_103ab5ba880e_43 e ∧
      e.confirms check_103ab5ba880e_43.conduct = .no ∧ e.refutes check_103ab5ba880e_43.conduct = .yes) ∧
    (review check_103ab5ba880e_43 e = .conflict ↔ eligible check_103ab5ba880e_43 e ∧
      e.confirms check_103ab5ba880e_43.conduct = .yes ∧ e.refutes check_103ab5ba880e_43.conduct = .yes) :=
  outcomes check_103ab5ba880e_43 e
example : tests check_103ab5ba880e_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五十条（节选）　建设单位与物业买受人签订的商品房买卖合同应当包含前期物业服务合同约定的内容，或者另行签订前期物业服务委托协议，对前期物业服务的内容予以约定。
应为事项正反记录核对
-/
def check_103ab5ba880e_50 : Rule :=
  ⟨"建设单位与物业买受人签订的商品房买卖合同", .duty, "包含前期物业服务合同约定的内容，或者另行签订前期物业服务委托协议，对前期物业服务的内容予以约定"⟩
theorem rule_103ab5ba880e_50 (e : Evidence) :
    (review check_103ab5ba880e_50 e = present check_103ab5ba880e_50.mode ↔ eligible check_103ab5ba880e_50 e ∧
      e.confirms check_103ab5ba880e_50.conduct = .yes ∧ e.refutes check_103ab5ba880e_50.conduct = .no) ∧
    (review check_103ab5ba880e_50 e = absent check_103ab5ba880e_50.mode ↔ eligible check_103ab5ba880e_50 e ∧
      e.confirms check_103ab5ba880e_50.conduct = .no ∧ e.refutes check_103ab5ba880e_50.conduct = .yes) ∧
    (review check_103ab5ba880e_50 e = .conflict ↔ eligible check_103ab5ba880e_50 e ∧
      e.confirms check_103ab5ba880e_50.conduct = .yes ∧ e.refutes check_103ab5ba880e_50.conduct = .yes) :=
  outcomes check_103ab5ba880e_50 e
example : tests check_103ab5ba880e_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第九条（节选）　接受委托负责电梯安装、改造、修理的施工单位不得将其承揽的业务分包、转包。
禁止事项正反记录核对
-/
def check_ff2e9311b668_9 : Rule :=
  ⟨"接受委托负责电梯安装、改造、修理的施工单位", .ban, "将其承揽的业务分包、转包"⟩
theorem rule_ff2e9311b668_9 (e : Evidence) :
    (review check_ff2e9311b668_9 e = present check_ff2e9311b668_9.mode ↔ eligible check_ff2e9311b668_9 e ∧
      e.confirms check_ff2e9311b668_9.conduct = .yes ∧ e.refutes check_ff2e9311b668_9.conduct = .no) ∧
    (review check_ff2e9311b668_9 e = absent check_ff2e9311b668_9.mode ↔ eligible check_ff2e9311b668_9 e ∧
      e.confirms check_ff2e9311b668_9.conduct = .no ∧ e.refutes check_ff2e9311b668_9.conduct = .yes) ∧
    (review check_ff2e9311b668_9 e = .conflict ↔ eligible check_ff2e9311b668_9 e ∧
      e.confirms check_ff2e9311b668_9.conduct = .yes ∧ e.refutes check_ff2e9311b668_9.conduct = .yes) :=
  outcomes check_ff2e9311b668_9 e
example : tests check_ff2e9311b668_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
