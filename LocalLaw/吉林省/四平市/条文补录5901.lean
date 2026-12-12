import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第三条（节选）　河道管理应当服从防洪总体安排，坚持统筹规划、保护利用原则，
并列原则分项复核
-/
def check_88d1553d1381_3 : Rule :=
  ⟨"河道管理应当服从防洪总体安排，", "坚持", "统筹规划", "保护利用", []⟩
theorem rule_88d1553d1381_3 (e : Evidence) :
    review check_88d1553d1381_3 e = .met ↔ confirmed check_88d1553d1381_3 e :=
  met_iff check_88d1553d1381_3 e
example : tests check_88d1553d1381_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十四条（节选）　物质文化遗产开发和利用应当以确保安全为前提，将社会效益放在首位，遵循合理、适度和可持续的原则，
并列原则分项复核
-/
def check_acbcc32b65b7_14 : Rule :=
  ⟨"物质文化遗产开发和利用应当以确保安全为前提，将社会效益放在首位，", "遵循", "合理", "适度和可持续", []⟩
theorem rule_acbcc32b65b7_14 (e : Evidence) :
    review check_acbcc32b65b7_14 e = .met ↔ confirmed check_acbcc32b65b7_14 e :=
  met_iff check_acbcc32b65b7_14 e
example : tests check_acbcc32b65b7_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第三条（节选）　四平玉米主食化产业促进应当全面贯彻新发展理念，坚持党委领导、政府引导、市场主导、绿色优先、科技创新、全链推动、融合发展的原则，
多项原则分项复核
-/
def check_6c291a16b780_3 : Rule :=
  ⟨"四平玉米主食化产业促进应当全面贯彻新发展理念，", "坚持", "党委领导", "政府引导", ["市场主导", "绿色优先", "科技创新", "全链推动", "融合发展"]⟩
theorem rule_6c291a16b780_3 (e : Evidence) :
    review check_6c291a16b780_3 e = .met ↔ confirmed check_6c291a16b780_3 e :=
  met_iff check_6c291a16b780_3 e
example : tests check_6c291a16b780_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
