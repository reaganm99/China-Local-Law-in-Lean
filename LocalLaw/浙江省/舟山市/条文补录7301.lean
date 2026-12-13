import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三条（节选）　本条例所称居家养老服务,是指以家庭为基础,以社区(村)为依托,以社会保障制度为支撑,由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成,为居家老年人提供的养老服务。
定义的属类与限定语核对
-/
def check_85b183fcd6e9_3 : Rule :=
  ⟨"居家养老服务,", "以家庭为基础,以社区(村)为依托,以社会保障制度为支撑,由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成,为居家老年人提供", "养老服务", []⟩
theorem rule_85b183fcd6e9_3 (e : Evidence) :
    review check_85b183fcd6e9_3 e = .matched ↔ fits check_85b183fcd6e9_3 e :=
  matched_iff check_85b183fcd6e9_3 e
example : tests check_85b183fcd6e9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十八条（节选）　本条例所称的港口，是指具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
定义的属类与限定语核对
-/
def check_490b523c692c_38 : Rule :=
  ⟨"港口", "具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", []⟩
theorem rule_490b523c692c_38 (e : Evidence) :
    review check_490b523c692c_38 e = .matched ↔ fits check_490b523c692c_38 e :=
  matched_iff check_490b523c692c_38 e
example : tests check_490b523c692c_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
