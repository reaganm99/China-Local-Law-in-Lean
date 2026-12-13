import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二条（节选）　个体经济、私营经济等非公有制经济,是社会主义市场经济的重要组成部分,各级人民政府应当创造条件,鼓励、引导个体和私营经济的发展,把发展个体私营经济纳入国民经济发展规划。
应为事项正反记录核对
-/
def check_f5bed2c6b44f_2 : Rule :=
  ⟨"个体经济、私营经济等非公有制经济,是社会主义市场经济的重要组成部分,各级人民政府", .duty, "创造条件,鼓励、引导个体和私营经济的发展,把发展个体私营经济纳入国民经济发展规划"⟩
theorem rule_f5bed2c6b44f_2 (e : Evidence) :
    (review check_f5bed2c6b44f_2 e = present check_f5bed2c6b44f_2.mode ↔ eligible check_f5bed2c6b44f_2 e ∧
      e.confirms check_f5bed2c6b44f_2.conduct = .yes ∧ e.refutes check_f5bed2c6b44f_2.conduct = .no) ∧
    (review check_f5bed2c6b44f_2 e = absent check_f5bed2c6b44f_2.mode ↔ eligible check_f5bed2c6b44f_2 e ∧
      e.confirms check_f5bed2c6b44f_2.conduct = .no ∧ e.refutes check_f5bed2c6b44f_2.conduct = .yes) ∧
    (review check_f5bed2c6b44f_2 e = .conflict ↔ eligible check_f5bed2c6b44f_2 e ∧
      e.confirms check_f5bed2c6b44f_2.conduct = .yes ∧ e.refutes check_f5bed2c6b44f_2.conduct = .yes) :=
  outcomes check_f5bed2c6b44f_2 e
example : tests check_f5bed2c6b44f_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第五条（节选）　对申请从事个体经营和开办私营企业以及个体工商户和私营企业在生产经营过程中申请办理相关事项的,任何部门和单位不得违法附加前提条件。
禁止事项正反记录核对
-/
def check_f5bed2c6b44f_5 : Rule :=
  ⟨"对申请从事个体经营和开办私营企业以及个体工商户和私营企业在生产经营过程中申请办理相关事项的,任何部门和单位", .ban, "违法附加前提条件"⟩
theorem rule_f5bed2c6b44f_5 (e : Evidence) :
    (review check_f5bed2c6b44f_5 e = present check_f5bed2c6b44f_5.mode ↔ eligible check_f5bed2c6b44f_5 e ∧
      e.confirms check_f5bed2c6b44f_5.conduct = .yes ∧ e.refutes check_f5bed2c6b44f_5.conduct = .no) ∧
    (review check_f5bed2c6b44f_5 e = absent check_f5bed2c6b44f_5.mode ↔ eligible check_f5bed2c6b44f_5 e ∧
      e.confirms check_f5bed2c6b44f_5.conduct = .no ∧ e.refutes check_f5bed2c6b44f_5.conduct = .yes) ∧
    (review check_f5bed2c6b44f_5 e = .conflict ↔ eligible check_f5bed2c6b44f_5 e ∧
      e.confirms check_f5bed2c6b44f_5.conduct = .yes ∧ e.refutes check_f5bed2c6b44f_5.conduct = .yes) :=
  outcomes check_f5bed2c6b44f_5 e
example : tests check_f5bed2c6b44f_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第五条（节选）　依照有关法律、法规规定，经营者自主定价需要办理价格备案手续的，应当按照程序报价格主管部门备案。
应为事项正反记录核对
-/
def check_236e3f1c5b66_5 : Rule :=
  ⟨"依照有关法律、法规规定，经营者自主定价需要办理价格备案手续的，", .duty, "按照程序报价格主管部门备案"⟩
theorem rule_236e3f1c5b66_5 (e : Evidence) :
    (review check_236e3f1c5b66_5 e = present check_236e3f1c5b66_5.mode ↔ eligible check_236e3f1c5b66_5 e ∧
      e.confirms check_236e3f1c5b66_5.conduct = .yes ∧ e.refutes check_236e3f1c5b66_5.conduct = .no) ∧
    (review check_236e3f1c5b66_5 e = absent check_236e3f1c5b66_5.mode ↔ eligible check_236e3f1c5b66_5 e ∧
      e.confirms check_236e3f1c5b66_5.conduct = .no ∧ e.refutes check_236e3f1c5b66_5.conduct = .yes) ∧
    (review check_236e3f1c5b66_5 e = .conflict ↔ eligible check_236e3f1c5b66_5 e ∧
      e.confirms check_236e3f1c5b66_5.conduct = .yes ∧ e.refutes check_236e3f1c5b66_5.conduct = .yes) :=
  outcomes check_236e3f1c5b66_5 e
example : tests check_236e3f1c5b66_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十三条（节选）　经营者应当对商品和服务明码标价，按照规定标明商品的品名、产地、规格、等级、计价单位、价格或者服务的项目、收费标准等，做到标示内容真实准确、字迹清晰、标示醒目、货签对位。
应为事项正反记录核对
-/
def check_236e3f1c5b66_13 : Rule :=
  ⟨"经营者", .duty, "对商品和服务明码标价，按照规定标明商品的品名、产地、规格、等级、计价单位、价格或者服务的项目、收费标准等，做到标示内容真实准确、字迹清晰、标示醒目、货签对位"⟩
theorem rule_236e3f1c5b66_13 (e : Evidence) :
    (review check_236e3f1c5b66_13 e = present check_236e3f1c5b66_13.mode ↔ eligible check_236e3f1c5b66_13 e ∧
      e.confirms check_236e3f1c5b66_13.conduct = .yes ∧ e.refutes check_236e3f1c5b66_13.conduct = .no) ∧
    (review check_236e3f1c5b66_13 e = absent check_236e3f1c5b66_13.mode ↔ eligible check_236e3f1c5b66_13 e ∧
      e.confirms check_236e3f1c5b66_13.conduct = .no ∧ e.refutes check_236e3f1c5b66_13.conduct = .yes) ∧
    (review check_236e3f1c5b66_13 e = .conflict ↔ eligible check_236e3f1c5b66_13 e ∧
      e.confirms check_236e3f1c5b66_13.conduct = .yes ∧ e.refutes check_236e3f1c5b66_13.conduct = .yes) :=
  outcomes check_236e3f1c5b66_13 e
example : tests check_236e3f1c5b66_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十八条（节选）　政府及其有关部门应当对行业协会商会承担上述职能或者事项的情况进行监督、评估。
应为事项正反记录核对
-/
def check_b9ee649dd88f_18 : Rule :=
  ⟨"政府及其有关部门", .duty, "对行业协会商会承担上述职能或者事项的情况进行监督、评估"⟩
theorem rule_b9ee649dd88f_18 (e : Evidence) :
    (review check_b9ee649dd88f_18 e = present check_b9ee649dd88f_18.mode ↔ eligible check_b9ee649dd88f_18 e ∧
      e.confirms check_b9ee649dd88f_18.conduct = .yes ∧ e.refutes check_b9ee649dd88f_18.conduct = .no) ∧
    (review check_b9ee649dd88f_18 e = absent check_b9ee649dd88f_18.mode ↔ eligible check_b9ee649dd88f_18 e ∧
      e.confirms check_b9ee649dd88f_18.conduct = .no ∧ e.refutes check_b9ee649dd88f_18.conduct = .yes) ∧
    (review check_b9ee649dd88f_18 e = .conflict ↔ eligible check_b9ee649dd88f_18 e ∧
      e.confirms check_b9ee649dd88f_18.conduct = .yes ∧ e.refutes check_b9ee649dd88f_18.conduct = .yes) :=
  outcomes check_b9ee649dd88f_18 e
