import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十条（节选）　自贸试验区应当按照国家规定，落实外商投资信息报告制度，
依明示要求办理
-/
def check_4568229a5cfb_20 : Rule := ⟨"自贸试验区", .instruction, "按照国家规定", "落实外商投资信息报告制度"⟩
theorem rule_4568229a5cfb_20 (e : Evidence) :
    review check_4568229a5cfb_20 e = .missing ↔ gap check_4568229a5cfb_20 e :=
  gap_iff check_4568229a5cfb_20 e
example : tests check_4568229a5cfb_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、林业以及黄河河务等部门应当按照各自职责，做好东平湖生态保护和高质量发展的相关工作。
依明示要求办理
-/
def check_600ca6f4045e_5 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、林业以及黄河河务等部门", .instruction, "按照各自职责", "做好东平湖生态保护和高质量发展的相关工作"⟩
theorem rule_600ca6f4045e_5 (e : Evidence) :
    review check_600ca6f4045e_5 e = .missing ↔ gap check_600ca6f4045e_5 e :=
  gap_iff check_600ca6f4045e_5 e
example : tests check_600ca6f4045e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第二十一条（节选）　泰安市人民政府和东平县人民政府应当按照国家和省有关规定，组织实施东平湖生态保护和高质量发展规划范围内的湿地、矿山、森林等重大生态环境修复工程，
依明示要求办理
-/
def check_600ca6f4045e_21 : Rule := ⟨"泰安市人民政府和东平县人民政府", .instruction, "按照国家和省有关规定", "组织实施东平湖生态保护和高质量发展规划范围内的湿地、矿山、森林等重大生态环境修复工程"⟩
theorem rule_600ca6f4045e_21 (e : Evidence) :
    review check_600ca6f4045e_21 e = .missing ↔ gap check_600ca6f4045e_21 e :=
  gap_iff check_600ca6f4045e_21 e
example : tests check_600ca6f4045e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五条（节选）　发展改革、教育、科学技术、财政、人力资源社会保障、自然资源、生态环境、商务、市场监督管理、地方金融监督管理、行政审批服务等部门以及税务、金融监督管理等单位应当按照各自职责，做好促进中小企业发展的相关工作。
依明示要求办理
-/
def check_6e5a65df1ffb_5 : Rule := ⟨"发展改革、教育、科学技术、财政、人力资源社会保障、自然资源、生态环境、商务、市场监督管理、地方金融监督管理、行政审批服务等部门以及税务、金融监督管理等单位", .instruction, "按照各自职责", "做好促进中小企业发展的相关工作"⟩
theorem rule_6e5a65df1ffb_5 (e : Evidence) :
    review check_6e5a65df1ffb_5 e = .missing ↔ gap check_6e5a65df1ffb_5 e :=
  gap_iff check_6e5a65df1ffb_5 e
example : tests check_6e5a65df1ffb_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第二十九条（节选）　税务、发展改革、财政等部门应当按照各自职责，及时公布有关促进中小企业发展的税费优惠政策，
依明示要求办理
-/
def check_6e5a65df1ffb_29 : Rule := ⟨"税务、发展改革、财政等部门", .instruction, "按照各自职责", "及时公布有关促进中小企业发展的税费优惠政策"⟩
theorem rule_6e5a65df1ffb_29 (e : Evidence) :
    review check_6e5a65df1ffb_29 e = .missing ↔ gap check_6e5a65df1ffb_29 e :=
  gap_iff check_6e5a65df1ffb_29 e
example : tests check_6e5a65df1ffb_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第七条（节选）　县（市、区）人民政府及其工作部门应当按照综合行政执法改革的要求，建立行政执法协调机制，
依明示要求办理
-/
def check_4b1bbe0b176b_7 : Rule := ⟨"县（市、区）人民政府及其工作部门", .instruction, "按照综合行政执法改革的要求", "建立行政执法协调机制"⟩
theorem rule_4b1bbe0b176b_7 (e : Evidence) :
    review check_4b1bbe0b176b_7 e = .missing ↔ gap check_4b1bbe0b176b_7 e :=
  gap_iff check_4b1bbe0b176b_7 e
example : tests check_4b1bbe0b176b_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十九条（节选）　常务委员会通过的法规、决议、决定、人事任免事项等，应当依照有关法律法规的规定，及时予以公布。
依明示要求办理
-/
def check_0328901fc30f_39 : Rule := ⟨"常务委员会通过的法规、决议、决定、人事任免事项等，", .instruction, "依照有关法律法规的规定", "及时予以公布"⟩
theorem rule_0328901fc30f_39 (e : Evidence) :
    review check_0328901fc30f_39 e = .missing ↔ gap check_0328901fc30f_39 e :=
  gap_iff check_0328901fc30f_39 e
example : tests check_0328901fc30f_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第八条（节选）　国家出资企业应当按照决策、执行和监督分离的原则，建立和完善法人治理结构，
依明示要求办理
-/
def check_d4ffc7ba2a70_8 : Rule := ⟨"国家出资企业", .instruction, "按照决策、执行和监督分离的原则", "建立和完善法人治理结构"⟩
theorem rule_d4ffc7ba2a70_8 (e : Evidence) :
    review check_d4ffc7ba2a70_8 e = .missing ↔ gap check_d4ffc7ba2a70_8 e :=
  gap_iff check_d4ffc7ba2a70_8 e
example : tests check_d4ffc7ba2a70_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十九条（节选）　对已具备供热条件的住宅小区，县级以上人民政府应当根据实际情况，组织供热主管、发展改革等部门和供热企业主动服务，
根据实际情况办理
-/
def check_a01acc47c94e_19 : Rule := ⟨"对已具备供热条件的住宅小区，县级以上人民政府", .circumstance, "根据实际情况", "组织供热主管、发展改革等部门和供热企业主动服务"⟩
theorem rule_a01acc47c94e_19 (e : Evidence) :
    review check_a01acc47c94e_19 e = .missing ↔ gap check_a01acc47c94e_19 e :=
  gap_iff check_a01acc47c94e_19 e
