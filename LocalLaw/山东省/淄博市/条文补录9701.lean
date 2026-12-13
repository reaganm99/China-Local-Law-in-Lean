import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十八条（节选）　被授予专利权的单位，应当依法向专利发明人或者设计人支付相应的奖金和报酬。
应为事项正反记录核对
-/
def check_c70014a067ec_18 : Rule :=
  ⟨"被授予专利权的单位，", .duty, "依法向专利发明人或者设计人支付相应的奖金和报酬"⟩
theorem rule_c70014a067ec_18 (e : Evidence) :
    (review check_c70014a067ec_18 e = present check_c70014a067ec_18.mode ↔ eligible check_c70014a067ec_18 e ∧
      e.confirms check_c70014a067ec_18.conduct = .yes ∧ e.refutes check_c70014a067ec_18.conduct = .no) ∧
    (review check_c70014a067ec_18 e = absent check_c70014a067ec_18.mode ↔ eligible check_c70014a067ec_18 e ∧
      e.confirms check_c70014a067ec_18.conduct = .no ∧ e.refutes check_c70014a067ec_18.conduct = .yes) ∧
    (review check_c70014a067ec_18 e = .conflict ↔ eligible check_c70014a067ec_18 e ∧
      e.confirms check_c70014a067ec_18.conduct = .yes ∧ e.refutes check_c70014a067ec_18.conduct = .yes) :=
  outcomes check_c70014a067ec_18 e
example : tests check_c70014a067ec_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十三条（节选）　确因工作需要进行调整的，应当事先征求企业工会或者上级工会的意见，并征得本人同意。
应为事项正反记录核对
-/
def check_450c1c9ee4cc_43 : Rule :=
  ⟨"确因工作需要进行调整的，", .duty, "事先征求企业工会或者上级工会的意见，并征得本人同意"⟩
theorem rule_450c1c9ee4cc_43 (e : Evidence) :
    (review check_450c1c9ee4cc_43 e = present check_450c1c9ee4cc_43.mode ↔ eligible check_450c1c9ee4cc_43 e ∧
      e.confirms check_450c1c9ee4cc_43.conduct = .yes ∧ e.refutes check_450c1c9ee4cc_43.conduct = .no) ∧
    (review check_450c1c9ee4cc_43 e = absent check_450c1c9ee4cc_43.mode ↔ eligible check_450c1c9ee4cc_43 e ∧
      e.confirms check_450c1c9ee4cc_43.conduct = .no ∧ e.refutes check_450c1c9ee4cc_43.conduct = .yes) ∧
    (review check_450c1c9ee4cc_43 e = .conflict ↔ eligible check_450c1c9ee4cc_43 e ∧
      e.confirms check_450c1c9ee4cc_43.conduct = .yes ∧ e.refutes check_450c1c9ee4cc_43.conduct = .yes) :=
  outcomes check_450c1c9ee4cc_43 e
example : tests check_450c1c9ee4cc_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十八条（节选）　在小型、微型企业比较集中的区域或者行业，区域或者行业工会应当代表职工，就本区域、本行业的最低工资标准、工资调整幅度、劳动定额与计件单价、加班工资分配办法等相关事项进行工资集体协商，签订区域或者行业工资协议。
应为事项正反记录核对
-/
def check_450c1c9ee4cc_48 : Rule :=
  ⟨"在小型、微型企业比较集中的区域或者行业，区域或者行业工会", .duty, "代表职工，就本区域、本行业的最低工资标准、工资调整幅度、劳动定额与计件单价、加班工资分配办法等相关事项进行工资集体协商，签订区域或者行业工资协议"⟩
