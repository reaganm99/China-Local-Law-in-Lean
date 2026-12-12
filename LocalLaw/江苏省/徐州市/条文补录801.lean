import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第三条（节选）　市人民政府相关主管部门按照各自职责，负责风景区的有关监督管理工作。
职责分工事项
-/
def check_1cd05361d3a9_3 : Rule := ⟨.allocated, "市人民政府相关主管部门", "负责风景区的有关监督管理工作"⟩
theorem rule_1cd05361d3a9_3 (x : Record) :
    assess check_1cd05361d3a9_3 x = .missing ↔
      x.inScope check_1cd05361d3a9_3.office check_1cd05361d3a9_3.matter = .yes ∧
      allocation check_1cd05361d3a9_3 x = .yes ∧ x.performed check_1cd05361d3a9_3.office check_1cd05361d3a9_3.matter = .no :=
  missing_iff _ _
example : tests check_1cd05361d3a9_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第四条（节选）　市、县（市）、区物业管理主管部门负责本行政区域内住宅物业管理活动的监督管理。
直接负责事项
-/
def check_80715d826da0_4 : Rule := ⟨.direct, "市、县（市）、区物业管理主管部门", "本行政区域内住宅物业管理活动的监督管理"⟩
theorem rule_80715d826da0_4 (x : Record) :
    assess check_80715d826da0_4 x = .missing ↔
      x.inScope check_80715d826da0_4.office check_80715d826da0_4.matter = .yes ∧
      allocation check_80715d826da0_4 x = .yes ∧ x.performed check_80715d826da0_4.office check_80715d826da0_4.matter = .no :=
  missing_iff _ _
example : tests check_80715d826da0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第五条（节选）　市、县（市）、区城市管理行政主管部门负责本行政区域内停车场管理工作。
直接负责事项
-/
def check_afc6089e8fc8_5 : Rule := ⟨.direct, "市、县（市）、区城市管理行政主管部门", "本行政区域内停车场管理工作"⟩
theorem rule_afc6089e8fc8_5 (x : Record) :
    assess check_afc6089e8fc8_5 x = .missing ↔
      x.inScope check_afc6089e8fc8_5.office check_afc6089e8fc8_5.matter = .yes ∧
      allocation check_afc6089e8fc8_5 x = .yes ∧ x.performed check_afc6089e8fc8_5.office check_afc6089e8fc8_5.matter = .no :=
  missing_iff _ _
example : tests check_afc6089e8fc8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第四条（节选）　市、县（市）、区人民政府体育主管部门负责本行政区域内公共体育设施的监督管理工作。
直接负责事项
-/
def check_92fbde378dae_4 : Rule := ⟨.direct, "市、县（市）、区人民政府体育主管部门", "本行政区域内公共体育设施的监督管理工作"⟩
theorem rule_92fbde378dae_4 (x : Record) :
    assess check_92fbde378dae_4 x = .missing ↔
      x.inScope check_92fbde378dae_4.office check_92fbde378dae_4.matter = .yes ∧
      allocation check_92fbde378dae_4 x = .yes ∧ x.performed check_92fbde378dae_4.office check_92fbde378dae_4.matter = .no :=
  missing_iff _ _
example : tests check_92fbde378dae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第三条（节选）　公安、交通、应急管理等有关部门应当按照各自职责，做好农业机械安全监督管理相关工作。
职责分工事项
-/
def check_98023ace6ed6_3 : Rule := ⟨.allocated, "公安、交通、应急管理等有关部门", "做好农业机械安全监督管理相关工作"⟩
theorem rule_98023ace6ed6_3 (x : Record) :
    assess check_98023ace6ed6_3 x = .missing ↔
      x.inScope check_98023ace6ed6_3.office check_98023ace6ed6_3.matter = .yes ∧
      allocation check_98023ace6ed6_3 x = .yes ∧ x.performed check_98023ace6ed6_3.office check_98023ace6ed6_3.matter = .no :=
  missing_iff _ _
example : tests check_98023ace6ed6_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十三条（节选）　交通运输主管部门负责检测站点维护、管理和检测称重等。
直接负责事项
-/
def check_80198ae73d36_13 : Rule := ⟨.direct, "交通运输主管部门", "检测站点维护、管理和检测称重等"⟩
theorem rule_80198ae73d36_13 (x : Record) :
    assess check_80198ae73d36_13 x = .missing ↔
      x.inScope check_80198ae73d36_13.office check_80198ae73d36_13.matter = .yes ∧
      allocation check_80198ae73d36_13 x = .yes ∧ x.performed check_80198ae73d36_13.office check_80198ae73d36_13.matter = .no :=
  missing_iff _ _
