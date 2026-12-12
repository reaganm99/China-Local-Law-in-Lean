import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十四条（节选）　中小学校、校外配餐机构、校外托管机构从事营养健康管理的工作人员应当按照有关要求，定期接受培训，
依明示要求办理
-/
def check_04e56690c44c_24 : Rule := ⟨"中小学校、校外配餐机构、校外托管机构从事营养健康管理的工作人员", .instruction, "按照有关要求", "定期接受培训"⟩
theorem rule_04e56690c44c_24 (e : Evidence) :
    review check_04e56690c44c_24 e = .missing ↔ gap check_04e56690c44c_24 e :=
  gap_iff check_04e56690c44c_24 e
example : tests check_04e56690c44c_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十六条（节选）　中小学校、校外配餐机构、校外托管机构应当根据卫生健康部门发布的学生餐营养指南等标准，科学制定供餐食谱，
依明示要求办理
-/
def check_04e56690c44c_26 : Rule := ⟨"中小学校、校外配餐机构、校外托管机构", .instruction, "根据卫生健康部门发布的学生餐营养指南等标准", "科学制定供餐食谱"⟩
theorem rule_04e56690c44c_26 (e : Evidence) :
    review check_04e56690c44c_26 e = .missing ↔ gap check_04e56690c44c_26 e :=
  gap_iff check_04e56690c44c_26 e
example : tests check_04e56690c44c_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十三条（节选）　价格主管部门应当按照有关规定，建立供热成本监审制度。
依明示要求办理
-/
def check_5d7cb166ef77_23 : Rule := ⟨"价格主管部门", .instruction, "按照有关规定", "建立供热成本监审制度"⟩
theorem rule_5d7cb166ef77_23 (e : Evidence) :
    review check_5d7cb166ef77_23 e = .missing ↔ gap check_5d7cb166ef77_23 e :=
  gap_iff check_5d7cb166ef77_23 e
example : tests check_5d7cb166ef77_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十五条（节选）　价格主管部门应当根据供热成本监审情况，遵循合理补偿成本、促进节约利用、坚持公平负担原则，
根据实际情况办理
-/
def check_5d7cb166ef77_25 : Rule := ⟨"价格主管部门", .circumstance, "根据供热成本监审情况", "遵循合理补偿成本、促进节约利用、坚持公平负担原则"⟩
theorem rule_5d7cb166ef77_25 (e : Evidence) :
    review check_5d7cb166ef77_25 e = .missing ↔ gap check_5d7cb166ef77_25 e :=
  gap_iff check_5d7cb166ef77_25 e
example : tests check_5d7cb166ef77_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十二条（节选）　新建、改建、扩建文化、体育、科普场（馆）等大、中型公共建筑以及学校、医院、商业街区、住宅区、城市公园（广场）,应当按照规划设计和配建标准，配建、增建停车场。
依明示要求办理
-/
def check_7656ce213235_12 : Rule := ⟨"新建、改建、扩建文化、体育、科普场（馆）等大、中型公共建筑以及学校、医院、商业街区、住宅区、城市公园（广场）,", .instruction, "按照规划设计和配建标准", "配建、增建停车场"⟩
theorem rule_7656ce213235_12 (e : Evidence) :
    review check_7656ce213235_12 e = .missing ↔ gap check_7656ce213235_12 e :=
  gap_iff check_7656ce213235_12 e
example : tests check_7656ce213235_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十七条（节选）　有关部门、单位应当按照年度立法计划，做好地方性法规草案起草工作。
依明示要求办理
-/
def check_de3dc0281809_17 : Rule := ⟨"有关部门、单位", .instruction, "按照年度立法计划", "做好地方性法规草案起草工作"⟩
theorem rule_de3dc0281809_17 (e : Evidence) :
    review check_de3dc0281809_17 e = .missing ↔ gap check_de3dc0281809_17 e :=
  gap_iff check_de3dc0281809_17 e
