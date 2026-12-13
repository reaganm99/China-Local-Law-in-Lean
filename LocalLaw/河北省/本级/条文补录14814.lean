import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第十一条（节选）　地质勘查资格实行年检制度。
制度运行与推行核对
-/
def check_edd9a7f1d50c_11 : Rule :=
  ⟨"地质勘查资格", .stated, "", .operate, none, "年检制度"⟩
theorem rule_edd9a7f1d50c_11 (e : Evidence) :
    review check_edd9a7f1d50c_11 e = .matched ↔ confirmed check_edd9a7f1d50c_11 e :=
  matched_iff check_edd9a7f1d50c_11 e
example : tests check_edd9a7f1d50c_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十条（节选）　本省建立健全知识产权保护行政执法与刑事司法衔接机制，
制度建立和完善分项核对
-/
def check_e6bc2931737d_40 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "知识产权保护行政执法与刑事司法衔接机制"⟩
theorem rule_e6bc2931737d_40 (e : Evidence) :
    review check_e6bc2931737d_40 e = .matched ↔ confirmed check_e6bc2931737d_40 e :=
  matched_iff check_e6bc2931737d_40 e
example : tests check_e6bc2931737d_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
