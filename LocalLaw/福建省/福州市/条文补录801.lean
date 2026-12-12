import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十五条（节选）　市、县（市、区）人民政府负责组织教育、劳动和社会保障、公安、卫生、安全生产监督等有关部门对学生伤害事故进行救援和调查处理。
直接负责事项
-/
def check_0db562e02bfe_15 : Rule := ⟨.direct, "市、县（市、区）人民政府", "组织教育、劳动和社会保障、公安、卫生、安全生产监督等有关部门对学生伤害事故进行救援和调查处理"⟩
theorem rule_0db562e02bfe_15 (x : Record) :
    assess check_0db562e02bfe_15 x = .missing ↔
      x.inScope check_0db562e02bfe_15.office check_0db562e02bfe_15.matter = .yes ∧
      allocation check_0db562e02bfe_15 x = .yes ∧ x.performed check_0db562e02bfe_15.office check_0db562e02bfe_15.matter = .no :=
  missing_iff _ _
example : tests check_0db562e02bfe_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第五条（节选）　市人大常委会代表工作机构负责代表建议、批评和意见的受理、交办、督办等具体工作。
直接负责事项
-/
def check_a35e949f4005_5 : Rule := ⟨.direct, "市人大常委会代表工作机构", "代表建议、批评和意见的受理、交办、督办等具体工作"⟩
theorem rule_a35e949f4005_5 (x : Record) :
    assess check_a35e949f4005_5 x = .missing ↔
      x.inScope check_a35e949f4005_5.office check_a35e949f4005_5.matter = .yes ∧
      allocation check_a35e949f4005_5 x = .yes ∧ x.performed check_a35e949f4005_5.office check_a35e949f4005_5.matter = .no :=
  missing_iff _ _
example : tests check_a35e949f4005_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文节选
第四条（节选）　市人民防空主管部门负责本市行政区域警报设施的管理工作。
直接负责事项
-/
def check_1e290012bfb2_4 : Rule := ⟨.direct, "市人民防空主管部门", "本市行政区域警报设施的管理工作"⟩
theorem rule_1e290012bfb2_4 (x : Record) :
    assess check_1e290012bfb2_4 x = .missing ↔
      x.inScope check_1e290012bfb2_4.office check_1e290012bfb2_4.matter = .yes ∧
      allocation check_1e290012bfb2_4 x = .yes ∧ x.performed check_1e290012bfb2_4.office check_1e290012bfb2_4.matter = .no :=
  missing_iff _ _
example : tests check_1e290012bfb2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第五条（节选）　财政、审计、不动产登记等部门按照各自职责，共同做好住宅专项维修资金管理相关工作。
职责分工事项
-/
def check_a7b399073dfb_5 : Rule := ⟨.allocated, "财政、审计、不动产登记等部门", "共同做好住宅专项维修资金管理相关工作"⟩
theorem rule_a7b399073dfb_5 (x : Record) :
    assess check_a7b399073dfb_5 x = .missing ↔
      x.inScope check_a7b399073dfb_5.office check_a7b399073dfb_5.matter = .yes ∧
      allocation check_a7b399073dfb_5 x = .yes ∧ x.performed check_a7b399073dfb_5.office check_a7b399073dfb_5.matter = .no :=
  missing_iff _ _
example : tests check_a7b399073dfb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第五条（节选）　市园林绿化主管部门负责全市园林绿化管理工作。
直接负责事项
-/
def check_29311054c9b5_5 : Rule := ⟨.direct, "市园林绿化主管部门", "全市园林绿化管理工作"⟩
theorem rule_29311054c9b5_5 (x : Record) :
    assess check_29311054c9b5_5 x = .missing ↔
      x.inScope check_29311054c9b5_5.office check_29311054c9b5_5.matter = .yes ∧
      allocation check_29311054c9b5_5 x = .yes ∧ x.performed check_29311054c9b5_5.office check_29311054c9b5_5.matter = .no :=
  missing_iff _ _
