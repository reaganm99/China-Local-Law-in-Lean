import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十一条（节选）　省人民政府、自贸试验区片区所在市人民政府应当向片区管理机构下放片区履行职能所需的省级、市级管理权限。
应为事项正反记录核对
-/
def check_15853e7aa7af_11 : Rule :=
  ⟨"省人民政府、自贸试验区片区所在市人民政府", .duty, "向片区管理机构下放片区履行职能所需的省级、市级管理权限"⟩
theorem rule_15853e7aa7af_11 (e : Evidence) :
    (review check_15853e7aa7af_11 e = present check_15853e7aa7af_11.mode ↔ eligible check_15853e7aa7af_11 e ∧
      e.confirms check_15853e7aa7af_11.conduct = .yes ∧ e.refutes check_15853e7aa7af_11.conduct = .no) ∧
    (review check_15853e7aa7af_11 e = absent check_15853e7aa7af_11.mode ↔ eligible check_15853e7aa7af_11 e ∧
      e.confirms check_15853e7aa7af_11.conduct = .no ∧ e.refutes check_15853e7aa7af_11.conduct = .yes) ∧
    (review check_15853e7aa7af_11 e = .conflict ↔ eligible check_15853e7aa7af_11 e ∧
      e.confirms check_15853e7aa7af_11.conduct = .yes ∧ e.refutes check_15853e7aa7af_11.conduct = .yes) :=
  outcomes check_15853e7aa7af_11 e
example : tests check_15853e7aa7af_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第六条（节选）　省人民政府及其有关部门、广州市人民政府及其有关部门应当对其依法调整由南沙区人民政府及有关部门行使的管理权限进行指导、协调和监督。
应为事项正反记录核对
-/
def check_c761efce7b55_6 : Rule :=
  ⟨"省人民政府及其有关部门、广州市人民政府及其有关部门", .duty, "对其依法调整由南沙区人民政府及有关部门行使的管理权限进行指导、协调和监督"⟩
theorem rule_c761efce7b55_6 (e : Evidence) :
    (review check_c761efce7b55_6 e = present check_c761efce7b55_6.mode ↔ eligible check_c761efce7b55_6 e ∧
      e.confirms check_c761efce7b55_6.conduct = .yes ∧ e.refutes check_c761efce7b55_6.conduct = .no) ∧
    (review check_c761efce7b55_6 e = absent check_c761efce7b55_6.mode ↔ eligible check_c761efce7b55_6 e ∧
      e.confirms check_c761efce7b55_6.conduct = .no ∧ e.refutes check_c761efce7b55_6.conduct = .yes) ∧
    (review check_c761efce7b55_6 e = .conflict ↔ eligible check_c761efce7b55_6 e ∧
      e.confirms check_c761efce7b55_6.conduct = .yes ∧ e.refutes check_c761efce7b55_6.conduct = .yes) :=
  outcomes check_c761efce7b55_6 e
example : tests check_c761efce7b55_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十三条（节选）　各级人民政府及其部门举办的各类继续教育活动应当突出公益性，具备条件的向辖区内所有专业技术人员平等开放。
应为事项正反记录核对
-/
def check_b2edb1bc5388_23 : Rule :=
  ⟨"各级人民政府及其部门举办的各类继续教育活动", .duty, "突出公益性，具备条件的向辖区内所有专业技术人员平等开放"⟩
theorem rule_b2edb1bc5388_23 (e : Evidence) :
    (review check_b2edb1bc5388_23 e = present check_b2edb1bc5388_23.mode ↔ eligible check_b2edb1bc5388_23 e ∧
      e.confirms check_b2edb1bc5388_23.conduct = .yes ∧ e.refutes check_b2edb1bc5388_23.conduct = .no) ∧
    (review check_b2edb1bc5388_23 e = absent check_b2edb1bc5388_23.mode ↔ eligible check_b2edb1bc5388_23 e ∧
      e.confirms check_b2edb1bc5388_23.conduct = .no ∧ e.refutes check_b2edb1bc5388_23.conduct = .yes) ∧
    (review check_b2edb1bc5388_23 e = .conflict ↔ eligible check_b2edb1bc5388_23 e ∧
      e.confirms check_b2edb1bc5388_23.conduct = .yes ∧ e.refutes check_b2edb1bc5388_23.conduct = .yes) :=
  outcomes check_b2edb1bc5388_23 e
example : tests check_b2edb1bc5388_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第八条（节选）　会议有关资料应当提前发送常务委员会组成人员。
应为事项正反记录核对
-/
def check_b244498400a5_8 : Rule :=
  ⟨"会议有关资料", .duty, "提前发送常务委员会组成人员"⟩
theorem rule_b244498400a5_8 (e : Evidence) :
    (review check_b244498400a5_8 e = present check_b244498400a5_8.mode ↔ eligible check_b244498400a5_8 e ∧
      e.confirms check_b244498400a5_8.conduct = .yes ∧ e.refutes check_b244498400a5_8.conduct = .no) ∧
    (review check_b244498400a5_8 e = absent check_b244498400a5_8.mode ↔ eligible check_b244498400a5_8 e ∧
      e.confirms check_b244498400a5_8.conduct = .no ∧ e.refutes check_b244498400a5_8.conduct = .yes) ∧
    (review check_b244498400a5_8 e = .conflict ↔ eligible check_b244498400a5_8 e ∧
      e.confirms check_b244498400a5_8.conduct = .yes ∧ e.refutes check_b244498400a5_8.conduct = .yes) :=
  outcomes check_b244498400a5_8 e
example : tests check_b244498400a5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十一条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_b244498400a5_41 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_b244498400a5_41 (e : Evidence) :
    (review check_b244498400a5_41 e = present check_b244498400a5_41.mode ↔ eligible check_b244498400a5_41 e ∧
      e.confirms check_b244498400a5_41.conduct = .yes ∧ e.refutes check_b244498400a5_41.conduct = .no) ∧
    (review check_b244498400a5_41 e = absent check_b244498400a5_41.mode ↔ eligible check_b244498400a5_41 e ∧
      e.confirms check_b244498400a5_41.conduct = .no ∧ e.refutes check_b244498400a5_41.conduct = .yes) ∧
    (review check_b244498400a5_41 e = .conflict ↔ eligible check_b244498400a5_41 e ∧
      e.confirms check_b244498400a5_41.conduct = .yes ∧ e.refutes check_b244498400a5_41.conduct = .yes) :=
  outcomes check_b244498400a5_41 e
example : tests check_b244498400a5_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十二条（节选）　省人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_716516e12e56_52 : Rule :=
  ⟨"省人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_716516e12e56_52 (e : Evidence) :
    (review check_716516e12e56_52 e = present check_716516e12e56_52.mode ↔ eligible check_716516e12e56_52 e ∧
      e.confirms check_716516e12e56_52.conduct = .yes ∧ e.refutes check_716516e12e56_52.conduct = .no) ∧
    (review check_716516e12e56_52 e = absent check_716516e12e56_52.mode ↔ eligible check_716516e12e56_52 e ∧
      e.confirms check_716516e12e56_52.conduct = .no ∧ e.refutes check_716516e12e56_52.conduct = .yes) ∧
    (review check_716516e12e56_52 e = .conflict ↔ eligible check_716516e12e56_52 e ∧
      e.confirms check_716516e12e56_52.conduct = .yes ∧ e.refutes check_716516e12e56_52.conduct = .yes) :=
  outcomes check_716516e12e56_52 e
example : tests check_716516e12e56_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十七条（节选）　当地人力资源社会保障行政部门、政府有关部门、地方总工会、企业方面代表组织应当指导和督促双方开展集体协商，化解矛盾。
应为事项正反记录核对
-/
def check_bc12a371715c_37 : Rule :=
  ⟨"当地人力资源社会保障行政部门、政府有关部门、地方总工会、企业方面代表组织", .duty, "指导和督促双方开展集体协商，化解矛盾"⟩
theorem rule_bc12a371715c_37 (e : Evidence) :
    (review check_bc12a371715c_37 e = present check_bc12a371715c_37.mode ↔ eligible check_bc12a371715c_37 e ∧
      e.confirms check_bc12a371715c_37.conduct = .yes ∧ e.refutes check_bc12a371715c_37.conduct = .no) ∧
    (review check_bc12a371715c_37 e = absent check_bc12a371715c_37.mode ↔ eligible check_bc12a371715c_37 e ∧
      e.confirms check_bc12a371715c_37.conduct = .no ∧ e.refutes check_bc12a371715c_37.conduct = .yes) ∧
    (review check_bc12a371715c_37 e = .conflict ↔ eligible check_bc12a371715c_37 e ∧
      e.confirms check_bc12a371715c_37.conduct = .yes ∧ e.refutes check_bc12a371715c_37.conduct = .yes) :=
  outcomes check_bc12a371715c_37 e
example : tests check_bc12a371715c_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十七条（节选）　产业承接地地级以上市、县级人民政府及有关部门应当结合全省产业布局，依托当地产业基础和资源优势，推动重点产业承接发展，培育壮大特色优势产业。
应为事项正反记录核对
-/
def check_267877168b3a_17 : Rule :=
  ⟨"产业承接地地级以上市、县级人民政府及有关部门", .duty, "结合全省产业布局，依托当地产业基础和资源优势，推动重点产业承接发展，培育壮大特色优势产业"⟩
theorem rule_267877168b3a_17 (e : Evidence) :
    (review check_267877168b3a_17 e = present check_267877168b3a_17.mode ↔ eligible check_267877168b3a_17 e ∧
      e.confirms check_267877168b3a_17.conduct = .yes ∧ e.refutes check_267877168b3a_17.conduct = .no) ∧
    (review check_267877168b3a_17 e = absent check_267877168b3a_17.mode ↔ eligible check_267877168b3a_17 e ∧
      e.confirms check_267877168b3a_17.conduct = .no ∧ e.refutes check_267877168b3a_17.conduct = .yes) ∧
    (review check_267877168b3a_17 e = .conflict ↔ eligible check_267877168b3a_17 e ∧
      e.confirms check_267877168b3a_17.conduct = .yes ∧ e.refutes check_267877168b3a_17.conduct = .yes) :=
  outcomes check_267877168b3a_17 e
example : tests check_267877168b3a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第九条（节选）　对科技成果转化实体取得的市场收益，利用本省财政性资金设立的高等院校、科学技术研究开发机构在履行相关审批手续并纳入单位预算管理后，可以将其用于与科技成果转化相关的市场经营活动。
可选事项正反记录核对
-/
def check_2f3252d08cc9_9 : Rule :=
  ⟨"对科技成果转化实体取得的市场收益，利用本省财政性资金设立的高等院校、科学技术研究开发机构在履行相关审批手续并纳入单位预算管理后，", .choice, "将其用于与科技成果转化相关的市场经营活动"⟩
theorem rule_2f3252d08cc9_9 (e : Evidence) :
    (review check_2f3252d08cc9_9 e = present check_2f3252d08cc9_9.mode ↔ eligible check_2f3252d08cc9_9 e ∧
      e.confirms check_2f3252d08cc9_9.conduct = .yes ∧ e.refutes check_2f3252d08cc9_9.conduct = .no) ∧
    (review check_2f3252d08cc9_9 e = absent check_2f3252d08cc9_9.mode ↔ eligible check_2f3252d08cc9_9 e ∧
      e.confirms check_2f3252d08cc9_9.conduct = .no ∧ e.refutes check_2f3252d08cc9_9.conduct = .yes) ∧
    (review check_2f3252d08cc9_9 e = .conflict ↔ eligible check_2f3252d08cc9_9 e ∧
      e.confirms check_2f3252d08cc9_9.conduct = .yes ∧ e.refutes check_2f3252d08cc9_9.conduct = .yes) :=
  outcomes check_2f3252d08cc9_9 e
example : tests check_2f3252d08cc9_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第四条（节选）　对依法不承担植树义务而自愿参加义务植树的，应当予以鼓励。
应为事项正反记录核对
-/
def check_e41fec5872eb_4 : Rule :=
  ⟨"对依法不承担植树义务而自愿参加义务植树的，", .duty, "予以鼓励"⟩
theorem rule_e41fec5872eb_4 (e : Evidence) :
    (review check_e41fec5872eb_4 e = present check_e41fec5872eb_4.mode ↔ eligible check_e41fec5872eb_4 e ∧
      e.confirms check_e41fec5872eb_4.conduct = .yes ∧ e.refutes check_e41fec5872eb_4.conduct = .no) ∧
    (review check_e41fec5872eb_4 e = absent check_e41fec5872eb_4.mode ↔ eligible check_e41fec5872eb_4 e ∧
      e.confirms check_e41fec5872eb_4.conduct = .no ∧ e.refutes check_e41fec5872eb_4.conduct = .yes) ∧
    (review check_e41fec5872eb_4 e = .conflict ↔ eligible check_e41fec5872eb_4 e ∧
      e.confirms check_e41fec5872eb_4.conduct = .yes ∧ e.refutes check_e41fec5872eb_4.conduct = .yes) :=
  outcomes check_e41fec5872eb_4 e
example : tests check_e41fec5872eb_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三条（节选）　全民阅读促进工作应当坚持政府主导、社会参与、公益普惠、保障重点的原则，提高全民阅读服务质量，满足人民群众精神文化需求。
应为事项正反记录核对
-/
def check_ef7378746420_3 : Rule :=
  ⟨"全民阅读促进工作", .duty, "坚持政府主导、社会参与、公益普惠、保障重点的原则，提高全民阅读服务质量，满足人民群众精神文化需求"⟩
theorem rule_ef7378746420_3 (e : Evidence) :
    (review check_ef7378746420_3 e = present check_ef7378746420_3.mode ↔ eligible check_ef7378746420_3 e ∧
      e.confirms check_ef7378746420_3.conduct = .yes ∧ e.refutes check_ef7378746420_3.conduct = .no) ∧
    (review check_ef7378746420_3 e = absent check_ef7378746420_3.mode ↔ eligible check_ef7378746420_3 e ∧
      e.confirms check_ef7378746420_3.conduct = .no ∧ e.refutes check_ef7378746420_3.conduct = .yes) ∧
    (review check_ef7378746420_3 e = .conflict ↔ eligible check_ef7378746420_3 e ∧
      e.confirms check_ef7378746420_3.conduct = .yes ∧ e.refutes check_ef7378746420_3.conduct = .yes) :=
  outcomes check_ef7378746420_3 e
example : tests check_ef7378746420_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十七条（节选）　农村公路建设应当因地制宜，按照以人为本、保护环境、节约土地资源等原则，合理确定建设标准。
应为事项正反记录核对
-/
def check_03304b9e1c24_17 : Rule :=
  ⟨"农村公路建设", .duty, "因地制宜，按照以人为本、保护环境、节约土地资源等原则，合理确定建设标准"⟩
theorem rule_03304b9e1c24_17 (e : Evidence) :
    (review check_03304b9e1c24_17 e = present check_03304b9e1c24_17.mode ↔ eligible check_03304b9e1c24_17 e ∧
      e.confirms check_03304b9e1c24_17.conduct = .yes ∧ e.refutes check_03304b9e1c24_17.conduct = .no) ∧
    (review check_03304b9e1c24_17 e = absent check_03304b9e1c24_17.mode ↔ eligible check_03304b9e1c24_17 e ∧
      e.confirms check_03304b9e1c24_17.conduct = .no ∧ e.refutes check_03304b9e1c24_17.conduct = .yes) ∧
    (review check_03304b9e1c24_17 e = .conflict ↔ eligible check_03304b9e1c24_17 e ∧
      e.confirms check_03304b9e1c24_17.conduct = .yes ∧ e.refutes check_03304b9e1c24_17.conduct = .yes) :=
  outcomes check_03304b9e1c24_17 e
example : tests check_03304b9e1c24_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第三十八条（节选）　县级以上人民政府工业和信息化主管部门应当及时、准确向制造业企业推送惠企、纾困帮扶等政策，并给予指导帮助。
应为事项正反记录核对
-/
def check_6c2d48c4bdde_38 : Rule :=
  ⟨"县级以上人民政府工业和信息化主管部门", .duty, "及时、准确向制造业企业推送惠企、纾困帮扶等政策，并给予指导帮助"⟩
theorem rule_6c2d48c4bdde_38 (e : Evidence) :
    (review check_6c2d48c4bdde_38 e = present check_6c2d48c4bdde_38.mode ↔ eligible check_6c2d48c4bdde_38 e ∧
      e.confirms check_6c2d48c4bdde_38.conduct = .yes ∧ e.refutes check_6c2d48c4bdde_38.conduct = .no) ∧
    (review check_6c2d48c4bdde_38 e = absent check_6c2d48c4bdde_38.mode ↔ eligible check_6c2d48c4bdde_38 e ∧
      e.confirms check_6c2d48c4bdde_38.conduct = .no ∧ e.refutes check_6c2d48c4bdde_38.conduct = .yes) ∧
    (review check_6c2d48c4bdde_38 e = .conflict ↔ eligible check_6c2d48c4bdde_38 e ∧
      e.confirms check_6c2d48c4bdde_38.conduct = .yes ∧ e.refutes check_6c2d48c4bdde_38.conduct = .yes) :=
  outcomes check_6c2d48c4bdde_38 e
example : tests check_6c2d48c4bdde_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十条（节选）　人力资源社会保障行政部门应当按照规定及时将依法生效法律文书确认的用人单位劳动保障违法信息告知中国人民银行当地分支机构，并由其录入中国人民银行企业信用信息基础数据库。
应为事项正反记录核对
-/
def check_65bb8addd3c0_20 : Rule :=
  ⟨"人力资源社会保障行政部门", .duty, "按照规定及时将依法生效法律文书确认的用人单位劳动保障违法信息告知中国人民银行当地分支机构，并由其录入中国人民银行企业信用信息基础数据库"⟩
theorem rule_65bb8addd3c0_20 (e : Evidence) :
    (review check_65bb8addd3c0_20 e = present check_65bb8addd3c0_20.mode ↔ eligible check_65bb8addd3c0_20 e ∧
      e.confirms check_65bb8addd3c0_20.conduct = .yes ∧ e.refutes check_65bb8addd3c0_20.conduct = .no) ∧
    (review check_65bb8addd3c0_20 e = absent check_65bb8addd3c0_20.mode ↔ eligible check_65bb8addd3c0_20 e ∧
      e.confirms check_65bb8addd3c0_20.conduct = .no ∧ e.refutes check_65bb8addd3c0_20.conduct = .yes) ∧
    (review check_65bb8addd3c0_20 e = .conflict ↔ eligible check_65bb8addd3c0_20 e ∧
      e.confirms check_65bb8addd3c0_20.conduct = .yes ∧ e.refutes check_65bb8addd3c0_20.conduct = .yes) :=
  outcomes check_65bb8addd3c0_20 e