theorem rule_450c1c9ee4cc_48 (e : Evidence) :
    (review check_450c1c9ee4cc_48 e = present check_450c1c9ee4cc_48.mode ↔ eligible check_450c1c9ee4cc_48 e ∧
      e.confirms check_450c1c9ee4cc_48.conduct = .yes ∧ e.refutes check_450c1c9ee4cc_48.conduct = .no) ∧
    (review check_450c1c9ee4cc_48 e = absent check_450c1c9ee4cc_48.mode ↔ eligible check_450c1c9ee4cc_48 e ∧
      e.confirms check_450c1c9ee4cc_48.conduct = .no ∧ e.refutes check_450c1c9ee4cc_48.conduct = .yes) ∧
    (review check_450c1c9ee4cc_48 e = .conflict ↔ eligible check_450c1c9ee4cc_48 e ∧
      e.confirms check_450c1c9ee4cc_48.conduct = .yes ∧ e.refutes check_450c1c9ee4cc_48.conduct = .yes) :=
  outcomes check_450c1c9ee4cc_48 e
example : tests check_450c1c9ee4cc_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十九条（节选）　信息提供部门应当依据法定职责进行信息更新和维护，保证信息合法、真实、准确，并采取安全措施防止信息丢失、泄露或者被滥用。
应为事项正反记录核对
-/
def check_a29dac7b1305_19 : Rule :=
  ⟨"信息提供部门", .duty, "依据法定职责进行信息更新和维护，保证信息合法、真实、准确，并采取安全措施防止信息丢失、泄露或者被滥用"⟩
theorem rule_a29dac7b1305_19 (e : Evidence) :
    (review check_a29dac7b1305_19 e = present check_a29dac7b1305_19.mode ↔ eligible check_a29dac7b1305_19 e ∧
      e.confirms check_a29dac7b1305_19.conduct = .yes ∧ e.refutes check_a29dac7b1305_19.conduct = .no) ∧
    (review check_a29dac7b1305_19 e = absent check_a29dac7b1305_19.mode ↔ eligible check_a29dac7b1305_19 e ∧
      e.confirms check_a29dac7b1305_19.conduct = .no ∧ e.refutes check_a29dac7b1305_19.conduct = .yes) ∧
    (review check_a29dac7b1305_19 e = .conflict ↔ eligible check_a29dac7b1305_19 e ∧
      e.confirms check_a29dac7b1305_19.conduct = .yes ∧ e.refutes check_a29dac7b1305_19.conduct = .yes) :=
  outcomes check_a29dac7b1305_19 e
example : tests check_a29dac7b1305_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十三条（节选）　全域公园城市管理应当坚持共建共治共享，发挥政府、市场、社会各方力量，创新管理机制，规范管理流程，提升全域公园城市管理水平。
应为事项正反记录核对
-/
def check_4e77e667146b_33 : Rule :=
  ⟨"全域公园城市管理", .duty, "坚持共建共治共享，发挥政府、市场、社会各方力量，创新管理机制，规范管理流程，提升全域公园城市管理水平"⟩
theorem rule_4e77e667146b_33 (e : Evidence) :
    (review check_4e77e667146b_33 e = present check_4e77e667146b_33.mode ↔ eligible check_4e77e667146b_33 e ∧
      e.confirms check_4e77e667146b_33.conduct = .yes ∧ e.refutes check_4e77e667146b_33.conduct = .no) ∧
    (review check_4e77e667146b_33 e = absent check_4e77e667146b_33.mode ↔ eligible check_4e77e667146b_33 e ∧
      e.confirms check_4e77e667146b_33.conduct = .no ∧ e.refutes check_4e77e667146b_33.conduct = .yes) ∧
    (review check_4e77e667146b_33 e = .conflict ↔ eligible check_4e77e667146b_33 e ∧
      e.confirms check_4e77e667146b_33.conduct = .yes ∧ e.refutes check_4e77e667146b_33.conduct = .yes) :=
  outcomes check_4e77e667146b_33 e
example : tests check_4e77e667146b_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十三条（节选）　市、区县人民政府应当加强与高等学校、专业研究机构合作，搭建全域公园城市建设管理研究平台，建立专家团队智库，完善人才激励机制，为全域公园城市建设管理提供智力支持。
应为事项正反记录核对
-/
def check_4e77e667146b_43 : Rule :=
  ⟨"市、区县人民政府", .duty, "加强与高等学校、专业研究机构合作，搭建全域公园城市建设管理研究平台，建立专家团队智库，完善人才激励机制，为全域公园城市建设管理提供智力支持"⟩
