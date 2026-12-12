import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十八条（节选）　自贸试验区应当根据片区特色和实际，优化新型数字基础设施布局，
根据实际情况办理
-/
def check_908c937e56f6_48 : Rule := ⟨"自贸试验区", .circumstance, "根据片区特色和实际", "优化新型数字基础设施布局"⟩
theorem rule_908c937e56f6_48 (e : Evidence) :
    review check_908c937e56f6_48 e = .missing ↔ gap check_908c937e56f6_48 e :=
  gap_iff check_908c937e56f6_48 e
example : tests check_908c937e56f6_48 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第九条（节选）　省人民政府及其有关部门、金华市人民政府应当按照规定职责，支持义乌试验区的各项工作。
依明示要求办理
-/
def check_f257573178d3_9 : Rule := ⟨"省人民政府及其有关部门、金华市人民政府", .instruction, "按照规定职责", "支持义乌试验区的各项工作"⟩
theorem rule_f257573178d3_9 (e : Evidence) :
    review check_f257573178d3_9 e = .missing ↔ gap check_f257573178d3_9 e :=
  gap_iff check_f257573178d3_9 e
example : tests check_f257573178d3_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十二条（节选）　义乌试验区应当按照国家产业政策，制定并实施产业发展规划，
依明示要求办理
-/
def check_f257573178d3_12 : Rule := ⟨"义乌试验区", .instruction, "按照国家产业政策", "制定并实施产业发展规划"⟩
theorem rule_f257573178d3_12 (e : Evidence) :
    review check_f257573178d3_12 e = .missing ↔ gap check_f257573178d3_12 e :=
  gap_iff check_f257573178d3_12 e
example : tests check_f257573178d3_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十九条（节选）　县（市、区）自然资源、住房城乡建设等部门以及乡镇人民政府、街道办事处应当依照土地管理、国土空间规划、房屋使用安全相关法律、法规规定，加强对农村住房规划、建设和使用安全的管理和监督。
依明示要求办理
-/
def check_d8a1775960fc_19 : Rule := ⟨"县（市、区）自然资源、住房城乡建设等部门以及乡镇人民政府、街道办事处", .instruction, "依照土地管理、国土空间规划、房屋使用安全相关法律、法规规定", "加强对农村住房规划、建设和使用安全的管理和监督"⟩
theorem rule_d8a1775960fc_19 (e : Evidence) :
    review check_d8a1775960fc_19 e = .missing ↔ gap check_d8a1775960fc_19 e :=
  gap_iff check_d8a1775960fc_19 e
example : tests check_d8a1775960fc_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十七条（节选）　专利行政部门应当根据国家有关规定，作出是否中止处理的决定。
依明示要求办理
-/
def check_22d3c53fcb99_27 : Rule := ⟨"专利行政部门", .instruction, "根据国家有关规定", "作出是否中止处理的决定"⟩
theorem rule_22d3c53fcb99_27 (e : Evidence) :
    review check_22d3c53fcb99_27 e = .missing ↔ gap check_22d3c53fcb99_27 e :=
  gap_iff check_22d3c53fcb99_27 e
example : tests check_22d3c53fcb99_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第三十五条（节选）　乡镇人民政府应当依照《浙江省农村集体资产管理条例》的规定，做好对农村集体资产管理的监督、指导服务和权益维护等工作。
依明示要求办理
-/
def check_5ed8b659626d_35 : Rule := ⟨"乡镇人民政府", .instruction, "依照《浙江省农村集体资产管理条例》的规定", "做好对农村集体资产管理的监督、指导服务和权益维护等工作"⟩
theorem rule_5ed8b659626d_35 (e : Evidence) :
    review check_5ed8b659626d_35 e = .missing ↔ gap check_5ed8b659626d_35 e :=
  gap_iff check_5ed8b659626d_35 e
example : tests check_5ed8b659626d_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十四条（节选）　自然资源、住房城乡建设、农业农村、税务等部门应当按照国家有关规定，加强部门协作，
依明示要求办理
-/
def check_fd3f4ddfd8a6_34 : Rule := ⟨"自然资源、住房城乡建设、农业农村、税务等部门", .instruction, "按照国家有关规定", "加强部门协作"⟩
theorem rule_fd3f4ddfd8a6_34 (e : Evidence) :
    review check_fd3f4ddfd8a6_34 e = .missing ↔ gap check_fd3f4ddfd8a6_34 e :=
  gap_iff check_fd3f4ddfd8a6_34 e
example : tests check_fd3f4ddfd8a6_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十五条（节选）　发展改革、财政、税务等部门应当按照各自职责，及时公布国家和省有关促进中小微企业发展的税收优惠和收费减免等优惠政策，
依明示要求办理
-/
def check_11feac31dc92_35 : Rule := ⟨"发展改革、财政、税务等部门", .instruction, "按照各自职责", "及时公布国家和省有关促进中小微企业发展的税收优惠和收费减免等优惠政策"⟩
theorem rule_11feac31dc92_35 (e : Evidence) :
    review check_11feac31dc92_35 e = .missing ↔ gap check_11feac31dc92_35 e :=
  gap_iff check_11feac31dc92_35 e
example : tests check_11feac31dc92_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十二条（节选）　工会、共青团、妇联、残联等团体应当根据各自职能和特点，组织开展全民健身活动，
根据实际情况办理
-/
def check_b7d210d21da6_12 : Rule := ⟨"工会、共青团、妇联、残联等团体", .circumstance, "根据各自职能和特点", "组织开展全民健身活动"⟩
theorem rule_b7d210d21da6_12 (e : Evidence) :
    review check_b7d210d21da6_12 e = .missing ↔ gap check_b7d210d21da6_12 e :=
  gap_iff check_b7d210d21da6_12 e
example : tests check_b7d210d21da6_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十五条（节选）　各级体育总会、单项体育协会、行业体育协会和体育类民办非企业单位等体育社会组织，应当根据组织章程和各自特点，组织开展全民健身活动。
根据实际情况办理
-/
def check_b7d210d21da6_15 : Rule := ⟨"各级体育总会、单项体育协会、行业体育协会和体育类民办非企业单位等体育社会组织，", .circumstance, "根据组织章程和各自特点", "组织开展全民健身活动"⟩
theorem rule_b7d210d21da6_15 (e : Evidence) :
    review check_b7d210d21da6_15 e = .missing ↔ gap check_b7d210d21da6_15 e :=
  gap_iff check_b7d210d21da6_15 e
example : tests check_b7d210d21da6_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十条（节选）　各市、县、区应当按照公共体育设施建设规划和国家规定的标准，建设独立的有规模的全民健身设施。
依明示要求办理
-/
def check_b7d210d21da6_20 : Rule := ⟨"各市、县、区", .instruction, "按照公共体育设施建设规划和国家规定的标准", "建设独立的有规模的全民健身设施"⟩
theorem rule_b7d210d21da6_20 (e : Evidence) :
    review check_b7d210d21da6_20 e = .missing ↔ gap check_b7d210d21da6_20 e :=
  gap_iff check_b7d210d21da6_20 e
example : tests check_b7d210d21da6_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十一条（节选）　建设单位应当按照国家规定和设计方案的要求，同步建设居民住宅区的配套体育健身设施。
依明示要求办理
-/
def check_b7d210d21da6_21 : Rule := ⟨"建设单位", .instruction, "按照国家规定和设计方案的要求", "同步建设居民住宅区的配套体育健身设施"⟩
theorem rule_b7d210d21da6_21 (e : Evidence) :
    review check_b7d210d21da6_21 e = .missing ↔ gap check_b7d210d21da6_21 e :=
  gap_iff check_b7d210d21da6_21 e