example : tests check_29311054c9b5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第五条（节选）　县（市）城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_563a7d952d40_5 : Rule := ⟨.direct, "县（市）城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_563a7d952d40_5 (x : Record) :
    assess check_563a7d952d40_5 x = .missing ↔
      x.inScope check_563a7d952d40_5.office check_563a7d952d40_5.matter = .yes ∧
      allocation check_563a7d952d40_5 x = .yes ∧ x.performed check_563a7d952d40_5.office check_563a7d952d40_5.matter = .no :=
  missing_iff _ _
example : tests check_563a7d952d40_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第四条（节选）　规划、水利、环保、房管、公安、卫生、价格等有关部门应当在各自职责范围内负责实施本办法。
职责分工事项
-/
def check_d57f67a8d2c5_4 : Rule := ⟨.allocated, "规划、水利、环保、房管、公安、卫生、价格等有关部门", "负责实施本办法"⟩
theorem rule_d57f67a8d2c5_4 (x : Record) :
    assess check_d57f67a8d2c5_4 x = .missing ↔
      x.inScope check_d57f67a8d2c5_4.office check_d57f67a8d2c5_4.matter = .yes ∧
      allocation check_d57f67a8d2c5_4 x = .yes ∧ x.performed check_d57f67a8d2c5_4.office check_d57f67a8d2c5_4.matter = .no :=
  missing_iff _ _
example : tests check_d57f67a8d2c5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第四条（节选）　公园管理机构负责公园的日常管理工作；
直接负责事项
-/
def check_db2744900f6b_4 : Rule := ⟨.direct, "公园管理机构", "公园的日常管理工作"⟩
theorem rule_db2744900f6b_4 (x : Record) :
    assess check_db2744900f6b_4 x = .missing ↔
      x.inScope check_db2744900f6b_4.office check_db2744900f6b_4.matter = .yes ∧
      allocation check_db2744900f6b_4 x = .yes ∧ x.performed check_db2744900f6b_4.office check_db2744900f6b_4.matter = .no :=
  missing_iff _ _
example : tests check_db2744900f6b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第六条（节选）　自然资源和规划、园林绿化、水利、生态环境、城市管理、交通运输、文化和旅游等有关主管部门在各自职责范围内承担城市内河的监督管理职责。
职责分工事项
-/
def check_4b6be2c98b9b_6 : Rule := ⟨.allocated, "自然资源和规划、园林绿化、水利、生态环境、城市管理、交通运输、文化和旅游等有关主管部门", "承担城市内河的监督管理职责"⟩
theorem rule_4b6be2c98b9b_6 (x : Record) :
    assess check_4b6be2c98b9b_6 x = .missing ↔
      x.inScope check_4b6be2c98b9b_6.office check_4b6be2c98b9b_6.matter = .yes ∧
      allocation check_4b6be2c98b9b_6 x = .yes ∧ x.performed check_4b6be2c98b9b_6.office check_4b6be2c98b9b_6.matter = .no :=
  missing_iff _ _
example : tests check_4b6be2c98b9b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第五条（节选）　发展和改革、工业和信息化、城乡建设、自然资源和规划、公安机关交通管理、城市管理、市场监督管理、交通运输、气象等有关部门应当按照各自职责分工，做好大气污染防治的监督管理工作。
职责分工事项
-/
def check_d6b2df6b6a33_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、城乡建设、自然资源和规划、公安机关交通管理、城市管理、市场监督管理、交通运输、气象等有关部门", "做好大气污染防治的监督管理工作"⟩
theorem rule_d6b2df6b6a33_5 (x : Record) :
    assess check_d6b2df6b6a33_5 x = .missing ↔
      x.inScope check_d6b2df6b6a33_5.office check_d6b2df6b6a33_5.matter = .yes ∧
      allocation check_d6b2df6b6a33_5 x = .yes ∧ x.performed check_d6b2df6b6a33_5.office check_d6b2df6b6a33_5.matter = .no :=
  missing_iff _ _