example : tests check_80198ae73d36_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第五条（节选）　其他有关部门按照各自职责，共同做好出租汽车客运的监督管理工作。
职责分工事项
-/
def check_c6581baf50d3_5 : Rule := ⟨.allocated, "其他有关部门", "共同做好出租汽车客运的监督管理工作"⟩
theorem rule_c6581baf50d3_5 (x : Record) :
    assess check_c6581baf50d3_5 x = .missing ↔
      x.inScope check_c6581baf50d3_5.office check_c6581baf50d3_5.matter = .yes ∧
      allocation check_c6581baf50d3_5 x = .yes ∧ x.performed check_c6581baf50d3_5.office check_c6581baf50d3_5.matter = .no :=
  missing_iff _ _
example : tests check_c6581baf50d3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五条（节选）　住房和城乡建设部门负责历史建筑调查、测绘建档和监督管理等工作；
直接负责事项
-/
def check_ce53811ab09c_5 : Rule := ⟨.direct, "住房和城乡建设部门", "历史建筑调查、测绘建档和监督管理等工作"⟩
theorem rule_ce53811ab09c_5 (x : Record) :
    assess check_ce53811ab09c_5 x = .missing ↔
      x.inScope check_ce53811ab09c_5.office check_ce53811ab09c_5.matter = .yes ∧
      allocation check_ce53811ab09c_5 x = .yes ∧ x.performed check_ce53811ab09c_5.office check_ce53811ab09c_5.matter = .no :=
  missing_iff _ _
example : tests check_ce53811ab09c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第三条（节选）　市、县（市）、铜山区、贾汪区人民政府水行政主管部门负责本行政区域内地下水资源的统一监督与管理工作。
直接负责事项
-/
def check_72edbd6f5322_3 : Rule := ⟨.direct, "市、县（市）、铜山区、贾汪区人民政府水行政主管部门", "本行政区域内地下水资源的统一监督与管理工作"⟩
theorem rule_72edbd6f5322_3 (x : Record) :
    assess check_72edbd6f5322_3 x = .missing ↔
      x.inScope check_72edbd6f5322_3.office check_72edbd6f5322_3.matter = .yes ∧
      allocation check_72edbd6f5322_3 x = .yes ∧ x.performed check_72edbd6f5322_3.office check_72edbd6f5322_3.matter = .no :=
  missing_iff _ _
example : tests check_72edbd6f5322_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第四条（节选）　市民政部门负责全市地名管理工作。
直接负责事项
-/
def check_9d4a8e95732d_4 : Rule := ⟨.direct, "市民政部门", "全市地名管理工作"⟩
theorem rule_9d4a8e95732d_4 (x : Record) :
    assess check_9d4a8e95732d_4 x = .missing ↔
      x.inScope check_9d4a8e95732d_4.office check_9d4a8e95732d_4.matter = .yes ∧
      allocation check_9d4a8e95732d_4 x = .yes ∧ x.performed check_9d4a8e95732d_4.office check_9d4a8e95732d_4.matter = .no :=
  missing_iff _ _
example : tests check_9d4a8e95732d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第六条（节选）　镇人民政府负责本行政区域内供水工作的组织、协调和指导。
直接负责事项
-/
def check_150bbff7aa16_6 : Rule := ⟨.direct, "镇人民政府", "本行政区域内供水工作的组织、协调和指导"⟩
theorem rule_150bbff7aa16_6 (x : Record) :
    assess check_150bbff7aa16_6 x = .missing ↔
      x.inScope check_150bbff7aa16_6.office check_150bbff7aa16_6.matter = .yes ∧
      allocation check_150bbff7aa16_6 x = .yes ∧ x.performed check_150bbff7aa16_6.office check_150bbff7aa16_6.matter = .no :=
  missing_iff _ _
