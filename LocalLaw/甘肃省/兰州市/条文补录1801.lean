import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十五条（节选）　新建、改建、扩建的供水工程项目，应当按照海绵城市建设要求，配套建设再生水、雨水利用等节水设施。
依明示要求办理
-/
def check_e6bc8387b3b0_15 : Rule := ⟨"新建、改建、扩建的供水工程项目，", .instruction, "按照海绵城市建设要求", "配套建设再生水、雨水利用等节水设施"⟩
theorem rule_e6bc8387b3b0_15 (e : Evidence) :
    review check_e6bc8387b3b0_15 e = .missing ↔ gap check_e6bc8387b3b0_15 e :=
  gap_iff check_e6bc8387b3b0_15 e
example : tests check_e6bc8387b3b0_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十六条（节选）　市、县（区）人民政府应当按照国家有关规定，建立长期护理保险制度，
依明示要求办理
-/
def check_e0f019f0edb5_56 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家有关规定", "建立长期护理保险制度"⟩
theorem rule_e0f019f0edb5_56 (e : Evidence) :
    review check_e0f019f0edb5_56 e = .missing ↔ gap check_e0f019f0edb5_56 e :=
  gap_iff check_e0f019f0edb5_56 e
example : tests check_e0f019f0edb5_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第二十一条（节选）　市、县（区）交通运输行政主管部门及其所属的道路运输管理机构应当根据公共汽车客运发展规划、城市发展需要、道路交通情况和公众意见，合理设置和调整公共汽车客运线路，
根据实际情况办理
-/
def check_22902c37acd9_21 : Rule := ⟨"市、县（区）交通运输行政主管部门及其所属的道路运输管理机构", .circumstance, "根据公共汽车客运发展规划、城市发展需要、道路交通情况和公众意见", "合理设置和调整公共汽车客运线路"⟩
theorem rule_22902c37acd9_21 (e : Evidence) :
    review check_22902c37acd9_21 e = .missing ↔ gap check_22902c37acd9_21 e :=
  gap_iff check_22902c37acd9_21 e
example : tests check_22902c37acd9_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第七条（节选）　各区（县）人民政府应当根据全市园林绿化建设规划的要求，制定本辖区的园林绿化建设规划，
依明示要求办理
-/
def check_ea376b4fdee0_7 : Rule := ⟨"各区（县）人民政府", .instruction, "根据全市园林绿化建设规划的要求", "制定本辖区的园林绿化建设规划"⟩
theorem rule_ea376b4fdee0_7 (e : Evidence) :
    review check_ea376b4fdee0_7 e = .missing ↔ gap check_ea376b4fdee0_7 e :=
  gap_iff check_ea376b4fdee0_7 e
example : tests check_ea376b4fdee0_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当按照各自职责，建立健全安全风险监测预警体系，
依明示要求办理
-/
def check_8329ec8dcfcf_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "按照各自职责", "建立健全安全风险监测预警体系"⟩
theorem rule_8329ec8dcfcf_23 (e : Evidence) :
    review check_8329ec8dcfcf_23 e = .missing ↔ gap check_8329ec8dcfcf_23 e :=
  gap_iff check_8329ec8dcfcf_23 e
example : tests check_8329ec8dcfcf_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十七条（节选）　机动车应当按照国家有关规定，接受排放检验。
依明示要求办理
-/
def check_cb1297de6897_17 : Rule := ⟨"机动车", .instruction, "按照国家有关规定", "接受排放检验"⟩
theorem rule_cb1297de6897_17 (e : Evidence) :
    review check_cb1297de6897_17 e = .missing ↔ gap check_cb1297de6897_17 e :=
  gap_iff check_cb1297de6897_17 e
example : tests check_cb1297de6897_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十一条（节选）　市、县(区)人民政府应当根据气象灾害防御的需要，建设应急移动气象灾害监测设施，
根据实际情况办理
-/
def check_dd3e8bf2a08b_21 : Rule := ⟨"市、县(区)人民政府", .circumstance, "根据气象灾害防御的需要", "建设应急移动气象灾害监测设施"⟩
theorem rule_dd3e8bf2a08b_21 (e : Evidence) :
    review check_dd3e8bf2a08b_21 e = .missing ↔ gap check_dd3e8bf2a08b_21 e :=
  gap_iff check_dd3e8bf2a08b_21 e
example : tests check_dd3e8bf2a08b_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十六条（节选）　市、县（区）人民政府及有关部门应当根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准，及时作出启动相应应急预案的决定，
依明示要求办理
-/
def check_dd3e8bf2a08b_26 : Rule := ⟨"市、县（区）人民政府及有关部门", .instruction, "根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准", "及时作出启动相应应急预案的决定"⟩
theorem rule_dd3e8bf2a08b_26 (e : Evidence) :
    review check_dd3e8bf2a08b_26 e = .missing ↔ gap check_dd3e8bf2a08b_26 e :=
  gap_iff check_dd3e8bf2a08b_26 e
example : tests check_dd3e8bf2a08b_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第十条（节选）　市、县（区）人民政府应当根据燃气发展规划的要求，加大对燃气设施建设的投入，
依明示要求办理
-/
def check_5e104a6dae02_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据燃气发展规划的要求", "加大对燃气设施建设的投入"⟩
theorem rule_5e104a6dae02_10 (e : Evidence) :
    review check_5e104a6dae02_10 e = .missing ↔ gap check_5e104a6dae02_10 e :=
  gap_iff check_5e104a6dae02_10 e