example : tests check_65bb8addd3c0_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三十条（节选）　劳务派遣单位和用工单位在劳务派遣用工中存在劳动保障违法行为的，对一方劳动保障违法行为有管辖权的人力资源社会保障行政部门可以一并处理。
可选事项正反记录核对
-/
def check_65bb8addd3c0_30 : Rule :=
  ⟨"劳务派遣单位和用工单位在劳务派遣用工中存在劳动保障违法行为的，对一方劳动保障违法行为有管辖权的人力资源社会保障行政部门", .choice, "一并处理"⟩
theorem rule_65bb8addd3c0_30 (e : Evidence) :
    (review check_65bb8addd3c0_30 e = present check_65bb8addd3c0_30.mode ↔ eligible check_65bb8addd3c0_30 e ∧
      e.confirms check_65bb8addd3c0_30.conduct = .yes ∧ e.refutes check_65bb8addd3c0_30.conduct = .no) ∧
    (review check_65bb8addd3c0_30 e = absent check_65bb8addd3c0_30.mode ↔ eligible check_65bb8addd3c0_30 e ∧
      e.confirms check_65bb8addd3c0_30.conduct = .no ∧ e.refutes check_65bb8addd3c0_30.conduct = .yes) ∧
    (review check_65bb8addd3c0_30 e = .conflict ↔ eligible check_65bb8addd3c0_30 e ∧
      e.confirms check_65bb8addd3c0_30.conduct = .yes ∧ e.refutes check_65bb8addd3c0_30.conduct = .yes) :=
  outcomes check_65bb8addd3c0_30 e
example : tests check_65bb8addd3c0_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第四十一条（节选）　用人单位发生欠薪，人力资源社会保障行政部门应当依法及时调查处理。
应为事项正反记录核对
-/
def check_65bb8addd3c0_41 : Rule :=
  ⟨"用人单位发生欠薪，人力资源社会保障行政部门", .duty, "依法及时调查处理"⟩
theorem rule_65bb8addd3c0_41 (e : Evidence) :
    (review check_65bb8addd3c0_41 e = present check_65bb8addd3c0_41.mode ↔ eligible check_65bb8addd3c0_41 e ∧
      e.confirms check_65bb8addd3c0_41.conduct = .yes ∧ e.refutes check_65bb8addd3c0_41.conduct = .no) ∧
    (review check_65bb8addd3c0_41 e = absent check_65bb8addd3c0_41.mode ↔ eligible check_65bb8addd3c0_41 e ∧
      e.confirms check_65bb8addd3c0_41.conduct = .no ∧ e.refutes check_65bb8addd3c0_41.conduct = .yes) ∧
    (review check_65bb8addd3c0_41 e = .conflict ↔ eligible check_65bb8addd3c0_41 e ∧
      e.confirms check_65bb8addd3c0_41.conduct = .yes ∧ e.refutes check_65bb8addd3c0_41.conduct = .yes) :=
  outcomes check_65bb8addd3c0_41 e
example : tests check_65bb8addd3c0_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十四条（节选）　对供承办单位研究参考的代表建议、批评和意见，各单位应当主动与代表联系沟通，说明有关工作情况。
应为事项正反记录核对
-/
def check_80a74871a5b7_24 : Rule :=
  ⟨"对供承办单位研究参考的代表建议、批评和意见，各单位", .duty, "主动与代表联系沟通，说明有关工作情况"⟩
theorem rule_80a74871a5b7_24 (e : Evidence) :
    (review check_80a74871a5b7_24 e = present check_80a74871a5b7_24.mode ↔ eligible check_80a74871a5b7_24 e ∧
      e.confirms check_80a74871a5b7_24.conduct = .yes ∧ e.refutes check_80a74871a5b7_24.conduct = .no) ∧
    (review check_80a74871a5b7_24 e = absent check_80a74871a5b7_24.mode ↔ eligible check_80a74871a5b7_24 e ∧
      e.confirms check_80a74871a5b7_24.conduct = .no ∧ e.refutes check_80a74871a5b7_24.conduct = .yes) ∧
    (review check_80a74871a5b7_24 e = .conflict ↔ eligible check_80a74871a5b7_24 e ∧
      e.confirms check_80a74871a5b7_24.conduct = .yes ∧ e.refutes check_80a74871a5b7_24.conduct = .yes) :=
  outcomes check_80a74871a5b7_24 e
example : tests check_80a74871a5b7_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十六条（节选）　县级以上人民代表大会有关的专门委员会、常务委员会工作机构对规范性文件进行审查时，应当充分发扬民主，加强调查研究，听取制定机关说明情况、反馈意见，通过座谈会、论证会、听证会、委托研究、走访调研等方式，听取国家机关、社会组织、企业事业单位、专家学者以及利益相关方的意见。
应为事项正反记录核对
-/
def check_b392c501fc4c_26 : Rule :=
  ⟨"县级以上人民代表大会有关的专门委员会、常务委员会工作机构对规范性文件进行审查时，", .duty, "充分发扬民主，加强调查研究，听取制定机关说明情况、反馈意见，通过座谈会、论证会、听证会、委托研究、走访调研等方式，听取国家机关、社会组织、企业事业单位、专家学者以及利益相关方的意见"⟩
theorem rule_b392c501fc4c_26 (e : Evidence) :
    (review check_b392c501fc4c_26 e = present check_b392c501fc4c_26.mode ↔ eligible check_b392c501fc4c_26 e ∧
      e.confirms check_b392c501fc4c_26.conduct = .yes ∧ e.refutes check_b392c501fc4c_26.conduct = .no) ∧
    (review check_b392c501fc4c_26 e = absent check_b392c501fc4c_26.mode ↔ eligible check_b392c501fc4c_26 e ∧
      e.confirms check_b392c501fc4c_26.conduct = .no ∧ e.refutes check_b392c501fc4c_26.conduct = .yes) ∧
    (review check_b392c501fc4c_26 e = .conflict ↔ eligible check_b392c501fc4c_26 e ∧
      e.confirms check_b392c501fc4c_26.conduct = .yes ∧ e.refutes check_b392c501fc4c_26.conduct = .yes) :=
  outcomes check_b392c501fc4c_26 e
example : tests check_b392c501fc4c_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十八条（节选）　正在筹备设立的乡、民族乡、镇的选举委员会应当同时将审查结果报上一级人民代表大会常务委员会备案。
应为事项正反记录核对
-/
def check_de57a38d7235_48 : Rule :=
  ⟨"正在筹备设立的乡、民族乡、镇的选举委员会", .duty, "同时将审查结果报上一级人民代表大会常务委员会备案"⟩
theorem rule_de57a38d7235_48 (e : Evidence) :
    (review check_de57a38d7235_48 e = present check_de57a38d7235_48.mode ↔ eligible check_de57a38d7235_48 e ∧
      e.confirms check_de57a38d7235_48.conduct = .yes ∧ e.refutes check_de57a38d7235_48.conduct = .no) ∧
    (review check_de57a38d7235_48 e = absent check_de57a38d7235_48.mode ↔ eligible check_de57a38d7235_48 e ∧
      e.confirms check_de57a38d7235_48.conduct = .no ∧ e.refutes check_de57a38d7235_48.conduct = .yes) ∧
    (review check_de57a38d7235_48 e = .conflict ↔ eligible check_de57a38d7235_48 e ∧
      e.confirms check_de57a38d7235_48.conduct = .yes ∧ e.refutes check_de57a38d7235_48.conduct = .yes) :=
  outcomes check_de57a38d7235_48 e
example : tests check_de57a38d7235_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十五条（节选）　商品房预购销合同应当附有预购商品房项目及楼层的平面图，并在平面图上标明预购人所购商品房的楼号、楼层和房号的位置。
应为事项正反记录核对
-/
def check_104061040fa4_25 : Rule :=
  ⟨"商品房预购销合同", .duty, "附有预购商品房项目及楼层的平面图，并在平面图上标明预购人所购商品房的楼号、楼层和房号的位置"⟩
theorem rule_104061040fa4_25 (e : Evidence) :
    (review check_104061040fa4_25 e = present check_104061040fa4_25.mode ↔ eligible check_104061040fa4_25 e ∧
      e.confirms check_104061040fa4_25.conduct = .yes ∧ e.refutes check_104061040fa4_25.conduct = .no) ∧
    (review check_104061040fa4_25 e = absent check_104061040fa4_25.mode ↔ eligible check_104061040fa4_25 e ∧
      e.confirms check_104061040fa4_25.conduct = .no ∧ e.refutes check_104061040fa4_25.conduct = .yes) ∧
    (review check_104061040fa4_25 e = .conflict ↔ eligible check_104061040fa4_25 e ∧
      e.confirms check_104061040fa4_25.conduct = .yes ∧ e.refutes check_104061040fa4_25.conduct = .yes) :=
  outcomes check_104061040fa4_25 e
example : tests check_104061040fa4_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第五条（节选）　产生、收集、贮存、运输、利用、处置固体废物的企业事业单位和其他生产经营者，应当采取措施，防止或者减少固体废物污染环境，并依法承担固体废物污染环境防治责任。
应为事项正反记录核对
-/
def check_1a1749b365d1_5 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的企业事业单位和其他生产经营者，", .duty, "采取措施，防止或者减少固体废物污染环境，并依法承担固体废物污染环境防治责任"⟩
theorem rule_1a1749b365d1_5 (e : Evidence) :
    (review check_1a1749b365d1_5 e = present check_1a1749b365d1_5.mode ↔ eligible check_1a1749b365d1_5 e ∧
      e.confirms check_1a1749b365d1_5.conduct = .yes ∧ e.refutes check_1a1749b365d1_5.conduct = .no) ∧
    (review check_1a1749b365d1_5 e = absent check_1a1749b365d1_5.mode ↔ eligible check_1a1749b365d1_5 e ∧
      e.confirms check_1a1749b365d1_5.conduct = .no ∧ e.refutes check_1a1749b365d1_5.conduct = .yes) ∧
    (review check_1a1749b365d1_5 e = .conflict ↔ eligible check_1a1749b365d1_5 e ∧
      e.confirms check_1a1749b365d1_5.conduct = .yes ∧ e.refutes check_1a1749b365d1_5.conduct = .yes) :=
  outcomes check_1a1749b365d1_5 e
example : tests check_1a1749b365d1_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十四条（节选）　人民政府受理的土地权属纠纷案件，能够调解的，应当根据自愿和合法的原则，在查明事实、分清是非的基础上进行调解，促使当事人互相谅解，达成协议。
应为事项正反记录核对
-/
def check_b7e614c390f1_14 : Rule :=
  ⟨"人民政府受理的土地权属纠纷案件，能够调解的，", .duty, "根据自愿和合法的原则，在查明事实、分清是非的基础上进行调解，促使当事人互相谅解，达成协议"⟩
theorem rule_b7e614c390f1_14 (e : Evidence) :
    (review check_b7e614c390f1_14 e = present check_b7e614c390f1_14.mode ↔ eligible check_b7e614c390f1_14 e ∧
      e.confirms check_b7e614c390f1_14.conduct = .yes ∧ e.refutes check_b7e614c390f1_14.conduct = .no) ∧
    (review check_b7e614c390f1_14 e = absent check_b7e614c390f1_14.mode ↔ eligible check_b7e614c390f1_14 e ∧
      e.confirms check_b7e614c390f1_14.conduct = .no ∧ e.refutes check_b7e614c390f1_14.conduct = .yes) ∧
    (review check_b7e614c390f1_14 e = .conflict ↔ eligible check_b7e614c390f1_14 e ∧
      e.confirms check_b7e614c390f1_14.conduct = .yes ∧ e.refutes check_b7e614c390f1_14.conduct = .yes) :=
  outcomes check_b7e614c390f1_14 e
example : tests check_b7e614c390f1_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十九条（节选）　社会稳定风险评估应当有被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加，充分听取其意见。
应为事项正反记录核对
-/
def check_1495b88b4382_29 : Rule :=
  ⟨"社会稳定风险评估", .duty, "有被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人参加，充分听取其意见"⟩
theorem rule_1495b88b4382_29 (e : Evidence) :
    (review check_1495b88b4382_29 e = present check_1495b88b4382_29.mode ↔ eligible check_1495b88b4382_29 e ∧
      e.confirms check_1495b88b4382_29.conduct = .yes ∧ e.refutes check_1495b88b4382_29.conduct = .no) ∧
    (review check_1495b88b4382_29 e = absent check_1495b88b4382_29.mode ↔ eligible check_1495b88b4382_29 e ∧
      e.confirms check_1495b88b4382_29.conduct = .no ∧ e.refutes check_1495b88b4382_29.conduct = .yes) ∧
    (review check_1495b88b4382_29 e = .conflict ↔ eligible check_1495b88b4382_29 e ∧
      e.confirms check_1495b88b4382_29.conduct = .yes ∧ e.refutes check_1495b88b4382_29.conduct = .yes) :=
  outcomes check_1495b88b4382_29 e
example : tests check_1495b88b4382_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十五条（节选）　因自然变化、行政区划的调整和城乡建设等原因而消失的地名，当地地名主管部门或者专业主管部门应当予以销名。
应为事项正反记录核对
-/
def check_de589094c9ee_15 : Rule :=
  ⟨"因自然变化、行政区划的调整和城乡建设等原因而消失的地名，当地地名主管部门或者专业主管部门", .duty, "予以销名"⟩
theorem rule_de589094c9ee_15 (e : Evidence) :
    (review check_de589094c9ee_15 e = present check_de589094c9ee_15.mode ↔ eligible check_de589094c9ee_15 e ∧
      e.confirms check_de589094c9ee_15.conduct = .yes ∧ e.refutes check_de589094c9ee_15.conduct = .no) ∧
    (review check_de589094c9ee_15 e = absent check_de589094c9ee_15.mode ↔ eligible check_de589094c9ee_15 e ∧
      e.confirms check_de589094c9ee_15.conduct = .no ∧ e.refutes check_de589094c9ee_15.conduct = .yes) ∧
    (review check_de589094c9ee_15 e = .conflict ↔ eligible check_de589094c9ee_15 e ∧
      e.confirms check_de589094c9ee_15.conduct = .yes ∧ e.refutes check_de589094c9ee_15.conduct = .yes) :=
  outcomes check_de589094c9ee_15 e
example : tests check_de589094c9ee_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任。
应为事项正反记录核对
-/
def check_a9ef6a47ad76_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任"⟩
theorem rule_a9ef6a47ad76_6 (e : Evidence) :
    (review check_a9ef6a47ad76_6 e = present check_a9ef6a47ad76_6.mode ↔ eligible check_a9ef6a47ad76_6 e ∧
      e.confirms check_a9ef6a47ad76_6.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_6.conduct = .no) ∧
    (review check_a9ef6a47ad76_6 e = absent check_a9ef6a47ad76_6.mode ↔ eligible check_a9ef6a47ad76_6 e ∧
      e.confirms check_a9ef6a47ad76_6.conduct = .no ∧ e.refutes check_a9ef6a47ad76_6.conduct = .yes) ∧
    (review check_a9ef6a47ad76_6 e = .conflict ↔ eligible check_a9ef6a47ad76_6 e ∧
      e.confirms check_a9ef6a47ad76_6.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_6.conduct = .yes) :=
  outcomes check_a9ef6a47ad76_6 e
example : tests check_a9ef6a47ad76_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七条（节选）　地方立法应当丰富立法形式，增强立法的针对性、适用性、可操作性。
应为事项正反记录核对
-/
def check_a9ef6a47ad76_7 : Rule :=
  ⟨"地方立法", .duty, "丰富立法形式，增强立法的针对性、适用性、可操作性"⟩
theorem rule_a9ef6a47ad76_7 (e : Evidence) :
    (review check_a9ef6a47ad76_7 e = present check_a9ef6a47ad76_7.mode ↔ eligible check_a9ef6a47ad76_7 e ∧
      e.confirms check_a9ef6a47ad76_7.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_7.conduct = .no) ∧
    (review check_a9ef6a47ad76_7 e = absent check_a9ef6a47ad76_7.mode ↔ eligible check_a9ef6a47ad76_7 e ∧
      e.confirms check_a9ef6a47ad76_7.conduct = .no ∧ e.refutes check_a9ef6a47ad76_7.conduct = .yes) ∧
    (review check_a9ef6a47ad76_7 e = .conflict ↔ eligible check_a9ef6a47ad76_7 e ∧
      e.confirms check_a9ef6a47ad76_7.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_7.conduct = .yes) :=
  outcomes check_a9ef6a47ad76_7 e
example : tests check_a9ef6a47ad76_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_a9ef6a47ad76_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_a9ef6a47ad76_8 (e : Evidence) :
    (review check_a9ef6a47ad76_8 e = present check_a9ef6a47ad76_8.mode ↔ eligible check_a9ef6a47ad76_8 e ∧
      e.confirms check_a9ef6a47ad76_8.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_8.conduct = .no) ∧
    (review check_a9ef6a47ad76_8 e = absent check_a9ef6a47ad76_8.mode ↔ eligible check_a9ef6a47ad76_8 e ∧
      e.confirms check_a9ef6a47ad76_8.conduct = .no ∧ e.refutes check_a9ef6a47ad76_8.conduct = .yes) ∧
    (review check_a9ef6a47ad76_8 e = .conflict ↔ eligible check_a9ef6a47ad76_8 e ∧
      e.confirms check_a9ef6a47ad76_8.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_8.conduct = .yes) :=
  outcomes check_a9ef6a47ad76_8 e
example : tests check_a9ef6a47ad76_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十一条（节选）　报请批准地方性法规、自治条例和单行条例的报告应当附法规文本及其说明。
应为事项正反记录核对
-/
def check_a9ef6a47ad76_81 : Rule :=
  ⟨"报请批准地方性法规、自治条例和单行条例的报告", .duty, "附法规文本及其说明"⟩
theorem rule_a9ef6a47ad76_81 (e : Evidence) :
    (review check_a9ef6a47ad76_81 e = present check_a9ef6a47ad76_81.mode ↔ eligible check_a9ef6a47ad76_81 e ∧
      e.confirms check_a9ef6a47ad76_81.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_81.conduct = .no) ∧
    (review check_a9ef6a47ad76_81 e = absent check_a9ef6a47ad76_81.mode ↔ eligible check_a9ef6a47ad76_81 e ∧
      e.confirms check_a9ef6a47ad76_81.conduct = .no ∧ e.refutes check_a9ef6a47ad76_81.conduct = .yes) ∧
    (review check_a9ef6a47ad76_81 e = .conflict ↔ eligible check_a9ef6a47ad76_81 e ∧
      e.confirms check_a9ef6a47ad76_81.conduct = .yes ∧ e.refutes check_a9ef6a47ad76_81.conduct = .yes) :=
  outcomes check_a9ef6a47ad76_81 e
