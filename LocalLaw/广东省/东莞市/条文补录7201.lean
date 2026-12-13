import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十一条（节选）　本市实行市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_fa0e74f8f417_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区制度"⟩
theorem rule_fa0e74f8f417_11 (e : Evidence) :
    review check_fa0e74f8f417_11 e = .matched ↔ confirmed check_fa0e74f8f417_11 e :=
  matched_iff check_fa0e74f8f417_11 e
example : tests check_fa0e74f8f417_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第五条（节选）　生态环境部门对零散工业废水污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_5075cc15ef91_5 : Rule :=
  ⟨"生态环境部门对零散工业废水污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_5075cc15ef91_5 (e : Evidence) :
    review check_5075cc15ef91_5 e = .matched ↔ confirmed check_5075cc15ef91_5 e :=
  matched_iff check_5075cc15ef91_5 e
example : tests check_5075cc15ef91_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