example : tests check_b7d210d21da6_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十三条（节选）　公路建设项目兼有城市道路功能的，应当结合城市道路的功能、标准和非机动车、行人的通行等需求，合理确定路基标高、路幅布置等。
结合特定情况办理
-/
def check_d18ec3078464_13 : Rule := ⟨"公路建设项目兼有城市道路功能的，", .consider, "结合城市道路的功能、标准和非机动车、行人的通行等需求", "合理确定路基标高、路幅布置等"⟩
theorem rule_d18ec3078464_13 (e : Evidence) :
    review check_d18ec3078464_13 e = .missing ↔ gap check_d18ec3078464_13 e :=
  gap_iff check_d18ec3078464_13 e
example : tests check_d18ec3078464_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第十二条（节选）　在粮食生产集中区域还应当按照合理布局的原则，扶持建设规模化育秧中心、粮食烘干中心等农业机械化设施。
依明示要求办理
-/
def check_a49a5e793ab8_12 : Rule := ⟨"在粮食生产集中区域还", .instruction, "按照合理布局的原则", "扶持建设规模化育秧中心、粮食烘干中心等农业机械化设施"⟩
theorem rule_a49a5e793ab8_12 (e : Evidence) :
    review check_a49a5e793ab8_12 e = .missing ↔ gap check_a49a5e793ab8_12 e :=
  gap_iff check_a49a5e793ab8_12 e
example : tests check_a49a5e793ab8_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第三条（节选）　县级以上人民政府其他有关部门和共青团、妇联等人民团体应当依照各自职责，依法配合人力资源社会保障主管部门做好劳动保障监察工作。
依明示要求办理
-/
def check_6dd90267e2bc_3 : Rule := ⟨"县级以上人民政府其他有关部门和共青团、妇联等人民团体", .instruction, "依照各自职责", "依法配合人力资源社会保障主管部门做好劳动保障监察工作"⟩
theorem rule_6dd90267e2bc_3 (e : Evidence) :
    review check_6dd90267e2bc_3 e = .missing ↔ gap check_6dd90267e2bc_3 e :=
  gap_iff check_6dd90267e2bc_3 e
example : tests check_6dd90267e2bc_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第六条（节选）　县级以上人民政府应当根据本行政区域的行政执法状况，组织开展专项行政执法检查，
根据实际情况办理
-/
def check_2df6c33edfb3_6 : Rule := ⟨"县级以上人民政府", .circumstance, "根据本行政区域的行政执法状况", "组织开展专项行政执法检查"⟩
theorem rule_2df6c33edfb3_6 (e : Evidence) :
    review check_2df6c33edfb3_6 e = .missing ↔ gap check_2df6c33edfb3_6 e :=
  gap_iff check_2df6c33edfb3_6 e
example : tests check_2df6c33edfb3_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第二十四条（节选）　县级以上人民政府所属工作部门应当按照规定职责，加强对本系统行政执法工作的指导。
依明示要求办理
-/
def check_2df6c33edfb3_24 : Rule := ⟨"县级以上人民政府所属工作部门", .instruction, "按照规定职责", "加强对本系统行政执法工作的指导"⟩
theorem rule_2df6c33edfb3_24 (e : Evidence) :
    review check_2df6c33edfb3_24 e = .missing ↔ gap check_2df6c33edfb3_24 e :=
  gap_iff check_2df6c33edfb3_24 e
example : tests check_2df6c33edfb3_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十六条（节选）　金融机构应当依据可再生能源开发利用项目投资的特点，制定促进可再生能源发展的金融信贷政策，
根据实际情况办理
-/
def check_b1a3141355f3_36 : Rule := ⟨"金融机构", .circumstance, "依据可再生能源开发利用项目投资的特点", "制定促进可再生能源发展的金融信贷政策"⟩
theorem rule_b1a3141355f3_36 (e : Evidence) :
    review check_b1a3141355f3_36 e = .missing ↔ gap check_b1a3141355f3_36 e :=
  gap_iff check_b1a3141355f3_36 e
example : tests check_b1a3141355f3_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十三条（节选）　法律法规实施机关应当根据执法检查组的要求，开展自查工作。
依明示要求办理
-/
def check_7dd7269b174e_33 : Rule := ⟨"法律法规实施机关", .instruction, "根据执法检查组的要求", "开展自查工作"⟩
theorem rule_7dd7269b174e_33 (e : Evidence) :
    review check_7dd7269b174e_33 e = .missing ↔ gap check_7dd7269b174e_33 e :=
  gap_iff check_7dd7269b174e_33 e
example : tests check_7dd7269b174e_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二十六条（节选）　发展改革主管部门应当按照国家和省有关规定，统筹协调有关部门推动实施生产者责任延伸制度，
依明示要求办理
-/
def check_309bb9be6370_26 : Rule := ⟨"发展改革主管部门", .instruction, "按照国家和省有关规定", "统筹协调有关部门推动实施生产者责任延伸制度"⟩
theorem rule_309bb9be6370_26 (e : Evidence) :
    review check_309bb9be6370_26 e = .missing ↔ gap check_309bb9be6370_26 e :=
  gap_iff check_309bb9be6370_26 e
example : tests check_309bb9be6370_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十二条（节选）　施工单位应当按照源头减量、分类管理、就地利用、排放控制的要求，优化施工方案，
依明示要求办理
-/
def check_309bb9be6370_32 : Rule := ⟨"施工单位", .instruction, "按照源头减量、分类管理、就地利用、排放控制的要求", "优化施工方案"⟩
theorem rule_309bb9be6370_32 (e : Evidence) :
    review check_309bb9be6370_32 e = .missing ↔ gap check_309bb9be6370_32 e :=
  gap_iff check_309bb9be6370_32 e
example : tests check_309bb9be6370_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十八条（节选）　港口主管部门和海事管理机构应当按照职责，加强对建筑垃圾港口装卸作业的监督管理和建筑垃圾运输船舶的动态跟踪、安全监督，
依明示要求办理
-/
def check_309bb9be6370_38 : Rule := ⟨"港口主管部门和海事管理机构", .instruction, "按照职责", "加强对建筑垃圾港口装卸作业的监督管理和建筑垃圾运输船舶的动态跟踪、安全监督"⟩
theorem rule_309bb9be6370_38 (e : Evidence) :
    review check_309bb9be6370_38 e = .missing ↔ gap check_309bb9be6370_38 e :=
  gap_iff check_309bb9be6370_38 e
example : tests check_309bb9be6370_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十条（节选）　编制县（市、区）土地整治规划，应当根据本级土地利用总体规划确定的耕地与基本农田保护面积、建设用地空间管制和生态环境保护等要求，划定农用地整理区、建设用地整理区、宜耕后备土地资源开发区等土地整治区域，
依明示要求办理
-/
def check_0c33a0f57465_10 : Rule := ⟨"编制县（市、区）土地整治规划，", .instruction, "根据本级土地利用总体规划确定的耕地与基本农田保护面积、建设用地空间管制和生态环境保护等要求", "划定农用地整理区、建设用地整理区、宜耕后备土地资源开发区等土地整治区域"⟩
theorem rule_0c33a0f57465_10 (e : Evidence) :
    review check_0c33a0f57465_10 e = .missing ↔ gap check_0c33a0f57465_10 e :=
  gap_iff check_0c33a0f57465_10 e
