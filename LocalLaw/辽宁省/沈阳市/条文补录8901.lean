import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十五条（节选）　市教育行政部门和区、县（市）人民政府及其教育行政部门违反本条例其他规定的，由本级或者上级人民政府、上级教育行政部门责令改正，
责令改正事项核对
-/
def check_2f77d31f0e78_35 : Rule :=
  ⟨"市教育行政部门和区、县（市）人民政府及其教育行政部门违反本条例其他规定的", "本级或者上级人民政府、上级教育行政部门", "改正", .unspecified⟩
theorem rule_2f77d31f0e78_35 (e : Evidence) :
    review check_2f77d31f0e78_35 e = .matched ↔ confirmed check_2f77d31f0e78_35 e :=
  matched_iff check_2f77d31f0e78_35 e
example : tests check_2f77d31f0e78_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十五条（节选）　公共体育设施管理单位违反本条例第二十条第五项规定，未定期对公共体育设施进行保养、检查并及时维修、更换，保证公共体育设施使用安全的，由市或者区、县（市）体育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_e2642e249346_25 : Rule :=
  ⟨"公共体育设施管理单位违反本条例第二十条第五项规定，未定期对公共体育设施进行保养、检查并及时维修、更换，保证公共体育设施使用安全的", "市或者区、县（市）体育主管部门", "改正", .deadline⟩
theorem rule_e2642e249346_25 (e : Evidence) :
    review check_e2642e249346_25 e = .matched ↔ confirmed check_e2642e249346_25 e :=
  matched_iff check_e2642e249346_25 e
example : tests check_e2642e249346_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三十三条（节选）　违反本条例第十七条第一款规定，未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由市或者县（市）自然资源主管部门责令停止建设；
责令停止事项核对
-/
def check_bb6f50f8b131_33 : Rule :=
  ⟨"违反本条例第十七条第一款规定，未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "市或者县（市）自然资源主管部门", "停止建设", .unspecified⟩
theorem rule_bb6f50f8b131_33 (e : Evidence) :
    review check_bb6f50f8b131_33 e = .matched ↔ confirmed check_bb6f50f8b131_33 e :=
  matched_iff check_bb6f50f8b131_33 e
example : tests check_bb6f50f8b131_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三十四条（节选）　违反本条例第二十五条规定，建设单位未委托具有相应资质的测绘单位开展地下管线测量的，由市或者区、县（市）建设主管部门责令限期改正。
责令限期改正事项核对
-/
def check_bb6f50f8b131_34 : Rule :=
  ⟨"违反本条例第二十五条规定，建设单位未委托具有相应资质的测绘单位开展地下管线测量的", "市或者区、县（市）建设主管部门", "改正", .deadline⟩
theorem rule_bb6f50f8b131_34 (e : Evidence) :
    review check_bb6f50f8b131_34 e = .matched ↔ confirmed check_bb6f50f8b131_34 e :=
  matched_iff check_bb6f50f8b131_34 e
example : tests check_bb6f50f8b131_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四十二条（节选）　违反本条例第二十条规定，承担城市道路维护的单位，未定期对城市道路进行维护，未按照规定的期限修复竣工，并拒绝接受市政设施行政主管部门监督、检查的，由市政设施行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_986a460e49dd_42 : Rule :=
  ⟨"违反本条例第二十条规定，承担城市道路维护的单位，未定期对城市道路进行维护，未按照规定的期限修复竣工，并拒绝接受市政设施行政主管部门监督、检查的", "市政设施行政主管部门", "改正", .deadline⟩
theorem rule_986a460e49dd_42 (e : Evidence) :
    review check_986a460e49dd_42 e = .matched ↔ confirmed check_986a460e49dd_42 e :=
  matched_iff check_986a460e49dd_42 e
example : tests check_986a460e49dd_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十六条（节选）　违反本条例第二十二条第一款规定，进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的，由市或者区、县（市）自然资源主管部门责令停止违法行为，
责令停止事项核对
-/
def check_ea5a2d1917e1_26 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的", "市或者区、县（市）自然资源主管部门", "停止违法行为", .unspecified⟩
theorem rule_ea5a2d1917e1_26 (e : Evidence) :
    review check_ea5a2d1917e1_26 e = .matched ↔ confirmed check_ea5a2d1917e1_26 e :=
  matched_iff check_ea5a2d1917e1_26 e
example : tests check_ea5a2d1917e1_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十八条（节选）　违反本条例第二十二条第三款规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的，由市或者区、县（市）自然资源主管部门责令停止违法行为，
责令停止事项核对
-/
def check_ea5a2d1917e1_28 : Rule :=
  ⟨"违反本条例第二十二条第三款规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的", "市或者区、县（市）自然资源主管部门", "停止违法行为", .unspecified⟩
theorem rule_ea5a2d1917e1_28 (e : Evidence) :
    review check_ea5a2d1917e1_28 e = .matched ↔ confirmed check_ea5a2d1917e1_28 e :=
  matched_iff check_ea5a2d1917e1_28 e
example : tests check_ea5a2d1917e1_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第五十一条（节选）　违反本条例第三十五条第一项规定，物业服务企业将一个物业管理区域内的全部物业管理项目一并委托给他人的，由市或者区、县（市）房产主管部门责令限期改正，
责令限期改正事项核对
-/
def check_81d0ef21968e_51 : Rule :=
  ⟨"违反本条例第三十五条第一项规定，物业服务企业将一个物业管理区域内的全部物业管理项目一并委托给他人的", "市或者区、县（市）房产主管部门", "改正", .deadline⟩
theorem rule_81d0ef21968e_51 (e : Evidence) :
    review check_81d0ef21968e_51 e = .matched ↔ confirmed check_81d0ef21968e_51 e :=
  matched_iff check_81d0ef21968e_51 e
example : tests check_81d0ef21968e_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十五条（节选）　违反本条例第十五条第三款规定，非法占用或者毁损田间基础设施的，由市或者区、县（市）农业农村主管部门责令停止违法行为，
责令停止事项核对
-/
def check_cc8bf1ee6755_25 : Rule :=
  ⟨"违反本条例第十五条第三款规定，非法占用或者毁损田间基础设施的", "市或者区、县（市）农业农村主管部门", "停止违法行为", .unspecified⟩
theorem rule_cc8bf1ee6755_25 (e : Evidence) :
    review check_cc8bf1ee6755_25 e = .matched ↔ confirmed check_cc8bf1ee6755_25 e :=
  matched_iff check_cc8bf1ee6755_25 e
example : tests check_cc8bf1ee6755_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