example : tests check_de3dc0281809_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第九条（节选）　市、县（区）人民政府应当依据国民经济社会发展规划和城市总体规划，编制城区道路发展规划和年度建设计划。
依明示要求办理
-/
def check_ab4a4b09ee0a_9 : Rule := ⟨"市、县（区）人民政府", .instruction, "依据国民经济社会发展规划和城市总体规划", "编制城区道路发展规划和年度建设计划"⟩
theorem rule_ab4a4b09ee0a_9 (e : Evidence) :
    review check_ab4a4b09ee0a_9 e = .missing ↔ gap check_ab4a4b09ee0a_9 e :=
  gap_iff check_ab4a4b09ee0a_9 e
example : tests check_ab4a4b09ee0a_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十二条（节选）　城镇新区开发、旧城改造、道路新建和改扩建、住宅小区开发、商业区开发等，应当依照国家和省有关规定及城镇环境卫生专项规划，配套建设公共厕所、垃圾转运站、垃圾箱（桶）等环境卫生设施，
依明示要求办理
-/
def check_2db1b8a357d7_32 : Rule := ⟨"城镇新区开发、旧城改造、道路新建和改扩建、住宅小区开发、商业区开发等，", .instruction, "依照国家和省有关规定及城镇环境卫生专项规划", "配套建设公共厕所、垃圾转运站、垃圾箱（桶）等环境卫生设施"⟩
theorem rule_2db1b8a357d7_32 (e : Evidence) :
    review check_2db1b8a357d7_32 e = .missing ↔ gap check_2db1b8a357d7_32 e :=
  gap_iff check_2db1b8a357d7_32 e
example : tests check_2db1b8a357d7_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十三条（节选）　道路、广场、绿地、公园、旅游景点、机场、车站、码头、集贸市场等人流集散场所的管理单位，应当按照环境卫生设施设置标准，配套建设公共厕所、垃圾箱（桶）等垃圾分类收集设施，
依明示要求办理
-/
def check_2db1b8a357d7_33 : Rule := ⟨"道路、广场、绿地、公园、旅游景点、机场、车站、码头、集贸市场等人流集散场所的管理单位，", .instruction, "按照环境卫生设施设置标准", "配套建设公共厕所、垃圾箱（桶）等垃圾分类收集设施"⟩
theorem rule_2db1b8a357d7_33 (e : Evidence) :
    review check_2db1b8a357d7_33 e = .missing ↔ gap check_2db1b8a357d7_33 e :=
  gap_iff check_2db1b8a357d7_33 e
example : tests check_2db1b8a357d7_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第六条（节选）　国家机关、企事业单位、社会组织是规范、引导文明行为促进工作的责任主体，应当结合自身实际，加强文明建设，
结合特定情况办理
-/
def check_381d90849260_6 : Rule := ⟨"国家机关、企事业单位、社会组织是规范、引导文明行为促进工作的责任主体，", .consider, "结合自身实际", "加强文明建设"⟩
theorem rule_381d90849260_6 (e : Evidence) :
    review check_381d90849260_6 e = .missing ↔ gap check_381d90849260_6 e :=
  gap_iff check_381d90849260_6 e
example : tests check_381d90849260_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十八条（节选）　市、县（区）人民政府应当根据海岸带生态保护与利用专项规划，统筹海岸带内海域和陆域开发利用，
依明示要求办理
-/
def check_f21cdff5701b_28 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据海岸带生态保护与利用专项规划", "统筹海岸带内海域和陆域开发利用"⟩
theorem rule_f21cdff5701b_28 (e : Evidence) :
    review check_f21cdff5701b_28 e = .missing ↔ gap check_f21cdff5701b_28 e :=
  gap_iff check_f21cdff5701b_28 e
example : tests check_f21cdff5701b_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第五条（节选）　公安、民政、财政、住房城乡建设、大数据、城市管理等参与部门和单位应当按照各自职责，做好社会治理网格化服务管理相关工作，
依明示要求办理
-/
def check_bdce0a67b747_5 : Rule := ⟨"公安、民政、财政、住房城乡建设、大数据、城市管理等参与部门和单位", .instruction, "按照各自职责", "做好社会治理网格化服务管理相关工作"⟩
theorem rule_bdce0a67b747_5 (e : Evidence) :
    review check_bdce0a67b747_5 e = .missing ↔ gap check_bdce0a67b747_5 e :=
  gap_iff check_bdce0a67b747_5 e
example : tests check_bdce0a67b747_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
