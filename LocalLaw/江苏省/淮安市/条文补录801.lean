import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第五条（节选）　市自然资源和规划部门负责淮安国家历史文化名城的规划管理等工作。
直接负责事项
-/
def check_97295f9ae7d5_5 : Rule := ⟨.direct, "市自然资源和规划部门", "淮安国家历史文化名城的规划管理等工作"⟩
theorem rule_97295f9ae7d5_5 (x : Record) :
    assess check_97295f9ae7d5_5 x = .missing ↔
      x.inScope check_97295f9ae7d5_5.office check_97295f9ae7d5_5.matter = .yes ∧
      allocation check_97295f9ae7d5_5 x = .yes ∧ x.performed check_97295f9ae7d5_5.office check_97295f9ae7d5_5.matter = .no :=
  missing_iff _ _
example : tests check_97295f9ae7d5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第十六条（节选）　农业农村、城市管理、文化广电和旅游部门按照各自职责推动、指导和考核农村户用卫生厕所、公共厕所、旅游厕所的改造和建设工作。
职责分工事项
-/
def check_cea68238e033_16 : Rule := ⟨.allocated, "农业农村、城市管理、文化广电和旅游部门", "推动、指导和考核农村户用卫生厕所、公共厕所、旅游厕所的改造和建设工作"⟩
theorem rule_cea68238e033_16 (x : Record) :
    assess check_cea68238e033_16 x = .missing ↔
      x.inScope check_cea68238e033_16.office check_cea68238e033_16.matter = .yes ∧
      allocation check_cea68238e033_16 x = .yes ∧ x.performed check_cea68238e033_16.office check_cea68238e033_16.matter = .no :=
  missing_iff _ _
example : tests check_cea68238e033_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十四条（节选）　农业农村部门负责农业废弃物的监督管理工作。
直接负责事项
-/
def check_cea68238e033_24 : Rule := ⟨.direct, "农业农村部门", "农业废弃物的监督管理工作"⟩
theorem rule_cea68238e033_24 (x : Record) :
    assess check_cea68238e033_24 x = .missing ↔
      x.inScope check_cea68238e033_24.office check_cea68238e033_24.matter = .yes ∧
      allocation check_cea68238e033_24 x = .yes ∧ x.performed check_cea68238e033_24.office check_cea68238e033_24.matter = .no :=
  missing_iff _ _
example : tests check_cea68238e033_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十五条（节选）　工业和信息化、市场监督管理、生态环境等部门根据各自职责负责农用薄膜生产指导、产品质量监督管理、回收再利用过程环境污染防治等监督管理工作。
职责分工事项
-/
def check_cea68238e033_25 : Rule := ⟨.allocated, "工业和信息化、市场监督管理、生态环境等部门", "负责农用薄膜生产指导、产品质量监督管理、回收再利用过程环境污染防治等监督管理工作"⟩
theorem rule_cea68238e033_25 (x : Record) :
    assess check_cea68238e033_25 x = .missing ↔
      x.inScope check_cea68238e033_25.office check_cea68238e033_25.matter = .yes ∧
      allocation check_cea68238e033_25 x = .yes ∧ x.performed check_cea68238e033_25.office check_cea68238e033_25.matter = .no :=
  missing_iff _ _
example : tests check_cea68238e033_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第四条（节选）　市、县（区）物业管理主管部门负责本行政区域内住宅物业管理活动的统一监督管理。
直接负责事项
-/
def check_103ab5ba880e_4 : Rule := ⟨.direct, "市、县（区）物业管理主管部门", "本行政区域内住宅物业管理活动的统一监督管理"⟩
theorem rule_103ab5ba880e_4 (x : Record) :
    assess check_103ab5ba880e_4 x = .missing ↔
      x.inScope check_103ab5ba880e_4.office check_103ab5ba880e_4.matter = .yes ∧
      allocation check_103ab5ba880e_4 x = .yes ∧ x.performed check_103ab5ba880e_4.office check_103ab5ba880e_4.matter = .no :=
  missing_iff _ _