example : tests check_d6b2df6b6a33_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第三条（节选）　市市容和环境卫生行政主管部门负责本办法的组织实施；
直接负责事项
-/
def check_37220ab34002_3 : Rule := ⟨.direct, "市市容和环境卫生行政主管部门", "本办法的组织实施"⟩
theorem rule_37220ab34002_3 (x : Record) :
    assess check_37220ab34002_3 x = .missing ↔
      x.inScope check_37220ab34002_3.office check_37220ab34002_3.matter = .yes ∧
      allocation check_37220ab34002_3 x = .yes ∧ x.performed check_37220ab34002_3.office check_37220ab34002_3.matter = .no :=
  missing_iff _ _
example : tests check_37220ab34002_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第三条（节选）　规划、建设、公安等有关行政主管部门按照各自职责，协同实施本规定。
职责分工事项
-/
def check_30e244866e2f_3 : Rule := ⟨.allocated, "规划、建设、公安等有关行政主管部门", "协同实施本规定"⟩
theorem rule_30e244866e2f_3 (x : Record) :
    assess check_30e244866e2f_3 x = .missing ↔
      x.inScope check_30e244866e2f_3.office check_30e244866e2f_3.matter = .yes ∧
      allocation check_30e244866e2f_3 x = .yes ∧ x.performed check_30e244866e2f_3.office check_30e244866e2f_3.matter = .no :=
  missing_iff _ _
example : tests check_30e244866e2f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第三条（节选）　公安机关交通管理部门负责建筑垃圾运输车辆道路交通安全的管理工作。
直接负责事项
-/
def check_f4ed72f05a64_3 : Rule := ⟨.direct, "公安机关交通管理部门", "建筑垃圾运输车辆道路交通安全的管理工作"⟩
theorem rule_f4ed72f05a64_3 (x : Record) :
    assess check_f4ed72f05a64_3 x = .missing ↔
      x.inScope check_f4ed72f05a64_3.office check_f4ed72f05a64_3.matter = .yes ∧
      allocation check_f4ed72f05a64_3 x = .yes ∧ x.performed check_f4ed72f05a64_3.office check_f4ed72f05a64_3.matter = .no :=
  missing_iff _ _
example : tests check_f4ed72f05a64_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第六条（节选）　公安、工商、人力资源和社会保障、城市管理等部门应当在各自职责范围内，对志愿服务活动给予支持和保障。
职责分工事项
-/
def check_7493a0f21be0_6 : Rule := ⟨.allocated, "公安、工商、人力资源和社会保障、城市管理等部门", "对志愿服务活动给予支持和保障"⟩
theorem rule_7493a0f21be0_6 (x : Record) :
    assess check_7493a0f21be0_6 x = .missing ↔
      x.inScope check_7493a0f21be0_6.office check_7493a0f21be0_6.matter = .yes ∧
      allocation check_7493a0f21be0_6 x = .yes ∧ x.performed check_7493a0f21be0_6.office check_7493a0f21be0_6.matter = .no :=
  missing_iff _ _
example : tests check_7493a0f21be0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第五条（节选）　市建设行政主管部门负责户外广告设置的监督管理、综合协调工作。
直接负责事项
-/
def check_b3f0046e0a4e_5 : Rule := ⟨.direct, "市建设行政主管部门", "户外广告设置的监督管理、综合协调工作"⟩
theorem rule_b3f0046e0a4e_5 (x : Record) :
    assess check_b3f0046e0a4e_5 x = .missing ↔
      x.inScope check_b3f0046e0a4e_5.office check_b3f0046e0a4e_5.matter = .yes ∧
      allocation check_b3f0046e0a4e_5 x = .yes ∧ x.performed check_b3f0046e0a4e_5.office check_b3f0046e0a4e_5.matter = .no :=
  missing_iff _ _
example : tests check_b3f0046e0a4e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第六条（节选）　自然资源和规划、园林绿化、林业、公安、文化和旅游、民族与宗教等部门在各自的职责范围内做好摩崖石刻保护工作。
职责分工事项
-/
def check_f727615c6232_6 : Rule := ⟨.allocated, "自然资源和规划、园林绿化、林业、公安、文化和旅游、民族与宗教等部门", "做好摩崖石刻保护工作"⟩
theorem rule_f727615c6232_6 (x : Record) :
    assess check_f727615c6232_6 x = .missing ↔
      x.inScope check_f727615c6232_6.office check_f727615c6232_6.matter = .yes ∧
      allocation check_f727615c6232_6 x = .yes ∧ x.performed check_f727615c6232_6.office check_f727615c6232_6.matter = .no :=
  missing_iff _ _