theorem rule_4e77e667146b_43 (e : Evidence) :
    (review check_4e77e667146b_43 e = present check_4e77e667146b_43.mode ↔ eligible check_4e77e667146b_43 e ∧
      e.confirms check_4e77e667146b_43.conduct = .yes ∧ e.refutes check_4e77e667146b_43.conduct = .no) ∧
    (review check_4e77e667146b_43 e = absent check_4e77e667146b_43.mode ↔ eligible check_4e77e667146b_43 e ∧
      e.confirms check_4e77e667146b_43.conduct = .no ∧ e.refutes check_4e77e667146b_43.conduct = .yes) ∧
    (review check_4e77e667146b_43 e = .conflict ↔ eligible check_4e77e667146b_43 e ∧
      e.confirms check_4e77e667146b_43.conduct = .yes ∧ e.refutes check_4e77e667146b_43.conduct = .yes) :=
  outcomes check_4e77e667146b_43 e
example : tests check_4e77e667146b_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第十二条（节选）　新开辟线路和需要重新确定经营者的线路，市交通行政主管部门应当按照公开、公平、公正的原则，通过服务质量招标等方式选定经营者，授予经营者线路经营权，颁发线路经营权证书，并与经营者签订交通管理行政合同。
应为事项正反记录核对
-/
def check_84ff438e164a_12 : Rule :=
  ⟨"新开辟线路和需要重新确定经营者的线路，市交通行政主管部门", .duty, "按照公开、公平、公正的原则，通过服务质量招标等方式选定经营者，授予经营者线路经营权，颁发线路经营权证书，并与经营者签订交通管理行政合同"⟩
theorem rule_84ff438e164a_12 (e : Evidence) :
    (review check_84ff438e164a_12 e = present check_84ff438e164a_12.mode ↔ eligible check_84ff438e164a_12 e ∧
      e.confirms check_84ff438e164a_12.conduct = .yes ∧ e.refutes check_84ff438e164a_12.conduct = .no) ∧
    (review check_84ff438e164a_12 e = absent check_84ff438e164a_12.mode ↔ eligible check_84ff438e164a_12 e ∧
      e.confirms check_84ff438e164a_12.conduct = .no ∧ e.refutes check_84ff438e164a_12.conduct = .yes) ∧
    (review check_84ff438e164a_12 e = .conflict ↔ eligible check_84ff438e164a_12 e ∧
      e.confirms check_84ff438e164a_12.conduct = .yes ∧ e.refutes check_84ff438e164a_12.conduct = .yes) :=
  outcomes check_84ff438e164a_12 e
example : tests check_84ff438e164a_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十九条（节选）　新区开发、旧城改造和新建、改建大型公共场所，建设单位应当按照规划同时配套建设公共汽车客运专用场站或者站点设施。
应为事项正反记录核对
-/
def check_84ff438e164a_29 : Rule :=
  ⟨"新区开发、旧城改造和新建、改建大型公共场所，建设单位", .duty, "按照规划同时配套建设公共汽车客运专用场站或者站点设施"⟩
theorem rule_84ff438e164a_29 (e : Evidence) :
    (review check_84ff438e164a_29 e = present check_84ff438e164a_29.mode ↔ eligible check_84ff438e164a_29 e ∧
      e.confirms check_84ff438e164a_29.conduct = .yes ∧ e.refutes check_84ff438e164a_29.conduct = .no) ∧
    (review check_84ff438e164a_29 e = absent check_84ff438e164a_29.mode ↔ eligible check_84ff438e164a_29 e ∧
      e.confirms check_84ff438e164a_29.conduct = .no ∧ e.refutes check_84ff438e164a_29.conduct = .yes) ∧
    (review check_84ff438e164a_29 e = .conflict ↔ eligible check_84ff438e164a_29 e ∧
      e.confirms check_84ff438e164a_29.conduct = .yes ∧ e.refutes check_84ff438e164a_29.conduct = .yes) :=
  outcomes check_84ff438e164a_29 e
