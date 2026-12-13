import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第七条（节选）　需要常务委员会作出决定、决议或者提请常委会审议后方能实施或者上报审批的重大事项，市人民政府、市中级人民法院和市人民检察院不得先行组织实施或者上报审批。
禁止事项正反记录核对
-/
def check_632d27a5ca05_7 : Rule :=
  ⟨"需要常务委员会作出决定、决议或者提请常委会审议后方能实施或者上报审批的重大事项，市人民政府、市中级人民法院和市人民检察院", .ban, "先行组织实施或者上报审批"⟩
theorem rule_632d27a5ca05_7 (e : Evidence) :
    (review check_632d27a5ca05_7 e = present check_632d27a5ca05_7.mode ↔ eligible check_632d27a5ca05_7 e ∧
      e.confirms check_632d27a5ca05_7.conduct = .yes ∧ e.refutes check_632d27a5ca05_7.conduct = .no) ∧
    (review check_632d27a5ca05_7 e = absent check_632d27a5ca05_7.mode ↔ eligible check_632d27a5ca05_7 e ∧
      e.confirms check_632d27a5ca05_7.conduct = .no ∧ e.refutes check_632d27a5ca05_7.conduct = .yes) ∧
    (review check_632d27a5ca05_7 e = .conflict ↔ eligible check_632d27a5ca05_7 e ∧
      e.confirms check_632d27a5ca05_7.conduct = .yes ∧ e.refutes check_632d27a5ca05_7.conduct = .yes) :=
  outcomes check_632d27a5ca05_7 e
example : tests check_632d27a5ca05_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第十八条（节选）　住房租赁经纪机构、住房租赁企业应当在经营场所醒目位置、网络服务端如实公示本企业开业信息、服务规范和标准等。
应为事项正反记录核对
-/
def check_ced654bb83db_18 : Rule :=
  ⟨"住房租赁经纪机构、住房租赁企业", .duty, "在经营场所醒目位置、网络服务端如实公示本企业开业信息、服务规范和标准等"⟩
theorem rule_ced654bb83db_18 (e : Evidence) :
    (review check_ced654bb83db_18 e = present check_ced654bb83db_18.mode ↔ eligible check_ced654bb83db_18 e ∧
      e.confirms check_ced654bb83db_18.conduct = .yes ∧ e.refutes check_ced654bb83db_18.conduct = .no) ∧
    (review check_ced654bb83db_18 e = absent check_ced654bb83db_18.mode ↔ eligible check_ced654bb83db_18 e ∧
      e.confirms check_ced654bb83db_18.conduct = .no ∧ e.refutes check_ced654bb83db_18.conduct = .yes) ∧
    (review check_ced654bb83db_18 e = .conflict ↔ eligible check_ced654bb83db_18 e ∧
      e.confirms check_ced654bb83db_18.conduct = .yes ∧ e.refutes check_ced654bb83db_18.conduct = .yes) :=
  outcomes check_ced654bb83db_18 e
example : tests check_ced654bb83db_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第三条（节选）　中学、小学的规划和建设，县级以上人民政府应当根据有关法律、法规，按照教育事业发展规划和国土空间总体规划合理布局，逐步实施。
应为事项正反记录核对
-/
def check_787828abf0e3_3 : Rule :=
  ⟨"中学、小学的规划和建设，县级以上人民政府", .duty, "根据有关法律、法规，按照教育事业发展规划和国土空间总体规划合理布局，逐步实施"⟩
theorem rule_787828abf0e3_3 (e : Evidence) :
    (review check_787828abf0e3_3 e = present check_787828abf0e3_3.mode ↔ eligible check_787828abf0e3_3 e ∧
      e.confirms check_787828abf0e3_3.conduct = .yes ∧ e.refutes check_787828abf0e3_3.conduct = .no) ∧
    (review check_787828abf0e3_3 e = absent check_787828abf0e3_3.mode ↔ eligible check_787828abf0e3_3 e ∧
      e.confirms check_787828abf0e3_3.conduct = .no ∧ e.refutes check_787828abf0e3_3.conduct = .yes) ∧
    (review check_787828abf0e3_3 e = .conflict ↔ eligible check_787828abf0e3_3 e ∧
      e.confirms check_787828abf0e3_3.conduct = .yes ∧ e.refutes check_787828abf0e3_3.conduct = .yes) :=
  outcomes check_787828abf0e3_3 e