example : tests check_b9ee649dd88f_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十五条（节选）　对一个行业经营涉及的多项许可事项，申请人可以填写一套表单、提交一套材料申请集中办理。
可选事项正反记录核对
-/
def check_b9ee649dd88f_25 : Rule :=
  ⟨"对一个行业经营涉及的多项许可事项，申请人", .choice, "填写一套表单、提交一套材料申请集中办理"⟩
theorem rule_b9ee649dd88f_25 (e : Evidence) :
    (review check_b9ee649dd88f_25 e = present check_b9ee649dd88f_25.mode ↔ eligible check_b9ee649dd88f_25 e ∧
      e.confirms check_b9ee649dd88f_25.conduct = .yes ∧ e.refutes check_b9ee649dd88f_25.conduct = .no) ∧
    (review check_b9ee649dd88f_25 e = absent check_b9ee649dd88f_25.mode ↔ eligible check_b9ee649dd88f_25 e ∧
      e.confirms check_b9ee649dd88f_25.conduct = .no ∧ e.refutes check_b9ee649dd88f_25.conduct = .yes) ∧
    (review check_b9ee649dd88f_25 e = .conflict ↔ eligible check_b9ee649dd88f_25 e ∧
      e.confirms check_b9ee649dd88f_25.conduct = .yes ∧ e.refutes check_b9ee649dd88f_25.conduct = .yes) :=
  outcomes check_b9ee649dd88f_25 e
example : tests check_b9ee649dd88f_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第二十一条（节选）　住宅和公共建筑建设单位，应当依法承担供热设施保修期内的整改、维修和调试等保修责任。
应为事项正反记录核对
-/
def check_9ebeece0cf03_21 : Rule :=
  ⟨"住宅和公共建筑建设单位，", .duty, "依法承担供热设施保修期内的整改、维修和调试等保修责任"⟩
theorem rule_9ebeece0cf03_21 (e : Evidence) :
    (review check_9ebeece0cf03_21 e = present check_9ebeece0cf03_21.mode ↔ eligible check_9ebeece0cf03_21 e ∧
      e.confirms check_9ebeece0cf03_21.conduct = .yes ∧ e.refutes check_9ebeece0cf03_21.conduct = .no) ∧
    (review check_9ebeece0cf03_21 e = absent check_9ebeece0cf03_21.mode ↔ eligible check_9ebeece0cf03_21 e ∧
      e.confirms check_9ebeece0cf03_21.conduct = .no ∧ e.refutes check_9ebeece0cf03_21.conduct = .yes) ∧
    (review check_9ebeece0cf03_21 e = .conflict ↔ eligible check_9ebeece0cf03_21 e ∧
      e.confirms check_9ebeece0cf03_21.conduct = .yes ∧ e.refutes check_9ebeece0cf03_21.conduct = .yes) :=
  outcomes check_9ebeece0cf03_21 e
example : tests check_9ebeece0cf03_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十一条（节选）　供热单位应当在采暖期开始前五日进行试供热，做好调试、排气等工作。
应为事项正反记录核对
-/
def check_9ebeece0cf03_31 : Rule :=
  ⟨"供热单位", .duty, "在采暖期开始前五日进行试供热，做好调试、排气等工作"⟩
theorem rule_9ebeece0cf03_31 (e : Evidence) :
    (review check_9ebeece0cf03_31 e = present check_9ebeece0cf03_31.mode ↔ eligible check_9ebeece0cf03_31 e ∧
      e.confirms check_9ebeece0cf03_31.conduct = .yes ∧ e.refutes check_9ebeece0cf03_31.conduct = .no) ∧
    (review check_9ebeece0cf03_31 e = absent check_9ebeece0cf03_31.mode ↔ eligible check_9ebeece0cf03_31 e ∧
      e.confirms check_9ebeece0cf03_31.conduct = .no ∧ e.refutes check_9ebeece0cf03_31.conduct = .yes) ∧
    (review check_9ebeece0cf03_31 e = .conflict ↔ eligible check_9ebeece0cf03_31 e ∧
      e.confirms check_9ebeece0cf03_31.conduct = .yes ∧ e.refutes check_9ebeece0cf03_31.conduct = .yes) :=
  outcomes check_9ebeece0cf03_31 e
example : tests check_9ebeece0cf03_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十四条（节选）　市场监管、体育行政等部门应当按照各自职责，对体育市场进行监督管理。
应为事项正反记录核对
-/
def check_ee8c890a4a03_44 : Rule :=
  ⟨"市场监管、体育行政等部门", .duty, "按照各自职责，对体育市场进行监督管理"⟩
theorem rule_ee8c890a4a03_44 (e : Evidence) :
    (review check_ee8c890a4a03_44 e = present check_ee8c890a4a03_44.mode ↔ eligible check_ee8c890a4a03_44 e ∧
      e.confirms check_ee8c890a4a03_44.conduct = .yes ∧ e.refutes check_ee8c890a4a03_44.conduct = .no) ∧
    (review check_ee8c890a4a03_44 e = absent check_ee8c890a4a03_44.mode ↔ eligible check_ee8c890a4a03_44 e ∧
      e.confirms check_ee8c890a4a03_44.conduct = .no ∧ e.refutes check_ee8c890a4a03_44.conduct = .yes) ∧
    (review check_ee8c890a4a03_44 e = .conflict ↔ eligible check_ee8c890a4a03_44 e ∧
      e.confirms check_ee8c890a4a03_44.conduct = .yes ∧ e.refutes check_ee8c890a4a03_44.conduct = .yes) :=
  outcomes check_ee8c890a4a03_44 e
example : tests check_ee8c890a4a03_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十五条（节选）　对公路建筑控制区范围内的原有建筑物、构筑物以及因公路拓宽、改建及新建划入公路建筑控制区的建筑物、构筑物,公路管理机构应当予以登记。
应为事项正反记录核对
-/
def check_f40cfcc2e551_25 : Rule :=
  ⟨"对公路建筑控制区范围内的原有建筑物、构筑物以及因公路拓宽、改建及新建划入公路建筑控制区的建筑物、构筑物,公路管理机构", .duty, "予以登记"⟩
theorem rule_f40cfcc2e551_25 (e : Evidence) :
    (review check_f40cfcc2e551_25 e = present check_f40cfcc2e551_25.mode ↔ eligible check_f40cfcc2e551_25 e ∧
      e.confirms check_f40cfcc2e551_25.conduct = .yes ∧ e.refutes check_f40cfcc2e551_25.conduct = .no) ∧
    (review check_f40cfcc2e551_25 e = absent check_f40cfcc2e551_25.mode ↔ eligible check_f40cfcc2e551_25 e ∧
      e.confirms check_f40cfcc2e551_25.conduct = .no ∧ e.refutes check_f40cfcc2e551_25.conduct = .yes) ∧
    (review check_f40cfcc2e551_25 e = .conflict ↔ eligible check_f40cfcc2e551_25 e ∧
      e.confirms check_f40cfcc2e551_25.conduct = .yes ∧ e.refutes check_f40cfcc2e551_25.conduct = .yes) :=
  outcomes check_f40cfcc2e551_25 e
