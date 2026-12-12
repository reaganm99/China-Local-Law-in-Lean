import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十一条（节选）　示范区应当根据区内科技创新和产业发展需要，组织开展与其他国家和地区科技园区、跨国公司的交流合作，
根据实际情况办理
-/
def check_db4bbb9103b7_41 : Rule := ⟨"示范区", .circumstance, "根据区内科技创新和产业发展需要", "组织开展与其他国家和地区科技园区、跨国公司的交流合作"⟩
theorem rule_db4bbb9103b7_41 (e : Evidence) :
    review check_db4bbb9103b7_41 e = .missing ↔ gap check_db4bbb9103b7_41 e :=
  gap_iff check_db4bbb9103b7_41 e
example : tests check_db4bbb9103b7_41 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十条（节选）　省、市人民政府有关部门应当按照各自职责，依法承担自贸试验区有关改革创新工作任务，
依明示要求办理
-/
def check_42a3bf1a96dd_10 : Rule := ⟨"省、市人民政府有关部门", .instruction, "按照各自职责", "依法承担自贸试验区有关改革创新工作任务"⟩
theorem rule_42a3bf1a96dd_10 (e : Evidence) :
    review check_42a3bf1a96dd_10 e = .missing ↔ gap check_42a3bf1a96dd_10 e :=
  gap_iff check_42a3bf1a96dd_10 e
example : tests check_42a3bf1a96dd_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十七条（节选）　自贸试验区应当按照公开透明、便捷高效和信息共享的原则，推进电子政务建设，
依明示要求办理
-/
def check_42a3bf1a96dd_57 : Rule := ⟨"自贸试验区", .instruction, "按照公开透明、便捷高效和信息共享的原则", "推进电子政务建设"⟩
theorem rule_42a3bf1a96dd_57 (e : Evidence) :
    review check_42a3bf1a96dd_57 e = .missing ↔ gap check_42a3bf1a96dd_57 e :=
  gap_iff check_42a3bf1a96dd_57 e
example : tests check_42a3bf1a96dd_57 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第四条（节选）　交通建设应当根据国民经济和社会发展的需要，统筹规划，
根据实际情况办理
-/
def check_23f9fa0dddb8_4 : Rule := ⟨"交通建设", .circumstance, "根据国民经济和社会发展的需要", "统筹规划"⟩
theorem rule_23f9fa0dddb8_4 (e : Evidence) :
    review check_23f9fa0dddb8_4 e = .missing ↔ gap check_23f9fa0dddb8_4 e :=
  gap_iff check_23f9fa0dddb8_4 e
example : tests check_23f9fa0dddb8_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十四条（节选）　协办单位应当按照本单位职责，配合主办单位做好办理工作。
依明示要求办理
-/
def check_b3036c6a0651_14 : Rule := ⟨"协办单位", .instruction, "按照本单位职责", "配合主办单位做好办理工作"⟩
theorem rule_b3036c6a0651_14 (e : Evidence) :
    review check_b3036c6a0651_14 e = .missing ↔ gap check_b3036c6a0651_14 e :=
  gap_iff check_b3036c6a0651_14 e
example : tests check_b3036c6a0651_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十五条（节选）　信息系统的主管部门和运营、使用单位应当按照国家信息安全等级保护管理规范和技术标准，确定信息系统的安全保护等级，
依明示要求办理
-/
def check_fc111b2819ed_35 : Rule := ⟨"信息系统的主管部门和运营、使用单位", .instruction, "按照国家信息安全等级保护管理规范和技术标准", "确定信息系统的安全保护等级"⟩
theorem rule_fc111b2819ed_35 (e : Evidence) :
    review check_fc111b2819ed_35 e = .missing ↔ gap check_fc111b2819ed_35 e :=
  gap_iff check_fc111b2819ed_35 e