example : tests check_150bbff7aa16_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四条（节选）　其他有关部门按照各自职责，共同做好城乡规划的相关工作。
职责分工事项
-/
def check_759c76a728db_4 : Rule := ⟨.allocated, "其他有关部门", "共同做好城乡规划的相关工作"⟩
theorem rule_759c76a728db_4 (x : Record) :
    assess check_759c76a728db_4 x = .missing ↔
      x.inScope check_759c76a728db_4.office check_759c76a728db_4.matter = .yes ∧
      allocation check_759c76a728db_4 x = .yes ∧ x.performed check_759c76a728db_4.office check_759c76a728db_4.matter = .no :=
  missing_iff _ _
example : tests check_759c76a728db_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第六条（节选）　住房和城乡建设主管部门负责城市地下房屋建筑和市政基础设施建设的监督管理工作。
直接负责事项
-/
def check_54790fd5b64a_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "城市地下房屋建筑和市政基础设施建设的监督管理工作"⟩
theorem rule_54790fd5b64a_6 (x : Record) :
    assess check_54790fd5b64a_6 x = .missing ↔
      x.inScope check_54790fd5b64a_6.office check_54790fd5b64a_6.matter = .yes ∧
      allocation check_54790fd5b64a_6 x = .yes ∧ x.performed check_54790fd5b64a_6.office check_54790fd5b64a_6.matter = .no :=
  missing_iff _ _
example : tests check_54790fd5b64a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第四条（节选）　市、区人民政府其他主管部门应当按照各自职责，做好城市建筑外立面监督管理的相关工作。
职责分工事项
-/
def check_c7341430f932_4 : Rule := ⟨.allocated, "市、区人民政府其他主管部门", "做好城市建筑外立面监督管理的相关工作"⟩
theorem rule_c7341430f932_4 (x : Record) :
    assess check_c7341430f932_4 x = .missing ↔
      x.inScope check_c7341430f932_4.office check_c7341430f932_4.matter = .yes ∧
      allocation check_c7341430f932_4 x = .yes ∧ x.performed check_c7341430f932_4.office check_c7341430f932_4.matter = .no :=
  missing_iff _ _
example : tests check_c7341430f932_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第三条（节选）　市、铜山区、贾汪区园林绿化主管部门负责本辖区内城市绿化工作。
直接负责事项
-/
def check_8d4a2f4ec2d1_3 : Rule := ⟨.direct, "市、铜山区、贾汪区园林绿化主管部门", "本辖区内城市绿化工作"⟩
theorem rule_8d4a2f4ec2d1_3 (x : Record) :
    assess check_8d4a2f4ec2d1_3 x = .missing ↔
      x.inScope check_8d4a2f4ec2d1_3.office check_8d4a2f4ec2d1_3.matter = .yes ∧
      allocation check_8d4a2f4ec2d1_3 x = .yes ∧ x.performed check_8d4a2f4ec2d1_3.office check_8d4a2f4ec2d1_3.matter = .no :=
  missing_iff _ _
example : tests check_8d4a2f4ec2d1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第三条（节选）　自然资源和规划、城市管理、水务、交通运输等部门按照各自的职责，共同做好重点绿地保护工作。
职责分工事项
-/
def check_5cc5a206a9e2_3 : Rule := ⟨.allocated, "自然资源和规划、城市管理、水务、交通运输等部门", "共同做好重点绿地保护工作"⟩
theorem rule_5cc5a206a9e2_3 (x : Record) :
    assess check_5cc5a206a9e2_3 x = .missing ↔
      x.inScope check_5cc5a206a9e2_3.office check_5cc5a206a9e2_3.matter = .yes ∧
      allocation check_5cc5a206a9e2_3 x = .yes ∧ x.performed check_5cc5a206a9e2_3.office check_5cc5a206a9e2_3.matter = .no :=
  missing_iff _ _
example : tests check_5cc5a206a9e2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第五条（节选）　市、县（市）、区教育主管部门负责本行政区域内基础教育促进的综合协调和组织实施。
直接负责事项
-/
def check_66676db82969_5 : Rule := ⟨.direct, "市、县（市）、区教育主管部门", "本行政区域内基础教育促进的综合协调和组织实施"⟩
theorem rule_66676db82969_5 (x : Record) :
    assess check_66676db82969_5 x = .missing ↔
      x.inScope check_66676db82969_5.office check_66676db82969_5.matter = .yes ∧
      allocation check_66676db82969_5 x = .yes ∧ x.performed check_66676db82969_5.office check_66676db82969_5.matter = .no :=
  missing_iff _ _