example : tests check_787828abf0e3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二十四条（节选）　办法应当明确禁钓期、钓具、钓法、钓饵以及钓获物种类、规格、数量等。
应为事项正反记录核对
-/
def check_2ff558437581_24 : Rule :=
  ⟨"办法", .duty, "明确禁钓期、钓具、钓法、钓饵以及钓获物种类、规格、数量等"⟩
theorem rule_2ff558437581_24 (e : Evidence) :
    (review check_2ff558437581_24 e = present check_2ff558437581_24.mode ↔ eligible check_2ff558437581_24 e ∧
      e.confirms check_2ff558437581_24.conduct = .yes ∧ e.refutes check_2ff558437581_24.conduct = .no) ∧
    (review check_2ff558437581_24 e = absent check_2ff558437581_24.mode ↔ eligible check_2ff558437581_24 e ∧
      e.confirms check_2ff558437581_24.conduct = .no ∧ e.refutes check_2ff558437581_24.conduct = .yes) ∧
    (review check_2ff558437581_24 e = .conflict ↔ eligible check_2ff558437581_24 e ∧
      e.confirms check_2ff558437581_24.conduct = .yes ∧ e.refutes check_2ff558437581_24.conduct = .yes) :=
  outcomes check_2ff558437581_24 e
example : tests check_2ff558437581_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第六条（节选）　城市公共供水设施应当与城市发展同步规划，与开发建设同步实施，与所依附的道路、桥涵等建设工程同步设计、同步施工、同步竣工验收。
应为事项正反记录核对
-/
def check_22bbf3183a68_6 : Rule :=
  ⟨"城市公共供水设施", .duty, "与城市发展同步规划，与开发建设同步实施，与所依附的道路、桥涵等建设工程同步设计、同步施工、同步竣工验收"⟩
theorem rule_22bbf3183a68_6 (e : Evidence) :
    (review check_22bbf3183a68_6 e = present check_22bbf3183a68_6.mode ↔ eligible check_22bbf3183a68_6 e ∧
      e.confirms check_22bbf3183a68_6.conduct = .yes ∧ e.refutes check_22bbf3183a68_6.conduct = .no) ∧
    (review check_22bbf3183a68_6 e = absent check_22bbf3183a68_6.mode ↔ eligible check_22bbf3183a68_6 e ∧
      e.confirms check_22bbf3183a68_6.conduct = .no ∧ e.refutes check_22bbf3183a68_6.conduct = .yes) ∧
    (review check_22bbf3183a68_6 e = .conflict ↔ eligible check_22bbf3183a68_6 e ∧
      e.confirms check_22bbf3183a68_6.conduct = .yes ∧ e.refutes check_22bbf3183a68_6.conduct = .yes) :=
  outcomes check_22bbf3183a68_6 e
example : tests check_22bbf3183a68_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第二十九条（节选）　携带犬只乘坐小型出租汽车的，应当征得出租汽车驾驶人和同车乘客同意。
应为事项正反记录核对
-/
def check_36189ff49cb2_29 : Rule :=
  ⟨"携带犬只乘坐小型出租汽车的，", .duty, "征得出租汽车驾驶人和同车乘客同意"⟩
theorem rule_36189ff49cb2_29 (e : Evidence) :
    (review check_36189ff49cb2_29 e = present check_36189ff49cb2_29.mode ↔ eligible check_36189ff49cb2_29 e ∧
      e.confirms check_36189ff49cb2_29.conduct = .yes ∧ e.refutes check_36189ff49cb2_29.conduct = .no) ∧
    (review check_36189ff49cb2_29 e = absent check_36189ff49cb2_29.mode ↔ eligible check_36189ff49cb2_29 e ∧
      e.confirms check_36189ff49cb2_29.conduct = .no ∧ e.refutes check_36189ff49cb2_29.conduct = .yes) ∧
    (review check_36189ff49cb2_29 e = .conflict ↔ eligible check_36189ff49cb2_29 e ∧
      e.confirms check_36189ff49cb2_29.conduct = .yes ∧ e.refutes check_36189ff49cb2_29.conduct = .yes) :=
  outcomes check_36189ff49cb2_29 e