example : tests check_84ff438e164a_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十五条（节选）　政府投资建设的市政基础设施，建设单位应当在项目规划设计阶段征求城市管理部门的意见，确保项目设计符合养护管理、安全运行的要求。
应为事项正反记录核对
-/
def check_a706f4520460_15 : Rule :=
  ⟨"政府投资建设的市政基础设施，建设单位", .duty, "在项目规划设计阶段征求城市管理部门的意见，确保项目设计符合养护管理、安全运行的要求"⟩
theorem rule_a706f4520460_15 (e : Evidence) :
    (review check_a706f4520460_15 e = present check_a706f4520460_15.mode ↔ eligible check_a706f4520460_15 e ∧
      e.confirms check_a706f4520460_15.conduct = .yes ∧ e.refutes check_a706f4520460_15.conduct = .no) ∧
    (review check_a706f4520460_15 e = absent check_a706f4520460_15.mode ↔ eligible check_a706f4520460_15 e ∧
      e.confirms check_a706f4520460_15.conduct = .no ∧ e.refutes check_a706f4520460_15.conduct = .yes) ∧
    (review check_a706f4520460_15 e = .conflict ↔ eligible check_a706f4520460_15 e ∧
      e.confirms check_a706f4520460_15.conduct = .yes ∧ e.refutes check_a706f4520460_15.conduct = .yes) :=
  outcomes check_a706f4520460_15 e
example : tests check_a706f4520460_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十七条（节选）　政府投资建设的市政基础设施，建设单位应当在竣工验收合格后移交城市管理部门或者政府确定的单位养护管理。
应为事项正反记录核对
-/
def check_a706f4520460_17 : Rule :=
  ⟨"政府投资建设的市政基础设施，建设单位", .duty, "在竣工验收合格后移交城市管理部门或者政府确定的单位养护管理"⟩
theorem rule_a706f4520460_17 (e : Evidence) :
    (review check_a706f4520460_17 e = present check_a706f4520460_17.mode ↔ eligible check_a706f4520460_17 e ∧
      e.confirms check_a706f4520460_17.conduct = .yes ∧ e.refutes check_a706f4520460_17.conduct = .no) ∧
    (review check_a706f4520460_17 e = absent check_a706f4520460_17.mode ↔ eligible check_a706f4520460_17 e ∧
      e.confirms check_a706f4520460_17.conduct = .no ∧ e.refutes check_a706f4520460_17.conduct = .yes) ∧
    (review check_a706f4520460_17 e = .conflict ↔ eligible check_a706f4520460_17 e ∧
      e.confirms check_a706f4520460_17.conduct = .yes ∧ e.refutes check_a706f4520460_17.conduct = .yes) :=
  outcomes check_a706f4520460_17 e
example : tests check_a706f4520460_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十七条（节选）　房地产开发项目的基础设施和公共服务配套设施应当与主体建筑同步规划设计、同步建设、同步交付使用。
应为事项正反记录核对
-/
def check_a18af50f8859_17 : Rule :=
  ⟨"房地产开发项目的基础设施和公共服务配套设施", .duty, "与主体建筑同步规划设计、同步建设、同步交付使用"⟩
theorem rule_a18af50f8859_17 (e : Evidence) :
    (review check_a18af50f8859_17 e = present check_a18af50f8859_17.mode ↔ eligible check_a18af50f8859_17 e ∧
      e.confirms check_a18af50f8859_17.conduct = .yes ∧ e.refutes check_a18af50f8859_17.conduct = .no) ∧
    (review check_a18af50f8859_17 e = absent check_a18af50f8859_17.mode ↔ eligible check_a18af50f8859_17 e ∧
      e.confirms check_a18af50f8859_17.conduct = .no ∧ e.refutes check_a18af50f8859_17.conduct = .yes) ∧
    (review check_a18af50f8859_17 e = .conflict ↔ eligible check_a18af50f8859_17 e ∧
      e.confirms check_a18af50f8859_17.conduct = .yes ∧ e.refutes check_a18af50f8859_17.conduct = .yes) :=
  outcomes check_a18af50f8859_17 e
