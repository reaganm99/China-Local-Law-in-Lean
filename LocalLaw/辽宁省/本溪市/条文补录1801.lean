import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第二十条（节选）　城市自来水供水企业和自建供水的企业，应当依照国家有关规定，管理城市供水设施，
依明示要求办理
-/
def check_2e50890532d3_20 : Rule := ⟨"城市自来水供水企业和自建供水的企业，", .instruction, "依照国家有关规定", "管理城市供水设施"⟩
theorem rule_2e50890532d3_20 (e : Evidence) :
    review check_2e50890532d3_20 e = .missing ↔ gap check_2e50890532d3_20 e :=
  gap_iff check_2e50890532d3_20 e
example : tests check_2e50890532d3_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第三十六条（节选）　公共交通经营者，应当按照《中华人民共和国道路交通安全法》和交通运输部的相关规定，保证运营安全。
依明示要求办理
-/
def check_85417078c8b3_36 : Rule := ⟨"公共交通经营者，", .instruction, "按照《中华人民共和国道路交通安全法》和交通运输部的相关规定", "保证运营安全"⟩
theorem rule_85417078c8b3_36 (e : Evidence) :
    review check_85417078c8b3_36 e = .missing ↔ gap check_85417078c8b3_36 e :=
  gap_iff check_85417078c8b3_36 e
example : tests check_85417078c8b3_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十一条（节选）　开办大型商场、酒店、餐饮娱乐、仓库、车辆服务及其他应具备停车场所等经营项目时，停车设施未达到停车场配建标准的，经营者应当按照停车场配建标准，采取补建、购买及租赁等方式补足停车位。
依明示要求办理
-/
def check_e342a16ff523_11 : Rule := ⟨"开办大型商场、酒店、餐饮娱乐、仓库、车辆服务及其他应具备停车场所等经营项目时，停车设施未达到停车场配建标准的，经营者", .instruction, "按照停车场配建标准", "采取补建、购买及租赁等方式补足停车位"⟩
theorem rule_e342a16ff523_11 (e : Evidence) :
    review check_e342a16ff523_11 e = .missing ↔ gap check_e342a16ff523_11 e :=
  gap_iff check_e342a16ff523_11 e
example : tests check_e342a16ff523_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第五条（节选）　市、县（区）人民政府应当根据国民经济和社会发展规划制定并组织实施安全生产规划，落实安全生产监督管理责任制，
依明示要求办理
-/
def check_65ffe5cd980a_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据国民经济和社会发展规划制定并组织实施安全生产规划", "落实安全生产监督管理责任制"⟩
theorem rule_65ffe5cd980a_5 (e : Evidence) :
    review check_65ffe5cd980a_5 e = .missing ↔ gap check_65ffe5cd980a_5 e :=
  gap_iff check_65ffe5cd980a_5 e
example : tests check_65ffe5cd980a_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三条（节选）　公安、工商、国土资源、建设、交通、卫生、环保、劳动和社会保障、林业、物价、民族宗教等部门，应当按照各自职责，共同做好殡葬管理工作。
依明示要求办理
-/
def check_8e4aec44149c_3 : Rule := ⟨"公安、工商、国土资源、建设、交通、卫生、环保、劳动和社会保障、林业、物价、民族宗教等部门，", .instruction, "按照各自职责", "共同做好殡葬管理工作"⟩
theorem rule_8e4aec44149c_3 (e : Evidence) :
    review check_8e4aec44149c_3 e = .missing ↔ gap check_8e4aec44149c_3 e :=
  gap_iff check_8e4aec44149c_3 e
example : tests check_8e4aec44149c_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第五条（节选）　有关部门和单位应当按照各自职责分工，共同做好气象灾害防御工作。
依明示要求办理
-/
def check_85c3ef75d930_5 : Rule := ⟨"有关部门和单位", .instruction, "按照各自职责分工", "共同做好气象灾害防御工作"⟩
theorem rule_85c3ef75d930_5 (e : Evidence) :
    review check_85c3ef75d930_5 e = .missing ↔ gap check_85c3ef75d930_5 e :=
  gap_iff check_85c3ef75d930_5 e
