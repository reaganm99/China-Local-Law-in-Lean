import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第七条（节选）　传统村落所在地村民委员会应当履行下列工作职责:（一）参与传统村落保护发展规划的编制和实施，宣传传统村落保护的相关法律、法规；（二）依法将传统村落保护事项纳入村规民约，引导村民按照传统村落保护要求，保护文物古迹，合理使用传统建筑；
按引导语核对前两项义务
-/
def check_caf39de3900f_7 : Rule :=
  ⟨"传统村落所在地村民委员会应当履行下列工作职责", .must, "参与传统村落保护发展规划的编制和实施，宣传传统村落保护的相关法律、法规", "依法将传统村落保护事项纳入村规民约，引导村民按照传统村落保护要求，保护文物古迹，合理使用传统建筑"⟩
theorem rule_caf39de3900f_7 (e : Evidence) (i : Position) :
    review check_caf39de3900f_7 e i = .fulfilled ↔
    e.applies check_caf39de3900f_7 i (words check_caf39de3900f_7 i) = .yes ∧
    e.fact check_caf39de3900f_7 i (words check_caf39de3900f_7 i) = .yes :=
  positive_iff check_caf39de3900f_7 e i
example : tests check_caf39de3900f_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第四十一条（节选）　本条例中下列用语的含义：（一）居家养老服务机构，是指专门从事居家养老服务的法人或者非法人组织，包括但不限于乡镇（街道）居家养老服务中心和村（社区）居家养老服务照料中心、居家养老服务站（点）等。（二）居家养老服务设施，是指为居家养老服务配套建设的用房、场地及其附属设施。
按引导语核对前两项的归属
-/
def check_1c4d12b4644d_41 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构，是指专门从事居家养老服务的法人或者非法人组织，包括但不限于乡镇（街道）居家养老服务中心和村（社区）居家养老服务照料中心、居家养老服务站（点）等", "居家养老服务设施，是指为居家养老服务配套建设的用房、场地及其附属设施"⟩
theorem rule_1c4d12b4644d_41 (e : Evidence) (i : Position) :
    review check_1c4d12b4644d_41 e i = .listed ↔
    e.applies check_1c4d12b4644d_41 i (words check_1c4d12b4644d_41 i) = .yes ∧
    e.fact check_1c4d12b4644d_41 i (words check_1c4d12b4644d_41 i) = .yes :=
  positive_iff check_1c4d12b4644d_41 e i
example : tests check_1c4d12b4644d_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十条（节选）　鼓励下列文明行为：（一）扶老、救孤、助残、济困、赈灾、助学；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_801df106f9dd_20 : Rule :=
  ⟨"鼓励下列文明行为", .member, "扶老、救孤、助残、济困、赈灾、助学", "见义勇为"⟩
theorem rule_801df106f9dd_20 (e : Evidence) (i : Position) :
    review check_801df106f9dd_20 e i = .listed ↔
    e.applies check_801df106f9dd_20 i (words check_801df106f9dd_20 i) = .yes ∧
    e.fact check_801df106f9dd_20 i (words check_801df106f9dd_20 i) = .yes :=
  positive_iff check_801df106f9dd_20 e i
example : tests check_801df106f9dd_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第五条（节选）　政府有关部门应当按照下列职责分工，做好水环境保护工作：（一）生态环境主管部门负责对水污染防治工作实施统一监督管理，对企业事业单位和其他生产经营者（以下统称排污单位）污染物排放情况实施监督管理；（二）自然资源主管部门负责地下水过量开采的监督管理，负责生态公益林、湿地的保护和管理；
按引导语核对前两项的归属
-/
def check_9e23f9250b2d_5 : Rule :=
  ⟨"政府有关部门应当按照下列职责分工，做好水环境保护工作", .member, "生态环境主管部门负责对水污染防治工作实施统一监督管理，对企业事业单位和其他生产经营者（以下统称排污单位）污染物排放情况实施监督管理", "自然资源主管部门负责地下水过量开采的监督管理，负责生态公益林、湿地的保护和管理"⟩
theorem rule_9e23f9250b2d_5 (e : Evidence) (i : Position) :
    review check_9e23f9250b2d_5 e i = .listed ↔
    e.applies check_9e23f9250b2d_5 i (words check_9e23f9250b2d_5 i) = .yes ∧
    e.fact check_9e23f9250b2d_5 i (words check_9e23f9250b2d_5 i) = .yes :=
  positive_iff check_9e23f9250b2d_5 e i
example : tests check_9e23f9250b2d_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第二十五条（节选）　本条例中下列用语的含义：（一）海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的绿色雨水设施、市政排水设施、河湖水体设施等的统称，包括绿化屋顶、透水路面、植草沟、生物滞留设施、滞留塘、雨水湿地、雨水管渠、行泄通道和生态护岸等。（二）年径流总量控制率，是指在规划或者设计范围内，通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的雨水径流，得到控制的年均降雨量与年均降雨总量的比值。
按引导语核对前两项的归属
-/
def check_bc4afa78558e_25 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的绿色雨水设施、市政排水设施、河湖水体设施等的统称，包括绿化屋顶、透水路面、植草沟、生物滞留设施、滞留塘、雨水湿地、雨水管渠、行泄通道和生态护岸等", "年径流总量控制率，是指在规划或者设计范围内，通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的雨水径流，得到控制的年均降雨量与年均降雨总量的比值"⟩
theorem rule_bc4afa78558e_25 (e : Evidence) (i : Position) :
    review check_bc4afa78558e_25 e i = .listed ↔
    e.applies check_bc4afa78558e_25 i (words check_bc4afa78558e_25 i) = .yes ∧
    e.fact check_bc4afa78558e_25 i (words check_bc4afa78558e_25 i) = .yes :=
  positive_iff check_bc4afa78558e_25 e i
example : tests check_bc4afa78558e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
