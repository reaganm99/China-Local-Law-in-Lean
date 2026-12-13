import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二条（节选）　本条例所称历史风貌建筑保护，是指对泸州市行政区域内历史风貌建筑和历史风貌建筑区进行认定、保护和利用的活动。
定义的属类与限定语核对
-/
def check_05671ee0ffd9_2 : Rule :=
  ⟨"历史风貌建筑保护", "对泸州市行政区域内历史风貌建筑和历史风貌建筑区进行认定、保护和利用", "活动", []⟩
theorem rule_05671ee0ffd9_2 (e : Evidence) :
    review check_05671ee0ffd9_2 e = .matched ↔ fits check_05671ee0ffd9_2 e :=
  matched_iff check_05671ee0ffd9_2 e
example : tests check_05671ee0ffd9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第三条（节选）　本条例所称农贸市场，是指依法设立，以食用农产品交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务的场所。
定义的属类与限定语核对
-/
def check_1ad7fd2212c1_3 : Rule :=
  ⟨"农贸市场", "依法设立，以食用农产品交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务", "场所", []⟩
theorem rule_1ad7fd2212c1_3 (e : Evidence) :
    review check_1ad7fd2212c1_3 e = .matched ↔ fits check_1ad7fd2212c1_3 e :=
  matched_iff check_1ad7fd2212c1_3 e
example : tests check_1ad7fd2212c1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市建设和管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，提高雨水资源化利用水平，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_23566d75acb0_2 : Rule :=
  ⟨"海绵城市", "通过加强城市建设和管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，提高雨水资源化利用水平，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_23566d75acb0_2 (e : Evidence) :
    review check_23566d75acb0_2 e = .matched ↔ fits check_23566d75acb0_2 e :=
  matched_iff check_23566d75acb0_2 e
example : tests check_23566d75acb0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