example : tests check_0c33a0f57465_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十四条（节选）　设区的市、县（市、区）国土资源主管部门应当依照档案法律、法规规定，建立土地整治项目档案，
依明示要求办理
-/
def check_0c33a0f57465_24 : Rule := ⟨"设区的市、县（市、区）国土资源主管部门", .instruction, "依照档案法律、法规规定", "建立土地整治项目档案"⟩
theorem rule_0c33a0f57465_24 (e : Evidence) :
    review check_0c33a0f57465_24 e = .missing ↔ gap check_0c33a0f57465_24 e :=
  gap_iff check_0c33a0f57465_24 e
example : tests check_0c33a0f57465_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十三条（节选）　省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府制定的规章相抵触的，应当根据情况，作出处理决定。
根据实际情况办理
-/
def check_c36d7bfedabb_73 : Rule := ⟨"省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府制定的规章相抵触的，", .circumstance, "根据情况", "作出处理决定"⟩
theorem rule_c36d7bfedabb_73 (e : Evidence) :
    review check_c36d7bfedabb_73 e = .missing ↔ gap check_c36d7bfedabb_73 e :=
  gap_iff check_c36d7bfedabb_73 e
example : tests check_c36d7bfedabb_73 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十三条（节选）　省、设区的市人民政府应当根据国民经济和社会发展规划以及上级金融产业发展规划，制定本行政区域的金融产业发展规划。
依明示要求办理
-/
def check_2aa226d2ee0f_33 : Rule := ⟨"省、设区的市人民政府", .instruction, "根据国民经济和社会发展规划以及上级金融产业发展规划", "制定本行政区域的金融产业发展规划"⟩
theorem rule_2aa226d2ee0f_33 (e : Evidence) :
    review check_2aa226d2ee0f_33 e = .missing ↔ gap check_2aa226d2ee0f_33 e :=
  gap_iff check_2aa226d2ee0f_33 e
example : tests check_2aa226d2ee0f_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第六条（节选）　公民、法人和其他组织应当依照有关法律、法规的规定，履行地质灾害防治的相关义务，
依明示要求办理
-/
def check_ae19cd47572f_6 : Rule := ⟨"公民、法人和其他组织", .instruction, "依照有关法律、法规的规定", "履行地质灾害防治的相关义务"⟩
theorem rule_ae19cd47572f_6 (e : Evidence) :
    review check_ae19cd47572f_6 e = .missing ↔ gap check_ae19cd47572f_6 e :=
  gap_iff check_ae19cd47572f_6 e
example : tests check_ae19cd47572f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第三十七条（节选）　新区开发、旧城区改建、住宅区建设、道路拓建以及其他大型公用建筑建设时，应当按照国土空间详细规划、专项规划和国家、省有关规定，配套建设公共厕所、垃圾中转站等环境卫生设施，
依明示要求办理
-/
def check_6d2c6d399ac6_37 : Rule := ⟨"新区开发、旧城区改建、住宅区建设、道路拓建以及其他大型公用建筑建设时，", .instruction, "按照国土空间详细规划、专项规划和国家、省有关规定", "配套建设公共厕所、垃圾中转站等环境卫生设施"⟩
theorem rule_6d2c6d399ac6_37 (e : Evidence) :
    review check_6d2c6d399ac6_37 e = .missing ↔ gap check_6d2c6d399ac6_37 e :=
  gap_iff check_6d2c6d399ac6_37 e
example : tests check_6d2c6d399ac6_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第四条（节选）　政府其他有关职能部门和工会等组织应当按照各自职责，共同做好失业保险工作。
依明示要求办理
-/
def check_42b2993ab379_4 : Rule := ⟨"政府其他有关职能部门和工会等组织", .instruction, "按照各自职责", "共同做好失业保险工作"⟩
theorem rule_42b2993ab379_4 (e : Evidence) :
    review check_42b2993ab379_4 e = .missing ↔ gap check_42b2993ab379_4 e :=
  gap_iff check_42b2993ab379_4 e
example : tests check_42b2993ab379_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五十条（节选）　价格主管部门应当依据幼儿园办学成本、国民经济与社会发展要求和社会承受能力，合理确定并定期调整收费标准。
根据实际情况办理
-/
def check_0c1cdcfae74b_50 : Rule := ⟨"价格主管部门", .circumstance, "依据幼儿园办学成本、国民经济与社会发展要求和社会承受能力", "合理确定并定期调整收费标准"⟩
theorem rule_0c1cdcfae74b_50 (e : Evidence) :
    review check_0c1cdcfae74b_50 e = .missing ↔ gap check_0c1cdcfae74b_50 e :=
  gap_iff check_0c1cdcfae74b_50 e
example : tests check_0c1cdcfae74b_50 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十条（节选）　工会、共青团、妇联应当根据各自的特点，组织职工、青少年、妇女开展体育健身活动和体育竞赛活动。
根据实际情况办理
-/
def check_f0cabe18ee21_10 : Rule := ⟨"工会、共青团、妇联", .circumstance, "根据各自的特点", "组织职工、青少年、妇女开展体育健身活动和体育竞赛活动"⟩
theorem rule_f0cabe18ee21_10 (e : Evidence) :
    review check_f0cabe18ee21_10 e = .missing ↔ gap check_f0cabe18ee21_10 e :=
  gap_iff check_f0cabe18ee21_10 e
example : tests check_f0cabe18ee21_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十条（节选）　征收、征用集体土地，应当依照土地管理法律、法规、规章的规定，严格履行法定程序，
依明示要求办理
-/
def check_368ae3638870_20 : Rule := ⟨"征收、征用集体土地，", .instruction, "依照土地管理法律、法规、规章的规定", "严格履行法定程序"⟩
theorem rule_368ae3638870_20 (e : Evidence) :
    review check_368ae3638870_20 e = .missing ↔ gap check_368ae3638870_20 e :=
  gap_iff check_368ae3638870_20 e
example : tests check_368ae3638870_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十二条（节选）　银行业金融机构、非银行支付机构应当按照国家规定，建立健全转账风险提示制度，
依明示要求办理
-/
def check_45d0e196758b_22 : Rule := ⟨"银行业金融机构、非银行支付机构", .instruction, "按照国家规定", "建立健全转账风险提示制度"⟩
theorem rule_45d0e196758b_22 (e : Evidence) :
    review check_45d0e196758b_22 e = .missing ↔ gap check_45d0e196758b_22 e :=
  gap_iff check_45d0e196758b_22 e
example : tests check_45d0e196758b_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照各自职责，共同做好老年人权益保障工作。
依明示要求办理
-/
def check_a606f180ae58_6 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .instruction, "按照各自职责", "共同做好老年人权益保障工作"⟩
theorem rule_a606f180ae58_6 (e : Evidence) :
    review check_a606f180ae58_6 e = .missing ↔ gap check_a606f180ae58_6 e :=
  gap_iff check_a606f180ae58_6 e