example : tests check_66676db82969_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第六条（节选）　其他有关行业、领域的主管部门在各自的职责范围内依法对有关行业、领域的安全生产工作实施监督管理；
职责分工事项
-/
def check_5de143724a26_6 : Rule := ⟨.allocated, "其他有关行业、领域的主管部门", "依法对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_5de143724a26_6 (x : Record) :
    assess check_5de143724a26_6 x = .missing ↔
      x.inScope check_5de143724a26_6.office check_5de143724a26_6.matter = .yes ∧
      allocation check_5de143724a26_6 x = .yes ∧ x.performed check_5de143724a26_6.office check_5de143724a26_6.matter = .no :=
  missing_iff _ _
example : tests check_5de143724a26_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十八条（节选）　负有安全生产监督管理职责的部门在各自职责范围内，做好有关行业、领域的生产安全事故应急救援工作。
职责分工事项
-/
def check_5de143724a26_38 : Rule := ⟨.allocated, "负有安全生产监督管理职责的部门", "做好有关行业、领域的生产安全事故应急救援工作"⟩
theorem rule_5de143724a26_38 (x : Record) :
    assess check_5de143724a26_38 x = .missing ↔
      x.inScope check_5de143724a26_38.office check_5de143724a26_38.matter = .yes ∧
      allocation check_5de143724a26_38 x = .yes ∧ x.performed check_5de143724a26_38.office check_5de143724a26_38.matter = .no :=
  missing_iff _ _
example : tests check_5de143724a26_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第五条（节选）　市、县（市、区）人民政府其他部门应当按照各自职责共同做好市容和环境卫生管理相关工作。
职责分工事项
-/
def check_8f2932b79cb1_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他部门", "共同做好市容和环境卫生管理相关工作"⟩
theorem rule_8f2932b79cb1_5 (x : Record) :
    assess check_8f2932b79cb1_5 x = .missing ↔
      x.inScope check_8f2932b79cb1_5.office check_8f2932b79cb1_5.matter = .yes ∧
      allocation check_8f2932b79cb1_5 x = .yes ∧ x.performed check_8f2932b79cb1_5.office check_8f2932b79cb1_5.matter = .no :=
  missing_iff _ _
example : tests check_8f2932b79cb1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第四条（节选）　自然资源和规划、公安、市场监督管理、消防救援、生态环境、城市管理、应急管理等相关部门按照各自职责，做好建筑装饰装修的监督管理工作。
职责分工事项
-/
def check_b363c780c26b_4 : Rule := ⟨.allocated, "自然资源和规划、公安、市场监督管理、消防救援、生态环境、城市管理、应急管理等相关部门", "做好建筑装饰装修的监督管理工作"⟩
theorem rule_b363c780c26b_4 (x : Record) :
    assess check_b363c780c26b_4 x = .missing ↔
      x.inScope check_b363c780c26b_4.office check_b363c780c26b_4.matter = .yes ∧
      allocation check_b363c780c26b_4 x = .yes ∧ x.performed check_b363c780c26b_4.office check_b363c780c26b_4.matter = .no :=
  missing_iff _ _
example : tests check_b363c780c26b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第五条（节选）　市邮政管理部门负责本市行政区域内快递业监督管理工作。
直接负责事项
-/
def check_6d93102ff9e3_5 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内快递业监督管理工作"⟩
theorem rule_6d93102ff9e3_5 (x : Record) :
    assess check_6d93102ff9e3_5 x = .missing ↔
      x.inScope check_6d93102ff9e3_5.office check_6d93102ff9e3_5.matter = .yes ∧
      allocation check_6d93102ff9e3_5 x = .yes ∧ x.performed check_6d93102ff9e3_5.office check_6d93102ff9e3_5.matter = .no :=
  missing_iff _ _
example : tests check_6d93102ff9e3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第四条（节选）　市人民政府负责统筹协调本市房屋使用安全管理工作。
直接负责事项
-/
def check_63d14417e4a3_4 : Rule := ⟨.direct, "市人民政府", "统筹协调本市房屋使用安全管理工作"⟩
theorem rule_63d14417e4a3_4 (x : Record) :
    assess check_63d14417e4a3_4 x = .missing ↔
      x.inScope check_63d14417e4a3_4.office check_63d14417e4a3_4.matter = .yes ∧
      allocation check_63d14417e4a3_4 x = .yes ∧ x.performed check_63d14417e4a3_4.office check_63d14417e4a3_4.matter = .no :=
  missing_iff _ _
