import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第五条（节选）　发展改革、自然资源和规划、卫生健康、农业农村、林业、工业和信息化、市场监管、文化和旅游、民政、教育、科技、商务、财政等部门应当按照各自职责，做好中医药产业相关工作。
职责分工事项
-/
def check_2c20fe55a4cf_5 : Rule := ⟨.allocated, "发展改革、自然资源和规划、卫生健康、农业农村、林业、工业和信息化、市场监管、文化和旅游、民政、教育、科技、商务、财政等部门", "做好中医药产业相关工作"⟩
theorem rule_2c20fe55a4cf_5 (x : Record) :
    assess check_2c20fe55a4cf_5 x = .missing ↔
      x.inScope check_2c20fe55a4cf_5.office check_2c20fe55a4cf_5.matter = .yes ∧
      allocation check_2c20fe55a4cf_5 x = .yes ∧ x.performed check_2c20fe55a4cf_5.office check_2c20fe55a4cf_5.matter = .no :=
  missing_iff _ _
example : tests check_2c20fe55a4cf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第五条（节选）　教育、自然资源和规划、住房城乡建设等主管部门应当按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_190ef75e96d2_5 : Rule := ⟨.allocated, "教育、自然资源和规划、住房城乡建设等主管部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_190ef75e96d2_5 (x : Record) :
    assess check_190ef75e96d2_5 x = .missing ↔
      x.inScope check_190ef75e96d2_5.office check_190ef75e96d2_5.matter = .yes ∧
      allocation check_190ef75e96d2_5 x = .yes ∧ x.performed check_190ef75e96d2_5.office check_190ef75e96d2_5.matter = .no :=
  missing_iff _ _
example : tests check_190ef75e96d2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第五条（节选）　市自然资源和规划主管部门负责工业用地控制线的规划管理工作。
直接负责事项
-/
def check_e2f170ec8502_5 : Rule := ⟨.direct, "市自然资源和规划主管部门", "工业用地控制线的规划管理工作"⟩
theorem rule_e2f170ec8502_5 (x : Record) :
    assess check_e2f170ec8502_5 x = .missing ↔
      x.inScope check_e2f170ec8502_5.office check_e2f170ec8502_5.matter = .yes ∧
      allocation check_e2f170ec8502_5 x = .yes ∧ x.performed check_e2f170ec8502_5.office check_e2f170ec8502_5.matter = .no :=
  missing_iff _ _
example : tests check_e2f170ec8502_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第五条（节选）　各级人民政府负责本行政区域内的优化营商环境工作。
直接负责事项
-/
def check_17ce3eecf48b_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的优化营商环境工作"⟩
theorem rule_17ce3eecf48b_5 (x : Record) :
    assess check_17ce3eecf48b_5 x = .missing ↔
      x.inScope check_17ce3eecf48b_5.office check_17ce3eecf48b_5.matter = .yes ∧
      allocation check_17ce3eecf48b_5 x = .yes ∧ x.performed check_17ce3eecf48b_5.office check_17ce3eecf48b_5.matter = .no :=
  missing_iff _ _
example : tests check_17ce3eecf48b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第五条（节选）　发展改革部门负责政府定价的公共停车场和道路停车泊位收费政策的制定。
直接负责事项
-/
def check_076b07001083_5 : Rule := ⟨.direct, "发展改革部门", "政府定价的公共停车场和道路停车泊位收费政策的制定"⟩
theorem rule_076b07001083_5 (x : Record) :
    assess check_076b07001083_5 x = .missing ↔
      x.inScope check_076b07001083_5.office check_076b07001083_5.matter = .yes ∧
      allocation check_076b07001083_5 x = .yes ∧ x.performed check_076b07001083_5.office check_076b07001083_5.matter = .no :=
  missing_iff _ _
example : tests check_076b07001083_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第六条（节选）　市、县（市、区）城市市容环境卫生行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_3e99cd823179_6 : Rule := ⟨.direct, "市、县（市、区）城市市容环境卫生行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_3e99cd823179_6 (x : Record) :
    assess check_3e99cd823179_6 x = .missing ↔
      x.inScope check_3e99cd823179_6.office check_3e99cd823179_6.matter = .yes ∧
      allocation check_3e99cd823179_6 x = .yes ∧ x.performed check_3e99cd823179_6.office check_3e99cd823179_6.matter = .no :=
  missing_iff _ _
