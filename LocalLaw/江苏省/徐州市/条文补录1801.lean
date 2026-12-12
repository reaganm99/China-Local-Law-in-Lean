import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据历史文化名城保护规划制定行动方案，确定年度历史文化保护传承项目并纳入年度城乡建设计划。
依明示要求办理
-/
def check_ce53811ab09c_20 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据历史文化名城保护规划制定行动方案", "确定年度历史文化保护传承项目并纳入年度城乡建设计划"⟩
theorem rule_ce53811ab09c_20 (e : Evidence) :
    review check_ce53811ab09c_20 e = .missing ↔ gap check_ce53811ab09c_20 e :=
  gap_iff check_ce53811ab09c_20 e
example : tests check_ce53811ab09c_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第四条（节选）　徐州经济技术开发区、淮海国际港务区管理机构应当按照规定的职责，做好相关区域内网格化服务管理工作。
依明示要求办理
-/
def check_82a0736ffbda_4 : Rule := ⟨"徐州经济技术开发区、淮海国际港务区管理机构", .instruction, "按照规定的职责", "做好相关区域内网格化服务管理工作"⟩
theorem rule_82a0736ffbda_4 (e : Evidence) :
    review check_82a0736ffbda_4 e = .missing ↔ gap check_82a0736ffbda_4 e :=
  gap_iff check_82a0736ffbda_4 e
example : tests check_82a0736ffbda_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第八条（节选）　市、县（市）、区人民政府其他有关部门应当按照各自职责，做好房屋使用安全管理相关工作，
依明示要求办理
-/
def check_63d14417e4a3_8 : Rule := ⟨"市、县（市）、区人民政府其他有关部门", .instruction, "按照各自职责", "做好房屋使用安全管理相关工作"⟩
theorem rule_63d14417e4a3_8 (e : Evidence) :
    review check_63d14417e4a3_8 e = .missing ↔ gap check_63d14417e4a3_8 e :=
  gap_iff check_63d14417e4a3_8 e
example : tests check_63d14417e4a3_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十一条（节选）　数据处理者从事跨境数据活动，应当按照国家数据出境安全监管要求，建立健全相关技术和管理措施，
依明示要求办理
-/
def check_bbd1aecc70a7_41 : Rule := ⟨"数据处理者从事跨境数据活动，", .instruction, "按照国家数据出境安全监管要求", "建立健全相关技术和管理措施"⟩
theorem rule_bbd1aecc70a7_41 (e : Evidence) :
    review check_bbd1aecc70a7_41 e = .missing ↔ gap check_bbd1aecc70a7_41 e :=
  gap_iff check_bbd1aecc70a7_41 e
example : tests check_bbd1aecc70a7_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当根据文明行为促进工作的实际需要和相关行政主管部门的职责，建立由各相关行政主管部门共同参与、协同配合的违法行为信息共享和执法合作工作机制。
依明示要求办理
-/
def check_ff3fe3fcde9a_31 : Rule := ⟨"市、县（市）、区人民政府", .instruction, "根据文明行为促进工作的实际需要和相关行政主管部门的职责", "建立由各相关行政主管部门共同参与、协同配合的违法行为信息共享和执法合作工作机制"⟩
theorem rule_ff3fe3fcde9a_31 (e : Evidence) :
    review check_ff3fe3fcde9a_31 e = .missing ↔ gap check_ff3fe3fcde9a_31 e :=
  gap_iff check_ff3fe3fcde9a_31 e
example : tests check_ff3fe3fcde9a_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十六条（节选）　旅游主管部门和交通运输部门应当根据实际需要，设立旅游者集中场所与主要旅游景区之间的旅游专线，
根据实际情况办理
-/
def check_fd78f67ece92_16 : Rule := ⟨"旅游主管部门和交通运输部门", .circumstance, "根据实际需要", "设立旅游者集中场所与主要旅游景区之间的旅游专线"⟩
theorem rule_fd78f67ece92_16 (e : Evidence) :
    review check_fd78f67ece92_16 e = .missing ↔ gap check_fd78f67ece92_16 e :=
  gap_iff check_fd78f67ece92_16 e
example : tests check_fd78f67ece92_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第五条（节选）　财政、医疗保障、教育、公安、市场监督管理、人力资源和社会保障、文化广电和旅游以及其他相关部门应当按照各自的职责，协同做好献血工作。
依明示要求办理
-/
def check_5990905d99be_5 : Rule := ⟨"财政、医疗保障、教育、公安、市场监督管理、人力资源和社会保障、文化广电和旅游以及其他相关部门", .instruction, "按照各自的职责", "协同做好献血工作"⟩
theorem rule_5990905d99be_5 (e : Evidence) :
    review check_5990905d99be_5 e = .missing ↔ gap check_5990905d99be_5 e :=
  gap_iff check_5990905d99be_5 e
