import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第四条（节选）　县级以上人民政府自然资源、城乡建设、农业农村等有关部门按照各自职责做好乡村房屋建设的监督和管理服务工作。
职责分工事项
-/
def check_60a7b5b6846c_4 : Rule := ⟨.allocated, "县级以上人民政府自然资源、城乡建设、农业农村等有关部门", "做好乡村房屋建设的监督和管理服务工作"⟩
theorem rule_60a7b5b6846c_4 (x : Record) :
    assess check_60a7b5b6846c_4 x = .missing ↔
      x.inScope check_60a7b5b6846c_4.office check_60a7b5b6846c_4.matter = .yes ∧
      allocation check_60a7b5b6846c_4 x = .yes ∧ x.performed check_60a7b5b6846c_4.office check_60a7b5b6846c_4.matter = .no :=
  missing_iff _ _
example : tests check_60a7b5b6846c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第三条（节选）　市、县（市、区）人民政府林业行政主管部门负责本行政区域内候鸟及其迁飞通道、栖息地保护管理工作。
直接负责事项
-/
def check_916ea3522b27_3 : Rule := ⟨.direct, "市、县（市、区）人民政府林业行政主管部门", "本行政区域内候鸟及其迁飞通道、栖息地保护管理工作"⟩
theorem rule_916ea3522b27_3 (x : Record) :
    assess check_916ea3522b27_3 x = .missing ↔
      x.inScope check_916ea3522b27_3.office check_916ea3522b27_3.matter = .yes ∧
      allocation check_916ea3522b27_3 x = .yes ∧ x.performed check_916ea3522b27_3.office check_916ea3522b27_3.matter = .no :=
  missing_iff _ _
example : tests check_916ea3522b27_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第四条（节选）　本市各级人民政府及其有关行政主管部门依照各自职责，做好公园和广场的管理与服务相关工作。
职责分工事项
-/
def check_d0707bcd21d7_4 : Rule := ⟨.allocated, "本市各级人民政府及其有关行政主管部门", "做好公园和广场的管理与服务相关工作"⟩
theorem rule_d0707bcd21d7_4 (x : Record) :
    assess check_d0707bcd21d7_4 x = .missing ↔
      x.inScope check_d0707bcd21d7_4.office check_d0707bcd21d7_4.matter = .yes ∧
      allocation check_d0707bcd21d7_4 x = .yes ∧ x.performed check_d0707bcd21d7_4.office check_d0707bcd21d7_4.matter = .no :=
  missing_iff _ _
example : tests check_d0707bcd21d7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第四条（节选）　县（区）人民政府负责辖区内历史文化名城、名镇、名村的保护和监督管理工作。
直接负责事项
-/
def check_a45f5beba1f6_4 : Rule := ⟨.direct, "县（区）人民政府", "辖区内历史文化名城、名镇、名村的保护和监督管理工作"⟩
theorem rule_a45f5beba1f6_4 (x : Record) :
    assess check_a45f5beba1f6_4 x = .missing ↔
      x.inScope check_a45f5beba1f6_4.office check_a45f5beba1f6_4.matter = .yes ∧
      allocation check_a45f5beba1f6_4 x = .yes ∧ x.performed check_a45f5beba1f6_4.office check_a45f5beba1f6_4.matter = .no :=
  missing_iff _ _
example : tests check_a45f5beba1f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第六条（节选）　其他有关行政主管部门按照各自职责，做好历史文化名城、名镇、名村保护相关工作。
职责分工事项
-/
def check_a45f5beba1f6_6 : Rule := ⟨.allocated, "其他有关行政主管部门", "做好历史文化名城、名镇、名村保护相关工作"⟩
theorem rule_a45f5beba1f6_6 (x : Record) :
    assess check_a45f5beba1f6_6 x = .missing ↔
      x.inScope check_a45f5beba1f6_6.office check_a45f5beba1f6_6.matter = .yes ∧
      allocation check_a45f5beba1f6_6 x = .yes ∧ x.performed check_a45f5beba1f6_6.office check_a45f5beba1f6_6.matter = .no :=
  missing_iff _ _