example : tests check_a01acc47c94e_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第二十四条（节选）　科技、教育、文化、医疗卫生、广播电视、社会保障、金融保险和公用事业等社会公共服务单位，应当根据本行业实际，扩大信息技术应用领域，
根据实际情况办理
-/
def check_e32593167a61_24 : Rule := ⟨"科技、教育、文化、医疗卫生、广播电视、社会保障、金融保险和公用事业等社会公共服务单位，", .circumstance, "根据本行业实际", "扩大信息技术应用领域"⟩
theorem rule_e32593167a61_24 (e : Evidence) :
    review check_e32593167a61_24 e = .missing ↔ gap check_e32593167a61_24 e :=
  gap_iff check_e32593167a61_24 e
example : tests check_e32593167a61_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第九条（节选）　县级以上人民政府公安机关应当根据工作需要，提出警务辅助人员用人额度，
根据实际情况办理
-/
def check_0ee12b4ac75d_9 : Rule := ⟨"县级以上人民政府公安机关", .circumstance, "根据工作需要", "提出警务辅助人员用人额度"⟩
theorem rule_0ee12b4ac75d_9 (e : Evidence) :
    review check_0ee12b4ac75d_9 e = .missing ↔ gap check_0ee12b4ac75d_9 e :=
  gap_iff check_0ee12b4ac75d_9 e
example : tests check_0ee12b4ac75d_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二十八条（节选）　乡镇、村集体经济组织应当根据自愿原则，组织本地农业机械所有者，
依明示要求办理
-/
def check_cac238dd912a_28 : Rule := ⟨"乡镇、村集体经济组织", .instruction, "根据自愿原则", "组织本地农业机械所有者"⟩
theorem rule_cac238dd912a_28 (e : Evidence) :
    review check_cac238dd912a_28 e = .missing ↔ gap check_cac238dd912a_28 e :=
  gap_iff check_cac238dd912a_28 e
example : tests check_cac238dd912a_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十一条（节选）　农村公路建设项目应当按照国家和省有关档案管理的规定，及时收集、整理、保存工程资料，
依明示要求办理
-/
def check_c8ff79c0c7bf_21 : Rule := ⟨"农村公路建设项目", .instruction, "按照国家和省有关档案管理的规定", "及时收集、整理、保存工程资料"⟩
theorem rule_c8ff79c0c7bf_21 (e : Evidence) :
    review check_c8ff79c0c7bf_21 e = .missing ↔ gap check_c8ff79c0c7bf_21 e :=
  gap_iff check_c8ff79c0c7bf_21 e
example : tests check_c8ff79c0c7bf_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十五条（节选）　农民专业合作社应当根据会计业务需要，设置财务机构，
根据实际情况办理
-/
def check_902dd3cdc014_25 : Rule := ⟨"农民专业合作社", .circumstance, "根据会计业务需要", "设置财务机构"⟩
theorem rule_902dd3cdc014_25 (e : Evidence) :
    review check_902dd3cdc014_25 e = .missing ↔ gap check_902dd3cdc014_25 e :=
  gap_iff check_902dd3cdc014_25 e
example : tests check_902dd3cdc014_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十二条（节选）　国有林场应当根据林业发展长远规划和本场的实际情况，定期编制森林经营方案，
根据实际情况办理
-/
def check_da28f18c756f_12 : Rule := ⟨"国有林场", .circumstance, "根据林业发展长远规划和本场的实际情况", "定期编制森林经营方案"⟩
theorem rule_da28f18c756f_12 (e : Evidence) :
    review check_da28f18c756f_12 e = .missing ↔ gap check_da28f18c756f_12 e :=
  gap_iff check_da28f18c756f_12 e
example : tests check_da28f18c756f_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十六条（节选）　国有林场应当根据国家有关森林防火的规定，加强森林防火设施建设，
依明示要求办理
-/
def check_da28f18c756f_16 : Rule := ⟨"国有林场", .instruction, "根据国家有关森林防火的规定", "加强森林防火设施建设"⟩
theorem rule_da28f18c756f_16 (e : Evidence) :
    review check_da28f18c756f_16 e = .missing ↔ gap check_da28f18c756f_16 e :=
  gap_iff check_da28f18c756f_16 e
example : tests check_da28f18c756f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十三条（节选）　尾矿库运营、管理单位应当按照规定，加强尾矿库的安全管理，
依明示要求办理
-/
def check_3bab600ae07f_23 : Rule := ⟨"尾矿库运营、管理单位", .instruction, "按照规定", "加强尾矿库的安全管理"⟩
theorem rule_3bab600ae07f_23 (e : Evidence) :
    review check_3bab600ae07f_23 e = .missing ↔ gap check_3bab600ae07f_23 e :=
  gap_iff check_3bab600ae07f_23 e
example : tests check_3bab600ae07f_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十五条（节选）　住房城乡建设、生态环境、城市管理等部门应当依据各自职责，加强对污水处理厂（站）污泥处理处置设施建设、运营和污泥转运的监督管理，
依明示要求办理
-/
def check_3bab600ae07f_25 : Rule := ⟨"住房城乡建设、生态环境、城市管理等部门", .instruction, "依据各自职责", "加强对污水处理厂（站）污泥处理处置设施建设、运营和污泥转运的监督管理"⟩
theorem rule_3bab600ae07f_25 (e : Evidence) :
    review check_3bab600ae07f_25 e = .missing ↔ gap check_3bab600ae07f_25 e :=
  gap_iff check_3bab600ae07f_25 e
example : tests check_3bab600ae07f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十六条（节选）　对安全利用类和严格管控类农用地地块，土壤污染责任人应当按照国家和省有关规定以及土壤污染风险评估报告的要求，采取相应的风险管控措施，
依明示要求办理
-/
def check_3bab600ae07f_46 : Rule := ⟨"对安全利用类和严格管控类农用地地块，土壤污染责任人", .instruction, "按照国家和省有关规定以及土壤污染风险评估报告的要求", "采取相应的风险管控措施"⟩
theorem rule_3bab600ae07f_46 (e : Evidence) :
    review check_3bab600ae07f_46 e = .missing ↔ gap check_3bab600ae07f_46 e :=
  gap_iff check_3bab600ae07f_46 e
