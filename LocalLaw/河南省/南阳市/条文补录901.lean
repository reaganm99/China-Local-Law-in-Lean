import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第二十四条（节选）　住宅区周边道路具备公休日、法定节假日、夜间等时段性停车条件的，公安机关可以设置限时段允许停放的免费道路停车泊位。
条件许可行为
-/
def check_076b07001083_24 : Rule := ⟨.may, some "住宅区周边道路具备公休日、法定节假日、夜间等时段性停车条件的", some "公安机关", "设置限时段允许停放的免费道路停车泊位"⟩
theorem rule_076b07001083_24 (x : Request) :
    basis check_076b07001083_24 x = .allowed ↔ established check_076b07001083_24 x :=
  basis_iff check_076b07001083_24 x
example : tests check_076b07001083_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第七条（节选）　市、县（市、区）人民政府及其城市管理综合执法部门可以根据实际工作需要配置城市管理综合执法协管人员。
主体许可行为
-/
def check_510eb21a9bfa_7 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其城市管理综合执法部门", "根据实际工作需要配置城市管理综合执法协管人员"⟩
theorem rule_510eb21a9bfa_7 (x : Request) :
    basis check_510eb21a9bfa_7 x = .allowed ↔ established check_510eb21a9bfa_7 x :=
  basis_iff check_510eb21a9bfa_7 x
example : tests check_510eb21a9bfa_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第九条（节选）　任何单位和个人有权对违反城市管理规定的行为进行举报、投诉。
主体权利行使
-/
def check_510eb21a9bfa_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违反城市管理规定的行为进行举报、投诉"⟩
theorem rule_510eb21a9bfa_9 (x : Request) :
    basis check_510eb21a9bfa_9 x = .entitled ↔ established check_510eb21a9bfa_9 x :=
  basis_iff check_510eb21a9bfa_9 x
example : tests check_510eb21a9bfa_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十条（节选）　城市管理综合执法部门可以实施与上述范围内法律法规规定的行政处罚有关的行政强制措施；
主体许可行为
-/
def check_510eb21a9bfa_10 : Rule := ⟨.may, none, some "城市管理综合执法部门", "实施与上述范围内法律法规规定的行政处罚有关的行政强制措施"⟩
theorem rule_510eb21a9bfa_10 (x : Request) :
    basis check_510eb21a9bfa_10 x = .allowed ↔ established check_510eb21a9bfa_10 x :=
  basis_iff check_510eb21a9bfa_10 x
example : tests check_510eb21a9bfa_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十四条（节选）　国有不可移动文物的保护管理责任人不履行或者不能履行修缮、保养和安全管理职责的，市、县（市、区）人民政府可以依法变更保护管理责任人。
条件许可行为
-/
def check_c1b4f83ac9bc_14 : Rule := ⟨.may, some "国有不可移动文物的保护管理责任人不履行或者不能履行修缮、保养和安全管理职责的", some "市、县（市、区）人民政府", "依法变更保护管理责任人"⟩
theorem rule_c1b4f83ac9bc_14 (x : Request) :
    basis check_c1b4f83ac9bc_14 x = .allowed ↔ established check_c1b4f83ac9bc_14 x :=
  basis_iff check_c1b4f83ac9bc_14 x
example : tests check_c1b4f83ac9bc_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第二十五条（节选）　市、县（市、区）人民政府可以对开展社会教育服务活动较好的单位和个人给予扶持和奖励。
主体许可行为
-/
def check_c1b4f83ac9bc_25 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对开展社会教育服务活动较好的单位和个人给予扶持和奖励"⟩
theorem rule_c1b4f83ac9bc_25 (x : Request) :
    basis check_c1b4f83ac9bc_25 x = .allowed ↔ established check_c1b4f83ac9bc_25 x :=
  basis_iff check_c1b4f83ac9bc_25 x
example : tests check_c1b4f83ac9bc_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十六条（节选）　任何单位和个人有权对损害生态文明建设的行为依法投诉、举报。
主体权利行使
-/
def check_1626f539fee1_56 : Rule := ⟨.right, none, some "任何单位和个人", "对损害生态文明建设的行为依法投诉、举报"⟩
theorem rule_1626f539fee1_56 (x : Request) :
    basis check_1626f539fee1_56 x = .entitled ↔ established check_1626f539fee1_56 x :=
  basis_iff check_1626f539fee1_56 x
example : tests check_1626f539fee1_56 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
