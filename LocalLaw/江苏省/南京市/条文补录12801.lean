import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第七条（节选）　下列范围严禁占用：（一）桥面及有碍行车安全的地段；（二）公交车站；（三）地下管线的闸阀、检查井、雨水井、窨井使用和操作范围。
列举禁令的行为命中
-/
def check_bb4c8abab332_7 : Rule :=
  ⟨"下列范围严禁占用：", .prohibited, ["桥面及有碍行车安全的地段", "公交车站", "地下管线的闸阀、检查井、雨水井、窨井使用和操作范围"]⟩
theorem rule_bb4c8abab332_7 (e : Evidence) :
    confirmed check_bb4c8abab332_7 e = true ↔ e.sameCase = true ∧ e.common check_bb4c8abab332_7.head = .yes ∧
      (∃ s ∈ check_bb4c8abab332_7.items, matched check_bb4c8abab332_7 e s = true) ∧
      (requiresAll check_bb4c8abab332_7.mode = true → ∀ s ∈ check_bb4c8abab332_7.items, accounted check_bb4c8abab332_7 e s = true) :=
  confirmed_iff check_bb4c8abab332_7 e
set_option maxRecDepth 4096 in
example : tests check_bb4c8abab332_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十二条（节选）　志愿者协会的职责：（一）负责志愿者招募、培训、考核、表彰等管理工作；（二）制定志愿服务计划，组织志愿服务活动；（三）指导单位和个人开展志愿服务活动；（四）维护志愿者合法权益，为志愿者提供必要的帮助；（五）接受、使用和管理志愿服务的资金、物资；（六）开展志愿服务的宣传与交流活动；（七）履行志愿者协会章程规定的其他职责。
职责清单中适用项目的记录
-/
def check_da3237635d9a_12 : Rule :=
  ⟨"志愿者协会的职责：", .role, ["负责志愿者招募、培训、考核、表彰等管理工作", "制定志愿服务计划，组织志愿服务活动", "指导单位和个人开展志愿服务活动", "维护志愿者合法权益，为志愿者提供必要的帮助", "接受、使用和管理志愿服务的资金、物资", "开展志愿服务的宣传与交流活动", "履行志愿者协会章程规定的其他职责"]⟩
theorem rule_da3237635d9a_12 (e : Evidence) :
    confirmed check_da3237635d9a_12 e = true ↔ e.sameCase = true ∧ e.common check_da3237635d9a_12.head = .yes ∧
      (∃ s ∈ check_da3237635d9a_12.items, matched check_da3237635d9a_12 e s = true) ∧
      (requiresAll check_da3237635d9a_12.mode = true → ∀ s ∈ check_da3237635d9a_12.items, accounted check_da3237635d9a_12 e s = true) :=
  confirmed_iff check_da3237635d9a_12 e
set_option maxRecDepth 4096 in
example : tests check_da3237635d9a_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第四十八条（节选）　市、区相关行政主管部门分别负责下列农村房屋管理工作：（一）房屋安全行政主管部门负责统一指导和综合监督农村房屋使用安全管理工作；（二）规划行政主管部门负责农村房屋建设的规划管理工作，编制农民住房套型设计图集、推广设计方案；（三）城乡建设行政主管部门负责指导和监督农村房屋建设，指导农村危房改造；（四）国土资源行政主管部门负责农村房屋建设的用地指导和监督。
列举事项的分项归属
-/
def check_6d2f56e34b06_48 : Rule :=
  ⟨"市、区相关行政主管部门分别负责下列农村房屋管理工作：", .candidate, ["房屋安全行政主管部门负责统一指导和综合监督农村房屋使用安全管理工作", "规划行政主管部门负责农村房屋建设的规划管理工作，编制农民住房套型设计图集、推广设计方案", "城乡建设行政主管部门负责指导和监督农村房屋建设，指导农村危房改造", "国土资源行政主管部门负责农村房屋建设的用地指导和监督"]⟩
theorem rule_6d2f56e34b06_48 (e : Evidence) :
    confirmed check_6d2f56e34b06_48 e = true ↔ e.sameCase = true ∧ e.common check_6d2f56e34b06_48.head = .yes ∧
      (∃ s ∈ check_6d2f56e34b06_48.items, matched check_6d2f56e34b06_48 e s = true) ∧
      (requiresAll check_6d2f56e34b06_48.mode = true → ∀ s ∈ check_6d2f56e34b06_48.items, accounted check_6d2f56e34b06_48 e s = true) :=
  confirmed_iff check_6d2f56e34b06_48 e
set_option maxRecDepth 4096 in
example : tests check_6d2f56e34b06_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第四十三条（节选）　城乡建设行政主管部门履行民用建筑节能的监督管理职责：（一）宣传、执行有关民用建筑节能的法律、法规，普及节能知识；（二）参与制定鼓励、扶持民用建筑节能的政策和措施；（三）对新建民用建筑节能、既有民用建筑节能改造以及民用建筑用能系统运行等实施监督管理；（四）检查督促市民用建筑节能管理机构具体实施民用建筑节能的日常管理工作；（五）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_4ac63fd6c002_43 : Rule :=
  ⟨"城乡建设行政主管部门履行民用建筑节能的监督管理职责：", .role, ["宣传、执行有关民用建筑节能的法律、法规，普及节能知识", "参与制定鼓励、扶持民用建筑节能的政策和措施", "对新建民用建筑节能、既有民用建筑节能改造以及民用建筑用能系统运行等实施监督管理", "检查督促市民用建筑节能管理机构具体实施民用建筑节能的日常管理工作", "法律、法规规定的其他职责"]⟩
theorem rule_4ac63fd6c002_43 (e : Evidence) :
    confirmed check_4ac63fd6c002_43 e = true ↔ e.sameCase = true ∧ e.common check_4ac63fd6c002_43.head = .yes ∧
      (∃ s ∈ check_4ac63fd6c002_43.items, matched check_4ac63fd6c002_43 e s = true) ∧
      (requiresAll check_4ac63fd6c002_43.mode = true → ∀ s ∈ check_4ac63fd6c002_43.items, accounted check_4ac63fd6c002_43 e s = true) :=
  confirmed_iff check_4ac63fd6c002_43 e
set_option maxRecDepth 4096 in
example : tests check_4ac63fd6c002_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十七条（节选）　台湾同胞投资者投资举办下列项目的生产性企业，经有权税务部门批准，减按15％的税率缴纳企业所得税:（一）技术密集、知识密集型的项目；（二）投资在3000万美元以上，回收投资时间长的项目；（三）能源、交通、港口建设的项目。
列举事项的分项归属
-/
def check_d2c817345546_17 : Rule :=
  ⟨"台湾同胞投资者投资举办下列项目的生产性企业，经有权税务部门批准，减按15％的税率缴纳企业所得税:", .candidate, ["技术密集、知识密集型的项目", "投资在3000万美元以上，回收投资时间长的项目", "能源、交通、港口建设的项目"]⟩
theorem rule_d2c817345546_17 (e : Evidence) :
    confirmed check_d2c817345546_17 e = true ↔ e.sameCase = true ∧ e.common check_d2c817345546_17.head = .yes ∧
      (∃ s ∈ check_d2c817345546_17.items, matched check_d2c817345546_17 e s = true) ∧
      (requiresAll check_d2c817345546_17.mode = true → ∀ s ∈ check_d2c817345546_17.items, accounted check_d2c817345546_17 e s = true) :=
  confirmed_iff check_d2c817345546_17 e
set_option maxRecDepth 4096 in
example : tests check_d2c817345546_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