example : tests check_3bab600ae07f_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十五条（节选）　对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人应当按照国家和省有关规定以及土壤污染风险评估报告的要求，制定风险管控方案，
依明示要求办理
-/
def check_3bab600ae07f_55 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人", .instruction, "按照国家和省有关规定以及土壤污染风险评估报告的要求", "制定风险管控方案"⟩
theorem rule_3bab600ae07f_55 (e : Evidence) :
    review check_3bab600ae07f_55 e = .missing ↔ gap check_3bab600ae07f_55 e :=
  gap_iff check_3bab600ae07f_55 e
example : tests check_3bab600ae07f_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十一条（节选）　设区的市、县(市、区)人民政府史志工作机构应当根据全省地方史志工作规划，制定本行政区域的志书编纂方案，
依明示要求办理
-/
def check_c0ce3d3cc229_11 : Rule := ⟨"设区的市、县(市、区)人民政府史志工作机构", .instruction, "根据全省地方史志工作规划", "制定本行政区域的志书编纂方案"⟩
theorem rule_c0ce3d3cc229_11 (e : Evidence) :
    review check_c0ce3d3cc229_11 e = .missing ↔ gap check_c0ce3d3cc229_11 e :=
  gap_iff check_c0ce3d3cc229_11 e
example : tests check_c0ce3d3cc229_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十条（节选）　城市、县、镇人民政府应当依据城市、县城、镇总体规划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_7633544400d9_30 : Rule := ⟨"城市、县、镇人民政府", .instruction, "依据城市、县城、镇总体规划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_7633544400d9_30 (e : Evidence) :
    review check_7633544400d9_30 e = .missing ↔ gap check_7633544400d9_30 e :=
  gap_iff check_7633544400d9_30 e
example : tests check_7633544400d9_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十三条（节选）　以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县城乡规划主管部门应当依据控制性详细规划，提出出让地块的规划条件，
依明示要求办理
-/
def check_7633544400d9_43 : Rule := ⟨"以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县城乡规划主管部门", .instruction, "依据控制性详细规划", "提出出让地块的规划条件"⟩
theorem rule_7633544400d9_43 (e : Evidence) :
    review check_7633544400d9_43 e = .missing ↔ gap check_7633544400d9_43 e :=
  gap_iff check_7633544400d9_43 e
example : tests check_7633544400d9_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十一条（节选）　城市、县的城区城镇开发边界内的单位应当按照城市人民政府的规定，负责责任区范围内的市容环境卫生工作，
依明示要求办理
-/
def check_64e2ab4459f9_31 : Rule := ⟨"城市、县的城区城镇开发边界内的单位", .instruction, "按照城市人民政府的规定", "负责责任区范围内的市容环境卫生工作"⟩
theorem rule_64e2ab4459f9_31 (e : Evidence) :
    review check_64e2ab4459f9_31 e = .missing ↔ gap check_64e2ab4459f9_31 e :=
  gap_iff check_64e2ab4459f9_31 e
example : tests check_64e2ab4459f9_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第四条（节选）　房地产开发经营应当按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设。
依明示要求办理
-/
def check_3bf4cc48da8f_4 : Rule := ⟨"房地产开发经营", .instruction, "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_3bf4cc48da8f_4 (e : Evidence) :
    review check_3bf4cc48da8f_4 e = .missing ↔ gap check_3bf4cc48da8f_4 e :=
  gap_iff check_3bf4cc48da8f_4 e
example : tests check_3bf4cc48da8f_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五条（节选）　各级人民政府和有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织，应当按照各自职责建立健全重大决策风险评估、矛盾纠纷排查调解处理等制度，推进纠纷多元化解机制建设，
依明示要求办理
-/
def check_9c7edd3960be_5 : Rule := ⟨"各级人民政府和有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织，", .instruction, "按照各自职责建立健全重大决策风险评估、矛盾纠纷排查调解处理等制度", "推进纠纷多元化解机制建设"⟩
theorem rule_9c7edd3960be_5 (e : Evidence) :
    review check_9c7edd3960be_5 e = .missing ↔ gap check_9c7edd3960be_5 e :=
  gap_iff check_9c7edd3960be_5 e
example : tests check_9c7edd3960be_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十二条（节选）　县级以上人民政府民政、卫生健康、医疗保障等有关部门以及妇女联合会、残疾人联合会、红十字会等组织应当根据各自职责，加强对贫困妇女、老年妇女、残疾妇女等困难妇女的权益保障，
依明示要求办理
-/
def check_4a21d4f72ac0_42 : Rule := ⟨"县级以上人民政府民政、卫生健康、医疗保障等有关部门以及妇女联合会、残疾人联合会、红十字会等组织", .instruction, "根据各自职责", "加强对贫困妇女、老年妇女、残疾妇女等困难妇女的权益保障"⟩
theorem rule_4a21d4f72ac0_42 (e : Evidence) :
    review check_4a21d4f72ac0_42 e = .missing ↔ gap check_4a21d4f72ac0_42 e :=
  gap_iff check_4a21d4f72ac0_42 e
example : tests check_4a21d4f72ac0_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第十八条（节选）　县级以上人民政府农业农村、林业等主管部门以及乡镇人民政府、有关街道办事处应当根据需要，公布流转供求信息，
根据实际情况办理
-/
def check_8d42223c7d3d_18 : Rule := ⟨"县级以上人民政府农业农村、林业等主管部门以及乡镇人民政府、有关街道办事处", .circumstance, "根据需要", "公布流转供求信息"⟩
theorem rule_8d42223c7d3d_18 (e : Evidence) :
    review check_8d42223c7d3d_18 e = .missing ↔ gap check_8d42223c7d3d_18 e :=
  gap_iff check_8d42223c7d3d_18 e