example : tests check_103ab5ba880e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第四条（节选）　特种设备安全监督管理部门负责本行政区域内住宅电梯的安全监督管理工作。
直接负责事项
-/
def check_ff2e9311b668_4 : Rule := ⟨.direct, "特种设备安全监督管理部门", "本行政区域内住宅电梯的安全监督管理工作"⟩
theorem rule_ff2e9311b668_4 (x : Record) :
    assess check_ff2e9311b668_4 x = .missing ↔
      x.inScope check_ff2e9311b668_4.office check_ff2e9311b668_4.matter = .yes ∧
      allocation check_ff2e9311b668_4 x = .yes ∧ x.performed check_ff2e9311b668_4.office check_ff2e9311b668_4.matter = .no :=
  missing_iff _ _
example : tests check_ff2e9311b668_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第五条（节选）　城市管理部门负责公共停车场、非机动车公共停放场所的监督管理工作。
直接负责事项
-/
def check_abb0fd635a27_5 : Rule := ⟨.direct, "城市管理部门", "公共停车场、非机动车公共停放场所的监督管理工作"⟩
theorem rule_abb0fd635a27_5 (x : Record) :
    assess check_abb0fd635a27_5 x = .missing ↔
      x.inScope check_abb0fd635a27_5.office check_abb0fd635a27_5.matter = .yes ∧
      allocation check_abb0fd635a27_5 x = .yes ∧ x.performed check_abb0fd635a27_5.office check_abb0fd635a27_5.matter = .no :=
  missing_iff _ _
example : tests check_abb0fd635a27_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第五条（节选）　县（区）人民政府负责落实辖区内农贸市场的规划建设以及监督管理工作。
直接负责事项
-/
def check_be9b66173cfc_5 : Rule := ⟨.direct, "县（区）人民政府", "落实辖区内农贸市场的规划建设以及监督管理工作"⟩
theorem rule_be9b66173cfc_5 (x : Record) :
    assess check_be9b66173cfc_5 x = .missing ↔
      x.inScope check_be9b66173cfc_5.office check_be9b66173cfc_5.matter = .yes ∧
      allocation check_be9b66173cfc_5 x = .yes ∧ x.performed check_be9b66173cfc_5.office check_be9b66173cfc_5.matter = .no :=
  missing_iff _ _
example : tests check_be9b66173cfc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十二条（节选）　有关专门委员会、常务委员会有关工作机构负责地方性法规起草的组织落实和督促推进工作。
直接负责事项
-/
def check_979ba8366144_12 : Rule := ⟨.direct, "有关专门委员会、常务委员会有关工作机构", "地方性法规起草的组织落实和督促推进工作"⟩
theorem rule_979ba8366144_12 (x : Record) :
    assess check_979ba8366144_12 x = .missing ↔
      x.inScope check_979ba8366144_12.office check_979ba8366144_12.matter = .yes ∧
      allocation check_979ba8366144_12 x = .yes ∧ x.performed check_979ba8366144_12.office check_979ba8366144_12.matter = .no :=
  missing_iff _ _
example : tests check_979ba8366144_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十三条（节选）　市、县（区）水行政主管部门负责古淮河河道管理、水量监测和调配、水土保持和水源工程建设。
直接负责事项
-/
def check_886a0c835495_13 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "古淮河河道管理、水量监测和调配、水土保持和水源工程建设"⟩
theorem rule_886a0c835495_13 (x : Record) :
    assess check_886a0c835495_13 x = .missing ↔
      x.inScope check_886a0c835495_13.office check_886a0c835495_13.matter = .yes ∧
      allocation check_886a0c835495_13 x = .yes ∧ x.performed check_886a0c835495_13.office check_886a0c835495_13.matter = .no :=
  missing_iff _ _
example : tests check_886a0c835495_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十五条（节选）　市、县（区）交通运输行政主管部门负责古淮河保护区船舶、码头货物装卸污染防治工作。
直接负责事项
-/
def check_886a0c835495_15 : Rule := ⟨.direct, "市、县（区）交通运输行政主管部门", "古淮河保护区船舶、码头货物装卸污染防治工作"⟩
theorem rule_886a0c835495_15 (x : Record) :
    assess check_886a0c835495_15 x = .missing ↔
      x.inScope check_886a0c835495_15.office check_886a0c835495_15.matter = .yes ∧
      allocation check_886a0c835495_15 x = .yes ∧ x.performed check_886a0c835495_15.office check_886a0c835495_15.matter = .no :=
  missing_iff _ _
