import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第五条（节选）　市住房城乡建设部门负责农村生活垃圾治理的综合协调、督促指导和监督管理工作。
直接负责事项
-/
def check_31768060d934_5 : Rule := ⟨.direct, "市住房城乡建设部门", "农村生活垃圾治理的综合协调、督促指导和监督管理工作"⟩
theorem rule_31768060d934_5 (x : Record) :
    assess check_31768060d934_5 x = .missing ↔
      x.inScope check_31768060d934_5.office check_31768060d934_5.matter = .yes ∧
      allocation check_31768060d934_5 x = .yes ∧ x.performed check_31768060d934_5.office check_31768060d934_5.matter = .no :=
  missing_iff _ _
example : tests check_31768060d934_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第五条（节选）　市城市管理部门负责本市城市供水管理工作。
直接负责事项
-/
def check_065526bfbc6a_5 : Rule := ⟨.direct, "市城市管理部门", "本市城市供水管理工作"⟩
theorem rule_065526bfbc6a_5 (x : Record) :
    assess check_065526bfbc6a_5 x = .missing ↔
      x.inScope check_065526bfbc6a_5.office check_065526bfbc6a_5.matter = .yes ∧
      allocation check_065526bfbc6a_5 x = .yes ∧ x.performed check_065526bfbc6a_5.office check_065526bfbc6a_5.matter = .no :=
  missing_iff _ _
example : tests check_065526bfbc6a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第五条（节选）　市、县、区人民政府交通运输主管部门负责本行政区域内城市公共汽车客运发展和监督管理工作。
直接负责事项
-/
def check_a33f5a33cc2b_5 : Rule := ⟨.direct, "市、县、区人民政府交通运输主管部门", "本行政区域内城市公共汽车客运发展和监督管理工作"⟩
theorem rule_a33f5a33cc2b_5 (x : Record) :
    assess check_a33f5a33cc2b_5 x = .missing ↔
      x.inScope check_a33f5a33cc2b_5.office check_a33f5a33cc2b_5.matter = .yes ∧
      allocation check_a33f5a33cc2b_5 x = .yes ∧ x.performed check_a33f5a33cc2b_5.office check_a33f5a33cc2b_5.matter = .no :=
  missing_iff _ _
example : tests check_a33f5a33cc2b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四条（节选）　街道办事处和乡、镇人民政府负责本辖区市容环境卫生管理工作。
直接负责事项
-/
def check_6e0584873b33_4 : Rule := ⟨.direct, "街道办事处和乡、镇人民政府", "本辖区市容环境卫生管理工作"⟩
theorem rule_6e0584873b33_4 (x : Record) :
    assess check_6e0584873b33_4 x = .missing ↔
      x.inScope check_6e0584873b33_4.office check_6e0584873b33_4.matter = .yes ∧
      allocation check_6e0584873b33_4 x = .yes ∧ x.performed check_6e0584873b33_4.office check_6e0584873b33_4.matter = .no :=
  missing_iff _ _
example : tests check_6e0584873b33_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第五条（节选）　县（区）城市管理综合执法部门负责本辖区的市容环境卫生管理和执法工作。
直接负责事项
-/
def check_6e0584873b33_5 : Rule := ⟨.direct, "县（区）城市管理综合执法部门", "本辖区的市容环境卫生管理和执法工作"⟩
theorem rule_6e0584873b33_5 (x : Record) :
    assess check_6e0584873b33_5 x = .missing ↔
      x.inScope check_6e0584873b33_5.office check_6e0584873b33_5.matter = .yes ∧
      allocation check_6e0584873b33_5 x = .yes ∧ x.performed check_6e0584873b33_5.office check_6e0584873b33_5.matter = .no :=
  missing_iff _ _
example : tests check_6e0584873b33_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第五条（节选）　市、相关县（区）人民政府自然资源和规划主管部门负责本行政区域内山体保护的监督管理工作。
直接负责事项
-/
def check_5feb71f4ca71_5 : Rule := ⟨.direct, "市、相关县（区）人民政府自然资源和规划主管部门", "本行政区域内山体保护的监督管理工作"⟩
theorem rule_5feb71f4ca71_5 (x : Record) :
    assess check_5feb71f4ca71_5 x = .missing ↔
      x.inScope check_5feb71f4ca71_5.office check_5feb71f4ca71_5.matter = .yes ∧
      allocation check_5feb71f4ca71_5 x = .yes ∧ x.performed check_5feb71f4ca71_5.office check_5feb71f4ca71_5.matter = .no :=
  missing_iff _ _
example : tests check_5feb71f4ca71_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第五条（节选）　市人民政府城市管理部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_7a125f218c58_5 : Rule := ⟨.direct, "市人民政府城市管理部门", "本行政区域内的燃气管理工作"⟩
theorem rule_7a125f218c58_5 (x : Record) :
    assess check_7a125f218c58_5 x = .missing ↔
      x.inScope check_7a125f218c58_5.office check_7a125f218c58_5.matter = .yes ∧
      allocation check_7a125f218c58_5 x = .yes ∧ x.performed check_7a125f218c58_5.office check_7a125f218c58_5.matter = .no :=
  missing_iff _ _
example : tests check_7a125f218c58_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第五条（节选）　市、县、区市场监督管理部门负责本行政区域内的电梯安全监督管理工作。
直接负责事项
-/
def check_a070b3695fb3_5 : Rule := ⟨.direct, "市、县、区市场监督管理部门", "本行政区域内的电梯安全监督管理工作"⟩
theorem rule_a070b3695fb3_5 (x : Record) :
    assess check_a070b3695fb3_5 x = .missing ↔
      x.inScope check_a070b3695fb3_5.office check_a070b3695fb3_5.matter = .yes ∧
      allocation check_a070b3695fb3_5 x = .yes ∧ x.performed check_a070b3695fb3_5.office check_a070b3695fb3_5.matter = .no :=
  missing_iff _ _
example : tests check_a070b3695fb3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
