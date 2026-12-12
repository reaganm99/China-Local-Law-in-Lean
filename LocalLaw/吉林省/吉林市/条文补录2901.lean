import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十条（节选）　市人民代表大会举行会议时，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府可以向大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_f5f90def05f0_20 : Rule := ⟨"市人民代表大会举行会议时，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府", .permission, none, "大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_f5f90def05f0_20 (e : Evidence) (c : Claim) :
    review check_f5f90def05f0_20 e c = .matched ↔ matchesRule check_f5f90def05f0_20 e c :=
  matches_iff check_f5f90def05f0_20 e c
example : tests check_f5f90def05f0_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_e18200e5f990_13 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_e18200e5f990_13 (e : Evidence) (c : Claim) :
    review check_e18200e5f990_13 e c = .matched ↔ matchesRule check_e18200e5f990_13 e c :=
  matches_iff check_e18200e5f990_13 e c
example : tests check_e18200e5f990_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十六条（节选）　在林区从事木材经营（加工）的单位和个人，应当向市、县级林业主管部门申请办理木材经营（加工）许可证。
义务接收对象核对
-/
def check_ccb04b3dc651_26 : Rule := ⟨"在林区从事木材经营（加工）的单位和个人，", .obligation, none, "市、县级林业主管部门", "申请", "办理木材经营（加工）许可证"⟩
theorem rule_ccb04b3dc651_26 (e : Evidence) (c : Claim) :
    review check_ccb04b3dc651_26 e c = .matched ↔ matchesRule check_ccb04b3dc651_26 e c :=
  matches_iff check_ccb04b3dc651_26 e c
example : tests check_ccb04b3dc651_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十三条（节选）　民办学校教职工与民办学校发生争议时，可以向有管辖权的争议仲裁机构申请仲裁，
可选程序对象核对
-/
def check_a3f4c0a03ef0_23 : Rule := ⟨"民办学校教职工与民办学校发生争议时，", .permission, none, "有管辖权的争议仲裁机构", "申请", "仲裁"⟩
theorem rule_a3f4c0a03ef0_23 (e : Evidence) (c : Claim) :
    review check_a3f4c0a03ef0_23 e c = .matched ↔ matchesRule check_a3f4c0a03ef0_23 e c :=
  matches_iff check_a3f4c0a03ef0_23 e c
example : tests check_a3f4c0a03ef0_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第三十二条（节选）　任何单位和个人有权向负责电梯安全监督管理的部门和有关部门投诉举报涉及电梯安全的违法行为和安全问题，
权利行使对象核对
-/
def check_757531087719_32 : Rule := ⟨"任何单位和个人", .right, none, "负责电梯安全监督管理的部门和有关部门", "投诉", "举报涉及电梯安全的违法行为和安全问题"⟩
theorem rule_757531087719_32 (e : Evidence) (c : Claim) :
    review check_757531087719_32 e c = .matched ↔ matchesRule check_757531087719_32 e c :=
  matches_iff check_757531087719_32 e c
example : tests check_757531087719_32 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
