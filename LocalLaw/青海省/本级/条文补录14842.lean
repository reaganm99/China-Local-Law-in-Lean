import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十八条（节选）　换届后，省人民政府秘书长、厅长、委员会主任等省政府组成人员应当在两个月内提请省人大常委会任命。
适用语境与履行义务
-/
def check_68dd06430c95_28 : Rule :=
  ⟨"换届后", "省人民政府秘书长、厅长、委员会主任等省政府组成人员", "", "在两个月内提请省人大常委会任命", .duty⟩
theorem rule_68dd06430c95_28 (e : Evidence) :
    review check_68dd06430c95_28 e = outcome check_68dd06430c95_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dd06430c95_28.context = .yes ∧ e.party check_68dd06430c95_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dd06430c95_28.action = .yes ∧ qualification check_68dd06430c95_28 e = .yes :=
  review_iff check_68dd06430c95_28 e
example : tests check_68dd06430c95_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十九条（节选）　提请机关提交任免案应当规范，并附任免审批表、任职考察材料。
适用语境与履行义务
-/
def check_68dd06430c95_29 : Rule :=
  ⟨"提请机关提交任免案", "提请机关提交任免案", "", "规范，并附任免审批表、任职考察材料", .duty⟩
theorem rule_68dd06430c95_29 (e : Evidence) :
    review check_68dd06430c95_29 e = outcome check_68dd06430c95_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dd06430c95_29.context = .yes ∧ e.party check_68dd06430c95_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dd06430c95_29.action = .yes ∧ qualification check_68dd06430c95_29 e = .yes :=
  review_iff check_68dd06430c95_29 e
example : tests check_68dd06430c95_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第二十六条（节选）　司法鉴定人不得同时在两个以上司法鉴定机构从事司法鉴定业务。
适用语境与禁止行为
-/
def check_10e746c3e530_26 : Rule :=
  ⟨"司法鉴定人", "司法鉴定人", "", "同时在两个以上司法鉴定机构从事司法鉴定业务", .ban⟩
theorem rule_10e746c3e530_26 (e : Evidence) :
    review check_10e746c3e530_26 e = outcome check_10e746c3e530_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_10e746c3e530_26.context = .yes ∧ e.party check_10e746c3e530_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10e746c3e530_26.action = .yes ∧ qualification check_10e746c3e530_26 e = .yes :=
  review_iff check_10e746c3e530_26 e
example : tests check_10e746c3e530_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十二条（节选）　对初次鉴定有争议的重大疑难鉴定事项，或者经两次以上鉴定后仍有争议的鉴定事项，办案机关可以委托司法鉴定协会组织有关专家进行论证，提供咨询意见。
适用语境与选择办理
-/
def check_10e746c3e530_42 : Rule :=
  ⟨"对初次鉴定有争议的重大疑难鉴定事项，或者经两次以上鉴定后仍有争议的鉴定事项", "办案机关", "", "委托司法鉴定协会组织有关专家进行论证，提供咨询意见", .choice⟩
theorem rule_10e746c3e530_42 (e : Evidence) :
    review check_10e746c3e530_42 e = outcome check_10e746c3e530_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_10e746c3e530_42.context = .yes ∧ e.party check_10e746c3e530_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10e746c3e530_42.action = .yes ∧ qualification check_10e746c3e530_42 e = .yes :=
  review_iff check_10e746c3e530_42 e
example : tests check_10e746c3e530_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第二条（节选）　本省实施国家九年义务教育制度，凡适龄儿童、少年必须接受义务教育。
适用语境与履行义务
-/
def check_824ff4829c3a_2 : Rule :=
  ⟨"本省实施国家九年义务教育制度", "凡适龄儿童、少年", "", "接受义务教育", .duty⟩
theorem rule_824ff4829c3a_2 (e : Evidence) :
    review check_824ff4829c3a_2 e = outcome check_824ff4829c3a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_2.context = .yes ∧ e.party check_824ff4829c3a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_2.action = .yes ∧ qualification check_824ff4829c3a_2 e = .yes :=
  review_iff check_824ff4829c3a_2 e