example : tests check_f727615c6232_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_f90cb62a7e56_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_f90cb62a7e56_6 (x : Record) :
    assess check_f90cb62a7e56_6 x = .missing ↔
      x.inScope check_f90cb62a7e56_6.office check_f90cb62a7e56_6.matter = .yes ∧
      allocation check_f90cb62a7e56_6 x = .yes ∧ x.performed check_f90cb62a7e56_6.office check_f90cb62a7e56_6.matter = .no :=
  missing_iff _ _
example : tests check_f90cb62a7e56_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第四条（节选）　市、县（市、区）应急管理部门负责做好重点单位气象灾害防御的综合监督管理工作。
直接负责事项
-/
def check_f0340ce2a788_4 : Rule := ⟨.direct, "市、县（市、区）应急管理部门", "做好重点单位气象灾害防御的综合监督管理工作"⟩
theorem rule_f0340ce2a788_4 (x : Record) :
    assess check_f0340ce2a788_4 x = .missing ↔
      x.inScope check_f0340ce2a788_4.office check_f0340ce2a788_4.matter = .yes ∧
      allocation check_f0340ce2a788_4 x = .yes ∧ x.performed check_f0340ce2a788_4.office check_f0340ce2a788_4.matter = .no :=
  missing_iff _ _
example : tests check_f0340ce2a788_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第四条（节选）　福州市水行政主管部门负责本市水工程的统一管理工作。
直接负责事项
-/
def check_2a1923a44b40_4 : Rule := ⟨.direct, "福州市水行政主管部门", "本市水工程的统一管理工作"⟩
theorem rule_2a1923a44b40_4 (x : Record) :
    assess check_2a1923a44b40_4 x = .missing ↔
      x.inScope check_2a1923a44b40_4.office check_2a1923a44b40_4.matter = .yes ∧
      allocation check_2a1923a44b40_4 x = .yes ∧ x.performed check_2a1923a44b40_4.office check_2a1923a44b40_4.matter = .no :=
  missing_iff _ _
example : tests check_2a1923a44b40_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第五条（节选）　市、县（市、区）文物行政主管部门负责具体实施本行政区域内海丝史迹的保护、监督与管理工作。
直接负责事项
-/
def check_04200050cec4_5 : Rule := ⟨.direct, "市、县（市、区）文物行政主管部门", "具体实施本行政区域内海丝史迹的保护、监督与管理工作"⟩
theorem rule_04200050cec4_5 (x : Record) :
    assess check_04200050cec4_5 x = .missing ↔
      x.inScope check_04200050cec4_5.office check_04200050cec4_5.matter = .yes ∧
      allocation check_04200050cec4_5 x = .yes ∧ x.performed check_04200050cec4_5.office check_04200050cec4_5.matter = .no :=
  missing_iff _ _
example : tests check_04200050cec4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四条（节选）　海事管理机构负责本市海上交通安全的监督管理。
直接负责事项
-/
def check_229fb5a4feb6_4 : Rule := ⟨.direct, "海事管理机构", "本市海上交通安全的监督管理"⟩
theorem rule_229fb5a4feb6_4 (x : Record) :
    assess check_229fb5a4feb6_4 x = .missing ↔
      x.inScope check_229fb5a4feb6_4.office check_229fb5a4feb6_4.matter = .yes ∧
      allocation check_229fb5a4feb6_4 x = .yes ∧ x.performed check_229fb5a4feb6_4.office check_229fb5a4feb6_4.matter = .no :=
  missing_iff _ _