example : tests check_fc111b2819ed_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十四条（节选）　新建、改建和扩建城乡居民住宅区，应当按照国家和本省有关居住区规划设计规范标准，配套建设相应的全民健身设施，
依明示要求办理
-/
def check_6b7b02789fb2_14 : Rule := ⟨"新建、改建和扩建城乡居民住宅区，", .instruction, "按照国家和本省有关居住区规划设计规范标准", "配套建设相应的全民健身设施"⟩
theorem rule_6b7b02789fb2_14 (e : Evidence) :
    review check_6b7b02789fb2_14 e = .missing ↔ gap check_6b7b02789fb2_14 e :=
  gap_iff check_6b7b02789fb2_14 e
example : tests check_6b7b02789fb2_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第九条（节选）　县级以上人民政府发展改革、民政、财政、人力资源和社会保障、自然资源、农业农村、市场监督管理等主管部门应当按照职责分工，加强协同配合，
依明示要求办理
-/
def check_bd33d7233293_9 : Rule := ⟨"县级以上人民政府发展改革、民政、财政、人力资源和社会保障、自然资源、农业农村、市场监督管理等主管部门", .instruction, "按照职责分工", "加强协同配合"⟩
theorem rule_bd33d7233293_9 (e : Evidence) :
    review check_bd33d7233293_9 e = .missing ↔ gap check_bd33d7233293_9 e :=
  gap_iff check_bd33d7233293_9 e
example : tests check_bd33d7233293_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十七条（节选）　农村公路建设、施工和监理单位应当依据职责，明确安全、质量管理责任，
依明示要求办理
-/
def check_d1ff492bedb4_17 : Rule := ⟨"农村公路建设、施工和监理单位", .instruction, "依据职责", "明确安全、质量管理责任"⟩
theorem rule_d1ff492bedb4_17 (e : Evidence) :
    review check_d1ff492bedb4_17 e = .missing ↔ gap check_d1ff492bedb4_17 e :=
  gap_iff check_d1ff492bedb4_17 e
example : tests check_d1ff492bedb4_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十九条（节选）　农村公路建设应当按照档案管理有关规定，收集、整理、保存工程资料，
依明示要求办理
-/
def check_d1ff492bedb4_19 : Rule := ⟨"农村公路建设", .instruction, "按照档案管理有关规定", "收集、整理、保存工程资料"⟩
theorem rule_d1ff492bedb4_19 (e : Evidence) :
    review check_d1ff492bedb4_19 e = .missing ↔ gap check_d1ff492bedb4_19 e :=
  gap_iff check_d1ff492bedb4_19 e
example : tests check_d1ff492bedb4_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十四条（节选）　县级、乡（镇）人民政府和村民委员会应当按照绿化规划和谁种植、谁管理、谁受益的原则，组织和发动农村公路沿线的单位和个人实施公路绿化。
依明示要求办理
-/
def check_d1ff492bedb4_24 : Rule := ⟨"县级、乡（镇）人民政府和村民委员会", .instruction, "按照绿化规划和谁种植、谁管理、谁受益的原则", "组织和发动农村公路沿线的单位和个人实施公路绿化"⟩
theorem rule_d1ff492bedb4_24 (e : Evidence) :
    review check_d1ff492bedb4_24 e = .missing ↔ gap check_d1ff492bedb4_24 e :=
  gap_iff check_d1ff492bedb4_24 e
example : tests check_d1ff492bedb4_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十三条（节选）　农村集体资产实行承包或租赁经营的，应当按照平等、公开和资产保值增值的原则，依法签订承包合同或租赁合同，
依明示要求办理
-/
def check_bf2ee9bb75b2_13 : Rule := ⟨"农村集体资产实行承包或租赁经营的，", .instruction, "按照平等、公开和资产保值增值的原则", "依法签订承包合同或租赁合同"⟩
theorem rule_bf2ee9bb75b2_13 (e : Evidence) :
    review check_bf2ee9bb75b2_13 e = .missing ↔ gap check_bf2ee9bb75b2_13 e :=
  gap_iff check_bf2ee9bb75b2_13 e
