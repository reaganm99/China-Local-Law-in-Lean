import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第六条（节选）　房地产行政主管部门负责督促住宅小区物业服务企业按照物业管理规定和合同约定进行停车场管理。
直接负责事项
-/
def check_526414e6e088_6 : Rule := ⟨.direct, "房地产行政主管部门", "督促住宅小区物业服务企业按照物业管理规定和合同约定进行停车场管理"⟩
theorem rule_526414e6e088_6 (x : Record) :
    assess check_526414e6e088_6 x = .missing ↔
      x.inScope check_526414e6e088_6.office check_526414e6e088_6.matter = .yes ∧
      allocation check_526414e6e088_6 x = .yes ∧ x.performed check_526414e6e088_6.office check_526414e6e088_6.matter = .no :=
  missing_iff _ _
example : tests check_526414e6e088_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第五条（节选）　县（市、区）城镇排水与污水处理主管部门负责本辖区内城镇排水与污水处理的监督管理工作。
直接负责事项
-/
def check_81ad4ce469b3_5 : Rule := ⟨.direct, "县（市、区）城镇排水与污水处理主管部门", "本辖区内城镇排水与污水处理的监督管理工作"⟩
theorem rule_81ad4ce469b3_5 (x : Record) :
    assess check_81ad4ce469b3_5 x = .missing ↔
      x.inScope check_81ad4ce469b3_5.office check_81ad4ce469b3_5.matter = .yes ∧
      allocation check_81ad4ce469b3_5 x = .yes ∧ x.performed check_81ad4ce469b3_5.office check_81ad4ce469b3_5.matter = .no :=
  missing_iff _ _
example : tests check_81ad4ce469b3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第五条（节选）　市、县（市）城乡建设行政主管部门负责本辖区内房屋装饰装修环节的安全管理工作。
直接负责事项
-/
def check_706422380809_5 : Rule := ⟨.direct, "市、县（市）城乡建设行政主管部门", "本辖区内房屋装饰装修环节的安全管理工作"⟩
theorem rule_706422380809_5 (x : Record) :
    assess check_706422380809_5 x = .missing ↔
      x.inScope check_706422380809_5.office check_706422380809_5.matter = .yes ∧
      allocation check_706422380809_5 x = .yes ∧ x.performed check_706422380809_5.office check_706422380809_5.matter = .no :=
  missing_iff _ _
example : tests check_706422380809_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第五条（节选）　自然资源和规划部门负责既有住宅加装电梯的规划审查工作。
直接负责事项
-/
def check_5f2d3d3fe0f5_5 : Rule := ⟨.direct, "自然资源和规划部门", "既有住宅加装电梯的规划审查工作"⟩
theorem rule_5f2d3d3fe0f5_5 (x : Record) :
    assess check_5f2d3d3fe0f5_5 x = .missing ↔
      x.inScope check_5f2d3d3fe0f5_5.office check_5f2d3d3fe0f5_5.matter = .yes ∧
      allocation check_5f2d3d3fe0f5_5 x = .yes ∧ x.performed check_5f2d3d3fe0f5_5.office check_5f2d3d3fe0f5_5.matter = .no :=
  missing_iff _ _
example : tests check_5f2d3d3fe0f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第五条（节选）　城市管理部门负责市政公用设施中海绵城市设施运营维护的监督管理工作。
直接负责事项
-/
def check_1dc2b558c1ff_5 : Rule := ⟨.direct, "城市管理部门", "市政公用设施中海绵城市设施运营维护的监督管理工作"⟩
theorem rule_1dc2b558c1ff_5 (x : Record) :
    assess check_1dc2b558c1ff_5 x = .missing ↔
      x.inScope check_1dc2b558c1ff_5.office check_1dc2b558c1ff_5.matter = .yes ∧
      allocation check_1dc2b558c1ff_5 x = .yes ∧ x.performed check_1dc2b558c1ff_5.office check_1dc2b558c1ff_5.matter = .no :=
  missing_iff _ _
example : tests check_1dc2b558c1ff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第五条（节选）　公安机关交通管理部门负责电动自行车登记和交通安全管理。
直接负责事项
-/
def check_0f57e5f208ac_5 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车登记和交通安全管理"⟩
theorem rule_0f57e5f208ac_5 (x : Record) :
    assess check_0f57e5f208ac_5 x = .missing ↔
      x.inScope check_0f57e5f208ac_5.office check_0f57e5f208ac_5.matter = .yes ∧
      allocation check_0f57e5f208ac_5 x = .yes ∧ x.performed check_0f57e5f208ac_5.office check_0f57e5f208ac_5.matter = .no :=
  missing_iff _ _
example : tests check_0f57e5f208ac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第五条（节选）　自然资源主管部门负责矿山生态修复的指导、协调、检查。
直接负责事项
-/
def check_8b5312fe23c7_5 : Rule := ⟨.direct, "自然资源主管部门", "矿山生态修复的指导、协调、检查"⟩
theorem rule_8b5312fe23c7_5 (x : Record) :
    assess check_8b5312fe23c7_5 x = .missing ↔
      x.inScope check_8b5312fe23c7_5.office check_8b5312fe23c7_5.matter = .yes ∧
      allocation check_8b5312fe23c7_5 x = .yes ∧ x.performed check_8b5312fe23c7_5.office check_8b5312fe23c7_5.matter = .no :=
  missing_iff _ _
example : tests check_8b5312fe23c7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十三条（节选）　交通运输主管部门、海事管理机构应当按照各自职责做好饮用水水源地港口、船舶的水污染防治和航运污染事故的防范以及应急处置工作。
职责分工事项
-/
def check_915e26d67ffc_23 : Rule := ⟨.allocated, "交通运输主管部门、海事管理机构", "做好饮用水水源地港口、船舶的水污染防治和航运污染事故的防范以及应急处置工作"⟩
theorem rule_915e26d67ffc_23 (x : Record) :
    assess check_915e26d67ffc_23 x = .missing ↔
      x.inScope check_915e26d67ffc_23.office check_915e26d67ffc_23.matter = .yes ∧
      allocation check_915e26d67ffc_23 x = .yes ∧ x.performed check_915e26d67ffc_23.office check_915e26d67ffc_23.matter = .no :=
  missing_iff _ _
example : tests check_915e26d67ffc_23 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
