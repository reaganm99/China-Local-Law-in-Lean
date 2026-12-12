import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋和市政基础设施建设的山体保护工作。
直接负责事项
-/
def check_ff7e433215ed_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋和市政基础设施建设的山体保护工作"⟩
theorem rule_ff7e433215ed_5 (x : Record) :
    assess check_ff7e433215ed_5 x = .missing ↔
      x.inScope check_ff7e433215ed_5.office check_ff7e433215ed_5.matter = .yes ∧
      allocation check_ff7e433215ed_5 x = .yes ∧ x.performed check_ff7e433215ed_5.office check_ff7e433215ed_5.matter = .no :=
  missing_iff _ _
example : tests check_ff7e433215ed_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第七条（节选）　发展和改革、公安、财政、自然资源、住房和城乡建设、交通运输、农业农村、卫生健康、林业、民政、国有资产监管等主管部门根据各自职责，做好水库水源保护工作。
职责分工事项
-/
def check_c728bf1fa98c_7 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源、住房和城乡建设、交通运输、农业农村、卫生健康、林业、民政、国有资产监管等主管部门", "做好水库水源保护工作"⟩
theorem rule_c728bf1fa98c_7 (x : Record) :
    assess check_c728bf1fa98c_7 x = .missing ↔
      x.inScope check_c728bf1fa98c_7.office check_c728bf1fa98c_7.matter = .yes ∧
      allocation check_c728bf1fa98c_7 x = .yes ∧ x.performed check_c728bf1fa98c_7.office check_c728bf1fa98c_7.matter = .no :=
  missing_iff _ _
example : tests check_c728bf1fa98c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第五条（节选）　市城市园林绿化主管部门负责全市城市园林绿化的管理、指导、监督等工作。
直接负责事项
-/
def check_44748d93c05a_5 : Rule := ⟨.direct, "市城市园林绿化主管部门", "全市城市园林绿化的管理、指导、监督等工作"⟩
theorem rule_44748d93c05a_5 (x : Record) :
    assess check_44748d93c05a_5 x = .missing ↔
      x.inScope check_44748d93c05a_5.office check_44748d93c05a_5.matter = .yes ∧
      allocation check_44748d93c05a_5 x = .yes ∧ x.performed check_44748d93c05a_5.office check_44748d93c05a_5.matter = .no :=
  missing_iff _ _
example : tests check_44748d93c05a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第五条（节选）　市市容和环境卫生行政主管部门负责全市市容和环境卫生管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_54cd20e80166_5 : Rule := ⟨.direct, "市市容和环境卫生行政主管部门", "全市市容和环境卫生管理工作的组织、协调、指导和监督"⟩
theorem rule_54cd20e80166_5 (x : Record) :
    assess check_54cd20e80166_5 x = .missing ↔
      x.inScope check_54cd20e80166_5.office check_54cd20e80166_5.matter = .yes ∧
      allocation check_54cd20e80166_5 x = .yes ∧ x.performed check_54cd20e80166_5.office check_54cd20e80166_5.matter = .no :=
  missing_iff _ _
example : tests check_54cd20e80166_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第六条（节选）　县（市、区）城市管理行政执法部门负责本辖区内的市容和环境卫生综合执法工作。
直接负责事项
-/
def check_54cd20e80166_6 : Rule := ⟨.direct, "县（市、区）城市管理行政执法部门", "本辖区内的市容和环境卫生综合执法工作"⟩
theorem rule_54cd20e80166_6 (x : Record) :
    assess check_54cd20e80166_6 x = .missing ↔
      x.inScope check_54cd20e80166_6.office check_54cd20e80166_6.matter = .yes ∧
      allocation check_54cd20e80166_6 x = .yes ∧ x.performed check_54cd20e80166_6.office check_54cd20e80166_6.matter = .no :=
  missing_iff _ _
example : tests check_54cd20e80166_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋建筑和市政基础设施建设工地扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_51ba0741494a_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑和市政基础设施建设工地扬尘污染防治的监督管理工作"⟩
theorem rule_51ba0741494a_5 (x : Record) :
    assess check_51ba0741494a_5 x = .missing ↔
      x.inScope check_51ba0741494a_5.office check_51ba0741494a_5.matter = .yes ∧
      allocation check_51ba0741494a_5 x = .yes ∧ x.performed check_51ba0741494a_5.office check_51ba0741494a_5.matter = .no :=
  missing_iff _ _
example : tests check_51ba0741494a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第五条（节选）　市、县（市、区）城市管理主管部门负责海绵城市规划建设管理工作的组织实施、综合协调、考核评估。
直接负责事项
-/
def check_53a1c2d03c6e_5 : Rule := ⟨.direct, "市、县（市、区）城市管理主管部门", "海绵城市规划建设管理工作的组织实施、综合协调、考核评估"⟩
theorem rule_53a1c2d03c6e_5 (x : Record) :
    assess check_53a1c2d03c6e_5 x = .missing ↔
      x.inScope check_53a1c2d03c6e_5.office check_53a1c2d03c6e_5.matter = .yes ∧
      allocation check_53a1c2d03c6e_5 x = .yes ∧ x.performed check_53a1c2d03c6e_5.office check_53a1c2d03c6e_5.matter = .no :=
  missing_iff _ _
example : tests check_53a1c2d03c6e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
