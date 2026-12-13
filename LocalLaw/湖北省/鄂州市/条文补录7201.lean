import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第二十七条（节选）　招牌设置实行登记备案制度。
制度运行与推行核对
-/
def check_4cf09c1a358b_27 : Rule :=
  ⟨"招牌设置", .stated, "", .operate, none, "登记备案制度"⟩
theorem rule_4cf09c1a358b_27 (e : Evidence) :
    review check_4cf09c1a358b_27 e = .matched ↔ confirmed check_4cf09c1a358b_27 e :=
  matched_iff check_4cf09c1a358b_27 e
example : tests check_4cf09c1a358b_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