example : tests check_824ff4829c3a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第九条（节选）　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适用语境与履行义务
-/
def check_824ff4829c3a_9 : Rule :=
  ⟨"凡年满六周岁的儿童", "其父母或者其他法定监护人", "", "送其入学接受并完成义务教育", .duty⟩
theorem rule_824ff4829c3a_9 (e : Evidence) :
    review check_824ff4829c3a_9 e = outcome check_824ff4829c3a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_9.context = .yes ∧ e.party check_824ff4829c3a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_9.action = .yes ∧ qualification check_824ff4829c3a_9 e = .yes :=
  review_iff check_824ff4829c3a_9 e
example : tests check_824ff4829c3a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十四条（节选）　学生应当履行接受义务教育的义务，遵守学校管理制度，尊敬教师，爱护学校设施。
适用语境与履行义务
-/
def check_824ff4829c3a_14 : Rule :=
  ⟨"学生", "学生", "", "履行接受义务教育的义务，遵守学校管理制度，尊敬教师，爱护学校设施", .duty⟩
theorem rule_824ff4829c3a_14 (e : Evidence) :
    review check_824ff4829c3a_14 e = outcome check_824ff4829c3a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_14.context = .yes ∧ e.party check_824ff4829c3a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_14.action = .yes ∧ qualification check_824ff4829c3a_14 e = .yes :=
  review_iff check_824ff4829c3a_14 e
example : tests check_824ff4829c3a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十一条（节选）　教师应当忠诚于人民的教育事业，教书育人，为人师表，关爱学生，努力提高思想、文化和业务水平。
适用语境与履行义务
-/
def check_824ff4829c3a_31 : Rule :=
  ⟨"教师", "教师", "", "忠诚于人民的教育事业，教书育人，为人师表，关爱学生，努力提高思想、文化和业务水平", .duty⟩
theorem rule_824ff4829c3a_31 (e : Evidence) :
    review check_824ff4829c3a_31 e = outcome check_824ff4829c3a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_31.context = .yes ∧ e.party check_824ff4829c3a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_31.action = .yes ∧ qualification check_824ff4829c3a_31 e = .yes :=
  review_iff check_824ff4829c3a_31 e
example : tests check_824ff4829c3a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十三条（节选）　招聘教师应当采取公开考试、平等竞争、择优聘用的办法。
适用语境与履行义务
-/
def check_824ff4829c3a_33 : Rule :=
  ⟨"招聘教师", "招聘教师", "", "采取公开考试、平等竞争、择优聘用的办法", .duty⟩
theorem rule_824ff4829c3a_33 (e : Evidence) :
    review check_824ff4829c3a_33 e = outcome check_824ff4829c3a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_33.context = .yes ∧ e.party check_824ff4829c3a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_33.action = .yes ∧ qualification check_824ff4829c3a_33 e = .yes :=
  review_iff check_824ff4829c3a_33 e
example : tests check_824ff4829c3a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第四十八条（节选）　义务教育经费资金投向应当向农村牧区学校和城镇薄弱学校倾斜。
适用语境与履行义务
-/
def check_824ff4829c3a_48 : Rule :=
  ⟨"义务教育经费资金投向", "义务教育经费资金投向", "", "向农村牧区学校和城镇薄弱学校倾斜", .duty⟩
theorem rule_824ff4829c3a_48 (e : Evidence) :
    review check_824ff4829c3a_48 e = outcome check_824ff4829c3a_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_48.context = .yes ∧ e.party check_824ff4829c3a_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_48.action = .yes ∧ qualification check_824ff4829c3a_48 e = .yes :=
  review_iff check_824ff4829c3a_48 e
example : tests check_824ff4829c3a_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十一条（节选）　承包经营草原，发包方应当与承包方签订书面承包经营合同。
适用语境与履行义务
-/
def check_d4ff5d87c899_11 : Rule :=
  ⟨"承包经营草原", "发包方", "", "与承包方签订书面承包经营合同", .duty⟩
theorem rule_d4ff5d87c899_11 (e : Evidence) :
    review check_d4ff5d87c899_11 e = outcome check_d4ff5d87c899_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_11.context = .yes ∧ e.party check_d4ff5d87c899_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_11.action = .yes ∧ qualification check_d4ff5d87c899_11 e = .yes :=
  review_iff check_d4ff5d87c899_11 e
