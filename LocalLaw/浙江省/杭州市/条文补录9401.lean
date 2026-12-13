import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十七条（节选）　大走廊管委会按照规定负责大走廊内市级高层次人才分类认定、市级人才计划评审以及市级以上人才计划申报，统筹实施大走廊内的人才政策。
按明文援引核对办理
-/
def check_22c08332ab1d_17 : Rule :=
  ⟨"大走廊管委会", "按照", "规定", "负责大走廊内市级高层次人才分类认定、市级人才计划评审以及市级以上人才计划申报，统筹实施大走廊内的人才政策", .direct⟩
theorem rule_22c08332ab1d_17 (e : Evidence) :
    review check_22c08332ab1d_17 e = success check_22c08332ab1d_17.mode ↔
    e.scope check_22c08332ab1d_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_22c08332ab1d_17.authority = .yes ∧ e.version check_22c08332ab1d_17.authority = .yes ∧
    route check_22c08332ab1d_17 e = .yes ∧ e.performed check_22c08332ab1d_17.act = .yes ∧
    e.conformity check_22c08332ab1d_17.authority check_22c08332ab1d_17.act = .yes :=
  success_iff check_22c08332ab1d_17 e
example : tests check_22c08332ab1d_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十四条（节选）　因开展工资集体协商，签订和履行、变更、解除工资专项集体合同产生的争议，依照《浙江省集体合同条例》有关规定处理。
按明文援引核对办理
-/
def check_e54f0ca5cc62_44 : Rule :=
  ⟨"因开展工资集体协商，签订和履行、变更、解除工资专项集体合同产生的争议，", "依照", "《浙江省集体合同条例》有关规定", "处理", .direct⟩
theorem rule_e54f0ca5cc62_44 (e : Evidence) :
    review check_e54f0ca5cc62_44 e = success check_e54f0ca5cc62_44.mode ↔
    e.scope check_e54f0ca5cc62_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e54f0ca5cc62_44.authority = .yes ∧ e.version check_e54f0ca5cc62_44.authority = .yes ∧
    route check_e54f0ca5cc62_44 e = .yes ∧ e.performed check_e54f0ca5cc62_44.act = .yes ∧
    e.conformity check_e54f0ca5cc62_44.authority check_e54f0ca5cc62_44.act = .yes :=
  success_iff check_e54f0ca5cc62_44 e
example : tests check_e54f0ca5cc62_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十条（节选）　公共汽车客运经营者负责客运服务设施的养护和管理，并按照有关规定对公共汽车进行综合性能检测以及技术等级评定，确保客运服务设施、公共汽车的安全、完好和正常运行。
按明文援引核对办理
-/
def check_817154cf3755_20 : Rule :=
  ⟨"公共汽车客运经营者负责客运服务设施的养护和管理，并", "按照", "有关规定", "对公共汽车进行综合性能检测以及技术等级评定，确保客运服务设施、公共汽车的安全、完好和正常运行", .direct⟩
theorem rule_817154cf3755_20 (e : Evidence) :
    review check_817154cf3755_20 e = success check_817154cf3755_20.mode ↔
    e.scope check_817154cf3755_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_817154cf3755_20.authority = .yes ∧ e.version check_817154cf3755_20.authority = .yes ∧
    route check_817154cf3755_20 e = .yes ∧ e.performed check_817154cf3755_20.act = .yes ∧
    e.conformity check_817154cf3755_20.authority check_817154cf3755_20.act = .yes :=
  success_iff check_817154cf3755_20 e
example : tests check_817154cf3755_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十六条（节选）　被征收人要求提供其他用于产权调换房屋的，房屋征收部门应当在六个月内交付与原用于产权调换房屋面积、地段相当或者价值相当的现房，并依照本条例第二十五条、第二十八条的规定计算、结清差价。
按明文援引核对办理
-/
def check_054605e2efb7_36 : Rule :=
  ⟨"被征收人要求提供其他用于产权调换房屋的，房屋征收部门应当在六个月内交付与原用于产权调换房屋面积、地段相当或者价值相当的现房，并", "依照", "本条例第二十五条、第二十八条的规定", "计算、结清差价", .direct⟩