example : tests check_63d14417e4a3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十八条（节选）　建设行政主管部门负责对危险房屋治理工程涉及的设计、施工、监理等环节的监督管理。
直接负责事项
-/
def check_63d14417e4a3_38 : Rule := ⟨.direct, "建设行政主管部门", "对危险房屋治理工程涉及的设计、施工、监理等环节的监督管理"⟩
theorem rule_63d14417e4a3_38 (x : Record) :
    assess check_63d14417e4a3_38 x = .missing ↔
      x.inScope check_63d14417e4a3_38.office check_63d14417e4a3_38.matter = .yes ∧
      allocation check_63d14417e4a3_38 x = .yes ∧ x.performed check_63d14417e4a3_38.office check_63d14417e4a3_38.matter = .no :=
  missing_iff _ _
example : tests check_63d14417e4a3_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十六条（节选）　相关行业主管部门和管线施工审批部门应当按照各自职责实施监督管理。
职责分工事项
-/
def check_daf7360b461e_26 : Rule := ⟨.allocated, "相关行业主管部门和管线施工审批部门", "实施监督管理"⟩
theorem rule_daf7360b461e_26 (x : Record) :
    assess check_daf7360b461e_26 x = .missing ↔
      x.inScope check_daf7360b461e_26.office check_daf7360b461e_26.matter = .yes ∧
      allocation check_daf7360b461e_26 x = .yes ∧ x.performed check_daf7360b461e_26.office check_daf7360b461e_26.matter = .no :=
  missing_iff _ _
example : tests check_daf7360b461e_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十条（节选）　负有扬尘污染防治监督管理职责的部门应当在各自职责范围内，对开发区等各类园区管理机构、镇人民政府、街道办事处相关扬尘污染防治工作开展业务指导。
职责分工事项
-/
def check_daf7360b461e_30 : Rule := ⟨.allocated, "负有扬尘污染防治监督管理职责的部门", "对开发区等各类园区管理机构、镇人民政府、街道办事处相关扬尘污染防治工作开展业务指导"⟩
theorem rule_daf7360b461e_30 (x : Record) :
    assess check_daf7360b461e_30 x = .missing ↔
      x.inScope check_daf7360b461e_30.office check_daf7360b461e_30.matter = .yes ∧
      allocation check_daf7360b461e_30 x = .yes ∧ x.performed check_daf7360b461e_30.office check_daf7360b461e_30.matter = .no :=
  missing_iff _ _
example : tests check_daf7360b461e_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第三条（节选）　人民政府其他有关部门依照各自职责负责排水与污水处理相关工作。
职责分工事项
-/
def check_a5a38bfea25f_3 : Rule := ⟨.allocated, "人民政府其他有关部门", "负责排水与污水处理相关工作"⟩
theorem rule_a5a38bfea25f_3 (x : Record) :
    assess check_a5a38bfea25f_3 x = .missing ↔
      x.inScope check_a5a38bfea25f_3.office check_a5a38bfea25f_3.matter = .yes ∧
      allocation check_a5a38bfea25f_3 x = .yes ∧ x.performed check_a5a38bfea25f_3.office check_a5a38bfea25f_3.matter = .no :=
  missing_iff _ _
example : tests check_a5a38bfea25f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第五条（节选）　发展改革、工业和信息化、科技、市场监管、人力资源和社会保障等部门按照各自职责做好数据相关工作。
职责分工事项
-/
def check_bbd1aecc70a7_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、科技、市场监管、人力资源和社会保障等部门", "做好数据相关工作"⟩
theorem rule_bbd1aecc70a7_5 (x : Record) :
    assess check_bbd1aecc70a7_5 x = .missing ↔
      x.inScope check_bbd1aecc70a7_5.office check_bbd1aecc70a7_5.matter = .yes ∧
      allocation check_bbd1aecc70a7_5 x = .yes ∧ x.performed check_bbd1aecc70a7_5.office check_bbd1aecc70a7_5.matter = .no :=
  missing_iff _ _
