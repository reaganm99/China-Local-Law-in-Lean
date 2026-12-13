import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十九条（节选）　本市实行生活垃圾分类制度，
制度运行与推行核对
-/
def check_b059d200837b_29 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生活垃圾分类制度"⟩
theorem rule_b059d200837b_29 (e : Evidence) :
    review check_b059d200837b_29 e = .matched ↔ confirmed check_b059d200837b_29 e :=
  matched_iff check_b059d200837b_29 e
example : tests check_b059d200837b_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