example : tests check_a9ef6a47ad76_81 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第二十条（节选）　城市规划区范围内的土地使用权出让、划拨以及建设用地的规划许可应当以控制性详细规划为依据。
应为事项正反记录核对
-/
def check_dca7ece526e2_20 : Rule :=
  ⟨"城市规划区范围内的土地使用权出让、划拨以及建设用地的规划许可", .duty, "以控制性详细规划为依据"⟩
theorem rule_dca7ece526e2_20 (e : Evidence) :
    (review check_dca7ece526e2_20 e = present check_dca7ece526e2_20.mode ↔ eligible check_dca7ece526e2_20 e ∧
      e.confirms check_dca7ece526e2_20.conduct = .yes ∧ e.refutes check_dca7ece526e2_20.conduct = .no) ∧
    (review check_dca7ece526e2_20 e = absent check_dca7ece526e2_20.mode ↔ eligible check_dca7ece526e2_20 e ∧
      e.confirms check_dca7ece526e2_20.conduct = .no ∧ e.refutes check_dca7ece526e2_20.conduct = .yes) ∧
    (review check_dca7ece526e2_20 e = .conflict ↔ eligible check_dca7ece526e2_20 e ∧
      e.confirms check_dca7ece526e2_20.conduct = .yes ∧ e.refutes check_dca7ece526e2_20.conduct = .yes) :=
  outcomes check_dca7ece526e2_20 e
example : tests check_dca7ece526e2_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十六条（节选）　城市绿化建设应当兼顾道路、管线安全使用和树木的正常生长，与地上地下的管线及其他设施保持国家标准规定的安全间距。
应为事项正反记录核对
-/
def check_1048d414593e_16 : Rule :=
  ⟨"城市绿化建设", .duty, "兼顾道路、管线安全使用和树木的正常生长，与地上地下的管线及其他设施保持国家标准规定的安全间距"⟩
theorem rule_1048d414593e_16 (e : Evidence) :
    (review check_1048d414593e_16 e = present check_1048d414593e_16.mode ↔ eligible check_1048d414593e_16 e ∧
      e.confirms check_1048d414593e_16.conduct = .yes ∧ e.refutes check_1048d414593e_16.conduct = .no) ∧
    (review check_1048d414593e_16 e = absent check_1048d414593e_16.mode ↔ eligible check_1048d414593e_16 e ∧
      e.confirms check_1048d414593e_16.conduct = .no ∧ e.refutes check_1048d414593e_16.conduct = .yes) ∧
    (review check_1048d414593e_16 e = .conflict ↔ eligible check_1048d414593e_16 e ∧
      e.confirms check_1048d414593e_16.conduct = .yes ∧ e.refutes check_1048d414593e_16.conduct = .yes) :=
  outcomes check_1048d414593e_16 e
example : tests check_1048d414593e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十五条（节选）　经出租人同意，承租人可以将租赁房屋的一部分或者全部转租给第三人。
可选事项正反记录核对
-/
def check_82befb60cb79_25 : Rule :=
  ⟨"经出租人同意，承租人", .choice, "将租赁房屋的一部分或者全部转租给第三人"⟩
theorem rule_82befb60cb79_25 (e : Evidence) :
    (review check_82befb60cb79_25 e = present check_82befb60cb79_25.mode ↔ eligible check_82befb60cb79_25 e ∧
      e.confirms check_82befb60cb79_25.conduct = .yes ∧ e.refutes check_82befb60cb79_25.conduct = .no) ∧
    (review check_82befb60cb79_25 e = absent check_82befb60cb79_25.mode ↔ eligible check_82befb60cb79_25 e ∧
      e.confirms check_82befb60cb79_25.conduct = .no ∧ e.refutes check_82befb60cb79_25.conduct = .yes) ∧
    (review check_82befb60cb79_25 e = .conflict ↔ eligible check_82befb60cb79_25 e ∧
      e.confirms check_82befb60cb79_25.conduct = .yes ∧ e.refutes check_82befb60cb79_25.conduct = .yes) :=
  outcomes check_82befb60cb79_25 e
example : tests check_82befb60cb79_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十四条（节选）　在法定劳动年龄内、有劳动能力、有就业意愿、处于无业状态的人员，可以到公共就业服务机构或者社会保险经办机构依法办理失业登记。
可选事项正反记录核对
-/
def check_9a248f14b8e5_14 : Rule :=
  ⟨"在法定劳动年龄内、有劳动能力、有就业意愿、处于无业状态的人员，", .choice, "到公共就业服务机构或者社会保险经办机构依法办理失业登记"⟩
theorem rule_9a248f14b8e5_14 (e : Evidence) :
    (review check_9a248f14b8e5_14 e = present check_9a248f14b8e5_14.mode ↔ eligible check_9a248f14b8e5_14 e ∧
      e.confirms check_9a248f14b8e5_14.conduct = .yes ∧ e.refutes check_9a248f14b8e5_14.conduct = .no) ∧
    (review check_9a248f14b8e5_14 e = absent check_9a248f14b8e5_14.mode ↔ eligible check_9a248f14b8e5_14 e ∧
      e.confirms check_9a248f14b8e5_14.conduct = .no ∧ e.refutes check_9a248f14b8e5_14.conduct = .yes) ∧
    (review check_9a248f14b8e5_14 e = .conflict ↔ eligible check_9a248f14b8e5_14 e ∧
      e.confirms check_9a248f14b8e5_14.conduct = .yes ∧ e.refutes check_9a248f14b8e5_14.conduct = .yes) :=
  outcomes check_9a248f14b8e5_14 e
example : tests check_9a248f14b8e5_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十三条（节选）　幼儿园组织幼儿一日生活，保教人员应当在现场照管幼儿。
应为事项正反记录核对
-/
def check_1f6be3fb7d81_23 : Rule :=
  ⟨"幼儿园组织幼儿一日生活，保教人员", .duty, "在现场照管幼儿"⟩
theorem rule_1f6be3fb7d81_23 (e : Evidence) :
    (review check_1f6be3fb7d81_23 e = present check_1f6be3fb7d81_23.mode ↔ eligible check_1f6be3fb7d81_23 e ∧
      e.confirms check_1f6be3fb7d81_23.conduct = .yes ∧ e.refutes check_1f6be3fb7d81_23.conduct = .no) ∧
    (review check_1f6be3fb7d81_23 e = absent check_1f6be3fb7d81_23.mode ↔ eligible check_1f6be3fb7d81_23 e ∧
      e.confirms check_1f6be3fb7d81_23.conduct = .no ∧ e.refutes check_1f6be3fb7d81_23.conduct = .yes) ∧
    (review check_1f6be3fb7d81_23 e = .conflict ↔ eligible check_1f6be3fb7d81_23 e ∧
      e.confirms check_1f6be3fb7d81_23.conduct = .yes ∧ e.refutes check_1f6be3fb7d81_23.conduct = .yes) :=
  outcomes check_1f6be3fb7d81_23 e
example : tests check_1f6be3fb7d81_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十六条（节选）　人民调解员开展调解工作应当佩戴全国统一的人民调解徽章。
应为事项正反记录核对
-/
def check_7bba3c8420ee_26 : Rule :=
  ⟨"人民调解员开展调解工作", .duty, "佩戴全国统一的人民调解徽章"⟩
theorem rule_7bba3c8420ee_26 (e : Evidence) :
    (review check_7bba3c8420ee_26 e = present check_7bba3c8420ee_26.mode ↔ eligible check_7bba3c8420ee_26 e ∧
      e.confirms check_7bba3c8420ee_26.conduct = .yes ∧ e.refutes check_7bba3c8420ee_26.conduct = .no) ∧
    (review check_7bba3c8420ee_26 e = absent check_7bba3c8420ee_26.mode ↔ eligible check_7bba3c8420ee_26 e ∧
      e.confirms check_7bba3c8420ee_26.conduct = .no ∧ e.refutes check_7bba3c8420ee_26.conduct = .yes) ∧
    (review check_7bba3c8420ee_26 e = .conflict ↔ eligible check_7bba3c8420ee_26 e ∧
      e.confirms check_7bba3c8420ee_26.conduct = .yes ∧ e.refutes check_7bba3c8420ee_26.conduct = .yes) :=
  outcomes check_7bba3c8420ee_26 e
example : tests check_7bba3c8420ee_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十七条（节选）　人民调解委员会的设立单位、设立单位的主管部门或者特定行业主管部门应当支持、配合司法行政部门和基层人民法院对人民调解委员会的指导工作。
应为事项正反记录核对
-/
def check_7bba3c8420ee_47 : Rule :=
  ⟨"人民调解委员会的设立单位、设立单位的主管部门或者特定行业主管部门", .duty, "支持、配合司法行政部门和基层人民法院对人民调解委员会的指导工作"⟩
theorem rule_7bba3c8420ee_47 (e : Evidence) :
    (review check_7bba3c8420ee_47 e = present check_7bba3c8420ee_47.mode ↔ eligible check_7bba3c8420ee_47 e ∧
      e.confirms check_7bba3c8420ee_47.conduct = .yes ∧ e.refutes check_7bba3c8420ee_47.conduct = .no) ∧
    (review check_7bba3c8420ee_47 e = absent check_7bba3c8420ee_47.mode ↔ eligible check_7bba3c8420ee_47 e ∧
      e.confirms check_7bba3c8420ee_47.conduct = .no ∧ e.refutes check_7bba3c8420ee_47.conduct = .yes) ∧
    (review check_7bba3c8420ee_47 e = .conflict ↔ eligible check_7bba3c8420ee_47 e ∧
      e.confirms check_7bba3c8420ee_47.conduct = .yes ∧ e.refutes check_7bba3c8420ee_47.conduct = .yes) :=
  outcomes check_7bba3c8420ee_47 e
example : tests check_7bba3c8420ee_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十一条（节选）　财政、审计等部门应当予以监督、检查。
应为事项正反记录核对
-/
def check_310e80837642_21 : Rule :=
  ⟨"财政、审计等部门", .duty, "予以监督、检查"⟩
theorem rule_310e80837642_21 (e : Evidence) :
    (review check_310e80837642_21 e = present check_310e80837642_21.mode ↔ eligible check_310e80837642_21 e ∧
      e.confirms check_310e80837642_21.conduct = .yes ∧ e.refutes check_310e80837642_21.conduct = .no) ∧
    (review check_310e80837642_21 e = absent check_310e80837642_21.mode ↔ eligible check_310e80837642_21 e ∧
      e.confirms check_310e80837642_21.conduct = .no ∧ e.refutes check_310e80837642_21.conduct = .yes) ∧
    (review check_310e80837642_21 e = .conflict ↔ eligible check_310e80837642_21 e ∧
      e.confirms check_310e80837642_21.conduct = .yes ∧ e.refutes check_310e80837642_21.conduct = .yes) :=
  outcomes check_310e80837642_21 e
example : tests check_310e80837642_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十一条（节选）　对依法实行价格听证目录管理的关系群众切身利益的公用事业价格、公益性服务价格和自然垄断经营的商品价格和服务价格，政府价格主管部门应当进行价格听证。
应为事项正反记录核对
-/
def check_a286ee24b324_21 : Rule :=
  ⟨"对依法实行价格听证目录管理的关系群众切身利益的公用事业价格、公益性服务价格和自然垄断经营的商品价格和服务价格，政府价格主管部门", .duty, "进行价格听证"⟩
theorem rule_a286ee24b324_21 (e : Evidence) :
    (review check_a286ee24b324_21 e = present check_a286ee24b324_21.mode ↔ eligible check_a286ee24b324_21 e ∧
      e.confirms check_a286ee24b324_21.conduct = .yes ∧ e.refutes check_a286ee24b324_21.conduct = .no) ∧
    (review check_a286ee24b324_21 e = absent check_a286ee24b324_21.mode ↔ eligible check_a286ee24b324_21 e ∧
      e.confirms check_a286ee24b324_21.conduct = .no ∧ e.refutes check_a286ee24b324_21.conduct = .yes) ∧
    (review check_a286ee24b324_21 e = .conflict ↔ eligible check_a286ee24b324_21 e ∧
      e.confirms check_a286ee24b324_21.conduct = .yes ∧ e.refutes check_a286ee24b324_21.conduct = .yes) :=
  outcomes check_a286ee24b324_21 e
example : tests check_a286ee24b324_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十四条（节选）　省人民政府价格主管部门和其他有定价权的主管部门以及经省人民政府授权的市、县人民政府应当对制定、调整的政府指导价、政府定价进行跟踪调查和评估，根据本办法第十六条所列定价依据和社会各方面反映，按照规定的定价权限和程序适时调整价格。
应为事项正反记录核对
-/
def check_a286ee24b324_24 : Rule :=
  ⟨"省人民政府价格主管部门和其他有定价权的主管部门以及经省人民政府授权的市、县人民政府", .duty, "对制定、调整的政府指导价、政府定价进行跟踪调查和评估，根据本办法第十六条所列定价依据和社会各方面反映，按照规定的定价权限和程序适时调整价格"⟩
theorem rule_a286ee24b324_24 (e : Evidence) :
    (review check_a286ee24b324_24 e = present check_a286ee24b324_24.mode ↔ eligible check_a286ee24b324_24 e ∧
      e.confirms check_a286ee24b324_24.conduct = .yes ∧ e.refutes check_a286ee24b324_24.conduct = .no) ∧
    (review check_a286ee24b324_24 e = absent check_a286ee24b324_24.mode ↔ eligible check_a286ee24b324_24 e ∧
      e.confirms check_a286ee24b324_24.conduct = .no ∧ e.refutes check_a286ee24b324_24.conduct = .yes) ∧
    (review check_a286ee24b324_24 e = .conflict ↔ eligible check_a286ee24b324_24 e ∧
      e.confirms check_a286ee24b324_24.conduct = .yes ∧ e.refutes check_a286ee24b324_24.conduct = .yes) :=
  outcomes check_a286ee24b324_24 e
example : tests check_a286ee24b324_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十条（节选）　互联网平台企业在制定或者修改进入退出、订单分配、计件单价、抽成比例、报酬支付、工作时间、职业安全、奖惩等直接涉及劳动者权益的制度规则、平台算法时，应当充分考虑女性劳动者的特殊权益，听取工会、妇女组织、女性劳动者的意见、建议。
应为事项正反记录核对
-/
def check_085a7ebd5578_40 : Rule :=
  ⟨"互联网平台企业在制定或者修改进入退出、订单分配、计件单价、抽成比例、报酬支付、工作时间、职业安全、奖惩等直接涉及劳动者权益的制度规则、平台算法时，", .duty, "充分考虑女性劳动者的特殊权益，听取工会、妇女组织、女性劳动者的意见、建议"⟩
theorem rule_085a7ebd5578_40 (e : Evidence) :
    (review check_085a7ebd5578_40 e = present check_085a7ebd5578_40.mode ↔ eligible check_085a7ebd5578_40 e ∧
      e.confirms check_085a7ebd5578_40.conduct = .yes ∧ e.refutes check_085a7ebd5578_40.conduct = .no) ∧
    (review check_085a7ebd5578_40 e = absent check_085a7ebd5578_40.mode ↔ eligible check_085a7ebd5578_40 e ∧
      e.confirms check_085a7ebd5578_40.conduct = .no ∧ e.refutes check_085a7ebd5578_40.conduct = .yes) ∧
    (review check_085a7ebd5578_40 e = .conflict ↔ eligible check_085a7ebd5578_40 e ∧
      e.confirms check_085a7ebd5578_40.conduct = .yes ∧ e.refutes check_085a7ebd5578_40.conduct = .yes) :=
  outcomes check_085a7ebd5578_40 e
example : tests check_085a7ebd5578_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十条（节选）　用人单位录用女职工，不得在劳动合同中约定限制女职工结婚、生育等含有性别歧视内容的条款。
禁止事项正反记录核对
-/
def check_2445601d2c54_20 : Rule :=
  ⟨"用人单位录用女职工，", .ban, "在劳动合同中约定限制女职工结婚、生育等含有性别歧视内容的条款"⟩
theorem rule_2445601d2c54_20 (e : Evidence) :
    (review check_2445601d2c54_20 e = present check_2445601d2c54_20.mode ↔ eligible check_2445601d2c54_20 e ∧
      e.confirms check_2445601d2c54_20.conduct = .yes ∧ e.refutes check_2445601d2c54_20.conduct = .no) ∧
    (review check_2445601d2c54_20 e = absent check_2445601d2c54_20.mode ↔ eligible check_2445601d2c54_20 e ∧
      e.confirms check_2445601d2c54_20.conduct = .no ∧ e.refutes check_2445601d2c54_20.conduct = .yes) ∧
    (review check_2445601d2c54_20 e = .conflict ↔ eligible check_2445601d2c54_20 e ∧
      e.confirms check_2445601d2c54_20.conduct = .yes ∧ e.refutes check_2445601d2c54_20.conduct = .yes) :=
  outcomes check_2445601d2c54_20 e
example : tests check_2445601d2c54_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十三条（节选）　回收企业应当严格按照国家有关规定以及相关标准、技术规范要求，对回收的废旧电器电子产品、机电设备和机动车进行拆解和再利用。
应为事项正反记录核对
-/
def check_c16cb11b4deb_33 : Rule :=
  ⟨"回收企业", .duty, "严格按照国家有关规定以及相关标准、技术规范要求，对回收的废旧电器电子产品、机电设备和机动车进行拆解和再利用"⟩
theorem rule_c16cb11b4deb_33 (e : Evidence) :
    (review check_c16cb11b4deb_33 e = present check_c16cb11b4deb_33.mode ↔ eligible check_c16cb11b4deb_33 e ∧
      e.confirms check_c16cb11b4deb_33.conduct = .yes ∧ e.refutes check_c16cb11b4deb_33.conduct = .no) ∧
    (review check_c16cb11b4deb_33 e = absent check_c16cb11b4deb_33.mode ↔ eligible check_c16cb11b4deb_33 e ∧
      e.confirms check_c16cb11b4deb_33.conduct = .no ∧ e.refutes check_c16cb11b4deb_33.conduct = .yes) ∧
    (review check_c16cb11b4deb_33 e = .conflict ↔ eligible check_c16cb11b4deb_33 e ∧
      e.confirms check_c16cb11b4deb_33.conduct = .yes ∧ e.refutes check_c16cb11b4deb_33.conduct = .yes) :=
  outcomes check_c16cb11b4deb_33 e
