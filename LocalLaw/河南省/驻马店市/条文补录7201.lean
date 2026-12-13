import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十四条（节选）　本市实施政务服务好差评制度，
制度运行与推行核对
-/
def check_d031c4f9c2b2_24 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "政务服务好差评制度"⟩
theorem rule_d031c4f9c2b2_24 (e : Evidence) :
    review check_d031c4f9c2b2_24 e = .matched ↔ confirmed check_d031c4f9c2b2_24 e :=
  matched_iff check_d031c4f9c2b2_24 e
example : tests check_d031c4f9c2b2_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第九条（节选）　本市实行城市市容环境卫生管理责任制。
制度运行与推行核对
-/
def check_6e0584873b33_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容环境卫生管理责任制"⟩
theorem rule_6e0584873b33_9 (e : Evidence) :
    review check_6e0584873b33_9 e = .matched ↔ confirmed check_6e0584873b33_9 e :=
  matched_iff check_6e0584873b33_9 e
example : tests check_6e0584873b33_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