example : tests check_bf2ee9bb75b2_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第六条（节选）　公安、教育、民政、卫生健康、司法行政等相关部门和人民法院、人民检察院以及人民团体、社会组织，应当按照各自职责，共同做好反家庭暴力工作。
依明示要求办理
-/
def check_6a402c77fa88_6 : Rule := ⟨"公安、教育、民政、卫生健康、司法行政等相关部门和人民法院、人民检察院以及人民团体、社会组织，", .instruction, "按照各自职责", "共同做好反家庭暴力工作"⟩
theorem rule_6a402c77fa88_6 (e : Evidence) :
    review check_6a402c77fa88_6 e = .missing ↔ gap check_6a402c77fa88_6 e :=
  gap_iff check_6a402c77fa88_6 e
example : tests check_6a402c77fa88_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十三条（节选）　县、乡（镇）人民政府应当按照土地利用总体规划、改善农业生产条件和生态环境的要求，积极组织土地整理。
依明示要求办理
-/
def check_4631bcea6ac5_23 : Rule := ⟨"县、乡（镇）人民政府", .instruction, "按照土地利用总体规划、改善农业生产条件和生态环境的要求", "积极组织土地整理"⟩
theorem rule_4631bcea6ac5_23 (e : Evidence) :
    review check_4631bcea6ac5_23 e = .missing ↔ gap check_4631bcea6ac5_23 e :=
  gap_iff check_4631bcea6ac5_23 e
example : tests check_4631bcea6ac5_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十九条（节选）　省人民政府生态环境主管部门应当根据土壤环境质量状况调查结果，制定土壤污染高风险行业名录，
根据实际情况办理
-/
def check_b306c911ce54_19 : Rule := ⟨"省人民政府生态环境主管部门", .circumstance, "根据土壤环境质量状况调查结果", "制定土壤污染高风险行业名录"⟩
theorem rule_b306c911ce54_19 (e : Evidence) :
    review check_b306c911ce54_19 e = .missing ↔ gap check_b306c911ce54_19 e :=
  gap_iff check_b306c911ce54_19 e
example : tests check_b306c911ce54_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第十五条（节选）　行业协会应当依据法律、法规及防范化解金融风险的有关要求，完善行业自律管理约束机制，
依明示要求办理
-/
def check_4f44de9d7fdf_15 : Rule := ⟨"行业协会", .instruction, "依据法律、法规及防范化解金融风险的有关要求", "完善行业自律管理约束机制"⟩
theorem rule_4f44de9d7fdf_15 (e : Evidence) :
    review check_4f44de9d7fdf_15 e = .missing ↔ gap check_4f44de9d7fdf_15 e :=
  gap_iff check_4f44de9d7fdf_15 e
example : tests check_4f44de9d7fdf_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第四条（节选）　制定和实施城乡规划，应当按照科学发展的要求，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
依明示要求办理
-/
def check_8182a9dcd187_4 : Rule := ⟨"制定和实施城乡规划，", .instruction, "按照科学发展的要求", "遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则"⟩
theorem rule_8182a9dcd187_4 (e : Evidence) :
    review check_8182a9dcd187_4 e = .missing ↔ gap check_8182a9dcd187_4 e :=
  gap_iff check_8182a9dcd187_4 e
example : tests check_8182a9dcd187_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十九条（节选）　市（县）、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_8182a9dcd187_29 : Rule := ⟨"市（县）、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_8182a9dcd187_29 (e : Evidence) :
    review check_8182a9dcd187_29 e = .missing ↔ gap check_8182a9dcd187_29 e :=
  gap_iff check_8182a9dcd187_29 e
example : tests check_8182a9dcd187_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三十九条（节选）　女职工较多的用人单位应当根据女职工需要，建立女职工卫生室、孕妇休息室、母婴室等设施。
根据实际情况办理
-/
def check_404c86af48be_39 : Rule := ⟨"女职工较多的用人单位", .circumstance, "根据女职工需要", "建立女职工卫生室、孕妇休息室、母婴室等设施"⟩
theorem rule_404c86af48be_39 (e : Evidence) :
    review check_404c86af48be_39 e = .missing ↔ gap check_404c86af48be_39 e :=
  gap_iff check_404c86af48be_39 e