example : tests check_c16cb11b4deb_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四十条（节选）　在保证建设工程质量的前提下，建设、施工单位应当优先采用建筑废弃物及其制成品回用于建设工程。
应为事项正反记录核对
-/
def check_c16cb11b4deb_40 : Rule :=
  ⟨"在保证建设工程质量的前提下，建设、施工单位", .duty, "优先采用建筑废弃物及其制成品回用于建设工程"⟩
theorem rule_c16cb11b4deb_40 (e : Evidence) :
    (review check_c16cb11b4deb_40 e = present check_c16cb11b4deb_40.mode ↔ eligible check_c16cb11b4deb_40 e ∧
      e.confirms check_c16cb11b4deb_40.conduct = .yes ∧ e.refutes check_c16cb11b4deb_40.conduct = .no) ∧
    (review check_c16cb11b4deb_40 e = absent check_c16cb11b4deb_40.mode ↔ eligible check_c16cb11b4deb_40 e ∧
      e.confirms check_c16cb11b4deb_40.conduct = .no ∧ e.refutes check_c16cb11b4deb_40.conduct = .yes) ∧
    (review check_c16cb11b4deb_40 e = .conflict ↔ eligible check_c16cb11b4deb_40 e ∧
      e.confirms check_c16cb11b4deb_40.conduct = .yes ∧ e.refutes check_c16cb11b4deb_40.conduct = .yes) :=
  outcomes check_c16cb11b4deb_40 e
example : tests check_c16cb11b4deb_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第十七条（节选）　有条件的残疾人教育机构、残疾人集中就业的企业事业单位、工疗或者农疗机构、辅助性或者庇护性就业机构，应当根据实际需要配备康复专业技术人员，指导残疾人康复训练。
应为事项正反记录核对
-/
def check_effc2d126e0f_17 : Rule :=
  ⟨"有条件的残疾人教育机构、残疾人集中就业的企业事业单位、工疗或者农疗机构、辅助性或者庇护性就业机构，", .duty, "根据实际需要配备康复专业技术人员，指导残疾人康复训练"⟩
theorem rule_effc2d126e0f_17 (e : Evidence) :
    (review check_effc2d126e0f_17 e = present check_effc2d126e0f_17.mode ↔ eligible check_effc2d126e0f_17 e ∧
      e.confirms check_effc2d126e0f_17.conduct = .yes ∧ e.refutes check_effc2d126e0f_17.conduct = .no) ∧
    (review check_effc2d126e0f_17 e = absent check_effc2d126e0f_17.mode ↔ eligible check_effc2d126e0f_17 e ∧
      e.confirms check_effc2d126e0f_17.conduct = .no ∧ e.refutes check_effc2d126e0f_17.conduct = .yes) ∧
    (review check_effc2d126e0f_17 e = .conflict ↔ eligible check_effc2d126e0f_17 e ∧
      e.confirms check_effc2d126e0f_17.conduct = .yes ∧ e.refutes check_effc2d126e0f_17.conduct = .yes) :=
  outcomes check_effc2d126e0f_17 e
example : tests check_effc2d126e0f_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十七条（节选）　安排残疾人就业的用人单位，应当与残疾人签订一年以上的劳动合同，并根据其残疾程度安排适宜的工种和岗位，按时足额支付工资，按照规定为其办理社会保险。
应为事项正反记录核对
-/
def check_effc2d126e0f_37 : Rule :=
  ⟨"安排残疾人就业的用人单位，", .duty, "与残疾人签订一年以上的劳动合同，并根据其残疾程度安排适宜的工种和岗位，按时足额支付工资，按照规定为其办理社会保险"⟩
theorem rule_effc2d126e0f_37 (e : Evidence) :
    (review check_effc2d126e0f_37 e = present check_effc2d126e0f_37.mode ↔ eligible check_effc2d126e0f_37 e ∧
      e.confirms check_effc2d126e0f_37.conduct = .yes ∧ e.refutes check_effc2d126e0f_37.conduct = .no) ∧
    (review check_effc2d126e0f_37 e = absent check_effc2d126e0f_37.mode ↔ eligible check_effc2d126e0f_37 e ∧
      e.confirms check_effc2d126e0f_37.conduct = .no ∧ e.refutes check_effc2d126e0f_37.conduct = .yes) ∧
    (review check_effc2d126e0f_37 e = .conflict ↔ eligible check_effc2d126e0f_37 e ∧
      e.confirms check_effc2d126e0f_37.conduct = .yes ∧ e.refutes check_effc2d126e0f_37.conduct = .yes) :=
  outcomes check_effc2d126e0f_37 e
example : tests check_effc2d126e0f_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十九条（节选）　对获得最低生活保障救助后生活仍有困难的重度残疾、一户多残、老残一体等特殊困难的残疾人，县级以上人民政府应当采取其他救助措施保障其基本生活。
应为事项正反记录核对
-/
def check_effc2d126e0f_49 : Rule :=
  ⟨"对获得最低生活保障救助后生活仍有困难的重度残疾、一户多残、老残一体等特殊困难的残疾人，县级以上人民政府", .duty, "采取其他救助措施保障其基本生活"⟩
theorem rule_effc2d126e0f_49 (e : Evidence) :
    (review check_effc2d126e0f_49 e = present check_effc2d126e0f_49.mode ↔ eligible check_effc2d126e0f_49 e ∧
      e.confirms check_effc2d126e0f_49.conduct = .yes ∧ e.refutes check_effc2d126e0f_49.conduct = .no) ∧
    (review check_effc2d126e0f_49 e = absent check_effc2d126e0f_49.mode ↔ eligible check_effc2d126e0f_49 e ∧
      e.confirms check_effc2d126e0f_49.conduct = .no ∧ e.refutes check_effc2d126e0f_49.conduct = .yes) ∧
    (review check_effc2d126e0f_49 e = .conflict ↔ eligible check_effc2d126e0f_49 e ∧
      e.confirms check_effc2d126e0f_49.conduct = .yes ∧ e.refutes check_effc2d126e0f_49.conduct = .yes) :=
  outcomes check_effc2d126e0f_49 e
example : tests check_effc2d126e0f_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三条（节选）　民办学校应当坚持社会主义的办学方向，全面贯彻国家的教育方针，依法办学，保证教育教学质量。
应为事项正反记录核对
-/
def check_3af66db4b8d8_3 : Rule :=
  ⟨"民办学校", .duty, "坚持社会主义的办学方向，全面贯彻国家的教育方针，依法办学，保证教育教学质量"⟩
theorem rule_3af66db4b8d8_3 (e : Evidence) :
    (review check_3af66db4b8d8_3 e = present check_3af66db4b8d8_3.mode ↔ eligible check_3af66db4b8d8_3 e ∧
      e.confirms check_3af66db4b8d8_3.conduct = .yes ∧ e.refutes check_3af66db4b8d8_3.conduct = .no) ∧
    (review check_3af66db4b8d8_3 e = absent check_3af66db4b8d8_3.mode ↔ eligible check_3af66db4b8d8_3 e ∧
      e.confirms check_3af66db4b8d8_3.conduct = .no ∧ e.refutes check_3af66db4b8d8_3.conduct = .yes) ∧
    (review check_3af66db4b8d8_3 e = .conflict ↔ eligible check_3af66db4b8d8_3 e ∧
      e.confirms check_3af66db4b8d8_3.conduct = .yes ∧ e.refutes check_3af66db4b8d8_3.conduct = .yes) :=
  outcomes check_3af66db4b8d8_3 e
example : tests check_3af66db4b8d8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十二条（节选）　任何单位不得违法向民办学校收取任何费用。
禁止事项正反记录核对
-/
def check_3af66db4b8d8_32 : Rule :=
  ⟨"任何单位", .ban, "违法向民办学校收取任何费用"⟩
theorem rule_3af66db4b8d8_32 (e : Evidence) :
    (review check_3af66db4b8d8_32 e = present check_3af66db4b8d8_32.mode ↔ eligible check_3af66db4b8d8_32 e ∧
      e.confirms check_3af66db4b8d8_32.conduct = .yes ∧ e.refutes check_3af66db4b8d8_32.conduct = .no) ∧
    (review check_3af66db4b8d8_32 e = absent check_3af66db4b8d8_32.mode ↔ eligible check_3af66db4b8d8_32 e ∧
      e.confirms check_3af66db4b8d8_32.conduct = .no ∧ e.refutes check_3af66db4b8d8_32.conduct = .yes) ∧
    (review check_3af66db4b8d8_32 e = .conflict ↔ eligible check_3af66db4b8d8_32 e ∧
      e.confirms check_3af66db4b8d8_32.conduct = .yes ∧ e.refutes check_3af66db4b8d8_32.conduct = .yes) :=
  outcomes check_3af66db4b8d8_32 e
example : tests check_3af66db4b8d8_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十六条（节选）　对使用国有资产、接受政府经常性财政资助、接受社会捐赠的民办学校，政府有关部门应当加强监管。
应为事项正反记录核对
-/
def check_3af66db4b8d8_36 : Rule :=
  ⟨"对使用国有资产、接受政府经常性财政资助、接受社会捐赠的民办学校，政府有关部门", .duty, "加强监管"⟩
theorem rule_3af66db4b8d8_36 (e : Evidence) :
    (review check_3af66db4b8d8_36 e = present check_3af66db4b8d8_36.mode ↔ eligible check_3af66db4b8d8_36 e ∧
      e.confirms check_3af66db4b8d8_36.conduct = .yes ∧ e.refutes check_3af66db4b8d8_36.conduct = .no) ∧
    (review check_3af66db4b8d8_36 e = absent check_3af66db4b8d8_36.mode ↔ eligible check_3af66db4b8d8_36 e ∧
      e.confirms check_3af66db4b8d8_36.conduct = .no ∧ e.refutes check_3af66db4b8d8_36.conduct = .yes) ∧
    (review check_3af66db4b8d8_36 e = .conflict ↔ eligible check_3af66db4b8d8_36 e ∧
      e.confirms check_3af66db4b8d8_36.conduct = .yes ∧ e.refutes check_3af66db4b8d8_36.conduct = .yes) :=
  outcomes check_3af66db4b8d8_36 e
example : tests check_3af66db4b8d8_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十八条（节选）　取用水总量接近用水总量控制指标的地区，审批机关应当限制建设项目新增取水。
应为事项正反记录核对
-/
def check_f60d1610963a_28 : Rule :=
  ⟨"取用水总量接近用水总量控制指标的地区，审批机关", .duty, "限制建设项目新增取水"⟩
theorem rule_f60d1610963a_28 (e : Evidence) :
    (review check_f60d1610963a_28 e = present check_f60d1610963a_28.mode ↔ eligible check_f60d1610963a_28 e ∧
      e.confirms check_f60d1610963a_28.conduct = .yes ∧ e.refutes check_f60d1610963a_28.conduct = .no) ∧
    (review check_f60d1610963a_28 e = absent check_f60d1610963a_28.mode ↔ eligible check_f60d1610963a_28 e ∧
      e.confirms check_f60d1610963a_28.conduct = .no ∧ e.refutes check_f60d1610963a_28.conduct = .yes) ∧
    (review check_f60d1610963a_28 e = .conflict ↔ eligible check_f60d1610963a_28 e ∧
      e.confirms check_f60d1610963a_28.conduct = .yes ∧ e.refutes check_f60d1610963a_28.conduct = .yes) :=
  outcomes check_f60d1610963a_28 e
example : tests check_f60d1610963a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十条（节选）　从事矿山建设工程的设计和施工单位，必须取得县级以上建设行政主管部门颁发的《资格等级证书》，施工单位还需取得县级以上安监部门颁发的《施工安全资格证》。
应为事项正反记录核对
-/
def check_0450a1482a92_10 : Rule :=
  ⟨"从事矿山建设工程的设计和施工单位，", .duty, "取得县级以上建设行政主管部门颁发的《资格等级证书》，施工单位还需取得县级以上安监部门颁发的《施工安全资格证》"⟩
theorem rule_0450a1482a92_10 (e : Evidence) :
    (review check_0450a1482a92_10 e = present check_0450a1482a92_10.mode ↔ eligible check_0450a1482a92_10 e ∧
      e.confirms check_0450a1482a92_10.conduct = .yes ∧ e.refutes check_0450a1482a92_10.conduct = .no) ∧
    (review check_0450a1482a92_10 e = absent check_0450a1482a92_10.mode ↔ eligible check_0450a1482a92_10 e ∧
      e.confirms check_0450a1482a92_10.conduct = .no ∧ e.refutes check_0450a1482a92_10.conduct = .yes) ∧
    (review check_0450a1482a92_10 e = .conflict ↔ eligible check_0450a1482a92_10 e ∧
      e.confirms check_0450a1482a92_10.conduct = .yes ∧ e.refutes check_0450a1482a92_10.conduct = .yes) :=
  outcomes check_0450a1482a92_10 e
example : tests check_0450a1482a92_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十条（节选）　主持考核的计量行政主管部门应当采用量值比对、盲样检测和测量过程控制等方式，对计量标准进行监督管理。
应为事项正反记录核对
-/
def check_ee598fe0c04e_10 : Rule :=
  ⟨"主持考核的计量行政主管部门", .duty, "采用量值比对、盲样检测和测量过程控制等方式，对计量标准进行监督管理"⟩
theorem rule_ee598fe0c04e_10 (e : Evidence) :
    (review check_ee598fe0c04e_10 e = present check_ee598fe0c04e_10.mode ↔ eligible check_ee598fe0c04e_10 e ∧
      e.confirms check_ee598fe0c04e_10.conduct = .yes ∧ e.refutes check_ee598fe0c04e_10.conduct = .no) ∧
    (review check_ee598fe0c04e_10 e = absent check_ee598fe0c04e_10.mode ↔ eligible check_ee598fe0c04e_10 e ∧
      e.confirms check_ee598fe0c04e_10.conduct = .no ∧ e.refutes check_ee598fe0c04e_10.conduct = .yes) ∧
    (review check_ee598fe0c04e_10 e = .conflict ↔ eligible check_ee598fe0c04e_10 e ∧
      e.confirms check_ee598fe0c04e_10.conduct = .yes ∧ e.refutes check_ee598fe0c04e_10.conduct = .yes) :=
  outcomes check_ee598fe0c04e_10 e
example : tests check_ee598fe0c04e_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十六条（节选）　计量行政主管部门应当采取监督评审、比对试验和能力验证等方式，对计量认证获证机构进行监督管理。
应为事项正反记录核对
-/
def check_ee598fe0c04e_26 : Rule :=
  ⟨"计量行政主管部门", .duty, "采取监督评审、比对试验和能力验证等方式，对计量认证获证机构进行监督管理"⟩
theorem rule_ee598fe0c04e_26 (e : Evidence) :
    (review check_ee598fe0c04e_26 e = present check_ee598fe0c04e_26.mode ↔ eligible check_ee598fe0c04e_26 e ∧
      e.confirms check_ee598fe0c04e_26.conduct = .yes ∧ e.refutes check_ee598fe0c04e_26.conduct = .no) ∧
    (review check_ee598fe0c04e_26 e = absent check_ee598fe0c04e_26.mode ↔ eligible check_ee598fe0c04e_26 e ∧
      e.confirms check_ee598fe0c04e_26.conduct = .no ∧ e.refutes check_ee598fe0c04e_26.conduct = .yes) ∧
    (review check_ee598fe0c04e_26 e = .conflict ↔ eligible check_ee598fe0c04e_26 e ∧
      e.confirms check_ee598fe0c04e_26.conduct = .yes ∧ e.refutes check_ee598fe0c04e_26.conduct = .yes) :=
  outcomes check_ee598fe0c04e_26 e
example : tests check_ee598fe0c04e_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十三条（节选）　建设工程领域劳动者工资支付实行专户管理制度，施工总承包单位和分包单位应当将建设项目工程款中的劳动者工资与其他款项分开银行账户管理。
应为事项正反记录核对
-/
def check_f9550d03b971_33 : Rule :=
  ⟨"建设工程领域劳动者工资支付实行专户管理制度，施工总承包单位和分包单位", .duty, "将建设项目工程款中的劳动者工资与其他款项分开银行账户管理"⟩
theorem rule_f9550d03b971_33 (e : Evidence) :
    (review check_f9550d03b971_33 e = present check_f9550d03b971_33.mode ↔ eligible check_f9550d03b971_33 e ∧
      e.confirms check_f9550d03b971_33.conduct = .yes ∧ e.refutes check_f9550d03b971_33.conduct = .no) ∧
    (review check_f9550d03b971_33 e = absent check_f9550d03b971_33.mode ↔ eligible check_f9550d03b971_33 e ∧
      e.confirms check_f9550d03b971_33.conduct = .no ∧ e.refutes check_f9550d03b971_33.conduct = .yes) ∧
    (review check_f9550d03b971_33 e = .conflict ↔ eligible check_f9550d03b971_33 e ∧
      e.confirms check_f9550d03b971_33.conduct = .yes ∧ e.refutes check_f9550d03b971_33.conduct = .yes) :=
  outcomes check_f9550d03b971_33 e
example : tests check_f9550d03b971_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四十八条（节选）　用人单位拒绝提供或者在规定时间内不能提供有关工资支付凭证等证据材料的，人力资源社会保障部门、劳动人事争议仲裁委员会或者人民法院可以按照劳动者提供的工资数额及其他有关证据作出认定。
可选事项正反记录核对
-/
def check_f9550d03b971_48 : Rule :=
  ⟨"用人单位拒绝提供或者在规定时间内不能提供有关工资支付凭证等证据材料的，人力资源社会保障部门、劳动人事争议仲裁委员会或者人民法院", .choice, "按照劳动者提供的工资数额及其他有关证据作出认定"⟩
theorem rule_f9550d03b971_48 (e : Evidence) :
    (review check_f9550d03b971_48 e = present check_f9550d03b971_48.mode ↔ eligible check_f9550d03b971_48 e ∧
      e.confirms check_f9550d03b971_48.conduct = .yes ∧ e.refutes check_f9550d03b971_48.conduct = .no) ∧
    (review check_f9550d03b971_48 e = absent check_f9550d03b971_48.mode ↔ eligible check_f9550d03b971_48 e ∧
      e.confirms check_f9550d03b971_48.conduct = .no ∧ e.refutes check_f9550d03b971_48.conduct = .yes) ∧
    (review check_f9550d03b971_48 e = .conflict ↔ eligible check_f9550d03b971_48 e ∧
      e.confirms check_f9550d03b971_48.conduct = .yes ∧ e.refutes check_f9550d03b971_48.conduct = .yes) :=
  outcomes check_f9550d03b971_48 e