example : tests check_5990905d99be_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十二条（节选）　高速公路经营单位、隧道管理单位应当根据消防安全工作的实际需要，配备相应的灭火和应急救援装备、器材，
根据实际情况办理
-/
def check_87418de26d2b_22 : Rule := ⟨"高速公路经营单位、隧道管理单位", .circumstance, "根据消防安全工作的实际需要", "配备相应的灭火和应急救援装备、器材"⟩
theorem rule_87418de26d2b_22 (e : Evidence) :
    review check_87418de26d2b_22 e = .missing ↔ gap check_87418de26d2b_22 e :=
  gap_iff check_87418de26d2b_22 e
example : tests check_87418de26d2b_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十一条（节选）　市、县（市）、区环境卫生主管部门应当按照生活垃圾治理专项规划，制定年度实施计划，
依明示要求办理
-/
def check_ccf36245318f_11 : Rule := ⟨"市、县（市）、区环境卫生主管部门", .instruction, "按照生活垃圾治理专项规划", "制定年度实施计划"⟩
theorem rule_ccf36245318f_11 (e : Evidence) :
    review check_ccf36245318f_11 e = .missing ↔ gap check_ccf36245318f_11 e :=
  gap_iff check_ccf36245318f_11 e
example : tests check_ccf36245318f_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三十二条（节选）　市、县（市）、区人民政府及其相关部门应当根据非常规水源利用专项规划，统筹、协调非常规水源利用设施的建设。
依明示要求办理
-/
def check_0ff0dd7d5023_32 : Rule := ⟨"市、县（市）、区人民政府及其相关部门", .instruction, "根据非常规水源利用专项规划", "统筹、协调非常规水源利用设施的建设"⟩
theorem rule_0ff0dd7d5023_32 (e : Evidence) :
    review check_0ff0dd7d5023_32 e = .missing ↔ gap check_0ff0dd7d5023_32 e :=
  gap_iff check_0ff0dd7d5023_32 e
example : tests check_0ff0dd7d5023_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第四条（节选）　镇人民政府、街道办事处应当按照职责，做好本辖区内青年发展促进相关工作。
依明示要求办理
-/
def check_2dc5c7b23265_4 : Rule := ⟨"镇人民政府、街道办事处", .instruction, "按照职责", "做好本辖区内青年发展促进相关工作"⟩
theorem rule_2dc5c7b23265_4 (e : Evidence) :
    review check_2dc5c7b23265_4 e = .missing ↔ gap check_2dc5c7b23265_4 e :=
  gap_iff check_2dc5c7b23265_4 e
example : tests check_2dc5c7b23265_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第六条（节选）　相关县级人民政府应当按照水生态环境保护规划，制定本行政区域骆马湖水生态环境保护工作实施计划。
依明示要求办理
-/
def check_1933e621584d_6 : Rule := ⟨"相关县级人民政府", .instruction, "按照水生态环境保护规划", "制定本行政区域骆马湖水生态环境保护工作实施计划"⟩
theorem rule_1933e621584d_6 (e : Evidence) :
    review check_1933e621584d_6 e = .missing ↔ gap check_1933e621584d_6 e :=
  gap_iff check_1933e621584d_6 e
example : tests check_1933e621584d_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十六条（节选）　水行政、生态环境等有关部门应当按照水源地达标建设和保护要求，加强骆马湖水源地建设和安全监管，
依明示要求办理
-/
def check_1933e621584d_26 : Rule := ⟨"水行政、生态环境等有关部门", .instruction, "按照水源地达标建设和保护要求", "加强骆马湖水源地建设和安全监管"⟩
theorem rule_1933e621584d_26 (e : Evidence) :
    review check_1933e621584d_26 e = .missing ↔ gap check_1933e621584d_26 e :=
  gap_iff check_1933e621584d_26 e
example : tests check_1933e621584d_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十七条（节选）　生态环境、水行政、农业农村等部门应当按照各自职责，建立健全骆马湖水环境风险预警机制，
依明示要求办理
-/
def check_1933e621584d_27 : Rule := ⟨"生态环境、水行政、农业农村等部门", .instruction, "按照各自职责", "建立健全骆马湖水环境风险预警机制"⟩
theorem rule_1933e621584d_27 (e : Evidence) :
    review check_1933e621584d_27 e = .missing ↔ gap check_1933e621584d_27 e :=
  gap_iff check_1933e621584d_27 e
example : tests check_1933e621584d_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