example : tests check_3e99cd823179_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第六条（节选）　住房城乡建设、自然资源和规划、生态环境、交通运输、水行政、市场监管、公安、财政等相关部门应当按照各自职责，协同做好城市管理工作。
职责分工事项
-/
def check_510eb21a9bfa_6 : Rule := ⟨.allocated, "住房城乡建设、自然资源和规划、生态环境、交通运输、水行政、市场监管、公安、财政等相关部门", "协同做好城市管理工作"⟩
theorem rule_510eb21a9bfa_6 (x : Record) :
    assess check_510eb21a9bfa_6 x = .missing ↔
      x.inScope check_510eb21a9bfa_6.office check_510eb21a9bfa_6.matter = .yes ∧
      allocation check_510eb21a9bfa_6 x = .yes ∧ x.performed check_510eb21a9bfa_6.office check_510eb21a9bfa_6.matter = .no :=
  missing_iff _ _
example : tests check_510eb21a9bfa_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十四条（节选）　市城市管理综合执法部门负责跨区域以及重大、复杂违法违规案件的查处。
直接负责事项
-/
def check_510eb21a9bfa_14 : Rule := ⟨.direct, "市城市管理综合执法部门", "跨区域以及重大、复杂违法违规案件的查处"⟩
theorem rule_510eb21a9bfa_14 (x : Record) :
    assess check_510eb21a9bfa_14 x = .missing ↔
      x.inScope check_510eb21a9bfa_14.office check_510eb21a9bfa_14.matter = .yes ∧
      allocation check_510eb21a9bfa_14 x = .yes ∧ x.performed check_510eb21a9bfa_14.office check_510eb21a9bfa_14.matter = .no :=
  missing_iff _ _
example : tests check_510eb21a9bfa_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第四条（节选）　市园林绿化管理机构负责本市行政区域内的城市绿化管理工作。
直接负责事项
-/
def check_2aa627e0ad32_4 : Rule := ⟨.direct, "市园林绿化管理机构", "本市行政区域内的城市绿化管理工作"⟩
theorem rule_2aa627e0ad32_4 (x : Record) :
    assess check_2aa627e0ad32_4 x = .missing ↔
      x.inScope check_2aa627e0ad32_4.office check_2aa627e0ad32_4.matter = .yes ∧
      allocation check_2aa627e0ad32_4 x = .yes ∧ x.performed check_2aa627e0ad32_4.office check_2aa627e0ad32_4.matter = .no :=
  missing_iff _ _
example : tests check_2aa627e0ad32_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第四条（节选）　各级人民政府负责本行政区域内的居民住宅区消防安全工作。
直接负责事项
-/
def check_70fb1203820c_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的居民住宅区消防安全工作"⟩
theorem rule_70fb1203820c_4 (x : Record) :
    assess check_70fb1203820c_4 x = .missing ↔
      x.inScope check_70fb1203820c_4.office check_70fb1203820c_4.matter = .yes ∧
      allocation check_70fb1203820c_4 x = .yes ∧ x.performed check_70fb1203820c_4.office check_70fb1203820c_4.matter = .no :=
  missing_iff _ _
example : tests check_70fb1203820c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第四条（节选）　本市各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_c1b4f83ac9bc_4 : Rule := ⟨.direct, "本市各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_c1b4f83ac9bc_4 (x : Record) :
    assess check_c1b4f83ac9bc_4 x = .missing ↔
      x.inScope check_c1b4f83ac9bc_4.office check_c1b4f83ac9bc_4.matter = .yes ∧
      allocation check_c1b4f83ac9bc_4 x = .yes ∧ x.performed check_c1b4f83ac9bc_4.office check_c1b4f83ac9bc_4.matter = .no :=
  missing_iff _ _
example : tests check_c1b4f83ac9bc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第五条（节选）　文化广电和旅游部门负责月季文化保护传承、文旅融合发展的管理、监督等工作。
直接负责事项
-/
def check_16e515d3cf45_5 : Rule := ⟨.direct, "文化广电和旅游部门", "月季文化保护传承、文旅融合发展的管理、监督等工作"⟩
theorem rule_16e515d3cf45_5 (x : Record) :
    assess check_16e515d3cf45_5 x = .missing ↔
      x.inScope check_16e515d3cf45_5.office check_16e515d3cf45_5.matter = .yes ∧
      allocation check_16e515d3cf45_5 x = .yes ∧ x.performed check_16e515d3cf45_5.office check_16e515d3cf45_5.matter = .no :=
  missing_iff _ _
example : tests check_16e515d3cf45_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第五条（节选）　特种设备安全监督主管部门负责本行政区域内电梯安全监督管理。
直接负责事项
-/
def check_21708708c562_5 : Rule := ⟨.direct, "特种设备安全监督主管部门", "本行政区域内电梯安全监督管理"⟩
theorem rule_21708708c562_5 (x : Record) :
    assess check_21708708c562_5 x = .missing ↔
      x.inScope check_21708708c562_5.office check_21708708c562_5.matter = .yes ∧
      allocation check_21708708c562_5 x = .yes ∧ x.performed check_21708708c562_5.office check_21708708c562_5.matter = .no :=
  missing_iff _ _
example : tests check_21708708c562_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
