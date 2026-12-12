import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第八条（节选）　市人民代表大会专门委员会和常务委员会工作机构应当在各自职责范围内做好立法规划和立法计划项目相关工作。
职责分工事项
-/
def check_76f97ed2bf2d_8 : Rule := ⟨.allocated, "市人民代表大会专门委员会和常务委员会工作机构", "做好立法规划和立法计划项目相关工作"⟩
theorem rule_76f97ed2bf2d_8 (x : Record) :
    assess check_76f97ed2bf2d_8 x = .missing ↔
      x.inScope check_76f97ed2bf2d_8.office check_76f97ed2bf2d_8.matter = .yes ∧
      allocation check_76f97ed2bf2d_8 x = .yes ∧ x.performed check_76f97ed2bf2d_8.office check_76f97ed2bf2d_8.matter = .no :=
  missing_iff _ _
example : tests check_76f97ed2bf2d_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第五条（节选）　市、县（市、区）人民政府市容和环境卫生行政主管部门负责本行政区域内的市容和环境卫生管理工作；
直接负责事项
-/
def check_08bf0beaa2b4_5 : Rule := ⟨.direct, "市、县（市、区）人民政府市容和环境卫生行政主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_08bf0beaa2b4_5 (x : Record) :
    assess check_08bf0beaa2b4_5 x = .missing ↔
      x.inScope check_08bf0beaa2b4_5.office check_08bf0beaa2b4_5.matter = .yes ∧
      allocation check_08bf0beaa2b4_5 x = .yes ∧ x.performed check_08bf0beaa2b4_5.office check_08bf0beaa2b4_5.matter = .no :=
  missing_iff _ _
example : tests check_08bf0beaa2b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第五条（节选）　市、县(市、区)人民政府住房和城乡建设主管部门负责城镇住宅物业管理活动的监督管理工作。
直接负责事项
-/
def check_cde8c0d8a177_5 : Rule := ⟨.direct, "市、县(市、区)人民政府住房和城乡建设主管部门", "城镇住宅物业管理活动的监督管理工作"⟩
theorem rule_cde8c0d8a177_5 (x : Record) :
    assess check_cde8c0d8a177_5 x = .missing ↔
      x.inScope check_cde8c0d8a177_5.office check_cde8c0d8a177_5.matter = .yes ∧
      allocation check_cde8c0d8a177_5 x = .yes ∧ x.performed check_cde8c0d8a177_5.office check_cde8c0d8a177_5.matter = .no :=
  missing_iff _ _
example : tests check_cde8c0d8a177_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内工业遗产保护与利用工作。
直接负责事项
-/
def check_0e2179c0ff4c_5 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内工业遗产保护与利用工作"⟩
theorem rule_0e2179c0ff4c_5 (x : Record) :
    assess check_0e2179c0ff4c_5 x = .missing ↔
      x.inScope check_0e2179c0ff4c_5.office check_0e2179c0ff4c_5.matter = .yes ∧
      allocation check_0e2179c0ff4c_5 x = .yes ∧ x.performed check_0e2179c0ff4c_5.office check_0e2179c0ff4c_5.matter = .no :=
  missing_iff _ _
example : tests check_0e2179c0ff4c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第四条（节选）　市、县级人民政府有关部门在各自职责范围内负责相关快递监督管理工作。
职责分工事项
-/
def check_ac6330a8d3fd_4 : Rule := ⟨.allocated, "市、县级人民政府有关部门", "负责相关快递监督管理工作"⟩
theorem rule_ac6330a8d3fd_4 (x : Record) :
    assess check_ac6330a8d3fd_4 x = .missing ↔
      x.inScope check_ac6330a8d3fd_4.office check_ac6330a8d3fd_4.matter = .yes ∧
      allocation check_ac6330a8d3fd_4 x = .yes ∧ x.performed check_ac6330a8d3fd_4.office check_ac6330a8d3fd_4.matter = .no :=
  missing_iff _ _
example : tests check_ac6330a8d3fd_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十三条（节选）　市、县级人民政府自然资源主管部门负责未利用地保护管理工作。
直接负责事项
-/
def check_29d50d881d55_13 : Rule := ⟨.direct, "市、县级人民政府自然资源主管部门", "未利用地保护管理工作"⟩
theorem rule_29d50d881d55_13 (x : Record) :
    assess check_29d50d881d55_13 x = .missing ↔
      x.inScope check_29d50d881d55_13.office check_29d50d881d55_13.matter = .yes ∧
      allocation check_29d50d881d55_13 x = .yes ∧ x.performed check_29d50d881d55_13.office check_29d50d881d55_13.matter = .no :=
  missing_iff _ _
example : tests check_29d50d881d55_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第六条（节选）　市、县级人民政府水行政主管部门负责本行政区域内的节水监督和管理工作。
直接负责事项
-/
def check_3a026e843f07_6 : Rule := ⟨.direct, "市、县级人民政府水行政主管部门", "本行政区域内的节水监督和管理工作"⟩
theorem rule_3a026e843f07_6 (x : Record) :
    assess check_3a026e843f07_6 x = .missing ↔
      x.inScope check_3a026e843f07_6.office check_3a026e843f07_6.matter = .yes ∧
      allocation check_3a026e843f07_6 x = .yes ∧ x.performed check_3a026e843f07_6.office check_3a026e843f07_6.matter = .no :=
  missing_iff _ _
example : tests check_3a026e843f07_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第五条（节选）　农业农村、发展和改革、自然资源和规划、交通运输、民政、市场监管、电力、文物、气象等有关部门按照各自职责做好野外用火管理工作。
职责分工事项
-/
def check_ca3c3155b874_5 : Rule := ⟨.allocated, "农业农村、发展和改革、自然资源和规划、交通运输、民政、市场监管、电力、文物、气象等有关部门", "做好野外用火管理工作"⟩
theorem rule_ca3c3155b874_5 (x : Record) :
    assess check_ca3c3155b874_5 x = .missing ↔
      x.inScope check_ca3c3155b874_5.office check_ca3c3155b874_5.matter = .yes ∧
      allocation check_ca3c3155b874_5 x = .yes ∧ x.performed check_ca3c3155b874_5.office check_ca3c3155b874_5.matter = .no :=
  missing_iff _ _
example : tests check_ca3c3155b874_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