example : tests check_bbd1aecc70a7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第八条（节选）　市数据主管部门负责数据专家委员会的日常联络和组织协调工作。
直接负责事项
-/
def check_bbd1aecc70a7_8 : Rule := ⟨.direct, "市数据主管部门", "数据专家委员会的日常联络和组织协调工作"⟩
theorem rule_bbd1aecc70a7_8 (x : Record) :
    assess check_bbd1aecc70a7_8 x = .missing ↔
      x.inScope check_bbd1aecc70a7_8.office check_bbd1aecc70a7_8.matter = .yes ∧
      allocation check_bbd1aecc70a7_8 x = .yes ∧ x.performed check_bbd1aecc70a7_8.office check_bbd1aecc70a7_8.matter = .no :=
  missing_iff _ _
example : tests check_bbd1aecc70a7_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第十一条（节选）　市数据主管部门负责本市公共数据目录的统一管理。
直接负责事项
-/
def check_bbd1aecc70a7_11 : Rule := ⟨.direct, "市数据主管部门", "本市公共数据目录的统一管理"⟩
theorem rule_bbd1aecc70a7_11 (x : Record) :
    assess check_bbd1aecc70a7_11 x = .missing ↔
      x.inScope check_bbd1aecc70a7_11.office check_bbd1aecc70a7_11.matter = .yes ∧
      allocation check_bbd1aecc70a7_11 x = .yes ∧ x.performed check_bbd1aecc70a7_11.office check_bbd1aecc70a7_11.matter = .no :=
  missing_iff _ _
example : tests check_bbd1aecc70a7_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四条（节选）　市旅游主管部门负责旅游综合协调机制的日常工作。
直接负责事项
-/
def check_fd78f67ece92_4 : Rule := ⟨.direct, "市旅游主管部门", "旅游综合协调机制的日常工作"⟩
theorem rule_fd78f67ece92_4 (x : Record) :
    assess check_fd78f67ece92_4 x = .missing ↔
      x.inScope check_fd78f67ece92_4.office check_fd78f67ece92_4.matter = .yes ∧
      allocation check_fd78f67ece92_4 x = .yes ∧ x.performed check_fd78f67ece92_4.office check_fd78f67ece92_4.matter = .no :=
  missing_iff _ _
example : tests check_fd78f67ece92_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第五条（节选）　市、县（市）、区旅游主管部门负责旅游业的指导协调、公共服务和监督管理工作。
直接负责事项
-/
def check_fd78f67ece92_5 : Rule := ⟨.direct, "市、县（市）、区旅游主管部门", "旅游业的指导协调、公共服务和监督管理工作"⟩
theorem rule_fd78f67ece92_5 (x : Record) :
    assess check_fd78f67ece92_5 x = .missing ↔
      x.inScope check_fd78f67ece92_5.office check_fd78f67ece92_5.matter = .yes ∧
      allocation check_fd78f67ece92_5 x = .yes ∧ x.performed check_fd78f67ece92_5.office check_fd78f67ece92_5.matter = .no :=
  missing_iff _ _
example : tests check_fd78f67ece92_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第三条（节选）　人民政府相关部门根据各自职责做好景区土地和建筑物的监督管理工作。
职责分工事项
-/
def check_60a15d8de365_3 : Rule := ⟨.allocated, "人民政府相关部门", "做好景区土地和建筑物的监督管理工作"⟩
theorem rule_60a15d8de365_3 (x : Record) :
    assess check_60a15d8de365_3 x = .missing ↔
      x.inScope check_60a15d8de365_3.office check_60a15d8de365_3.matter = .yes ∧
      allocation check_60a15d8de365_3 x = .yes ∧ x.performed check_60a15d8de365_3.office check_60a15d8de365_3.matter = .no :=
  missing_iff _ _
example : tests check_60a15d8de365_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第四条（节选）　市、县（市）、区农业农村主管部门负责监督管理本辖区内村集体经济组织的财务工作。
直接负责事项
-/
def check_430f518651dd_4 : Rule := ⟨.direct, "市、县（市）、区农业农村主管部门", "监督管理本辖区内村集体经济组织的财务工作"⟩
theorem rule_430f518651dd_4 (x : Record) :
    assess check_430f518651dd_4 x = .missing ↔
      x.inScope check_430f518651dd_4.office check_430f518651dd_4.matter = .yes ∧
      allocation check_430f518651dd_4 x = .yes ∧ x.performed check_430f518651dd_4.office check_430f518651dd_4.matter = .no :=
  missing_iff _ _
