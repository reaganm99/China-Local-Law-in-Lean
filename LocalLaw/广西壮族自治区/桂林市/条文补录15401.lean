import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第八条（节选）　市容和环境卫生责任区以及责任人，按照属地管理的原则，依据下列规定确定：（一）城市道路和市政设施，由市、县级人民政府市容环境卫生行政主管部门负责；（二）公共设施和空中架设的管线，由设置者和管理者负责；（三）汽车、船舶、轨道交通等交通工具，由所有人或者经营者、管理者负责；（四）文体娱乐场所、广场、旅游景区、公园、城市绿地和公路、铁路、机场、车站、码头、公交站点等公共场所，由经营者、管理者负责；（五）商场、宾馆、饭店、集贸市场、展览展销场所以及其他临街店铺等经营场所，由经营者、管理者负责；（六）江河、湖泊、水塘、水渠等水域及岸线，由管理者负责；（七）实行物业管理的居住区，由物业服务单位负责，未实行物业管理的居住区由业主或者其委托的单位、人员负责；（八）机关、团体、企事业单位的管理区域，由本单位负责；（九）建设工地由施工单位和建设单位负责，待建用地由土地使用权人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_ce749d8b58c7_8 : Rule :=
  ⟨"市容和环境卫生责任区以及责任人，按照属地管理的原则，依据下列规定确定：", .candidate, ["城市道路和市政设施，由市、县级人民政府市容环境卫生行政主管部门负责", "公共设施和空中架设的管线，由设置者和管理者负责", "汽车、船舶、轨道交通等交通工具，由所有人或者经营者、管理者负责", "文体娱乐场所、广场、旅游景区、公园、城市绿地和公路、铁路、机场、车站、码头、公交站点等公共场所，由经营者、管理者负责", "商场、宾馆、饭店、集贸市场、展览展销场所以及其他临街店铺等经营场所，由经营者、管理者负责", "江河、湖泊、水塘、水渠等水域及岸线，由管理者负责", "实行物业管理的居住区，由物业服务单位负责，未实行物业管理的居住区由业主或者其委托的单位、人员负责", "机关、团体、企事业单位的管理区域，由本单位负责", "建设工地由施工单位和建设单位负责，待建用地由土地使用权人负责"]⟩
theorem rule_ce749d8b58c7_8 (e : Evidence) :
    confirmed check_ce749d8b58c7_8 e = true ↔ e.sameCase = true ∧ e.common check_ce749d8b58c7_8.head = .yes ∧
      (∃ s ∈ check_ce749d8b58c7_8.items, matched check_ce749d8b58c7_8 e s = true) ∧
      (requiresAll check_ce749d8b58c7_8.mode = true → ∀ s ∈ check_ce749d8b58c7_8.items, accounted check_ce749d8b58c7_8 e s = true) :=
  confirmed_iff check_ce749d8b58c7_8 e
set_option maxRecDepth 4096 in
example : tests check_ce749d8b58c7_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第九条（节选）　市容和环境卫生责任人负责责任区内的市容美化、卫生保洁等工作：（一）保持责任区市容整洁，车辆停放有序；（二）保持责任区环境卫生整洁，无暴露垃圾、渣土、粪便和污水，按照规定设置公共环境卫生设施并保持整洁；（三）保持责任区路面平整、排水通畅；（四）保持水域责任区水面清洁，无垃圾、粪便、油污、动物尸体；（五）法律法规规定的其他市容和环境卫生工作。
连续编号分项核对·列举事项的分项归属
-/
def check_ce749d8b58c7_9 : Rule :=
  ⟨"市容和环境卫生责任人负责责任区内的市容美化、卫生保洁等工作：", .candidate, ["保持责任区市容整洁，车辆停放有序", "保持责任区环境卫生整洁，无暴露垃圾、渣土、粪便和污水，按照规定设置公共环境卫生设施并保持整洁", "保持责任区路面平整、排水通畅", "保持水域责任区水面清洁，无垃圾、粪便、油污、动物尸体", "法律法规规定的其他市容和环境卫生工作"]⟩
theorem rule_ce749d8b58c7_9 (e : Evidence) :
    confirmed check_ce749d8b58c7_9 e = true ↔ e.sameCase = true ∧ e.common check_ce749d8b58c7_9.head = .yes ∧
      (∃ s ∈ check_ce749d8b58c7_9.items, matched check_ce749d8b58c7_9 e s = true) ∧
      (requiresAll check_ce749d8b58c7_9.mode = true → ∀ s ∈ check_ce749d8b58c7_9.items, accounted check_ce749d8b58c7_9 e s = true) :=
  confirmed_iff check_ce749d8b58c7_9 e
set_option maxRecDepth 4096 in
example : tests check_ce749d8b58c7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十二条（节选）　城市绿地建设按照下列规定分工负责：（一）城市公园绿地、防护绿地及区域绿地的绿化建设由城市绿化行政主管部门负责；（二）城市道路、桥梁、防汛等建设项目附属绿地的绿化建设由项目建设单位负责；（三）新建、扩建、改建的居住区附属绿地的绿化建设由建设单位负责；（四）单位附属绿地和本单位管界内防护绿地的绿化建设由本单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_745aa61d92a0_12 : Rule :=
  ⟨"城市绿地建设按照下列规定分工负责：", .candidate, ["城市公园绿地、防护绿地及区域绿地的绿化建设由城市绿化行政主管部门负责", "城市道路、桥梁、防汛等建设项目附属绿地的绿化建设由项目建设单位负责", "新建、扩建、改建的居住区附属绿地的绿化建设由建设单位负责", "单位附属绿地和本单位管界内防护绿地的绿化建设由本单位负责"]⟩
theorem rule_745aa61d92a0_12 (e : Evidence) :
    confirmed check_745aa61d92a0_12 e = true ↔ e.sameCase = true ∧ e.common check_745aa61d92a0_12.head = .yes ∧
      (∃ s ∈ check_745aa61d92a0_12.items, matched check_745aa61d92a0_12 e s = true) ∧
      (requiresAll check_745aa61d92a0_12.mode = true → ∀ s ∈ check_745aa61d92a0_12.items, accounted check_745aa61d92a0_12 e s = true) :=
  confirmed_iff check_745aa61d92a0_12 e
set_option maxRecDepth 4096 in
example : tests check_745aa61d92a0_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
