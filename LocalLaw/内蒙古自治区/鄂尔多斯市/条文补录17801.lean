import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十七条（节选）　道路临时停车泊位的设置，应当保障行人、非机动车的通行和安全，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_445459cded0a_17 : Rule :=
  ⟨"道路临时停车泊位的设置，", "本分句依上下文确定的适用主体", "", "保障行人、非机动车的通行和安全", .duty⟩
theorem rule_445459cded0a_17 (e : Evidence) :
    review check_445459cded0a_17 e = outcome check_445459cded0a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_445459cded0a_17.context = .yes ∧ e.party check_445459cded0a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_445459cded0a_17.action = .yes ∧ qualification check_445459cded0a_17 e = .yes :=
  review_iff check_445459cded0a_17 e
example : tests check_445459cded0a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十五条（节选）　住宅物业由业主自行管理的，业主大会、业主委员会应当参照前款规定履行消防安全职责；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_15495d608bd7_15 : Rule :=
  ⟨"住宅物业由业主自行管理的", "业主大会、业主委员会", "", "参照前款规定履行消防安全职责", .duty⟩
theorem rule_15495d608bd7_15 (e : Evidence) :
    review check_15495d608bd7_15 e = outcome check_15495d608bd7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_15495d608bd7_15.context = .yes ∧ e.party check_15495d608bd7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15495d608bd7_15.action = .yes ∧ qualification check_15495d608bd7_15 e = .yes :=
  review_iff check_15495d608bd7_15 e
example : tests check_15495d608bd7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十条（节选）　市、旗区人民政府司法行政、公安机关、卫生健康、民政等部门，应当加强对社区矫正对象、刑满释放人员、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务与管理，建立健全政府、社会、家庭三位一体的服务管理体系，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪发生。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d709e33ad1e_20 : Rule :=
  ⟨"市、旗区人民政府司法行政、公安机关、卫生健康、民政等部门，", "本分句依上下文确定的适用主体", "", "加强对社区矫正对象、刑满释放人员、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务与管理，建立健全政府、社会、家庭三位一体的服务管理体系，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪发生", .duty⟩
theorem rule_3d709e33ad1e_20 (e : Evidence) :
    review check_3d709e33ad1e_20 e = outcome check_3d709e33ad1e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d709e33ad1e_20.context = .yes ∧ e.party check_3d709e33ad1e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d709e33ad1e_20.action = .yes ∧ qualification check_3d709e33ad1e_20 e = .yes :=
  review_iff check_3d709e33ad1e_20 e
example : tests check_3d709e33ad1e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