example : tests check_d4ff5d87c899_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十三条（节选）　在草原承包经营期内，不得对承包经营者使用的草原进行调整。
适用语境与禁止行为
-/
def check_d4ff5d87c899_13 : Rule :=
  ⟨"在草原承包经营期内", "在草原承包经营期内", "", "对承包经营者使用的草原进行调整", .ban⟩
theorem rule_d4ff5d87c899_13 (e : Evidence) :
    review check_d4ff5d87c899_13 e = outcome check_d4ff5d87c899_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_13.context = .yes ∧ e.party check_d4ff5d87c899_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_13.action = .yes ∧ qualification check_d4ff5d87c899_13 e = .yes :=
  review_iff check_d4ff5d87c899_13 e
example : tests check_d4ff5d87c899_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十四条（节选）　草原承包经营者自愿交回或者发包方依法收回的草原，发包方应当重新发包。
适用语境与履行义务
-/
def check_d4ff5d87c899_14 : Rule :=
  ⟨"草原承包经营者自愿交回或者发包方依法收回的草原", "发包方", "", "重新发包", .duty⟩
theorem rule_d4ff5d87c899_14 (e : Evidence) :
    review check_d4ff5d87c899_14 e = outcome check_d4ff5d87c899_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_14.context = .yes ∧ e.party check_d4ff5d87c899_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_14.action = .yes ∧ qualification check_d4ff5d87c899_14 e = .yes :=
  review_iff check_d4ff5d87c899_14 e
example : tests check_d4ff5d87c899_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十条（节选）　县级以上人民政府林业草原主管部门核定草原载畜量时，应当听取草原承包经营者或者草原使用者的意见，组织专家进行论证，确保草原载畜量核定的科学性和合理性。
适用语境与履行义务
-/
def check_d4ff5d87c899_30 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门核定草原载畜量时", "县级以上人民政府林业草原主管部门核定草原载畜量时", "", "听取草原承包经营者或者草原使用者的意见，组织专家进行论证，确保草原载畜量核定的科学性和合理性", .duty⟩
theorem rule_d4ff5d87c899_30 (e : Evidence) :
    review check_d4ff5d87c899_30 e = outcome check_d4ff5d87c899_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_30.context = .yes ∧ e.party check_d4ff5d87c899_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_30.action = .yes ∧ qualification check_d4ff5d87c899_30 e = .yes :=
  review_iff check_d4ff5d87c899_30 e
example : tests check_d4ff5d87c899_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十四条（节选）　草原承包经营者或者草原使用者应当实行划区轮牧，合理配置畜群，均衡利用草原。
适用语境与履行义务
-/
def check_d4ff5d87c899_34 : Rule :=
  ⟨"草原承包经营者或者草原使用者", "草原承包经营者或者草原使用者", "", "实行划区轮牧，合理配置畜群，均衡利用草原", .duty⟩
theorem rule_d4ff5d87c899_34 (e : Evidence) :
    review check_d4ff5d87c899_34 e = outcome check_d4ff5d87c899_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_34.context = .yes ∧ e.party check_d4ff5d87c899_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_34.action = .yes ∧ qualification check_d4ff5d87c899_34 e = .yes :=
  review_iff check_d4ff5d87c899_34 e
example : tests check_d4ff5d87c899_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十五条（节选）　草原承包经营者或者草原使用者应当改进畜牧业生产经营方式，增强天然草原的可持续生产能力。
适用语境与履行义务
-/
def check_d4ff5d87c899_35 : Rule :=
  ⟨"草原承包经营者或者草原使用者", "草原承包经营者或者草原使用者", "", "改进畜牧业生产经营方式，增强天然草原的可持续生产能力", .duty⟩
theorem rule_d4ff5d87c899_35 (e : Evidence) :
    review check_d4ff5d87c899_35 e = outcome check_d4ff5d87c899_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_35.context = .yes ∧ e.party check_d4ff5d87c899_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_35.action = .yes ∧ qualification check_d4ff5d87c899_35 e = .yes :=
  review_iff check_d4ff5d87c899_35 e