theorem rule_054605e2efb7_36 (e : Evidence) :
    review check_054605e2efb7_36 e = success check_054605e2efb7_36.mode ↔
    e.scope check_054605e2efb7_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_054605e2efb7_36.authority = .yes ∧ e.version check_054605e2efb7_36.authority = .yes ∧
    route check_054605e2efb7_36 e = .yes ∧ e.performed check_054605e2efb7_36.act = .yes ∧
    e.conformity check_054605e2efb7_36.authority check_054605e2efb7_36.act = .yes :=
  success_iff check_054605e2efb7_36 e
example : tests check_054605e2efb7_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十条（节选）　山、山峰、山脉、山谷、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等名称，由各主管部门按照国家和省人民政府有关规定报批。
按明文援引核对办理
-/
def check_de0b118bafec_10 : Rule :=
  ⟨"山、山峰、山脉、山谷、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等名称，由各主管部门", "按照", "国家和省人民政府有关规定", "报批", .direct⟩
theorem rule_de0b118bafec_10 (e : Evidence) :
    review check_de0b118bafec_10 e = success check_de0b118bafec_10.mode ↔
    e.scope check_de0b118bafec_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de0b118bafec_10.authority = .yes ∧ e.version check_de0b118bafec_10.authority = .yes ∧
    route check_de0b118bafec_10 e = .yes ∧ e.performed check_de0b118bafec_10.act = .yes ∧
    e.conformity check_de0b118bafec_10.authority check_de0b118bafec_10.act = .yes :=
  success_iff check_de0b118bafec_10 e
example : tests check_de0b118bafec_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第七条（节选）　处置建筑垃圾的，应当按照国家有关规定，向环境卫生主管部门申请处置核准。
按明文援引核对办理
-/
def check_e93747391600_7 : Rule :=
  ⟨"处置建筑垃圾的，应当", "按照", "国家有关规定", "向环境卫生主管部门申请处置核准", .direct⟩
theorem rule_e93747391600_7 (e : Evidence) :
    review check_e93747391600_7 e = success check_e93747391600_7.mode ↔
    e.scope check_e93747391600_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e93747391600_7.authority = .yes ∧ e.version check_e93747391600_7.authority = .yes ∧
    route check_e93747391600_7 e = .yes ∧ e.performed check_e93747391600_7.act = .yes ∧
    e.conformity check_e93747391600_7.authority check_e93747391600_7.act = .yes :=
  success_iff check_e93747391600_7 e
example : tests check_e93747391600_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十八条（节选）　申请市区范围内的陆路公交观光线路，按照《杭州市公共汽车客运管理条例》的有关规定办理。
按明文援引核对办理
-/
def check_03816d55ea45_48 : Rule :=
  ⟨"申请市区范围内的陆路公交观光线路，", "按照", "《杭州市公共汽车客运管理条例》的有关规定", "办理", .direct⟩
theorem rule_03816d55ea45_48 (e : Evidence) :
    review check_03816d55ea45_48 e = success check_03816d55ea45_48.mode ↔
    e.scope check_03816d55ea45_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_03816d55ea45_48.authority = .yes ∧ e.version check_03816d55ea45_48.authority = .yes ∧
    route check_03816d55ea45_48 e = .yes ∧ e.performed check_03816d55ea45_48.act = .yes ∧
    e.conformity check_03816d55ea45_48.authority check_03816d55ea45_48.act = .yes :=
  success_iff check_03816d55ea45_48 e
