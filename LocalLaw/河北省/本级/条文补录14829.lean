import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第十六条（节选）　常务委员会组成人员在外事活动中，应当模范遵守外事纪律，维护国家的尊严和利益。
适用语境与履行义务
-/
def check_2301ab315eea_16 : Rule :=
  ⟨"常务委员会组成人员在外事活动中", "常务委员会组成人员在外事活动中", "", "模范遵守外事纪律，维护国家的尊严和利益", .duty⟩
theorem rule_2301ab315eea_16 (e : Evidence) :
    review check_2301ab315eea_16 e = outcome check_2301ab315eea_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2301ab315eea_16.context = .yes ∧ e.party check_2301ab315eea_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2301ab315eea_16.action = .yes ∧ qualification check_2301ab315eea_16 e = .yes :=
  review_iff check_2301ab315eea_16 e
example : tests check_2301ab315eea_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第四十八条（节选）　体育主管部门主办的体育赛事活动应当购买相关的公众责任保险。
适用语境与履行义务
-/
def check_0ddd2fef7141_48 : Rule :=
  ⟨"体育主管部门主办的体育赛事活动", "体育主管部门主办的体育赛事活动", "", "购买相关的公众责任保险", .duty⟩
theorem rule_0ddd2fef7141_48 (e : Evidence) :
    review check_0ddd2fef7141_48 e = outcome check_0ddd2fef7141_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ddd2fef7141_48.context = .yes ∧ e.party check_0ddd2fef7141_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ddd2fef7141_48.action = .yes ∧ qualification check_0ddd2fef7141_48 e = .yes :=
  review_iff check_0ddd2fef7141_48 e
example : tests check_0ddd2fef7141_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十条（节选）　省人民政府有关行政部门和招标代理机构设立的专家库，其专家人数不得少于三百人。
适用语境与禁止行为
-/
def check_8362e02d1fea_30 : Rule :=
  ⟨"省人民政府有关行政部门和招标代理机构设立的专家库", "其专家人数", "", "少于三百人", .ban⟩
theorem rule_8362e02d1fea_30 (e : Evidence) :
    review check_8362e02d1fea_30 e = outcome check_8362e02d1fea_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8362e02d1fea_30.context = .yes ∧ e.party check_8362e02d1fea_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8362e02d1fea_30.action = .yes ∧ qualification check_8362e02d1fea_30 e = .yes :=
  review_iff check_8362e02d1fea_30 e
example : tests check_8362e02d1fea_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第八条（节选）　生产经营清真食品的单位和个人，必须向所在地县级以上人民政府民族事务行政主管部门申请办理清真食品准营证和清真标识牌。
适用语境与履行义务
-/
def check_68f1d18be020_8 : Rule :=
  ⟨"生产经营清真食品的单位和个人", "生产经营清真食品的单位和个人", "", "向所在地县级以上人民政府民族事务行政主管部门申请办理清真食品准营证和清真标识牌", .duty⟩
theorem rule_68f1d18be020_8 (e : Evidence) :
    review check_68f1d18be020_8 e = outcome check_68f1d18be020_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_68f1d18be020_8.context = .yes ∧ e.party check_68f1d18be020_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68f1d18be020_8.action = .yes ∧ qualification check_68f1d18be020_8 e = .yes :=
  review_iff check_68f1d18be020_8 e
example : tests check_68f1d18be020_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第五十六条（节选）　在跨行政区域的河道边界上下游规定的范围内和左右岸进行引水、蓄水、排水等工程建设的，未经有关各方达成协议和共同上一级人民政府水行政主管部门批准，不得擅自改变河道水流的自然径流现状。
限定方式与禁止行为
-/
def check_907bf1a50a3d_56 : Rule :=
  ⟨"在跨行政区域的河道边界上下游规定的范围内和左右岸进行引水、蓄水、排水等工程建设的，未经有关各方达成协议和共同上一级人民政府水行政主管部门批准", "在跨行政区域的河道边界上下游规定的范围内和左右岸进行引水、蓄水、排水等工程建设的，未经有关各方达成协议和共同上一级人民政府水行政主管部门批准", "擅自", "改变河道水流的自然径流现状", .ban⟩
theorem rule_907bf1a50a3d_56 (e : Evidence) :
    review check_907bf1a50a3d_56 e = outcome check_907bf1a50a3d_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_907bf1a50a3d_56.context = .yes ∧ e.party check_907bf1a50a3d_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_907bf1a50a3d_56.action = .yes ∧ qualification check_907bf1a50a3d_56 e = .yes :=
  review_iff check_907bf1a50a3d_56 e
example : tests check_907bf1a50a3d_56 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
