import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第十五条（节选）　遵守下列生态环保文明行为规范：（一）按规定分类、投放垃圾；（二）不得在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；（三）科学施用农药化肥，依法处置农业生产废弃物；（四）其他应当遵守的生态环保文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_b4f5e94db980_15 : Rule :=
  ⟨"遵守下列生态环保文明行为规范：", .candidate, ["按规定分类、投放垃圾", "不得在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质", "科学施用农药化肥，依法处置农业生产废弃物", "其他应当遵守的生态环保文明行为"]⟩
theorem rule_b4f5e94db980_15 (e : Evidence) :
    confirmed check_b4f5e94db980_15 e = true ↔ e.sameCase = true ∧ e.common check_b4f5e94db980_15.head = .yes ∧
      (∃ s ∈ check_b4f5e94db980_15.items, matched check_b4f5e94db980_15 e s = true) ∧
      (requiresAll check_b4f5e94db980_15.mode = true → ∀ s ∈ check_b4f5e94db980_15.items, accounted check_b4f5e94db980_15 e s = true) :=
  confirmed_iff check_b4f5e94db980_15 e
set_option maxRecDepth 4096 in
example : tests check_b4f5e94db980_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第十六条（节选）　遵守下列旅游文明行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）遵守景区管理规定和行为公约；（三）爱护英雄烈士纪念设施，遵守英雄烈士祭扫制度和礼仪规范；（四）爱护旅游设施，不随意刻划、涂画、张贴、攀爬；（五）不擅自进入未开放的区域或者景区（点）游玩；（六）其他应当遵守的旅游文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b4f5e94db980_16 : Rule :=
  ⟨"遵守下列旅游文明行为规范：", .candidate, ["尊重当地风俗习惯、文化传统和宗教信仰", "遵守景区管理规定和行为公约", "爱护英雄烈士纪念设施，遵守英雄烈士祭扫制度和礼仪规范", "爱护旅游设施，不随意刻划、涂画、张贴、攀爬", "不擅自进入未开放的区域或者景区（点）游玩", "其他应当遵守的旅游文明行为规范"]⟩
theorem rule_b4f5e94db980_16 (e : Evidence) :
    confirmed check_b4f5e94db980_16 e = true ↔ e.sameCase = true ∧ e.common check_b4f5e94db980_16.head = .yes ∧
      (∃ s ∈ check_b4f5e94db980_16.items, matched check_b4f5e94db980_16 e s = true) ∧
      (requiresAll check_b4f5e94db980_16.mode = true → ∀ s ∈ check_b4f5e94db980_16.items, accounted check_b4f5e94db980_16 e s = true) :=
  confirmed_iff check_b4f5e94db980_16 e
set_option maxRecDepth 4096 in
example : tests check_b4f5e94db980_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第十八条（节选）　遵守下列医疗文明行为规范：（一）遵守就医场所秩序，有序排队等候；（二）尊重和理解医疗卫生人员，配合开展诊疗活动；（三）依法、文明处理医疗纠纷，不扰乱就医场所正常诊疗秩序；（四）其他应当遵守的医疗文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b4f5e94db980_18 : Rule :=
  ⟨"遵守下列医疗文明行为规范：", .candidate, ["遵守就医场所秩序，有序排队等候", "尊重和理解医疗卫生人员，配合开展诊疗活动", "依法、文明处理医疗纠纷，不扰乱就医场所正常诊疗秩序", "其他应当遵守的医疗文明行为规范"]⟩
theorem rule_b4f5e94db980_18 (e : Evidence) :
    confirmed check_b4f5e94db980_18 e = true ↔ e.sameCase = true ∧ e.common check_b4f5e94db980_18.head = .yes ∧
      (∃ s ∈ check_b4f5e94db980_18.items, matched check_b4f5e94db980_18 e s = true) ∧
      (requiresAll check_b4f5e94db980_18.mode = true → ∀ s ∈ check_b4f5e94db980_18.items, accounted check_b4f5e94db980_18 e s = true) :=
  confirmed_iff check_b4f5e94db980_18 e
set_option maxRecDepth 4096 in
example : tests check_b4f5e94db980_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十一条（节选）　遵守下列校园文明行为规范：（一）立德树人，尊师重教，培育优良校风，防止校园欺凌，建设安全文明校园；（二）加强师德师风建设，尊重爱护学生，培养学生良好文明行为习惯；（三）尊敬师长，团结同学，遵守教育教学秩序；（四）其他应当遵守的校园文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b4f5e94db980_21 : Rule :=
  ⟨"遵守下列校园文明行为规范：", .candidate, ["立德树人，尊师重教，培育优良校风，防止校园欺凌，建设安全文明校园", "加强师德师风建设，尊重爱护学生，培养学生良好文明行为习惯", "尊敬师长，团结同学，遵守教育教学秩序", "其他应当遵守的校园文明行为规范"]⟩
theorem rule_b4f5e94db980_21 (e : Evidence) :
    confirmed check_b4f5e94db980_21 e = true ↔ e.sameCase = true ∧ e.common check_b4f5e94db980_21.head = .yes ∧
      (∃ s ∈ check_b4f5e94db980_21.items, matched check_b4f5e94db980_21 e s = true) ∧
      (requiresAll check_b4f5e94db980_21.mode = true → ∀ s ∈ check_b4f5e94db980_21.items, accounted check_b4f5e94db980_21 e s = true) :=
  confirmed_iff check_b4f5e94db980_21 e
set_option maxRecDepth 4096 in
example : tests check_b4f5e94db980_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