example : tests check_229fb5a4feb6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第六条（节选）　公安、住房和城乡建设、自然资源和规划、文化和旅游、市场监督管理、教育、文物、民族与宗教等有关部门在各自职责范围内做好消防工作。
职责分工事项
-/
def check_31bbeea1599a_6 : Rule := ⟨.allocated, "公安、住房和城乡建设、自然资源和规划、文化和旅游、市场监督管理、教育、文物、民族与宗教等有关部门", "做好消防工作"⟩
theorem rule_31bbeea1599a_6 (x : Record) :
    assess check_31bbeea1599a_6 x = .missing ↔
      x.inScope check_31bbeea1599a_6.office check_31bbeea1599a_6.matter = .yes ∧
      allocation check_31bbeea1599a_6 x = .yes ∧ x.performed check_31bbeea1599a_6.office check_31bbeea1599a_6.matter = .no :=
  missing_iff _ _
example : tests check_31bbeea1599a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第四条（节选）　应急管理部门负责烟花爆竹销售的管理；
直接负责事项
-/
def check_4e10b88741b1_4 : Rule := ⟨.direct, "应急管理部门", "烟花爆竹销售的管理"⟩
theorem rule_4e10b88741b1_4 (x : Record) :
    assess check_4e10b88741b1_4 x = .missing ↔
      x.inScope check_4e10b88741b1_4.office check_4e10b88741b1_4.matter = .yes ∧
      allocation check_4e10b88741b1_4 x = .yes ∧ x.performed check_4e10b88741b1_4.office check_4e10b88741b1_4.matter = .no :=
  missing_iff _ _
example : tests check_4e10b88741b1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第四条（节选）　福州市燃气行业管理部门负责燃气经营企业的行业指导和具体管理。
直接负责事项
-/
def check_101afdfa5aa6_4 : Rule := ⟨.direct, "福州市燃气行业管理部门", "燃气经营企业的行业指导和具体管理"⟩
theorem rule_101afdfa5aa6_4 (x : Record) :
    assess check_101afdfa5aa6_4 x = .missing ↔
      x.inScope check_101afdfa5aa6_4.office check_101afdfa5aa6_4.matter = .yes ∧
      allocation check_101afdfa5aa6_4 x = .yes ∧ x.performed check_101afdfa5aa6_4.office check_101afdfa5aa6_4.matter = .no :=
  missing_iff _ _
example : tests check_101afdfa5aa6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第五条（节选）　自然资源和规划、城市管理、公安、民政、生态环境、发展和改革、市场监督管理、园林等有关部门应当按照各自职责，依法做好与物业管理有关的监督管理工作。
职责分工事项
-/
def check_e2cc5eec283e_5 : Rule := ⟨.allocated, "自然资源和规划、城市管理、公安、民政、生态环境、发展和改革、市场监督管理、园林等有关部门", "依法做好与物业管理有关的监督管理工作"⟩
theorem rule_e2cc5eec283e_5 (x : Record) :
    assess check_e2cc5eec283e_5 x = .missing ↔
      x.inScope check_e2cc5eec283e_5.office check_e2cc5eec283e_5.matter = .yes ∧
      allocation check_e2cc5eec283e_5 x = .yes ∧ x.performed check_e2cc5eec283e_5.office check_e2cc5eec283e_5.matter = .no :=
  missing_iff _ _
example : tests check_e2cc5eec283e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十一条（节选）　发展和改革、市场监督管理和物业管理主管部门应当在各自职责范围内对物业服务收费进行监督管理。
职责分工事项
-/
def check_e2cc5eec283e_31 : Rule := ⟨.allocated, "发展和改革、市场监督管理和物业管理主管部门", "对物业服务收费进行监督管理"⟩
theorem rule_e2cc5eec283e_31 (x : Record) :
    assess check_e2cc5eec283e_31 x = .missing ↔
      x.inScope check_e2cc5eec283e_31.office check_e2cc5eec283e_31.matter = .yes ∧
      allocation check_e2cc5eec283e_31 x = .yes ∧ x.performed check_e2cc5eec283e_31.office check_e2cc5eec283e_31.matter = .no :=
  missing_iff _ _
