import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第六条（节选）　公安部门应当履行下列职责：（一）合理设置登记办证点，办理犬只登记和年审，核发《养犬登记证》，建立养犬管理服务电子信息系统；（二）查处犬只扰民、伤人引起的治安案件；（三）查处犬只管理中阻碍执法人员执行公务的违法犯罪案件；（四）捕捉狂犬、没收投送禁养犬；（五）建设、管理犬只收容留检场所；（六）其他依法应当履行的职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3ff74e0b5e16_6 : Rule :=
  ⟨"公安部门应当履行下列职责：", .role, ["合理设置登记办证点，办理犬只登记和年审，核发《养犬登记证》，建立养犬管理服务电子信息系统", "查处犬只扰民、伤人引起的治安案件", "查处犬只管理中阻碍执法人员执行公务的违法犯罪案件", "捕捉狂犬、没收投送禁养犬", "建设、管理犬只收容留检场所", "其他依法应当履行的职责"]⟩
theorem rule_3ff74e0b5e16_6 (e : Evidence) :
    confirmed check_3ff74e0b5e16_6 e = true ↔ e.sameCase = true ∧ e.common check_3ff74e0b5e16_6.head = .yes ∧
      (∃ s ∈ check_3ff74e0b5e16_6.items, matched check_3ff74e0b5e16_6 e s = true) ∧
      (requiresAll check_3ff74e0b5e16_6.mode = true → ∀ s ∈ check_3ff74e0b5e16_6.items, accounted check_3ff74e0b5e16_6 e s = true) :=
  confirmed_iff check_3ff74e0b5e16_6 e
set_option maxRecDepth 4096 in
example : tests check_3ff74e0b5e16_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十五条（节选）　新建、改建、扩建下列建筑和场所时，应当按照标准补建、增（扩）建停车场（库）：（一）火车站、机场、码头、汽车站等交通枢纽；（二）学校、医院、体育馆（场）、影剧院、展览馆、图书馆、博物馆、宗教场所、旅游景点等公共场所；（三）大（中）型商场、集贸市场、宾馆、饭店等经营性场所；（四）行政事业单位等场所；（五）老旧住宅小区；（六）其他大型公共建筑。
连续编号分项核对·列举事项的分项归属
-/
def check_2801b7164ddf_15 : Rule :=
  ⟨"新建、改建、扩建下列建筑和场所时，应当按照标准补建、增（扩）建停车场（库）：", .candidate, ["火车站、机场、码头、汽车站等交通枢纽", "学校、医院、体育馆（场）、影剧院、展览馆、图书馆、博物馆、宗教场所、旅游景点等公共场所", "大（中）型商场、集贸市场、宾馆、饭店等经营性场所", "行政事业单位等场所", "老旧住宅小区", "其他大型公共建筑"]⟩
theorem rule_2801b7164ddf_15 (e : Evidence) :
    confirmed check_2801b7164ddf_15 e = true ↔ e.sameCase = true ∧ e.common check_2801b7164ddf_15.head = .yes ∧
      (∃ s ∈ check_2801b7164ddf_15.items, matched check_2801b7164ddf_15 e s = true) ∧
      (requiresAll check_2801b7164ddf_15.mode = true → ∀ s ∈ check_2801b7164ddf_15.items, accounted check_2801b7164ddf_15 e s = true) :=
  confirmed_iff check_2801b7164ddf_15 e
set_option maxRecDepth 4096 in
example : tests check_2801b7164ddf_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