example : tests check_404c86af48be_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织，应当依照法律、法规的规定，落实侨务政策，
依明示要求办理
-/
def check_51376753f2ce_3 : Rule := ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织，", .instruction, "依照法律、法规的规定", "落实侨务政策"⟩
theorem rule_51376753f2ce_3 (e : Evidence) :
    review check_51376753f2ce_3 e = .missing ↔ gap check_51376753f2ce_3 e :=
  gap_iff check_51376753f2ce_3 e
example : tests check_51376753f2ce_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十八条（节选）　因公共利益需要征收归侨、侨眷私有房屋的，市、县级人民政府及其房屋征收部门应当依照有关法律法规的规定，作出征收决定，
依明示要求办理
-/
def check_51376753f2ce_18 : Rule := ⟨"因公共利益需要征收归侨、侨眷私有房屋的，市、县级人民政府及其房屋征收部门", .instruction, "依照有关法律法规的规定", "作出征收决定"⟩
theorem rule_51376753f2ce_18 (e : Evidence) :
    review check_51376753f2ce_18 e = .missing ↔ gap check_51376753f2ce_18 e :=
  gap_iff check_51376753f2ce_18 e
example : tests check_51376753f2ce_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十一条（节选）　县级以上人民政府应当根据可持续发展的要求，加强对渔业资源和渔业水体的保护，
依明示要求办理
-/
def check_0cb718d21210_11 : Rule := ⟨"县级以上人民政府", .instruction, "根据可持续发展的要求", "加强对渔业资源和渔业水体的保护"⟩
theorem rule_0cb718d21210_11 (e : Evidence) :
    review check_0cb718d21210_11 e = .missing ↔ gap check_0cb718d21210_11 e :=
  gap_iff check_0cb718d21210_11 e
example : tests check_0cb718d21210_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第三十条（节选）　县级以上人民政府及其相关部门应当按照国家无障碍设施工程建设标准，优先推进与老年人日常生活密切相关的居住建筑、居住区、公共场所和设施的适老化改造；
依明示要求办理
-/
def check_ae7d3f2562ee_30 : Rule := ⟨"县级以上人民政府及其相关部门", .instruction, "按照国家无障碍设施工程建设标准", "优先推进与老年人日常生活密切相关的居住建筑、居住区、公共场所和设施的适老化改造"⟩
theorem rule_ae7d3f2562ee_30 (e : Evidence) :
    review check_ae7d3f2562ee_30 e = .missing ↔ gap check_ae7d3f2562ee_30 e :=
  gap_iff check_ae7d3f2562ee_30 e
example : tests check_ae7d3f2562ee_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十六条（节选）　公共就业服务机构应当按照国家制定的服务规范和标准，公开服务制度，
依明示要求办理
-/
def check_436973e351c5_36 : Rule := ⟨"公共就业服务机构", .instruction, "按照国家制定的服务规范和标准", "公开服务制度"⟩
theorem rule_436973e351c5_36 (e : Evidence) :
    review check_436973e351c5_36 e = .missing ↔ gap check_436973e351c5_36 e :=
  gap_iff check_436973e351c5_36 e
example : tests check_436973e351c5_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位应当根据工作职责，明确平安建设工作任务、责任部门和责任人，
依明示要求办理
-/
def check_1f657c3caf6d_7 : Rule := ⟨"国家机关、人民团体、企业事业单位", .instruction, "根据工作职责", "明确平安建设工作任务、责任部门和责任人"⟩
theorem rule_1f657c3caf6d_7 (e : Evidence) :
    review check_1f657c3caf6d_7 e = .missing ↔ gap check_1f657c3caf6d_7 e :=
  gap_iff check_1f657c3caf6d_7 e
