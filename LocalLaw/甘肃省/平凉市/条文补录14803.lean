import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第二十四条（节选）　养犬登记实行年度审验制度。
制度运行与推行核对
-/
def check_30107d6f4044_24 : Rule :=
  ⟨"养犬登记", .stated, "", .operate, none, "年度审验制度"⟩
theorem rule_30107d6f4044_24 (e : Evidence) :
    review check_30107d6f4044_24 e = .matched ↔ confirmed check_30107d6f4044_24 e :=
  matched_iff check_30107d6f4044_24 e
example : tests check_30107d6f4044_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
