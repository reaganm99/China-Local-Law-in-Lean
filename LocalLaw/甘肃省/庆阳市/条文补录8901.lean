import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第四十一条（节选）　违反本条例第二十七条规定，农村村民易地新建住房核查验收后，未拆除原有住房及其构筑物或者其他附属设施，违反一户一宅要求的，由乡（镇）人民政府责令限期拆除。
责令限期改正事项核对
-/
def check_f78c0f63a0fc_41 : Rule :=
  ⟨"违反本条例第二十七条规定，农村村民易地新建住房核查验收后，未拆除原有住房及其构筑物或者其他附属设施，违反一户一宅要求的", "乡（镇）人民政府", "拆除", .deadline⟩
theorem rule_f78c0f63a0fc_41 (e : Evidence) :
    review check_f78c0f63a0fc_41 e = .matched ↔ confirmed check_f78c0f63a0fc_41 e :=
  matched_iff check_f78c0f63a0fc_41 e
example : tests check_f78c0f63a0fc_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第四十条（节选）　违反本条例第十七条第二款规定，生产建设单位未编制水土保持方案或者水土保持方案未经水土保持管理机构批准，生产建设项目开工建设的，由县级以上人民政府水土保持管理机构责令停止违法行为，
责令停止事项核对
-/
def check_56798317ad8d_40 : Rule :=
  ⟨"违反本条例第十七条第二款规定，生产建设单位未编制水土保持方案或者水土保持方案未经水土保持管理机构批准，生产建设项目开工建设的", "县级以上人民政府水土保持管理机构", "停止违法行为", .unspecified⟩
theorem rule_56798317ad8d_40 (e : Evidence) :
    review check_56798317ad8d_40 e = .matched ↔ confirmed check_56798317ad8d_40 e :=
  matched_iff check_56798317ad8d_40 e
example : tests check_56798317ad8d_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
