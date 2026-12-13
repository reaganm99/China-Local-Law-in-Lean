import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十五条（节选）　清真食品生产经营者符合以下条件的，可以向市民族事务行政主管部门申领清真标识牌：（一）个体工商户业主是具有清真饮食习惯的少数民族公民；（二）从事清真食品生产经营的企业中负责清真食品生产经营的管理人员有具有清真饮食习惯的少数民族公民；（三）原料采购、主要制作、仓库储存、屠宰等主要岗位人员是具有清真饮食习惯的少数民族公民；（四）生产和经营的场地、设备、设施符合清真要求；（五）管理人员和从业人员经过清真食品业务培训；（六）制定有保证清真食品质量的培训制度、监督制度和管理制度。
列举事项的分项归属
-/
def check_5663b490f8fb_15 : Rule :=
  ⟨"清真食品生产经营者符合以下条件的，可以向市民族事务行政主管部门申领清真标识牌：", .candidate, ["个体工商户业主是具有清真饮食习惯的少数民族公民", "从事清真食品生产经营的企业中负责清真食品生产经营的管理人员有具有清真饮食习惯的少数民族公民", "原料采购、主要制作、仓库储存、屠宰等主要岗位人员是具有清真饮食习惯的少数民族公民", "生产和经营的场地、设备、设施符合清真要求", "管理人员和从业人员经过清真食品业务培训", "制定有保证清真食品质量的培训制度、监督制度和管理制度"]⟩
theorem rule_5663b490f8fb_15 (e : Evidence) :
    confirmed check_5663b490f8fb_15 e = true ↔ e.sameCase = true ∧ e.common check_5663b490f8fb_15.head = .yes ∧
      (∃ s ∈ check_5663b490f8fb_15.items, matched check_5663b490f8fb_15 e s = true) ∧
      (requiresAll check_5663b490f8fb_15.mode = true → ∀ s ∈ check_5663b490f8fb_15.items, accounted check_5663b490f8fb_15 e s = true) :=
  confirmed_iff check_5663b490f8fb_15 e
set_option maxRecDepth 4096 in
example : tests check_5663b490f8fb_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十九条（节选）　禁止以下列方式排放污水、废水和其他水污染物：（一）将废水稀释后排放；（二）擅自利用槽车、储水罐等运输工具或者容器转移排放；（三）采取间歇式排放的单位在环境保护行政主管部门确定的排放时间以外排放；（四）利用渗井、渗坑、高压灌注的方式排放；（五）其他擅自改变污水处理方式、不经法定排放口等规避监管的方式排放。
列举禁令的行为命中
-/
def check_04302eb74247_19 : Rule :=
  ⟨"禁止以下列方式排放污水、废水和其他水污染物：", .prohibited, ["将废水稀释后排放", "擅自利用槽车、储水罐等运输工具或者容器转移排放", "采取间歇式排放的单位在环境保护行政主管部门确定的排放时间以外排放", "利用渗井、渗坑、高压灌注的方式排放", "其他擅自改变污水处理方式、不经法定排放口等规避监管的方式排放"]⟩
theorem rule_04302eb74247_19 (e : Evidence) :
    confirmed check_04302eb74247_19 e = true ↔ e.sameCase = true ∧ e.common check_04302eb74247_19.head = .yes ∧
      (∃ s ∈ check_04302eb74247_19.items, matched check_04302eb74247_19 e s = true) ∧
      (requiresAll check_04302eb74247_19.mode = true → ∀ s ∈ check_04302eb74247_19.items, accounted check_04302eb74247_19 e s = true) :=
  confirmed_iff check_04302eb74247_19 e
set_option maxRecDepth 4096 in
example : tests check_04302eb74247_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