example : tests check_5e104a6dae02_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十五条（节选）　市、县（区）人民政府应当按照城乡统筹的要求，制定和实施环境卫生专项规划，
依明示要求办理
-/
def check_8633607682b5_15 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照城乡统筹的要求", "制定和实施环境卫生专项规划"⟩
theorem rule_8633607682b5_15 (e : Evidence) :
    review check_8633607682b5_15 e = .missing ↔ gap check_8633607682b5_15 e :=
  gap_iff check_8633607682b5_15 e
example : tests check_8633607682b5_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十条（节选）　市、县（区）爱卫办、乡（镇）人民政府、街道办事处和村（居）民委员会在农村卫生改厕工作中，应当依据各自的职责，落实政策措施，
依明示要求办理
-/
def check_8633607682b5_20 : Rule := ⟨"市、县（区）爱卫办、乡（镇）人民政府、街道办事处和村（居）民委员会在农村卫生改厕工作中，", .instruction, "依据各自的职责", "落实政策措施"⟩
theorem rule_8633607682b5_20 (e : Evidence) :
    review check_8633607682b5_20 e = .missing ↔ gap check_8633607682b5_20 e :=
  gap_iff check_8633607682b5_20 e
example : tests check_8633607682b5_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十三条（节选）　工会、共青团、妇联等团体应当结合自身特点，组织职工、青少年、妇女等积极参与爱国卫生活动。
结合特定情况办理
-/
def check_8633607682b5_23 : Rule := ⟨"工会、共青团、妇联等团体", .consider, "结合自身特点", "组织职工、青少年、妇女等积极参与爱国卫生活动"⟩
theorem rule_8633607682b5_23 (e : Evidence) :
    review check_8633607682b5_23 e = .missing ↔ gap check_8633607682b5_23 e :=
  gap_iff check_8633607682b5_23 e
example : tests check_8633607682b5_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十五条（节选）　市、县（区）爱卫会应当根据病媒生物消长和密度情况，适时组织全社会开展病媒生物预防控制活动。
根据实际情况办理
-/
def check_8633607682b5_35 : Rule := ⟨"市、县（区）爱卫会", .circumstance, "根据病媒生物消长和密度情况", "适时组织全社会开展病媒生物预防控制活动"⟩
theorem rule_8633607682b5_35 (e : Evidence) :
    review check_8633607682b5_35 e = .missing ↔ gap check_8633607682b5_35 e :=
  gap_iff check_8633607682b5_35 e
example : tests check_8633607682b5_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第六条（节选）　工会、共青团、妇联、文联、残联、科协等群团组织应当结合工作实际，做好黄河文化保护传承弘扬的相关工作。
结合特定情况办理
-/
def check_e5b7f3e671d2_6 : Rule := ⟨"工会、共青团、妇联、文联、残联、科协等群团组织", .consider, "结合工作实际", "做好黄河文化保护传承弘扬的相关工作"⟩
theorem rule_e5b7f3e671d2_6 (e : Evidence) :
    review check_e5b7f3e671d2_6 e = .missing ↔ gap check_e5b7f3e671d2_6 e :=
  gap_iff check_e5b7f3e671d2_6 e
example : tests check_e5b7f3e671d2_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十三条（节选）　市、县（区）人民政府应当根据黄河文化保护传承弘扬规划，建立符合本地实际的保护传承弘扬机制，
依明示要求办理
-/
def check_e5b7f3e671d2_43 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据黄河文化保护传承弘扬规划", "建立符合本地实际的保护传承弘扬机制"⟩
theorem rule_e5b7f3e671d2_43 (e : Evidence) :
    review check_e5b7f3e671d2_43 e = .missing ↔ gap check_e5b7f3e671d2_43 e :=
  gap_iff check_e5b7f3e671d2_43 e
example : tests check_e5b7f3e671d2_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十一条（节选）　大景区管理机构应当根据大景区规划，制定大景区内旅游发展、环境保护、基础设施建设等实施计划。
依明示要求办理
-/
def check_02bf2fd9aeaf_11 : Rule := ⟨"大景区管理机构", .instruction, "根据大景区规划", "制定大景区内旅游发展、环境保护、基础设施建设等实施计划"⟩
theorem rule_02bf2fd9aeaf_11 (e : Evidence) :
    review check_02bf2fd9aeaf_11 e = .missing ↔ gap check_02bf2fd9aeaf_11 e :=
  gap_iff check_02bf2fd9aeaf_11 e
example : tests check_02bf2fd9aeaf_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十八条（节选）　市、县（区）人民政府和有关部门应当按照大景区规划，加强大景区道路、通信、供水、排水、供电、供气等基础设施、应急等安全保障设施建设，
依明示要求办理
-/
def check_02bf2fd9aeaf_18 : Rule := ⟨"市、县（区）人民政府和有关部门", .instruction, "按照大景区规划", "加强大景区道路、通信、供水、排水、供电、供气等基础设施、应急等安全保障设施建设"⟩
theorem rule_02bf2fd9aeaf_18 (e : Evidence) :
    review check_02bf2fd9aeaf_18 e = .missing ↔ gap check_02bf2fd9aeaf_18 e :=
  gap_iff check_02bf2fd9aeaf_18 e
example : tests check_02bf2fd9aeaf_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第五条（节选）　高新区应当根据经济、社会发展和国家产业政策，确定发展高新技术的重点，
依明示要求办理
-/
def check_946244cafcce_5 : Rule := ⟨"高新区", .instruction, "根据经济、社会发展和国家产业政策", "确定发展高新技术的重点"⟩
theorem rule_946244cafcce_5 (e : Evidence) :
    review check_946244cafcce_5 e = .missing ↔ gap check_946244cafcce_5 e :=
  gap_iff check_946244cafcce_5 e
example : tests check_946244cafcce_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
