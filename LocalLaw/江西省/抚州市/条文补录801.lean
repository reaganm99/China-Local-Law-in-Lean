import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第四条（节选）　市、县（区）人民政府市场监督管理部门负责本行政区域内电梯安全的监督管理工作。
直接负责事项
-/
def check_7de882cb0b8e_4 : Rule := ⟨.direct, "市、县（区）人民政府市场监督管理部门", "本行政区域内电梯安全的监督管理工作"⟩
theorem rule_7de882cb0b8e_4 (x : Record) :
    assess check_7de882cb0b8e_4 x = .missing ↔
      x.inScope check_7de882cb0b8e_4.office check_7de882cb0b8e_4.matter = .yes ∧
      allocation check_7de882cb0b8e_4 x = .yes ∧ x.performed check_7de882cb0b8e_4.office check_7de882cb0b8e_4.matter = .no :=
  missing_iff _ _
example : tests check_7de882cb0b8e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第二条（节选）　市、县（区）人民政府科学技术主管部门负责本行政区域内的科技创新工作。
直接负责事项
-/
def check_7ff552eea3f1_2 : Rule := ⟨.direct, "市、县（区）人民政府科学技术主管部门", "本行政区域内的科技创新工作"⟩
theorem rule_7ff552eea3f1_2 (x : Record) :
    assess check_7ff552eea3f1_2 x = .missing ↔
      x.inScope check_7ff552eea3f1_2.office check_7ff552eea3f1_2.matter = .yes ∧
      allocation check_7ff552eea3f1_2 x = .yes ∧ x.performed check_7ff552eea3f1_2.office check_7ff552eea3f1_2.matter = .no :=
  missing_iff _ _
example : tests check_7ff552eea3f1_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第五条（节选）　市、县（区）人民政府自然资源主管部门负责地下管线的规划管理工作。
直接负责事项
-/
def check_d8dcdb765c55_5 : Rule := ⟨.direct, "市、县（区）人民政府自然资源主管部门", "地下管线的规划管理工作"⟩
theorem rule_d8dcdb765c55_5 (x : Record) :
    assess check_d8dcdb765c55_5 x = .missing ↔
      x.inScope check_d8dcdb765c55_5.office check_d8dcdb765c55_5.matter = .yes ∧
      allocation check_d8dcdb765c55_5 x = .yes ∧ x.performed check_d8dcdb765c55_5.office check_d8dcdb765c55_5.matter = .no :=
  missing_iff _ _
example : tests check_d8dcdb765c55_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第四条（节选）　公安机关交通管理部门负责电动自行车的登记、通行等交通安全监督管理工作。
直接负责事项
-/
def check_3508e9d211d4_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的登记、通行等交通安全监督管理工作"⟩
theorem rule_3508e9d211d4_4 (x : Record) :
    assess check_3508e9d211d4_4 x = .missing ↔
      x.inScope check_3508e9d211d4_4.office check_3508e9d211d4_4.matter = .yes ∧
      allocation check_3508e9d211d4_4 x = .yes ∧ x.performed check_3508e9d211d4_4.office check_3508e9d211d4_4.matter = .no :=
  missing_iff _ _
example : tests check_3508e9d211d4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第六条（节选）　街道办事处、乡（镇）人民政府负责辖区内门前三包的具体组织实施和日常监督工作。
直接负责事项
-/
def check_8a5e562fd23f_6 : Rule := ⟨.direct, "街道办事处、乡（镇）人民政府", "辖区内门前三包的具体组织实施和日常监督工作"⟩
theorem rule_8a5e562fd23f_6 (x : Record) :
    assess check_8a5e562fd23f_6 x = .missing ↔
      x.inScope check_8a5e562fd23f_6.office check_8a5e562fd23f_6.matter = .yes ∧
      allocation check_8a5e562fd23f_6 x = .yes ∧ x.performed check_8a5e562fd23f_6.office check_8a5e562fd23f_6.matter = .no :=
  missing_iff _ _
example : tests check_8a5e562fd23f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