example : tests check_f40cfcc2e551_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十一条（节选）　生产、生活设施等产生的废水、废气、废渣等危害古树名木生长的,有关单位或个人应当按照生态环境主管部门、古树名木管理部门的要求,在限期内采取措施,消除危害。
应为事项正反记录核对
-/
def check_1a04b8594d5d_11 : Rule :=
  ⟨"生产、生活设施等产生的废水、废气、废渣等危害古树名木生长的,有关单位或个人", .duty, "按照生态环境主管部门、古树名木管理部门的要求,在限期内采取措施,消除危害"⟩
theorem rule_1a04b8594d5d_11 (e : Evidence) :
    (review check_1a04b8594d5d_11 e = present check_1a04b8594d5d_11.mode ↔ eligible check_1a04b8594d5d_11 e ∧
      e.confirms check_1a04b8594d5d_11.conduct = .yes ∧ e.refutes check_1a04b8594d5d_11.conduct = .no) ∧
    (review check_1a04b8594d5d_11 e = absent check_1a04b8594d5d_11.mode ↔ eligible check_1a04b8594d5d_11 e ∧
      e.confirms check_1a04b8594d5d_11.conduct = .no ∧ e.refutes check_1a04b8594d5d_11.conduct = .yes) ∧
    (review check_1a04b8594d5d_11 e = .conflict ↔ eligible check_1a04b8594d5d_11 e ∧
      e.confirms check_1a04b8594d5d_11.conduct = .yes ∧ e.refutes check_1a04b8594d5d_11.conduct = .yes) :=
  outcomes check_1a04b8594d5d_11 e
example : tests check_1a04b8594d5d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十九条（节选）　征收住宅房屋，被征收人或者公有房屋承租人需要临时过渡的，房屋征收部门应当按照补偿协议约定的临时过渡期限支付临时过渡补助费或者提供周转房。
应为事项正反记录核对
-/
def check_a5073362bb07_29 : Rule :=
  ⟨"征收住宅房屋，被征收人或者公有房屋承租人需要临时过渡的，房屋征收部门", .duty, "按照补偿协议约定的临时过渡期限支付临时过渡补助费或者提供周转房"⟩
theorem rule_a5073362bb07_29 (e : Evidence) :
    (review check_a5073362bb07_29 e = present check_a5073362bb07_29.mode ↔ eligible check_a5073362bb07_29 e ∧
      e.confirms check_a5073362bb07_29.conduct = .yes ∧ e.refutes check_a5073362bb07_29.conduct = .no) ∧
    (review check_a5073362bb07_29 e = absent check_a5073362bb07_29.mode ↔ eligible check_a5073362bb07_29 e ∧
      e.confirms check_a5073362bb07_29.conduct = .no ∧ e.refutes check_a5073362bb07_29.conduct = .yes) ∧
    (review check_a5073362bb07_29 e = .conflict ↔ eligible check_a5073362bb07_29 e ∧
      e.confirms check_a5073362bb07_29.conduct = .yes ∧ e.refutes check_a5073362bb07_29.conduct = .yes) :=
  outcomes check_a5073362bb07_29 e
example : tests check_a5073362bb07_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十条（节选）　征收非住宅房屋，造成被征收人或者公有房屋承租人停产、停业损失的，房屋征收部门应当对其停产停业损失进行补偿。
应为事项正反记录核对
-/
def check_a5073362bb07_30 : Rule :=
  ⟨"征收非住宅房屋，造成被征收人或者公有房屋承租人停产、停业损失的，房屋征收部门", .duty, "对其停产停业损失进行补偿"⟩
theorem rule_a5073362bb07_30 (e : Evidence) :
    (review check_a5073362bb07_30 e = present check_a5073362bb07_30.mode ↔ eligible check_a5073362bb07_30 e ∧
      e.confirms check_a5073362bb07_30.conduct = .yes ∧ e.refutes check_a5073362bb07_30.conduct = .no) ∧
    (review check_a5073362bb07_30 e = absent check_a5073362bb07_30.mode ↔ eligible check_a5073362bb07_30 e ∧
      e.confirms check_a5073362bb07_30.conduct = .no ∧ e.refutes check_a5073362bb07_30.conduct = .yes) ∧
    (review check_a5073362bb07_30 e = .conflict ↔ eligible check_a5073362bb07_30 e ∧
      e.confirms check_a5073362bb07_30.conduct = .yes ∧ e.refutes check_a5073362bb07_30.conduct = .yes) :=
  outcomes check_a5073362bb07_30 e
example : tests check_a5073362bb07_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十二条（节选）　地下空间开发利用专项规划应当对近岸海域下的空间开发利用作出统筹安排，合理确定海域下空间建设内容和建设规模，预留建设条件。
应为事项正反记录核对
-/
def check_6ec6308781b3_12 : Rule :=
  ⟨"地下空间开发利用专项规划", .duty, "对近岸海域下的空间开发利用作出统筹安排，合理确定海域下空间建设内容和建设规模，预留建设条件"⟩
theorem rule_6ec6308781b3_12 (e : Evidence) :
    (review check_6ec6308781b3_12 e = present check_6ec6308781b3_12.mode ↔ eligible check_6ec6308781b3_12 e ∧
      e.confirms check_6ec6308781b3_12.conduct = .yes ∧ e.refutes check_6ec6308781b3_12.conduct = .no) ∧
    (review check_6ec6308781b3_12 e = absent check_6ec6308781b3_12.mode ↔ eligible check_6ec6308781b3_12 e ∧
      e.confirms check_6ec6308781b3_12.conduct = .no ∧ e.refutes check_6ec6308781b3_12.conduct = .yes) ∧
    (review check_6ec6308781b3_12 e = .conflict ↔ eligible check_6ec6308781b3_12 e ∧
      e.confirms check_6ec6308781b3_12.conduct = .yes ∧ e.refutes check_6ec6308781b3_12.conduct = .yes) :=
  outcomes check_6ec6308781b3_12 e
example : tests check_6ec6308781b3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十六条（节选）　市和县级市、镇人民政府应当每五年组织有关单位和专家，对城市、镇总体规划以及相关专项规划的实施情况进行一次评估，并向本级人民代表大会常务委员会、镇人民代表大会和城市、镇总体规划的原审批机关提出评估报告。
应为事项正反记录核对
-/
def check_01de1bcc0d36_16 : Rule :=
  ⟨"市和县级市、镇人民政府", .duty, "每五年组织有关单位和专家，对城市、镇总体规划以及相关专项规划的实施情况进行一次评估，并向本级人民代表大会常务委员会、镇人民代表大会和城市、镇总体规划的原审批机关提出评估报告"⟩
