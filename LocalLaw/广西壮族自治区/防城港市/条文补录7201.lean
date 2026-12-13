import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十二条（节选）　市容和环境卫生管理工作实行责任区管理制度。
制度运行与推行核对
-/
def check_4ea739918036_12 : Rule :=
  ⟨"市容和环境卫生管理工作", .stated, "", .operate, none, "责任区管理制度"⟩
theorem rule_4ea739918036_12 (e : Evidence) :
    review check_4ea739918036_12 e = .matched ↔ confirmed check_4ea739918036_12 e :=
  matched_iff check_4ea739918036_12 e
example : tests check_4ea739918036_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
