import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第五条（节选）　库区周边县（市）人民政府负责本行政区域内的库区周边生态保护和高质量发展工作；
直接负责事项
-/
def check_02bd70752234_5 : Rule := ⟨.direct, "库区周边县（市）人民政府", "本行政区域内的库区周边生态保护和高质量发展工作"⟩
theorem rule_02bd70752234_5 (x : Record) :
    assess check_02bd70752234_5 x = .missing ↔
      x.inScope check_02bd70752234_5.office check_02bd70752234_5.matter = .yes ∧
      allocation check_02bd70752234_5 x = .yes ∧ x.performed check_02bd70752234_5.office check_02bd70752234_5.matter = .no :=
  missing_iff _ _
example : tests check_02bd70752234_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第四条（节选）　市、县（市、区）人民政府卫生健康主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_40391aadfa6d_4 : Rule := ⟨.direct, "市、县（市、区）人民政府卫生健康主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_40391aadfa6d_4 (x : Record) :
    assess check_40391aadfa6d_4 x = .missing ↔
      x.inScope check_40391aadfa6d_4.office check_40391aadfa6d_4.matter = .yes ∧
      allocation check_40391aadfa6d_4 x = .yes ∧ x.performed check_40391aadfa6d_4.office check_40391aadfa6d_4.matter = .no :=
  missing_iff _ _
example : tests check_40391aadfa6d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第五条（节选）　市、县（市、区）人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_56768805f4ca_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_56768805f4ca_5 (x : Record) :
    assess check_56768805f4ca_5 x = .missing ↔
      x.inScope check_56768805f4ca_5.office check_56768805f4ca_5.matter = .yes ∧
      allocation check_56768805f4ca_5 x = .yes ∧ x.performed check_56768805f4ca_5.office check_56768805f4ca_5.matter = .no :=
  missing_iff _ _
example : tests check_56768805f4ca_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第五条（节选）　咸阳市、彬州市文物主管部门负责对大佛寺石窟及其附属文物的保护实施监督管理。
直接负责事项
-/
def check_09534db470f8_5 : Rule := ⟨.direct, "咸阳市、彬州市文物主管部门", "对大佛寺石窟及其附属文物的保护实施监督管理"⟩
theorem rule_09534db470f8_5 (x : Record) :
    assess check_09534db470f8_5 x = .missing ↔
      x.inScope check_09534db470f8_5.office check_09534db470f8_5.matter = .yes ∧
      allocation check_09534db470f8_5 x = .yes ∧ x.performed check_09534db470f8_5.office check_09534db470f8_5.matter = .no :=
  missing_iff _ _
example : tests check_09534db470f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第七条（节选）　市、县（市、区）人民政府生态环境主管部门负责本行政区域内大气污染防治的统一监督管理工作。
直接负责事项
-/
def check_c3614a2155ae_7 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境主管部门", "本行政区域内大气污染防治的统一监督管理工作"⟩
theorem rule_c3614a2155ae_7 (x : Record) :
    assess check_c3614a2155ae_7 x = .missing ↔
      x.inScope check_c3614a2155ae_7.office check_c3614a2155ae_7.matter = .yes ∧
      allocation check_c3614a2155ae_7 x = .yes ∧ x.performed check_c3614a2155ae_7.office check_c3614a2155ae_7.matter = .no :=
  missing_iff _ _
example : tests check_c3614a2155ae_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产保护、保存的组织、协调、监督和管理工作。
直接负责事项
-/
def check_f014826b5d4c_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产保护、保存的组织、协调、监督和管理工作"⟩
theorem rule_f014826b5d4c_6 (x : Record) :
    assess check_f014826b5d4c_6 x = .missing ↔
      x.inScope check_f014826b5d4c_6.office check_f014826b5d4c_6.matter = .yes ∧
      allocation check_f014826b5d4c_6 x = .yes ∧ x.performed check_f014826b5d4c_6.office check_f014826b5d4c_6.matter = .no :=
  missing_iff _ _
example : tests check_f014826b5d4c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