example : tests check_a18af50f8859_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十六条（节选）　产权单位应当按照约定及时接收。
应为事项正反记录核对
-/
def check_a18af50f8859_26 : Rule :=
  ⟨"产权单位", .duty, "按照约定及时接收"⟩
theorem rule_a18af50f8859_26 (e : Evidence) :
    (review check_a18af50f8859_26 e = present check_a18af50f8859_26.mode ↔ eligible check_a18af50f8859_26 e ∧
      e.confirms check_a18af50f8859_26.conduct = .yes ∧ e.refutes check_a18af50f8859_26.conduct = .no) ∧
    (review check_a18af50f8859_26 e = absent check_a18af50f8859_26.mode ↔ eligible check_a18af50f8859_26 e ∧
      e.confirms check_a18af50f8859_26.conduct = .no ∧ e.refutes check_a18af50f8859_26.conduct = .yes) ∧
    (review check_a18af50f8859_26 e = .conflict ↔ eligible check_a18af50f8859_26 e ∧
      e.confirms check_a18af50f8859_26.conduct = .yes ∧ e.refutes check_a18af50f8859_26.conduct = .yes) :=
  outcomes check_a18af50f8859_26 e
example : tests check_a18af50f8859_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十二条（节选）　采伐林木的单位和个人，必须按照采伐许可证确定的面积、株数、树种、期限更新造林，并实施水土保持措施。
应为事项正反记录核对
-/
def check_bba5986f57b5_12 : Rule :=
  ⟨"采伐林木的单位和个人，", .duty, "按照采伐许可证确定的面积、株数、树种、期限更新造林，并实施水土保持措施"⟩
theorem rule_bba5986f57b5_12 (e : Evidence) :
    (review check_bba5986f57b5_12 e = present check_bba5986f57b5_12.mode ↔ eligible check_bba5986f57b5_12 e ∧
      e.confirms check_bba5986f57b5_12.conduct = .yes ∧ e.refutes check_bba5986f57b5_12.conduct = .no) ∧
    (review check_bba5986f57b5_12 e = absent check_bba5986f57b5_12.mode ↔ eligible check_bba5986f57b5_12 e ∧
      e.confirms check_bba5986f57b5_12.conduct = .no ∧ e.refutes check_bba5986f57b5_12.conduct = .yes) ∧
    (review check_bba5986f57b5_12 e = .conflict ↔ eligible check_bba5986f57b5_12 e ∧
      e.confirms check_bba5986f57b5_12.conduct = .yes ∧ e.refutes check_bba5986f57b5_12.conduct = .yes) :=
  outcomes check_bba5986f57b5_12 e
example : tests check_bba5986f57b5_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十四条（节选）　建设单位在申请办理商品房预售许可证或者商品房现售备案前，应当拟定物业服务方案，选择物业服务等级，依法通过招标方式选聘物业服务企业，签订书面前期物业服务合同。
应为事项正反记录核对
-/
def check_a19fcb1ab656_14 : Rule :=
  ⟨"建设单位在申请办理商品房预售许可证或者商品房现售备案前，", .duty, "拟定物业服务方案，选择物业服务等级，依法通过招标方式选聘物业服务企业，签订书面前期物业服务合同"⟩
theorem rule_a19fcb1ab656_14 (e : Evidence) :
    (review check_a19fcb1ab656_14 e = present check_a19fcb1ab656_14.mode ↔ eligible check_a19fcb1ab656_14 e ∧
      e.confirms check_a19fcb1ab656_14.conduct = .yes ∧ e.refutes check_a19fcb1ab656_14.conduct = .no) ∧
    (review check_a19fcb1ab656_14 e = absent check_a19fcb1ab656_14.mode ↔ eligible check_a19fcb1ab656_14 e ∧
      e.confirms check_a19fcb1ab656_14.conduct = .no ∧ e.refutes check_a19fcb1ab656_14.conduct = .yes) ∧
    (review check_a19fcb1ab656_14 e = .conflict ↔ eligible check_a19fcb1ab656_14 e ∧
      e.confirms check_a19fcb1ab656_14.conduct = .yes ∧ e.refutes check_a19fcb1ab656_14.conduct = .yes) :=
  outcomes check_a19fcb1ab656_14 e
