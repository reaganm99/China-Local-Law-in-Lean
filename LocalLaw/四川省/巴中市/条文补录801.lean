import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第五条（节选）　市、县级人民政府住房和城乡建设、农业农村、生态环境等相关主管部门在各自职责范围内负责乡村清洁工作。
职责分工事项
-/
def check_d3b3ec594ca7_5 : Rule := ⟨.allocated, "市、县级人民政府住房和城乡建设、农业农村、生态环境等相关主管部门", "负责乡村清洁工作"⟩
theorem rule_d3b3ec594ca7_5 (x : Record) :
    assess check_d3b3ec594ca7_5 x = .missing ↔
      x.inScope check_d3b3ec594ca7_5.office check_d3b3ec594ca7_5.matter = .yes ∧
      allocation check_d3b3ec594ca7_5 x = .yes ∧ x.performed check_d3b3ec594ca7_5.office check_d3b3ec594ca7_5.matter = .no :=
  missing_iff _ _
example : tests check_d3b3ec594ca7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十六条（节选）　常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_a86a5b2b49ea_16 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_a86a5b2b49ea_16 (x : Record) :
    assess check_a86a5b2b49ea_16 x = .missing ↔
      x.inScope check_a86a5b2b49ea_16.office check_a86a5b2b49ea_16.matter = .yes ∧
      allocation check_a86a5b2b49ea_16 x = .yes ∧ x.performed check_a86a5b2b49ea_16.office check_a86a5b2b49ea_16.matter = .no :=
  missing_iff _ _
example : tests check_a86a5b2b49ea_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五条（节选）　市、县级人民政府公安机关交通管理部门负责本辖区城市道路交通秩序管理工作。
直接负责事项
-/
def check_489506208185_5 : Rule := ⟨.direct, "市、县级人民政府公安机关交通管理部门", "本辖区城市道路交通秩序管理工作"⟩
theorem rule_489506208185_5 (x : Record) :
    assess check_489506208185_5 x = .missing ↔
      x.inScope check_489506208185_5.office check_489506208185_5.matter = .yes ∧
      allocation check_489506208185_5 x = .yes ∧ x.performed check_489506208185_5.office check_489506208185_5.matter = .no :=
  missing_iff _ _
example : tests check_489506208185_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十一条（节选）　市、县级人民政府林业主管部门负责饮用水水源保护区域水源涵养林、自然植被、湿地的保护和管理。
直接负责事项
-/
def check_c5f5dd99b720_31 : Rule := ⟨.direct, "市、县级人民政府林业主管部门", "饮用水水源保护区域水源涵养林、自然植被、湿地的保护和管理"⟩
theorem rule_c5f5dd99b720_31 (x : Record) :
    assess check_c5f5dd99b720_31 x = .missing ↔
      x.inScope check_c5f5dd99b720_31.office check_c5f5dd99b720_31.matter = .yes ∧
      allocation check_c5f5dd99b720_31 x = .yes ∧ x.performed check_c5f5dd99b720_31.office check_c5f5dd99b720_31.matter = .no :=
  missing_iff _ _
example : tests check_c5f5dd99b720_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十二条（节选）　交通运输主管部门负责对饮用水水源保护区的交通路段防撞护栏、事故导流槽、应急池等设施的建设和管理；
直接负责事项
-/
def check_c5f5dd99b720_32 : Rule := ⟨.direct, "交通运输主管部门", "对饮用水水源保护区的交通路段防撞护栏、事故导流槽、应急池等设施的建设和管理"⟩
theorem rule_c5f5dd99b720_32 (x : Record) :
    assess check_c5f5dd99b720_32 x = .missing ↔
      x.inScope check_c5f5dd99b720_32.office check_c5f5dd99b720_32.matter = .yes ∧
      allocation check_c5f5dd99b720_32 x = .yes ∧ x.performed check_c5f5dd99b720_32.office check_c5f5dd99b720_32.matter = .no :=
  missing_iff _ _
example : tests check_c5f5dd99b720_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第四条（节选）　市、县级精神文明建设委员会办事机构负责文明行为促进工作指导协调、督促检查和评估考核等具体工作。
直接负责事项
-/
def check_fcefaa2f431f_4 : Rule := ⟨.direct, "市、县级精神文明建设委员会办事机构", "文明行为促进工作指导协调、督促检查和评估考核等具体工作"⟩
theorem rule_fcefaa2f431f_4 (x : Record) :
    assess check_fcefaa2f431f_4 x = .missing ↔
      x.inScope check_fcefaa2f431f_4.office check_fcefaa2f431f_4.matter = .yes ∧
      allocation check_fcefaa2f431f_4 x = .yes ∧ x.performed check_fcefaa2f431f_4.office check_fcefaa2f431f_4.matter = .no :=
  missing_iff _ _
example : tests check_fcefaa2f431f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内的石窟保护工作。
直接负责事项
-/
def check_8a715ae5fc2c_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内的石窟保护工作"⟩
theorem rule_8a715ae5fc2c_4 (x : Record) :
    assess check_8a715ae5fc2c_4 x = .missing ↔
      x.inScope check_8a715ae5fc2c_4.office check_8a715ae5fc2c_4.matter = .yes ∧
      allocation check_8a715ae5fc2c_4 x = .yes ∧ x.performed check_8a715ae5fc2c_4.office check_8a715ae5fc2c_4.matter = .no :=
  missing_iff _ _
example : tests check_8a715ae5fc2c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第六条（节选）　市、县级人民政府文物行政主管部门负责本行政区域内红军文物保护工作的管理和监督。
直接负责事项
-/
def check_05d6aa0fa83f_6 : Rule := ⟨.direct, "市、县级人民政府文物行政主管部门", "本行政区域内红军文物保护工作的管理和监督"⟩
theorem rule_05d6aa0fa83f_6 (x : Record) :
    assess check_05d6aa0fa83f_6 x = .missing ↔
      x.inScope check_05d6aa0fa83f_6.office check_05d6aa0fa83f_6.matter = .yes ∧
      allocation check_05d6aa0fa83f_6 x = .yes ∧ x.performed check_05d6aa0fa83f_6.office check_05d6aa0fa83f_6.matter = .no :=
  missing_iff _ _
example : tests check_05d6aa0fa83f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