example : tests check_36189ff49cb2_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十二条（节选）　签订物业服务合同时，应当将生活垃圾分类投放服务作为环境卫生服务的内容进行约定。
应为事项正反记录核对
-/
def check_2e9920133357_22 : Rule :=
  ⟨"签订物业服务合同时，", .duty, "将生活垃圾分类投放服务作为环境卫生服务的内容进行约定"⟩
theorem rule_2e9920133357_22 (e : Evidence) :
    (review check_2e9920133357_22 e = present check_2e9920133357_22.mode ↔ eligible check_2e9920133357_22 e ∧
      e.confirms check_2e9920133357_22.conduct = .yes ∧ e.refutes check_2e9920133357_22.conduct = .no) ∧
    (review check_2e9920133357_22 e = absent check_2e9920133357_22.mode ↔ eligible check_2e9920133357_22 e ∧
      e.confirms check_2e9920133357_22.conduct = .no ∧ e.refutes check_2e9920133357_22.conduct = .yes) ∧
    (review check_2e9920133357_22 e = .conflict ↔ eligible check_2e9920133357_22 e ∧
      e.confirms check_2e9920133357_22.conduct = .yes ∧ e.refutes check_2e9920133357_22.conduct = .yes) :=
  outcomes check_2e9920133357_22 e
example : tests check_2e9920133357_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第五条（节选）　既有居住区体育设施未达到本条规定标准的，县级人民政府应当采取购买、置换、租赁等方式，利用旧厂房、仓库、架空层、空闲地、空闲设施等闲置资源，统筹配套建设全民健身设施。
应为事项正反记录核对
-/
def check_1ff56ce39906_5 : Rule :=
  ⟨"既有居住区体育设施未达到本条规定标准的，县级人民政府", .duty, "采取购买、置换、租赁等方式，利用旧厂房、仓库、架空层、空闲地、空闲设施等闲置资源，统筹配套建设全民健身设施"⟩
theorem rule_1ff56ce39906_5 (e : Evidence) :
    (review check_1ff56ce39906_5 e = present check_1ff56ce39906_5.mode ↔ eligible check_1ff56ce39906_5 e ∧
      e.confirms check_1ff56ce39906_5.conduct = .yes ∧ e.refutes check_1ff56ce39906_5.conduct = .no) ∧
    (review check_1ff56ce39906_5 e = absent check_1ff56ce39906_5.mode ↔ eligible check_1ff56ce39906_5 e ∧
      e.confirms check_1ff56ce39906_5.conduct = .no ∧ e.refutes check_1ff56ce39906_5.conduct = .yes) ∧
    (review check_1ff56ce39906_5 e = .conflict ↔ eligible check_1ff56ce39906_5 e ∧
      e.confirms check_1ff56ce39906_5.conduct = .yes ∧ e.refutes check_1ff56ce39906_5.conduct = .yes) :=
  outcomes check_1ff56ce39906_5 e
example : tests check_1ff56ce39906_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第八条（节选）　重点项目应当通过公示、听证、专家评议等方式征求各方意见。
应为事项正反记录核对
-/
def check_de214a59729b_8 : Rule :=
  ⟨"重点项目", .duty, "通过公示、听证、专家评议等方式征求各方意见"⟩
theorem rule_de214a59729b_8 (e : Evidence) :
    (review check_de214a59729b_8 e = present check_de214a59729b_8.mode ↔ eligible check_de214a59729b_8 e ∧
      e.confirms check_de214a59729b_8.conduct = .yes ∧ e.refutes check_de214a59729b_8.conduct = .no) ∧
    (review check_de214a59729b_8 e = absent check_de214a59729b_8.mode ↔ eligible check_de214a59729b_8 e ∧
      e.confirms check_de214a59729b_8.conduct = .no ∧ e.refutes check_de214a59729b_8.conduct = .yes) ∧
    (review check_de214a59729b_8 e = .conflict ↔ eligible check_de214a59729b_8 e ∧
      e.confirms check_de214a59729b_8.conduct = .yes ∧ e.refutes check_de214a59729b_8.conduct = .yes) :=
  outcomes check_de214a59729b_8 e
