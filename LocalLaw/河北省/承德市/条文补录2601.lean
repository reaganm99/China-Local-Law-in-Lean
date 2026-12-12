import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第三十条（节选）　建设单位违反本条例第八条规定，未按照供热专项规划进行建设的，由供热行政主管部门责令限期改正，
限期指令核对
-/
def check_8bd86154a2e1_30 : Rule := ⟨"建设单位违反本条例第八条规定，未按照供热专项规划进行建设的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_8bd86154a2e1_30 (e : Evidence) :
    review check_8bd86154a2e1_30 e = .matched ↔ matched check_8bd86154a2e1_30 e :=
  matched_iff check_8bd86154a2e1_30 e
example : tests check_8bd86154a2e1_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第三十三条（节选）　违反本条例第十五条规定,实施其中禁止行为之一的，由供热行政主管部门责令停止违法行为，
责令事项核对
-/
def check_8bd86154a2e1_33 : Rule := ⟨"违反本条例第十五条规定,实施其中禁止行为之一的", "供热行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8bd86154a2e1_33 (e : Evidence) :
    review check_8bd86154a2e1_33 e = .matched ↔ matched check_8bd86154a2e1_33 e :=
  matched_iff check_8bd86154a2e1_33 e
example : tests check_8bd86154a2e1_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三十四条（节选）　违反本条例第十六条规定，未严格按照停车场设施专项规划和建筑物停车位配建标准配建停车设施的，由县级以上自然资源和规划主管部门责令停止建设；
责令事项核对
-/
def check_7715a93d7ca0_34 : Rule := ⟨"违反本条例第十六条规定，未严格按照停车场设施专项规划和建筑物停车位配建标准配建停车设施的", "县级以上自然资源和规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_7715a93d7ca0_34 (e : Evidence) :
    review check_7715a93d7ca0_34 e = .matched ↔ matched check_7715a93d7ca0_34 e :=
  matched_iff check_7715a93d7ca0_34 e
example : tests check_7715a93d7ca0_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三十七条（节选）　违反本条例第二十七条规定，未备案的，由城市管理主管部门责令限期改正，
限期指令核对
-/
def check_7715a93d7ca0_37 : Rule := ⟨"违反本条例第二十七条规定，未备案的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_7715a93d7ca0_37 (e : Evidence) :
    review check_7715a93d7ca0_37 e = .matched ↔ matched check_7715a93d7ca0_37 e :=
  matched_iff check_7715a93d7ca0_37 e
example : tests check_7715a93d7ca0_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
