import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第三十条（节选）　违反本条例第十二条第一款规定，在建筑物的阳台、窗户、屋顶、平台、走廊等空间进行妨碍他人正常生活的浇灌、清理等活动的，由综合行政执法部门责令改正。
责令事项核对
-/
def check_e82a6e792077_30 : Rule := ⟨"违反本条例第十二条第一款规定，在建筑物的阳台、窗户、屋顶、平台、走廊等空间进行妨碍他人正常生活的浇灌、清理等活动的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_e82a6e792077_30 (e : Evidence) :
    review check_e82a6e792077_30 e = .matched ↔ matched check_e82a6e792077_30 e :=
  matched_iff check_e82a6e792077_30 e
example : tests check_e82a6e792077_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第二十八条（节选）　违反本条例第十二条第六项、第九项规定，电梯管理责任人未履行相关义务的，由特种设备安全监督管理部门责令改正，
责令事项核对
-/
def check_f53673ae11d6_28 : Rule := ⟨"违反本条例第十二条第六项、第九项规定，电梯管理责任人未履行相关义务的", "特种设备安全监督管理部门", "", .unmarked, "改正"⟩
theorem rule_f53673ae11d6_28 (e : Evidence) :
    review check_f53673ae11d6_28 e = .matched ↔ matched check_f53673ae11d6_28 e :=
  matched_iff check_f53673ae11d6_28 e
example : tests check_f53673ae11d6_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十八条（节选）　违反本条例第十五条第三款规定，岸电供电单位在岸电设施发生故障后不及时维修导致三十日以上无法正常使用的，由交通运输主管部门责令改正，
责令事项核对
-/
def check_52f1fd04151d_38 : Rule := ⟨"违反本条例第十五条第三款规定，岸电供电单位在岸电设施发生故障后不及时维修导致三十日以上无法正常使用的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_52f1fd04151d_38 (e : Evidence) :
    review check_52f1fd04151d_38 e = .matched ↔ matched check_52f1fd04151d_38 e :=
  matched_iff check_52f1fd04151d_38 e
example : tests check_52f1fd04151d_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