example : tests check_a19fcb1ab656_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第二十九条（节选）　业主委员会成员、候补成员应当为本物业服务区域的自然人业主或者单位业主授权的自然人代表。
应为事项正反记录核对
-/
def check_a19fcb1ab656_29 : Rule :=
  ⟨"业主委员会成员、候补成员", .duty, "为本物业服务区域的自然人业主或者单位业主授权的自然人代表"⟩
theorem rule_a19fcb1ab656_29 (e : Evidence) :
    (review check_a19fcb1ab656_29 e = present check_a19fcb1ab656_29.mode ↔ eligible check_a19fcb1ab656_29 e ∧
      e.confirms check_a19fcb1ab656_29.conduct = .yes ∧ e.refutes check_a19fcb1ab656_29.conduct = .no) ∧
    (review check_a19fcb1ab656_29 e = absent check_a19fcb1ab656_29.mode ↔ eligible check_a19fcb1ab656_29 e ∧
      e.confirms check_a19fcb1ab656_29.conduct = .no ∧ e.refutes check_a19fcb1ab656_29.conduct = .yes) ∧
    (review check_a19fcb1ab656_29 e = .conflict ↔ eligible check_a19fcb1ab656_29 e ∧
      e.confirms check_a19fcb1ab656_29.conduct = .yes ∧ e.refutes check_a19fcb1ab656_29.conduct = .yes) :=
  outcomes check_a19fcb1ab656_29 e
example : tests check_a19fcb1ab656_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十六条（节选）　物业产权转移时，业主应当结清物业服务费。
应为事项正反记录核对
-/
def check_a19fcb1ab656_56 : Rule :=
  ⟨"物业产权转移时，业主", .duty, "结清物业服务费"⟩
theorem rule_a19fcb1ab656_56 (e : Evidence) :
    (review check_a19fcb1ab656_56 e = present check_a19fcb1ab656_56.mode ↔ eligible check_a19fcb1ab656_56 e ∧
      e.confirms check_a19fcb1ab656_56.conduct = .yes ∧ e.refutes check_a19fcb1ab656_56.conduct = .no) ∧
    (review check_a19fcb1ab656_56 e = absent check_a19fcb1ab656_56.mode ↔ eligible check_a19fcb1ab656_56 e ∧
      e.confirms check_a19fcb1ab656_56.conduct = .no ∧ e.refutes check_a19fcb1ab656_56.conduct = .yes) ∧
    (review check_a19fcb1ab656_56 e = .conflict ↔ eligible check_a19fcb1ab656_56 e ∧
      e.confirms check_a19fcb1ab656_56.conduct = .yes ∧ e.refutes check_a19fcb1ab656_56.conduct = .yes) :=
  outcomes check_a19fcb1ab656_56 e
example : tests check_a19fcb1ab656_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第五条（节选）　集中式供水单位、二次供水单位、现制现售饮用水经营者和涉水产品生产、经营者，应当依照法律、法规和相关国家标准、规范从事生产经营活动，保证生活饮用水和涉水产品卫生安全，及时公布生活饮用水卫生信息，接受社会监督。
应为事项正反记录核对
-/
def check_7b057df54041_5 : Rule :=
  ⟨"集中式供水单位、二次供水单位、现制现售饮用水经营者和涉水产品生产、经营者，", .duty, "依照法律、法规和相关国家标准、规范从事生产经营活动，保证生活饮用水和涉水产品卫生安全，及时公布生活饮用水卫生信息，接受社会监督"⟩