example : tests check_a45f5beba1f6_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第五条（节选）　其他单位、部门按照各自职责，共同做好市容和环境卫生管理的有关工作。
职责分工事项
-/
def check_4d364b380e72_5 : Rule := ⟨.allocated, "其他单位、部门", "共同做好市容和环境卫生管理的有关工作"⟩
theorem rule_4d364b380e72_5 (x : Record) :
    assess check_4d364b380e72_5 x = .missing ↔
      x.inScope check_4d364b380e72_5.office check_4d364b380e72_5.matter = .yes ∧
      allocation check_4d364b380e72_5 x = .yes ∧ x.performed check_4d364b380e72_5.office check_4d364b380e72_5.matter = .no :=
  missing_iff _ _
example : tests check_4d364b380e72_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第二条（节选）　市、县级人民政府住建、自然资源、水利、交通、公安、财政、生态环境、农业农村、林业、民族宗教等有关部门按照各自职责，做好摩崖石刻保护工作。
职责分工事项
-/
def check_3ba2dc92127c_2 : Rule := ⟨.allocated, "市、县级人民政府住建、自然资源、水利、交通、公安、财政、生态环境、农业农村、林业、民族宗教等有关部门", "做好摩崖石刻保护工作"⟩
theorem rule_3ba2dc92127c_2 (x : Record) :
    assess check_3ba2dc92127c_2 x = .missing ↔
      x.inScope check_3ba2dc92127c_2.office check_3ba2dc92127c_2.matter = .yes ∧
      allocation check_3ba2dc92127c_2 x = .yes ∧ x.performed check_3ba2dc92127c_2.office check_3ba2dc92127c_2.matter = .no :=
  missing_iff _ _
example : tests check_3ba2dc92127c_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第六条（节选）　农业农村部门负责推进村庄保洁、农村生活垃圾分类和资源化利用工作。
直接负责事项
-/
def check_e5618af11904_6 : Rule := ⟨.direct, "农业农村部门", "推进村庄保洁、农村生活垃圾分类和资源化利用工作"⟩
theorem rule_e5618af11904_6 (x : Record) :
    assess check_e5618af11904_6 x = .missing ↔
      x.inScope check_e5618af11904_6.office check_e5618af11904_6.matter = .yes ∧
      allocation check_e5618af11904_6 x = .yes ∧ x.performed check_e5618af11904_6.office check_e5618af11904_6.matter = .no :=
  missing_iff _ _
example : tests check_e5618af11904_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第四条（节选）　相关部门应当按照各自职责做好网格化服务管理工作。
职责分工事项
-/
def check_1fbc785466e6_4 : Rule := ⟨.allocated, "相关部门", "做好网格化服务管理工作"⟩
theorem rule_1fbc785466e6_4 (x : Record) :
    assess check_1fbc785466e6_4 x = .missing ↔
      x.inScope check_1fbc785466e6_4.office check_1fbc785466e6_4.matter = .yes ∧
      allocation check_1fbc785466e6_4 x = .yes ∧ x.performed check_1fbc785466e6_4.office check_1fbc785466e6_4.matter = .no :=
  missing_iff _ _
example : tests check_1fbc785466e6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第五条（节选）　永州市、宁远县人民政府文物行政部门负责对舜帝陵保护工作实施监督管理。
直接负责事项
-/
def check_cf17ff6df55b_5 : Rule := ⟨.direct, "永州市、宁远县人民政府文物行政部门", "对舜帝陵保护工作实施监督管理"⟩
theorem rule_cf17ff6df55b_5 (x : Record) :
    assess check_cf17ff6df55b_5 x = .missing ↔
      x.inScope check_cf17ff6df55b_5.office check_cf17ff6df55b_5.matter = .yes ∧
      allocation check_cf17ff6df55b_5 x = .yes ∧ x.performed check_cf17ff6df55b_5.office check_cf17ff6df55b_5.matter = .no :=
  missing_iff _ _
example : tests check_cf17ff6df55b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
