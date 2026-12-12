import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第四条（节选）　特种设备安全监督管理部门负责本行政区域内住宅电梯安全监督管理工作。
直接负责事项
-/
def check_4863eca0bb04_4 : Rule := ⟨.direct, "特种设备安全监督管理部门", "本行政区域内住宅电梯安全监督管理工作"⟩
theorem rule_4863eca0bb04_4 (x : Record) :
    assess check_4863eca0bb04_4 x = .missing ↔
      x.inScope check_4863eca0bb04_4.office check_4863eca0bb04_4.matter = .yes ∧
      allocation check_4863eca0bb04_4 x = .yes ∧ x.performed check_4863eca0bb04_4.office check_4863eca0bb04_4.matter = .no :=
  missing_iff _ _
example : tests check_4863eca0bb04_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第四条（节选）　发展改革、自然资源和规划、财政、市场监管、卫生等有关部门应当按照各自职责，共同做好生活污水排放相关工作。
职责分工事项
-/
def check_0ab94f3eed60_4 : Rule := ⟨.allocated, "发展改革、自然资源和规划、财政、市场监管、卫生等有关部门", "共同做好生活污水排放相关工作"⟩
theorem rule_0ab94f3eed60_4 (x : Record) :
    assess check_0ab94f3eed60_4 x = .missing ↔
      x.inScope check_0ab94f3eed60_4.office check_0ab94f3eed60_4.matter = .yes ∧
      allocation check_0ab94f3eed60_4 x = .yes ∧ x.performed check_0ab94f3eed60_4.office check_0ab94f3eed60_4.matter = .no :=
  missing_iff _ _
example : tests check_0ab94f3eed60_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第六条（节选）　自然资源和规划部门负责对能源矿产资源开采、地质环境治理等活动和已收储土地等地块扬尘污染防治实施监督管理。
直接负责事项
-/
def check_94eb813a40e6_6 : Rule := ⟨.direct, "自然资源和规划部门", "对能源矿产资源开采、地质环境治理等活动和已收储土地等地块扬尘污染防治实施监督管理"⟩
theorem rule_94eb813a40e6_6 (x : Record) :
    assess check_94eb813a40e6_6 x = .missing ↔
      x.inScope check_94eb813a40e6_6.office check_94eb813a40e6_6.matter = .yes ∧
      allocation check_94eb813a40e6_6 x = .yes ∧ x.performed check_94eb813a40e6_6.office check_94eb813a40e6_6.matter = .no :=
  missing_iff _ _
example : tests check_94eb813a40e6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第五条（节选）　市场监督管理部门负责对既有多层住宅加装电梯的安装、检验检测、使用、维护保养等实施监督管理。
直接负责事项
-/
def check_39a349172ede_5 : Rule := ⟨.direct, "市场监督管理部门", "对既有多层住宅加装电梯的安装、检验检测、使用、维护保养等实施监督管理"⟩
theorem rule_39a349172ede_5 (x : Record) :
    assess check_39a349172ede_5 x = .missing ↔
      x.inScope check_39a349172ede_5.office check_39a349172ede_5.matter = .yes ∧
      allocation check_39a349172ede_5 x = .yes ∧ x.performed check_39a349172ede_5.office check_39a349172ede_5.matter = .no :=
  missing_iff _ _
example : tests check_39a349172ede_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第四条（节选）　县、区生态环境主管部门负责本辖区内机动车和非道路移动机械排气污染防治工作的监督管理。
直接负责事项
-/
def check_d9ed3b481b33_4 : Rule := ⟨.direct, "县、区生态环境主管部门", "本辖区内机动车和非道路移动机械排气污染防治工作的监督管理"⟩
theorem rule_d9ed3b481b33_4 (x : Record) :
    assess check_d9ed3b481b33_4 x = .missing ↔
      x.inScope check_d9ed3b481b33_4.office check_d9ed3b481b33_4.matter = .yes ∧
      allocation check_d9ed3b481b33_4 x = .yes ∧ x.performed check_d9ed3b481b33_4.office check_d9ed3b481b33_4.matter = .no :=
  missing_iff _ _
example : tests check_d9ed3b481b33_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文节选
第三条（节选）　公安部门负责烟花爆竹的公共安全管理。
直接负责事项
-/
def check_349555d1f05d_3 : Rule := ⟨.direct, "公安部门", "烟花爆竹的公共安全管理"⟩
theorem rule_349555d1f05d_3 (x : Record) :
    assess check_349555d1f05d_3 x = .missing ↔
      x.inScope check_349555d1f05d_3.office check_349555d1f05d_3.matter = .yes ∧
      allocation check_349555d1f05d_3 x = .yes ∧ x.performed check_349555d1f05d_3.office check_349555d1f05d_3.matter = .no :=
  missing_iff _ _
example : tests check_349555d1f05d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第七条（节选）　自然资源和规划部门负责将生活垃圾分类设施建设内容纳入相关规划。
直接负责事项
-/
def check_31ab88d00845_7 : Rule := ⟨.direct, "自然资源和规划部门", "将生活垃圾分类设施建设内容纳入相关规划"⟩
theorem rule_31ab88d00845_7 (x : Record) :
    assess check_31ab88d00845_7 x = .missing ↔
      x.inScope check_31ab88d00845_7.office check_31ab88d00845_7.matter = .yes ∧
      allocation check_31ab88d00845_7 x = .yes ∧ x.performed check_31ab88d00845_7.office check_31ab88d00845_7.matter = .no :=
  missing_iff _ _
example : tests check_31ab88d00845_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第四条（节选）　市场监督管理部门负责查处以餐厨垃圾为原料生产、加工食品的违法行为。
直接负责事项
-/
def check_0a50ec50996c_4 : Rule := ⟨.direct, "市场监督管理部门", "查处以餐厨垃圾为原料生产、加工食品的违法行为"⟩
theorem rule_0a50ec50996c_4 (x : Record) :
    assess check_0a50ec50996c_4 x = .missing ↔
      x.inScope check_0a50ec50996c_4.office check_0a50ec50996c_4.matter = .yes ∧
      allocation check_0a50ec50996c_4 x = .yes ∧ x.performed check_0a50ec50996c_4.office check_0a50ec50996c_4.matter = .no :=
  missing_iff _ _
example : tests check_0a50ec50996c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
