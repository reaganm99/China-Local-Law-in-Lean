import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十三条（节选）　滇池实行禁渔区和禁渔期制度。
制度运行与推行核对
-/
def check_d6c95ee6fdca_53 : Rule :=
  ⟨"滇池", .stated, "", .operate, none, "禁渔区和禁渔期制度"⟩
theorem rule_d6c95ee6fdca_53 (e : Evidence) :
    review check_d6c95ee6fdca_53 e = .matched ↔ confirmed check_d6c95ee6fdca_53 e :=
  matched_iff check_d6c95ee6fdca_53 e
example : tests check_d6c95ee6fdca_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
