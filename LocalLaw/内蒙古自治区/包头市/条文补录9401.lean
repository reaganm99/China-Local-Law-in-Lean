import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十五条（节选）　市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_d46332588422_45 : Rule :=
  ⟨"市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_d46332588422_45 (e : Evidence) :
    review check_d46332588422_45 e = success check_d46332588422_45.mode ↔
    e.scope check_d46332588422_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d46332588422_45.authority = .yes ∧ e.version check_d46332588422_45.authority = .yes ∧
    route check_d46332588422_45 e = .yes ∧ e.performed check_d46332588422_45.act = .yes ∧
    e.conformity check_d46332588422_45.authority check_d46332588422_45.act = .yes :=
  success_iff check_d46332588422_45 e
example : tests check_d46332588422_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第八十四条（节选）　2008年行政区划调整后石拐区新增用地以及昆都仑区、青山区、东河区、九原区城市规划区外的规划管理，按照城市规划区内的规划管理的规定执行。
按明文援引核对办理
-/
def check_4bcc27febdad_84 : Rule :=
  ⟨"2008年行政区划调整后石拐区新增用地以及昆都仑区、青山区、东河区、九原区城市规划区外的规划管理，", "按照", "城市规划区内的规划管理的规定", "执行", .direct⟩
theorem rule_4bcc27febdad_84 (e : Evidence) :
    review check_4bcc27febdad_84 e = success check_4bcc27febdad_84.mode ↔
    e.scope check_4bcc27febdad_84.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4bcc27febdad_84.authority = .yes ∧ e.version check_4bcc27febdad_84.authority = .yes ∧
    route check_4bcc27febdad_84 e = .yes ∧ e.performed check_4bcc27febdad_84.act = .yes ∧
    e.conformity check_4bcc27febdad_84.authority check_4bcc27febdad_84.act = .yes :=
  success_iff check_4bcc27febdad_84 e
example : tests check_4bcc27febdad_84 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十二条（节选）　城市各类建设项目应当配套安排相应的绿化用地，其所占建设用地面积的比例应当按照国家、自治区和本市的规定执行。
按明文援引核对办理
-/
def check_fb6ea4ccd338_12 : Rule :=
  ⟨"城市各类建设项目应当配套安排相应的绿化用地，其所占建设用地面积的比例应当", "按照", "国家、自治区和本市的规定", "执行", .direct⟩
theorem rule_fb6ea4ccd338_12 (e : Evidence) :
    review check_fb6ea4ccd338_12 e = success check_fb6ea4ccd338_12.mode ↔
    e.scope check_fb6ea4ccd338_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fb6ea4ccd338_12.authority = .yes ∧ e.version check_fb6ea4ccd338_12.authority = .yes ∧
    route check_fb6ea4ccd338_12 e = .yes ∧ e.performed check_fb6ea4ccd338_12.act = .yes ∧
    e.conformity check_fb6ea4ccd338_12.authority check_fb6ea4ccd338_12.act = .yes :=
  success_iff check_fb6ea4ccd338_12 e
example : tests check_fb6ea4ccd338_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第八条（节选）　包头稀土高新技术产业开发区管理机构根据市人民政府规定，负责其区域内的妇女权益保障工作。
按明文援引核对办理
-/
def check_a0e9d924ed5c_8 : Rule :=
  ⟨"包头稀土高新技术产业开发区管理机构", "根据", "市人民政府规定", "负责其区域内的妇女权益保障工作", .direct⟩
theorem rule_a0e9d924ed5c_8 (e : Evidence) :
    review check_a0e9d924ed5c_8 e = success check_a0e9d924ed5c_8.mode ↔
    e.scope check_a0e9d924ed5c_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0e9d924ed5c_8.authority = .yes ∧ e.version check_a0e9d924ed5c_8.authority = .yes ∧
    route check_a0e9d924ed5c_8 e = .yes ∧ e.performed check_a0e9d924ed5c_8.act = .yes ∧
    e.conformity check_a0e9d924ed5c_8.authority check_a0e9d924ed5c_8.act = .yes :=
  success_iff check_a0e9d924ed5c_8 e