example : tests check_f9550d03b971_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十二条（节选）　归侨、侨眷在省内兴办公益事业捐赠的款物，受法律保护，任何单位或者个人不得侵占、贪污或者挪用。
禁止事项正反记录核对
-/
def check_a17c065ff8c9_12 : Rule :=
  ⟨"归侨、侨眷在省内兴办公益事业捐赠的款物，受法律保护，任何单位或者个人", .ban, "侵占、贪污或者挪用"⟩
theorem rule_a17c065ff8c9_12 (e : Evidence) :
    (review check_a17c065ff8c9_12 e = present check_a17c065ff8c9_12.mode ↔ eligible check_a17c065ff8c9_12 e ∧
      e.confirms check_a17c065ff8c9_12.conduct = .yes ∧ e.refutes check_a17c065ff8c9_12.conduct = .no) ∧
    (review check_a17c065ff8c9_12 e = absent check_a17c065ff8c9_12.mode ↔ eligible check_a17c065ff8c9_12 e ∧
      e.confirms check_a17c065ff8c9_12.conduct = .no ∧ e.refutes check_a17c065ff8c9_12.conduct = .yes) ∧
    (review check_a17c065ff8c9_12 e = .conflict ↔ eligible check_a17c065ff8c9_12 e ∧
      e.confirms check_a17c065ff8c9_12.conduct = .yes ∧ e.refutes check_a17c065ff8c9_12.conduct = .yes) :=
  outcomes check_a17c065ff8c9_12 e
example : tests check_a17c065ff8c9_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十五条（节选）　委托人应当向被委托的评估机构缴交评估费。
应为事项正反记录核对
-/
def check_975a2db0da3d_15 : Rule :=
  ⟨"委托人", .duty, "向被委托的评估机构缴交评估费"⟩
theorem rule_975a2db0da3d_15 (e : Evidence) :
    (review check_975a2db0da3d_15 e = present check_975a2db0da3d_15.mode ↔ eligible check_975a2db0da3d_15 e ∧
      e.confirms check_975a2db0da3d_15.conduct = .yes ∧ e.refutes check_975a2db0da3d_15.conduct = .no) ∧
    (review check_975a2db0da3d_15 e = absent check_975a2db0da3d_15.mode ↔ eligible check_975a2db0da3d_15 e ∧
      e.confirms check_975a2db0da3d_15.conduct = .no ∧ e.refutes check_975a2db0da3d_15.conduct = .yes) ∧
    (review check_975a2db0da3d_15 e = .conflict ↔ eligible check_975a2db0da3d_15 e ∧
      e.confirms check_975a2db0da3d_15.conduct = .yes ∧ e.refutes check_975a2db0da3d_15.conduct = .yes) :=
  outcomes check_975a2db0da3d_15 e
example : tests check_975a2db0da3d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第三条（节选）　技能人才发展应当坚持党管人才，以服务发展、稳定就业为导向，弘扬劳模精神、劳动精神、工匠精神，建设一支符合高质量发展要求的技能人才队伍。
应为事项正反记录核对
-/
def check_eeaad685b987_3 : Rule :=
  ⟨"技能人才发展", .duty, "坚持党管人才，以服务发展、稳定就业为导向，弘扬劳模精神、劳动精神、工匠精神，建设一支符合高质量发展要求的技能人才队伍"⟩
theorem rule_eeaad685b987_3 (e : Evidence) :
    (review check_eeaad685b987_3 e = present check_eeaad685b987_3.mode ↔ eligible check_eeaad685b987_3 e ∧
      e.confirms check_eeaad685b987_3.conduct = .yes ∧ e.refutes check_eeaad685b987_3.conduct = .no) ∧
    (review check_eeaad685b987_3 e = absent check_eeaad685b987_3.mode ↔ eligible check_eeaad685b987_3 e ∧
      e.confirms check_eeaad685b987_3.conduct = .no ∧ e.refutes check_eeaad685b987_3.conduct = .yes) ∧
    (review check_eeaad685b987_3 e = .conflict ↔ eligible check_eeaad685b987_3 e ∧
      e.confirms check_eeaad685b987_3.conduct = .yes ∧ e.refutes check_eeaad685b987_3.conduct = .yes) :=
  outcomes check_eeaad685b987_3 e
example : tests check_eeaad685b987_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第八条（节选）　政务服务机构应当依托全省一体化政务服务平台，推进政务服务模式创新与数字技术应用融合，实现政务服务一网通办。
应为事项正反记录核对
-/
def check_dfc53b17879f_8 : Rule :=
  ⟨"政务服务机构", .duty, "依托全省一体化政务服务平台，推进政务服务模式创新与数字技术应用融合，实现政务服务一网通办"⟩
theorem rule_dfc53b17879f_8 (e : Evidence) :
    (review check_dfc53b17879f_8 e = present check_dfc53b17879f_8.mode ↔ eligible check_dfc53b17879f_8 e ∧
      e.confirms check_dfc53b17879f_8.conduct = .yes ∧ e.refutes check_dfc53b17879f_8.conduct = .no) ∧
    (review check_dfc53b17879f_8 e = absent check_dfc53b17879f_8.mode ↔ eligible check_dfc53b17879f_8 e ∧
      e.confirms check_dfc53b17879f_8.conduct = .no ∧ e.refutes check_dfc53b17879f_8.conduct = .yes) ∧
    (review check_dfc53b17879f_8 e = .conflict ↔ eligible check_dfc53b17879f_8 e ∧
      e.confirms check_dfc53b17879f_8.conduct = .yes ∧ e.refutes check_dfc53b17879f_8.conduct = .yes) :=
  outcomes check_dfc53b17879f_8 e
example : tests check_dfc53b17879f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十条（节选）　在技术条件允许、不发生有害干扰的前提下，无线电主管部门可以作出允许两个以上单位或者个人在同一地域共用相同无线电频率的许可决定。
可选事项正反记录核对
-/
def check_ef99b9ac4dbb_10 : Rule :=
  ⟨"在技术条件允许、不发生有害干扰的前提下，无线电主管部门", .choice, "作出允许两个以上单位或者个人在同一地域共用相同无线电频率的许可决定"⟩
theorem rule_ef99b9ac4dbb_10 (e : Evidence) :
    (review check_ef99b9ac4dbb_10 e = present check_ef99b9ac4dbb_10.mode ↔ eligible check_ef99b9ac4dbb_10 e ∧
      e.confirms check_ef99b9ac4dbb_10.conduct = .yes ∧ e.refutes check_ef99b9ac4dbb_10.conduct = .no) ∧
    (review check_ef99b9ac4dbb_10 e = absent check_ef99b9ac4dbb_10.mode ↔ eligible check_ef99b9ac4dbb_10 e ∧
      e.confirms check_ef99b9ac4dbb_10.conduct = .no ∧ e.refutes check_ef99b9ac4dbb_10.conduct = .yes) ∧
    (review check_ef99b9ac4dbb_10 e = .conflict ↔ eligible check_ef99b9ac4dbb_10 e ∧
      e.confirms check_ef99b9ac4dbb_10.conduct = .yes ∧ e.refutes check_ef99b9ac4dbb_10.conduct = .yes) :=
  outcomes check_ef99b9ac4dbb_10 e
example : tests check_ef99b9ac4dbb_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十二条（节选）　使用组网运行的无线电通信系统的单位或者个人，应当按照无线电频率使用许可证的要求，每年三月底前向作出许可决定的无线电主管部门报送上一年度无线电频率使用情况，并对报送材料的真实性负责。
应为事项正反记录核对
-/
def check_ef99b9ac4dbb_12 : Rule :=
  ⟨"使用组网运行的无线电通信系统的单位或者个人，", .duty, "按照无线电频率使用许可证的要求，每年三月底前向作出许可决定的无线电主管部门报送上一年度无线电频率使用情况，并对报送材料的真实性负责"⟩
theorem rule_ef99b9ac4dbb_12 (e : Evidence) :
    (review check_ef99b9ac4dbb_12 e = present check_ef99b9ac4dbb_12.mode ↔ eligible check_ef99b9ac4dbb_12 e ∧
      e.confirms check_ef99b9ac4dbb_12.conduct = .yes ∧ e.refutes check_ef99b9ac4dbb_12.conduct = .no) ∧
    (review check_ef99b9ac4dbb_12 e = absent check_ef99b9ac4dbb_12.mode ↔ eligible check_ef99b9ac4dbb_12 e ∧
      e.confirms check_ef99b9ac4dbb_12.conduct = .no ∧ e.refutes check_ef99b9ac4dbb_12.conduct = .yes) ∧
    (review check_ef99b9ac4dbb_12 e = .conflict ↔ eligible check_ef99b9ac4dbb_12 e ∧
      e.confirms check_ef99b9ac4dbb_12.conduct = .yes ∧ e.refutes check_ef99b9ac4dbb_12.conduct = .yes) :=
  outcomes check_ef99b9ac4dbb_12 e
example : tests check_ef99b9ac4dbb_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十二条（节选）　学校和教师应当允许未成年女学生在经期内不进行激烈的体育活动。
应为事项正反记录核对
-/
def check_a2efe1393b67_22 : Rule :=
  ⟨"学校和教师", .duty, "允许未成年女学生在经期内不进行激烈的体育活动"⟩
theorem rule_a2efe1393b67_22 (e : Evidence) :
    (review check_a2efe1393b67_22 e = present check_a2efe1393b67_22.mode ↔ eligible check_a2efe1393b67_22 e ∧
      e.confirms check_a2efe1393b67_22.conduct = .yes ∧ e.refutes check_a2efe1393b67_22.conduct = .no) ∧
    (review check_a2efe1393b67_22 e = absent check_a2efe1393b67_22.mode ↔ eligible check_a2efe1393b67_22 e ∧
      e.confirms check_a2efe1393b67_22.conduct = .no ∧ e.refutes check_a2efe1393b67_22.conduct = .yes) ∧
    (review check_a2efe1393b67_22 e = .conflict ↔ eligible check_a2efe1393b67_22 e ∧
      e.confirms check_a2efe1393b67_22.conduct = .yes ∧ e.refutes check_a2efe1393b67_22.conduct = .yes) :=
  outcomes check_a2efe1393b67_22 e
example : tests check_a2efe1393b67_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十五条（节选）　有关部门或者单位应当依法查处，并予以答复。
应为事项正反记录核对
-/
def check_a2efe1393b67_55 : Rule :=
  ⟨"有关部门或者单位", .duty, "依法查处，并予以答复"⟩
theorem rule_a2efe1393b67_55 (e : Evidence) :
    (review check_a2efe1393b67_55 e = present check_a2efe1393b67_55.mode ↔ eligible check_a2efe1393b67_55 e ∧
      e.confirms check_a2efe1393b67_55.conduct = .yes ∧ e.refutes check_a2efe1393b67_55.conduct = .no) ∧
    (review check_a2efe1393b67_55 e = absent check_a2efe1393b67_55.mode ↔ eligible check_a2efe1393b67_55 e ∧
      e.confirms check_a2efe1393b67_55.conduct = .no ∧ e.refutes check_a2efe1393b67_55.conduct = .yes) ∧
    (review check_a2efe1393b67_55 e = .conflict ↔ eligible check_a2efe1393b67_55 e ∧
      e.confirms check_a2efe1393b67_55.conduct = .yes ∧ e.refutes check_a2efe1393b67_55.conduct = .yes) :=
  outcomes check_a2efe1393b67_55 e
example : tests check_a2efe1393b67_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十六条（节选）　其他情形需要中止的，调处机构应当报本级人民政府负责人批准。
应为事项正反记录核对
-/
def check_49b213a3db02_46 : Rule :=
  ⟨"其他情形需要中止的，调处机构", .duty, "报本级人民政府负责人批准"⟩
theorem rule_49b213a3db02_46 (e : Evidence) :
    (review check_49b213a3db02_46 e = present check_49b213a3db02_46.mode ↔ eligible check_49b213a3db02_46 e ∧
      e.confirms check_49b213a3db02_46.conduct = .yes ∧ e.refutes check_49b213a3db02_46.conduct = .no) ∧
    (review check_49b213a3db02_46 e = absent check_49b213a3db02_46.mode ↔ eligible check_49b213a3db02_46 e ∧
      e.confirms check_49b213a3db02_46.conduct = .no ∧ e.refutes check_49b213a3db02_46.conduct = .yes) ∧
    (review check_49b213a3db02_46 e = .conflict ↔ eligible check_49b213a3db02_46 e ∧
      e.confirms check_49b213a3db02_46.conduct = .yes ∧ e.refutes check_49b213a3db02_46.conduct = .yes) :=
  outcomes check_49b213a3db02_46 e
example : tests check_49b213a3db02_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十八条（节选）　经行政复议或者行政诉讼撤销的林权争议行政裁决，作出该行政裁决的人民政府应当在六个月内重新作出行政裁决。
应为事项正反记录核对
-/
def check_49b213a3db02_48 : Rule :=
  ⟨"经行政复议或者行政诉讼撤销的林权争议行政裁决，作出该行政裁决的人民政府", .duty, "在六个月内重新作出行政裁决"⟩
theorem rule_49b213a3db02_48 (e : Evidence) :
    (review check_49b213a3db02_48 e = present check_49b213a3db02_48.mode ↔ eligible check_49b213a3db02_48 e ∧
      e.confirms check_49b213a3db02_48.conduct = .yes ∧ e.refutes check_49b213a3db02_48.conduct = .no) ∧
    (review check_49b213a3db02_48 e = absent check_49b213a3db02_48.mode ↔ eligible check_49b213a3db02_48 e ∧
      e.confirms check_49b213a3db02_48.conduct = .no ∧ e.refutes check_49b213a3db02_48.conduct = .yes) ∧
    (review check_49b213a3db02_48 e = .conflict ↔ eligible check_49b213a3db02_48 e ∧
      e.confirms check_49b213a3db02_48.conduct = .yes ∧ e.refutes check_49b213a3db02_48.conduct = .yes) :=
  outcomes check_49b213a3db02_48 e
example : tests check_49b213a3db02_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第二十八条（节选）　县级以上人民政府自然资源等部门在办理矿藏开采等行政许可时，应当加强对占用林地的建设项目的必要性、合理性以及矿山地质环境保护与土地复垦方案等内容的审查。
应为事项正反记录核对
-/
def check_3dc273cf44ae_28 : Rule :=
  ⟨"县级以上人民政府自然资源等部门在办理矿藏开采等行政许可时，", .duty, "加强对占用林地的建设项目的必要性、合理性以及矿山地质环境保护与土地复垦方案等内容的审查"⟩
theorem rule_3dc273cf44ae_28 (e : Evidence) :
    (review check_3dc273cf44ae_28 e = present check_3dc273cf44ae_28.mode ↔ eligible check_3dc273cf44ae_28 e ∧
      e.confirms check_3dc273cf44ae_28.conduct = .yes ∧ e.refutes check_3dc273cf44ae_28.conduct = .no) ∧
    (review check_3dc273cf44ae_28 e = absent check_3dc273cf44ae_28.mode ↔ eligible check_3dc273cf44ae_28 e ∧
      e.confirms check_3dc273cf44ae_28.conduct = .no ∧ e.refutes check_3dc273cf44ae_28.conduct = .yes) ∧
    (review check_3dc273cf44ae_28 e = .conflict ↔ eligible check_3dc273cf44ae_28 e ∧
      e.confirms check_3dc273cf44ae_28.conduct = .yes ∧ e.refutes check_3dc273cf44ae_28.conduct = .yes) :=
  outcomes check_3dc273cf44ae_28 e
example : tests check_3dc273cf44ae_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第八条（节选）　水土保持规划应当在调查水土流失情况、科学分析水土保持现状、划定水土流失重点预防区和重点治理区的基础上，遵循统筹协调、分类指导的原则编制。
应为事项正反记录核对
-/
def check_ffbf3ebc24fb_8 : Rule :=
  ⟨"水土保持规划", .duty, "在调查水土流失情况、科学分析水土保持现状、划定水土流失重点预防区和重点治理区的基础上，遵循统筹协调、分类指导的原则编制"⟩
theorem rule_ffbf3ebc24fb_8 (e : Evidence) :
    (review check_ffbf3ebc24fb_8 e = present check_ffbf3ebc24fb_8.mode ↔ eligible check_ffbf3ebc24fb_8 e ∧
      e.confirms check_ffbf3ebc24fb_8.conduct = .yes ∧ e.refutes check_ffbf3ebc24fb_8.conduct = .no) ∧
    (review check_ffbf3ebc24fb_8 e = absent check_ffbf3ebc24fb_8.mode ↔ eligible check_ffbf3ebc24fb_8 e ∧
      e.confirms check_ffbf3ebc24fb_8.conduct = .no ∧ e.refutes check_ffbf3ebc24fb_8.conduct = .yes) ∧
    (review check_ffbf3ebc24fb_8 e = .conflict ↔ eligible check_ffbf3ebc24fb_8 e ∧
      e.confirms check_ffbf3ebc24fb_8.conduct = .yes ∧ e.refutes check_ffbf3ebc24fb_8.conduct = .yes) :=
  outcomes check_ffbf3ebc24fb_8 e
example : tests check_ffbf3ebc24fb_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第十八条（节选）　分期实施的建设项目，其挖填土石方总量或者征占地总面积超过上述规定的，生产建设单位应当办理水土保持方案审批手续。
应为事项正反记录核对
-/
def check_ffbf3ebc24fb_18 : Rule :=
  ⟨"分期实施的建设项目，其挖填土石方总量或者征占地总面积超过上述规定的，生产建设单位", .duty, "办理水土保持方案审批手续"⟩
theorem rule_ffbf3ebc24fb_18 (e : Evidence) :
    (review check_ffbf3ebc24fb_18 e = present check_ffbf3ebc24fb_18.mode ↔ eligible check_ffbf3ebc24fb_18 e ∧
      e.confirms check_ffbf3ebc24fb_18.conduct = .yes ∧ e.refutes check_ffbf3ebc24fb_18.conduct = .no) ∧
    (review check_ffbf3ebc24fb_18 e = absent check_ffbf3ebc24fb_18.mode ↔ eligible check_ffbf3ebc24fb_18 e ∧
      e.confirms check_ffbf3ebc24fb_18.conduct = .no ∧ e.refutes check_ffbf3ebc24fb_18.conduct = .yes) ∧
    (review check_ffbf3ebc24fb_18 e = .conflict ↔ eligible check_ffbf3ebc24fb_18 e ∧
      e.confirms check_ffbf3ebc24fb_18.conduct = .yes ∧ e.refutes check_ffbf3ebc24fb_18.conduct = .yes) :=
  outcomes check_ffbf3ebc24fb_18 e
