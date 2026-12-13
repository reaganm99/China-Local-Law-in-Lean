import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三条（节选）　本条例所称地方性法规，是指由市人民代表大会及其常务委员会制定，报经河北省人民代表大会常务委员会批准后颁布，在本市行政区域内实施的规范性文件。
定义的属类与限定语核对
-/
def check_cc8a510eee99_3 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会制定，报经河北省人民代表大会常务委员会批准后颁布，在本市行政区域内实施", "规范性文件", []⟩
theorem rule_cc8a510eee99_3 (e : Evidence) :
    review check_cc8a510eee99_3 e = .matched ↔ fits check_cc8a510eee99_3 e :=
  matched_iff check_cc8a510eee99_3 e
example : tests check_cc8a510eee99_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_0b9e448314bf_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_0b9e448314bf_2 (e : Evidence) :
    review check_0b9e448314bf_2 e = .matched ↔ fits check_0b9e448314bf_2 e :=
  matched_iff check_0b9e448314bf_2 e
example : tests check_0b9e448314bf_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