example : tests check_430f518651dd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第三条（节选）　市、县（市）、区人民政府残疾人工作委员会负责组织、协调、指导、督促相关部门做好残疾人工作。
直接负责事项
-/
def check_77dfcd2e29d2_3 : Rule := ⟨.direct, "市、县（市）、区人民政府残疾人工作委员会", "组织、协调、指导、督促相关部门做好残疾人工作"⟩
theorem rule_77dfcd2e29d2_3 (x : Record) :
    assess check_77dfcd2e29d2_3 x = .missing ↔
      x.inScope check_77dfcd2e29d2_3.office check_77dfcd2e29d2_3.matter = .yes ∧
      allocation check_77dfcd2e29d2_3 x = .yes ∧ x.performed check_77dfcd2e29d2_3.office check_77dfcd2e29d2_3.matter = .no :=
  missing_iff _ _
example : tests check_77dfcd2e29d2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第五条（节选）　其他有关部门按照各自职责做好水路交通运输管理的相关工作。
职责分工事项
-/
def check_ce61188afabf_5 : Rule := ⟨.allocated, "其他有关部门", "做好水路交通运输管理的相关工作"⟩
theorem rule_ce61188afabf_5 (x : Record) :
    assess check_ce61188afabf_5 x = .missing ↔
      x.inScope check_ce61188afabf_5.office check_ce61188afabf_5.matter = .yes ∧
      allocation check_ce61188afabf_5 x = .yes ∧ x.performed check_ce61188afabf_5.office check_ce61188afabf_5.matter = .no :=
  missing_iff _ _
example : tests check_ce61188afabf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第六条（节选）　生态环境、发展和改革、财政、自然资源和规划、交通运输、农业农村、城市管理、住房和城乡建设、文化广电和旅游等有关部门按照各自职责，做好河湖管理和保护工作。
职责分工事项
-/
def check_1e49854159e3_6 : Rule := ⟨.allocated, "生态环境、发展和改革、财政、自然资源和规划、交通运输、农业农村、城市管理、住房和城乡建设、文化广电和旅游等有关部门", "做好河湖管理和保护工作"⟩
theorem rule_1e49854159e3_6 (x : Record) :
    assess check_1e49854159e3_6 x = .missing ↔
      x.inScope check_1e49854159e3_6.office check_1e49854159e3_6.matter = .yes ∧
      allocation check_1e49854159e3_6 x = .yes ∧ x.performed check_1e49854159e3_6.office check_1e49854159e3_6.matter = .no :=
  missing_iff _ _
example : tests check_1e49854159e3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第五条（节选）　消防救援机构负责国家综合性消防救援队和政府专职消防救援队人员管理、力量调度、现场指挥和执勤训练；
直接负责事项
-/
def check_352ab8a51149_5 : Rule := ⟨.direct, "消防救援机构", "国家综合性消防救援队和政府专职消防救援队人员管理、力量调度、现场指挥和执勤训练"⟩
theorem rule_352ab8a51149_5 (x : Record) :
    assess check_352ab8a51149_5 x = .missing ↔
      x.inScope check_352ab8a51149_5.office check_352ab8a51149_5.matter = .yes ∧
      allocation check_352ab8a51149_5 x = .yes ∧ x.performed check_352ab8a51149_5.office check_352ab8a51149_5.matter = .no :=
  missing_iff _ _
example : tests check_352ab8a51149_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第八条（节选）　宣传部门负责淮海战役红色资源保护的协调指导、督促检查等工作。
直接负责事项
-/
def check_735915ceab09_8 : Rule := ⟨.direct, "宣传部门", "淮海战役红色资源保护的协调指导、督促检查等工作"⟩
theorem rule_735915ceab09_8 (x : Record) :
    assess check_735915ceab09_8 x = .missing ↔
      x.inScope check_735915ceab09_8.office check_735915ceab09_8.matter = .yes ∧
      allocation check_735915ceab09_8 x = .yes ∧ x.performed check_735915ceab09_8.office check_735915ceab09_8.matter = .no :=
  missing_iff _ _
