import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三十八条（节选）　直接或间接向城市排水设施排水的单位、个体经营者（以下统称排水户），应当按规定到城市市政设施管理机构办理排水许可手续。
明示办理依据核对
-/
def check_ab2ca66d99b5_38 : Rule :=
  ⟨"直接或间接向城市排水设施排水的单位、个体经营者（以下统称排水户），应当", false, "按规定", "到城市市政设施管理机构办理排水许可手续", .rules, false⟩
theorem rule_ab2ca66d99b5_38 (e : Evidence) :
    review check_ab2ca66d99b5_38 e = .met ↔ observed check_ab2ca66d99b5_38 e :=
  met_iff check_ab2ca66d99b5_38 e
example : tests check_ab2ca66d99b5_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三十一条（节选）　市人民政府生态环境主管部门及其派出机构，应当按照职责对畜禽养殖场、养殖小区、养殖专业户、养殖散户落实污染防治主体责任，
明示办理依据核对
-/
def check_2ee7efad73e6_31 : Rule :=
  ⟨"市人民政府生态环境主管部门及其派出机构，应当", false, "按照职责", "对畜禽养殖场、养殖小区、养殖专业户、养殖散户落实污染防治主体责任", .division, false⟩
theorem rule_2ee7efad73e6_31 (e : Evidence) :
    review check_2ee7efad73e6_31 e = .met ↔ observed check_2ee7efad73e6_31 e :=
  met_iff check_2ee7efad73e6_31 e
example : tests check_2ee7efad73e6_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
