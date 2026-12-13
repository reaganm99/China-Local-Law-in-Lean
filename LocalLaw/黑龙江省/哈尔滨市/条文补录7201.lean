import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十二条（节选）　资源规划部门会同住建部门根据历史院落、历史建筑的保护需求建立历史建筑结构安全年度核查制度，
制度建设动作核对
-/
def check_826390397154_52 : Rule :=
  ⟨"资源规划部门会同住建部门根据历史院落、历史建筑的保护需求", .stated, "", .establish, none, "历史建筑结构安全年度核查制度"⟩
theorem rule_826390397154_52 (e : Evidence) :
    review check_826390397154_52 e = .matched ↔ confirmed check_826390397154_52 e :=
  matched_iff check_826390397154_52 e
example : tests check_826390397154_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十三条（节选）　城市道路工程质量实行保证金制度。
制度运行与推行核对
-/
def check_764f5b15458f_13 : Rule :=
  ⟨"城市道路工程质量", .stated, "", .operate, none, "保证金制度"⟩
theorem rule_764f5b15458f_13 (e : Evidence) :
    review check_764f5b15458f_13 e = .matched ↔ confirmed check_764f5b15458f_13 e :=
  matched_iff check_764f5b15458f_13 e
example : tests check_764f5b15458f_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
