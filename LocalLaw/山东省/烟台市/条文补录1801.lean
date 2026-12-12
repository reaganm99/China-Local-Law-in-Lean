import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十七条（节选）　市、区（市）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家社区养老服务项目、扩大服务保障对象、提高服务标准。
根据实际情况办理
-/
def check_bd1639866ec0_17 : Rule := ⟨"市、区（市）人民政府", .circumstance, "根据人口老龄化程度、经济社会发展水平和养老服务供给状况", "逐步增加居家社区养老服务项目、扩大服务保障对象、提高服务标准"⟩
theorem rule_bd1639866ec0_17 (e : Evidence) :
    review check_bd1639866ec0_17 e = .missing ↔ gap check_bd1639866ec0_17 e :=
  gap_iff check_bd1639866ec0_17 e
example : tests check_bd1639866ec0_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第六条（节选）　城市供水行政主管部门应当根据城市供水专项规划和用水需求，制定城市供水工程年度建设改造计划，
根据实际情况办理
-/
def check_331ac3496683_6 : Rule := ⟨"城市供水行政主管部门", .circumstance, "根据城市供水专项规划和用水需求", "制定城市供水工程年度建设改造计划"⟩
theorem rule_331ac3496683_6 (e : Evidence) :
    review check_331ac3496683_6 e = .missing ↔ gap check_331ac3496683_6 e :=
  gap_iff check_331ac3496683_6 e
example : tests check_331ac3496683_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十二条（节选）　与城市供水工程规划、设计、招投标、材料采购、施工等有关的单位和个人，应当按照国家保密规定，使用和管理城市供水工程的整体规划、现状图以及管线的综合图文资料。
依明示要求办理
-/
def check_331ac3496683_12 : Rule := ⟨"与城市供水工程规划、设计、招投标、材料采购、施工等有关的单位和个人，", .instruction, "按照国家保密规定", "使用和管理城市供水工程的整体规划、现状图以及管线的综合图文资料"⟩
theorem rule_331ac3496683_12 (e : Evidence) :
    review check_331ac3496683_12 e = .missing ↔ gap check_331ac3496683_12 e :=
  gap_iff check_331ac3496683_12 e
example : tests check_331ac3496683_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十一条（节选）　市、区（市）住房城乡建设部门应当根据国家和省有关规定，建立健全房屋安全鉴定机构诚信体系，
依明示要求办理
-/
def check_07aa9b60418a_21 : Rule := ⟨"市、区（市）住房城乡建设部门", .instruction, "根据国家和省有关规定", "建立健全房屋安全鉴定机构诚信体系"⟩
theorem rule_07aa9b60418a_21 (e : Evidence) :
    review check_07aa9b60418a_21 e = .missing ↔ gap check_07aa9b60418a_21 e :=
  gap_iff check_07aa9b60418a_21 e
example : tests check_07aa9b60418a_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第六条（节选）　发展改革、教育、公安、民政、司法、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门应当按照各自职责，做好文明行为促进相关工作。
依明示要求办理
-/
def check_b4325cb4e769_6 : Rule := ⟨"发展改革、教育、公安、民政、司法、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门", .instruction, "按照各自职责", "做好文明行为促进相关工作"⟩
theorem rule_b4325cb4e769_6 (e : Evidence) :
    review check_b4325cb4e769_6 e = .missing ↔ gap check_b4325cb4e769_6 e :=
  gap_iff check_b4325cb4e769_6 e
example : tests check_b4325cb4e769_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十一条（节选）　市、沿海县(市、区)人民政府应当根据省人民政府确定的重点海域污染物排海总量控制指标和主要污染源排放控制计划，制定重点海域污染物排海总量控制实施方案，
依明示要求办理
-/
def check_3b89890049c7_21 : Rule := ⟨"市、沿海县(市、区)人民政府", .instruction, "根据省人民政府确定的重点海域污染物排海总量控制指标和主要污染源排放控制计划", "制定重点海域污染物排海总量控制实施方案"⟩
theorem rule_3b89890049c7_21 (e : Evidence) :
    review check_3b89890049c7_21 e = .missing ↔ gap check_3b89890049c7_21 e :=
  gap_iff check_3b89890049c7_21 e
example : tests check_3b89890049c7_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十二条（节选）　市、沿海县(市、区)人民政府应当按照水污染防治有关法律法规的规定，加强入海河流管理，
依明示要求办理
-/
def check_3b89890049c7_22 : Rule := ⟨"市、沿海县(市、区)人民政府", .instruction, "按照水污染防治有关法律法规的规定", "加强入海河流管理"⟩
theorem rule_3b89890049c7_22 (e : Evidence) :
    review check_3b89890049c7_22 e = .missing ↔ gap check_3b89890049c7_22 e :=
  gap_iff check_3b89890049c7_22 e
example : tests check_3b89890049c7_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十九条（节选）　市、沿海区（市）人民政府应当结合管辖区域海洋自然环境的状况和特点，制定自然岸线修复、沿海防护林、滨海湿地等整治修复计划，
结合特定情况办理
-/
def check_e4c982dcb40d_19 : Rule := ⟨"市、沿海区（市）人民政府", .consider, "结合管辖区域海洋自然环境的状况和特点", "制定自然岸线修复、沿海防护林、滨海湿地等整治修复计划"⟩
theorem rule_e4c982dcb40d_19 (e : Evidence) :
    review check_e4c982dcb40d_19 e = .missing ↔ gap check_e4c982dcb40d_19 e :=
  gap_iff check_e4c982dcb40d_19 e
example : tests check_e4c982dcb40d_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十二条（节选）　市、沿海区（市）人民政府应当根据当地水资源状况，科学制定海水综合利用计划，
根据实际情况办理
-/
def check_6401d47f0ce9_22 : Rule := ⟨"市、沿海区（市）人民政府", .circumstance, "根据当地水资源状况", "科学制定海水综合利用计划"⟩
theorem rule_6401d47f0ce9_22 (e : Evidence) :
    review check_6401d47f0ce9_22 e = .missing ↔ gap check_6401d47f0ce9_22 e :=
  gap_iff check_6401d47f0ce9_22 e
example : tests check_6401d47f0ce9_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十二条（节选）　市、区（市）人民政府水行政、住房城乡建设、城市管理、市场监督管理等部门应当按照职责分工，加强对用水活动的监督检查，
依明示要求办理
-/
def check_6401d47f0ce9_32 : Rule := ⟨"市、区（市）人民政府水行政、住房城乡建设、城市管理、市场监督管理等部门", .instruction, "按照职责分工", "加强对用水活动的监督检查"⟩
theorem rule_6401d47f0ce9_32 (e : Evidence) :
    review check_6401d47f0ce9_32 e = .missing ↔ gap check_6401d47f0ce9_32 e :=
  gap_iff check_6401d47f0ce9_32 e
example : tests check_6401d47f0ce9_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十六条（节选）　市、区（市）人民政府应当根据保护饮用水水源的需要，建设完善镇村生活污水、生活垃圾处理设施，
根据实际情况办理
-/
def check_d9ce413369ea_16 : Rule := ⟨"市、区（市）人民政府", .circumstance, "根据保护饮用水水源的需要", "建设完善镇村生活污水、生活垃圾处理设施"⟩
theorem rule_d9ce413369ea_16 (e : Evidence) :
    review check_d9ce413369ea_16 e = .missing ↔ gap check_d9ce413369ea_16 e :=
  gap_iff check_d9ce413369ea_16 e
example : tests check_d9ce413369ea_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