theorem rule_7b057df54041_5 (e : Evidence) :
    (review check_7b057df54041_5 e = present check_7b057df54041_5.mode ↔ eligible check_7b057df54041_5 e ∧
      e.confirms check_7b057df54041_5.conduct = .yes ∧ e.refutes check_7b057df54041_5.conduct = .no) ∧
    (review check_7b057df54041_5 e = absent check_7b057df54041_5.mode ↔ eligible check_7b057df54041_5 e ∧
      e.confirms check_7b057df54041_5.conduct = .no ∧ e.refutes check_7b057df54041_5.conduct = .yes) ∧
    (review check_7b057df54041_5 e = .conflict ↔ eligible check_7b057df54041_5 e ∧
      e.confirms check_7b057df54041_5.conduct = .yes ∧ e.refutes check_7b057df54041_5.conduct = .yes) :=
  outcomes check_7b057df54041_5 e
example : tests check_7b057df54041_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十条（节选）　所在地镇人民政府、街道办事处应当采取必要措施，及时予以处理。
应为事项正反记录核对
-/
def check_67190466cbb5_40 : Rule :=
  ⟨"所在地镇人民政府、街道办事处", .duty, "采取必要措施，及时予以处理"⟩
theorem rule_67190466cbb5_40 (e : Evidence) :
    (review check_67190466cbb5_40 e = present check_67190466cbb5_40.mode ↔ eligible check_67190466cbb5_40 e ∧
      e.confirms check_67190466cbb5_40.conduct = .yes ∧ e.refutes check_67190466cbb5_40.conduct = .no) ∧
    (review check_67190466cbb5_40 e = absent check_67190466cbb5_40.mode ↔ eligible check_67190466cbb5_40 e ∧
      e.confirms check_67190466cbb5_40.conduct = .no ∧ e.refutes check_67190466cbb5_40.conduct = .yes) ∧
    (review check_67190466cbb5_40 e = .conflict ↔ eligible check_67190466cbb5_40 e ∧
      e.confirms check_67190466cbb5_40.conduct = .yes ∧ e.refutes check_67190466cbb5_40.conduct = .yes) :=
  outcomes check_67190466cbb5_40 e
example : tests check_67190466cbb5_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第八条（节选）　市、区县人民政府及其有关部门、社会团体、企业事业单位、其他社会组织应当组织开展节能宣传和教育活动，普及节能科学知识，增强公民的节能意识。
应为事项正反记录核对
-/
def check_95c5e029e881_8 : Rule :=
  ⟨"市、区县人民政府及其有关部门、社会团体、企业事业单位、其他社会组织", .duty, "组织开展节能宣传和教育活动，普及节能科学知识，增强公民的节能意识"⟩
theorem rule_95c5e029e881_8 (e : Evidence) :
    (review check_95c5e029e881_8 e = present check_95c5e029e881_8.mode ↔ eligible check_95c5e029e881_8 e ∧
      e.confirms check_95c5e029e881_8.conduct = .yes ∧ e.refutes check_95c5e029e881_8.conduct = .no) ∧
    (review check_95c5e029e881_8 e = absent check_95c5e029e881_8.mode ↔ eligible check_95c5e029e881_8 e ∧
      e.confirms check_95c5e029e881_8.conduct = .no ∧ e.refutes check_95c5e029e881_8.conduct = .yes) ∧
    (review check_95c5e029e881_8 e = .conflict ↔ eligible check_95c5e029e881_8 e ∧
      e.confirms check_95c5e029e881_8.conduct = .yes ∧ e.refutes check_95c5e029e881_8.conduct = .yes) :=
  outcomes check_95c5e029e881_8 e
example : tests check_95c5e029e881_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第六条（节选）　从事陶瓷琉璃生产、经营的企业或者个人应当遵守法律法规，恪守社会公德和商业道德，诚信经营，提高产品质量和服务水平。
应为事项正反记录核对
-/
def check_d51f1da6bd51_6 : Rule :=
  ⟨"从事陶瓷琉璃生产、经营的企业或者个人", .duty, "遵守法律法规，恪守社会公德和商业道德，诚信经营，提高产品质量和服务水平"⟩
