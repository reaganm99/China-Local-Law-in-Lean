import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第四十三条（节选）　未按照本条例第十七条第一款规定开设围棋课程的，由教育主管部门责令改正；
责令事项核对
-/
def check_1c458dddcc82_43 : Rule := ⟨"未按照本条例第十七条第一款规定开设围棋课程的", "教育主管部门", "", .unmarked, "改正"⟩
theorem rule_1c458dddcc82_43 (e : Evidence) :
    review check_1c458dddcc82_43 e = .matched ↔ matched check_1c458dddcc82_43 e :=
  matched_iff check_1c458dddcc82_43 e
example : tests check_1c458dddcc82_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十八条（节选）　违反本条例第九条第一项规定，在街面、广场、车站、机场、客运码头、旅游景区等公共场所和公共交通工具内赤膊，影响城市市容的，由综合行政执法部门责令改正，
责令事项核对
-/
def check_96feec3a0e45_38 : Rule := ⟨"违反本条例第九条第一项规定，在街面、广场、车站、机场、客运码头、旅游景区等公共场所和公共交通工具内赤膊，影响城市市容的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_96feec3a0e45_38 (e : Evidence) :
    review check_96feec3a0e45_38 e = .matched ↔ matched check_96feec3a0e45_38 e :=
  matched_iff check_96feec3a0e45_38 e
example : tests check_96feec3a0e45_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