example : tests check_e2cc5eec283e_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第三条（节选）　规划、建设、工商、文化、卫生、质量技术监督等部门根据各自职责，对环境噪声污染防治实施监督管理。
职责分工事项
-/
def check_64e94754a8af_3 : Rule := ⟨.allocated, "规划、建设、工商、文化、卫生、质量技术监督等部门", "对环境噪声污染防治实施监督管理"⟩
theorem rule_64e94754a8af_3 (x : Record) :
    assess check_64e94754a8af_3 x = .missing ↔
      x.inScope check_64e94754a8af_3.office check_64e94754a8af_3.matter = .yes ∧
      allocation check_64e94754a8af_3 x = .yes ∧ x.performed check_64e94754a8af_3.office check_64e94754a8af_3.matter = .no :=
  missing_iff _ _
example : tests check_64e94754a8af_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第五条（节选）　县（市、区）市容环境卫生行政主管部门负责本行政区域内生活垃圾的分类管理工作。
直接负责事项
-/
def check_f7489d76a3d3_5 : Rule := ⟨.direct, "县（市、区）市容环境卫生行政主管部门", "本行政区域内生活垃圾的分类管理工作"⟩
theorem rule_f7489d76a3d3_5 (x : Record) :
    assess check_f7489d76a3d3_5 x = .missing ↔
      x.inScope check_f7489d76a3d3_5.office check_f7489d76a3d3_5.matter = .yes ∧
      allocation check_f7489d76a3d3_5 x = .yes ∧ x.performed check_f7489d76a3d3_5.office check_f7489d76a3d3_5.matter = .no :=
  missing_iff _ _
example : tests check_f7489d76a3d3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第六条（节选）　市场监管、文化旅游、农业农村、财政、邮政等部门按照各自职责，做好生活垃圾分类管理相关工作。
职责分工事项
-/
def check_f7489d76a3d3_6 : Rule := ⟨.allocated, "市场监管、文化旅游、农业农村、财政、邮政等部门", "做好生活垃圾分类管理相关工作"⟩
theorem rule_f7489d76a3d3_6 (x : Record) :
    assess check_f7489d76a3d3_6 x = .missing ↔
      x.inScope check_f7489d76a3d3_6.office check_f7489d76a3d3_6.matter = .yes ∧
      allocation check_f7489d76a3d3_6 x = .yes ∧ x.performed check_f7489d76a3d3_6.office check_f7489d76a3d3_6.matter = .no :=
  missing_iff _ _
example : tests check_f7489d76a3d3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第四条（节选）　市、县（市、区）人民政府科学技术行政部门负责对本行政区域内的科学技术进步工作实施综合管理和统筹协调。
直接负责事项
-/
def check_22c06a0b0122_4 : Rule := ⟨.direct, "市、县（市、区）人民政府科学技术行政部门", "对本行政区域内的科学技术进步工作实施综合管理和统筹协调"⟩
theorem rule_22c06a0b0122_4 (x : Record) :
    assess check_22c06a0b0122_4 x = .missing ↔
      x.inScope check_22c06a0b0122_4.office check_22c06a0b0122_4.matter = .yes ∧
      allocation check_22c06a0b0122_4 x = .yes ∧ x.performed check_22c06a0b0122_4.office check_22c06a0b0122_4.matter = .no :=
  missing_iff _ _
example : tests check_22c06a0b0122_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第四条（节选）　市、县(市)区结核病防治机构负责辖区内结核病防治工作的业务指导、技术培训、质量控制、监督检查、管理评价及辖区内非住院肺结核病人的诊断、治疗和管理。
直接负责事项
-/
def check_e0c2c02e092c_4 : Rule := ⟨.direct, "市、县(市)区结核病防治机构", "辖区内结核病防治工作的业务指导、技术培训、质量控制、监督检查、管理评价及辖区内非住院肺结核病人的诊断、治疗和管理"⟩
theorem rule_e0c2c02e092c_4 (x : Record) :
    assess check_e0c2c02e092c_4 x = .missing ↔
      x.inScope check_e0c2c02e092c_4.office check_e0c2c02e092c_4.matter = .yes ∧
      allocation check_e0c2c02e092c_4 x = .yes ∧ x.performed check_e0c2c02e092c_4.office check_e0c2c02e092c_4.matter = .no :=
  missing_iff _ _
