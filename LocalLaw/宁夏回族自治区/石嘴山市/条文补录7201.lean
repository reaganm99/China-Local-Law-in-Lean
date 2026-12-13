import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十二条（节选）　市容和环境卫生管理实行责任区和责任人制度。
制度运行与推行核对
-/
def check_049b5ff1637b_12 : Rule :=
  ⟨"市容和环境卫生管理", .stated, "", .operate, none, "责任区和责任人制度"⟩
theorem rule_049b5ff1637b_12 (e : Evidence) :
    review check_049b5ff1637b_12 e = .matched ↔ confirmed check_049b5ff1637b_12 e :=
  matched_iff check_049b5ff1637b_12 e
example : tests check_049b5ff1637b_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十九条（节选）　市容和环境卫生管理部门对城市生活垃圾的清扫、收集、运输和处理实施监督管理。
制度运行与推行核对
-/
def check_049b5ff1637b_39 : Rule :=
  ⟨"市容和环境卫生管理部门对城市生活垃圾的清扫、收集、运输和处理", .stated, "", .implement, none, "监督管理"⟩
theorem rule_049b5ff1637b_39 (e : Evidence) :
    review check_049b5ff1637b_39 e = .matched ↔ confirmed check_049b5ff1637b_39 e :=
  matched_iff check_049b5ff1637b_39 e
example : tests check_049b5ff1637b_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
