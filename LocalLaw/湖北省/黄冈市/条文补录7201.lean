import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十九条（节选）　市容和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_4a8c5ce4c918_29 : Rule :=
  ⟨"市容和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_4a8c5ce4c918_29 (e : Evidence) :
    review check_4a8c5ce4c918_29 e = .matched ↔ confirmed check_4a8c5ce4c918_29 e :=
  matched_iff check_4a8c5ce4c918_29 e
example : tests check_4a8c5ce4c918_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第二十六条（节选）　白莲河库区管理机构会同市和涉库的县人民政府有关行政主管部门建立联合执法工作机制，
制度建设动作核对
-/
def check_4d5783b3d225_26 : Rule :=
  ⟨"白莲河库区管理机构会同市和涉库的县人民政府有关行政主管部门", .stated, "", .establish, none, "联合执法工作机制"⟩
theorem rule_4d5783b3d225_26 (e : Evidence) :
    review check_4d5783b3d225_26 e = .matched ↔ confirmed check_4d5783b3d225_26 e :=
  matched_iff check_4d5783b3d225_26 e
example : tests check_4d5783b3d225_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