example : tests check_886a0c835495_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第三条（节选）　发展改革、财政、自然资源和规划、生态环境、农业农村、商务、文化广电和旅游等部门按照各自职责，做好地理标志促进和保护相关工作。
职责分工事项
-/
def check_c37894ddbe51_3 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、生态环境、农业农村、商务、文化广电和旅游等部门", "做好地理标志促进和保护相关工作"⟩
theorem rule_c37894ddbe51_3 (x : Record) :
    assess check_c37894ddbe51_3 x = .missing ↔
      x.inScope check_c37894ddbe51_3.office check_c37894ddbe51_3.matter = .yes ∧
      allocation check_c37894ddbe51_3 x = .yes ∧ x.performed check_c37894ddbe51_3.office check_c37894ddbe51_3.matter = .no :=
  missing_iff _ _
example : tests check_c37894ddbe51_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四条（节选）　其他行政管理部门按照各自职责共同做好市容管理工作。
职责分工事项
-/
def check_3abed9de5f4e_4 : Rule := ⟨.allocated, "其他行政管理部门", "共同做好市容管理工作"⟩
theorem rule_3abed9de5f4e_4 (x : Record) :
    assess check_3abed9de5f4e_4 x = .missing ↔
      x.inScope check_3abed9de5f4e_4.office check_3abed9de5f4e_4.matter = .yes ∧
      allocation check_3abed9de5f4e_4 x = .yes ∧ x.performed check_3abed9de5f4e_4.office check_3abed9de5f4e_4.matter = .no :=
  missing_iff _ _
example : tests check_3abed9de5f4e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第十三条（节选）　市场监督管理部门负责户外广告内容的监督管理。
直接负责事项
-/
def check_3abed9de5f4e_13 : Rule := ⟨.direct, "市场监督管理部门", "户外广告内容的监督管理"⟩
theorem rule_3abed9de5f4e_13 (x : Record) :
    assess check_3abed9de5f4e_13 x = .missing ↔
      x.inScope check_3abed9de5f4e_13.office check_3abed9de5f4e_13.matter = .yes ∧
      allocation check_3abed9de5f4e_13 x = .yes ∧ x.performed check_3abed9de5f4e_13.office check_3abed9de5f4e_13.matter = .no :=
  missing_iff _ _
example : tests check_3abed9de5f4e_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第四条（节选）　市、县（区）主管城市绿化的部门负责本行政区域内永久性绿地的保护工作。
直接负责事项
-/
def check_9fdb08eda5ed_4 : Rule := ⟨.direct, "市、县（区）主管城市绿化的部门", "本行政区域内永久性绿地的保护工作"⟩
theorem rule_9fdb08eda5ed_4 (x : Record) :
    assess check_9fdb08eda5ed_4 x = .missing ↔
      x.inScope check_9fdb08eda5ed_4.office check_9fdb08eda5ed_4.matter = .yes ∧
      allocation check_9fdb08eda5ed_4 x = .yes ∧ x.performed check_9fdb08eda5ed_4.office check_9fdb08eda5ed_4.matter = .no :=
  missing_iff _ _
example : tests check_9fdb08eda5ed_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第九条（节选）　市、县（区）主管城市绿化的部门负责永久性绿地保护的组织、协调、指导和监督工作；
直接负责事项
-/
def check_9fdb08eda5ed_9 : Rule := ⟨.direct, "市、县（区）主管城市绿化的部门", "永久性绿地保护的组织、协调、指导和监督工作"⟩
theorem rule_9fdb08eda5ed_9 (x : Record) :
    assess check_9fdb08eda5ed_9 x = .missing ↔
      x.inScope check_9fdb08eda5ed_9.office check_9fdb08eda5ed_9.matter = .yes ∧
      allocation check_9fdb08eda5ed_9 x = .yes ∧ x.performed check_9fdb08eda5ed_9.office check_9fdb08eda5ed_9.matter = .no :=
  missing_iff _ _
example : tests check_9fdb08eda5ed_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
