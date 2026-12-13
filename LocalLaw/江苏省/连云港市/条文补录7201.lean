import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第三条（节选）　本市实行分区域养犬管理制度，
制度运行与推行核对
-/
def check_16c8fa65eeb1_3 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "分区域养犬管理制度"⟩
theorem rule_16c8fa65eeb1_3 (e : Evidence) :
    review check_16c8fa65eeb1_3 e = .matched ↔ confirmed check_16c8fa65eeb1_3 e :=
  matched_iff check_16c8fa65eeb1_3 e
example : tests check_16c8fa65eeb1_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十一条（节选）　市人民政府及其部门与相邻市人民政府及其部门建立合作工作机制，
制度建设动作核对
-/
def check_57a5cf561ff8_31 : Rule :=
  ⟨"市人民政府及其部门与相邻市人民政府及其部门", .stated, "", .establish, none, "合作工作机制"⟩
theorem rule_57a5cf561ff8_31 (e : Evidence) :
    review check_57a5cf561ff8_31 e = .matched ↔ confirmed check_57a5cf561ff8_31 e :=
  matched_iff check_57a5cf561ff8_31 e
example : tests check_57a5cf561ff8_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