example : tests check_ffbf3ebc24fb_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十三条（节选）　有关主管部门应当加强对建设项目施工、运营期间环境风险预警和防控工作的监督和指导。
应为事项正反记录核对
-/
def check_fa0ffd2b5a0f_43 : Rule :=
  ⟨"有关主管部门", .duty, "加强对建设项目施工、运营期间环境风险预警和防控工作的监督和指导"⟩
theorem rule_fa0ffd2b5a0f_43 (e : Evidence) :
    (review check_fa0ffd2b5a0f_43 e = present check_fa0ffd2b5a0f_43.mode ↔ eligible check_fa0ffd2b5a0f_43 e ∧
      e.confirms check_fa0ffd2b5a0f_43.conduct = .yes ∧ e.refutes check_fa0ffd2b5a0f_43.conduct = .no) ∧
    (review check_fa0ffd2b5a0f_43 e = absent check_fa0ffd2b5a0f_43.mode ↔ eligible check_fa0ffd2b5a0f_43 e ∧
      e.confirms check_fa0ffd2b5a0f_43.conduct = .no ∧ e.refutes check_fa0ffd2b5a0f_43.conduct = .yes) ∧
    (review check_fa0ffd2b5a0f_43 e = .conflict ↔ eligible check_fa0ffd2b5a0f_43 e ∧
      e.confirms check_fa0ffd2b5a0f_43.conduct = .yes ∧ e.refutes check_fa0ffd2b5a0f_43.conduct = .yes) :=
  outcomes check_fa0ffd2b5a0f_43 e
example : tests check_fa0ffd2b5a0f_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十六条（节选）　县级以上人民政府及其水行政等有关部门，应当充分依托河湖长制，统筹水利风景资源，挖掘文化内涵，科学规划建设水利风景区。
应为事项正反记录核对
-/
def check_acca8ae37184_16 : Rule :=
  ⟨"县级以上人民政府及其水行政等有关部门，", .duty, "充分依托河湖长制，统筹水利风景资源，挖掘文化内涵，科学规划建设水利风景区"⟩
theorem rule_acca8ae37184_16 (e : Evidence) :
    (review check_acca8ae37184_16 e = present check_acca8ae37184_16.mode ↔ eligible check_acca8ae37184_16 e ∧
      e.confirms check_acca8ae37184_16.conduct = .yes ∧ e.refutes check_acca8ae37184_16.conduct = .no) ∧
    (review check_acca8ae37184_16 e = absent check_acca8ae37184_16.mode ↔ eligible check_acca8ae37184_16 e ∧
      e.confirms check_acca8ae37184_16.conduct = .no ∧ e.refutes check_acca8ae37184_16.conduct = .yes) ∧
    (review check_acca8ae37184_16 e = .conflict ↔ eligible check_acca8ae37184_16 e ∧
      e.confirms check_acca8ae37184_16.conduct = .yes ∧ e.refutes check_acca8ae37184_16.conduct = .yes) :=
  outcomes check_acca8ae37184_16 e
example : tests check_acca8ae37184_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第三十三条（节选）　申请人申请法律咨询的，法律援助机构应当即时办理，无须审查和作出法律援助决定。
应为事项正反记录核对
-/
def check_722b769ff7dd_33 : Rule :=
  ⟨"申请人申请法律咨询的，法律援助机构", .duty, "即时办理，无须审查和作出法律援助决定"⟩
theorem rule_722b769ff7dd_33 (e : Evidence) :
    (review check_722b769ff7dd_33 e = present check_722b769ff7dd_33.mode ↔ eligible check_722b769ff7dd_33 e ∧
      e.confirms check_722b769ff7dd_33.conduct = .yes ∧ e.refutes check_722b769ff7dd_33.conduct = .no) ∧
    (review check_722b769ff7dd_33 e = absent check_722b769ff7dd_33.mode ↔ eligible check_722b769ff7dd_33 e ∧
      e.confirms check_722b769ff7dd_33.conduct = .no ∧ e.refutes check_722b769ff7dd_33.conduct = .yes) ∧
    (review check_722b769ff7dd_33 e = .conflict ↔ eligible check_722b769ff7dd_33 e ∧
      e.confirms check_722b769ff7dd_33.conduct = .yes ∧ e.refutes check_722b769ff7dd_33.conduct = .yes) :=
  outcomes check_722b769ff7dd_33 e
example : tests check_722b769ff7dd_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第三条（节选）　法治宣传教育应当以习近平新时代中国特色社会主义思想为指导，坚持与道德教育、法治实践相结合，坚持围绕中心、服务大局，分类指导、突出重点，创新形式、注重实效的原则。
应为事项正反记录核对
-/
def check_b7dbaa5b76f6_3 : Rule :=
  ⟨"法治宣传教育", .duty, "以习近平新时代中国特色社会主义思想为指导，坚持与道德教育、法治实践相结合，坚持围绕中心、服务大局，分类指导、突出重点，创新形式、注重实效的原则"⟩
theorem rule_b7dbaa5b76f6_3 (e : Evidence) :
    (review check_b7dbaa5b76f6_3 e = present check_b7dbaa5b76f6_3.mode ↔ eligible check_b7dbaa5b76f6_3 e ∧
      e.confirms check_b7dbaa5b76f6_3.conduct = .yes ∧ e.refutes check_b7dbaa5b76f6_3.conduct = .no) ∧
    (review check_b7dbaa5b76f6_3 e = absent check_b7dbaa5b76f6_3.mode ↔ eligible check_b7dbaa5b76f6_3 e ∧
      e.confirms check_b7dbaa5b76f6_3.conduct = .no ∧ e.refutes check_b7dbaa5b76f6_3.conduct = .yes) ∧
    (review check_b7dbaa5b76f6_3 e = .conflict ↔ eligible check_b7dbaa5b76f6_3 e ∧
      e.confirms check_b7dbaa5b76f6_3.conduct = .yes ∧ e.refutes check_b7dbaa5b76f6_3.conduct = .yes) :=
  outcomes check_b7dbaa5b76f6_3 e
example : tests check_b7dbaa5b76f6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十八条（节选）　受监督检查的单位或个人应当予以配合，按照要求提供有关资料，就测绘活动情况作出说明。
应为事项正反记录核对
-/
def check_ba3a17fc959b_28 : Rule :=
  ⟨"受监督检查的单位或个人", .duty, "予以配合，按照要求提供有关资料，就测绘活动情况作出说明"⟩
theorem rule_ba3a17fc959b_28 (e : Evidence) :
    (review check_ba3a17fc959b_28 e = present check_ba3a17fc959b_28.mode ↔ eligible check_ba3a17fc959b_28 e ∧
      e.confirms check_ba3a17fc959b_28.conduct = .yes ∧ e.refutes check_ba3a17fc959b_28.conduct = .no) ∧
    (review check_ba3a17fc959b_28 e = absent check_ba3a17fc959b_28.mode ↔ eligible check_ba3a17fc959b_28 e ∧
      e.confirms check_ba3a17fc959b_28.conduct = .no ∧ e.refutes check_ba3a17fc959b_28.conduct = .yes) ∧
    (review check_ba3a17fc959b_28 e = .conflict ↔ eligible check_ba3a17fc959b_28 e ∧
      e.confirms check_ba3a17fc959b_28.conduct = .yes ∧ e.refutes check_ba3a17fc959b_28.conduct = .yes) :=
  outcomes check_ba3a17fc959b_28 e
example : tests check_ba3a17fc959b_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十二条（节选）　基础测绘成果和国家投资完成的其他测绘成果，用于国家机关决策和社会公益性事业的，可以无偿使用。
可选事项正反记录核对
-/
def check_ba3a17fc959b_32 : Rule :=
  ⟨"基础测绘成果和国家投资完成的其他测绘成果，用于国家机关决策和社会公益性事业的，", .choice, "无偿使用"⟩
theorem rule_ba3a17fc959b_32 (e : Evidence) :
    (review check_ba3a17fc959b_32 e = present check_ba3a17fc959b_32.mode ↔ eligible check_ba3a17fc959b_32 e ∧
      e.confirms check_ba3a17fc959b_32.conduct = .yes ∧ e.refutes check_ba3a17fc959b_32.conduct = .no) ∧
    (review check_ba3a17fc959b_32 e = absent check_ba3a17fc959b_32.mode ↔ eligible check_ba3a17fc959b_32 e ∧
      e.confirms check_ba3a17fc959b_32.conduct = .no ∧ e.refutes check_ba3a17fc959b_32.conduct = .yes) ∧
    (review check_ba3a17fc959b_32 e = .conflict ↔ eligible check_ba3a17fc959b_32 e ∧
      e.confirms check_ba3a17fc959b_32.conduct = .yes ∧ e.refutes check_ba3a17fc959b_32.conduct = .yes) :=
  outcomes check_ba3a17fc959b_32 e
example : tests check_ba3a17fc959b_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十三条（节选）　设置永久性测量标志的部门应当将永久性测量标志委托测量标志设置地的有关单位或者人员负责保管，签订测量标志委托保管书，明确委托方和被委托方的权利和义务。
应为事项正反记录核对
-/
def check_ba3a17fc959b_43 : Rule :=
  ⟨"设置永久性测量标志的部门", .duty, "将永久性测量标志委托测量标志设置地的有关单位或者人员负责保管，签订测量标志委托保管书，明确委托方和被委托方的权利和义务"⟩
theorem rule_ba3a17fc959b_43 (e : Evidence) :
    (review check_ba3a17fc959b_43 e = present check_ba3a17fc959b_43.mode ↔ eligible check_ba3a17fc959b_43 e ∧
      e.confirms check_ba3a17fc959b_43.conduct = .yes ∧ e.refutes check_ba3a17fc959b_43.conduct = .no) ∧
    (review check_ba3a17fc959b_43 e = absent check_ba3a17fc959b_43.mode ↔ eligible check_ba3a17fc959b_43 e ∧
      e.confirms check_ba3a17fc959b_43.conduct = .no ∧ e.refutes check_ba3a17fc959b_43.conduct = .yes) ∧
    (review check_ba3a17fc959b_43 e = .conflict ↔ eligible check_ba3a17fc959b_43 e ∧
      e.confirms check_ba3a17fc959b_43.conduct = .yes ∧ e.refutes check_ba3a17fc959b_43.conduct = .yes) :=
  outcomes check_ba3a17fc959b_43 e
example : tests check_ba3a17fc959b_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十三条（节选）　港口经营人应当服从指挥，优先安排作业。
应为事项正反记录核对
-/
def check_5cb5fa1f73a2_23 : Rule :=
  ⟨"港口经营人", .duty, "服从指挥，优先安排作业"⟩
theorem rule_5cb5fa1f73a2_23 (e : Evidence) :
    (review check_5cb5fa1f73a2_23 e = present check_5cb5fa1f73a2_23.mode ↔ eligible check_5cb5fa1f73a2_23 e ∧
      e.confirms check_5cb5fa1f73a2_23.conduct = .yes ∧ e.refutes check_5cb5fa1f73a2_23.conduct = .no) ∧
    (review check_5cb5fa1f73a2_23 e = absent check_5cb5fa1f73a2_23.mode ↔ eligible check_5cb5fa1f73a2_23 e ∧
      e.confirms check_5cb5fa1f73a2_23.conduct = .no ∧ e.refutes check_5cb5fa1f73a2_23.conduct = .yes) ∧
    (review check_5cb5fa1f73a2_23 e = .conflict ↔ eligible check_5cb5fa1f73a2_23 e ∧
      e.confirms check_5cb5fa1f73a2_23.conduct = .yes ∧ e.refutes check_5cb5fa1f73a2_23.conduct = .yes) :=
  outcomes check_5cb5fa1f73a2_23 e
example : tests check_5cb5fa1f73a2_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十三条（节选）　经批准移植、采挖、采伐、采摘的，应当在指定的种类、数量、时间、地点内进行，并接受县级以上人民政府林业主管部门的监督检查。
应为事项正反记录核对
-/
def check_282842e0aa2d_33 : Rule :=
  ⟨"经批准移植、采挖、采伐、采摘的，", .duty, "在指定的种类、数量、时间、地点内进行，并接受县级以上人民政府林业主管部门的监督检查"⟩
theorem rule_282842e0aa2d_33 (e : Evidence) :
    (review check_282842e0aa2d_33 e = present check_282842e0aa2d_33.mode ↔ eligible check_282842e0aa2d_33 e ∧
      e.confirms check_282842e0aa2d_33.conduct = .yes ∧ e.refutes check_282842e0aa2d_33.conduct = .no) ∧
    (review check_282842e0aa2d_33 e = absent check_282842e0aa2d_33.mode ↔ eligible check_282842e0aa2d_33 e ∧
      e.confirms check_282842e0aa2d_33.conduct = .no ∧ e.refutes check_282842e0aa2d_33.conduct = .yes) ∧
    (review check_282842e0aa2d_33 e = .conflict ↔ eligible check_282842e0aa2d_33 e ∧
      e.confirms check_282842e0aa2d_33.conduct = .yes ∧ e.refutes check_282842e0aa2d_33.conduct = .yes) :=
  outcomes check_282842e0aa2d_33 e
example : tests check_282842e0aa2d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十五条（节选）　沿海县级以上人民政府应当构建社会参与机制，激励和引导社会力量参与红树林湿地保护、修复和管理活动。
应为事项正反记录核对
-/
def check_282842e0aa2d_35 : Rule :=
  ⟨"沿海县级以上人民政府", .duty, "构建社会参与机制，激励和引导社会力量参与红树林湿地保护、修复和管理活动"⟩
theorem rule_282842e0aa2d_35 (e : Evidence) :
    (review check_282842e0aa2d_35 e = present check_282842e0aa2d_35.mode ↔ eligible check_282842e0aa2d_35 e ∧
      e.confirms check_282842e0aa2d_35.conduct = .yes ∧ e.refutes check_282842e0aa2d_35.conduct = .no) ∧
    (review check_282842e0aa2d_35 e = absent check_282842e0aa2d_35.mode ↔ eligible check_282842e0aa2d_35 e ∧
      e.confirms check_282842e0aa2d_35.conduct = .no ∧ e.refutes check_282842e0aa2d_35.conduct = .yes) ∧
    (review check_282842e0aa2d_35 e = .conflict ↔ eligible check_282842e0aa2d_35 e ∧
      e.confirms check_282842e0aa2d_35.conduct = .yes ∧ e.refutes check_282842e0aa2d_35.conduct = .yes) :=
  outcomes check_282842e0aa2d_35 e
example : tests check_282842e0aa2d_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十八条（节选）　公共场所应当通过设置健康教育宣传栏、电子显示装置，建设健康步道、健康主题公园、健康场馆等形式，开展健康促进与教育。
应为事项正反记录核对
-/
def check_27e71cb82a11_58 : Rule :=
  ⟨"公共场所", .duty, "通过设置健康教育宣传栏、电子显示装置，建设健康步道、健康主题公园、健康场馆等形式，开展健康促进与教育"⟩
theorem rule_27e71cb82a11_58 (e : Evidence) :
    (review check_27e71cb82a11_58 e = present check_27e71cb82a11_58.mode ↔ eligible check_27e71cb82a11_58 e ∧
      e.confirms check_27e71cb82a11_58.conduct = .yes ∧ e.refutes check_27e71cb82a11_58.conduct = .no) ∧
    (review check_27e71cb82a11_58 e = absent check_27e71cb82a11_58.mode ↔ eligible check_27e71cb82a11_58 e ∧
      e.confirms check_27e71cb82a11_58.conduct = .no ∧ e.refutes check_27e71cb82a11_58.conduct = .yes) ∧
    (review check_27e71cb82a11_58 e = .conflict ↔ eligible check_27e71cb82a11_58 e ∧
      e.confirms check_27e71cb82a11_58.conduct = .yes ∧ e.refutes check_27e71cb82a11_58.conduct = .yes) :=
  outcomes check_27e71cb82a11_58 e
example : tests check_27e71cb82a11_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第三十八条（节选）　分期开发建设的物业，建设单位应当在先期开发的区域按照不少于先期开发房屋建筑面积千分之二的比例配置物业服务用房。
应为事项正反记录核对
-/
def check_ed8512bba398_38 : Rule :=
  ⟨"分期开发建设的物业，建设单位", .duty, "在先期开发的区域按照不少于先期开发房屋建筑面积千分之二的比例配置物业服务用房"⟩
theorem rule_ed8512bba398_38 (e : Evidence) :
    (review check_ed8512bba398_38 e = present check_ed8512bba398_38.mode ↔ eligible check_ed8512bba398_38 e ∧
      e.confirms check_ed8512bba398_38.conduct = .yes ∧ e.refutes check_ed8512bba398_38.conduct = .no) ∧
    (review check_ed8512bba398_38 e = absent check_ed8512bba398_38.mode ↔ eligible check_ed8512bba398_38 e ∧
      e.confirms check_ed8512bba398_38.conduct = .no ∧ e.refutes check_ed8512bba398_38.conduct = .yes) ∧
    (review check_ed8512bba398_38 e = .conflict ↔ eligible check_ed8512bba398_38 e ∧
      e.confirms check_ed8512bba398_38.conduct = .yes ∧ e.refutes check_ed8512bba398_38.conduct = .yes) :=
  outcomes check_ed8512bba398_38 e
example : tests check_ed8512bba398_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十四条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织应当在行政许可、资质等级评定、政府采购、政府投资工程招投标、财政资金补助、日常监督管理、表彰奖励、国家工作人员招录等工作中，按照有关规定应用社会信用信息。
应为事项正反记录核对
-/
def check_f33edbcd2fa9_24 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织", .duty, "在行政许可、资质等级评定、政府采购、政府投资工程招投标、财政资金补助、日常监督管理、表彰奖励、国家工作人员招录等工作中，按照有关规定应用社会信用信息"⟩
theorem rule_f33edbcd2fa9_24 (e : Evidence) :
    (review check_f33edbcd2fa9_24 e = present check_f33edbcd2fa9_24.mode ↔ eligible check_f33edbcd2fa9_24 e ∧
      e.confirms check_f33edbcd2fa9_24.conduct = .yes ∧ e.refutes check_f33edbcd2fa9_24.conduct = .no) ∧
    (review check_f33edbcd2fa9_24 e = absent check_f33edbcd2fa9_24.mode ↔ eligible check_f33edbcd2fa9_24 e ∧
      e.confirms check_f33edbcd2fa9_24.conduct = .no ∧ e.refutes check_f33edbcd2fa9_24.conduct = .yes) ∧
    (review check_f33edbcd2fa9_24 e = .conflict ↔ eligible check_f33edbcd2fa9_24 e ∧
      e.confirms check_f33edbcd2fa9_24.conduct = .yes ∧ e.refutes check_f33edbcd2fa9_24.conduct = .yes) :=
  outcomes check_f33edbcd2fa9_24 e