example : tests check_1f657c3caf6d_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十七条（节选）　对预定征集的应征公民进行政治考核时，有关部门和单位应当按照征兵政治考核的规定，核实核查情况，
依明示要求办理
-/
def check_968c326561c4_27 : Rule := ⟨"对预定征集的应征公民进行政治考核时，有关部门和单位", .instruction, "按照征兵政治考核的规定", "核实核查情况"⟩
theorem rule_968c326561c4_27 (e : Evidence) :
    review check_968c326561c4_27 e = .missing ↔ gap check_968c326561c4_27 e :=
  gap_iff check_968c326561c4_27 e
example : tests check_968c326561c4_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第三十一条（节选）　应急管理、公安、交通运输、市场监管、税务等部门应当根据应急慈善工作需要，提供车辆通行与调度、质量检验、免税手续办理等便利条件，
根据实际情况办理
-/
def check_43035e93b678_31 : Rule := ⟨"应急管理、公安、交通运输、市场监管、税务等部门", .circumstance, "根据应急慈善工作需要", "提供车辆通行与调度、质量检验、免税手续办理等便利条件"⟩
theorem rule_43035e93b678_31 (e : Evidence) :
    review check_43035e93b678_31 e = .missing ↔ gap check_43035e93b678_31 e :=
  gap_iff check_43035e93b678_31 e
example : tests check_43035e93b678_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十条（节选）　发生干旱灾害，县级以上人民政府水行政主管部门应当按照应急水量调度预案制定实施方案，明确调度的水量、时间、路线及有关部门的职责，
依明示要求办理
-/
def check_1adf542f1ca6_10 : Rule := ⟨"发生干旱灾害，县级以上人民政府水行政主管部门", .instruction, "按照应急水量调度预案制定实施方案", "明确调度的水量、时间、路线及有关部门的职责"⟩
theorem rule_1adf542f1ca6_10 (e : Evidence) :
    review check_1adf542f1ca6_10 e = .missing ↔ gap check_1adf542f1ca6_10 e :=
  gap_iff check_1adf542f1ca6_10 e
example : tests check_1adf542f1ca6_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十九条（节选）　公共管理和服务机构应当按照标准规范，编制本机构公共数据资源目录，
依明示要求办理
-/
def check_20f8718c0a5b_19 : Rule := ⟨"公共管理和服务机构", .instruction, "按照标准规范", "编制本机构公共数据资源目录"⟩
theorem rule_20f8718c0a5b_19 (e : Evidence) :
    review check_20f8718c0a5b_19 e = .missing ↔ gap check_20f8718c0a5b_19 e :=
  gap_iff check_20f8718c0a5b_19 e
example : tests check_20f8718c0a5b_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第四十三条（节选）　景区应当按照国家和省规定的标准，设置供水、供电、公共厕所等旅游配套服务设施，
依明示要求办理
-/
def check_f1ee77ccddae_43 : Rule := ⟨"景区", .instruction, "按照国家和省规定的标准", "设置供水、供电、公共厕所等旅游配套服务设施"⟩
theorem rule_f1ee77ccddae_43 (e : Evidence) :
    review check_f1ee77ccddae_43 e = .missing ↔ gap check_f1ee77ccddae_43 e :=
  gap_iff check_f1ee77ccddae_43 e
example : tests check_f1ee77ccddae_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十二条（节选）　对不宜耕种的陡坡地，当地人民政府应当根据本地实际情况，鼓励集体经济组织和农民种植林木，
根据实际情况办理
-/
def check_f689939c800a_22 : Rule := ⟨"对不宜耕种的陡坡地，当地人民政府", .circumstance, "根据本地实际情况", "鼓励集体经济组织和农民种植林木"⟩
theorem rule_f689939c800a_22 (e : Evidence) :
    review check_f689939c800a_22 e = .missing ↔ gap check_f689939c800a_22 e :=
  gap_iff check_f689939c800a_22 e
example : tests check_f689939c800a_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十四条（节选）　档案馆应当根据工作需要和社会需求，加强馆藏档案的研究整理，
根据实际情况办理
-/
def check_068a878dedaa_34 : Rule := ⟨"档案馆", .circumstance, "根据工作需要和社会需求", "加强馆藏档案的研究整理"⟩
theorem rule_068a878dedaa_34 (e : Evidence) :
    review check_068a878dedaa_34 e = .missing ↔ gap check_068a878dedaa_34 e :=
  gap_iff check_068a878dedaa_34 e