example : tests check_735915ceab09_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第六条（节选）　县（市）、区人民政府有关部门按照各自职责，做好生活垃圾管理的相关工作。
职责分工事项
-/
def check_ccf36245318f_6 : Rule := ⟨.allocated, "县（市）、区人民政府有关部门", "做好生活垃圾管理的相关工作"⟩
theorem rule_ccf36245318f_6 (x : Record) :
    assess check_ccf36245318f_6 x = .missing ↔
      x.inScope check_ccf36245318f_6.office check_ccf36245318f_6.matter = .yes ∧
      allocation check_ccf36245318f_6 x = .yes ∧ x.performed check_ccf36245318f_6.office check_ccf36245318f_6.matter = .no :=
  missing_iff _ _
example : tests check_ccf36245318f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第四条（节选）　市、县（市、区）特种设备安全监督管理部门负责本行政区域内电梯的安全监督管理工作。
直接负责事项
-/
def check_5df0436db855_4 : Rule := ⟨.direct, "市、县（市、区）特种设备安全监督管理部门", "本行政区域内电梯的安全监督管理工作"⟩
theorem rule_5df0436db855_4 (x : Record) :
    assess check_5df0436db855_4 x = .missing ↔
      x.inScope check_5df0436db855_4.office check_5df0436db855_4.matter = .yes ∧
      allocation check_5df0436db855_4 x = .yes ∧ x.performed check_5df0436db855_4.office check_5df0436db855_4.matter = .no :=
  missing_iff _ _
example : tests check_5df0436db855_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第六条（节选）　人民政府其他部门在各自职责范围内负责质量发展相关工作。
职责分工事项
-/
def check_aa4c9ac8c224_6 : Rule := ⟨.allocated, "人民政府其他部门", "负责质量发展相关工作"⟩
theorem rule_aa4c9ac8c224_6 (x : Record) :
    assess check_aa4c9ac8c224_6 x = .missing ↔
      x.inScope check_aa4c9ac8c224_6.office check_aa4c9ac8c224_6.matter = .yes ∧
      allocation check_aa4c9ac8c224_6 x = .yes ∧ x.performed check_aa4c9ac8c224_6.office check_aa4c9ac8c224_6.matter = .no :=
  missing_iff _ _
example : tests check_aa4c9ac8c224_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第五条（节选）　住房和城乡建设主管部门负责轨道交通建设的监督管理工作。
直接负责事项
-/
def check_9394495c249c_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "轨道交通建设的监督管理工作"⟩
theorem rule_9394495c249c_5 (x : Record) :
    assess check_9394495c249c_5 x = .missing ↔
      x.inScope check_9394495c249c_5.office check_9394495c249c_5.matter = .yes ∧
      allocation check_9394495c249c_5 x = .yes ∧ x.performed check_9394495c249c_5.office check_9394495c249c_5.matter = .no :=
  missing_iff _ _
example : tests check_9394495c249c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第五条（节选）　自然资源和规划部门负责骆马湖区域林地和湿地生态保护与修复的监督管理工作。
直接负责事项
-/
def check_1933e621584d_5 : Rule := ⟨.direct, "自然资源和规划部门", "骆马湖区域林地和湿地生态保护与修复的监督管理工作"⟩
theorem rule_1933e621584d_5 (x : Record) :
    assess check_1933e621584d_5 x = .missing ↔
      x.inScope check_1933e621584d_5.office check_1933e621584d_5.matter = .yes ∧
      allocation check_1933e621584d_5 x = .yes ∧ x.performed check_1933e621584d_5.office check_1933e621584d_5.matter = .no :=
  missing_iff _ _
example : tests check_1933e621584d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第四条（节选）　发展改革、应急管理、农业农村、城市管理、民政、文化广电和旅游、市场监督管理等相关部门按照各自职责做好观音机场净空和电磁环境保护工作。
职责分工事项
-/
def check_7d45c635e10f_4 : Rule := ⟨.allocated, "发展改革、应急管理、农业农村、城市管理、民政、文化广电和旅游、市场监督管理等相关部门", "做好观音机场净空和电磁环境保护工作"⟩
theorem rule_7d45c635e10f_4 (x : Record) :
    assess check_7d45c635e10f_4 x = .missing ↔
      x.inScope check_7d45c635e10f_4.office check_7d45c635e10f_4.matter = .yes ∧
      allocation check_7d45c635e10f_4 x = .yes ∧ x.performed check_7d45c635e10f_4.office check_7d45c635e10f_4.matter = .no :=
  missing_iff _ _
example : tests check_7d45c635e10f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
