import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第三十四条（节选）　城市生活垃圾实行分类投放、分类收集、分类运输、分类处理制度。
制度运行与推行核对
-/
def check_cb7414ef6d48_34 : Rule :=
  ⟨"城市生活垃圾", .stated, "", .operate, none, "分类投放、分类收集、分类运输、分类处理制度"⟩
theorem rule_cb7414ef6d48_34 (e : Evidence) :
    review check_cb7414ef6d48_34 e = .matched ↔ confirmed check_cb7414ef6d48_34 e :=
  matched_iff check_cb7414ef6d48_34 e
example : tests check_cb7414ef6d48_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