example : tests check_de214a59729b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十九条（节选）　政府投资项目应当严格按照批准的设计、概算建设。
应为事项正反记录核对
-/
def check_de214a59729b_19 : Rule :=
  ⟨"政府投资项目", .duty, "严格按照批准的设计、概算建设"⟩
theorem rule_de214a59729b_19 (e : Evidence) :
    (review check_de214a59729b_19 e = present check_de214a59729b_19.mode ↔ eligible check_de214a59729b_19 e ∧
      e.confirms check_de214a59729b_19.conduct = .yes ∧ e.refutes check_de214a59729b_19.conduct = .no) ∧
    (review check_de214a59729b_19 e = absent check_de214a59729b_19.mode ↔ eligible check_de214a59729b_19 e ∧
      e.confirms check_de214a59729b_19.conduct = .no ∧ e.refutes check_de214a59729b_19.conduct = .yes) ∧
    (review check_de214a59729b_19 e = .conflict ↔ eligible check_de214a59729b_19 e ∧
      e.confirms check_de214a59729b_19.conduct = .yes ∧ e.refutes check_de214a59729b_19.conduct = .yes) :=
  outcomes check_de214a59729b_19 e
example : tests check_de214a59729b_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第二十三条（节选）　政府投资项目建设资金应当专户储存、专帐核算，按照基本建设财务制度和会计制度进行管理、监督。
应为事项正反记录核对
-/
def check_de214a59729b_23 : Rule :=
  ⟨"政府投资项目建设资金", .duty, "专户储存、专帐核算，按照基本建设财务制度和会计制度进行管理、监督"⟩
theorem rule_de214a59729b_23 (e : Evidence) :
    (review check_de214a59729b_23 e = present check_de214a59729b_23.mode ↔ eligible check_de214a59729b_23 e ∧
      e.confirms check_de214a59729b_23.conduct = .yes ∧ e.refutes check_de214a59729b_23.conduct = .no) ∧
    (review check_de214a59729b_23 e = absent check_de214a59729b_23.mode ↔ eligible check_de214a59729b_23 e ∧
      e.confirms check_de214a59729b_23.conduct = .no ∧ e.refutes check_de214a59729b_23.conduct = .yes) ∧
    (review check_de214a59729b_23 e = .conflict ↔ eligible check_de214a59729b_23 e ∧
      e.confirms check_de214a59729b_23.conduct = .yes ∧ e.refutes check_de214a59729b_23.conduct = .yes) :=
  outcomes check_de214a59729b_23 e
example : tests check_de214a59729b_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第六条（节选）　编制城镇详细规划应当在规划布局和建筑物的平面布置、形状、朝向等方面综合考虑民用建筑节能和建筑能源利用的要求。
应为事项正反记录核对
-/
def check_83ead596ad44_6 : Rule :=
  ⟨"编制城镇详细规划", .duty, "在规划布局和建筑物的平面布置、形状、朝向等方面综合考虑民用建筑节能和建筑能源利用的要求"⟩
theorem rule_83ead596ad44_6 (e : Evidence) :
    (review check_83ead596ad44_6 e = present check_83ead596ad44_6.mode ↔ eligible check_83ead596ad44_6 e ∧
      e.confirms check_83ead596ad44_6.conduct = .yes ∧ e.refutes check_83ead596ad44_6.conduct = .no) ∧
    (review check_83ead596ad44_6 e = absent check_83ead596ad44_6.mode ↔ eligible check_83ead596ad44_6 e ∧
      e.confirms check_83ead596ad44_6.conduct = .no ∧ e.refutes check_83ead596ad44_6.conduct = .yes) ∧
    (review check_83ead596ad44_6 e = .conflict ↔ eligible check_83ead596ad44_6 e ∧
      e.confirms check_83ead596ad44_6.conduct = .yes ∧ e.refutes check_83ead596ad44_6.conduct = .yes) :=
  outcomes check_83ead596ad44_6 e
example : tests check_83ead596ad44_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十三条（节选）　鼓励和引导农村村民自建住宅采用建筑节能措施，住房城乡建设主管部门应当加强指导。
应为事项正反记录核对
-/
def check_83ead596ad44_13 : Rule :=
  ⟨"鼓励和引导农村村民自建住宅采用建筑节能措施，住房城乡建设主管部门", .duty, "加强指导"⟩