example : tests check_a606f180ae58_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十二条（节选）　省商务主管部门、省市场监督管理部门应当按照职责制定、发布家政服务标准，促进家政服务机构提升管理服务水平，
依明示要求办理
-/
def check_78ffd45f68da_12 : Rule := ⟨"省商务主管部门、省市场监督管理部门", .instruction, "按照职责制定、发布家政服务标准", "促进家政服务机构提升管理服务水平"⟩
theorem rule_78ffd45f68da_12 (e : Evidence) :
    review check_78ffd45f68da_12 e = .missing ↔ gap check_78ffd45f68da_12 e :=
  gap_iff check_78ffd45f68da_12 e
example : tests check_78ffd45f68da_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第五十七条（节选）　就业见习单位应当依照有关法律法规规定，保障见习人员的合法权益。
依明示要求办理
-/
def check_14fe127ce9b8_57 : Rule := ⟨"就业见习单位", .instruction, "依照有关法律法规规定", "保障见习人员的合法权益"⟩
theorem rule_14fe127ce9b8_57 (e : Evidence) :
    review check_14fe127ce9b8_57 e = .missing ↔ gap check_14fe127ce9b8_57 e :=
  gap_iff check_14fe127ce9b8_57 e
example : tests check_14fe127ce9b8_57 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十八条（节选）　人民法院、劳动人事争议仲裁委员会、工会、人民调解组织等应当按照法定权限和程序，处理各类劳动和人事争议纠纷，
依明示要求办理
-/
def check_14fe127ce9b8_68 : Rule := ⟨"人民法院、劳动人事争议仲裁委员会、工会、人民调解组织等", .instruction, "按照法定权限和程序", "处理各类劳动和人事争议纠纷"⟩
theorem rule_14fe127ce9b8_68 (e : Evidence) :
    review check_14fe127ce9b8_68 e = .missing ↔ gap check_14fe127ce9b8_68 e :=
  gap_iff check_14fe127ce9b8_68 e
example : tests check_14fe127ce9b8_68 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第十条（节选）　平安建设成员单位应当根据工作职责，明确工作任务和责任人，
依明示要求办理
-/
def check_444d655d7443_10 : Rule := ⟨"平安建设成员单位", .instruction, "根据工作职责", "明确工作任务和责任人"⟩
theorem rule_444d655d7443_10 (e : Evidence) :
    review check_444d655d7443_10 e = .missing ↔ gap check_444d655d7443_10 e :=
  gap_iff check_444d655d7443_10 e
example : tests check_444d655d7443_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十七条（节选）　各级人民政府及有关部门应当按照规定职责，做好刑满释放人员、涉邪教人员、吸毒人员的帮扶和信用修复等工作，
依明示要求办理
-/
def check_444d655d7443_47 : Rule := ⟨"各级人民政府及有关部门", .instruction, "按照规定职责", "做好刑满释放人员、涉邪教人员、吸毒人员的帮扶和信用修复等工作"⟩
theorem rule_444d655d7443_47 (e : Evidence) :
    review check_444d655d7443_47 e = .missing ↔ gap check_444d655d7443_47 e :=
  gap_iff check_444d655d7443_47 e
example : tests check_444d655d7443_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五十二条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处应当按照国家和省数字平安建设的要求，加强县级社会治安综合治理机构和基层社会治安综合治理平台的数字化建设，
依明示要求办理
-/
def check_444d655d7443_52 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处", .instruction, "按照国家和省数字平安建设的要求", "加强县级社会治安综合治理机构和基层社会治安综合治理平台的数字化建设"⟩
theorem rule_444d655d7443_52 (e : Evidence) :
    review check_444d655d7443_52 e = .missing ↔ gap check_444d655d7443_52 e :=
  gap_iff check_444d655d7443_52 e
example : tests check_444d655d7443_52 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十八条（节选）　铁道、交通、民航部门应当根据新兵运送计划，及时调配车辆、船只、飞机，
依明示要求办理
-/
def check_639556777e20_28 : Rule := ⟨"铁道、交通、民航部门", .instruction, "根据新兵运送计划", "及时调配车辆、船只、飞机"⟩
theorem rule_639556777e20_28 (e : Evidence) :
    review check_639556777e20_28 e = .missing ↔ gap check_639556777e20_28 e :=
  gap_iff check_639556777e20_28 e
example : tests check_639556777e20_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第十一条（节选）　设区的市、县（市）公安机关交通管理部门应当根据道路设施、交通通行情况和快递作业需要，划定临时停靠点。
根据实际情况办理
-/
def check_8621638f3179_11 : Rule := ⟨"设区的市、县（市）公安机关交通管理部门", .circumstance, "根据道路设施、交通通行情况和快递作业需要", "划定临时停靠点"⟩
theorem rule_8621638f3179_11 (e : Evidence) :
    review check_8621638f3179_11 e = .missing ↔ gap check_8621638f3179_11 e :=
  gap_iff check_8621638f3179_11 e
example : tests check_8621638f3179_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十二条（节选）　县级以上人民政府及其有关部门、省通信管理机构，应当按照乡村振兴战略等要求，加强山区、海岛等地区网络基础设施建设，
依明示要求办理
-/
def check_8874c67ea657_12 : Rule := ⟨"县级以上人民政府及其有关部门、省通信管理机构，", .instruction, "按照乡村振兴战略等要求", "加强山区、海岛等地区网络基础设施建设"⟩
theorem rule_8874c67ea657_12 (e : Evidence) :
    review check_8874c67ea657_12 e = .missing ↔ gap check_8874c67ea657_12 e :=
  gap_iff check_8874c67ea657_12 e
example : tests check_8874c67ea657_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十三条（节选）　县级以上人民政府及其有关部门、省通信管理机构，应当按照空间集聚、规模发展、技术先进、节能降耗的要求，加强高等级绿色数据中心建设和传统数据中心整合改造，
依明示要求办理
-/
def check_8874c67ea657_13 : Rule := ⟨"县级以上人民政府及其有关部门、省通信管理机构，", .instruction, "按照空间集聚、规模发展、技术先进、节能降耗的要求", "加强高等级绿色数据中心建设和传统数据中心整合改造"⟩
theorem rule_8874c67ea657_13 (e : Evidence) :
    review check_8874c67ea657_13 e = .missing ↔ gap check_8874c67ea657_13 e :=
  gap_iff check_8874c67ea657_13 e
example : tests check_8874c67ea657_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十五条（节选）　基础电信业务经营者应当按照数字基础设施建设专项规划的要求，科学合理做好基站、室内分布系统、多功能智能杆塔、汇聚机房布局。
依明示要求办理
-/
def check_8874c67ea657_15 : Rule := ⟨"基础电信业务经营者", .instruction, "按照数字基础设施建设专项规划的要求", "科学合理做好基站、室内分布系统、多功能智能杆塔、汇聚机房布局"⟩
theorem rule_8874c67ea657_15 (e : Evidence) :
    review check_8874c67ea657_15 e = .missing ↔ gap check_8874c67ea657_15 e :=
  gap_iff check_8874c67ea657_15 e
example : tests check_8874c67ea657_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十一条（节选）　新发现重要的不可移动文物，文物行政部门应当根据文物保护需要，提出修改、调整土地利用总体规划和城乡建设规划的建议，
根据实际情况办理
-/
def check_50e39c7537f2_21 : Rule := ⟨"新发现重要的不可移动文物，文物行政部门", .circumstance, "根据文物保护需要", "提出修改、调整土地利用总体规划和城乡建设规划的建议"⟩
theorem rule_50e39c7537f2_21 (e : Evidence) :
    review check_50e39c7537f2_21 e = .missing ↔ gap check_50e39c7537f2_21 e :=
  gap_iff check_50e39c7537f2_21 e
