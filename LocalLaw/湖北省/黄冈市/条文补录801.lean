import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第五条（节选）　民政部门负责养老服务的指导、监督和管理工作。
直接负责事项
-/
def check_2fd93f15a258_5 : Rule := ⟨.direct, "民政部门", "养老服务的指导、监督和管理工作"⟩
theorem rule_2fd93f15a258_5 (x : Record) :
    assess check_2fd93f15a258_5 x = .missing ↔
      x.inScope check_2fd93f15a258_5.office check_2fd93f15a258_5.matter = .yes ∧
      allocation check_2fd93f15a258_5 x = .yes ∧ x.performed check_2fd93f15a258_5.office check_2fd93f15a258_5.matter = .no :=
  missing_iff _ _
example : tests check_2fd93f15a258_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第七条（节选）　林业主管部门负责中心城区外古树名木的保护管理工作；
直接负责事项
-/
def check_0a9fe1ffa936_7 : Rule := ⟨.direct, "林业主管部门", "中心城区外古树名木的保护管理工作"⟩
theorem rule_0a9fe1ffa936_7 (x : Record) :
    assess check_0a9fe1ffa936_7 x = .missing ↔
      x.inScope check_0a9fe1ffa936_7.office check_0a9fe1ffa936_7.matter = .yes ∧
      allocation check_0a9fe1ffa936_7 x = .yes ∧ x.performed check_0a9fe1ffa936_7.office check_0a9fe1ffa936_7.matter = .no :=
  missing_iff _ _
example : tests check_0a9fe1ffa936_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三条（节选）　市和县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进工作的规划、协调、督促和检查。
直接负责事项
-/
def check_32969c8180e7_3 : Rule := ⟨.direct, "市和县（市、区）精神文明建设工作机构", "本行政区域内文明行为促进工作的规划、协调、督促和检查"⟩
theorem rule_32969c8180e7_3 (x : Record) :
    assess check_32969c8180e7_3 x = .missing ↔
      x.inScope check_32969c8180e7_3.office check_32969c8180e7_3.matter = .yes ∧
      allocation check_32969c8180e7_3 x = .yes ∧ x.performed check_32969c8180e7_3.office check_32969c8180e7_3.matter = .no :=
  missing_iff _ _
example : tests check_32969c8180e7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第五条（节选）　市自然资源和城乡建设部门负责既有住宅加装电梯用地管理、施工质量安全监督管理、规划审查和技术指标控制等工作；
直接负责事项
-/
def check_9b64ef0f7cd7_5 : Rule := ⟨.direct, "市自然资源和城乡建设部门", "既有住宅加装电梯用地管理、施工质量安全监督管理、规划审查和技术指标控制等工作"⟩
theorem rule_9b64ef0f7cd7_5 (x : Record) :
    assess check_9b64ef0f7cd7_5 x = .missing ↔
      x.inScope check_9b64ef0f7cd7_5.office check_9b64ef0f7cd7_5.matter = .yes ∧
      allocation check_9b64ef0f7cd7_5 x = .yes ∧ x.performed check_9b64ef0f7cd7_5.office check_9b64ef0f7cd7_5.matter = .no :=
  missing_iff _ _
example : tests check_9b64ef0f7cd7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第六条（节选）　生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_6d3924ce6023_6 : Rule := ⟨.direct, "生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_6d3924ce6023_6 (x : Record) :
    assess check_6d3924ce6023_6 x = .missing ↔
      x.inScope check_6d3924ce6023_6.office check_6d3924ce6023_6.matter = .yes ∧
      allocation check_6d3924ce6023_6 x = .yes ∧ x.performed check_6d3924ce6023_6.office check_6d3924ce6023_6.matter = .no :=
  missing_iff _ _
example : tests check_6d3924ce6023_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第十条（节选）　市人民政府生态环境主管部门负责白莲河库区水环境保护的统一监督管理工作。
直接负责事项
-/
def check_4d5783b3d225_10 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "白莲河库区水环境保护的统一监督管理工作"⟩
theorem rule_4d5783b3d225_10 (x : Record) :
    assess check_4d5783b3d225_10 x = .missing ↔
      x.inScope check_4d5783b3d225_10.office check_4d5783b3d225_10.matter = .yes ∧
      allocation check_4d5783b3d225_10 x = .yes ∧ x.performed check_4d5783b3d225_10.office check_4d5783b3d225_10.matter = .no :=
  missing_iff _ _
example : tests check_4d5783b3d225_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第六条（节选）　市人民政府城市管理执法机关负责全市违法建设查处工作的指导、监督；
直接负责事项
-/
def check_3d4d48a10e05_6 : Rule := ⟨.direct, "市人民政府城市管理执法机关", "全市违法建设查处工作的指导、监督"⟩
theorem rule_3d4d48a10e05_6 (x : Record) :
    assess check_3d4d48a10e05_6 x = .missing ↔
      x.inScope check_3d4d48a10e05_6.office check_3d4d48a10e05_6.matter = .yes ∧
      allocation check_3d4d48a10e05_6 x = .yes ∧ x.performed check_3d4d48a10e05_6.office check_3d4d48a10e05_6.matter = .no :=
  missing_iff _ _
example : tests check_3d4d48a10e05_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第五条（节选）　文物主管部门负责指导、协调和监督本行政区域内革命遗址遗迹保护管理工作。
直接负责事项
-/
def check_4b8fcd4debff_5 : Rule := ⟨.direct, "文物主管部门", "指导、协调和监督本行政区域内革命遗址遗迹保护管理工作"⟩
theorem rule_4b8fcd4debff_5 (x : Record) :
    assess check_4b8fcd4debff_5 x = .missing ↔
      x.inScope check_4b8fcd4debff_5.office check_4b8fcd4debff_5.matter = .yes ∧
      allocation check_4b8fcd4debff_5 x = .yes ∧ x.performed check_4b8fcd4debff_5.office check_4b8fcd4debff_5.matter = .no :=
  missing_iff _ _
example : tests check_4b8fcd4debff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