example : tests check_a0e9d924ed5c_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十一条（节选）　由政府投资新建、改建、扩建的市政设施，所需经费按财政体制列入政府年度财政预算，由市、旗县区人民政府市政设施主管部门组织建设，并按照建设项目的相关规定履行审批手续。
按明文援引核对办理
-/
def check_2adbdcce9b70_11 : Rule :=
  ⟨"由政府投资新建、改建、扩建的市政设施，所需经费按财政体制列入政府年度财政预算，由市、旗县区人民政府市政设施主管部门组织建设，并", "按照", "建设项目的相关规定", "履行审批手续", .direct⟩
theorem rule_2adbdcce9b70_11 (e : Evidence) :
    review check_2adbdcce9b70_11 e = success check_2adbdcce9b70_11.mode ↔
    e.scope check_2adbdcce9b70_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2adbdcce9b70_11.authority = .yes ∧ e.version check_2adbdcce9b70_11.authority = .yes ∧
    route check_2adbdcce9b70_11 e = .yes ∧ e.performed check_2adbdcce9b70_11.act = .yes ∧
    e.conformity check_2adbdcce9b70_11.authority check_2adbdcce9b70_11.act = .yes :=
  success_iff check_2adbdcce9b70_11 e
example : tests check_2adbdcce9b70_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十二条（节选）　城市桥涵管理单位应当按照有关规定组织实施对桥涵的巡视、检测和评估。
按明文援引核对办理
-/
def check_2adbdcce9b70_42 : Rule :=
  ⟨"城市桥涵管理单位应当", "按照", "有关规定", "组织实施对桥涵的巡视、检测和评估", .direct⟩
theorem rule_2adbdcce9b70_42 (e : Evidence) :
    review check_2adbdcce9b70_42 e = success check_2adbdcce9b70_42.mode ↔
    e.scope check_2adbdcce9b70_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2adbdcce9b70_42.authority = .yes ∧ e.version check_2adbdcce9b70_42.authority = .yes ∧
    route check_2adbdcce9b70_42 e = .yes ∧ e.performed check_2adbdcce9b70_42.act = .yes ∧
    e.conformity check_2adbdcce9b70_42.authority check_2adbdcce9b70_42.act = .yes :=
  success_iff check_2adbdcce9b70_42 e
example : tests check_2adbdcce9b70_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第六条（节选）　包头稀土高新技术产业开发区管理机构根据市人民政府规定，负责所辖区域内的未成年人保护工作。
按明文援引核对办理
-/
def check_99d6c6655cee_6 : Rule :=
  ⟨"包头稀土高新技术产业开发区管理机构", "根据", "市人民政府规定", "负责所辖区域内的未成年人保护工作", .direct⟩
theorem rule_99d6c6655cee_6 (e : Evidence) :
    review check_99d6c6655cee_6 e = success check_99d6c6655cee_6.mode ↔
    e.scope check_99d6c6655cee_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_99d6c6655cee_6.authority = .yes ∧ e.version check_99d6c6655cee_6.authority = .yes ∧
    route check_99d6c6655cee_6 e = .yes ∧ e.performed check_99d6c6655cee_6.act = .yes ∧
    e.conformity check_99d6c6655cee_6.authority check_99d6c6655cee_6.act = .yes :=
  success_iff check_99d6c6655cee_6 e
example : tests check_99d6c6655cee_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十六条（节选）　主要河道管理范围、保护范围发生变化的，应当根据前款规定履行相关程序。
按明文援引核对办理
-/
def check_882f73f9d970_16 : Rule :=
  ⟨"主要河道管理范围、保护范围发生变化的，应当", "根据", "前款规定", "履行相关程序", .direct⟩
theorem rule_882f73f9d970_16 (e : Evidence) :
    review check_882f73f9d970_16 e = success check_882f73f9d970_16.mode ↔
    e.scope check_882f73f9d970_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_882f73f9d970_16.authority = .yes ∧ e.version check_882f73f9d970_16.authority = .yes ∧
    route check_882f73f9d970_16 e = .yes ∧ e.performed check_882f73f9d970_16.act = .yes ∧
    e.conformity check_882f73f9d970_16.authority check_882f73f9d970_16.act = .yes :=
  success_iff check_882f73f9d970_16 e
example : tests check_882f73f9d970_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