example : tests check_50e39c7537f2_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三十七条（节选）　有关部门应当依照法律、法规和有关规定，履行相应旅游安全监督管理职责。
依明示要求办理
-/
def check_41aaf2065c3f_37 : Rule := ⟨"有关部门", .instruction, "依照法律、法规和有关规定", "履行相应旅游安全监督管理职责"⟩
theorem rule_41aaf2065c3f_37 (e : Evidence) :
    review check_41aaf2065c3f_37 e = .missing ↔ gap check_41aaf2065c3f_37 e :=
  gap_iff check_41aaf2065c3f_37 e
example : tests check_41aaf2065c3f_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第二十八条（节选）　县（市、区）林业行政主管部门应当根据本行政区域内松林资源分布和松材线虫病发生情况，制定松林更新改造计划，
根据实际情况办理
-/
def check_8c7969bfd8c5_28 : Rule := ⟨"县（市、区）林业行政主管部门", .circumstance, "根据本行政区域内松林资源分布和松材线虫病发生情况", "制定松林更新改造计划"⟩
theorem rule_8c7969bfd8c5_28 (e : Evidence) :
    review check_8c7969bfd8c5_28 e = .missing ↔ gap check_8c7969bfd8c5_28 e :=
  gap_iff check_8c7969bfd8c5_28 e
example : tests check_8c7969bfd8c5_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第六条（节选）　档案行业组织应当依照法律、法规、规章及其章程的规定，制定行业行为规范，
依明示要求办理
-/
def check_d499ecdbddb1_6 : Rule := ⟨"档案行业组织", .instruction, "依照法律、法规、规章及其章程的规定", "制定行业行为规范"⟩
theorem rule_d499ecdbddb1_6 (e : Evidence) :
    review check_d499ecdbddb1_6 e = .missing ↔ gap check_d499ecdbddb1_6 e :=
  gap_iff check_d499ecdbddb1_6 e
example : tests check_d499ecdbddb1_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十三条（节选）　机关、团体、企业事业单位以及其他组织应当按照国家规定，加强涉及人事、民生、政务、经济、文化等专业档案的管理。
依明示要求办理
-/
def check_d499ecdbddb1_23 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", .instruction, "按照国家规定", "加强涉及人事、民生、政务、经济、文化等专业档案的管理"⟩
theorem rule_d499ecdbddb1_23 (e : Evidence) :
    review check_d499ecdbddb1_23 e = .missing ↔ gap check_d499ecdbddb1_23 e :=
  gap_iff check_d499ecdbddb1_23 e
example : tests check_d499ecdbddb1_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十一条（节选）　检验监督管理部门应当按照各自职责，加强对检验机构的监督检查，
依明示要求办理
-/
def check_07db8d648960_41 : Rule := ⟨"检验监督管理部门", .instruction, "按照各自职责", "加强对检验机构的监督检查"⟩
theorem rule_07db8d648960_41 (e : Evidence) :
    review check_07db8d648960_41 e = .missing ↔ gap check_07db8d648960_41 e :=
  gap_iff check_07db8d648960_41 e
example : tests check_07db8d648960_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十五条（节选）　森林消防指挥部（所）接到火灾报警后，应当按照森林火灾事故应急预案的规定，组织力量扑救，
依明示要求办理
-/
def check_d5c92af4539d_25 : Rule := ⟨"森林消防指挥部（所）接到火灾报警后，", .instruction, "按照森林火灾事故应急预案的规定", "组织力量扑救"⟩
theorem rule_d5c92af4539d_25 (e : Evidence) :
    review check_d5c92af4539d_25 e = .missing ↔ gap check_d5c92af4539d_25 e :=
  gap_iff check_d5c92af4539d_25 e
example : tests check_d5c92af4539d_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第四十二条（节选）　各级森林消防办公室应当按照森林火灾统计报告制度的规定，进行森林火灾统计，
依明示要求办理
-/
def check_d5c92af4539d_42 : Rule := ⟨"各级森林消防办公室", .instruction, "按照森林火灾统计报告制度的规定", "进行森林火灾统计"⟩
theorem rule_d5c92af4539d_42 (e : Evidence) :
    review check_d5c92af4539d_42 e = .missing ↔ gap check_d5c92af4539d_42 e :=
  gap_iff check_d5c92af4539d_42 e
example : tests check_d5c92af4539d_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十九条（节选）　民用机场运营人、航空运输企业以及其他相关驻场单位，应当按照规定建立信息咨询、投诉受理制度，公开咨询和投诉受理的单位、电话、电子邮箱等信息。
依明示要求办理
-/
def check_a1ecc1898a52_19 : Rule := ⟨"民用机场运营人、航空运输企业以及其他相关驻场单位，", .instruction, "按照规定建立信息咨询、投诉受理制度", "公开咨询和投诉受理的单位、电话、电子邮箱等信息"⟩
theorem rule_a1ecc1898a52_19 (e : Evidence) :
    review check_a1ecc1898a52_19 e = .missing ↔ gap check_a1ecc1898a52_19 e :=
  gap_iff check_a1ecc1898a52_19 e
example : tests check_a1ecc1898a52_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十五条（节选）　民用机场所在地设区的市、县（市、区）人民政府，应当根据民用机场净空保护区域修建建筑物、种植植物、放飞鸟类等相关管理要求，明确具体负责处置影响民用机场净空保护行为的相应部门。
依明示要求办理
-/
def check_a1ecc1898a52_25 : Rule := ⟨"民用机场所在地设区的市、县（市、区）人民政府，", .instruction, "根据民用机场净空保护区域修建建筑物、种植植物、放飞鸟类等相关管理要求", "明确具体负责处置影响民用机场净空保护行为的相应部门"⟩
theorem rule_a1ecc1898a52_25 (e : Evidence) :
    review check_a1ecc1898a52_25 e = .missing ↔ gap check_a1ecc1898a52_25 e :=
  gap_iff check_a1ecc1898a52_25 e
example : tests check_a1ecc1898a52_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十四条（节选）　公安、民用航空管理、交通运输等部门应当按照国家和省有关规定，做好无人驾驶航空器航空安全、公共安全等管理工作。
依明示要求办理
-/
def check_a1ecc1898a52_34 : Rule := ⟨"公安、民用航空管理、交通运输等部门", .instruction, "按照国家和省有关规定", "做好无人驾驶航空器航空安全、公共安全等管理工作"⟩
theorem rule_a1ecc1898a52_34 (e : Evidence) :
    review check_a1ecc1898a52_34 e = .missing ↔ gap check_a1ecc1898a52_34 e :=
  gap_iff check_a1ecc1898a52_34 e
example : tests check_a1ecc1898a52_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十六条（节选）　省和设区的市发展改革、经济和信息化、科学技术、交通运输、数据等部门应当结合区域实际，指导数字经济、人工智能、导航通信等产业与民用航空产业融合发展，
结合特定情况办理
-/
def check_a1ecc1898a52_36 : Rule := ⟨"省和设区的市发展改革、经济和信息化、科学技术、交通运输、数据等部门", .consider, "结合区域实际", "指导数字经济、人工智能、导航通信等产业与民用航空产业融合发展"⟩
theorem rule_a1ecc1898a52_36 (e : Evidence) :
    review check_a1ecc1898a52_36 e = .missing ↔ gap check_a1ecc1898a52_36 e :=
  gap_iff check_a1ecc1898a52_36 e
