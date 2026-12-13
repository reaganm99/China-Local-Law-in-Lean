import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第三条（节选）　本条例所称农贸市场，是指具有市场名称、固定交易场地、配套设施和服务，以食用农产品批发、零售交易为主的交易场所。
定义的属类与限定语核对
-/
def check_a2056ca709d1_3 : Rule :=
  ⟨"农贸市场", "具有市场名称、固定交易场地、配套设施和服务，以食用农产品批发、零售交易为主", "交易场所", []⟩
theorem rule_a2056ca709d1_3 (e : Evidence) :
    review check_a2056ca709d1_3 e = .matched ↔ fits check_a2056ca709d1_3 e :=
  matched_iff check_a2056ca709d1_3 e
example : tests check_a2056ca709d1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三条（节选）　本条例所称的地方性法规是指由市人民代表大会及其常务委员会制定，报经自治区人民代表大会常务委员会批准，在本行政区域内实施的规范性文件。
定义的属类与限定语核对
-/
def check_cfaec50ad22c_3 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会制定，报经自治区人民代表大会常务委员会批准，在本行政区域内实施", "规范性文件", []⟩
theorem rule_cfaec50ad22c_3 (e : Evidence) :
    review check_cfaec50ad22c_3 e = .matched ↔ fits check_cfaec50ad22c_3 e :=
  matched_iff check_cfaec50ad22c_3 e
example : tests check_cfaec50ad22c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二条（节选）　本条例所称规划区，是指经依法批准的克拉玛依市城市总体规划、乡规划和村庄规划所确定的规划控制区域。
定义的属类与限定语核对
-/
def check_19c1c03c1a7a_2 : Rule :=
  ⟨"规划区", "经依法批准的克拉玛依市城市总体规划、乡规划和村庄规划所确定", "规划控制区域", []⟩
theorem rule_19c1c03c1a7a_2 (e : Evidence) :
    review check_19c1c03c1a7a_2 e = .matched ↔ fits check_19c1c03c1a7a_2 e :=
  matched_iff check_19c1c03c1a7a_2 e
example : tests check_19c1c03c1a7a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第三十二条（节选）　本条例所称的城市绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_bf6d1108ee5d_32 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_bf6d1108ee5d_32 (e : Evidence) :
    review check_bf6d1108ee5d_32 e = .matched ↔ fits check_bf6d1108ee5d_32 e :=
  matched_iff check_bf6d1108ee5d_32 e
example : tests check_bf6d1108ee5d_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
