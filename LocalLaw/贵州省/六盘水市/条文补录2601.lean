import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第三十条（节选）　敷设管线的单位违反本条例第十五条第一款规定，管线应当入廊而未按要求入廊的，由建设行政主管部门责令限期改正，
限期指令核对
-/
def check_370a73ff2613_30 : Rule := ⟨"敷设管线的单位违反本条例第十五条第一款规定，管线应当入廊而未按要求入廊的", "建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_370a73ff2613_30 (e : Evidence) :
    review check_370a73ff2613_30 e = .matched ↔ matched check_370a73ff2613_30 e :=
  matched_iff check_370a73ff2613_30 e
example : tests check_370a73ff2613_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第二十七条（节选）　违反本条例第二十二条第二项规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_1967c8443af3_27 : Rule := ⟨"违反本条例第二十二条第二项规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_1967c8443af3_27 (e : Evidence) :
    review check_1967c8443af3_27 e = .matched ↔ matched check_1967c8443af3_27 e :=
  matched_iff check_1967c8443af3_27 e
example : tests check_1967c8443af3_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十九条（节选）　违反本条例第十三条规定，在村寨规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可的规定进行建设的，由乡、镇人民政府责令停止建设，
责令事项核对
-/
def check_772b33a82ed0_39 : Rule := ⟨"违反本条例第十三条规定，在村寨规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可的规定进行建设的", "乡、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_772b33a82ed0_39 (e : Evidence) :
    review check_772b33a82ed0_39 e = .matched ↔ matched check_772b33a82ed0_39 e :=
  matched_iff check_772b33a82ed0_39 e
example : tests check_772b33a82ed0_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十条（节选）　违反本条例第十六条规定，未自行拆除临时建筑物或者构筑物的，由乡、镇人民政府责令限期改正；
限期指令核对
-/
def check_772b33a82ed0_40 : Rule := ⟨"违反本条例第十六条规定，未自行拆除临时建筑物或者构筑物的", "乡、镇人民政府", "", .deadline, "改正"⟩
theorem rule_772b33a82ed0_40 (e : Evidence) :
    review check_772b33a82ed0_40 e = .matched ↔ matched check_772b33a82ed0_40 e :=
  matched_iff check_772b33a82ed0_40 e
example : tests check_772b33a82ed0_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