example : tests check_d4ff5d87c899_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十四条（节选）　草原承包经营者或者草原使用者应当加强疏林草地和灌丛草地的植被保护，遵守有关森林资源保护的规定，适时合理利用草地。
适用语境与履行义务
-/
def check_d4ff5d87c899_44 : Rule :=
  ⟨"草原承包经营者或者草原使用者", "草原承包经营者或者草原使用者", "", "加强疏林草地和灌丛草地的植被保护，遵守有关森林资源保护的规定，适时合理利用草地", .duty⟩
theorem rule_d4ff5d87c899_44 (e : Evidence) :
    review check_d4ff5d87c899_44 e = outcome check_d4ff5d87c899_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_44.context = .yes ∧ e.party check_d4ff5d87c899_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_44.action = .yes ∧ qualification check_d4ff5d87c899_44 e = .yes :=
  review_iff check_d4ff5d87c899_44 e
example : tests check_d4ff5d87c899_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十条（节选）　在草原上采集国家二级保护和省重点保护野生植物的，应当按照采集证规定的区域和时间进行，做到随挖随填，保留植物母株，保护草原植被，并向草原承包经营者支付草原补偿费，向草原监督管理机构交纳草原植被恢复费。
适用语境与履行义务
-/
def check_d4ff5d87c899_50 : Rule :=
  ⟨"在草原上采集国家二级保护和省重点保护野生植物的", "在草原上采集国家二级保护和省重点保护野生植物的", "", "按照采集证规定的区域和时间进行，做到随挖随填，保留植物母株，保护草原植被，并向草原承包经营者支付草原补偿费，向草原监督管理机构交纳草原植被恢复费", .duty⟩
theorem rule_d4ff5d87c899_50 (e : Evidence) :
    review check_d4ff5d87c899_50 e = outcome check_d4ff5d87c899_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_50.context = .yes ∧ e.party check_d4ff5d87c899_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_50.action = .yes ∧ qualification check_d4ff5d87c899_50 e = .yes :=
  review_iff check_d4ff5d87c899_50 e
example : tests check_d4ff5d87c899_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十九条（节选）　草原行政执法人员在履行监督检查职责时，应当佩带明显标志，并出示行政执法证件。
适用语境与履行义务
-/
def check_d4ff5d87c899_59 : Rule :=
  ⟨"草原行政执法人员在履行监督检查职责时", "草原行政执法人员在履行监督检查职责时", "", "佩带明显标志，并出示行政执法证件", .duty⟩
theorem rule_d4ff5d87c899_59 (e : Evidence) :
    review check_d4ff5d87c899_59 e = outcome check_d4ff5d87c899_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ff5d87c899_59.context = .yes ∧ e.party check_d4ff5d87c899_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ff5d87c899_59.action = .yes ∧ qualification check_d4ff5d87c899_59 e = .yes :=
  review_iff check_d4ff5d87c899_59 e
example : tests check_d4ff5d87c899_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二条（节选）　在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理，应当遵守本条例。
适用语境与履行义务
-/
def check_2b44766a6920_2 : Rule :=
  ⟨"在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理", "在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理", "", "遵守本条例", .duty⟩
theorem rule_2b44766a6920_2 (e : Evidence) :
    review check_2b44766a6920_2 e = outcome check_2b44766a6920_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_2.context = .yes ∧ e.party check_2b44766a6920_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_2.action = .yes ∧ qualification check_2b44766a6920_2 e = .yes :=
  review_iff check_2b44766a6920_2 e
example : tests check_2b44766a6920_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五条（节选）　从事道路运输及道路运输相关业务，应当依法经营，诚实守信，公平竞争，为服务对象提供安全、便捷、优质的服务。
适用语境与履行义务
-/
def check_2b44766a6920_5 : Rule :=
  ⟨"从事道路运输及道路运输相关业务", "从事道路运输及道路运输相关业务", "", "依法经营，诚实守信，公平竞争，为服务对象提供安全、便捷、优质的服务", .duty⟩
