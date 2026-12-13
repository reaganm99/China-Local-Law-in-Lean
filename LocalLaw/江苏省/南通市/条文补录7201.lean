import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十四条（节选）　水利工程安全管理实行责任制度。
制度运行与推行核对
-/
def check_39f3af7ad3ce_14 : Rule :=
  ⟨"水利工程安全管理", .stated, "", .operate, none, "责任制度"⟩
theorem rule_39f3af7ad3ce_14 (e : Evidence) :
    review check_39f3af7ad3ce_14 e = .matched ↔ confirmed check_39f3af7ad3ce_14 e :=
  matched_iff check_39f3af7ad3ce_14 e
example : tests check_39f3af7ad3ce_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第六条（节选）　市人民政府建立健全协调机制，
制度建立和完善分项核对
-/
def check_a3db6795d574_6 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, (some .strengthen), "协调机制"⟩
theorem rule_a3db6795d574_6 (e : Evidence) :
    review check_a3db6795d574_6 e = .matched ↔ confirmed check_a3db6795d574_6 e :=
  matched_iff check_a3db6795d574_6 e
example : tests check_a3db6795d574_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