example : tests check_e0c2c02e092c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第五条（节选）　本市各级药品监督、新闻出版、广播电视、公安、司法、民政、教育、劳动保障等部门应当在各自职责范围内，协助结核病防治机构做好结核病防治工作。
职责分工事项
-/
def check_e0c2c02e092c_5 : Rule := ⟨.allocated, "本市各级药品监督、新闻出版、广播电视、公安、司法、民政、教育、劳动保障等部门", "协助结核病防治机构做好结核病防治工作"⟩
theorem rule_e0c2c02e092c_5 (x : Record) :
    assess check_e0c2c02e092c_5 x = .missing ↔
      x.inScope check_e0c2c02e092c_5.office check_e0c2c02e092c_5.matter = .yes ∧
      allocation check_e0c2c02e092c_5 x = .yes ∧ x.performed check_e0c2c02e092c_5.office check_e0c2c02e092c_5.matter = .no :=
  missing_iff _ _
example : tests check_e0c2c02e092c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第五条（节选）　各有关县（市）、区、乡（镇）人民政府及其林业行政主管部门负责本辖区属于国有绿化保护带的建设和管护；
直接负责事项
-/
def check_f7de1b83eb1d_5 : Rule := ⟨.direct, "各有关县（市）、区、乡（镇）人民政府及其林业行政主管部门", "本辖区属于国有绿化保护带的建设和管护"⟩
theorem rule_f7de1b83eb1d_5 (x : Record) :
    assess check_f7de1b83eb1d_5 x = .missing ↔
      x.inScope check_f7de1b83eb1d_5.office check_f7de1b83eb1d_5.matter = .yes ∧
      allocation check_f7de1b83eb1d_5 x = .yes ∧ x.performed check_f7de1b83eb1d_5.office check_f7de1b83eb1d_5.matter = .no :=
  missing_iff _ _
example : tests check_f7de1b83eb1d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第五条（节选）　老干部工作、财政、民政、人力资源和社会保障、卫生健康、文化和旅游、体育等部门应当按照各自职责做好老年教育相关工作。
职责分工事项
-/
def check_d7bf4fdee09a_5 : Rule := ⟨.allocated, "老干部工作、财政、民政、人力资源和社会保障、卫生健康、文化和旅游、体育等部门", "做好老年教育相关工作"⟩
theorem rule_d7bf4fdee09a_5 (x : Record) :
    assess check_d7bf4fdee09a_5 x = .missing ↔
      x.inScope check_d7bf4fdee09a_5.office check_d7bf4fdee09a_5.matter = .yes ∧
      allocation check_d7bf4fdee09a_5 x = .yes ∧ x.performed check_d7bf4fdee09a_5.office check_d7bf4fdee09a_5.matter = .no :=
  missing_iff _ _
example : tests check_d7bf4fdee09a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第七条（节选）　教育行政部门负责监督、指导本市开放大学、社区大学开展老年教育工作。
直接负责事项
-/
def check_d7bf4fdee09a_7 : Rule := ⟨.direct, "教育行政部门", "监督、指导本市开放大学、社区大学开展老年教育工作"⟩
theorem rule_d7bf4fdee09a_7 (x : Record) :
    assess check_d7bf4fdee09a_7 x = .missing ↔
      x.inScope check_d7bf4fdee09a_7.office check_d7bf4fdee09a_7.matter = .yes ∧
      allocation check_d7bf4fdee09a_7 x = .yes ∧ x.performed check_d7bf4fdee09a_7.office check_d7bf4fdee09a_7.matter = .no :=
  missing_iff _ _
example : tests check_d7bf4fdee09a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第四条（节选）　市蔬菜行政主管部门负责蔬菜基地的建设和管理；
直接负责事项
-/
def check_32a5609c54be_4 : Rule := ⟨.direct, "市蔬菜行政主管部门", "蔬菜基地的建设和管理"⟩
theorem rule_32a5609c54be_4 (x : Record) :
    assess check_32a5609c54be_4 x = .missing ↔
      x.inScope check_32a5609c54be_4.office check_32a5609c54be_4.matter = .yes ∧
      allocation check_32a5609c54be_4 x = .yes ∧ x.performed check_32a5609c54be_4.office check_32a5609c54be_4.matter = .no :=
  missing_iff _ _