example : tests check_8d42223c7d3d_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十条（节选）　县级以上人民政府野生动物保护主管部门和市场监督管理部门，应当按照职责分工，加强对野生动物及其制品交易活动的监督管理。
依明示要求办理
-/
def check_4f44749c8740_20 : Rule := ⟨"县级以上人民政府野生动物保护主管部门和市场监督管理部门，", .instruction, "按照职责分工", "加强对野生动物及其制品交易活动的监督管理"⟩
theorem rule_4f44749c8740_20 (e : Evidence) :
    review check_4f44749c8740_20 e = .missing ↔ gap check_4f44749c8740_20 e :=
  gap_iff check_4f44749c8740_20 e
example : tests check_4f44749c8740_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十六条（节选）　设区的市、县（市）人民政府有关部门组织编制城市、县城抗震防灾规划，应当依据国家地震动参数区划图以及地震重点监视防御区判定结果，加强重点区域的抗震设防。
根据实际情况办理
-/
def check_6d8e39b17234_16 : Rule := ⟨"设区的市、县（市）人民政府有关部门组织编制城市、县城抗震防灾规划，", .circumstance, "依据国家地震动参数区划图以及地震重点监视防御区判定结果", "加强重点区域的抗震设防"⟩
theorem rule_6d8e39b17234_16 (e : Evidence) :
    review check_6d8e39b17234_16 e = .missing ↔ gap check_6d8e39b17234_16 e :=
  gap_iff check_6d8e39b17234_16 e
example : tests check_6d8e39b17234_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第六条（节选）　依法成立的快递行业组织应当依照法律、法规以及章程规定，制定快递行业规范公约，
依明示要求办理
-/
def check_95a1acd2776b_6 : Rule := ⟨"依法成立的快递行业组织", .instruction, "依照法律、法规以及章程规定", "制定快递行业规范公约"⟩
theorem rule_95a1acd2776b_6 (e : Evidence) :
    review check_95a1acd2776b_6 e = .missing ↔ gap check_95a1acd2776b_6 e :=
  gap_iff check_95a1acd2776b_6 e
example : tests check_95a1acd2776b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十三条（节选）　省人民政府发展改革、科学技术、工业和信息化、数据管理等部门和省通信管理部门，应当按照绿色低碳、集约高效的原则，统筹推进通用数据中心、智能计算中心、超算中心等算力基础设施建设，
依明示要求办理
-/
def check_81e5af9cff7a_13 : Rule := ⟨"省人民政府发展改革、科学技术、工业和信息化、数据管理等部门和省通信管理部门，", .instruction, "按照绿色低碳、集约高效的原则", "统筹推进通用数据中心、智能计算中心、超算中心等算力基础设施建设"⟩
theorem rule_81e5af9cff7a_13 (e : Evidence) :
    review check_81e5af9cff7a_13 e = .missing ↔ gap check_81e5af9cff7a_13 e :=
  gap_iff check_81e5af9cff7a_13 e
example : tests check_81e5af9cff7a_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十七条（节选）　县级以上人民政府文物行政部门应当根据文物保护需要，组织编制本行政区域内不可移动文物的保护规划，
根据实际情况办理
-/
def check_bf4fbe9dcf81_17 : Rule := ⟨"县级以上人民政府文物行政部门", .circumstance, "根据文物保护需要", "组织编制本行政区域内不可移动文物的保护规划"⟩
theorem rule_bf4fbe9dcf81_17 (e : Evidence) :
    review check_bf4fbe9dcf81_17 e = .missing ↔ gap check_bf4fbe9dcf81_17 e :=
  gap_iff check_bf4fbe9dcf81_17 e
example : tests check_bf4fbe9dcf81_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十三条（节选）　省人民政府科技、教育等部门应当按照国家和省有关科研、教育体制改革与机制创新的要求，加快科研机构分类改革，
依明示要求办理
-/
def check_1de61ddd5cf9_13 : Rule := ⟨"省人民政府科技、教育等部门", .instruction, "按照国家和省有关科研、教育体制改革与机制创新的要求", "加快科研机构分类改革"⟩
theorem rule_1de61ddd5cf9_13 (e : Evidence) :
    review check_1de61ddd5cf9_13 e = .missing ↔ gap check_1de61ddd5cf9_13 e :=
  gap_iff check_1de61ddd5cf9_13 e
example : tests check_1de61ddd5cf9_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十九条（节选）　县级以上人民政府司法行政等部门、人民法院、人民检察院等应当按照各自职责，完善多元化解纠纷机制，
依明示要求办理
-/
def check_1de61ddd5cf9_19 : Rule := ⟨"县级以上人民政府司法行政等部门、人民法院、人民检察院等", .instruction, "按照各自职责", "完善多元化解纠纷机制"⟩
theorem rule_1de61ddd5cf9_19 (e : Evidence) :
    review check_1de61ddd5cf9_19 e = .missing ↔ gap check_1de61ddd5cf9_19 e :=
  gap_iff check_1de61ddd5cf9_19 e
example : tests check_1de61ddd5cf9_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第二十条（节选）　县级以上人民政府工业和信息化、公安、住房城乡建设、交通运输、应急管理、矿山安全监察等负有安全生产监督管理职责的部门、机构应当按照各自监督管理职责，加强本行业、本领域的安全生产监督管理工作，
依明示要求办理
-/
def check_3fb46c567450_20 : Rule := ⟨"县级以上人民政府工业和信息化、公安、住房城乡建设、交通运输、应急管理、矿山安全监察等负有安全生产监督管理职责的部门、机构", .instruction, "按照各自监督管理职责", "加强本行业、本领域的安全生产监督管理工作"⟩
theorem rule_3fb46c567450_20 (e : Evidence) :
    review check_3fb46c567450_20 e = .missing ↔ gap check_3fb46c567450_20 e :=
  gap_iff check_3fb46c567450_20 e
