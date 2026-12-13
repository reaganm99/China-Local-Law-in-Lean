import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十三条（节选）　本市实行城市生活垃圾分类管理，
制度运行与推行核对
-/
def check_e7fe43f9acce_13 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市生活垃圾分类管理"⟩
theorem rule_e7fe43f9acce_13 (e : Evidence) :
    review check_e7fe43f9acce_13 e = .matched ↔ confirmed check_e7fe43f9acce_13 e :=
  matched_iff check_e7fe43f9acce_13 e
example : tests check_e7fe43f9acce_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第四条（节选）　清水河流域建立协同保护工作机制。
制度建设动作核对
-/
def check_d2570a9d85b9_4 : Rule :=
  ⟨"清水河流域", .stated, "", .establish, none, "协同保护工作机制"⟩
theorem rule_d2570a9d85b9_4 (e : Evidence) :
    review check_d2570a9d85b9_4 e = .matched ↔ confirmed check_d2570a9d85b9_4 e :=
  matched_iff check_d2570a9d85b9_4 e
example : tests check_d2570a9d85b9_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
