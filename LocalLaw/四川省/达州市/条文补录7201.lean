import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第十条（节选）　传统村落的认定实行专家评审制度。
制度运行与推行核对
-/
def check_d2db3588535e_10 : Rule :=
  ⟨"传统村落的认定", .stated, "", .operate, none, "专家评审制度"⟩
theorem rule_d2db3588535e_10 (e : Evidence) :
    review check_d2db3588535e_10 e = .matched ↔ confirmed check_d2db3588535e_10 e :=
  matched_iff check_d2db3588535e_10 e
example : tests check_d2db3588535e_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第三条（节选）　达州市实行集中式饮用水水源保护区制度。
制度运行与推行核对
-/
def check_2e4ec1da35e5_3 : Rule :=
  ⟨"达州市", .stated, "", .operate, none, "集中式饮用水水源保护区制度"⟩
theorem rule_2e4ec1da35e5_3 (e : Evidence) :
    review check_2e4ec1da35e5_3 e = .matched ↔ confirmed check_2e4ec1da35e5_3 e :=
  matched_iff check_2e4ec1da35e5_3 e
example : tests check_2e4ec1da35e5_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
