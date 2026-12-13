import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十七条（节选）　市、县级人民政府及其有关行政主管部门应当控制岩溶洞穴资源的开发利用。
应为事项正反记录核对
-/
def check_1b515a7a18f3_17 : Rule :=
  ⟨"市、县级人民政府及其有关行政主管部门", .duty, "控制岩溶洞穴资源的开发利用"⟩
theorem rule_1b515a7a18f3_17 (e : Evidence) :
    (review check_1b515a7a18f3_17 e = present check_1b515a7a18f3_17.mode ↔ eligible check_1b515a7a18f3_17 e ∧
      e.confirms check_1b515a7a18f3_17.conduct = .yes ∧ e.refutes check_1b515a7a18f3_17.conduct = .no) ∧
    (review check_1b515a7a18f3_17 e = absent check_1b515a7a18f3_17.mode ↔ eligible check_1b515a7a18f3_17 e ∧
      e.confirms check_1b515a7a18f3_17.conduct = .no ∧ e.refutes check_1b515a7a18f3_17.conduct = .yes) ∧
    (review check_1b515a7a18f3_17 e = .conflict ↔ eligible check_1b515a7a18f3_17 e ∧
      e.confirms check_1b515a7a18f3_17.conduct = .yes ∧ e.refutes check_1b515a7a18f3_17.conduct = .yes) :=
  outcomes check_1b515a7a18f3_17 e
example : tests check_1b515a7a18f3_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十三条（节选）　户外广告设置应当符合户外广告设置专项规划和技术规范的要求，与周围景观环境相协调。
应为事项正反记录核对
-/
def check_ce749d8b58c7_23 : Rule :=
  ⟨"户外广告设置", .duty, "符合户外广告设置专项规划和技术规范的要求，与周围景观环境相协调"⟩
theorem rule_ce749d8b58c7_23 (e : Evidence) :
    (review check_ce749d8b58c7_23 e = present check_ce749d8b58c7_23.mode ↔ eligible check_ce749d8b58c7_23 e ∧
      e.confirms check_ce749d8b58c7_23.conduct = .yes ∧ e.refutes check_ce749d8b58c7_23.conduct = .no) ∧
    (review check_ce749d8b58c7_23 e = absent check_ce749d8b58c7_23.mode ↔ eligible check_ce749d8b58c7_23 e ∧
      e.confirms check_ce749d8b58c7_23.conduct = .no ∧ e.refutes check_ce749d8b58c7_23.conduct = .yes) ∧
    (review check_ce749d8b58c7_23 e = .conflict ↔ eligible check_ce749d8b58c7_23 e ∧
      e.confirms check_ce749d8b58c7_23.conduct = .yes ∧ e.refutes check_ce749d8b58c7_23.conduct = .yes) :=
  outcomes check_ce749d8b58c7_23 e
example : tests check_ce749d8b58c7_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第四条（节选）　政务服务部门确实需要暂时保留本部门政务服务场所的，应当经政务服务监督管理部门提出意见报本级人民政府批准，并纳入本级政务服务中心一体化管理。
应为事项正反记录核对
-/
def check_52a04dfa5f88_4 : Rule :=
  ⟨"政务服务部门确实需要暂时保留本部门政务服务场所的，", .duty, "经政务服务监督管理部门提出意见报本级人民政府批准，并纳入本级政务服务中心一体化管理"⟩
theorem rule_52a04dfa5f88_4 (e : Evidence) :
    (review check_52a04dfa5f88_4 e = present check_52a04dfa5f88_4.mode ↔ eligible check_52a04dfa5f88_4 e ∧
      e.confirms check_52a04dfa5f88_4.conduct = .yes ∧ e.refutes check_52a04dfa5f88_4.conduct = .no) ∧
    (review check_52a04dfa5f88_4 e = absent check_52a04dfa5f88_4.mode ↔ eligible check_52a04dfa5f88_4 e ∧
      e.confirms check_52a04dfa5f88_4.conduct = .no ∧ e.refutes check_52a04dfa5f88_4.conduct = .yes) ∧
    (review check_52a04dfa5f88_4 e = .conflict ↔ eligible check_52a04dfa5f88_4 e ∧
      e.confirms check_52a04dfa5f88_4.conduct = .yes ∧ e.refutes check_52a04dfa5f88_4.conduct = .yes) :=
  outcomes check_52a04dfa5f88_4 e
example : tests check_52a04dfa5f88_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第七条（节选）　市人民政府应当推动政务服务领域人工智能建设与应用，依托智能审批系统逐步推行智能问答、智能预填、智能申报、自动审批、智能监督等智能应用，提供申请受理、办理进度查询、结果送达、服务评价等全流程线上服务，实现申请人对全流程线上服务可查询。
应为事项正反记录核对
-/
def check_52a04dfa5f88_7 : Rule :=
  ⟨"市人民政府", .duty, "推动政务服务领域人工智能建设与应用，依托智能审批系统逐步推行智能问答、智能预填、智能申报、自动审批、智能监督等智能应用，提供申请受理、办理进度查询、结果送达、服务评价等全流程线上服务，实现申请人对全流程线上服务可查询"⟩