example : tests check_068a878dedaa_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十条（节选）　省人民政府应当根据各地经济社会发展水平，确定粘土砖生产企业的关停、转产期限；
根据实际情况办理
-/
def check_eb0208c26ead_10 : Rule := ⟨"省人民政府", .circumstance, "根据各地经济社会发展水平", "确定粘土砖生产企业的关停、转产期限"⟩
theorem rule_eb0208c26ead_10 (e : Evidence) :
    review check_eb0208c26ead_10 e = .missing ↔ gap check_eb0208c26ead_10 e :=
  gap_iff check_eb0208c26ead_10 e
example : tests check_eb0208c26ead_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十五条（节选）　在通航水域上建设桥梁等建筑物，建设单位应当按照国家有关规定和技术要求，设置航标和桥梁防撞装置。
依明示要求办理
-/
def check_9e49b8e8a7f1_25 : Rule := ⟨"在通航水域上建设桥梁等建筑物，建设单位", .instruction, "按照国家有关规定和技术要求", "设置航标和桥梁防撞装置"⟩
theorem rule_9e49b8e8a7f1_25 (e : Evidence) :
    review check_9e49b8e8a7f1_25 e = .missing ↔ gap check_9e49b8e8a7f1_25 e :=
  gap_iff check_9e49b8e8a7f1_25 e
example : tests check_9e49b8e8a7f1_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十五条（节选）　省和汉江流域县级以上人民政府及其有关部门应当按照水功能区划和水生态环境保护规划要求，加强对江河、湖泊、运河、渠道、水库等水域的堤坝、岸坡以及最高水位线以下的滩地、沙洲的用途管制和水生态保护；
依明示要求办理
-/
def check_c678db679fa1_45 : Rule := ⟨"省和汉江流域县级以上人民政府及其有关部门", .instruction, "按照水功能区划和水生态环境保护规划要求", "加强对江河、湖泊、运河、渠道、水库等水域的堤坝、岸坡以及最高水位线以下的滩地、沙洲的用途管制和水生态保护"⟩
theorem rule_c678db679fa1_45 (e : Evidence) :
    review check_c678db679fa1_45 e = .missing ↔ gap check_c678db679fa1_45 e :=
  gap_iff check_c678db679fa1_45 e
example : tests check_c678db679fa1_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第十四条（节选）　公安、劳动和社会保障、信访等部门应当按照各自的职责，加强对流动人员、进城务工人员、失业人员、上访人员等管理和服务对象的法制宣传教育，
依明示要求办理
-/
def check_aee6523730c0_14 : Rule := ⟨"公安、劳动和社会保障、信访等部门", .instruction, "按照各自的职责", "加强对流动人员、进城务工人员、失业人员、上访人员等管理和服务对象的法制宣传教育"⟩
theorem rule_aee6523730c0_14 (e : Evidence) :
    review check_aee6523730c0_14 e = .missing ↔ gap check_aee6523730c0_14 e :=
  gap_iff check_aee6523730c0_14 e
example : tests check_aee6523730c0_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二十条（节选）　流动人口流入地和流出地的县级以上人民政府及其有关部门，应当按照以流入地为主、流入地与流出地协调配合的原则，完善协作机制，
依明示要求办理
-/
def check_176346ce7c47_20 : Rule := ⟨"流动人口流入地和流出地的县级以上人民政府及其有关部门，", .instruction, "按照以流入地为主、流入地与流出地协调配合的原则", "完善协作机制"⟩
theorem rule_176346ce7c47_20 (e : Evidence) :
    review check_176346ce7c47_20 e = .missing ↔ gap check_176346ce7c47_20 e :=
  gap_iff check_176346ce7c47_20 e
