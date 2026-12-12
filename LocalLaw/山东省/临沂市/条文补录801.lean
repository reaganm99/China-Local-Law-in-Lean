import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第五条（节选）　市、县（区）人民政府商务部门负责临沂商城国际化促进相关工作。
直接负责事项
-/
def check_83876447cc30_5 : Rule := ⟨.direct, "市、县（区）人民政府商务部门", "临沂商城国际化促进相关工作"⟩
theorem rule_83876447cc30_5 (x : Record) :
    assess check_83876447cc30_5 x = .missing ↔
      x.inScope check_83876447cc30_5.office check_83876447cc30_5.matter = .yes ∧
      allocation check_83876447cc30_5 x = .yes ∧ x.performed check_83876447cc30_5.office check_83876447cc30_5.matter = .no :=
  missing_iff _ _
example : tests check_83876447cc30_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第五条（节选）　市、县（区）人民政府办公室负责本行政区域内热线工作的管理、协调和考核。
直接负责事项
-/
def check_40881c0ebe39_5 : Rule := ⟨.direct, "市、县（区）人民政府办公室", "本行政区域内热线工作的管理、协调和考核"⟩
theorem rule_40881c0ebe39_5 (x : Record) :
    assess check_40881c0ebe39_5 x = .missing ↔
      x.inScope check_40881c0ebe39_5.office check_40881c0ebe39_5.matter = .yes ∧
      allocation check_40881c0ebe39_5 x = .yes ∧ x.performed check_40881c0ebe39_5.office check_40881c0ebe39_5.matter = .no :=
  missing_iff _ _
example : tests check_40881c0ebe39_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第四条（节选）　市、县供热主管部门负责本行政区域内供热以及相关活动的监督管理工作。
直接负责事项
-/
def check_48a761f06ac4_4 : Rule := ⟨.direct, "市、县供热主管部门", "本行政区域内供热以及相关活动的监督管理工作"⟩
theorem rule_48a761f06ac4_4 (x : Record) :
    assess check_48a761f06ac4_4 x = .missing ↔
      x.inScope check_48a761f06ac4_4.office check_48a761f06ac4_4.matter = .yes ∧
      allocation check_48a761f06ac4_4 x = .yes ∧ x.performed check_48a761f06ac4_4.office check_48a761f06ac4_4.matter = .no :=
  missing_iff _ _
example : tests check_48a761f06ac4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四条（节选）　市、县（区）精神文明建设工作机构负责本行政区域内文明行为促进工作的规划计划、指导协调等工作。
直接负责事项
-/
def check_73eaa93fea6d_4 : Rule := ⟨.direct, "市、县（区）精神文明建设工作机构", "本行政区域内文明行为促进工作的规划计划、指导协调等工作"⟩
theorem rule_73eaa93fea6d_4 (x : Record) :
    assess check_73eaa93fea6d_4 x = .missing ↔
      x.inScope check_73eaa93fea6d_4.office check_73eaa93fea6d_4.matter = .yes ∧
      allocation check_73eaa93fea6d_4 x = .yes ∧ x.performed check_73eaa93fea6d_4.office check_73eaa93fea6d_4.matter = .no :=
  missing_iff _ _
example : tests check_73eaa93fea6d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第五条（节选）　市、县（区）人民政府住房城乡建设部门负责海绵城市建设的综合协调、技术指导、监督管理等工作。
直接负责事项
-/
def check_8e079a8d6a6a_5 : Rule := ⟨.direct, "市、县（区）人民政府住房城乡建设部门", "海绵城市建设的综合协调、技术指导、监督管理等工作"⟩
theorem rule_8e079a8d6a6a_5 (x : Record) :
    assess check_8e079a8d6a6a_5 x = .missing ↔
      x.inScope check_8e079a8d6a6a_5.office check_8e079a8d6a6a_5.matter = .yes ∧
      allocation check_8e079a8d6a6a_5 x = .yes ∧ x.performed check_8e079a8d6a6a_5.office check_8e079a8d6a6a_5.matter = .no :=
  missing_iff _ _
example : tests check_8e079a8d6a6a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第四条（节选）　公安机关负责烟花爆竹燃放的监督管理工作。
直接负责事项
-/
def check_6699d9b01e21_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的监督管理工作"⟩
theorem rule_6699d9b01e21_4 (x : Record) :
    assess check_6699d9b01e21_4 x = .missing ↔
      x.inScope check_6699d9b01e21_4.office check_6699d9b01e21_4.matter = .yes ∧
      allocation check_6699d9b01e21_4 x = .yes ∧ x.performed check_6699d9b01e21_4.office check_6699d9b01e21_4.matter = .no :=
  missing_iff _ _
example : tests check_6699d9b01e21_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第六条（节选）　市、县（区）卫生主管部门负责本行政区域内献血工作的监督管理。
直接负责事项
-/
def check_ac1a5c626e46_6 : Rule := ⟨.direct, "市、县（区）卫生主管部门", "本行政区域内献血工作的监督管理"⟩
theorem rule_ac1a5c626e46_6 (x : Record) :
    assess check_ac1a5c626e46_6 x = .missing ↔
      x.inScope check_ac1a5c626e46_6.office check_ac1a5c626e46_6.matter = .yes ∧
      allocation check_ac1a5c626e46_6 x = .yes ∧ x.performed check_ac1a5c626e46_6.office check_ac1a5c626e46_6.matter = .no :=
  missing_iff _ _
example : tests check_ac1a5c626e46_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第五条（节选）　市、县（区）人民政府发展改革部门负责本行政区域内电力事业的监督管理工作。
直接负责事项
-/
def check_a47a0798b4f2_5 : Rule := ⟨.direct, "市、县（区）人民政府发展改革部门", "本行政区域内电力事业的监督管理工作"⟩
theorem rule_a47a0798b4f2_5 (x : Record) :
    assess check_a47a0798b4f2_5 x = .missing ↔
      x.inScope check_a47a0798b4f2_5.office check_a47a0798b4f2_5.matter = .yes ∧
      allocation check_a47a0798b4f2_5 x = .yes ∧ x.performed check_a47a0798b4f2_5.office check_a47a0798b4f2_5.matter = .no :=
  missing_iff _ _
example : tests check_a47a0798b4f2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第五条（节选）　市、县（区）人民政府市场监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_43edd8188fe4_5 : Rule := ⟨.direct, "市、县（区）人民政府市场监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_43edd8188fe4_5 (x : Record) :
    assess check_43edd8188fe4_5 x = .missing ↔
      x.inScope check_43edd8188fe4_5.office check_43edd8188fe4_5.matter = .yes ∧
      allocation check_43edd8188fe4_5 x = .yes ∧ x.performed check_43edd8188fe4_5.office check_43edd8188fe4_5.matter = .no :=
  missing_iff _ _
example : tests check_43edd8188fe4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五条（节选）　市、县（区）人民政府农业农村主管部门负责本行政区域内美丽乡村建设的指导协调、监督检查等工作。
直接负责事项
-/
def check_43f16a4da418_5 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "本行政区域内美丽乡村建设的指导协调、监督检查等工作"⟩
theorem rule_43f16a4da418_5 (x : Record) :
    assess check_43f16a4da418_5 x = .missing ↔
      x.inScope check_43f16a4da418_5.office check_43f16a4da418_5.matter = .yes ∧
      allocation check_43f16a4da418_5 x = .yes ∧ x.performed check_43f16a4da418_5.office check_43f16a4da418_5.matter = .no :=
  missing_iff _ _
example : tests check_43f16a4da418_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
