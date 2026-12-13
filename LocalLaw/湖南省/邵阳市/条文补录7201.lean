import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第四条（节选）　城市公园、广场实行名录和分类分级管理。
制度运行与推行核对
-/
def check_fce4dcc2ca80_4 : Rule :=
  ⟨"城市公园、广场", .stated, "", .operate, none, "名录和分类分级管理"⟩
theorem rule_fce4dcc2ca80_4 (e : Evidence) :
    review check_fce4dcc2ca80_4 e = .matched ↔ confirmed check_fce4dcc2ca80_4 e :=
  matched_iff check_fce4dcc2ca80_4 e
example : tests check_fce4dcc2ca80_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十七条（节选）　市人民政府与娄底市、益阳市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_35b2af2797c6_37 : Rule :=
  ⟨"市人民政府与娄底市、益阳市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_35b2af2797c6_37 (e : Evidence) :
    review check_35b2af2797c6_37 e = .matched ↔ confirmed check_35b2af2797c6_37 e :=
  matched_iff check_35b2af2797c6_37 e
example : tests check_35b2af2797c6_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十八条（节选）　市人民政府与娄底市、益阳市人民政府组织有关部门共同建立信息共享机制，
制度建设动作核对
-/
def check_35b2af2797c6_38 : Rule :=
  ⟨"市人民政府与娄底市、益阳市人民政府组织有关部门", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_35b2af2797c6_38 (e : Evidence) :
    review check_35b2af2797c6_38 e = .matched ↔ confirmed check_35b2af2797c6_38 e :=
  matched_iff check_35b2af2797c6_38 e
example : tests check_35b2af2797c6_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十九条（节选）　市人民政府与娄底市、益阳市人民政府共同建立河道联动保洁机制，
制度建设动作核对
-/
def check_35b2af2797c6_39 : Rule :=
  ⟨"市人民政府与娄底市、益阳市人民政府", .stated, "共同", .establish, none, "河道联动保洁机制"⟩
theorem rule_35b2af2797c6_39 (e : Evidence) :
    review check_35b2af2797c6_39 e = .matched ↔ confirmed check_35b2af2797c6_39 e :=
  matched_iff check_35b2af2797c6_39 e
example : tests check_35b2af2797c6_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
