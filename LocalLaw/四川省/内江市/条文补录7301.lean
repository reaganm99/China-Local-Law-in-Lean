import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第二条（节选）　本条例所称农贸市场，是指以食用农产品现货零售交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务的场所。
定义的属类与限定语核对
-/
def check_28c996611771_2 : Rule :=
  ⟨"农贸市场", "以食用农产品现货零售交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务", "场所", []⟩
theorem rule_28c996611771_2 (e : Evidence) :
    review check_28c996611771_2 e = .matched ↔ fits check_28c996611771_2 e :=
  matched_iff check_28c996611771_2 e
example : tests check_28c996611771_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_d9e259300634_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_d9e259300634_3 (e : Evidence) :
    review check_d9e259300634_3 e = .matched ↔ fits check_d9e259300634_3 e :=
  matched_iff check_d9e259300634_3 e
example : tests check_d9e259300634_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