theorem rule_d51f1da6bd51_6 (e : Evidence) :
    (review check_d51f1da6bd51_6 e = present check_d51f1da6bd51_6.mode ↔ eligible check_d51f1da6bd51_6 e ∧
      e.confirms check_d51f1da6bd51_6.conduct = .yes ∧ e.refutes check_d51f1da6bd51_6.conduct = .no) ∧
    (review check_d51f1da6bd51_6 e = absent check_d51f1da6bd51_6.mode ↔ eligible check_d51f1da6bd51_6 e ∧
      e.confirms check_d51f1da6bd51_6.conduct = .no ∧ e.refutes check_d51f1da6bd51_6.conduct = .yes) ∧
    (review check_d51f1da6bd51_6 e = .conflict ↔ eligible check_d51f1da6bd51_6 e ∧
      e.confirms check_d51f1da6bd51_6.conduct = .yes ∧ e.refutes check_d51f1da6bd51_6.conduct = .yes) :=
  outcomes check_d51f1da6bd51_6 e
example : tests check_d51f1da6bd51_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十一条（节选）　市、区县人民政府应当对陶瓷琉璃文化资源相对集中、特色鲜明、形式和内涵保持完整的传统村镇、街区等特定区域，实行区域性整体保护，制定保护措施，在政策、资金、基础设施等方面给予支持。
应为事项正反记录核对
-/
def check_d51f1da6bd51_11 : Rule :=
  ⟨"市、区县人民政府", .duty, "对陶瓷琉璃文化资源相对集中、特色鲜明、形式和内涵保持完整的传统村镇、街区等特定区域，实行区域性整体保护，制定保护措施，在政策、资金、基础设施等方面给予支持"⟩
theorem rule_d51f1da6bd51_11 (e : Evidence) :
    (review check_d51f1da6bd51_11 e = present check_d51f1da6bd51_11.mode ↔ eligible check_d51f1da6bd51_11 e ∧
      e.confirms check_d51f1da6bd51_11.conduct = .yes ∧ e.refutes check_d51f1da6bd51_11.conduct = .no) ∧
    (review check_d51f1da6bd51_11 e = absent check_d51f1da6bd51_11.mode ↔ eligible check_d51f1da6bd51_11 e ∧
      e.confirms check_d51f1da6bd51_11.conduct = .no ∧ e.refutes check_d51f1da6bd51_11.conduct = .yes) ∧
    (review check_d51f1da6bd51_11 e = .conflict ↔ eligible check_d51f1da6bd51_11 e ∧
      e.confirms check_d51f1da6bd51_11.conduct = .yes ∧ e.refutes check_d51f1da6bd51_11.conduct = .yes) :=
  outcomes check_d51f1da6bd51_11 e
example : tests check_d51f1da6bd51_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十四条（节选）　市、区县人民政府应当组织更新改造超过合理使用年限、材质落后或者受损失修的供水管网，开展公共机构节水技术改造，完善农村集中供水和节水配套设施，推广普及节水器具。
应为事项正反记录核对
-/
def check_1dbdd09f77f2_14 : Rule :=
  ⟨"市、区县人民政府", .duty, "组织更新改造超过合理使用年限、材质落后或者受损失修的供水管网，开展公共机构节水技术改造，完善农村集中供水和节水配套设施，推广普及节水器具"⟩
theorem rule_1dbdd09f77f2_14 (e : Evidence) :
    (review check_1dbdd09f77f2_14 e = present check_1dbdd09f77f2_14.mode ↔ eligible check_1dbdd09f77f2_14 e ∧
      e.confirms check_1dbdd09f77f2_14.conduct = .yes ∧ e.refutes check_1dbdd09f77f2_14.conduct = .no) ∧
    (review check_1dbdd09f77f2_14 e = absent check_1dbdd09f77f2_14.mode ↔ eligible check_1dbdd09f77f2_14 e ∧
      e.confirms check_1dbdd09f77f2_14.conduct = .no ∧ e.refutes check_1dbdd09f77f2_14.conduct = .yes) ∧
    (review check_1dbdd09f77f2_14 e = .conflict ↔ eligible check_1dbdd09f77f2_14 e ∧
      e.confirms check_1dbdd09f77f2_14.conduct = .yes ∧ e.refutes check_1dbdd09f77f2_14.conduct = .yes) :=
  outcomes check_1dbdd09f77f2_14 e
example : tests check_1dbdd09f77f2_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
