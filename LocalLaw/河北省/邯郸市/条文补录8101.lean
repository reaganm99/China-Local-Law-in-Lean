import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十条（节选）　环境保护行政部门应当对学校周边的污染源进行监督检查，
对字限定与同案行为核对
-/
def check_a968ed3179a0_30 : Rule :=
  ⟨"环境保护行政部门", false, .regarding, "学校周边的污染源", "进行", "监督检查"⟩
theorem rule_a968ed3179a0_30 (e : Evidence) :
    review check_a968ed3179a0_30 e = .matched ↔ confirmed check_a968ed3179a0_30 e :=
  matched_iff check_a968ed3179a0_30 e
example : tests check_a968ed3179a0_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十九条（节选）　依附于城市道路的各类管线、杆线、井室及其附属设施，其产权单位应当在设施的显著位置设置标识、标明管理单位，
在字限定与同案行为核对
-/
def check_5357dddde63f_19 : Rule :=
  ⟨"依附于城市道路的各类管线、杆线、井室及其附属设施，其产权单位", false, .setting, "设施的显著位置", "设置", "标识、标明管理单位"⟩
theorem rule_5357dddde63f_19 (e : Evidence) :
    review check_5357dddde63f_19 e = .matched ↔ confirmed check_5357dddde63f_19 e :=
  matched_iff check_5357dddde63f_19 e
example : tests check_5357dddde63f_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三十四条（节选）　临时占用城市桥下空间的单位和个人，应当与市政设施管理单位签订桥涵设施保护协议，
与字限定与同案行为核对
-/
def check_5357dddde63f_34 : Rule :=
  ⟨"临时占用城市桥下空间的单位和个人，", false, .withParty, "市政设施管理单位", "签订", "桥涵设施保护协议"⟩
theorem rule_5357dddde63f_34 (e : Evidence) :
    review check_5357dddde63f_34 e = .matched ↔ confirmed check_5357dddde63f_34 e :=
  matched_iff check_5357dddde63f_34 e
example : tests check_5357dddde63f_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十七条（节选）　市和沿河县（区）人民政府水行政主管部门，依据管理权限在汛前应当对滏阳河的各类防洪设施进行检查，
对字限定与同案行为核对
-/
def check_f146e5a771be_27 : Rule :=
  ⟨"市和沿河县（区）人民政府水行政主管部门，依据管理权限在汛前", false, .regarding, "滏阳河的各类防洪设施", "进行", "检查"⟩
theorem rule_f146e5a771be_27 (e : Evidence) :
    review check_f146e5a771be_27 e = .matched ↔ confirmed check_f146e5a771be_27 e :=
  matched_iff check_f146e5a771be_27 e
example : tests check_f146e5a771be_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