theorem rule_01de1bcc0d36_16 (e : Evidence) :
    (review check_01de1bcc0d36_16 e = present check_01de1bcc0d36_16.mode ↔ eligible check_01de1bcc0d36_16 e ∧
      e.confirms check_01de1bcc0d36_16.conduct = .yes ∧ e.refutes check_01de1bcc0d36_16.conduct = .no) ∧
    (review check_01de1bcc0d36_16 e = absent check_01de1bcc0d36_16.mode ↔ eligible check_01de1bcc0d36_16 e ∧
      e.confirms check_01de1bcc0d36_16.conduct = .no ∧ e.refutes check_01de1bcc0d36_16.conduct = .yes) ∧
    (review check_01de1bcc0d36_16 e = .conflict ↔ eligible check_01de1bcc0d36_16 e ∧
      e.confirms check_01de1bcc0d36_16.conduct = .yes ∧ e.refutes check_01de1bcc0d36_16.conduct = .yes) :=
  outcomes check_01de1bcc0d36_16 e
example : tests check_01de1bcc0d36_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十八条（节选）　整改后仍不符合条件的,市城市供水行政主管部门应当依法取消其特许经营权,选择具备条件的供水企业托管,并确定托管期限。
应为事项正反记录核对
-/
def check_4b925ffb6665_18 : Rule :=
  ⟨"整改后仍不符合条件的,市城市供水行政主管部门", .duty, "依法取消其特许经营权,选择具备条件的供水企业托管,并确定托管期限"⟩
theorem rule_4b925ffb6665_18 (e : Evidence) :
    (review check_4b925ffb6665_18 e = present check_4b925ffb6665_18.mode ↔ eligible check_4b925ffb6665_18 e ∧
      e.confirms check_4b925ffb6665_18.conduct = .yes ∧ e.refutes check_4b925ffb6665_18.conduct = .no) ∧
    (review check_4b925ffb6665_18 e = absent check_4b925ffb6665_18.mode ↔ eligible check_4b925ffb6665_18 e ∧
      e.confirms check_4b925ffb6665_18.conduct = .no ∧ e.refutes check_4b925ffb6665_18.conduct = .yes) ∧
    (review check_4b925ffb6665_18 e = .conflict ↔ eligible check_4b925ffb6665_18 e ∧
      e.confirms check_4b925ffb6665_18.conduct = .yes ∧ e.refutes check_4b925ffb6665_18.conduct = .yes) :=
  outcomes check_4b925ffb6665_18 e
example : tests check_4b925ffb6665_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十二条（节选）　建设期间,有关部门和单位应当采取相应措施,保证城市公共汽车客运正常运行。
应为事项正反记录核对
-/
def check_aad1d9883f2f_12 : Rule :=
  ⟨"建设期间,有关部门和单位", .duty, "采取相应措施,保证城市公共汽车客运正常运行"⟩
theorem rule_aad1d9883f2f_12 (e : Evidence) :
    (review check_aad1d9883f2f_12 e = present check_aad1d9883f2f_12.mode ↔ eligible check_aad1d9883f2f_12 e ∧
      e.confirms check_aad1d9883f2f_12.conduct = .yes ∧ e.refutes check_aad1d9883f2f_12.conduct = .no) ∧
    (review check_aad1d9883f2f_12 e = absent check_aad1d9883f2f_12.mode ↔ eligible check_aad1d9883f2f_12 e ∧
      e.confirms check_aad1d9883f2f_12.conduct = .no ∧ e.refutes check_aad1d9883f2f_12.conduct = .yes) ∧
    (review check_aad1d9883f2f_12 e = .conflict ↔ eligible check_aad1d9883f2f_12 e ∧
      e.confirms check_aad1d9883f2f_12.conduct = .yes ∧ e.refutes check_aad1d9883f2f_12.conduct = .yes) :=
  outcomes check_aad1d9883f2f_12 e
example : tests check_aad1d9883f2f_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第五条（节选）　房地产开发应当由依法设立并取得资质证书的房地产开发企业进行。
应为事项正反记录核对
-/
def check_3758a3a7b6e2_5 : Rule :=
  ⟨"房地产开发", .duty, "由依法设立并取得资质证书的房地产开发企业进行"⟩
theorem rule_3758a3a7b6e2_5 (e : Evidence) :
    (review check_3758a3a7b6e2_5 e = present check_3758a3a7b6e2_5.mode ↔ eligible check_3758a3a7b6e2_5 e ∧
      e.confirms check_3758a3a7b6e2_5.conduct = .yes ∧ e.refutes check_3758a3a7b6e2_5.conduct = .no) ∧
    (review check_3758a3a7b6e2_5 e = absent check_3758a3a7b6e2_5.mode ↔ eligible check_3758a3a7b6e2_5 e ∧
      e.confirms check_3758a3a7b6e2_5.conduct = .no ∧ e.refutes check_3758a3a7b6e2_5.conduct = .yes) ∧
    (review check_3758a3a7b6e2_5 e = .conflict ↔ eligible check_3758a3a7b6e2_5 e ∧
      e.confirms check_3758a3a7b6e2_5.conduct = .yes ∧ e.refutes check_3758a3a7b6e2_5.conduct = .yes) :=
  outcomes check_3758a3a7b6e2_5 e
example : tests check_3758a3a7b6e2_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第二十条（节选）　对轻微违法行为，综合行政执法部门应当采取教育提醒、劝导示范、警示告诫等方式予以纠正。
应为事项正反记录核对
-/
def check_606dcbaa7d03_20 : Rule :=
  ⟨"对轻微违法行为，综合行政执法部门", .duty, "采取教育提醒、劝导示范、警示告诫等方式予以纠正"⟩
theorem rule_606dcbaa7d03_20 (e : Evidence) :
    (review check_606dcbaa7d03_20 e = present check_606dcbaa7d03_20.mode ↔ eligible check_606dcbaa7d03_20 e ∧
      e.confirms check_606dcbaa7d03_20.conduct = .yes ∧ e.refutes check_606dcbaa7d03_20.conduct = .no) ∧
    (review check_606dcbaa7d03_20 e = absent check_606dcbaa7d03_20.mode ↔ eligible check_606dcbaa7d03_20 e ∧
      e.confirms check_606dcbaa7d03_20.conduct = .no ∧ e.refutes check_606dcbaa7d03_20.conduct = .yes) ∧
    (review check_606dcbaa7d03_20 e = .conflict ↔ eligible check_606dcbaa7d03_20 e ∧
      e.confirms check_606dcbaa7d03_20.conduct = .yes ∧ e.refutes check_606dcbaa7d03_20.conduct = .yes) :=
  outcomes check_606dcbaa7d03_20 e
example : tests check_606dcbaa7d03_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十条（节选）　城乡规划主管部门、城市园林绿化行政主管部门应当根据城市总体规划、控制性详细规划和城市绿地系统规划划定城市绿线，按照规定程序报本级人民政府批准。
应为事项正反记录核对
-/
def check_12abdb80a507_10 : Rule :=
  ⟨"城乡规划主管部门、城市园林绿化行政主管部门", .duty, "根据城市总体规划、控制性详细规划和城市绿地系统规划划定城市绿线，按照规定程序报本级人民政府批准"⟩