example : tests check_a1ecc1898a52_36 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十七条（节选）　县级以上人民政府设立的水上搜救机构，应当按照分级管理原则，统一组织、协调、指挥水上搜救工作。
依明示要求办理
-/
def check_b99909327e05_37 : Rule := ⟨"县级以上人民政府设立的水上搜救机构，", .instruction, "按照分级管理原则", "统一组织、协调、指挥水上搜救工作"⟩
theorem rule_b99909327e05_37 (e : Evidence) :
    review check_b99909327e05_37 e = .missing ↔ gap check_b99909327e05_37 e :=
  gap_iff check_b99909327e05_37 e
example : tests check_b99909327e05_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当按照国家和省有关规定，做好水上交通事故的善后处理工作。
依明示要求办理
-/
def check_b99909327e05_46 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", .instruction, "按照国家和省有关规定", "做好水上交通事故的善后处理工作"⟩
theorem rule_b99909327e05_46 (e : Evidence) :
    review check_b99909327e05_46 e = .missing ↔ gap check_b99909327e05_46 e :=
  gap_iff check_b99909327e05_46 e
example : tests check_b99909327e05_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十一条（节选）　海洋经济、自然资源、交通运输等部门应当按照规定职责，加强海洋港口规划与海岸带及海洋空间规划的衔接，
依明示要求办理
-/
def check_b83d6c81f783_31 : Rule := ⟨"海洋经济、自然资源、交通运输等部门", .instruction, "按照规定职责", "加强海洋港口规划与海岸带及海洋空间规划的衔接"⟩
theorem rule_b83d6c81f783_31 (e : Evidence) :
    review check_b83d6c81f783_31 e = .missing ↔ gap check_b83d6c81f783_31 e :=
  gap_iff check_b83d6c81f783_31 e
example : tests check_b83d6c81f783_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十一条（节选）　省和相关设区的市人民政府应当根据海洋经济发展的需要，建设大宗商品贸易、交易中心和大宗商品数字贸易平台，
根据实际情况办理
-/
def check_b83d6c81f783_41 : Rule := ⟨"省和相关设区的市人民政府", .circumstance, "根据海洋经济发展的需要", "建设大宗商品贸易、交易中心和大宗商品数字贸易平台"⟩
theorem rule_b83d6c81f783_41 (e : Evidence) :
    review check_b83d6c81f783_41 e = .missing ↔ gap check_b83d6c81f783_41 e :=
  gap_iff check_b83d6c81f783_41 e
example : tests check_b83d6c81f783_41 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十四条（节选）　施工单位应当按照消防技术标准和消防安全规定，建立健全施工现场消防安全制度，
依明示要求办理
-/
def check_3c86310b273e_34 : Rule := ⟨"施工单位", .instruction, "按照消防技术标准和消防安全规定", "建立健全施工现场消防安全制度"⟩
theorem rule_3c86310b273e_34 (e : Evidence) :
    review check_3c86310b273e_34 e = .missing ↔ gap check_3c86310b273e_34 e :=
  gap_iff check_3c86310b273e_34 e
example : tests check_3c86310b273e_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十条（节选）　对交回指标的海洋捕捞渔船所有人，渔业行政主管部门及其他有关部门应当按照国家和省有关规定，给予资金补助、转产培训、养老保险等保障。
依明示要求办理
-/
def check_2b02537c1054_30 : Rule := ⟨"对交回指标的海洋捕捞渔船所有人，渔业行政主管部门及其他有关部门", .instruction, "按照国家和省有关规定", "给予资金补助、转产培训、养老保险等保障"⟩
theorem rule_2b02537c1054_30 (e : Evidence) :
    review check_2b02537c1054_30 e = .missing ↔ gap check_2b02537c1054_30 e :=
  gap_iff check_2b02537c1054_30 e
example : tests check_2b02537c1054_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十条（节选）　省人民政府及其发展改革、能源等部门应当按照国家规定，统筹推进氢能安全生产和制取、储存、运输、应用全链条发展，
依明示要求办理
-/
def check_6b589c75caf0_20 : Rule := ⟨"省人民政府及其发展改革、能源等部门", .instruction, "按照国家规定", "统筹推进氢能安全生产和制取、储存、运输、应用全链条发展"⟩
theorem rule_6b589c75caf0_20 (e : Evidence) :
    review check_6b589c75caf0_20 e = .missing ↔ gap check_6b589c75caf0_20 e :=
  gap_iff check_6b589c75caf0_20 e
example : tests check_6b589c75caf0_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十八条（节选）　县级以上人民政府及其交通运输等部门应当按照国家规定，优化交通运输结构，
依明示要求办理
-/
def check_6b589c75caf0_28 : Rule := ⟨"县级以上人民政府及其交通运输等部门", .instruction, "按照国家规定", "优化交通运输结构"⟩
theorem rule_6b589c75caf0_28 (e : Evidence) :
    review check_6b589c75caf0_28 e = .missing ↔ gap check_6b589c75caf0_28 e :=
  gap_iff check_6b589c75caf0_28 e
example : tests check_6b589c75caf0_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第五十一条（节选）　能源、住房城乡建设、生态环境、市场监督管理等部门应当按照职责，开展节能监察和碳排放监督管理，
依明示要求办理
-/
def check_6b589c75caf0_51 : Rule := ⟨"能源、住房城乡建设、生态环境、市场监督管理等部门", .instruction, "按照职责", "开展节能监察和碳排放监督管理"⟩
theorem rule_6b589c75caf0_51 (e : Evidence) :
    review check_6b589c75caf0_51 e = .missing ↔ gap check_6b589c75caf0_51 e :=
  gap_iff check_6b589c75caf0_51 e
example : tests check_6b589c75caf0_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十三条（节选）　已命名为国家和省卫生城市、卫生县城和卫生乡镇的人民政府，应当按照国家和省有关要求，开展健康城市、健康县城、健康乡镇建设工作。
依明示要求办理
-/
def check_798d0aa54709_43 : Rule := ⟨"已命名为国家和省卫生城市、卫生县城和卫生乡镇的人民政府，", .instruction, "按照国家和省有关要求", "开展健康城市、健康县城、健康乡镇建设工作"⟩
theorem rule_798d0aa54709_43 (e : Evidence) :
    review check_798d0aa54709_43 e = .missing ↔ gap check_798d0aa54709_43 e :=
  gap_iff check_798d0aa54709_43 e
example : tests check_798d0aa54709_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十七条（节选）　设区的市人民政府应当根据本地区人口规模、经济社会发展水平，制定生活垃圾处理总量控制计划，
根据实际情况办理
-/
def check_8356279fe0f8_17 : Rule := ⟨"设区的市人民政府", .circumstance, "根据本地区人口规模、经济社会发展水平", "制定生活垃圾处理总量控制计划"⟩
theorem rule_8356279fe0f8_17 (e : Evidence) :
    review check_8356279fe0f8_17 e = .missing ↔ gap check_8356279fe0f8_17 e :=
  gap_iff check_8356279fe0f8_17 e
