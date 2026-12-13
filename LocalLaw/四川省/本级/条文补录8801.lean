import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十一条（节选）　代表出席本级人民代表大会会议和在闭会期间参加视察、调研活动、执法检查、履职学习、代表小组活动、列席会议以及参加其他履职活动，代表所在单位应当给予时间保障，并按正常出勤对待，
明示并列义务同案核对
-/
def check_2b47bed82cb9_41 : Rule :=
  ⟨"代表出席本级人民代表大会会议和在闭会期间参加视察、调研活动、执法检查、履职学习、代表小组活动、列席会议以及参加其他履职活动，代表所在单位应当", "给予时间保障", "按正常出勤对待"⟩
theorem rule_2b47bed82cb9_41 (e : Evidence) :
    review check_2b47bed82cb9_41 e = .both ↔ e.scope = .yes ∧ e.record check_2b47bed82cb9_41.first = .yes ∧
    e.record check_2b47bed82cb9_41.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2b47bed82cb9_41 e
example : tests check_2b47bed82cb9_41 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十六条（节选）　主席团或者候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_9e9f764b8b56_46 : Rule :=
  ⟨"主席团或者候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_9e9f764b8b56_46 (e : Evidence) :
    review check_9e9f764b8b56_46 e = .both ↔ e.scope = .yes ∧ e.record check_9e9f764b8b56_46.first = .yes ∧
    e.record check_9e9f764b8b56_46.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_9e9f764b8b56_46 e
example : tests check_9e9f764b8b56_46 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十六条（节选）　大熊猫国家公园内符合国土空间规划和大熊猫国家公园规划的新建项目，应当依法经过批准并采取必要措施消减对自然资源、人文资源和生态系统的不利影响。
明示并列义务同案核对
-/
def check_a918762fe453_26 : Rule :=
  ⟨"大熊猫国家公园内符合国土空间规划和大熊猫国家公园规划的新建项目，应当", "依法经过批准", "采取必要措施消减对自然资源、人文资源和生态系统的不利影响"⟩
theorem rule_a918762fe453_26 (e : Evidence) :
    review check_a918762fe453_26 e = .both ↔ e.scope = .yes ∧ e.record check_a918762fe453_26.first = .yes ∧
    e.record check_a918762fe453_26.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a918762fe453_26 e
example : tests check_a918762fe453_26 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十九条（节选）　邮政企业向用户提供邮政普遍服务，应当不低于国家规定的邮政普遍服务标准，并在其营业场所显著位置设置明显的、符合国家规定的邮政标识、本地邮政编码，
明示并列义务同案核对
-/
def check_128215ca4c03_19 : Rule :=
  ⟨"邮政企业向用户提供邮政普遍服务，应当", "不低于国家规定的邮政普遍服务标准", "在其营业场所显著位置设置明显的、符合国家规定的邮政标识、本地邮政编码"⟩
theorem rule_128215ca4c03_19 (e : Evidence) :
    review check_128215ca4c03_19 e = .both ↔ e.scope = .yes ∧ e.record check_128215ca4c03_19.first = .yes ∧
    e.record check_128215ca4c03_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_128215ca4c03_19 e
example : tests check_128215ca4c03_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四十一条（节选）　因一方过错不履行或者不完全履行集体合同的，过错方应当继续履行集体合同并承担相应的违约责任。
明示并列义务同案核对
-/
def check_88b13df21348_41 : Rule :=
  ⟨"因一方过错不履行或者不完全履行集体合同的，过错方应当", "继续履行集体合同", "承担相应的违约责任"⟩
theorem rule_88b13df21348_41 (e : Evidence) :
    review check_88b13df21348_41 e = .both ↔ e.scope = .yes ∧ e.record check_88b13df21348_41.first = .yes ∧
    e.record check_88b13df21348_41.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_88b13df21348_41 e
example : tests check_88b13df21348_41 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
