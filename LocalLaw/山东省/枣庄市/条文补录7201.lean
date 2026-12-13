import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第八条（节选）　外商投资实施准入前国民待遇加负面清单管理制度。
制度运行与推行核对
-/
def check_41a42e14d482_8 : Rule :=
  ⟨"外商投资", .stated, "", .implement, none, "准入前国民待遇加负面清单管理制度"⟩
theorem rule_41a42e14d482_8 (e : Evidence) :
    review check_41a42e14d482_8 e = .matched ↔ confirmed check_41a42e14d482_8 e :=
  matched_iff check_41a42e14d482_8 e
example : tests check_41a42e14d482_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