theorem rule_83ead596ad44_13 (e : Evidence) :
    (review check_83ead596ad44_13 e = present check_83ead596ad44_13.mode ↔ eligible check_83ead596ad44_13 e ∧
      e.confirms check_83ead596ad44_13.conduct = .yes ∧ e.refutes check_83ead596ad44_13.conduct = .no) ∧
    (review check_83ead596ad44_13 e = absent check_83ead596ad44_13.mode ↔ eligible check_83ead596ad44_13 e ∧
      e.confirms check_83ead596ad44_13.conduct = .no ∧ e.refutes check_83ead596ad44_13.conduct = .yes) ∧
    (review check_83ead596ad44_13 e = .conflict ↔ eligible check_83ead596ad44_13 e ∧
      e.confirms check_83ead596ad44_13.conduct = .yes ∧ e.refutes check_83ead596ad44_13.conduct = .yes) :=
  outcomes check_83ead596ad44_13 e
example : tests check_83ead596ad44_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第三条（节选）　水库的建设、管理和保护应当坚持全面规划、合理开发、确保质量、综合利用、保护生态的方针。
应为事项正反记录核对
-/
def check_b13b2f2ff1ec_3 : Rule :=
  ⟨"水库的建设、管理和保护", .duty, "坚持全面规划、合理开发、确保质量、综合利用、保护生态的方针"⟩
theorem rule_b13b2f2ff1ec_3 (e : Evidence) :
    (review check_b13b2f2ff1ec_3 e = present check_b13b2f2ff1ec_3.mode ↔ eligible check_b13b2f2ff1ec_3 e ∧
      e.confirms check_b13b2f2ff1ec_3.conduct = .yes ∧ e.refutes check_b13b2f2ff1ec_3.conduct = .no) ∧
    (review check_b13b2f2ff1ec_3 e = absent check_b13b2f2ff1ec_3.mode ↔ eligible check_b13b2f2ff1ec_3 e ∧
      e.confirms check_b13b2f2ff1ec_3.conduct = .no ∧ e.refutes check_b13b2f2ff1ec_3.conduct = .yes) ∧
    (review check_b13b2f2ff1ec_3 e = .conflict ↔ eligible check_b13b2f2ff1ec_3 e ∧
      e.confirms check_b13b2f2ff1ec_3.conduct = .yes ∧ e.refutes check_b13b2f2ff1ec_3.conduct = .yes) :=
  outcomes check_b13b2f2ff1ec_3 e
example : tests check_b13b2f2ff1ec_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十条（节选）　确需对水体、水面进行整修或者利用的，应当依法办理相关手续。
应为事项正反记录核对
-/
def check_c73f9a51d1e1_20 : Rule :=
  ⟨"确需对水体、水面进行整修或者利用的，", .duty, "依法办理相关手续"⟩
theorem rule_c73f9a51d1e1_20 (e : Evidence) :
    (review check_c73f9a51d1e1_20 e = present check_c73f9a51d1e1_20.mode ↔ eligible check_c73f9a51d1e1_20 e ∧
      e.confirms check_c73f9a51d1e1_20.conduct = .yes ∧ e.refutes check_c73f9a51d1e1_20.conduct = .no) ∧
    (review check_c73f9a51d1e1_20 e = absent check_c73f9a51d1e1_20.mode ↔ eligible check_c73f9a51d1e1_20 e ∧
      e.confirms check_c73f9a51d1e1_20.conduct = .no ∧ e.refutes check_c73f9a51d1e1_20.conduct = .yes) ∧
    (review check_c73f9a51d1e1_20 e = .conflict ↔ eligible check_c73f9a51d1e1_20 e ∧
      e.confirms check_c73f9a51d1e1_20.conduct = .yes ∧ e.refutes check_c73f9a51d1e1_20.conduct = .yes) :=
  outcomes check_c73f9a51d1e1_20 e
