import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十一条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_b2cfa1cf6481_41 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_b2cfa1cf6481_41 (e : Evidence) :
    review check_b2cfa1cf6481_41 e = .matched ↔ confirmed check_b2cfa1cf6481_41 e :=
  matched_iff check_b2cfa1cf6481_41 e
example : tests check_b2cfa1cf6481_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三十条（节选）　为了更好地管理和保护公园广场，游人可以对公园广场建设、管理、服务提出意见、建议，
对字限定与同案行为核对
-/
def check_2908e4d3bf54_30 : Rule :=
  ⟨"为了更好地管理和保护公园广场，游人", true, .regarding, "公园广场建设、管理、服务", "提出", "意见、建议"⟩
theorem rule_2908e4d3bf54_30 (e : Evidence) :
    review check_2908e4d3bf54_30 e = .matched ↔ confirmed check_2908e4d3bf54_30 e :=
  matched_iff check_2908e4d3bf54_30 e
example : tests check_2908e4d3bf54_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十九条（节选）　城乡规划主管部门应当对建设工程设计方案进行审查，
对字限定与同案行为核对
-/
def check_f83da281729f_39 : Rule :=
  ⟨"城乡规划主管部门", false, .regarding, "建设工程设计方案", "进行", "审查"⟩
theorem rule_f83da281729f_39 (e : Evidence) :
    review check_f83da281729f_39 e = .matched ↔ confirmed check_f83da281729f_39 e :=
  matched_iff check_f83da281729f_39 e
example : tests check_f83da281729f_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十三条（节选）　城市公厕行政主管部门应当对公厕的卫生、设施、设备、安全等情况进行监督检查，
对字限定与同案行为核对
-/
def check_1f9db7944e8a_23 : Rule :=
  ⟨"城市公厕行政主管部门", false, .regarding, "公厕的卫生、设施、设备、安全等情况", "进行", "监督检查"⟩
theorem rule_1f9db7944e8a_23 (e : Evidence) :
    review check_1f9db7944e8a_23 e = .matched ↔ confirmed check_1f9db7944e8a_23 e :=
  matched_iff check_1f9db7944e8a_23 e
example : tests check_1f9db7944e8a_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