theorem rule_12abdb80a507_10 (e : Evidence) :
    (review check_12abdb80a507_10 e = present check_12abdb80a507_10.mode ↔ eligible check_12abdb80a507_10 e ∧
      e.confirms check_12abdb80a507_10.conduct = .yes ∧ e.refutes check_12abdb80a507_10.conduct = .no) ∧
    (review check_12abdb80a507_10 e = absent check_12abdb80a507_10.mode ↔ eligible check_12abdb80a507_10 e ∧
      e.confirms check_12abdb80a507_10.conduct = .no ∧ e.refutes check_12abdb80a507_10.conduct = .yes) ∧
    (review check_12abdb80a507_10 e = .conflict ↔ eligible check_12abdb80a507_10 e ∧
      e.confirms check_12abdb80a507_10.conduct = .yes ∧ e.refutes check_12abdb80a507_10.conduct = .yes) :=
  outcomes check_12abdb80a507_10 e
example : tests check_12abdb80a507_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十五条（节选）　城市绿地建设应当选用适应本市自然条件、经济合理、节水耐旱的植物种类，注重植物生态习性、种植形式和植物群落的多样性、合理性。
应为事项正反记录核对
-/
def check_12abdb80a507_15 : Rule :=
  ⟨"城市绿地建设", .duty, "选用适应本市自然条件、经济合理、节水耐旱的植物种类，注重植物生态习性、种植形式和植物群落的多样性、合理性"⟩
theorem rule_12abdb80a507_15 (e : Evidence) :
    (review check_12abdb80a507_15 e = present check_12abdb80a507_15.mode ↔ eligible check_12abdb80a507_15 e ∧
      e.confirms check_12abdb80a507_15.conduct = .yes ∧ e.refutes check_12abdb80a507_15.conduct = .no) ∧
    (review check_12abdb80a507_15 e = absent check_12abdb80a507_15.mode ↔ eligible check_12abdb80a507_15 e ∧
      e.confirms check_12abdb80a507_15.conduct = .no ∧ e.refutes check_12abdb80a507_15.conduct = .yes) ∧
    (review check_12abdb80a507_15 e = .conflict ↔ eligible check_12abdb80a507_15 e ∧
      e.confirms check_12abdb80a507_15.conduct = .yes ∧ e.refutes check_12abdb80a507_15.conduct = .yes) :=
  outcomes check_12abdb80a507_15 e
example : tests check_12abdb80a507_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十九条（节选）　市政河道和河道沿线、公共用地的裸露地面及其他城镇裸露地面，有关部门应当按照规划组织实施绿化或者透水铺装。
应为事项正反记录核对
-/
def check_1f8d1c09cb9c_19 : Rule :=
  ⟨"市政河道和河道沿线、公共用地的裸露地面及其他城镇裸露地面，有关部门", .duty, "按照规划组织实施绿化或者透水铺装"⟩
theorem rule_1f8d1c09cb9c_19 (e : Evidence) :
    (review check_1f8d1c09cb9c_19 e = present check_1f8d1c09cb9c_19.mode ↔ eligible check_1f8d1c09cb9c_19 e ∧
      e.confirms check_1f8d1c09cb9c_19.conduct = .yes ∧ e.refutes check_1f8d1c09cb9c_19.conduct = .no) ∧
    (review check_1f8d1c09cb9c_19 e = absent check_1f8d1c09cb9c_19.mode ↔ eligible check_1f8d1c09cb9c_19 e ∧
      e.confirms check_1f8d1c09cb9c_19.conduct = .no ∧ e.refutes check_1f8d1c09cb9c_19.conduct = .yes) ∧
    (review check_1f8d1c09cb9c_19 e = .conflict ↔ eligible check_1f8d1c09cb9c_19 e ∧
      e.confirms check_1f8d1c09cb9c_19.conduct = .yes ∧ e.refutes check_1f8d1c09cb9c_19.conduct = .yes) :=
  outcomes check_1f8d1c09cb9c_19 e
example : tests check_1f8d1c09cb9c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十四条（节选）　开展早期教育指导活动不得挤占幼儿园的保育教育资源。
禁止事项正反记录核对
-/
def check_a2ace94286c2_34 : Rule :=
  ⟨"开展早期教育指导活动", .ban, "挤占幼儿园的保育教育资源"⟩
theorem rule_a2ace94286c2_34 (e : Evidence) :
    (review check_a2ace94286c2_34 e = present check_a2ace94286c2_34.mode ↔ eligible check_a2ace94286c2_34 e ∧
      e.confirms check_a2ace94286c2_34.conduct = .yes ∧ e.refutes check_a2ace94286c2_34.conduct = .no) ∧
    (review check_a2ace94286c2_34 e = absent check_a2ace94286c2_34.mode ↔ eligible check_a2ace94286c2_34 e ∧
      e.confirms check_a2ace94286c2_34.conduct = .no ∧ e.refutes check_a2ace94286c2_34.conduct = .yes) ∧
    (review check_a2ace94286c2_34 e = .conflict ↔ eligible check_a2ace94286c2_34 e ∧
      e.confirms check_a2ace94286c2_34.conduct = .yes ∧ e.refutes check_a2ace94286c2_34.conduct = .yes) :=
  outcomes check_a2ace94286c2_34 e
example : tests check_a2ace94286c2_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十八条（节选）　各级人民政府及其有关部门、群众团体应当通过多种途径开展妇女岗位培训、职业技能和实用技术培训，拓展妇女就业渠道，促进妇女平等就业，鼓励、支持妇女自主创业。
应为事项正反记录核对
-/
def check_aecad8dee743_18 : Rule :=
  ⟨"各级人民政府及其有关部门、群众团体", .duty, "通过多种途径开展妇女岗位培训、职业技能和实用技术培训，拓展妇女就业渠道，促进妇女平等就业，鼓励、支持妇女自主创业"⟩
theorem rule_aecad8dee743_18 (e : Evidence) :
    (review check_aecad8dee743_18 e = present check_aecad8dee743_18.mode ↔ eligible check_aecad8dee743_18 e ∧
      e.confirms check_aecad8dee743_18.conduct = .yes ∧ e.refutes check_aecad8dee743_18.conduct = .no) ∧
    (review check_aecad8dee743_18 e = absent check_aecad8dee743_18.mode ↔ eligible check_aecad8dee743_18 e ∧
      e.confirms check_aecad8dee743_18.conduct = .no ∧ e.refutes check_aecad8dee743_18.conduct = .yes) ∧
    (review check_aecad8dee743_18 e = .conflict ↔ eligible check_aecad8dee743_18 e ∧
      e.confirms check_aecad8dee743_18.conduct = .yes ∧ e.refutes check_aecad8dee743_18.conduct = .yes) :=
  outcomes check_aecad8dee743_18 e
example : tests check_aecad8dee743_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十四条（节选）　对侵犯老年人权益的案件,人民法院应当优先立案、优先审判、优先执行。
应为事项正反记录核对
-/
def check_18ac2ae92b39_24 : Rule :=
  ⟨"对侵犯老年人权益的案件,人民法院", .duty, "优先立案、优先审判、优先执行"⟩
