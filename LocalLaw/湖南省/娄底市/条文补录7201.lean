import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十九条（节选）　市人民政府与邵阳市、益阳市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_38abec50d712_39 : Rule :=
  ⟨"市人民政府与邵阳市、益阳市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_38abec50d712_39 (e : Evidence) :
    review check_38abec50d712_39 e = .matched ↔ confirmed check_38abec50d712_39 e :=
  matched_iff check_38abec50d712_39 e
example : tests check_38abec50d712_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十条（节选）　市人民政府与邵阳市、益阳市人民政府组织有关部门共同建立信息共享机制，
制度建设动作核对
-/
def check_38abec50d712_40 : Rule :=
  ⟨"市人民政府与邵阳市、益阳市人民政府组织有关部门", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_38abec50d712_40 (e : Evidence) :
    review check_38abec50d712_40 e = .matched ↔ confirmed check_38abec50d712_40 e :=
  matched_iff check_38abec50d712_40 e
example : tests check_38abec50d712_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十一条（节选）　市人民政府与邵阳市、益阳市人民政府共同建立河道联动保洁机制，
制度建设动作核对
-/
def check_38abec50d712_41 : Rule :=
  ⟨"市人民政府与邵阳市、益阳市人民政府", .stated, "共同", .establish, none, "河道联动保洁机制"⟩
theorem rule_38abec50d712_41 (e : Evidence) :
    review check_38abec50d712_41 e = .matched ↔ confirmed check_38abec50d712_41 e :=
  matched_iff check_38abec50d712_41 e
example : tests check_38abec50d712_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