example : tests check_3fb46c567450_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第二十二条（节选）　县级以上人民政府发展改革、教育、公安、民政、卫生健康、市场监督管理等部门和妇女联合会应当按照各自职责，完善儿童、老年人意外伤害预防和综合干预机制，
依明示要求办理
-/
def check_3fb46c567450_22 : Rule := ⟨"县级以上人民政府发展改革、教育、公安、民政、卫生健康、市场监督管理等部门和妇女联合会", .instruction, "按照各自职责", "完善儿童、老年人意外伤害预防和综合干预机制"⟩
theorem rule_3fb46c567450_22 (e : Evidence) :
    review check_3fb46c567450_22 e = .missing ↔ gap check_3fb46c567450_22 e :=
  gap_iff check_3fb46c567450_22 e
example : tests check_3fb46c567450_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第三十六条（节选）　县级以上人民政府应当按照国家和省有关规定，确定本地残疾儿童、孤独症儿童康复救助基本服务项目和内容，
依明示要求办理
-/
def check_3fb46c567450_36 : Rule := ⟨"县级以上人民政府", .instruction, "按照国家和省有关规定", "确定本地残疾儿童、孤独症儿童康复救助基本服务项目和内容"⟩
theorem rule_3fb46c567450_36 (e : Evidence) :
    review check_3fb46c567450_36 e = .missing ↔ gap check_3fb46c567450_36 e :=
  gap_iff check_3fb46c567450_36 e
example : tests check_3fb46c567450_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十八条（节选）　县级以上人民政府应当按照国家和省有关规定，制定并组织实施既有建筑节能改造规划和年度改造计划，
依明示要求办理
-/
def check_0962f592862f_28 : Rule := ⟨"县级以上人民政府", .instruction, "按照国家和省有关规定", "制定并组织实施既有建筑节能改造规划和年度改造计划"⟩
theorem rule_0962f592862f_28 (e : Evidence) :
    review check_0962f592862f_28 e = .missing ↔ gap check_0962f592862f_28 e :=
  gap_iff check_0962f592862f_28 e
example : tests check_0962f592862f_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第七条（节选）　工商业联合会应当依照法律、法规和章程规定，发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，
依明示要求办理
-/
def check_84990a8038d7_7 : Rule := ⟨"工商业联合会", .instruction, "依照法律、法规和章程规定", "发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用"⟩
theorem rule_84990a8038d7_7 (e : Evidence) :
    review check_84990a8038d7_7 e = .missing ↔ gap check_84990a8038d7_7 e :=
  gap_iff check_84990a8038d7_7 e
example : tests check_84990a8038d7_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十七条（节选）　大风、龙卷风多发区域的县级以上人民政府应当根据防风需要，建设和完善紧急避难场所、避风港、避风锚地、避风带等设施，
根据实际情况办理
-/
def check_be091daf549b_27 : Rule := ⟨"大风、龙卷风多发区域的县级以上人民政府", .circumstance, "根据防风需要", "建设和完善紧急避难场所、避风港、避风锚地、避风带等设施"⟩
theorem rule_be091daf549b_27 (e : Evidence) :
    review check_be091daf549b_27 e = .missing ↔ gap check_be091daf549b_27 e :=
  gap_iff check_be091daf549b_27 e
example : tests check_be091daf549b_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十一条（节选）　县级以上人民政府工业和信息化、市场监督管理、公安、交通运输、商务等部门应当按照职责分工，依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查；
依明示要求办理
-/
def check_766ff4c17d8e_11 : Rule := ⟨"县级以上人民政府工业和信息化、市场监督管理、公安、交通运输、商务等部门", .instruction, "按照职责分工", "依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查"⟩
theorem rule_766ff4c17d8e_11 (e : Evidence) :
    review check_766ff4c17d8e_11 e = .missing ↔ gap check_766ff4c17d8e_11 e :=
  gap_iff check_766ff4c17d8e_11 e
example : tests check_766ff4c17d8e_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十条（节选）　自然资源、教育、工业和信息化、公安、民政、商务、交通运输、文化和旅游、市场监管、新闻出版、广播电视、大数据、网信、保密、通信、海关等部门和单位，应当按照各自职责，加强对地图编制、出版、展示、登载、生产、销售、进口、出口和互联网地图服务等活动的监督管理，
依明示要求办理
-/
def check_c01ec17fe3ce_40 : Rule := ⟨"自然资源、教育、工业和信息化、公安、民政、商务、交通运输、文化和旅游、市场监管、新闻出版、广播电视、大数据、网信、保密、通信、海关等部门和单位，", .instruction, "按照各自职责", "加强对地图编制、出版、展示、登载、生产、销售、进口、出口和互联网地图服务等活动的监督管理"⟩
theorem rule_c01ec17fe3ce_40 (e : Evidence) :
    review check_c01ec17fe3ce_40 e = .missing ↔ gap check_c01ec17fe3ce_40 e :=
  gap_iff check_c01ec17fe3ce_40 e
example : tests check_c01ec17fe3ce_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第四条（节选）　省人民政府发展改革、渔业渔政等主管部门应当根据全省国民经济和社会发展规划、国土空间规划，编制全省海上牧场发展规划，
依明示要求办理
-/
def check_76ff1c197754_4 : Rule := ⟨"省人民政府发展改革、渔业渔政等主管部门", .instruction, "根据全省国民经济和社会发展规划、国土空间规划", "编制全省海上牧场发展规划"⟩
theorem rule_76ff1c197754_4 (e : Evidence) :
    review check_76ff1c197754_4 e = .missing ↔ gap check_76ff1c197754_4 e :=
  gap_iff check_76ff1c197754_4 e
example : tests check_76ff1c197754_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十七条（节选）　相关县级以上人民政府渔业渔政、生态环境、自然资源等主管部门应当按照职责分工，加强海上牧场渔业资源调查和海域环境监测，
依明示要求办理
-/
def check_76ff1c197754_17 : Rule := ⟨"相关县级以上人民政府渔业渔政、生态环境、自然资源等主管部门", .instruction, "按照职责分工", "加强海上牧场渔业资源调查和海域环境监测"⟩
theorem rule_76ff1c197754_17 (e : Evidence) :
    review check_76ff1c197754_17 e = .missing ↔ gap check_76ff1c197754_17 e :=
  gap_iff check_76ff1c197754_17 e
