import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十八条（节选）　市、县（区）人民政府应当按照养殖水域滩涂规划要求，组织划定安肇新河流域内的水产养殖禁养区、限养区，
依明示要求办理
-/
def check_f29a83a2fd30_28 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照养殖水域滩涂规划要求", "组织划定安肇新河流域内的水产养殖禁养区、限养区"⟩
theorem rule_f29a83a2fd30_28 (e : Evidence) :
    review check_f29a83a2fd30_28 e = .missing ↔ gap check_f29a83a2fd30_28 e :=
  gap_iff check_f29a83a2fd30_28 e
example : tests check_f29a83a2fd30_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十条（节选）　市、县（区）人民政府应当根据安肇新河流域生态环境功能需要，组织开展河湖、湿地保护与修复，
根据实际情况办理
-/
def check_f29a83a2fd30_30 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据安肇新河流域生态环境功能需要", "组织开展河湖、湿地保护与修复"⟩
theorem rule_f29a83a2fd30_30 (e : Evidence) :
    review check_f29a83a2fd30_30 e = .missing ↔ gap check_f29a83a2fd30_30 e :=
  gap_iff check_f29a83a2fd30_30 e
example : tests check_f29a83a2fd30_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十一条（节选）　市、县（区）数据行政主管部门应当按照国家和省统一标准规范，组织编制本级公共数据资源目录。
依明示要求办理
-/
def check_b7eb3b047e78_11 : Rule := ⟨"市、县（区）数据行政主管部门", .instruction, "按照国家和省统一标准规范", "组织编制本级公共数据资源目录"⟩
theorem rule_b7eb3b047e78_11 (e : Evidence) :
    review check_b7eb3b047e78_11 e = .missing ↔ gap check_b7eb3b047e78_11 e :=
  gap_iff check_b7eb3b047e78_11 e
example : tests check_b7eb3b047e78_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十八条（节选）　城市管理、卫生健康、交通运输、公安机关、生态环境、文化广电和旅游、民政、应急救援、消防、农业农村、市场监督管理、商务、教育、工业和信息化等有关主管部门应当按照各自职责，加强对不文明行为的日常检查，
依明示要求办理
-/
def check_7db97db6278d_28 : Rule := ⟨"城市管理、卫生健康、交通运输、公安机关、生态环境、文化广电和旅游、民政、应急救援、消防、农业农村、市场监督管理、商务、教育、工业和信息化等有关主管部门", .instruction, "按照各自职责", "加强对不文明行为的日常检查"⟩
theorem rule_7db97db6278d_28 (e : Evidence) :
    review check_7db97db6278d_28 e = .missing ↔ gap check_7db97db6278d_28 e :=
  gap_iff check_7db97db6278d_28 e
example : tests check_7db97db6278d_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十五条（节选）　建设机动车停车场应当依照建设工程基本建设程序，依法办理有关审批手续。
依明示要求办理
-/
def check_ca3aba27e2bb_15 : Rule := ⟨"建设机动车停车场", .instruction, "依照建设工程基本建设程序", "依法办理有关审批手续"⟩
theorem rule_ca3aba27e2bb_15 (e : Evidence) :
    review check_ca3aba27e2bb_15 e = .missing ↔ gap check_ca3aba27e2bb_15 e :=
  gap_iff check_ca3aba27e2bb_15 e
example : tests check_ca3aba27e2bb_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十八条（节选）　新建、改建、扩建的公共建筑、商业街区、住宅小区、大中型建筑等建设项目，应当按照本市建设项目停车设施配建标准，配建、增建停车场。
依明示要求办理
-/
def check_ca3aba27e2bb_18 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、住宅小区、大中型建筑等建设项目，", .instruction, "按照本市建设项目停车设施配建标准", "配建、增建停车场"⟩
theorem rule_ca3aba27e2bb_18 (e : Evidence) :
    review check_ca3aba27e2bb_18 e = .missing ↔ gap check_ca3aba27e2bb_18 e :=
  gap_iff check_ca3aba27e2bb_18 e
example : tests check_ca3aba27e2bb_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第五条（节选）　发展和改革、财政、自然资源、生态环境、城市管理、水行政、气象、交通运输、公安机关、应急管理、市场监督管理、林业和草原、科学技术等部门应当按照各自职责，加强协同配合，
依明示要求办理
-/
def check_bf5663d9e07e_5 : Rule := ⟨"发展和改革、财政、自然资源、生态环境、城市管理、水行政、气象、交通运输、公安机关、应急管理、市场监督管理、林业和草原、科学技术等部门", .instruction, "按照各自职责", "加强协同配合"⟩
theorem rule_bf5663d9e07e_5 (e : Evidence) :
    review check_bf5663d9e07e_5 e = .missing ↔ gap check_bf5663d9e07e_5 e :=
  gap_iff check_bf5663d9e07e_5 e
example : tests check_bf5663d9e07e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