example : tests check_8356279fe0f8_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十六条（节选）　供电企业应当按照有序用电方案，制定具体实施计划。
依明示要求办理
-/
def check_db3c70e51283_36 : Rule := ⟨"供电企业", .instruction, "按照有序用电方案", "制定具体实施计划"⟩
theorem rule_db3c70e51283_36 (e : Evidence) :
    review check_db3c70e51283_36 e = .missing ↔ gap check_db3c70e51283_36 e :=
  gap_iff check_db3c70e51283_36 e
example : tests check_db3c70e51283_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第三条（节选）　赡养人、扶养人应当依照《中华人民共和国民法典》《中华人民共和国老年人权益保障法》等法律、法规的规定，履行对老年人的赡养、扶养义务，
依明示要求办理
-/
def check_cc537830a43c_3 : Rule := ⟨"赡养人、扶养人", .instruction, "依照《中华人民共和国民法典》《中华人民共和国老年人权益保障法》等法律、法规的规定", "履行对老年人的赡养、扶养义务"⟩
theorem rule_cc537830a43c_3 (e : Evidence) :
    review check_cc537830a43c_3 e = .missing ↔ gap check_cc537830a43c_3 e :=
  gap_iff check_cc537830a43c_3 e
example : tests check_cc537830a43c_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第八条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处应当根据社会养老服务设施建设规划的要求，建设社区居家养老服务照料中心，
依明示要求办理
-/
def check_cc537830a43c_8 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处", .instruction, "根据社会养老服务设施建设规划的要求", "建设社区居家养老服务照料中心"⟩
theorem rule_cc537830a43c_8 (e : Evidence) :
    review check_cc537830a43c_8 e = .missing ↔ gap check_cc537830a43c_8 e :=
  gap_iff check_cc537830a43c_8 e
example : tests check_cc537830a43c_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第六条（节选）　本省应当根据长三角区域一体化发展国家战略的要求，加强与长三角地区在科普资源开发、信息共享、人才交流、活动开展等方面的协作联动，
依明示要求办理
-/
def check_3d9c7892e2ec_6 : Rule := ⟨"本省", .instruction, "根据长三角区域一体化发展国家战略的要求", "加强与长三角地区在科普资源开发、信息共享、人才交流、活动开展等方面的协作联动"⟩
theorem rule_3d9c7892e2ec_6 (e : Evidence) :
    review check_3d9c7892e2ec_6 e = .missing ↔ gap check_3d9c7892e2ec_6 e :=
  gap_iff check_3d9c7892e2ec_6 e
example : tests check_3d9c7892e2ec_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第十五条（节选）　应急管理、卫生健康、自然资源、气象、地震工作等部门应当按照各自职责，开展事故灾难、公共卫生、自然灾害等突发事件应对方面的科普工作，
依明示要求办理
-/
def check_3d9c7892e2ec_15 : Rule := ⟨"应急管理、卫生健康、自然资源、气象、地震工作等部门", .instruction, "按照各自职责", "开展事故灾难、公共卫生、自然灾害等突发事件应对方面的科普工作"⟩
theorem rule_3d9c7892e2ec_15 (e : Evidence) :
    review check_3d9c7892e2ec_15 e = .missing ↔ gap check_3d9c7892e2ec_15 e :=
  gap_iff check_3d9c7892e2ec_15 e
example : tests check_3d9c7892e2ec_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十五条（节选）　博物馆、图书馆、文化馆、体育场馆、应急体验馆、青少年宫、妇女儿童活动中心等公共文化体育设施，以及动物园、植（药）物园、向社会开放的自然保护地等场所，应当结合各自特点，组织开展科普活动。
结合特定情况办理
-/
def check_3d9c7892e2ec_35 : Rule := ⟨"博物馆、图书馆、文化馆、体育场馆、应急体验馆、青少年宫、妇女儿童活动中心等公共文化体育设施，以及动物园、植（药）物园、向社会开放的自然保护地等场所，", .consider, "结合各自特点", "组织开展科普活动"⟩
theorem rule_3d9c7892e2ec_35 (e : Evidence) :
    review check_3d9c7892e2ec_35 e = .missing ↔ gap check_3d9c7892e2ec_35 e :=
  gap_iff check_3d9c7892e2ec_35 e
example : tests check_3d9c7892e2ec_35 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第三十九条（节选）　研究开发机构、高等学校应当根据国家战略和本省需求，承担基础研究、应用基础研究以及重大技术攻关项目。
根据实际情况办理
-/
def check_84498656d85e_39 : Rule := ⟨"研究开发机构、高等学校", .circumstance, "根据国家战略和本省需求", "承担基础研究、应用基础研究以及重大技术攻关项目"⟩
theorem rule_84498656d85e_39 (e : Evidence) :
    review check_84498656d85e_39 e = .missing ↔ gap check_84498656d85e_39 e :=
  gap_iff check_84498656d85e_39 e
example : tests check_84498656d85e_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十八条（节选）　行政执法机关的执法人员应当按照规定程序，参加省司法行政部门组织的行政执法资格考试；
依明示要求办理
-/
def check_b411474446e1_28 : Rule := ⟨"行政执法机关的执法人员", .instruction, "按照规定程序", "参加省司法行政部门组织的行政执法资格考试"⟩
theorem rule_b411474446e1_28 (e : Evidence) :
    review check_b411474446e1_28 e = .missing ↔ gap check_b411474446e1_28 e :=
  gap_iff check_b411474446e1_28 e
example : tests check_b411474446e1_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十条（节选）　省人民政府及其发展改革、能源等部门应当按照国家规定，统筹推进氢能安全生产和制取、储存、运输、应用全链条发展，
依明示要求办理
-/
def check_d7b78ac9e847_20 : Rule := ⟨"省人民政府及其发展改革、能源等部门", .instruction, "按照国家规定", "统筹推进氢能安全生产和制取、储存、运输、应用全链条发展"⟩
theorem rule_d7b78ac9e847_20 (e : Evidence) :
    review check_d7b78ac9e847_20 e = .missing ↔ gap check_d7b78ac9e847_20 e :=
  gap_iff check_d7b78ac9e847_20 e
example : tests check_d7b78ac9e847_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十八条（节选）　县级以上人民政府及其交通运输等部门应当按照国家规定，优化交通运输结构，
依明示要求办理
-/
def check_d7b78ac9e847_28 : Rule := ⟨"县级以上人民政府及其交通运输等部门", .instruction, "按照国家规定", "优化交通运输结构"⟩
theorem rule_d7b78ac9e847_28 (e : Evidence) :
    review check_d7b78ac9e847_28 e = .missing ↔ gap check_d7b78ac9e847_28 e :=
  gap_iff check_d7b78ac9e847_28 e
example : tests check_d7b78ac9e847_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第五十一条（节选）　能源、住房城乡建设、生态环境、市场监督管理等部门应当按照职责，开展节能监察和碳排放监督管理，
依明示要求办理
-/
def check_d7b78ac9e847_51 : Rule := ⟨"能源、住房城乡建设、生态环境、市场监督管理等部门", .instruction, "按照职责", "开展节能监察和碳排放监督管理"⟩
theorem rule_d7b78ac9e847_51 (e : Evidence) :
    review check_d7b78ac9e847_51 e = .missing ↔ gap check_d7b78ac9e847_51 e :=
  gap_iff check_d7b78ac9e847_51 e