theorem rule_18ac2ae92b39_24 (e : Evidence) :
    (review check_18ac2ae92b39_24 e = present check_18ac2ae92b39_24.mode ↔ eligible check_18ac2ae92b39_24 e ∧
      e.confirms check_18ac2ae92b39_24.conduct = .yes ∧ e.refutes check_18ac2ae92b39_24.conduct = .no) ∧
    (review check_18ac2ae92b39_24 e = absent check_18ac2ae92b39_24.mode ↔ eligible check_18ac2ae92b39_24 e ∧
      e.confirms check_18ac2ae92b39_24.conduct = .no ∧ e.refutes check_18ac2ae92b39_24.conduct = .yes) ∧
    (review check_18ac2ae92b39_24 e = .conflict ↔ eligible check_18ac2ae92b39_24 e ∧
      e.confirms check_18ac2ae92b39_24.conduct = .yes ∧ e.refutes check_18ac2ae92b39_24.conduct = .yes) :=
  outcomes check_18ac2ae92b39_24 e
example : tests check_18ac2ae92b39_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十条（节选）　对政府重点投资项目以及其他涉及社会公共利益的重大建设项目，审计机关可以对其建设管理情况实施跟踪审计。
可选事项正反记录核对
-/
def check_f4da8b1917eb_20 : Rule :=
  ⟨"对政府重点投资项目以及其他涉及社会公共利益的重大建设项目，审计机关", .choice, "对其建设管理情况实施跟踪审计"⟩
theorem rule_f4da8b1917eb_20 (e : Evidence) :
    (review check_f4da8b1917eb_20 e = present check_f4da8b1917eb_20.mode ↔ eligible check_f4da8b1917eb_20 e ∧
      e.confirms check_f4da8b1917eb_20.conduct = .yes ∧ e.refutes check_f4da8b1917eb_20.conduct = .no) ∧
    (review check_f4da8b1917eb_20 e = absent check_f4da8b1917eb_20.mode ↔ eligible check_f4da8b1917eb_20 e ∧
      e.confirms check_f4da8b1917eb_20.conduct = .no ∧ e.refutes check_f4da8b1917eb_20.conduct = .yes) ∧
    (review check_f4da8b1917eb_20 e = .conflict ↔ eligible check_f4da8b1917eb_20 e ∧
      e.confirms check_f4da8b1917eb_20.conduct = .yes ∧ e.refutes check_f4da8b1917eb_20.conduct = .yes) :=
  outcomes check_f4da8b1917eb_20 e
example : tests check_f4da8b1917eb_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十九条（节选）　志愿服务对象可以根据实际情况和自身条件,为参加志愿服务的志愿者提供开展志愿服务所必需的专项服务培训和必要的物质保障。
可选事项正反记录核对
-/
def check_7c01f934b1eb_19 : Rule :=
  ⟨"志愿服务对象", .choice, "根据实际情况和自身条件,为参加志愿服务的志愿者提供开展志愿服务所必需的专项服务培训和必要的物质保障"⟩
theorem rule_7c01f934b1eb_19 (e : Evidence) :
    (review check_7c01f934b1eb_19 e = present check_7c01f934b1eb_19.mode ↔ eligible check_7c01f934b1eb_19 e ∧
      e.confirms check_7c01f934b1eb_19.conduct = .yes ∧ e.refutes check_7c01f934b1eb_19.conduct = .no) ∧
    (review check_7c01f934b1eb_19 e = absent check_7c01f934b1eb_19.mode ↔ eligible check_7c01f934b1eb_19 e ∧
      e.confirms check_7c01f934b1eb_19.conduct = .no ∧ e.refutes check_7c01f934b1eb_19.conduct = .yes) ∧
    (review check_7c01f934b1eb_19 e = .conflict ↔ eligible check_7c01f934b1eb_19 e ∧
      e.confirms check_7c01f934b1eb_19.conduct = .yes ∧ e.refutes check_7c01f934b1eb_19.conduct = .yes) :=
  outcomes check_7c01f934b1eb_19 e
example : tests check_7c01f934b1eb_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十五条（节选）　房屋使用安全责任人应当按照要求做好相关的维护、管理工作。
应为事项正反记录核对
-/
def check_967f3f687f43_15 : Rule :=
  ⟨"房屋使用安全责任人", .duty, "按照要求做好相关的维护、管理工作"⟩
theorem rule_967f3f687f43_15 (e : Evidence) :
    (review check_967f3f687f43_15 e = present check_967f3f687f43_15.mode ↔ eligible check_967f3f687f43_15 e ∧
      e.confirms check_967f3f687f43_15.conduct = .yes ∧ e.refutes check_967f3f687f43_15.conduct = .no) ∧
    (review check_967f3f687f43_15 e = absent check_967f3f687f43_15.mode ↔ eligible check_967f3f687f43_15 e ∧
      e.confirms check_967f3f687f43_15.conduct = .no ∧ e.refutes check_967f3f687f43_15.conduct = .yes) ∧
    (review check_967f3f687f43_15 e = .conflict ↔ eligible check_967f3f687f43_15 e ∧
      e.confirms check_967f3f687f43_15.conduct = .yes ∧ e.refutes check_967f3f687f43_15.conduct = .yes) :=
  outcomes check_967f3f687f43_15 e
example : tests check_967f3f687f43_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第三条（节选）　执法机关和执法人员依法履行职责时，必须以事实为依据，以法律为准绳，严格执法，确保执法活动合法、公正。
应为事项正反记录核对
-/
def check_10df6be815cc_3 : Rule :=
  ⟨"执法机关和执法人员依法履行职责时，", .duty, "以事实为依据，以法律为准绳，严格执法，确保执法活动合法、公正"⟩
theorem rule_10df6be815cc_3 (e : Evidence) :
    (review check_10df6be815cc_3 e = present check_10df6be815cc_3.mode ↔ eligible check_10df6be815cc_3 e ∧
      e.confirms check_10df6be815cc_3.conduct = .yes ∧ e.refutes check_10df6be815cc_3.conduct = .no) ∧
    (review check_10df6be815cc_3 e = absent check_10df6be815cc_3.mode ↔ eligible check_10df6be815cc_3 e ∧
      e.confirms check_10df6be815cc_3.conduct = .no ∧ e.refutes check_10df6be815cc_3.conduct = .yes) ∧
    (review check_10df6be815cc_3 e = .conflict ↔ eligible check_10df6be815cc_3 e ∧
      e.confirms check_10df6be815cc_3.conduct = .yes ∧ e.refutes check_10df6be815cc_3.conduct = .yes) :=
  outcomes check_10df6be815cc_3 e
example : tests check_10df6be815cc_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十九条（节选）　景区内从事经营活动的单位和个人不得围追兜售或者拦截、围堵车辆强行揽客。
禁止事项正反记录核对
-/
def check_bf7935d78eee_39 : Rule :=
  ⟨"景区内从事经营活动的单位和个人", .ban, "围追兜售或者拦截、围堵车辆强行揽客"⟩
theorem rule_bf7935d78eee_39 (e : Evidence) :
    (review check_bf7935d78eee_39 e = present check_bf7935d78eee_39.mode ↔ eligible check_bf7935d78eee_39 e ∧
      e.confirms check_bf7935d78eee_39.conduct = .yes ∧ e.refutes check_bf7935d78eee_39.conduct = .no) ∧
    (review check_bf7935d78eee_39 e = absent check_bf7935d78eee_39.mode ↔ eligible check_bf7935d78eee_39 e ∧
      e.confirms check_bf7935d78eee_39.conduct = .no ∧ e.refutes check_bf7935d78eee_39.conduct = .yes) ∧
    (review check_bf7935d78eee_39 e = .conflict ↔ eligible check_bf7935d78eee_39 e ∧
      e.confirms check_bf7935d78eee_39.conduct = .yes ∧ e.refutes check_bf7935d78eee_39.conduct = .yes) :=
  outcomes check_bf7935d78eee_39 e