theorem rule_52a04dfa5f88_7 (e : Evidence) :
    (review check_52a04dfa5f88_7 e = present check_52a04dfa5f88_7.mode ↔ eligible check_52a04dfa5f88_7 e ∧
      e.confirms check_52a04dfa5f88_7.conduct = .yes ∧ e.refutes check_52a04dfa5f88_7.conduct = .no) ∧
    (review check_52a04dfa5f88_7 e = absent check_52a04dfa5f88_7.mode ↔ eligible check_52a04dfa5f88_7 e ∧
      e.confirms check_52a04dfa5f88_7.conduct = .no ∧ e.refutes check_52a04dfa5f88_7.conduct = .yes) ∧
    (review check_52a04dfa5f88_7 e = .conflict ↔ eligible check_52a04dfa5f88_7 e ∧
      e.confirms check_52a04dfa5f88_7.conduct = .yes ∧ e.refutes check_52a04dfa5f88_7.conduct = .yes) :=
  outcomes check_52a04dfa5f88_7 e
example : tests check_52a04dfa5f88_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十二条（节选）　资金拨付逾期的，政务服务部门应当向受惠主体说明逾期原因，定期书面反馈兑现计划，并提供直接负责的主管人员联系方式。
应为事项正反记录核对
-/
def check_52a04dfa5f88_22 : Rule :=
  ⟨"资金拨付逾期的，政务服务部门", .duty, "向受惠主体说明逾期原因，定期书面反馈兑现计划，并提供直接负责的主管人员联系方式"⟩
theorem rule_52a04dfa5f88_22 (e : Evidence) :
    (review check_52a04dfa5f88_22 e = present check_52a04dfa5f88_22.mode ↔ eligible check_52a04dfa5f88_22 e ∧
      e.confirms check_52a04dfa5f88_22.conduct = .yes ∧ e.refutes check_52a04dfa5f88_22.conduct = .no) ∧
    (review check_52a04dfa5f88_22 e = absent check_52a04dfa5f88_22.mode ↔ eligible check_52a04dfa5f88_22 e ∧
      e.confirms check_52a04dfa5f88_22.conduct = .no ∧ e.refutes check_52a04dfa5f88_22.conduct = .yes) ∧
    (review check_52a04dfa5f88_22 e = .conflict ↔ eligible check_52a04dfa5f88_22 e ∧
      e.confirms check_52a04dfa5f88_22.conduct = .yes ∧ e.refutes check_52a04dfa5f88_22.conduct = .yes) :=
  outcomes check_52a04dfa5f88_22 e
example : tests check_52a04dfa5f88_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第十一条（节选）　市人民政府应当依据漓江风景名胜区规划勘定界线，设立标识，明确保护范围。
应为事项正反记录核对
-/
def check_fdd725fcc9f1_11 : Rule :=
  ⟨"市人民政府", .duty, "依据漓江风景名胜区规划勘定界线，设立标识，明确保护范围"⟩
theorem rule_fdd725fcc9f1_11 (e : Evidence) :
    (review check_fdd725fcc9f1_11 e = present check_fdd725fcc9f1_11.mode ↔ eligible check_fdd725fcc9f1_11 e ∧
      e.confirms check_fdd725fcc9f1_11.conduct = .yes ∧ e.refutes check_fdd725fcc9f1_11.conduct = .no) ∧
    (review check_fdd725fcc9f1_11 e = absent check_fdd725fcc9f1_11.mode ↔ eligible check_fdd725fcc9f1_11 e ∧
      e.confirms check_fdd725fcc9f1_11.conduct = .no ∧ e.refutes check_fdd725fcc9f1_11.conduct = .yes) ∧
    (review check_fdd725fcc9f1_11 e = .conflict ↔ eligible check_fdd725fcc9f1_11 e ∧
      e.confirms check_fdd725fcc9f1_11.conduct = .yes ∧ e.refutes check_fdd725fcc9f1_11.conduct = .yes) :=
  outcomes check_fdd725fcc9f1_11 e
example : tests check_fdd725fcc9f1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十二条（节选）　海事管理机构应当对排筏驾驶员免费进行技术指导和安全培训。
应为事项正反记录核对
-/
def check_fdd725fcc9f1_22 : Rule :=
  ⟨"海事管理机构", .duty, "对排筏驾驶员免费进行技术指导和安全培训"⟩
theorem rule_fdd725fcc9f1_22 (e : Evidence) :
    (review check_fdd725fcc9f1_22 e = present check_fdd725fcc9f1_22.mode ↔ eligible check_fdd725fcc9f1_22 e ∧
      e.confirms check_fdd725fcc9f1_22.conduct = .yes ∧ e.refutes check_fdd725fcc9f1_22.conduct = .no) ∧
    (review check_fdd725fcc9f1_22 e = absent check_fdd725fcc9f1_22.mode ↔ eligible check_fdd725fcc9f1_22 e ∧
      e.confirms check_fdd725fcc9f1_22.conduct = .no ∧ e.refutes check_fdd725fcc9f1_22.conduct = .yes) ∧
    (review check_fdd725fcc9f1_22 e = .conflict ↔ eligible check_fdd725fcc9f1_22 e ∧
      e.confirms check_fdd725fcc9f1_22.conduct = .yes ∧ e.refutes check_fdd725fcc9f1_22.conduct = .yes) :=
  outcomes check_fdd725fcc9f1_22 e
example : tests check_fdd725fcc9f1_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
