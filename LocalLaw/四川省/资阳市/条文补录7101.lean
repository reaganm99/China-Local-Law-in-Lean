import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第一条（节选）　为了加强资阳市中心城区市容和环境卫生管理，创造和保持整洁、优美的工作、生活环境，提升城市品质，根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等法律法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5a06f06bd49_1 : Rule :=
  ⟨"加强资阳市中心城区市容和环境卫生管理", "创造和保持整洁、优美的工作、生活环境", ["提升城市品质"], (some "根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等法律法规"), (some "结合资阳市实际")⟩
theorem rule_c5a06f06bd49_1 (e : Evidence) :
    review check_c5a06f06bd49_1 e = .allSupported ↔ aligned check_c5a06f06bd49_1 e :=
  allSupported_iff check_c5a06f06bd49_1 e
example : tests check_c5a06f06bd49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》的有关规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_463c8cd5aa99_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合实际")⟩
theorem rule_463c8cd5aa99_1 (e : Evidence) :
    review check_463c8cd5aa99_1 e = .allSupported ↔ aligned check_463c8cd5aa99_1 e :=
  allSupported_iff check_463c8cd5aa99_1 e
example : tests check_463c8cd5aa99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力和社会创造力，推动成渝地区双城经济圈建设和成德眉资同城化发展，促进资阳经济社会高质量发展，根据《优化营商环境条例》《四川省优化营商环境条例》和有关法律、法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2b28ad575cd_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力和社会创造力", "推动成渝地区双城经济圈建设和成德眉资同城化发展", "促进资阳经济社会高质量发展"], (some "根据《优化营商环境条例》《四川省优化营商环境条例》和有关法律、法规"), (some "结合资阳市实际")⟩
theorem rule_e2b28ad575cd_1 (e : Evidence) :
    review check_e2b28ad575cd_1 e = .allSupported ↔ aligned check_e2b28ad575cd_1 e :=
  allSupported_iff check_e2b28ad575cd_1 e
example : tests check_e2b28ad575cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第一条（节选）　为了规范农贸市场建设和管理，提升市场服务水平，促进农贸市场健康发展，根据有关法律、法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7783ed141a44_1 : Rule :=
  ⟨"规范农贸市场建设和管理", "提升市场服务水平", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合资阳市实际")⟩
theorem rule_7783ed141a44_1 (e : Evidence) :
    review check_7783ed141a44_1 e = .allSupported ↔ aligned check_7783ed141a44_1 e :=
  allSupported_iff check_7783ed141a44_1 e
example : tests check_7783ed141a44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第一条（节选）　为了加强建筑垃圾的管理，保护和改善生态环境，促进循环经济发展，根据《中华人民共和国生态环境法典》等法律、法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5652cb56fbaf_1 : Rule :=
  ⟨"加强建筑垃圾的管理", "保护和改善生态环境", ["促进循环经济发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合资阳市实际")⟩
theorem rule_5652cb56fbaf_1 (e : Evidence) :
    review check_5652cb56fbaf_1 e = .allSupported ↔ aligned check_5652cb56fbaf_1 e :=
  allSupported_iff check_5652cb56fbaf_1 e
example : tests check_5652cb56fbaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第一条（节选）　为了规范城区机动车停车设施规划和建设，加强停车管理，维护道路交通和市容环境秩序，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be2d2b58c510_1 : Rule :=
  ⟨"规范城区机动车停车设施规划和建设", "加强停车管理", ["维护道路交通和市容环境秩序"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律法规"), (some "结合资阳市实际")⟩
theorem rule_be2d2b58c510_1 (e : Evidence) :
    review check_be2d2b58c510_1 e = .allSupported ↔ aligned check_be2d2b58c510_1 e :=
  allSupported_iff check_be2d2b58c510_1 e
example : tests check_be2d2b58c510_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_575e05332953_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合资阳市实际")⟩
theorem rule_575e05332953_1 (e : Evidence) :
    review check_575e05332953_1 e = .allSupported ↔ aligned check_575e05332953_1 e :=
  allSupported_iff check_575e05332953_1 e
example : tests check_575e05332953_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第一条（节选）　为了加强安岳石刻的保护管理，促进安岳石刻合理利用，传承和弘扬中华民族优秀历史文化，根据《中华人民共和国文物保护法》等法律法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ddd552e21a3_1 : Rule :=
  ⟨"加强安岳石刻的保护管理", "促进安岳石刻合理利用", ["传承和弘扬中华民族优秀历史文化"], (some "根据《中华人民共和国文物保护法》等法律法规"), (some "结合资阳市实际")⟩
theorem rule_6ddd552e21a3_1 (e : Evidence) :
    review check_6ddd552e21a3_1 e = .allSupported ↔ aligned check_6ddd552e21a3_1 e :=
  allSupported_iff check_6ddd552e21a3_1 e
example : tests check_6ddd552e21a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第一条（节选）　为了保障河湖长制在村级有效实施，推进生态文明建设，促进乡村全面振兴，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《四川省河湖长制条例》等法律、法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ac08cec1af6_1 : Rule :=
  ⟨"保障河湖长制在村级有效实施", "推进生态文明建设", ["促进乡村全面振兴"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《四川省河湖长制条例》等法律、法规"), (some "结合资阳市实际")⟩
theorem rule_5ac08cec1af6_1 (e : Evidence) :
    review check_5ac08cec1af6_1 e = .allSupported ↔ aligned check_5ac08cec1af6_1 e :=
  allSupported_iff check_5ac08cec1af6_1 e
example : tests check_5ac08cec1af6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人等物业管理各方的合法权益，促进社会和谐，根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律法规，结合资阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a1feecfd901_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人等物业管理各方的合法权益", ["促进社会和谐"], (some "根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律法规"), (some "结合资阳市实际")⟩
theorem rule_8a1feecfd901_1 (e : Evidence) :
    review check_8a1feecfd901_1 e = .allSupported ↔ aligned check_8a1feecfd901_1 e :=
  allSupported_iff check_8a1feecfd901_1 e
example : tests check_8a1feecfd901_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