example : tests check_bf7935d78eee_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十九条（节选）　在森林防火期，森林防火指挥机构、森林防火组织、森林经营管理者应当实行昼夜值班制度、岗位待命制度、报告制度、日常巡查制度、监督检查制度。
应为事项正反记录核对
-/
def check_2dab0be2905e_19 : Rule :=
  ⟨"在森林防火期，森林防火指挥机构、森林防火组织、森林经营管理者", .duty, "实行昼夜值班制度、岗位待命制度、报告制度、日常巡查制度、监督检查制度"⟩
theorem rule_2dab0be2905e_19 (e : Evidence) :
    (review check_2dab0be2905e_19 e = present check_2dab0be2905e_19.mode ↔ eligible check_2dab0be2905e_19 e ∧
      e.confirms check_2dab0be2905e_19.conduct = .yes ∧ e.refutes check_2dab0be2905e_19.conduct = .no) ∧
    (review check_2dab0be2905e_19 e = absent check_2dab0be2905e_19.mode ↔ eligible check_2dab0be2905e_19 e ∧
      e.confirms check_2dab0be2905e_19.conduct = .no ∧ e.refutes check_2dab0be2905e_19.conduct = .yes) ∧
    (review check_2dab0be2905e_19 e = .conflict ↔ eligible check_2dab0be2905e_19 e ∧
      e.confirms check_2dab0be2905e_19.conduct = .yes ∧ e.refutes check_2dab0be2905e_19.conduct = .yes) :=
  outcomes check_2dab0be2905e_19 e
example : tests check_2dab0be2905e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十八条（节选）　河道主管机关应当根据河道的水情、汛情和河道整治等需要适时公布禁采期。
应为事项正反记录核对
-/
def check_a4849ce809c9_38 : Rule :=
  ⟨"河道主管机关", .duty, "根据河道的水情、汛情和河道整治等需要适时公布禁采期"⟩
theorem rule_a4849ce809c9_38 (e : Evidence) :
    (review check_a4849ce809c9_38 e = present check_a4849ce809c9_38.mode ↔ eligible check_a4849ce809c9_38 e ∧
      e.confirms check_a4849ce809c9_38.conduct = .yes ∧ e.refutes check_a4849ce809c9_38.conduct = .no) ∧
    (review check_a4849ce809c9_38 e = absent check_a4849ce809c9_38.mode ↔ eligible check_a4849ce809c9_38 e ∧
      e.confirms check_a4849ce809c9_38.conduct = .no ∧ e.refutes check_a4849ce809c9_38.conduct = .yes) ∧
    (review check_a4849ce809c9_38 e = .conflict ↔ eligible check_a4849ce809c9_38 e ∧
      e.confirms check_a4849ce809c9_38.conduct = .yes ∧ e.refutes check_a4849ce809c9_38.conduct = .yes) :=
  outcomes check_a4849ce809c9_38 e
example : tests check_a4849ce809c9_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十三条（节选）　围填海活动应当执行法律、法规和国家有关规定。
应为事项正反记录核对
-/
def check_c4af96de9cfd_23 : Rule :=
  ⟨"围填海活动", .duty, "执行法律、法规和国家有关规定"⟩
theorem rule_c4af96de9cfd_23 (e : Evidence) :
    (review check_c4af96de9cfd_23 e = present check_c4af96de9cfd_23.mode ↔ eligible check_c4af96de9cfd_23 e ∧
      e.confirms check_c4af96de9cfd_23.conduct = .yes ∧ e.refutes check_c4af96de9cfd_23.conduct = .no) ∧
    (review check_c4af96de9cfd_23 e = absent check_c4af96de9cfd_23.mode ↔ eligible check_c4af96de9cfd_23 e ∧
      e.confirms check_c4af96de9cfd_23.conduct = .no ∧ e.refutes check_c4af96de9cfd_23.conduct = .yes) ∧
    (review check_c4af96de9cfd_23 e = .conflict ↔ eligible check_c4af96de9cfd_23 e ∧
      e.confirms check_c4af96de9cfd_23.conduct = .yes ∧ e.refutes check_c4af96de9cfd_23.conduct = .yes) :=
  outcomes check_c4af96de9cfd_23 e
example : tests check_c4af96de9cfd_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十七条（节选）　在禁渔区或者禁渔期内销售非法捕捞的渔获物的,渔业、市场监管等主管部门应当及时调查处理。
应为事项正反记录核对
-/
def check_0072a0012f50_47 : Rule :=
  ⟨"在禁渔区或者禁渔期内销售非法捕捞的渔获物的,渔业、市场监管等主管部门", .duty, "及时调查处理"⟩
theorem rule_0072a0012f50_47 (e : Evidence) :
    (review check_0072a0012f50_47 e = present check_0072a0012f50_47.mode ↔ eligible check_0072a0012f50_47 e ∧
      e.confirms check_0072a0012f50_47.conduct = .yes ∧ e.refutes check_0072a0012f50_47.conduct = .no) ∧
    (review check_0072a0012f50_47 e = absent check_0072a0012f50_47.mode ↔ eligible check_0072a0012f50_47 e ∧
      e.confirms check_0072a0012f50_47.conduct = .no ∧ e.refutes check_0072a0012f50_47.conduct = .yes) ∧
    (review check_0072a0012f50_47 e = .conflict ↔ eligible check_0072a0012f50_47 e ∧
      e.confirms check_0072a0012f50_47.conduct = .yes ∧ e.refutes check_0072a0012f50_47.conduct = .yes) :=
  outcomes check_0072a0012f50_47 e
example : tests check_0072a0012f50_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十条（节选）　业主、物业使用人应当依照法律、法规和规章的规定以及管理规约的约定，按照规划用途安全、合理使用物业。
应为事项正反记录核对
-/
def check_8eaa158c8689_70 : Rule :=
  ⟨"业主、物业使用人", .duty, "依照法律、法规和规章的规定以及管理规约的约定，按照规划用途安全、合理使用物业"⟩
theorem rule_8eaa158c8689_70 (e : Evidence) :
    (review check_8eaa158c8689_70 e = present check_8eaa158c8689_70.mode ↔ eligible check_8eaa158c8689_70 e ∧
      e.confirms check_8eaa158c8689_70.conduct = .yes ∧ e.refutes check_8eaa158c8689_70.conduct = .no) ∧
    (review check_8eaa158c8689_70 e = absent check_8eaa158c8689_70.mode ↔ eligible check_8eaa158c8689_70 e ∧
      e.confirms check_8eaa158c8689_70.conduct = .no ∧ e.refutes check_8eaa158c8689_70.conduct = .yes) ∧
    (review check_8eaa158c8689_70 e = .conflict ↔ eligible check_8eaa158c8689_70 e ∧
      e.confirms check_8eaa158c8689_70.conduct = .yes ∧ e.refutes check_8eaa158c8689_70.conduct = .yes) :=
  outcomes check_8eaa158c8689_70 e
