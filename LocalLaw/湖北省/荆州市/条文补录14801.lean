import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第十三条（节选）　重点管理区内实行养犬登记制度，
制度运行与推行核对
-/
def check_7050ce6b1e91_13 : Rule :=
  ⟨"重点管理区内", .stated, "", .operate, none, "养犬登记制度"⟩
theorem rule_7050ce6b1e91_13 (e : Evidence) :
    review check_7050ce6b1e91_13 e = .matched ↔ confirmed check_7050ce6b1e91_13 e :=
  matched_iff check_7050ce6b1e91_13 e
example : tests check_7050ce6b1e91_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