example : tests check_176346ce7c47_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十条（节选）　城镇新区建设应当按照先规划后建设的原则，优先建设污水集中处理设施和配套管网，
依明示要求办理
-/
def check_c29499afb362_20 : Rule := ⟨"城镇新区建设", .instruction, "按照先规划后建设的原则", "优先建设污水集中处理设施和配套管网"⟩
theorem rule_c29499afb362_20 (e : Evidence) :
    review check_c29499afb362_20 e = .missing ↔ gap check_c29499afb362_20 e :=
  gap_iff check_c29499afb362_20 e
example : tests check_c29499afb362_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十四条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水与雨水分流设施，
根据实际情况办理
-/
def check_84aaa05e14de_24 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设相应的畜禽粪便、污水与雨水分流设施"⟩
theorem rule_84aaa05e14de_24 (e : Evidence) :
    review check_84aaa05e14de_24 e = .missing ↔ gap check_84aaa05e14de_24 e :=
  gap_iff check_84aaa05e14de_24 e
example : tests check_84aaa05e14de_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十七条（节选）　县级以上人民政府应当根据种业发展规划，优化种业基地布局，
依明示要求办理
-/
def check_359a14a5b043_47 : Rule := ⟨"县级以上人民政府", .instruction, "根据种业发展规划", "优化种业基地布局"⟩
theorem rule_359a14a5b043_47 (e : Evidence) :
    review check_359a14a5b043_47 e = .missing ↔ gap check_359a14a5b043_47 e :=
  gap_iff check_359a14a5b043_47 e
example : tests check_359a14a5b043_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第八条（节选）　教育行政部门和中小学校应当结合教学活动和学生特点，加强对学生的科普教育，
结合特定情况办理
-/
def check_b4ddbfb06af1_8 : Rule := ⟨"教育行政部门和中小学校", .consider, "结合教学活动和学生特点", "加强对学生的科普教育"⟩
theorem rule_b4ddbfb06af1_8 (e : Evidence) :
    review check_b4ddbfb06af1_8 e = .missing ↔ gap check_b4ddbfb06af1_8 e :=
  gap_iff check_b4ddbfb06af1_8 e
example : tests check_b4ddbfb06af1_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十五条（节选）　城市居民委员会、社区组织和志愿者组织应当结合实际，开展以贴近居民生活为主要内容的科普活动。
结合特定情况办理
-/
def check_b4ddbfb06af1_15 : Rule := ⟨"城市居民委员会、社区组织和志愿者组织", .consider, "结合实际", "开展以贴近居民生活为主要内容的科普活动"⟩
theorem rule_b4ddbfb06af1_15 (e : Evidence) :
    review check_b4ddbfb06af1_15 e = .missing ↔ gap check_b4ddbfb06af1_15 e :=
  gap_iff check_b4ddbfb06af1_15 e
example : tests check_b4ddbfb06af1_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十条（节选）　节约用水重点行业、领域的主管部门应当根据节约用水规划，编制本行业、领域节约用水实施方案。
依明示要求办理
-/
def check_bc94d2a8ca32_10 : Rule := ⟨"节约用水重点行业、领域的主管部门", .instruction, "根据节约用水规划", "编制本行业、领域节约用水实施方案"⟩
theorem rule_bc94d2a8ca32_10 (e : Evidence) :
    review check_bc94d2a8ca32_10 e = .missing ↔ gap check_bc94d2a8ca32_10 e :=
  gap_iff check_bc94d2a8ca32_10 e
example : tests check_bc94d2a8ca32_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十二条（节选）　省人民政府和血防地区市、县级人民政府应当根据血防项目规划，安排项目建设投资。
依明示要求办理
-/
def check_3a961b5359b9_22 : Rule := ⟨"省人民政府和血防地区市、县级人民政府", .instruction, "根据血防项目规划", "安排项目建设投资"⟩
theorem rule_3a961b5359b9_22 (e : Evidence) :
    review check_3a961b5359b9_22 e = .missing ↔ gap check_3a961b5359b9_22 e :=
  gap_iff check_3a961b5359b9_22 e
example : tests check_3a961b5359b9_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
