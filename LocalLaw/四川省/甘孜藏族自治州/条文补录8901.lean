import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第二十四条（节选）　违反本补充规定第十五条第二款规定，由自治州、县（市）人民政府水行政主管部门责令限期整改；
责令限期改正事项核对
-/
def check_6a4b5f84a57c_24 : Rule :=
  ⟨"违反本补充规定第十五条第二款规定", "自治州、县（市）人民政府水行政主管部门", "整改", .deadline⟩
theorem rule_6a4b5f84a57c_24 (e : Evidence) :
    review check_6a4b5f84a57c_24 e = .matched ↔ confirmed check_6a4b5f84a57c_24 e :=
  matched_iff check_6a4b5f84a57c_24 e
example : tests check_6a4b5f84a57c_24 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第二十五条（节选）　违反本补充规定第十六条规定，由自治州、县（市）人民政府水行政主管部门会同交通运输主管部门责令停止违法行为，
责令停止事项核对
-/
def check_6a4b5f84a57c_25 : Rule :=
  ⟨"违反本补充规定第十六条规定", "自治州、县（市）人民政府水行政主管部门会同交通运输主管部门", "停止违法行为", .unspecified⟩
theorem rule_6a4b5f84a57c_25 (e : Evidence) :
    review check_6a4b5f84a57c_25 e = .matched ↔ confirmed check_6a4b5f84a57c_25 e :=
  matched_iff check_6a4b5f84a57c_25 e
example : tests check_6a4b5f84a57c_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第二十六条（节选）　违反本补充规定第二十条第三款规定，由自治州、县（市）人民政府水行政主管部门责令改正，
责令改正事项核对
-/
def check_6a4b5f84a57c_26 : Rule :=
  ⟨"违反本补充规定第二十条第三款规定", "自治州、县（市）人民政府水行政主管部门", "改正", .unspecified⟩
theorem rule_6a4b5f84a57c_26 (e : Evidence) :
    review check_6a4b5f84a57c_26 e = .matched ↔ confirmed check_6a4b5f84a57c_26 e :=
  matched_iff check_6a4b5f84a57c_26 e
example : tests check_6a4b5f84a57c_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
