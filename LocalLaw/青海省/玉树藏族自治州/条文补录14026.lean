import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十六条（节选）　城镇管理主管部门应当建立和完善行政执法内部监督机制，
制度建立和完善分项核对
-/
def check_925c3ed63582_56 : Rule :=
  ⟨"城镇管理主管部门", .duty, "", .establish, (some .improve), "行政执法内部监督机制"⟩
theorem rule_925c3ed63582_56 (e : Evidence) :
    review check_925c3ed63582_56 e = .matched ↔ confirmed check_925c3ed63582_56 e :=
  matched_iff check_925c3ed63582_56 e
example : tests check_925c3ed63582_56 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
