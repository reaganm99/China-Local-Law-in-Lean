import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十三条（节选）　本市实行政务服务评价制度。
制度运行与推行核对
-/
def check_17ce3eecf48b_33 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "政务服务评价制度"⟩
theorem rule_17ce3eecf48b_33 (e : Evidence) :
    review check_17ce3eecf48b_33 e = .matched ↔ confirmed check_17ce3eecf48b_33 e :=
  matched_iff check_17ce3eecf48b_33 e
example : tests check_17ce3eecf48b_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第五条（节选）　水环境保护实行地表水功能区水质达标责任制和行政区界水体断面水质交接责任制，
制度运行与推行核对
-/
def check_041fa2996583_5 : Rule :=
  ⟨"水环境保护", .stated, "", .operate, none, "地表水功能区水质达标责任制和行政区界水体断面水质交接责任制"⟩
theorem rule_041fa2996583_5 (e : Evidence) :
    review check_041fa2996583_5 e = .matched ↔ confirmed check_041fa2996583_5 e :=
  matched_iff check_041fa2996583_5 e
example : tests check_041fa2996583_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第十九条（节选）　白河水系主要支流实行断面考核管理。
制度运行与推行核对
-/
def check_041fa2996583_19 : Rule :=
  ⟨"白河水系主要支流", .stated, "", .operate, none, "断面考核管理"⟩
theorem rule_041fa2996583_19 (e : Evidence) :
    review check_041fa2996583_19 e = .matched ↔ confirmed check_041fa2996583_19 e :=
  matched_iff check_041fa2996583_19 e
example : tests check_041fa2996583_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