example : tests check_03816d55ea45_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十条（节选）　对利用可再生能源超过强制性标准规定要求，且符合资源利用相关要求的民用建筑项目，可以依法享受税收优惠，并按照规定享受相关优惠政策。
按明文援引核对办理
-/
def check_847d4b1e5572_10 : Rule :=
  ⟨"对利用可再生能源超过强制性标准规定要求，且符合资源利用相关要求的民用建筑项目，可以依法享受税收优惠，并", "按照", "规定", "享受相关优惠政策", .direct⟩
theorem rule_847d4b1e5572_10 (e : Evidence) :
    review check_847d4b1e5572_10 e = success check_847d4b1e5572_10.mode ↔
    e.scope check_847d4b1e5572_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_847d4b1e5572_10.authority = .yes ∧ e.version check_847d4b1e5572_10.authority = .yes ∧
    route check_847d4b1e5572_10 e = .yes ∧ e.performed check_847d4b1e5572_10.act = .yes ∧
    e.conformity check_847d4b1e5572_10.authority check_847d4b1e5572_10.act = .yes :=
  success_iff check_847d4b1e5572_10 e
example : tests check_847d4b1e5572_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二条（节选）　西湖水域的水上交通活动及相关监督管理工作依照《杭州市西湖水域保护管理条例》的规定执行。
按明文援引核对办理
-/
def check_c5fc6d525c75_2 : Rule :=
  ⟨"西湖水域的水上交通活动及相关监督管理工作", "依照", "《杭州市西湖水域保护管理条例》的规定", "执行", .direct⟩
theorem rule_c5fc6d525c75_2 (e : Evidence) :
    review check_c5fc6d525c75_2 e = success check_c5fc6d525c75_2.mode ↔
    e.scope check_c5fc6d525c75_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c5fc6d525c75_2.authority = .yes ∧ e.version check_c5fc6d525c75_2.authority = .yes ∧
    route check_c5fc6d525c75_2 e = .yes ∧ e.performed check_c5fc6d525c75_2.act = .yes ∧
    e.conformity check_c5fc6d525c75_2.authority check_c5fc6d525c75_2.act = .yes :=
  success_iff check_c5fc6d525c75_2 e
example : tests check_c5fc6d525c75_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十五条（节选）　调解行业协会依照法律、法规和章程的规定开展行业自律管理，制定调解员职业道德准则和等级评定办法，明确评定条件、评定程序、考核奖励等内容。
按明文援引核对办理
-/
def check_903ecd00d8eb_45 : Rule :=
  ⟨"调解行业协会", "依照", "法律、法规和章程的规定", "开展行业自律管理，制定调解员职业道德准则和等级评定办法，明确评定条件、评定程序、考核奖励等内容", .direct⟩
theorem rule_903ecd00d8eb_45 (e : Evidence) :
    review check_903ecd00d8eb_45 e = success check_903ecd00d8eb_45.mode ↔
    e.scope check_903ecd00d8eb_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_903ecd00d8eb_45.authority = .yes ∧ e.version check_903ecd00d8eb_45.authority = .yes ∧
    route check_903ecd00d8eb_45 e = .yes ∧ e.performed check_903ecd00d8eb_45.act = .yes ∧
    e.conformity check_903ecd00d8eb_45.authority check_903ecd00d8eb_45.act = .yes :=
  success_iff check_903ecd00d8eb_45 e
example : tests check_903ecd00d8eb_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二条（节选）　本市政府规章的制定、修改和废止，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_5a09125f22fb_2 : Rule :=
  ⟨"本市政府规章的制定、修改和废止，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_5a09125f22fb_2 (e : Evidence) :
    review check_5a09125f22fb_2 e = success check_5a09125f22fb_2.mode ↔
    e.scope check_5a09125f22fb_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5a09125f22fb_2.authority = .yes ∧ e.version check_5a09125f22fb_2.authority = .yes ∧
    route check_5a09125f22fb_2 e = .yes ∧ e.performed check_5a09125f22fb_2.act = .yes ∧
    e.conformity check_5a09125f22fb_2.authority check_5a09125f22fb_2.act = .yes :=
  success_iff check_5a09125f22fb_2 e
