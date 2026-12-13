import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十四条（节选）　市人民政府相关部门依据国民经济和社会发展规划、专项规划和建设需要，提出需要政府投资的建设项目，报市人民政府批准后，由市投资主管部门列入政府投资项目储备库，根据项目前期推进进度，分年度列入政府投资项目年度计划。
指定主体实际经办的核对
-/
def check_e6eb2030c465_14 : Rule :=
  ⟨"市人民政府相关部门依据国民经济和社会发展规划、专项规划和建设需要，提出需要政府投资的建设项目，报市人民政府批准后，由", "市投资主管部门", "列入政府投资项目储备库，根据项目前期推进进度，分年度列入政府投资项目年度计划", .routine⟩
theorem rule_e6eb2030c465_14 (e : Evidence) :
    completed check_e6eb2030c465_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6eb2030c465_14.scope = .yes ∧
    e.identity check_e6eb2030c465_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6eb2030c465_14.office check_e6eb2030c465_14.task = .yes ∧
    e.recorded check_e6eb2030c465_14.office check_e6eb2030c465_14.task = .yes ∧ routeCheck check_e6eb2030c465_14.route e = .yes :=
  completed_iff check_e6eb2030c465_14 e
example : tests check_e6eb2030c465_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十八条（节选）　市人民代表大会常务委员会对政府投资项目计划的执行情况依法进行监督。
指定主体实际经办的核对
-/
def check_e6eb2030c465_28 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对政府投资项目计划的执行情况依法进行监督", .routine⟩
theorem rule_e6eb2030c465_28 (e : Evidence) :
    completed check_e6eb2030c465_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6eb2030c465_28.scope = .yes ∧
    e.identity check_e6eb2030c465_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6eb2030c465_28.office check_e6eb2030c465_28.task = .yes ∧
    e.recorded check_e6eb2030c465_28.office check_e6eb2030c465_28.task = .yes ∧ routeCheck check_e6eb2030c465_28.route e = .yes :=
  completed_iff check_e6eb2030c465_28 e
example : tests check_e6eb2030c465_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十九条（节选）　具体办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_e6eb2030c465_29 : Rule :=
  ⟨"具体办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_e6eb2030c465_29 (e : Evidence) :
    completed check_e6eb2030c465_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6eb2030c465_29.scope = .yes ∧
    e.identity check_e6eb2030c465_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6eb2030c465_29.office check_e6eb2030c465_29.task = .yes ∧
    e.recorded check_e6eb2030c465_29.office check_e6eb2030c465_29.task = .yes ∧ routeCheck check_e6eb2030c465_29.route e = .yes :=
  completed_iff check_e6eb2030c465_29 e
example : tests check_e6eb2030c465_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十一条（节选）　政府投资项目实行后评价制度，具体办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_e6eb2030c465_31 : Rule :=
  ⟨"政府投资项目实行后评价制度，具体办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_e6eb2030c465_31 (e : Evidence) :
    completed check_e6eb2030c465_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6eb2030c465_31.scope = .yes ∧
    e.identity check_e6eb2030c465_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6eb2030c465_31.office check_e6eb2030c465_31.task = .yes ∧
    e.recorded check_e6eb2030c465_31.office check_e6eb2030c465_31.task = .yes ∧ routeCheck check_e6eb2030c465_31.route e = .yes :=
  completed_iff check_e6eb2030c465_31 e
example : tests check_e6eb2030c465_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十五条（节选）　遗体存放费、火化费由民政部门承担或先行垫付。
指定主体实际经办的核对
-/
def check_4793a41b5594_15 : Rule :=
  ⟨"遗体存放费、火化费由", "民政部门", "承担或先行垫付", .routine⟩
theorem rule_4793a41b5594_15 (e : Evidence) :
    completed check_4793a41b5594_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_4793a41b5594_15.scope = .yes ∧
    e.identity check_4793a41b5594_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4793a41b5594_15.office check_4793a41b5594_15.task = .yes ∧
    e.recorded check_4793a41b5594_15.office check_4793a41b5594_15.task = .yes ∧ routeCheck check_4793a41b5594_15.route e = .yes :=
  completed_iff check_4793a41b5594_15 e
example : tests check_4793a41b5594_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十二条（节选）　只有一个业主的，或者业主人数较少且经全体业主一致同意不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
指定主体共同办理的核对
-/
def check_b41c2e8766ba_12 : Rule :=
  ⟨"只有一个业主的，或者业主人数较少且经全体业主一致同意不成立业主大会的，由", "业主", "共同履行业主大会、业主委员会职责", .coordination⟩
theorem rule_b41c2e8766ba_12 (e : Evidence) :
    completed check_b41c2e8766ba_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_b41c2e8766ba_12.scope = .yes ∧
    e.identity check_b41c2e8766ba_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b41c2e8766ba_12.office check_b41c2e8766ba_12.task = .yes ∧
    e.recorded check_b41c2e8766ba_12.office check_b41c2e8766ba_12.task = .yes ∧ routeCheck check_b41c2e8766ba_12.route e = .yes :=
  completed_iff check_b41c2e8766ba_12 e
example : tests check_b41c2e8766ba_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十一条（节选）　业主大会印章、业主委员会印章由业主委员会按照有关规定刻制。
指定主体实际经办的核对
-/
def check_b41c2e8766ba_21 : Rule :=
  ⟨"业主大会印章、业主委员会印章由", "业主委员会", "按照有关规定刻制", .routine⟩
theorem rule_b41c2e8766ba_21 (e : Evidence) :
    completed check_b41c2e8766ba_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_b41c2e8766ba_21.scope = .yes ∧
    e.identity check_b41c2e8766ba_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b41c2e8766ba_21.office check_b41c2e8766ba_21.task = .yes ∧
    e.recorded check_b41c2e8766ba_21.office check_b41c2e8766ba_21.task = .yes ∧ routeCheck check_b41c2e8766ba_21.route e = .yes :=
  completed_iff check_b41c2e8766ba_21 e
example : tests check_b41c2e8766ba_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十四条（节选）　是否罢免其职务，由业主委员会按照有关规定提请业主大会决定。
指定主体实际经办的核对
-/
def check_b41c2e8766ba_24 : Rule :=
  ⟨"是否罢免其职务，由", "业主委员会", "按照有关规定提请业主大会决定", .routine⟩
theorem rule_b41c2e8766ba_24 (e : Evidence) :
    completed check_b41c2e8766ba_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_b41c2e8766ba_24.scope = .yes ∧
    e.identity check_b41c2e8766ba_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b41c2e8766ba_24.office check_b41c2e8766ba_24.task = .yes ∧
    e.recorded check_b41c2e8766ba_24.office check_b41c2e8766ba_24.task = .yes ∧ routeCheck check_b41c2e8766ba_24.route e = .yes :=
  completed_iff check_b41c2e8766ba_24 e
example : tests check_b41c2e8766ba_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