example : tests check_f33edbcd2fa9_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十二条（节选）　救助管理机构对首次入站的流浪、乞讨及其走失人员，应当询问了解其年龄、性别、户籍地、离家原因等情况，建立受助人员个人信息档案，安排医务人员对其进行健康检查，并根据性别、年龄、智力、心理、身体状况实行分类分区管理。
应为事项正反记录核对
-/
def check_8df9b92c80c1_62 : Rule :=
  ⟨"救助管理机构对首次入站的流浪、乞讨及其走失人员，", .duty, "询问了解其年龄、性别、户籍地、离家原因等情况，建立受助人员个人信息档案，安排医务人员对其进行健康检查，并根据性别、年龄、智力、心理、身体状况实行分类分区管理"⟩
theorem rule_8df9b92c80c1_62 (e : Evidence) :
    (review check_8df9b92c80c1_62 e = present check_8df9b92c80c1_62.mode ↔ eligible check_8df9b92c80c1_62 e ∧
      e.confirms check_8df9b92c80c1_62.conduct = .yes ∧ e.refutes check_8df9b92c80c1_62.conduct = .no) ∧
    (review check_8df9b92c80c1_62 e = absent check_8df9b92c80c1_62.mode ↔ eligible check_8df9b92c80c1_62 e ∧
      e.confirms check_8df9b92c80c1_62.conduct = .no ∧ e.refutes check_8df9b92c80c1_62.conduct = .yes) ∧
    (review check_8df9b92c80c1_62 e = .conflict ↔ eligible check_8df9b92c80c1_62 e ∧
      e.confirms check_8df9b92c80c1_62.conduct = .yes ∧ e.refutes check_8df9b92c80c1_62.conduct = .yes) :=
  outcomes check_8df9b92c80c1_62 e
example : tests check_8df9b92c80c1_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十七条（节选）　各类学校及其他教育机构，应当把社会科学普及作为素质教育的重要内容，重点围绕社会主义核心价值观、社会公德、法律常识、安全教育等方面知识，根据青少年成长规律，有针对性地组织开展多种形式的社会科学普及活动。
应为事项正反记录核对
-/
def check_c2e25f8bfe74_17 : Rule :=
  ⟨"各类学校及其他教育机构，", .duty, "把社会科学普及作为素质教育的重要内容，重点围绕社会主义核心价值观、社会公德、法律常识、安全教育等方面知识，根据青少年成长规律，有针对性地组织开展多种形式的社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_17 (e : Evidence) :
    (review check_c2e25f8bfe74_17 e = present check_c2e25f8bfe74_17.mode ↔ eligible check_c2e25f8bfe74_17 e ∧
      e.confirms check_c2e25f8bfe74_17.conduct = .yes ∧ e.refutes check_c2e25f8bfe74_17.conduct = .no) ∧
    (review check_c2e25f8bfe74_17 e = absent check_c2e25f8bfe74_17.mode ↔ eligible check_c2e25f8bfe74_17 e ∧
      e.confirms check_c2e25f8bfe74_17.conduct = .no ∧ e.refutes check_c2e25f8bfe74_17.conduct = .yes) ∧
    (review check_c2e25f8bfe74_17 e = .conflict ↔ eligible check_c2e25f8bfe74_17 e ∧
      e.confirms check_c2e25f8bfe74_17.conduct = .yes ∧ e.refutes check_c2e25f8bfe74_17.conduct = .yes) :=
  outcomes check_c2e25f8bfe74_17 e
example : tests check_c2e25f8bfe74_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三十七条（节选）　各类创新主体可以将科技成果使用权作价投资孵化科技型企业。
可选事项正反记录核对
-/
def check_85cd4dd0c58e_37 : Rule :=
  ⟨"各类创新主体", .choice, "将科技成果使用权作价投资孵化科技型企业"⟩
theorem rule_85cd4dd0c58e_37 (e : Evidence) :
    (review check_85cd4dd0c58e_37 e = present check_85cd4dd0c58e_37.mode ↔ eligible check_85cd4dd0c58e_37 e ∧
      e.confirms check_85cd4dd0c58e_37.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_37.conduct = .no) ∧
    (review check_85cd4dd0c58e_37 e = absent check_85cd4dd0c58e_37.mode ↔ eligible check_85cd4dd0c58e_37 e ∧
      e.confirms check_85cd4dd0c58e_37.conduct = .no ∧ e.refutes check_85cd4dd0c58e_37.conduct = .yes) ∧
    (review check_85cd4dd0c58e_37 e = .conflict ↔ eligible check_85cd4dd0c58e_37 e ∧
      e.confirms check_85cd4dd0c58e_37.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_37.conduct = .yes) :=
  outcomes check_85cd4dd0c58e_37 e
example : tests check_85cd4dd0c58e_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第五十四条（节选）　省和地级以上市人民政府人力资源社会保障、教育、科技等有关部门应当赋予科研实力突出、科技人才集中、管理制度健全的高等学校、科研机构用人自主权，赋予科技人才更大技术路线决定权、经费支配权、资源调度权。
应为事项正反记录核对
-/
def check_85cd4dd0c58e_54 : Rule :=
  ⟨"省和地级以上市人民政府人力资源社会保障、教育、科技等有关部门", .duty, "赋予科研实力突出、科技人才集中、管理制度健全的高等学校、科研机构用人自主权，赋予科技人才更大技术路线决定权、经费支配权、资源调度权"⟩
theorem rule_85cd4dd0c58e_54 (e : Evidence) :
    (review check_85cd4dd0c58e_54 e = present check_85cd4dd0c58e_54.mode ↔ eligible check_85cd4dd0c58e_54 e ∧
      e.confirms check_85cd4dd0c58e_54.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_54.conduct = .no) ∧
    (review check_85cd4dd0c58e_54 e = absent check_85cd4dd0c58e_54.mode ↔ eligible check_85cd4dd0c58e_54 e ∧
      e.confirms check_85cd4dd0c58e_54.conduct = .no ∧ e.refutes check_85cd4dd0c58e_54.conduct = .yes) ∧
    (review check_85cd4dd0c58e_54 e = .conflict ↔ eligible check_85cd4dd0c58e_54 e ∧
      e.confirms check_85cd4dd0c58e_54.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_54.conduct = .yes) :=
  outcomes check_85cd4dd0c58e_54 e
example : tests check_85cd4dd0c58e_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七十七条（节选）　财政科研项目承担单位应当按照财政科研经费有关规定完善内部管理制度，为科技人员使用科研经费提供便利。
应为事项正反记录核对
-/
def check_85cd4dd0c58e_77 : Rule :=
  ⟨"财政科研项目承担单位", .duty, "按照财政科研经费有关规定完善内部管理制度，为科技人员使用科研经费提供便利"⟩
theorem rule_85cd4dd0c58e_77 (e : Evidence) :
    (review check_85cd4dd0c58e_77 e = present check_85cd4dd0c58e_77.mode ↔ eligible check_85cd4dd0c58e_77 e ∧
      e.confirms check_85cd4dd0c58e_77.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_77.conduct = .no) ∧
    (review check_85cd4dd0c58e_77 e = absent check_85cd4dd0c58e_77.mode ↔ eligible check_85cd4dd0c58e_77 e ∧
      e.confirms check_85cd4dd0c58e_77.conduct = .no ∧ e.refutes check_85cd4dd0c58e_77.conduct = .yes) ∧
    (review check_85cd4dd0c58e_77 e = .conflict ↔ eligible check_85cd4dd0c58e_77 e ∧
      e.confirms check_85cd4dd0c58e_77.conduct = .yes ∧ e.refutes check_85cd4dd0c58e_77.conduct = .yes) :=
  outcomes check_85cd4dd0c58e_77 e
example : tests check_85cd4dd0c58e_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十四条（节选）　政府统计机构和有关部门制定统计调查项目应当论证项目的必要性、可行性和科学性，控制调查范围、频率和指标数量。
应为事项正反记录核对
-/
def check_61ad0282761c_14 : Rule :=
  ⟨"政府统计机构和有关部门制定统计调查项目", .duty, "论证项目的必要性、可行性和科学性，控制调查范围、频率和指标数量"⟩
theorem rule_61ad0282761c_14 (e : Evidence) :
    (review check_61ad0282761c_14 e = present check_61ad0282761c_14.mode ↔ eligible check_61ad0282761c_14 e ∧
      e.confirms check_61ad0282761c_14.conduct = .yes ∧ e.refutes check_61ad0282761c_14.conduct = .no) ∧
    (review check_61ad0282761c_14 e = absent check_61ad0282761c_14.mode ↔ eligible check_61ad0282761c_14 e ∧
      e.confirms check_61ad0282761c_14.conduct = .no ∧ e.refutes check_61ad0282761c_14.conduct = .yes) ∧
    (review check_61ad0282761c_14 e = .conflict ↔ eligible check_61ad0282761c_14 e ∧
      e.confirms check_61ad0282761c_14.conduct = .yes ∧ e.refutes check_61ad0282761c_14.conduct = .yes) :=
  outcomes check_61ad0282761c_14 e
example : tests check_61ad0282761c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第五条（节选）　发展职业教育应当坚持产教融合、校企合作、工学结合、知行合一，创新职业教育模式，引导社会支持职业教育，提高职业教育的针对性和实效性。
应为事项正反记录核对
-/
def check_dcad5e46f835_5 : Rule :=
  ⟨"发展职业教育", .duty, "坚持产教融合、校企合作、工学结合、知行合一，创新职业教育模式，引导社会支持职业教育，提高职业教育的针对性和实效性"⟩
theorem rule_dcad5e46f835_5 (e : Evidence) :
    (review check_dcad5e46f835_5 e = present check_dcad5e46f835_5.mode ↔ eligible check_dcad5e46f835_5 e ∧
      e.confirms check_dcad5e46f835_5.conduct = .yes ∧ e.refutes check_dcad5e46f835_5.conduct = .no) ∧
    (review check_dcad5e46f835_5 e = absent check_dcad5e46f835_5.mode ↔ eligible check_dcad5e46f835_5 e ∧
      e.confirms check_dcad5e46f835_5.conduct = .no ∧ e.refutes check_dcad5e46f835_5.conduct = .yes) ∧
    (review check_dcad5e46f835_5 e = .conflict ↔ eligible check_dcad5e46f835_5 e ∧
      e.confirms check_dcad5e46f835_5.conduct = .yes ∧ e.refutes check_dcad5e46f835_5.conduct = .yes) :=
  outcomes check_dcad5e46f835_5 e
example : tests check_dcad5e46f835_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第六条（节选）　设立股份合作企业，应当依照本条例制定企业章程。
应为事项正反记录核对
-/
def check_6cddcc966663_6 : Rule :=
  ⟨"设立股份合作企业，", .duty, "依照本条例制定企业章程"⟩
theorem rule_6cddcc966663_6 (e : Evidence) :
    (review check_6cddcc966663_6 e = present check_6cddcc966663_6.mode ↔ eligible check_6cddcc966663_6 e ∧
      e.confirms check_6cddcc966663_6.conduct = .yes ∧ e.refutes check_6cddcc966663_6.conduct = .no) ∧
    (review check_6cddcc966663_6 e = absent check_6cddcc966663_6.mode ↔ eligible check_6cddcc966663_6 e ∧
      e.confirms check_6cddcc966663_6.conduct = .no ∧ e.refutes check_6cddcc966663_6.conduct = .yes) ∧
    (review check_6cddcc966663_6 e = .conflict ↔ eligible check_6cddcc966663_6 e ∧
      e.confirms check_6cddcc966663_6.conduct = .yes ∧ e.refutes check_6cddcc966663_6.conduct = .yes) :=
  outcomes check_6cddcc966663_6 e
example : tests check_6cddcc966663_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第三十四条（节选）　重点用能单位应当将第一、二、三项情况每季度向节能行政主管部门、节能监察机构报送一次。
应为事项正反记录核对
-/
def check_50409fafc431_34 : Rule :=
  ⟨"重点用能单位", .duty, "将第一、二、三项情况每季度向节能行政主管部门、节能监察机构报送一次"⟩
theorem rule_50409fafc431_34 (e : Evidence) :
    (review check_50409fafc431_34 e = present check_50409fafc431_34.mode ↔ eligible check_50409fafc431_34 e ∧
      e.confirms check_50409fafc431_34.conduct = .yes ∧ e.refutes check_50409fafc431_34.conduct = .no) ∧
    (review check_50409fafc431_34 e = absent check_50409fafc431_34.mode ↔ eligible check_50409fafc431_34 e ∧
      e.confirms check_50409fafc431_34.conduct = .no ∧ e.refutes check_50409fafc431_34.conduct = .yes) ∧
    (review check_50409fafc431_34 e = .conflict ↔ eligible check_50409fafc431_34 e ∧
      e.confirms check_50409fafc431_34.conduct = .yes ∧ e.refutes check_50409fafc431_34.conduct = .yes) :=
  outcomes check_50409fafc431_34 e
example : tests check_50409fafc431_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三十四条（节选）　上级行政执法主体应当对下级行政执法主体落实行政执法责任制的情况进行监督检查。
应为事项正反记录核对
-/
def check_42a641fe546f_34 : Rule :=
  ⟨"上级行政执法主体", .duty, "对下级行政执法主体落实行政执法责任制的情况进行监督检查"⟩
theorem rule_42a641fe546f_34 (e : Evidence) :
    (review check_42a641fe546f_34 e = present check_42a641fe546f_34.mode ↔ eligible check_42a641fe546f_34 e ∧
      e.confirms check_42a641fe546f_34.conduct = .yes ∧ e.refutes check_42a641fe546f_34.conduct = .no) ∧
    (review check_42a641fe546f_34 e = absent check_42a641fe546f_34.mode ↔ eligible check_42a641fe546f_34 e ∧
      e.confirms check_42a641fe546f_34.conduct = .no ∧ e.refutes check_42a641fe546f_34.conduct = .yes) ∧
    (review check_42a641fe546f_34 e = .conflict ↔ eligible check_42a641fe546f_34 e ∧
      e.confirms check_42a641fe546f_34.conduct = .yes ∧ e.refutes check_42a641fe546f_34.conduct = .yes) :=
  outcomes check_42a641fe546f_34 e
example : tests check_42a641fe546f_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十条（节选）　行政机构应当根据履行职责的需要，适时调整。
应为事项正反记录核对
-/
def check_1606ed57b61b_10 : Rule :=
  ⟨"行政机构", .duty, "根据履行职责的需要，适时调整"⟩
theorem rule_1606ed57b61b_10 (e : Evidence) :
    (review check_1606ed57b61b_10 e = present check_1606ed57b61b_10.mode ↔ eligible check_1606ed57b61b_10 e ∧
      e.confirms check_1606ed57b61b_10.conduct = .yes ∧ e.refutes check_1606ed57b61b_10.conduct = .no) ∧
    (review check_1606ed57b61b_10 e = absent check_1606ed57b61b_10.mode ↔ eligible check_1606ed57b61b_10 e ∧
      e.confirms check_1606ed57b61b_10.conduct = .no ∧ e.refutes check_1606ed57b61b_10.conduct = .yes) ∧
    (review check_1606ed57b61b_10 e = .conflict ↔ eligible check_1606ed57b61b_10 e ∧
      e.confirms check_1606ed57b61b_10.conduct = .yes ∧ e.refutes check_1606ed57b61b_10.conduct = .yes) :=
  outcomes check_1606ed57b61b_10 e
example : tests check_1606ed57b61b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十四条（节选）　行政机构的编制应当根据其所承担的职责，按照精简的原则核定。
应为事项正反记录核对
-/
def check_1606ed57b61b_24 : Rule :=
  ⟨"行政机构的编制", .duty, "根据其所承担的职责，按照精简的原则核定"⟩
theorem rule_1606ed57b61b_24 (e : Evidence) :
    (review check_1606ed57b61b_24 e = present check_1606ed57b61b_24.mode ↔ eligible check_1606ed57b61b_24 e ∧
      e.confirms check_1606ed57b61b_24.conduct = .yes ∧ e.refutes check_1606ed57b61b_24.conduct = .no) ∧
    (review check_1606ed57b61b_24 e = absent check_1606ed57b61b_24.mode ↔ eligible check_1606ed57b61b_24 e ∧
      e.confirms check_1606ed57b61b_24.conduct = .no ∧ e.refutes check_1606ed57b61b_24.conduct = .yes) ∧
    (review check_1606ed57b61b_24 e = .conflict ↔ eligible check_1606ed57b61b_24 e ∧
      e.confirms check_1606ed57b61b_24.conduct = .yes ∧ e.refutes check_1606ed57b61b_24.conduct = .yes) :=
  outcomes check_1606ed57b61b_24 e
example : tests check_1606ed57b61b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十一条（节选）　经省人民政府批准，下级人民政府及其部门、国务院和省人民政府批准设立的开发区等功能区的管理机构可以实施本省地方性法规规定由上级人民政府及其部门实施的行政许可。
可选事项正反记录核对
-/
def check_dcb392ab084b_11 : Rule :=
  ⟨"经省人民政府批准，下级人民政府及其部门、国务院和省人民政府批准设立的开发区等功能区的管理机构", .choice, "实施本省地方性法规规定由上级人民政府及其部门实施的行政许可"⟩
theorem rule_dcb392ab084b_11 (e : Evidence) :
    (review check_dcb392ab084b_11 e = present check_dcb392ab084b_11.mode ↔ eligible check_dcb392ab084b_11 e ∧
      e.confirms check_dcb392ab084b_11.conduct = .yes ∧ e.refutes check_dcb392ab084b_11.conduct = .no) ∧
    (review check_dcb392ab084b_11 e = absent check_dcb392ab084b_11.mode ↔ eligible check_dcb392ab084b_11 e ∧
      e.confirms check_dcb392ab084b_11.conduct = .no ∧ e.refutes check_dcb392ab084b_11.conduct = .yes) ∧
    (review check_dcb392ab084b_11 e = .conflict ↔ eligible check_dcb392ab084b_11 e ∧
      e.confirms check_dcb392ab084b_11.conduct = .yes ∧ e.refutes check_dcb392ab084b_11.conduct = .yes) :=
  outcomes check_dcb392ab084b_11 e
example : tests check_dcb392ab084b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第九条（节选）　计算机信息系统规划、设计、建设和维护应当同步落实相应的安全措施，使用符合国家有关规定、满足计算机信息系统安全保护需求的信息技术产品。
应为事项正反记录核对
-/
def check_ff0f08617738_9 : Rule :=
  ⟨"计算机信息系统规划、设计、建设和维护", .duty, "同步落实相应的安全措施，使用符合国家有关规定、满足计算机信息系统安全保护需求的信息技术产品"⟩
