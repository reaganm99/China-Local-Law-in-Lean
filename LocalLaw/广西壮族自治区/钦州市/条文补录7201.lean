import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十四条（节选）　坭兴陶土资源开采实行许可证制度。
制度运行与推行核对
-/
def check_5dae1cc927b7_14 : Rule :=
  ⟨"坭兴陶土资源开采", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_5dae1cc927b7_14 (e : Evidence) :
    review check_5dae1cc927b7_14 e = .matched ↔ confirmed check_5dae1cc927b7_14 e :=
  matched_iff check_5dae1cc927b7_14 e
example : tests check_5dae1cc927b7_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十九条（节选）　饮用水水源一级保护区原则上实行封闭式管理，
制度运行与推行核对
-/
def check_6f5d7de4f754_19 : Rule :=
  ⟨"饮用水水源一级保护区原则上", .stated, "", .operate, none, "封闭式管理"⟩
theorem rule_6f5d7de4f754_19 (e : Evidence) :
    review check_6f5d7de4f754_19 e = .matched ↔ confirmed check_6f5d7de4f754_19 e :=
  matched_iff check_6f5d7de4f754_19 e
example : tests check_6f5d7de4f754_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
