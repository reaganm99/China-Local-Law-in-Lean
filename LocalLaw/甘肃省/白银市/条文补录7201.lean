import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十四条（节选）　犬只留检场所实行犬只领养制度。
制度运行与推行核对
-/
def check_c6cc90aee13c_34 : Rule :=
  ⟨"犬只留检场所", .stated, "", .operate, none, "犬只领养制度"⟩
theorem rule_c6cc90aee13c_34 (e : Evidence) :
    review check_c6cc90aee13c_34 e = .matched ↔ confirmed check_c6cc90aee13c_34 e :=
  matched_iff check_c6cc90aee13c_34 e
example : tests check_c6cc90aee13c_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十三条（节选）　再生水利用设施的运营维护实行分类管理。
制度运行与推行核对
-/
def check_fb37517ae2c8_23 : Rule :=
  ⟨"再生水利用设施的运营维护", .stated, "", .operate, none, "分类管理"⟩
theorem rule_fb37517ae2c8_23 (e : Evidence) :
    review check_fb37517ae2c8_23 e = .matched ↔ confirmed check_fb37517ae2c8_23 e :=
  matched_iff check_fb37517ae2c8_23 e
example : tests check_fb37517ae2c8_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十一条（节选）　市人民政府会同三市（州）人民政府建立健全旅游协同发展机制，
制度建立和完善分项核对
-/
def check_4f6fbe856662_41 : Rule :=
  ⟨"市人民政府会同三市（州）人民政府", .stated, "", .establish, (some .strengthen), "旅游协同发展机制"⟩
theorem rule_4f6fbe856662_41 (e : Evidence) :
    review check_4f6fbe856662_41 e = .matched ↔ confirmed check_4f6fbe856662_41 e :=
  matched_iff check_4f6fbe856662_41 e
example : tests check_4f6fbe856662_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