example : tests check_32a5609c54be_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第六条（节选）　市城乡建设主管部门负责轨道交通建设的监督管理工作。
直接负责事项
-/
def check_c1c8ed7b74ac_6 : Rule := ⟨.direct, "市城乡建设主管部门", "轨道交通建设的监督管理工作"⟩
theorem rule_c1c8ed7b74ac_6 (x : Record) :
    assess check_c1c8ed7b74ac_6 x = .missing ↔
      x.inScope check_c1c8ed7b74ac_6.office check_c1c8ed7b74ac_6.matter = .yes ∧
      allocation check_c1c8ed7b74ac_6 x = .yes ∧ x.performed check_c1c8ed7b74ac_6.office check_c1c8ed7b74ac_6.matter = .no :=
  missing_iff _ _
example : tests check_c1c8ed7b74ac_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第六条（节选）　市、县（市、区）文化主管部门负责本行政区域内闽剧的保护、传承工作。
直接负责事项
-/
def check_1087593c9d7e_6 : Rule := ⟨.direct, "市、县（市、区）文化主管部门", "本行政区域内闽剧的保护、传承工作"⟩
theorem rule_1087593c9d7e_6 (x : Record) :
    assess check_1087593c9d7e_6 x = .missing ↔
      x.inScope check_1087593c9d7e_6.office check_1087593c9d7e_6.matter = .yes ∧
      allocation check_1087593c9d7e_6 x = .yes ∧ x.performed check_1087593c9d7e_6.office check_1087593c9d7e_6.matter = .no :=
  missing_iff _ _
example : tests check_1087593c9d7e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第四条（节选）　市、县(市、区)人民政府爱国卫生主管部门负责监督管理本行政区域的除四害工作。
直接负责事项
-/
def check_d4bce5fd1a53_4 : Rule := ⟨.direct, "市、县(市、区)人民政府爱国卫生主管部门", "监督管理本行政区域的除四害工作"⟩
theorem rule_d4bce5fd1a53_4 (x : Record) :
    assess check_d4bce5fd1a53_4 x = .missing ↔
      x.inScope check_d4bce5fd1a53_4.office check_d4bce5fd1a53_4.matter = .yes ∧
      allocation check_d4bce5fd1a53_4 x = .yes ∧ x.performed check_d4bce5fd1a53_4.office check_d4bce5fd1a53_4.matter = .no :=
  missing_iff _ _
example : tests check_d4bce5fd1a53_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第九条（节选）　农业行政主管部门负责农区灭鼠工作的监督、检查和管理。
直接负责事项
-/
def check_d4bce5fd1a53_9 : Rule := ⟨.direct, "农业行政主管部门", "农区灭鼠工作的监督、检查和管理"⟩
theorem rule_d4bce5fd1a53_9 (x : Record) :
    assess check_d4bce5fd1a53_9 x = .missing ↔
      x.inScope check_d4bce5fd1a53_9.office check_d4bce5fd1a53_9.matter = .yes ∧
      allocation check_d4bce5fd1a53_9 x = .yes ∧ x.performed check_d4bce5fd1a53_9.office check_d4bce5fd1a53_9.matter = .no :=
  missing_iff _ _
example : tests check_d4bce5fd1a53_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第五条（节选）　市、县（市、区）文化主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作。
直接负责事项
-/
def check_f3a21e21da68_5 : Rule := ⟨.direct, "市、县（市、区）文化主管部门", "本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作"⟩
theorem rule_f3a21e21da68_5 (x : Record) :
    assess check_f3a21e21da68_5 x = .missing ↔
      x.inScope check_f3a21e21da68_5.office check_f3a21e21da68_5.matter = .yes ∧
      allocation check_f3a21e21da68_5 x = .yes ∧ x.performed check_f3a21e21da68_5.office check_f3a21e21da68_5.matter = .no :=
  missing_iff _ _
example : tests check_f3a21e21da68_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