example : tests check_c73f9a51d1e1_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十一条（节选）　对符合条件的补偿对象，县级人民政府林业主管部门应当按照年度兑现补偿。
应为事项正反记录核对
-/
def check_171765caf3f5_11 : Rule :=
  ⟨"对符合条件的补偿对象，县级人民政府林业主管部门", .duty, "按照年度兑现补偿"⟩
theorem rule_171765caf3f5_11 (e : Evidence) :
    (review check_171765caf3f5_11 e = present check_171765caf3f5_11.mode ↔ eligible check_171765caf3f5_11 e ∧
      e.confirms check_171765caf3f5_11.conduct = .yes ∧ e.refutes check_171765caf3f5_11.conduct = .no) ∧
    (review check_171765caf3f5_11 e = absent check_171765caf3f5_11.mode ↔ eligible check_171765caf3f5_11 e ∧
      e.confirms check_171765caf3f5_11.conduct = .no ∧ e.refutes check_171765caf3f5_11.conduct = .yes) ∧
    (review check_171765caf3f5_11 e = .conflict ↔ eligible check_171765caf3f5_11 e ∧
      e.confirms check_171765caf3f5_11.conduct = .yes ∧ e.refutes check_171765caf3f5_11.conduct = .yes) :=
  outcomes check_171765caf3f5_11 e
example : tests check_171765caf3f5_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第九条（节选）　社区建设应当根据社区工作实际，按照精简、高效的原则设置机构、核定编制，配备工作人员。
应为事项正反记录核对
-/
def check_9eca3a134421_9 : Rule :=
  ⟨"社区建设", .duty, "根据社区工作实际，按照精简、高效的原则设置机构、核定编制，配备工作人员"⟩
theorem rule_9eca3a134421_9 (e : Evidence) :
    (review check_9eca3a134421_9 e = present check_9eca3a134421_9.mode ↔ eligible check_9eca3a134421_9 e ∧
      e.confirms check_9eca3a134421_9.conduct = .yes ∧ e.refutes check_9eca3a134421_9.conduct = .no) ∧
    (review check_9eca3a134421_9 e = absent check_9eca3a134421_9.mode ↔ eligible check_9eca3a134421_9 e ∧
      e.confirms check_9eca3a134421_9.conduct = .no ∧ e.refutes check_9eca3a134421_9.conduct = .yes) ∧
    (review check_9eca3a134421_9 e = .conflict ↔ eligible check_9eca3a134421_9 e ∧
      e.confirms check_9eca3a134421_9.conduct = .yes ∧ e.refutes check_9eca3a134421_9.conduct = .yes) :=
  outcomes check_9eca3a134421_9 e
example : tests check_9eca3a134421_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十一条（节选）　卫生和计划生育行政主管部门应当对存档、登记情况进行监督检查。
应为事项正反记录核对
-/
def check_4eca6855f486_11 : Rule :=
  ⟨"卫生和计划生育行政主管部门", .duty, "对存档、登记情况进行监督检查"⟩
theorem rule_4eca6855f486_11 (e : Evidence) :
    (review check_4eca6855f486_11 e = present check_4eca6855f486_11.mode ↔ eligible check_4eca6855f486_11 e ∧
      e.confirms check_4eca6855f486_11.conduct = .yes ∧ e.refutes check_4eca6855f486_11.conduct = .no) ∧
    (review check_4eca6855f486_11 e = absent check_4eca6855f486_11.mode ↔ eligible check_4eca6855f486_11 e ∧
      e.confirms check_4eca6855f486_11.conduct = .no ∧ e.refutes check_4eca6855f486_11.conduct = .yes) ∧
    (review check_4eca6855f486_11 e = .conflict ↔ eligible check_4eca6855f486_11 e ∧
      e.confirms check_4eca6855f486_11.conduct = .yes ∧ e.refutes check_4eca6855f486_11.conduct = .yes) :=
  outcomes check_4eca6855f486_11 e
example : tests check_4eca6855f486_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十九条（节选）　县级以上人民政府、科协和有关单位对在科普工作中作出突出成绩的组织和个人应当予以表彰和奖励。
应为事项正反记录核对
-/
def check_c61c8de13d92_29 : Rule :=
  ⟨"县级以上人民政府、科协和有关单位对在科普工作中作出突出成绩的组织和个人", .duty, "予以表彰和奖励"⟩