example : tests check_8eaa158c8689_70 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三条（节选）　科技创新工作应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，强化科技自立自强战略支撑，激发各类创新主体活力，构建科学研究、技术创新、成果产业化贯通融合的全过程创新生态链。
应为事项正反记录核对
-/
def check_ab0717cf7995_3 : Rule :=
  ⟨"科技创新工作", .duty, "面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，强化科技自立自强战略支撑，激发各类创新主体活力，构建科学研究、技术创新、成果产业化贯通融合的全过程创新生态链"⟩
theorem rule_ab0717cf7995_3 (e : Evidence) :
    (review check_ab0717cf7995_3 e = present check_ab0717cf7995_3.mode ↔ eligible check_ab0717cf7995_3 e ∧
      e.confirms check_ab0717cf7995_3.conduct = .yes ∧ e.refutes check_ab0717cf7995_3.conduct = .no) ∧
    (review check_ab0717cf7995_3 e = absent check_ab0717cf7995_3.mode ↔ eligible check_ab0717cf7995_3 e ∧
      e.confirms check_ab0717cf7995_3.conduct = .no ∧ e.refutes check_ab0717cf7995_3.conduct = .yes) ∧
    (review check_ab0717cf7995_3 e = .conflict ↔ eligible check_ab0717cf7995_3 e ∧
      e.confirms check_ab0717cf7995_3.conduct = .yes ∧ e.refutes check_ab0717cf7995_3.conduct = .yes) :=
  outcomes check_ab0717cf7995_3 e
example : tests check_ab0717cf7995_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十六条（节选）　红十字会的财产受法律保护，任何组织和个人不得私分、挪用、截留或者侵占。
禁止事项正反记录核对
-/
def check_f178e0000861_26 : Rule :=
  ⟨"红十字会的财产受法律保护，任何组织和个人", .ban, "私分、挪用、截留或者侵占"⟩
theorem rule_f178e0000861_26 (e : Evidence) :
    (review check_f178e0000861_26 e = present check_f178e0000861_26.mode ↔ eligible check_f178e0000861_26 e ∧
      e.confirms check_f178e0000861_26.conduct = .yes ∧ e.refutes check_f178e0000861_26.conduct = .no) ∧
    (review check_f178e0000861_26 e = absent check_f178e0000861_26.mode ↔ eligible check_f178e0000861_26 e ∧
      e.confirms check_f178e0000861_26.conduct = .no ∧ e.refutes check_f178e0000861_26.conduct = .yes) ∧
    (review check_f178e0000861_26 e = .conflict ↔ eligible check_f178e0000861_26 e ∧
      e.confirms check_f178e0000861_26.conduct = .yes ∧ e.refutes check_f178e0000861_26.conduct = .yes) :=
  outcomes check_f178e0000861_26 e
example : tests check_f178e0000861_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十五条（节选）　对建设工程竣工规划核实合格的项目，自然资源和规划部门应当及时告知查处机关并推送相关核实证件、图纸等电子档案。
应为事项正反记录核对
-/
def check_c24146af72c0_15 : Rule :=
  ⟨"对建设工程竣工规划核实合格的项目，自然资源和规划部门", .duty, "及时告知查处机关并推送相关核实证件、图纸等电子档案"⟩
theorem rule_c24146af72c0_15 (e : Evidence) :
    (review check_c24146af72c0_15 e = present check_c24146af72c0_15.mode ↔ eligible check_c24146af72c0_15 e ∧
      e.confirms check_c24146af72c0_15.conduct = .yes ∧ e.refutes check_c24146af72c0_15.conduct = .no) ∧
    (review check_c24146af72c0_15 e = absent check_c24146af72c0_15.mode ↔ eligible check_c24146af72c0_15 e ∧
      e.confirms check_c24146af72c0_15.conduct = .no ∧ e.refutes check_c24146af72c0_15.conduct = .yes) ∧
    (review check_c24146af72c0_15 e = .conflict ↔ eligible check_c24146af72c0_15 e ∧
      e.confirms check_c24146af72c0_15.conduct = .yes ∧ e.refutes check_c24146af72c0_15.conduct = .yes) :=
  outcomes check_c24146af72c0_15 e
example : tests check_c24146af72c0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二十七条（节选）　市人民政府和各部门、各单位应当严格按照经市人民代表大会批准的预算执行，自觉接受市人民代表大会常务委员会对预算执行情况的监督，及时、全面、真实报告预算执行情况。
应为事项正反记录核对
-/
def check_b6efe121ab1a_27 : Rule :=
  ⟨"市人民政府和各部门、各单位", .duty, "严格按照经市人民代表大会批准的预算执行，自觉接受市人民代表大会常务委员会对预算执行情况的监督，及时、全面、真实报告预算执行情况"⟩
theorem rule_b6efe121ab1a_27 (e : Evidence) :
    (review check_b6efe121ab1a_27 e = present check_b6efe121ab1a_27.mode ↔ eligible check_b6efe121ab1a_27 e ∧
      e.confirms check_b6efe121ab1a_27.conduct = .yes ∧ e.refutes check_b6efe121ab1a_27.conduct = .no) ∧
    (review check_b6efe121ab1a_27 e = absent check_b6efe121ab1a_27.mode ↔ eligible check_b6efe121ab1a_27 e ∧
      e.confirms check_b6efe121ab1a_27.conduct = .no ∧ e.refutes check_b6efe121ab1a_27.conduct = .yes) ∧
    (review check_b6efe121ab1a_27 e = .conflict ↔ eligible check_b6efe121ab1a_27 e ∧
      e.confirms check_b6efe121ab1a_27.conduct = .yes ∧ e.refutes check_b6efe121ab1a_27.conduct = .yes) :=
  outcomes check_b6efe121ab1a_27 e
example : tests check_b6efe121ab1a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十一条（节选）　对分期支付资金的项目，财政部门应当根据项目实施进度、绩效目标执行以及相关措施落实情况拨付预算资金。
应为事项正反记录核对
-/
def check_a4cb8e30f921_21 : Rule :=
  ⟨"对分期支付资金的项目，财政部门", .duty, "根据项目实施进度、绩效目标执行以及相关措施落实情况拨付预算资金"⟩
theorem rule_a4cb8e30f921_21 (e : Evidence) :
    (review check_a4cb8e30f921_21 e = present check_a4cb8e30f921_21.mode ↔ eligible check_a4cb8e30f921_21 e ∧
      e.confirms check_a4cb8e30f921_21.conduct = .yes ∧ e.refutes check_a4cb8e30f921_21.conduct = .no) ∧
    (review check_a4cb8e30f921_21 e = absent check_a4cb8e30f921_21.mode ↔ eligible check_a4cb8e30f921_21 e ∧
      e.confirms check_a4cb8e30f921_21.conduct = .no ∧ e.refutes check_a4cb8e30f921_21.conduct = .yes) ∧
    (review check_a4cb8e30f921_21 e = .conflict ↔ eligible check_a4cb8e30f921_21 e ∧
      e.confirms check_a4cb8e30f921_21.conduct = .yes ∧ e.refutes check_a4cb8e30f921_21.conduct = .yes) :=
  outcomes check_a4cb8e30f921_21 e
example : tests check_a4cb8e30f921_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