example : tests check_5a09125f22fb_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十七条（节选）　国家规定的跨境电子商务投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于促进本市跨境电子商务发展的，按照相关规定执行。
按明文援引核对办理
-/
def check_1397956036ca_37 : Rule :=
  ⟨"国家规定的跨境电子商务投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于促进本市跨境电子商务发展的，", "按照", "相关规定", "执行", .direct⟩
theorem rule_1397956036ca_37 (e : Evidence) :
    review check_1397956036ca_37 e = success check_1397956036ca_37.mode ↔
    e.scope check_1397956036ca_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1397956036ca_37.authority = .yes ∧ e.version check_1397956036ca_37.authority = .yes ∧
    route check_1397956036ca_37 e = .yes ∧ e.performed check_1397956036ca_37.act = .yes ∧
    e.conformity check_1397956036ca_37.authority check_1397956036ca_37.act = .yes :=
  success_iff check_1397956036ca_37 e
example : tests check_1397956036ca_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十五条（节选）　机动车行驶时，驾驶人和乘坐人员应当按照规定使用安全带。
按明文援引核对办理
-/
def check_77762c64847f_35 : Rule :=
  ⟨"机动车行驶时，驾驶人和乘坐人员应当", "按照", "规定", "使用安全带", .direct⟩
theorem rule_77762c64847f_35 (e : Evidence) :
    review check_77762c64847f_35 e = success check_77762c64847f_35.mode ↔
    e.scope check_77762c64847f_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77762c64847f_35.authority = .yes ∧ e.version check_77762c64847f_35.authority = .yes ∧
    route check_77762c64847f_35 e = .yes ∧ e.performed check_77762c64847f_35.act = .yes ∧
    e.conformity check_77762c64847f_35.authority check_77762c64847f_35.act = .yes :=
  success_iff check_77762c64847f_35 e
example : tests check_77762c64847f_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第七条（节选）　湿地公园外围保护地带和周边景观控制区由所在地的区人民政府依照本条例规定实施管理。
按明文援引核对办理
-/
def check_4a4ad3f009f2_7 : Rule :=
  ⟨"湿地公园外围保护地带和周边景观控制区由所在地的区人民政府", "依照", "本条例规定", "实施管理", .direct⟩
theorem rule_4a4ad3f009f2_7 (e : Evidence) :
    review check_4a4ad3f009f2_7 e = success check_4a4ad3f009f2_7.mode ↔
    e.scope check_4a4ad3f009f2_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a4ad3f009f2_7.authority = .yes ∧ e.version check_4a4ad3f009f2_7.authority = .yes ∧
    route check_4a4ad3f009f2_7 e = .yes ∧ e.performed check_4a4ad3f009f2_7.act = .yes ∧
    e.conformity check_4a4ad3f009f2_7.authority check_4a4ad3f009f2_7.act = .yes :=
  success_iff check_4a4ad3f009f2_7 e
example : tests check_4a4ad3f009f2_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第四十二条（节选）　湿地公园内船舶和船员的管理以及通航水域的水上交通安全监督管理，依照有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_4a4ad3f009f2_42 : Rule :=
  ⟨"湿地公园内船舶和船员的管理以及通航水域的水上交通安全监督管理，", "依照", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_4a4ad3f009f2_42 (e : Evidence) :
    review check_4a4ad3f009f2_42 e = success check_4a4ad3f009f2_42.mode ↔
    e.scope check_4a4ad3f009f2_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a4ad3f009f2_42.authority = .yes ∧ e.version check_4a4ad3f009f2_42.authority = .yes ∧
    route check_4a4ad3f009f2_42 e = .yes ∧ e.performed check_4a4ad3f009f2_42.act = .yes ∧
    e.conformity check_4a4ad3f009f2_42.authority check_4a4ad3f009f2_42.act = .yes :=
  success_iff check_4a4ad3f009f2_42 e
example : tests check_4a4ad3f009f2_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