theorem rule_c61c8de13d92_29 (e : Evidence) :
    (review check_c61c8de13d92_29 e = present check_c61c8de13d92_29.mode ↔ eligible check_c61c8de13d92_29 e ∧
      e.confirms check_c61c8de13d92_29.conduct = .yes ∧ e.refutes check_c61c8de13d92_29.conduct = .no) ∧
    (review check_c61c8de13d92_29 e = absent check_c61c8de13d92_29.mode ↔ eligible check_c61c8de13d92_29 e ∧
      e.confirms check_c61c8de13d92_29.conduct = .no ∧ e.refutes check_c61c8de13d92_29.conduct = .yes) ∧
    (review check_c61c8de13d92_29 e = .conflict ↔ eligible check_c61c8de13d92_29 e ∧
      e.confirms check_c61c8de13d92_29.conduct = .yes ∧ e.refutes check_c61c8de13d92_29.conduct = .yes) :=
  outcomes check_c61c8de13d92_29 e
example : tests check_c61c8de13d92_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第二十六条（节选）　市人民政府科技主管部门应当建立科技资源开放共享平台。
应为事项正反记录核对
-/
def check_8cbb6ac70293_26 : Rule :=
  ⟨"市人民政府科技主管部门", .duty, "建立科技资源开放共享平台"⟩
theorem rule_8cbb6ac70293_26 (e : Evidence) :
    (review check_8cbb6ac70293_26 e = present check_8cbb6ac70293_26.mode ↔ eligible check_8cbb6ac70293_26 e ∧
      e.confirms check_8cbb6ac70293_26.conduct = .yes ∧ e.refutes check_8cbb6ac70293_26.conduct = .no) ∧
    (review check_8cbb6ac70293_26 e = absent check_8cbb6ac70293_26.mode ↔ eligible check_8cbb6ac70293_26 e ∧
      e.confirms check_8cbb6ac70293_26.conduct = .no ∧ e.refutes check_8cbb6ac70293_26.conduct = .yes) ∧
    (review check_8cbb6ac70293_26 e = .conflict ↔ eligible check_8cbb6ac70293_26 e ∧
      e.confirms check_8cbb6ac70293_26.conduct = .yes ∧ e.refutes check_8cbb6ac70293_26.conduct = .yes) :=
  outcomes check_8cbb6ac70293_26 e
example : tests check_8cbb6ac70293_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十九条（节选）　街道办事处应当依法履行或者配合有关职能部门履行公共文化服务保障职能，建立完善辖区公共文化服务体系，拓展公共文化体育设施、场所，组织开展群众性文化体育活动，丰富居民精神文化生活。
应为事项正反记录核对
-/
def check_84d00649208b_19 : Rule :=
  ⟨"街道办事处", .duty, "依法履行或者配合有关职能部门履行公共文化服务保障职能，建立完善辖区公共文化服务体系，拓展公共文化体育设施、场所，组织开展群众性文化体育活动，丰富居民精神文化生活"⟩
theorem rule_84d00649208b_19 (e : Evidence) :
    (review check_84d00649208b_19 e = present check_84d00649208b_19.mode ↔ eligible check_84d00649208b_19 e ∧
      e.confirms check_84d00649208b_19.conduct = .yes ∧ e.refutes check_84d00649208b_19.conduct = .no) ∧
    (review check_84d00649208b_19 e = absent check_84d00649208b_19.mode ↔ eligible check_84d00649208b_19 e ∧
      e.confirms check_84d00649208b_19.conduct = .no ∧ e.refutes check_84d00649208b_19.conduct = .yes) ∧
    (review check_84d00649208b_19 e = .conflict ↔ eligible check_84d00649208b_19 e ∧
      e.confirms check_84d00649208b_19.conduct = .yes ∧ e.refutes check_84d00649208b_19.conduct = .yes) :=
  outcomes check_84d00649208b_19 e
example : tests check_84d00649208b_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十四条（节选）　新建、改建和扩建城市道路沿线的大型建设工程项目和其他重大建设工程项目，交通主管部门或者其他有关主管部门应当组织交通影响评价。
应为事项正反记录核对
-/
def check_ff29260a9f8b_14 : Rule :=
  ⟨"新建、改建和扩建城市道路沿线的大型建设工程项目和其他重大建设工程项目，交通主管部门或者其他有关主管部门", .duty, "组织交通影响评价"⟩
