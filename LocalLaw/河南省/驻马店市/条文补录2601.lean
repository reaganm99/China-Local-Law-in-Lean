import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十五条（节选）　违反本条例第二十四条第二款规定，配套建设中小学校、幼儿园未与首期建设项目同步设计、同步施工的，由市、县（区）城市管理部门责令限期改正；
限期指令核对
-/
def check_2e9d104412a2_35 : Rule := ⟨"违反本条例第二十四条第二款规定，配套建设中小学校、幼儿园未与首期建设项目同步设计、同步施工的", "市、县（区）城市管理部门", "", .deadline, "改正"⟩
theorem rule_2e9d104412a2_35 (e : Evidence) :
    review check_2e9d104412a2_35 e = .matched ↔ matched check_2e9d104412a2_35 e :=
  matched_iff check_2e9d104412a2_35 e
example : tests check_2e9d104412a2_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十六条（节选）　违反本条例第十条规定，自动监测设备因故障或者检修暂停运行，未及时启动人工监测的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_814908832c88_36 : Rule := ⟨"违反本条例第十条规定，自动监测设备因故障或者检修暂停运行，未及时启动人工监测的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_814908832c88_36 (e : Evidence) :
    review check_814908832c88_36 e = .matched ↔ matched check_814908832c88_36 e :=
  matched_iff check_814908832c88_36 e
example : tests check_814908832c88_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第四十条（节选）　违反本条例第三十三条第二款规定，未采取密闭措施和除尘设施的，由市、县（区）农业农村部门责令限期改正；
限期指令核对
-/
def check_814908832c88_40 : Rule := ⟨"违反本条例第三十三条第二款规定，未采取密闭措施和除尘设施的", "市、县（区）农业农村部门", "", .deadline, "改正"⟩
theorem rule_814908832c88_40 (e : Evidence) :
    review check_814908832c88_40 e = .matched ↔ matched check_814908832c88_40 e :=
  matched_iff check_814908832c88_40 e
example : tests check_814908832c88_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十五条（节选）　违反本规定第十一条第五项规定，携带电动车或者电动车电池进入电梯轿厢的，由消防救援机构责令改正，
责令事项核对
-/
def check_3a3abd587f2f_15 : Rule := ⟨"违反本规定第十一条第五项规定，携带电动车或者电动车电池进入电梯轿厢的", "消防救援机构", "", .unmarked, "改正"⟩
theorem rule_3a3abd587f2f_15 (e : Evidence) :
    review check_3a3abd587f2f_15 e = .matched ↔ matched check_3a3abd587f2f_15 e :=
  matched_iff check_3a3abd587f2f_15 e
example : tests check_3a3abd587f2f_15 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