example : tests check_76ff1c197754_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第三十三条（节选）　在湿地范围内开展生态旅游的，其所在地县级以上人民政府文化和旅游、林业、住房城乡建设、水行政等有关部门，应当根据湿地资源承载能力和湿地资源监测结果，合理确定景区内游客最大承载量并予以公布。
根据实际情况办理
-/
def check_e416b85a7b66_33 : Rule := ⟨"在湿地范围内开展生态旅游的，其所在地县级以上人民政府文化和旅游、林业、住房城乡建设、水行政等有关部门，", .circumstance, "根据湿地资源承载能力和湿地资源监测结果", "合理确定景区内游客最大承载量并予以公布"⟩
theorem rule_e416b85a7b66_33 (e : Evidence) :
    review check_e416b85a7b66_33 e = .missing ↔ gap check_e416b85a7b66_33 e :=
  gap_iff check_e416b85a7b66_33 e
example : tests check_e416b85a7b66_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十一条（节选）　爱国卫生活动月期间，应当结合当地实际，解决群众普遍关心的社会卫生问题。
结合特定情况办理
-/
def check_ed99be269c28_11 : Rule := ⟨"爱国卫生活动月期间，", .consider, "结合当地实际", "解决群众普遍关心的社会卫生问题"⟩
theorem rule_ed99be269c28_11 (e : Evidence) :
    review check_ed99be269c28_11 e = .missing ↔ gap check_ed99be269c28_11 e :=
  gap_iff check_ed99be269c28_11 e
example : tests check_ed99be269c28_11 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十六条（节选）　学前教育机构应当根据特殊需要儿童身心发展规律和个别化教育需求，合理安排保育教育和针对性康复训练，
根据实际情况办理
-/
def check_8055cd1bac91_16 : Rule := ⟨"学前教育机构", .circumstance, "根据特殊需要儿童身心发展规律和个别化教育需求", "合理安排保育教育和针对性康复训练"⟩
theorem rule_8055cd1bac91_16 (e : Evidence) :
    review check_8055cd1bac91_16 e = .missing ↔ gap check_8055cd1bac91_16 e :=
  gap_iff check_8055cd1bac91_16 e
example : tests check_8055cd1bac91_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十五条（节选）　农业农村、商务、市场监督管理等部门应当按照职责，加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，
依明示要求办理
-/
def check_199caf521fb5_15 : Rule := ⟨"农业农村、商务、市场监督管理等部门", .instruction, "按照职责", "加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理"⟩
theorem rule_199caf521fb5_15 (e : Evidence) :
    review check_199caf521fb5_15 e = .missing ↔ gap check_199caf521fb5_15 e :=
  gap_iff check_199caf521fb5_15 e
example : tests check_199caf521fb5_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十三条（节选）　产业园区所在地县级以上人民政府应当根据当地产业发展需求，推动知识产权快速审查服务能力建设，
根据实际情况办理
-/
def check_b7e696fad17c_43 : Rule := ⟨"产业园区所在地县级以上人民政府", .circumstance, "根据当地产业发展需求", "推动知识产权快速审查服务能力建设"⟩
theorem rule_b7e696fad17c_43 (e : Evidence) :
    review check_b7e696fad17c_43 e = .missing ↔ gap check_b7e696fad17c_43 e :=
  gap_iff check_b7e696fad17c_43 e
example : tests check_b7e696fad17c_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第十四条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体应当结合各自工作对象的特点，组织开展社会科学普及活动。
结合特定情况办理
-/
def check_43925676c8d7_14 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体", .consider, "结合各自工作对象的特点", "组织开展社会科学普及活动"⟩
theorem rule_43925676c8d7_14 (e : Evidence) :
    review check_43925676c8d7_14 e = .missing ↔ gap check_43925676c8d7_14 e :=
  gap_iff check_43925676c8d7_14 e
example : tests check_43925676c8d7_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十五条（节选）　社会科学普及志愿者组织及其志愿者应当按照社会科学普及规划，开展社会科学普及活动。
依明示要求办理
-/
def check_43925676c8d7_25 : Rule := ⟨"社会科学普及志愿者组织及其志愿者", .instruction, "按照社会科学普及规划", "开展社会科学普及活动"⟩
theorem rule_43925676c8d7_25 (e : Evidence) :
    review check_43925676c8d7_25 e = .missing ↔ gap check_43925676c8d7_25 e :=
  gap_iff check_43925676c8d7_25 e
example : tests check_43925676c8d7_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三十四条（节选）　县级以上人民政府应当按照国家有关规定，规范建设社区矫正工作场所，
依明示要求办理
-/
def check_510e976a94a3_34 : Rule := ⟨"县级以上人民政府", .instruction, "按照国家有关规定", "规范建设社区矫正工作场所"⟩
theorem rule_510e976a94a3_34 (e : Evidence) :
    review check_510e976a94a3_34 e = .missing ↔ gap check_510e976a94a3_34 e :=
  gap_iff check_510e976a94a3_34 e
example : tests check_510e976a94a3_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三十条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校应当结合本单位实际，制定实施科学技术人才发展计划。
结合特定情况办理
-/
def check_4b91f803c4ce_30 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校", .consider, "结合本单位实际", "制定实施科学技术人才发展计划"⟩
theorem rule_4b91f803c4ce_30 (e : Evidence) :
    review check_4b91f803c4ce_30 e = .missing ↔ gap check_4b91f803c4ce_30 e :=
  gap_iff check_4b91f803c4ce_30 e
example : tests check_4b91f803c4ce_30 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第十五条（节选）　县级以上人民政府应当按照突发事件应急保障体系建设规划要求，建设应急指挥中心，
依明示要求办理
-/
def check_b3e14f148fa0_15 : Rule := ⟨"县级以上人民政府", .instruction, "按照突发事件应急保障体系建设规划要求", "建设应急指挥中心"⟩
theorem rule_b3e14f148fa0_15 (e : Evidence) :
    review check_b3e14f148fa0_15 e = .missing ↔ gap check_b3e14f148fa0_15 e :=
  gap_iff check_b3e14f148fa0_15 e
