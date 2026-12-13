import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十一条（节选）　物业共用部位、共用设施设备维修、更新和改造费用，按照下列规定承担，可以在住宅专项维修资金中列支：（一）专有部分的所需费用，由拥有专有部分的业主承担；（二）部分共用部分的所需费用，由拥有部分共用部分的业主按照其专有部分面积所占比例承担；（三）全体共用部分所需的费用，由物业管理区域内的全体业主按照其专有部分面积所占比例承担。
列举事项的分项归属
-/
def check_b8e68550ffb2_61 : Rule :=
  ⟨"物业共用部位、共用设施设备维修、更新和改造费用，按照下列规定承担，可以在住宅专项维修资金中列支：", .candidate, ["专有部分的所需费用，由拥有专有部分的业主承担", "部分共用部分的所需费用，由拥有部分共用部分的业主按照其专有部分面积所占比例承担", "全体共用部分所需的费用，由物业管理区域内的全体业主按照其专有部分面积所占比例承担"]⟩
theorem rule_b8e68550ffb2_61 (e : Evidence) :
    confirmed check_b8e68550ffb2_61 e = true ↔ e.sameCase = true ∧ e.common check_b8e68550ffb2_61.head = .yes ∧
      (∃ s ∈ check_b8e68550ffb2_61.items, matched check_b8e68550ffb2_61 e s = true) ∧
      (requiresAll check_b8e68550ffb2_61.mode = true → ∀ s ∈ check_b8e68550ffb2_61.items, accounted check_b8e68550ffb2_61 e s = true) :=
  confirmed_iff check_b8e68550ffb2_61 e
set_option maxRecDepth 4096 in
example : tests check_b8e68550ffb2_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十一条（节选）　下列区域为本市水生态环境重点保护区域：（一）长江（常州段）、长江魏村饮用水水源地；（二）本市域内太湖、滆湖，长荡湖；（三）溧阳南山水源涵养区、沙河水库水源涵养区、大溪水库水源涵养区、瓦屋山省级森林公园，金坛茅东山地水源涵养区、向阳水库水源涵养区、四棚洼生态公益林、方山森林公园；（四）中国大运河（常州段）；（五）苏南运河（常州段）、新孟河（常州段）；（六）其他需要重点保护的区域。
列举事项的分项归属
-/
def check_16696d088346_11 : Rule :=
  ⟨"下列区域为本市水生态环境重点保护区域：", .candidate, ["长江（常州段）、长江魏村饮用水水源地", "本市域内太湖、滆湖，长荡湖", "溧阳南山水源涵养区、沙河水库水源涵养区、大溪水库水源涵养区、瓦屋山省级森林公园，金坛茅东山地水源涵养区、向阳水库水源涵养区、四棚洼生态公益林、方山森林公园", "中国大运河（常州段）", "苏南运河（常州段）、新孟河（常州段）", "其他需要重点保护的区域"]⟩
theorem rule_16696d088346_11 (e : Evidence) :
    confirmed check_16696d088346_11 e = true ↔ e.sameCase = true ∧ e.common check_16696d088346_11.head = .yes ∧
      (∃ s ∈ check_16696d088346_11.items, matched check_16696d088346_11 e s = true) ∧
      (requiresAll check_16696d088346_11.mode = true → ∀ s ∈ check_16696d088346_11.items, accounted check_16696d088346_11 e s = true) :=
  confirmed_iff check_16696d088346_11 e
set_option maxRecDepth 4096 in
example : tests check_16696d088346_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十条（节选）　管理责任人应当履行下列职责：（一）按照本条例第十三条的规定设置生活垃圾分类收集设施设备。（二）保持生活垃圾分类收集设施设备完好以及周边环境整洁。（三）将已分类的生活垃圾分别交由符合相应要求的单位进行收集、运输。（四）建立生活垃圾分类投放日常管理制度，明确生活垃圾分类投放规范、投放时间和地点。（五）公示分类收运单位名称、联系方式、收运时间等作业信息，以及监督单位名称、联系方式等信息。（六）开展生活垃圾分类知识宣传，对生活垃圾分类投放行为进行指导、监督。（七）对不规范投放生活垃圾的行为进行劝阻、制止，并督促改正；对拒不改正的，及时向所在地县级市（区）城市管理主管部门或者镇人民政府、街道办事处报告，并协助处理。（八）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_677d81819e91_20 : Rule :=
  ⟨"管理责任人应当履行下列职责：", .role, ["按照本条例第十三条的规定设置生活垃圾分类收集设施设备", "保持生活垃圾分类收集设施设备完好以及周边环境整洁", "将已分类的生活垃圾分别交由符合相应要求的单位进行收集、运输", "建立生活垃圾分类投放日常管理制度，明确生活垃圾分类投放规范、投放时间和地点", "公示分类收运单位名称、联系方式、收运时间等作业信息，以及监督单位名称、联系方式等信息", "开展生活垃圾分类知识宣传，对生活垃圾分类投放行为进行指导、监督", "对不规范投放生活垃圾的行为进行劝阻、制止，并督促改正；对拒不改正的，及时向所在地县级市（区）城市管理主管部门或者镇人民政府、街道办事处报告，并协助处理", "法律、法规规定的其他职责"]⟩
theorem rule_677d81819e91_20 (e : Evidence) :
    confirmed check_677d81819e91_20 e = true ↔ e.sameCase = true ∧ e.common check_677d81819e91_20.head = .yes ∧
      (∃ s ∈ check_677d81819e91_20.items, matched check_677d81819e91_20 e s = true) ∧
      (requiresAll check_677d81819e91_20.mode = true → ∀ s ∈ check_677d81819e91_20.items, accounted check_677d81819e91_20 e s = true) :=
  confirmed_iff check_677d81819e91_20 e
set_option maxRecDepth 4096 in
example : tests check_677d81819e91_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