theorem rule_ff29260a9f8b_14 (e : Evidence) :
    (review check_ff29260a9f8b_14 e = present check_ff29260a9f8b_14.mode ↔ eligible check_ff29260a9f8b_14 e ∧
      e.confirms check_ff29260a9f8b_14.conduct = .yes ∧ e.refutes check_ff29260a9f8b_14.conduct = .no) ∧
    (review check_ff29260a9f8b_14 e = absent check_ff29260a9f8b_14.mode ↔ eligible check_ff29260a9f8b_14 e ∧
      e.confirms check_ff29260a9f8b_14.conduct = .no ∧ e.refutes check_ff29260a9f8b_14.conduct = .yes) ∧
    (review check_ff29260a9f8b_14 e = .conflict ↔ eligible check_ff29260a9f8b_14 e ∧
      e.confirms check_ff29260a9f8b_14.conduct = .yes ∧ e.refutes check_ff29260a9f8b_14.conduct = .yes) :=
  outcomes check_ff29260a9f8b_14 e
example : tests check_ff29260a9f8b_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第三十二条（节选）　古镇管理机构应当根据导则制定青岩古镇店铺招牌、门头装饰装修规范，免费提供可选择的设计图样，并尊重老字号、名字号等的历史风格和经营管理者与青岩古镇风貌相协调的个性化设计。
应为事项正反记录核对
-/
def check_d95d3177fdf7_32 : Rule :=
  ⟨"古镇管理机构", .duty, "根据导则制定青岩古镇店铺招牌、门头装饰装修规范，免费提供可选择的设计图样，并尊重老字号、名字号等的历史风格和经营管理者与青岩古镇风貌相协调的个性化设计"⟩
theorem rule_d95d3177fdf7_32 (e : Evidence) :
    (review check_d95d3177fdf7_32 e = present check_d95d3177fdf7_32.mode ↔ eligible check_d95d3177fdf7_32 e ∧
      e.confirms check_d95d3177fdf7_32.conduct = .yes ∧ e.refutes check_d95d3177fdf7_32.conduct = .no) ∧
    (review check_d95d3177fdf7_32 e = absent check_d95d3177fdf7_32.mode ↔ eligible check_d95d3177fdf7_32 e ∧
      e.confirms check_d95d3177fdf7_32.conduct = .no ∧ e.refutes check_d95d3177fdf7_32.conduct = .yes) ∧
    (review check_d95d3177fdf7_32 e = .conflict ↔ eligible check_d95d3177fdf7_32 e ∧
      e.confirms check_d95d3177fdf7_32.conduct = .yes ∧ e.refutes check_d95d3177fdf7_32.conduct = .yes) :=
  outcomes check_d95d3177fdf7_32 e
example : tests check_d95d3177fdf7_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第七条（节选）　职工200人以上的非公有制经济组织工会，可以设专职工会主席或者副主席。
可选事项正反记录核对
-/
def check_ff41234132fb_7 : Rule :=
  ⟨"职工200人以上的非公有制经济组织工会，", .choice, "设专职工会主席或者副主席"⟩
theorem rule_ff41234132fb_7 (e : Evidence) :
    (review check_ff41234132fb_7 e = present check_ff41234132fb_7.mode ↔ eligible check_ff41234132fb_7 e ∧
      e.confirms check_ff41234132fb_7.conduct = .yes ∧ e.refutes check_ff41234132fb_7.conduct = .no) ∧
    (review check_ff41234132fb_7 e = absent check_ff41234132fb_7.mode ↔ eligible check_ff41234132fb_7 e ∧
      e.confirms check_ff41234132fb_7.conduct = .no ∧ e.refutes check_ff41234132fb_7.conduct = .yes) ∧
    (review check_ff41234132fb_7 e = .conflict ↔ eligible check_ff41234132fb_7 e ∧
      e.confirms check_ff41234132fb_7.conduct = .yes ∧ e.refutes check_ff41234132fb_7.conduct = .yes) :=
  outcomes check_ff41234132fb_7 e
example : tests check_ff41234132fb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