example : tests check_b3e14f148fa0_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第四十八条（节选）　受赠人应当按照国家有关规定，及时公开接受捐赠的情况和受赠财产的使用、管理情况等信息，
依明示要求办理
-/
def check_b3e14f148fa0_48 : Rule := ⟨"受赠人", .instruction, "按照国家有关规定", "及时公开接受捐赠的情况和受赠财产的使用、管理情况等信息"⟩
theorem rule_b3e14f148fa0_48 (e : Evidence) :
    review check_b3e14f148fa0_48 e = .missing ↔ gap check_b3e14f148fa0_48 e :=
  gap_iff check_b3e14f148fa0_48 e
example : tests check_b3e14f148fa0_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十七条（节选）　受突发事件影响地区的各级人民政府应当根据本地区遭受损失的情况，制定救助、补偿、抚恤、安置等善后工作计划并组织实施。
根据实际情况办理
-/
def check_b3e14f148fa0_87 : Rule := ⟨"受突发事件影响地区的各级人民政府", .circumstance, "根据本地区遭受损失的情况", "制定救助、补偿、抚恤、安置等善后工作计划并组织实施"⟩
theorem rule_b3e14f148fa0_87 (e : Evidence) :
    review check_b3e14f148fa0_87 e = .missing ↔ gap check_b3e14f148fa0_87 e :=
  gap_iff check_b3e14f148fa0_87 e
example : tests check_b3e14f148fa0_87 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十一条（节选）　县（市、区）人民政府应当根据本行政区域的实际情况，统筹规划、建立精神障碍患者社区康复机构。
根据实际情况办理
-/
def check_2ea357cf28ea_51 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据本行政区域的实际情况", "统筹规划、建立精神障碍患者社区康复机构"⟩
theorem rule_2ea357cf28ea_51 (e : Evidence) :
    review check_2ea357cf28ea_51 e = .missing ↔ gap check_2ea357cf28ea_51 e :=
  gap_iff check_2ea357cf28ea_51 e
example : tests check_2ea357cf28ea_51 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十九条（节选）　各级红十字会监事会应当依照法律法规和中国红十字会章程履行监督职责，加强对捐赠款物的接受、管理、使用等情况的监督。
依明示要求办理
-/
def check_4a2b9f1a077d_39 : Rule := ⟨"各级红十字会监事会", .instruction, "依照法律法规和中国红十字会章程履行监督职责", "加强对捐赠款物的接受、管理、使用等情况的监督"⟩
theorem rule_4a2b9f1a077d_39 (e : Evidence) :
    review check_4a2b9f1a077d_39 e = .missing ↔ gap check_4a2b9f1a077d_39 e :=
  gap_iff check_4a2b9f1a077d_39 e
example : tests check_4a2b9f1a077d_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第四十三条（节选）　省人民政府发展改革、工业和信息化、财政、生态环境、住房城乡建设、交通运输、市场监督管理等部门应当根据国家和省有关规定，制定企业绿色转型相关评价要求、评价标准和绿色项目认定条件、认定标准，
依明示要求办理
-/
def check_74e2876335f4_43 : Rule := ⟨"省人民政府发展改革、工业和信息化、财政、生态环境、住房城乡建设、交通运输、市场监督管理等部门", .instruction, "根据国家和省有关规定", "制定企业绿色转型相关评价要求、评价标准和绿色项目认定条件、认定标准"⟩
theorem rule_74e2876335f4_43 (e : Evidence) :
    review check_74e2876335f4_43 e = .missing ↔ gap check_74e2876335f4_43 e :=
  gap_iff check_74e2876335f4_43 e
example : tests check_74e2876335f4_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第四十四条（节选）　省人民政府发展改革、生态环境等部门应当按照污染者使用者付费、保护者节约者受益的原则，完善体现生态价值和环境损害成本的固体废物和污水处理收费机制，
依明示要求办理
-/
def check_74e2876335f4_44 : Rule := ⟨"省人民政府发展改革、生态环境等部门", .instruction, "按照污染者使用者付费、保护者节约者受益的原则", "完善体现生态价值和环境损害成本的固体废物和污水处理收费机制"⟩
theorem rule_74e2876335f4_44 (e : Evidence) :
    review check_74e2876335f4_44 e = .missing ↔ gap check_74e2876335f4_44 e :=
  gap_iff check_74e2876335f4_44 e
example : tests check_74e2876335f4_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十八条（节选）　对享受国家定期抚恤补助的残疾退役军人、在乡复员军人、参战退役军人、带病回乡退役军人等人员，县（市、区）人民政府应当按照国家和省规定的范围和标准，及时落实抚恤金、护理费和定期生活补助等待遇。
依明示要求办理
-/
def check_264d51e8f2ad_38 : Rule := ⟨"对享受国家定期抚恤补助的残疾退役军人、在乡复员军人、参战退役军人、带病回乡退役军人等人员，县（市、区）人民政府", .instruction, "按照国家和省规定的范围和标准", "及时落实抚恤金、护理费和定期生活补助等待遇"⟩
theorem rule_264d51e8f2ad_38 (e : Evidence) :
    review check_264d51e8f2ad_38 e = .missing ↔ gap check_264d51e8f2ad_38 e :=
  gap_iff check_264d51e8f2ad_38 e
example : tests check_264d51e8f2ad_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五条（节选）　铁路沿线县级以上人民政府发展改革、工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理、市场监督管理、城市管理等部门，应当按照各自职责，做好铁路安全管理的相关工作。
依明示要求办理
-/
def check_643007594580_5 : Rule := ⟨"铁路沿线县级以上人民政府发展改革、工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理、市场监督管理、城市管理等部门，", .instruction, "按照各自职责", "做好铁路安全管理的相关工作"⟩
theorem rule_643007594580_5 (e : Evidence) :
    review check_643007594580_5 e = .missing ↔ gap check_643007594580_5 e :=
  gap_iff check_643007594580_5 e
