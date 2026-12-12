import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十条（节选）　报请列入市人民代表大会常务委员会年度立法计划的项目，报请人应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
明示办理依据核对
-/
def check_9b09218cc756_10 : Rule :=
  ⟨"报请列入市人民代表大会常务委员会年度立法计划的项目，报请人应当", false, "按照规定", "提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料", .rules, false⟩
theorem rule_9b09218cc756_10 (e : Evidence) :
    review check_9b09218cc756_10 e = .met ↔ observed check_9b09218cc756_10 e :=
  met_iff check_9b09218cc756_10 e
example : tests check_9b09218cc756_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三十条（节选）　受到行政处罚或者造成严重不良社会影响的不文明行为，属于《浙江省公共信用信息管理条例》规定的不良信息的，有关部门和单位应当按照有关规定记入行为人信用档案。
明示办理依据核对
-/
def check_801df106f9dd_30 : Rule :=
  ⟨"受到行政处罚或者造成严重不良社会影响的不文明行为，属于《浙江省公共信用信息管理条例》规定的不良信息的，有关部门和单位应当", false, "按照有关规定", "记入行为人信用档案", .rules, false⟩
theorem rule_801df106f9dd_30 (e : Evidence) :
    review check_801df106f9dd_30 e = .met ↔ observed check_801df106f9dd_30 e :=
  met_iff check_801df106f9dd_30 e
example : tests check_801df106f9dd_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第九条（节选）　轨道交通工程竣工验收合格后，市交通运输主管部门应当按照规定组织初期运营前安全评估，
明示办理依据核对
-/
def check_f0df844969d1_9 : Rule :=
  ⟨"轨道交通工程竣工验收合格后，市交通运输主管部门应当", false, "按照规定", "组织初期运营前安全评估", .rules, false⟩
theorem rule_f0df844969d1_9 (e : Evidence) :
    review check_f0df844969d1_9 e = .met ↔ observed check_f0df844969d1_9 e :=
  met_iff check_f0df844969d1_9 e
example : tests check_f0df844969d1_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