theorem rule_2b44766a6920_5 (e : Evidence) :
    review check_2b44766a6920_5 e = outcome check_2b44766a6920_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_5.context = .yes ∧ e.party check_2b44766a6920_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_5.action = .yes ∧ qualification check_2b44766a6920_5 e = .yes :=
  review_iff check_2b44766a6920_5 e
example : tests check_2b44766a6920_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十五条（节选）　在货运站（场）从事运输代理经营的，应当将所受理的业务，委托具有经营资格的货运经营者承运，并签订货物运输合同。
适用语境与履行义务
-/
def check_2b44766a6920_45 : Rule :=
  ⟨"在货运站（场）从事运输代理经营的", "在货运站（场）从事运输代理经营的", "", "将所受理的业务，委托具有经营资格的货运经营者承运，并签订货物运输合同", .duty⟩
theorem rule_2b44766a6920_45 (e : Evidence) :
    review check_2b44766a6920_45 e = outcome check_2b44766a6920_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_45.context = .yes ∧ e.party check_2b44766a6920_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_45.action = .yes ∧ qualification check_2b44766a6920_45 e = .yes :=
  review_iff check_2b44766a6920_45 e
example : tests check_2b44766a6920_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十六条（节选）　经营性停车场的设置和建设应当符合城市规划和国家规定的建设标准。
适用语境与履行义务
-/
def check_2b44766a6920_46 : Rule :=
  ⟨"经营性停车场的设置和建设", "经营性停车场的设置和建设", "", "符合城市规划和国家规定的建设标准", .duty⟩
theorem rule_2b44766a6920_46 (e : Evidence) :
    review check_2b44766a6920_46 e = outcome check_2b44766a6920_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_46.context = .yes ∧ e.party check_2b44766a6920_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_46.action = .yes ∧ qualification check_2b44766a6920_46 e = .yes :=
  review_iff check_2b44766a6920_46 e
example : tests check_2b44766a6920_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十二条（节选）　运管机构工作人员依法执行监督检查时，应当佩戴执法标志，出示执法证件，文明执法。
适用语境与履行义务
-/
def check_2b44766a6920_52 : Rule :=
  ⟨"运管机构工作人员依法执行监督检查时", "运管机构工作人员依法执行监督检查时", "", "佩戴执法标志，出示执法证件，文明执法", .duty⟩
theorem rule_2b44766a6920_52 (e : Evidence) :
    review check_2b44766a6920_52 e = outcome check_2b44766a6920_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_52.context = .yes ∧ e.party check_2b44766a6920_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_52.action = .yes ∧ qualification check_2b44766a6920_52 e = .yes :=
  review_iff check_2b44766a6920_52 e
example : tests check_2b44766a6920_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十四条（节选）　被检查人和公众有权查阅监督检查日志。
适用语境与行使权利
-/
def check_2b44766a6920_54 : Rule :=
  ⟨"被检查人和公众", "被检查人和公众", "", "查阅监督检查日志", .right⟩
theorem rule_2b44766a6920_54 (e : Evidence) :
    review check_2b44766a6920_54 e = outcome check_2b44766a6920_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_54.context = .yes ∧ e.party check_2b44766a6920_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_54.action = .yes ∧ qualification check_2b44766a6920_54 e = .yes :=
  review_iff check_2b44766a6920_54 e
example : tests check_2b44766a6920_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十条（节选）　运管机构工作人员实施车辆暂扣应当按照《中华人民共和国行政强制法》有关行政强制措施实施程序的规定进行。
适用语境与履行义务
-/
def check_2b44766a6920_60 : Rule :=
  ⟨"运管机构工作人员实施车辆暂扣", "运管机构工作人员实施车辆暂扣", "", "按照《中华人民共和国行政强制法》有关行政强制措施实施程序的规定进行", .duty⟩
theorem rule_2b44766a6920_60 (e : Evidence) :
    review check_2b44766a6920_60 e = outcome check_2b44766a6920_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_60.context = .yes ∧ e.party check_2b44766a6920_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_60.action = .yes ∧ qualification check_2b44766a6920_60 e = .yes :=
  review_iff check_2b44766a6920_60 e
example : tests check_2b44766a6920_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
