import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治营口建设，保障在法治轨道上实现营口全面振兴发展。
适用语境与履行义务
-/
def check_0bcc604ae9f4_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治营口建设，保障在法治轨道上实现营口全面振兴发展", .duty⟩
theorem rule_0bcc604ae9f4_3 (e : Evidence) :
    review check_0bcc604ae9f4_3 e = outcome check_0bcc604ae9f4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bcc604ae9f4_3.context = .yes ∧ e.party check_0bcc604ae9f4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bcc604ae9f4_3.action = .yes ∧ qualification check_0bcc604ae9f4_3 e = .yes :=
  review_iff check_0bcc604ae9f4_3 e
example : tests check_0bcc604ae9f4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十一条（节选）　依法设立和管理使用“营口有礼”基金，采取政府资助、企业、民间组织和市民捐赠等方式筹集资金，用于表彰奖励、宣传培训、项目研发等推动营口有礼主题活动、弘扬社会正能量、建设文明礼德城市，基金的使用情况应当定期向社会公布。
限定方式与履行义务
-/
def check_1af973c245bb_21 : Rule :=
  ⟨"依法设立和管理使用“营口有礼”基金，采取政府资助、企业、民间组织和市民捐赠等方式筹集资金，用于表彰奖励、宣传培训、项目研发等推动营口有礼主题活动、弘扬社会正能量、建设文明礼德城市", "基金的使用情况", "定期", "向社会公布", .duty⟩
theorem rule_1af973c245bb_21 (e : Evidence) :
    review check_1af973c245bb_21 e = outcome check_1af973c245bb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1af973c245bb_21.context = .yes ∧ e.party check_1af973c245bb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1af973c245bb_21.action = .yes ∧ qualification check_1af973c245bb_21 e = .yes :=
  review_iff check_1af973c245bb_21 e
example : tests check_1af973c245bb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十三条（节选）　住房和城乡建设、生态环境、城市管理综合行政执法等主管部门应当及时依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气土壤等违法行为。
适用语境与履行义务
-/
def check_1af973c245bb_33 : Rule :=
  ⟨"住房和城乡建设、生态环境、城市管理综合行政执法等主管部门", "住房和城乡建设、生态环境、城市管理综合行政执法等主管部门", "", "及时依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气土壤等违法行为", .duty⟩
theorem rule_1af973c245bb_33 (e : Evidence) :
    review check_1af973c245bb_33 e = outcome check_1af973c245bb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1af973c245bb_33.context = .yes ∧ e.party check_1af973c245bb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1af973c245bb_33.action = .yes ∧ qualification check_1af973c245bb_33 e = .yes :=
  review_iff check_1af973c245bb_33 e
example : tests check_1af973c245bb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第二十条（节选）　景区、公园、游乐场等经营管理单位，应当适时采取停止营业、关闭相关区域、组织人员避险等措施。
适用语境与履行义务
-/
def check_ecbdbed0905e_20 : Rule :=
  ⟨"景区、公园、游乐场等经营管理单位", "景区、公园、游乐场等经营管理单位", "", "适时采取停止营业、关闭相关区域、组织人员避险等措施", .duty⟩
theorem rule_ecbdbed0905e_20 (e : Evidence) :
    review check_ecbdbed0905e_20 e = outcome check_ecbdbed0905e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecbdbed0905e_20.context = .yes ∧ e.party check_ecbdbed0905e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecbdbed0905e_20.action = .yes ∧ qualification check_ecbdbed0905e_20 e = .yes :=
  review_iff check_ecbdbed0905e_20 e
example : tests check_ecbdbed0905e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
