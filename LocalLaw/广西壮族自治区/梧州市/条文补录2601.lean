import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十一条（节选）　违反本条例第十四条规定，工程建设项目绿地率达不到规定标准的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_2f3a3e84ee96_41 : Rule := ⟨"违反本条例第十四条规定，工程建设项目绿地率达不到规定标准的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_2f3a3e84ee96_41 (e : Evidence) :
    review check_2f3a3e84ee96_41 e = .matched ↔ matched check_2f3a3e84ee96_41 e :=
  matched_iff check_2f3a3e84ee96_41 e
example : tests check_2f3a3e84ee96_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十二条（节选）　违反本条例第十五条第一款规定，擅自改变绿化规划用地性质的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_2f3a3e84ee96_42 : Rule := ⟨"违反本条例第十五条第一款规定，擅自改变绿化规划用地性质的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_2f3a3e84ee96_42 (e : Evidence) :
    review check_2f3a3e84ee96_42 e = .matched ↔ matched check_2f3a3e84ee96_42 e :=
  matched_iff check_2f3a3e84ee96_42 e
example : tests check_2f3a3e84ee96_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十四条（节选）　违反本条例第三十一条规定，擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，
责令事项核对
-/
def check_2f3a3e84ee96_44 : Rule := ⟨"违反本条例第三十一条规定，擅自砍伐城市树木的", "城市绿化行政主管部门", "", .unmarked, "停止侵害"⟩
theorem rule_2f3a3e84ee96_44 (e : Evidence) :
    review check_2f3a3e84ee96_44 e = .matched ↔ matched check_2f3a3e84ee96_44 e :=
  matched_iff check_2f3a3e84ee96_44 e
example : tests check_2f3a3e84ee96_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