example : tests check_85c3ef75d930_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会、企（事）业单位，应当根据气象灾害应急预案的要求，建立气象灾害应急响应机制，
依明示要求办理
-/
def check_85c3ef75d930_11 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会、企（事）业单位，", .instruction, "根据气象灾害应急预案的要求", "建立气象灾害应急响应机制"⟩
theorem rule_85c3ef75d930_11 (e : Evidence) :
    review check_85c3ef75d930_11 e = .missing ↔ gap check_85c3ef75d930_11 e :=
  gap_iff check_85c3ef75d930_11 e
example : tests check_85c3ef75d930_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第九条（节选）　监察、审判、检察机关应当按照职责，依法做好生态立市的监察、审判、法律监督工作。
依明示要求办理
-/
def check_bc8565d3c73d_9 : Rule := ⟨"监察、审判、检察机关", .instruction, "按照职责", "依法做好生态立市的监察、审判、法律监督工作"⟩
theorem rule_bc8565d3c73d_9 (e : Evidence) :
    review check_bc8565d3c73d_9 e = .missing ↔ gap check_bc8565d3c73d_9 e :=
  gap_iff check_bc8565d3c73d_9 e
example : tests check_bc8565d3c73d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十二条（节选）　市、县（区）人民政府应当按照规定，建设各类产业功能区，
依明示要求办理
-/
def check_bc8565d3c73d_32 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照规定", "建设各类产业功能区"⟩
theorem rule_bc8565d3c73d_32 (e : Evidence) :
    review check_bc8565d3c73d_32 e = .missing ↔ gap check_bc8565d3c73d_32 e :=
  gap_iff check_bc8565d3c73d_32 e
example : tests check_bc8565d3c73d_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第八条（节选）　市、县（区）人民政府应当根据生活垃圾分类专项规划，制定生活垃圾分类设施的年度建设计划，
依明示要求办理
-/
def check_b347e2929cd9_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据生活垃圾分类专项规划", "制定生活垃圾分类设施的年度建设计划"⟩
theorem rule_b347e2929cd9_8 (e : Evidence) :
    review check_b347e2929cd9_8 e = .missing ↔ gap check_b347e2929cd9_8 e :=
  gap_iff check_b347e2929cd9_8 e
example : tests check_b347e2929cd9_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十八条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_b347e2929cd9_28 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_b347e2929cd9_28 (e : Evidence) :
    review check_b347e2929cd9_28 e = .missing ↔ gap check_b347e2929cd9_28 e :=
  gap_iff check_b347e2929cd9_28 e
example : tests check_b347e2929cd9_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第五条（节选）　公安、林业、建设、交通、国土资源、综合执法、安全生产监督等部门和相关单位应当按照各自职责，做好电力设施保护工作。
依明示要求办理
-/
def check_fd4160b97f50_5 : Rule := ⟨"公安、林业、建设、交通、国土资源、综合执法、安全生产监督等部门和相关单位", .instruction, "按照各自职责", "做好电力设施保护工作"⟩
theorem rule_fd4160b97f50_5 (e : Evidence) :
    review check_fd4160b97f50_5 e = .missing ↔ gap check_fd4160b97f50_5 e :=
  gap_iff check_fd4160b97f50_5 e
example : tests check_fd4160b97f50_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第十条（节选）　现有矿山企业办理采矿权延续、变更、转让、整合等登记时，应当依据自然资源部绿色建设行业规范和省级绿色矿山建设标准，编制绿色矿山建设规划，
依明示要求办理
-/
def check_04824f619835_10 : Rule := ⟨"现有矿山企业办理采矿权延续、变更、转让、整合等登记时，", .instruction, "依据自然资源部绿色建设行业规范和省级绿色矿山建设标准", "编制绿色矿山建设规划"⟩
theorem rule_04824f619835_10 (e : Evidence) :
    review check_04824f619835_10 e = .missing ↔ gap check_04824f619835_10 e :=
  gap_iff check_04824f619835_10 e
example : tests check_04824f619835_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
