import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三条（节选）　本条例所称市容管理，是指为了保持中心城区道路、水域、公共场所、公共设施、城市照明、临街建（构）筑物、广告、招牌等处所和设施整洁完好所进行的管理活动。
定义的属类与限定语核对
-/
def check_c5a06f06bd49_3 : Rule :=
  ⟨"市容管理", "为了保持中心城区道路、水域、公共场所、公共设施、城市照明、临街建（构）筑物、广告、招牌等处所和设施整洁完好所进行", "管理活动", []⟩
theorem rule_c5a06f06bd49_3 (e : Evidence) :
    review check_c5a06f06bd49_3 e = .matched ↔ fits check_c5a06f06bd49_3 e :=
  matched_iff check_c5a06f06bd49_3 e
example : tests check_c5a06f06bd49_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三条（节选）　本条例所称地方性法规，是指由市人民代表大会及其常务委员会制定，报经四川省人民代表大会常务委员会批准后颁布，在本市行政区域内实施的规范性法律文件。
定义的属类与限定语核对
-/
def check_463c8cd5aa99_3 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会制定，报经四川省人民代表大会常务委员会批准后颁布，在本市行政区域内实施", "规范性法律文件", []⟩
theorem rule_463c8cd5aa99_3 (e : Evidence) :
    review check_463c8cd5aa99_3 e = .matched ↔ fits check_463c8cd5aa99_3 e :=
  matched_iff check_463c8cd5aa99_3 e
example : tests check_463c8cd5aa99_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第三条（节选）　本条例所称市场开办者，是指通过提供场地、设施和服务，从事农贸市场经营管理的自然人、法人或者非法人组织。
定义的列明主体择一核对
-/
def check_7783ed141a44_3 : Rule :=
  ⟨"市场开办者", "通过提供场地、设施和服务，从事农贸市场经营管理", "自然人", ["法人", "非法人组织"]⟩
theorem rule_7783ed141a44_3 (e : Evidence) :
    review check_7783ed141a44_3 e = .matched ↔ fits check_7783ed141a44_3 e :=
  matched_iff check_7783ed141a44_3 e
example : tests check_7783ed141a44_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第二条（节选）　本条例所称村级河湖长制，是指在村（社区）确定村级河湖长，由其开展责任河湖的巡查，参与、协助和监督河湖管理、保护、治理的工作制度。
定义的属类与限定语核对
-/
def check_5ac08cec1af6_2 : Rule :=
  ⟨"村级河湖长制", "在村（社区）确定村级河湖长，由其开展责任河湖的巡查，参与、协助和监督河湖管理、保护、治理", "工作制度", []⟩
theorem rule_5ac08cec1af6_2 (e : Evidence) :
    review check_5ac08cec1af6_2 e = .matched ↔ fits check_5ac08cec1af6_2 e :=
  matched_iff check_5ac08cec1af6_2 e
example : tests check_5ac08cec1af6_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