example : tests check_643007594580_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第九条（节选）　省人民政府、烟台市人民政府和长岛试验区管理机构应当根据长岛试验区发展目标、功能定位和国土空间规划，制定实施差异化人口发展措施，
依明示要求办理
-/
def check_14f0b1457cd0_9 : Rule := ⟨"省人民政府、烟台市人民政府和长岛试验区管理机构", .instruction, "根据长岛试验区发展目标、功能定位和国土空间规划", "制定实施差异化人口发展措施"⟩
theorem rule_14f0b1457cd0_9 (e : Evidence) :
    review check_14f0b1457cd0_9 e = .missing ↔ gap check_14f0b1457cd0_9 e :=
  gap_iff check_14f0b1457cd0_9 e
example : tests check_14f0b1457cd0_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当根据安全保障需要制定急救设施设备配置方案，建立并及时更新自动体外除颤器分布图，
依明示要求办理
-/
def check_3e6fad004101_19 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "根据安全保障需要制定急救设施设备配置方案", "建立并及时更新自动体外除颤器分布图"⟩
theorem rule_3e6fad004101_19 (e : Evidence) :
    review check_3e6fad004101_19 e = .missing ↔ gap check_3e6fad004101_19 e :=
  gap_iff check_3e6fad004101_19 e
example : tests check_3e6fad004101_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五条（节选）　西海岸新区相邻地区人民政府应当按照区域联动发展机制的要求，加强交流合作，
依明示要求办理
-/
def check_6408202c07ad_5 : Rule := ⟨"西海岸新区相邻地区人民政府", .instruction, "按照区域联动发展机制的要求", "加强交流合作"⟩
theorem rule_6408202c07ad_5 (e : Evidence) :
    review check_6408202c07ad_5 e = .missing ↔ gap check_6408202c07ad_5 e :=
  gap_iff check_6408202c07ad_5 e
example : tests check_6408202c07ad_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十九条（节选）　高新区管理机构应当按照体制创新和精简、统一、高效的原则，建立有利于高新技术发展的管理、服务体制和运行机制。
依明示要求办理
-/
def check_320154dd1bad_19 : Rule := ⟨"高新区管理机构", .instruction, "按照体制创新和精简、统一、高效的原则", "建立有利于高新技术发展的管理、服务体制和运行机制"⟩
theorem rule_320154dd1bad_19 (e : Evidence) :
    review check_320154dd1bad_19 e = .missing ↔ gap check_320154dd1bad_19 e :=
  gap_iff check_320154dd1bad_19 e
example : tests check_320154dd1bad_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第二十六条（节选）　黄河流域县级以上人民政府自然资源、财政、生态环境、水行政、农业农村、公安、应急管理、能源等部门应当按照职责分工，加强绿色矿山建设，
依明示要求办理
-/
def check_74cfe4940d55_26 : Rule := ⟨"黄河流域县级以上人民政府自然资源、财政、生态环境、水行政、农业农村、公安、应急管理、能源等部门", .instruction, "按照职责分工", "加强绿色矿山建设"⟩
theorem rule_74cfe4940d55_26 (e : Evidence) :
    review check_74cfe4940d55_26 e = .missing ↔ gap check_74cfe4940d55_26 e :=
  gap_iff check_74cfe4940d55_26 e
example : tests check_74cfe4940d55_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第五十五条（节选）　水污染物排放单位应当按照国家和省的规定，严格落实水污染物排放总量控制要求。
依明示要求办理
-/
def check_74cfe4940d55_55 : Rule := ⟨"水污染物排放单位", .instruction, "按照国家和省的规定", "严格落实水污染物排放总量控制要求"⟩
theorem rule_74cfe4940d55_55 (e : Evidence) :
    review check_74cfe4940d55_55 e = .missing ↔ gap check_74cfe4940d55_55 e :=
  gap_iff check_74cfe4940d55_55 e
example : tests check_74cfe4940d55_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十三条（节选）　修筑加固堤防以及进行河道整治需要占用土地的，应当按照节约用地的原则，依法办理土地征收征用手续，
依明示要求办理
-/
def check_538932b88f87_13 : Rule := ⟨"修筑加固堤防以及进行河道整治需要占用土地的，", .instruction, "按照节约用地的原则", "依法办理土地征收征用手续"⟩
theorem rule_538932b88f87_13 (e : Evidence) :
    review check_538932b88f87_13 e = .missing ↔ gap check_538932b88f87_13 e :=
  gap_iff check_538932b88f87_13 e
example : tests check_538932b88f87_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十一条（节选）　当洪水威胁滩区群众安全时，当地人民政府应当根据迁移安置救护方案，及时组织群众转移至安全地带，
依明示要求办理
-/
def check_cf0311615987_31 : Rule := ⟨"当洪水威胁滩区群众安全时，当地人民政府", .instruction, "根据迁移安置救护方案", "及时组织群众转移至安全地带"⟩
theorem rule_cf0311615987_31 (e : Evidence) :
    review check_cf0311615987_31 e = .missing ↔ gap check_cf0311615987_31 e :=
  gap_iff check_cf0311615987_31 e
example : tests check_cf0311615987_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第十六条（节选）　齐长城所在地的设区的市、县（市、区）人民政府应当根据本行政区域内齐长城保护需要，提出齐长城保护机构建议名单，
根据实际情况办理
-/
def check_9b110b0239be_16 : Rule := ⟨"齐长城所在地的设区的市、县（市、区）人民政府", .circumstance, "根据本行政区域内齐长城保护需要", "提出齐长城保护机构建议名单"⟩
theorem rule_9b110b0239be_16 (e : Evidence) :
    review check_9b110b0239be_16 e = .missing ↔ gap check_9b110b0239be_16 e :=
  gap_iff check_9b110b0239be_16 e
example : tests check_9b110b0239be_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