theorem rule_ff0f08617738_9 (e : Evidence) :
    (review check_ff0f08617738_9 e = present check_ff0f08617738_9.mode ↔ eligible check_ff0f08617738_9 e ∧
      e.confirms check_ff0f08617738_9.conduct = .yes ∧ e.refutes check_ff0f08617738_9.conduct = .no) ∧
    (review check_ff0f08617738_9 e = absent check_ff0f08617738_9.mode ↔ eligible check_ff0f08617738_9 e ∧
      e.confirms check_ff0f08617738_9.conduct = .no ∧ e.refutes check_ff0f08617738_9.conduct = .yes) ∧
    (review check_ff0f08617738_9 e = .conflict ↔ eligible check_ff0f08617738_9 e ∧
      e.confirms check_ff0f08617738_9.conduct = .yes ∧ e.refutes check_ff0f08617738_9.conduct = .yes) :=
  outcomes check_ff0f08617738_9 e
example : tests check_ff0f08617738_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十条（节选）　高速公路交通安全的管理设施、场所应当与高速公路同时设计、同时施工、同时投入使用。
应为事项正反记录核对
-/
def check_9798e26ad56c_20 : Rule :=
  ⟨"高速公路交通安全的管理设施、场所", .duty, "与高速公路同时设计、同时施工、同时投入使用"⟩
theorem rule_9798e26ad56c_20 (e : Evidence) :
    (review check_9798e26ad56c_20 e = present check_9798e26ad56c_20.mode ↔ eligible check_9798e26ad56c_20 e ∧
      e.confirms check_9798e26ad56c_20.conduct = .yes ∧ e.refutes check_9798e26ad56c_20.conduct = .no) ∧
    (review check_9798e26ad56c_20 e = absent check_9798e26ad56c_20.mode ↔ eligible check_9798e26ad56c_20 e ∧
      e.confirms check_9798e26ad56c_20.conduct = .no ∧ e.refutes check_9798e26ad56c_20.conduct = .yes) ∧
    (review check_9798e26ad56c_20 e = .conflict ↔ eligible check_9798e26ad56c_20 e ∧
      e.confirms check_9798e26ad56c_20.conduct = .yes ∧ e.refutes check_9798e26ad56c_20.conduct = .yes) :=
  outcomes check_9798e26ad56c_20 e
example : tests check_9798e26ad56c_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三条（节选）　防汛防旱防风活动应当坚持以人为本、预防为主、防抗救结合，政府主导、统一领导、公众参与，局部利益服从全局利益的原则。
应为事项正反记录核对
-/
def check_86217c80e785_3 : Rule :=
  ⟨"防汛防旱防风活动", .duty, "坚持以人为本、预防为主、防抗救结合，政府主导、统一领导、公众参与，局部利益服从全局利益的原则"⟩
theorem rule_86217c80e785_3 (e : Evidence) :
    (review check_86217c80e785_3 e = present check_86217c80e785_3.mode ↔ eligible check_86217c80e785_3 e ∧
      e.confirms check_86217c80e785_3.conduct = .yes ∧ e.refutes check_86217c80e785_3.conduct = .no) ∧
    (review check_86217c80e785_3 e = absent check_86217c80e785_3.mode ↔ eligible check_86217c80e785_3 e ∧
      e.confirms check_86217c80e785_3.conduct = .no ∧ e.refutes check_86217c80e785_3.conduct = .yes) ∧
    (review check_86217c80e785_3 e = .conflict ↔ eligible check_86217c80e785_3 e ∧
      e.confirms check_86217c80e785_3.conduct = .yes ∧ e.refutes check_86217c80e785_3.conduct = .yes) :=
  outcomes check_86217c80e785_3 e
example : tests check_86217c80e785_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第六条（节选）　各级人民政府、各部门、各单位应当将政府采购的情况及时向社会公开。
应为事项正反记录核对
-/
def check_591612901918_6 : Rule :=
  ⟨"各级人民政府、各部门、各单位", .duty, "将政府采购的情况及时向社会公开"⟩
theorem rule_591612901918_6 (e : Evidence) :
    (review check_591612901918_6 e = present check_591612901918_6.mode ↔ eligible check_591612901918_6 e ∧
      e.confirms check_591612901918_6.conduct = .yes ∧ e.refutes check_591612901918_6.conduct = .no) ∧
    (review check_591612901918_6 e = absent check_591612901918_6.mode ↔ eligible check_591612901918_6 e ∧
      e.confirms check_591612901918_6.conduct = .no ∧ e.refutes check_591612901918_6.conduct = .yes) ∧
    (review check_591612901918_6 e = .conflict ↔ eligible check_591612901918_6 e ∧
      e.confirms check_591612901918_6.conduct = .yes ∧ e.refutes check_591612901918_6.conduct = .yes) :=
  outcomes check_591612901918_6 e
example : tests check_591612901918_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十一条（节选）　各级人民政府、各部门、各单位应当严格按照经本级人民代表大会批准的预算执行，自觉接受人民代表大会常务委员会对其预算执行情况的监督，及时、全面、真实报告预算执行情况。
应为事项正反记录核对
-/
def check_591612901918_21 : Rule :=
  ⟨"各级人民政府、各部门、各单位", .duty, "严格按照经本级人民代表大会批准的预算执行，自觉接受人民代表大会常务委员会对其预算执行情况的监督，及时、全面、真实报告预算执行情况"⟩
theorem rule_591612901918_21 (e : Evidence) :
    (review check_591612901918_21 e = present check_591612901918_21.mode ↔ eligible check_591612901918_21 e ∧
      e.confirms check_591612901918_21.conduct = .yes ∧ e.refutes check_591612901918_21.conduct = .no) ∧
    (review check_591612901918_21 e = absent check_591612901918_21.mode ↔ eligible check_591612901918_21 e ∧
      e.confirms check_591612901918_21.conduct = .no ∧ e.refutes check_591612901918_21.conduct = .yes) ∧
    (review check_591612901918_21 e = .conflict ↔ eligible check_591612901918_21 e ∧
      e.confirms check_591612901918_21.conduct = .yes ∧ e.refutes check_591612901918_21.conduct = .yes) :=
  outcomes check_591612901918_21 e
example : tests check_591612901918_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十三条（节选）　在预算执行中，确需对预算进行调整的，人民政府应当编制预算调整方案，说明调整预算的理由、项目、数额以及实施调整方案的主要政策措施，提请本级人民代表大会常务委员会审查批准。
应为事项正反记录核对
-/
def check_591612901918_33 : Rule :=
  ⟨"在预算执行中，确需对预算进行调整的，人民政府", .duty, "编制预算调整方案，说明调整预算的理由、项目、数额以及实施调整方案的主要政策措施，提请本级人民代表大会常务委员会审查批准"⟩
theorem rule_591612901918_33 (e : Evidence) :
    (review check_591612901918_33 e = present check_591612901918_33.mode ↔ eligible check_591612901918_33 e ∧
      e.confirms check_591612901918_33.conduct = .yes ∧ e.refutes check_591612901918_33.conduct = .no) ∧
    (review check_591612901918_33 e = absent check_591612901918_33.mode ↔ eligible check_591612901918_33 e ∧
      e.confirms check_591612901918_33.conduct = .no ∧ e.refutes check_591612901918_33.conduct = .yes) ∧
    (review check_591612901918_33 e = .conflict ↔ eligible check_591612901918_33 e ∧
      e.confirms check_591612901918_33.conduct = .yes ∧ e.refutes check_591612901918_33.conduct = .yes) :=
  outcomes check_591612901918_33 e
example : tests check_591612901918_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十七条（节选）　共同生活的具有完全民事行为能力的其他成年家庭成员应当协助和配合未成年人的父母或者其他监护人实施家庭教育。
应为事项正反记录核对
-/
def check_f20e1015ece9_17 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他成年家庭成员", .duty, "协助和配合未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_f20e1015ece9_17 (e : Evidence) :
    (review check_f20e1015ece9_17 e = present check_f20e1015ece9_17.mode ↔ eligible check_f20e1015ece9_17 e ∧
      e.confirms check_f20e1015ece9_17.conduct = .yes ∧ e.refutes check_f20e1015ece9_17.conduct = .no) ∧
    (review check_f20e1015ece9_17 e = absent check_f20e1015ece9_17.mode ↔ eligible check_f20e1015ece9_17 e ∧
      e.confirms check_f20e1015ece9_17.conduct = .no ∧ e.refutes check_f20e1015ece9_17.conduct = .yes) ∧
    (review check_f20e1015ece9_17 e = .conflict ↔ eligible check_f20e1015ece9_17 e ∧
      e.confirms check_f20e1015ece9_17.conduct = .yes ∧ e.refutes check_f20e1015ece9_17.conduct = .yes) :=
  outcomes check_f20e1015ece9_17 e
example : tests check_f20e1015ece9_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十六条（节选）　司法行政部门应当对接受社区矫正的未成年人实行分类管理、个性化教育，采取与其身心发育相适应的矫治措施。
应为事项正反记录核对
-/
def check_f20e1015ece9_56 : Rule :=
  ⟨"司法行政部门", .duty, "对接受社区矫正的未成年人实行分类管理、个性化教育，采取与其身心发育相适应的矫治措施"⟩
theorem rule_f20e1015ece9_56 (e : Evidence) :
    (review check_f20e1015ece9_56 e = present check_f20e1015ece9_56.mode ↔ eligible check_f20e1015ece9_56 e ∧
      e.confirms check_f20e1015ece9_56.conduct = .yes ∧ e.refutes check_f20e1015ece9_56.conduct = .no) ∧
    (review check_f20e1015ece9_56 e = absent check_f20e1015ece9_56.mode ↔ eligible check_f20e1015ece9_56 e ∧
      e.confirms check_f20e1015ece9_56.conduct = .no ∧ e.refutes check_f20e1015ece9_56.conduct = .yes) ∧
    (review check_f20e1015ece9_56 e = .conflict ↔ eligible check_f20e1015ece9_56 e ∧
      e.confirms check_f20e1015ece9_56.conduct = .yes ∧ e.refutes check_f20e1015ece9_56.conduct = .yes) :=
  outcomes check_f20e1015ece9_56 e
example : tests check_f20e1015ece9_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十七条（节选）　教育行政、人力资源社会保障部门应当采取有针对性的措施，加强对本条例第五十六条和本条第一款规定的未成年人的职业指导和技能培训，帮助、引导其复学、就业。
应为事项正反记录核对
-/
def check_f20e1015ece9_57 : Rule :=
  ⟨"教育行政、人力资源社会保障部门", .duty, "采取有针对性的措施，加强对本条例第五十六条和本条第一款规定的未成年人的职业指导和技能培训，帮助、引导其复学、就业"⟩
theorem rule_f20e1015ece9_57 (e : Evidence) :
    (review check_f20e1015ece9_57 e = present check_f20e1015ece9_57.mode ↔ eligible check_f20e1015ece9_57 e ∧
      e.confirms check_f20e1015ece9_57.conduct = .yes ∧ e.refutes check_f20e1015ece9_57.conduct = .no) ∧
    (review check_f20e1015ece9_57 e = absent check_f20e1015ece9_57.mode ↔ eligible check_f20e1015ece9_57 e ∧
      e.confirms check_f20e1015ece9_57.conduct = .no ∧ e.refutes check_f20e1015ece9_57.conduct = .yes) ∧
    (review check_f20e1015ece9_57 e = .conflict ↔ eligible check_f20e1015ece9_57 e ∧
      e.confirms check_f20e1015ece9_57.conduct = .yes ∧ e.refutes check_f20e1015ece9_57.conduct = .yes) :=
  outcomes check_f20e1015ece9_57 e
example : tests check_f20e1015ece9_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第十二条（节选）　从事食品生产经营应当依法取得许可，并按照许可范围依法生产经营。
应为事项正反记录核对
-/
def check_963e732d8d37_12 : Rule :=
  ⟨"从事食品生产经营", .duty, "依法取得许可，并按照许可范围依法生产经营"⟩
theorem rule_963e732d8d37_12 (e : Evidence) :
    (review check_963e732d8d37_12 e = present check_963e732d8d37_12.mode ↔ eligible check_963e732d8d37_12 e ∧
      e.confirms check_963e732d8d37_12.conduct = .yes ∧ e.refutes check_963e732d8d37_12.conduct = .no) ∧
    (review check_963e732d8d37_12 e = absent check_963e732d8d37_12.mode ↔ eligible check_963e732d8d37_12 e ∧
      e.confirms check_963e732d8d37_12.conduct = .no ∧ e.refutes check_963e732d8d37_12.conduct = .yes) ∧
    (review check_963e732d8d37_12 e = .conflict ↔ eligible check_963e732d8d37_12 e ∧
      e.confirms check_963e732d8d37_12.conduct = .yes ∧ e.refutes check_963e732d8d37_12.conduct = .yes) :=
  outcomes check_963e732d8d37_12 e
example : tests check_963e732d8d37_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十七条（节选）　经营者应当教育、引导消费者遵守安全规定和公共秩序，服从工作人员的管理，爱护经营场所以及器材、设施、设备。
应为事项正反记录核对
-/
def check_85a933f48918_17 : Rule :=
  ⟨"经营者", .duty, "教育、引导消费者遵守安全规定和公共秩序，服从工作人员的管理，爱护经营场所以及器材、设施、设备"⟩
theorem rule_85a933f48918_17 (e : Evidence) :
    (review check_85a933f48918_17 e = present check_85a933f48918_17.mode ↔ eligible check_85a933f48918_17 e ∧
      e.confirms check_85a933f48918_17.conduct = .yes ∧ e.refutes check_85a933f48918_17.conduct = .no) ∧
    (review check_85a933f48918_17 e = absent check_85a933f48918_17.mode ↔ eligible check_85a933f48918_17 e ∧
      e.confirms check_85a933f48918_17.conduct = .no ∧ e.refutes check_85a933f48918_17.conduct = .yes) ∧
    (review check_85a933f48918_17 e = .conflict ↔ eligible check_85a933f48918_17 e ∧
      e.confirms check_85a933f48918_17.conduct = .yes ∧ e.refutes check_85a933f48918_17.conduct = .yes) :=
  outcomes check_85a933f48918_17 e
example : tests check_85a933f48918_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第十三条（节选）　县级以上人民政府在确定见习基地时，应当考虑单位的行业分布，优先考虑当地重点发展的优势产业，同时吸纳不同行业的企业事业单位参加，以满足见习的需求。
应为事项正反记录核对
-/
def check_ba9d2c273243_13 : Rule :=
  ⟨"县级以上人民政府在确定见习基地时，", .duty, "考虑单位的行业分布，优先考虑当地重点发展的优势产业，同时吸纳不同行业的企业事业单位参加，以满足见习的需求"⟩
theorem rule_ba9d2c273243_13 (e : Evidence) :
    (review check_ba9d2c273243_13 e = present check_ba9d2c273243_13.mode ↔ eligible check_ba9d2c273243_13 e ∧
      e.confirms check_ba9d2c273243_13.conduct = .yes ∧ e.refutes check_ba9d2c273243_13.conduct = .no) ∧
    (review check_ba9d2c273243_13 e = absent check_ba9d2c273243_13.mode ↔ eligible check_ba9d2c273243_13 e ∧
      e.confirms check_ba9d2c273243_13.conduct = .no ∧ e.refutes check_ba9d2c273243_13.conduct = .yes) ∧
    (review check_ba9d2c273243_13 e = .conflict ↔ eligible check_ba9d2c273243_13 e ∧
      e.confirms check_ba9d2c273243_13.conduct = .yes ∧ e.refutes check_ba9d2c273243_13.conduct = .yes) :=
  outcomes check_ba9d2c273243_13 e
example : tests check_ba9d2c273243_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十五条（节选）　实习指导教师应当加强与实习单位的联系，根据实习计划和实习单位的具体情况，做好学生的实习指导、教育和管理工作。
应为事项正反记录核对
-/
def check_ba9d2c273243_25 : Rule :=
  ⟨"实习指导教师", .duty, "加强与实习单位的联系，根据实习计划和实习单位的具体情况，做好学生的实习指导、教育和管理工作"⟩
theorem rule_ba9d2c273243_25 (e : Evidence) :
    (review check_ba9d2c273243_25 e = present check_ba9d2c273243_25.mode ↔ eligible check_ba9d2c273243_25 e ∧
      e.confirms check_ba9d2c273243_25.conduct = .yes ∧ e.refutes check_ba9d2c273243_25.conduct = .no) ∧
    (review check_ba9d2c273243_25 e = absent check_ba9d2c273243_25.mode ↔ eligible check_ba9d2c273243_25 e ∧
      e.confirms check_ba9d2c273243_25.conduct = .no ∧ e.refutes check_ba9d2c273243_25.conduct = .yes) ∧
    (review check_ba9d2c273243_25 e = .conflict ↔ eligible check_ba9d2c273243_25 e ∧
      e.confirms check_ba9d2c273243_25.conduct = .yes ∧ e.refutes check_ba9d2c273243_25.conduct = .yes) :=
  outcomes check_ba9d2c273243_25 e
example : tests check_ba9d2c273243_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十一条（节选）　发展改革、工业和信息化、农业农村等部门应当引导和鼓励建立实习基地、见习基地，对基地有关促进当地经济和社会发展的重点项目优先予以扶持。
应为事项正反记录核对
-/
def check_ba9d2c273243_51 : Rule :=
  ⟨"发展改革、工业和信息化、农业农村等部门", .duty, "引导和鼓励建立实习基地、见习基地，对基地有关促进当地经济和社会发展的重点项目优先予以扶持"⟩
theorem rule_ba9d2c273243_51 (e : Evidence) :
    (review check_ba9d2c273243_51 e = present check_ba9d2c273243_51.mode ↔ eligible check_ba9d2c273243_51 e ∧
      e.confirms check_ba9d2c273243_51.conduct = .yes ∧ e.refutes check_ba9d2c273243_51.conduct = .no) ∧
    (review check_ba9d2c273243_51 e = absent check_ba9d2c273243_51.mode ↔ eligible check_ba9d2c273243_51 e ∧
      e.confirms check_ba9d2c273243_51.conduct = .no ∧ e.refutes check_ba9d2c273243_51.conduct = .yes) ∧
    (review check_ba9d2c273243_51 e = .conflict ↔ eligible check_ba9d2c273243_51 e ∧
      e.confirms check_ba9d2c273243_51.conduct = .yes ∧ e.refutes check_ba9d2c273243_51.conduct = .yes) :=
  outcomes check_ba9d2c273243_51 e
example : tests check_ba9d2c273243_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