example : tests check_d7b78ac9e847_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第四条（节选）　民政、人力资源社会保障、卫生健康、教育、财政等部门应当按照规定职责，做好有关见义勇为人员奖励、保障的相关工作。
依明示要求办理
-/
def check_a218555e218d_4 : Rule := ⟨"民政、人力资源社会保障、卫生健康、教育、财政等部门", .instruction, "按照规定职责", "做好有关见义勇为人员奖励、保障的相关工作"⟩
theorem rule_a218555e218d_4 (e : Evidence) :
    review check_a218555e218d_4 e = .missing ↔ gap check_a218555e218d_4 e :=
  gap_iff check_a218555e218d_4 e
example : tests check_a218555e218d_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第五十一条（节选）　机动车维修经营者、机动车配件经销者应当按照规定建立配件采购登记制度，查验配件合格证书，
依明示要求办理
-/
def check_d5b278273081_51 : Rule := ⟨"机动车维修经营者、机动车配件经销者", .instruction, "按照规定建立配件采购登记制度", "查验配件合格证书"⟩
theorem rule_d5b278273081_51 (e : Evidence) :
    review check_d5b278273081_51 e = .missing ↔ gap check_d5b278273081_51 e :=
  gap_iff check_d5b278273081_51 e
example : tests check_d5b278273081_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十条（节选）　铁路沿线县级以上人民政府及其有关部门、铁路运输企业应当依照地质灾害防治法律法规的规定，做好铁路沿线地质灾害的预防、隐患治理和应急处理等工作。
依明示要求办理
-/
def check_e87d283d2616_30 : Rule := ⟨"铁路沿线县级以上人民政府及其有关部门、铁路运输企业", .instruction, "依照地质灾害防治法律法规的规定", "做好铁路沿线地质灾害的预防、隐患治理和应急处理等工作"⟩
theorem rule_e87d283d2616_30 (e : Evidence) :
    review check_e87d283d2616_30 e = .missing ↔ gap check_e87d283d2616_30 e :=
  gap_iff check_e87d283d2616_30 e
example : tests check_e87d283d2616_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十三条（节选）　省、设区的市交通运输、住房城乡建设主管部门与铁路运输企业应当按照国家和省有关规定，建立健全上跨铁路的道路桥梁、上跨道路的铁路桥梁以及铁路与道路并行路段的协同检查维护联络机制，
依明示要求办理
-/
def check_e87d283d2616_33 : Rule := ⟨"省、设区的市交通运输、住房城乡建设主管部门与铁路运输企业", .instruction, "按照国家和省有关规定", "建立健全上跨铁路的道路桥梁、上跨道路的铁路桥梁以及铁路与道路并行路段的协同检查维护联络机制"⟩
theorem rule_e87d283d2616_33 (e : Evidence) :
    review check_e87d283d2616_33 e = .missing ↔ gap check_e87d283d2616_33 e :=
  gap_iff check_e87d283d2616_33 e
example : tests check_e87d283d2616_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第七条（节选）　水行政、自然资源、住房城乡建设、农业农村和气象等其他负有防汛防台抗旱职责的部门和单位，应当按照各自职责和防汛防台抗旱应急预案要求，做好相关防汛防台抗旱工作。
依明示要求办理
-/
def check_95084866da84_7 : Rule := ⟨"水行政、自然资源、住房城乡建设、农业农村和气象等其他负有防汛防台抗旱职责的部门和单位，", .instruction, "按照各自职责和防汛防台抗旱应急预案要求", "做好相关防汛防台抗旱工作"⟩
theorem rule_95084866da84_7 (e : Evidence) :
    review check_95084866da84_7 e = .missing ↔ gap check_95084866da84_7 e :=
  gap_iff check_95084866da84_7 e
example : tests check_95084866da84_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第二十条（节选）　避灾安置场所管理单位应当按照国家和省有关规定，加强避灾安置场所的维护和管理，
依明示要求办理
-/
def check_95084866da84_20 : Rule := ⟨"避灾安置场所管理单位", .instruction, "按照国家和省有关规定", "加强避灾安置场所的维护和管理"⟩
theorem rule_95084866da84_20 (e : Evidence) :
    review check_95084866da84_20 e = .missing ↔ gap check_95084866da84_20 e :=
  gap_iff check_95084866da84_20 e
example : tests check_95084866da84_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十三条（节选）　县级以上人民政府有关部门应当按照职责分工，加强对工程建设抗震设防要求、强制性标准执行情况的监督检查；
依明示要求办理
-/
def check_3c5f1e60fb23_33 : Rule := ⟨"县级以上人民政府有关部门", .instruction, "按照职责分工", "加强对工程建设抗震设防要求、强制性标准执行情况的监督检查"⟩
theorem rule_3c5f1e60fb23_33 (e : Evidence) :
    review check_3c5f1e60fb23_33 e = .missing ↔ gap check_3c5f1e60fb23_33 e :=
  gap_iff check_3c5f1e60fb23_33 e
example : tests check_3c5f1e60fb23_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三十二条（节选）　村（居）民委员会、物业服务企业应当根据院前医疗急救的需要，协助做好为急危重症患者提供急救联络、开放消防车通道和指位引导等工作。
根据实际情况办理
-/
def check_eadb481e1c82_32 : Rule := ⟨"村（居）民委员会、物业服务企业", .circumstance, "根据院前医疗急救的需要", "协助做好为急危重症患者提供急救联络、开放消防车通道和指位引导等工作"⟩
theorem rule_eadb481e1c82_32 (e : Evidence) :
    review check_eadb481e1c82_32 e = .missing ↔ gap check_eadb481e1c82_32 e :=
  gap_iff check_eadb481e1c82_32 e
example : tests check_eadb481e1c82_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十三条（节选）　风景名胜区总体规划应当根据风景名胜资源的保护和利用要求，明确风景名胜区详细规划的编制范围。
依明示要求办理
-/
def check_5e3d94522811_13 : Rule := ⟨"风景名胜区总体规划", .instruction, "根据风景名胜资源的保护和利用要求", "明确风景名胜区详细规划的编制范围"⟩
theorem rule_5e3d94522811_13 (e : Evidence) :
    review check_5e3d94522811_13 e = .missing ↔ gap check_5e3d94522811_13 e :=
  gap_iff check_5e3d94522811_13 e
example : tests check_5e3d94522811_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十七条（节选）　对饮用水水源应当按照不同水域特点和确保饮用水安全的要求，划定一定面积的水域、陆域作为饮用水水源保护区。
依明示要求办理
-/
def check_438db5583ffe_17 : Rule := ⟨"对饮用水水源", .instruction, "按照不同水域特点和确保饮用水安全的要求", "划定一定面积的水域、陆域作为饮用水水源保护区"⟩
theorem rule_438db5583ffe_17 (e : Evidence) :
    review check_438db5583ffe_17 e = .missing ↔ gap check_438db5583ffe_17 e :=
  gap_iff check_438db5583ffe_17 e
example : tests check_438db5583ffe_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第二十条（节选）　设区的市、县（市、区）人民政府应当按照集聚集约、转型发展原则，统筹山区、海岛发展和生态环境保护，
依明示要求办理
-/
def check_968e59c30dc9_20 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "按照集聚集约、转型发展原则", "统筹山区、海岛发展和生态环境保护"⟩
theorem rule_968e59c30dc9_20 (e : Evidence) :
    review check_968e59c30dc9_20 e = .missing ↔ gap check_968e59c30dc9_20 e :=
  gap_iff check_968e59c30dc9_20 e
example : tests check_968e59c30dc9_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
