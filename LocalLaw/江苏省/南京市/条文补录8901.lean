import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十一条（节选）　专业经营单位违反本条例第五十五条第三款规定，停止已交费用户和共用部位的服务的，由其行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_0d36b2fd5de1_81 : Rule :=
  ⟨"专业经营单位违反本条例第五十五条第三款规定，停止已交费用户和共用部位的服务的", "其行政主管部门", "改正", .deadline⟩
theorem rule_0d36b2fd5de1_81 (e : Evidence) :
    review check_0d36b2fd5de1_81 e = .matched ↔ confirmed check_0d36b2fd5de1_81 e :=
  matched_iff check_0d36b2fd5de1_81 e
example : tests check_0d36b2fd5de1_81 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十七条（节选）　违反本条例第五十条第一款规定，客运船舶、公共汽车、城市轨道交通车辆等公共交通运营单位未设置符合相关标准的无障碍设施的，由交通运输行政主管部门责令改正；
责令改正事项核对
-/
def check_b6dd69a2af10_57 : Rule :=
  ⟨"违反本条例第五十条第一款规定，客运船舶、公共汽车、城市轨道交通车辆等公共交通运营单位未设置符合相关标准的无障碍设施的", "交通运输行政主管部门", "改正", .unspecified⟩
theorem rule_b6dd69a2af10_57 (e : Evidence) :
    review check_b6dd69a2af10_57 e = .matched ↔ confirmed check_b6dd69a2af10_57 e :=
  matched_iff check_b6dd69a2af10_57 e
example : tests check_b6dd69a2af10_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十六条（节选）　国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位违反本条例规定，拒绝或者拖延提供与预防工作有关的资料的，或者拒绝、阻碍检查的，由指导委员会办公室或者其主管部门责令改正，
责令改正事项核对
-/
def check_05ec6cf29c2d_26 : Rule :=
  ⟨"国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位违反本条例规定，拒绝或者拖延提供与预防工作有关的资料的，或者拒绝、阻碍检查的", "指导委员会办公室或者其主管部门", "改正", .unspecified⟩
theorem rule_05ec6cf29c2d_26 (e : Evidence) :
    review check_05ec6cf29c2d_26 e = .matched ↔ confirmed check_05ec6cf29c2d_26 e :=
  matched_iff check_05ec6cf29c2d_26 e
example : tests check_05ec6cf29c2d_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
