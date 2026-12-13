import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十三条（节选）　乡（镇）人民政府建立农民自建低层住宅联审联办制度，
制度建设动作核对
-/
def check_866070201625_13 : Rule :=
  ⟨"乡（镇）人民政府", .stated, "", .establish, none, "农民自建低层住宅联审联办制度"⟩
theorem rule_866070201625_13 (e : Evidence) :
    review check_866070201625_13 e = .matched ↔ confirmed check_866070201625_13 e :=
  matched_iff check_866070201625_13 e
example : tests check_866070201625_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十一条（节选）　本市逐步推行生活垃圾定时定点分类投放制度。
制度运行与推行核对
-/
def check_9dc24a9dc065_11 : Rule :=
  ⟨"本市", .stated, "逐步", .promote, none, "生活垃圾定时定点分类投放制度"⟩
theorem rule_9dc24a9dc065_11 (e : Evidence) :
    review check_9dc24a9dc065_11 e = .matched ↔ confirmed check_9dc24a9dc065_11 e :=
  matched_iff check_9dc24a9dc065_11 e
example : tests check_9dc24a9dc065_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第十条（节选）　集中式饮用水水源实行保护区制度，
制度运行与推行核对
-/
def check_a0f77e9bab36_10 : Rule :=
  ⟨"集中式饮用水水源", .stated, "", .operate, none, "保护区制度"⟩
theorem rule_a0f77e9bab36_10 (e : Evidence) :
    review check_a0f77e9bab36_10 e = .matched ↔ confirmed check_a0f77e9bab36_10 e :=
  matched_iff check_a0f77e9bab36_10 e
example : tests check_a0f77e9bab36_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
