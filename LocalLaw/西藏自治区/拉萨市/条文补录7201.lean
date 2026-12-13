import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十四条（节选）　市容环境卫生工作实行责任制度。
制度运行与推行核对
-/
def check_bd5b83cfad63_14 : Rule :=
  ⟨"市容环境卫生工作", .stated, "", .operate, none, "责任制度"⟩
theorem rule_bd5b83cfad63_14 (e : Evidence) :
    review check_bd5b83cfad63_14 e = .matched ↔ confirmed check_bd5b83cfad63_14 e :=
  matched_iff check_bd5b83cfad63_14 e
example : tests check_bd5b83cfad63_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三十一条（节选）　村庄管理实行以人为本,分类管理。
制度运行与推行核对
-/
def check_b75d8a82e50c_31 : Rule :=
  ⟨"村庄管理", .stated, "", .operate, none, "以人为本,分类管理"⟩
theorem rule_b75d8a82e50c_31 (e : Evidence) :
    review check_b75d8a82e50c_31 e = .matched ↔ confirmed check_b75d8a82e50c_31 e :=
  matched_iff check_b75d8a82e50c_31 e
example : tests check_b75d8a82e50c_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
