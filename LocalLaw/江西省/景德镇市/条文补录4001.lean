import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第六条（节选）　任何单位和个人都有保护御窑厂遗址的义务，对破坏遗址、盗掘文物及其他有损遗址保护的行为有权制止和检举。
单位及个人监督权核对
-/
def check_8e12f0863989_6 : Rule := ⟨.unit, "任何单位和个人都有保护御窑厂遗址的义务，对破坏遗址、盗掘文物及其他有损遗址保护的行为", "制止和检举",
    .stop, [.denounce], none⟩
theorem rule_8e12f0863989_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8e12f0863989_6 e h a = .listed ↔ covered check_8e12f0863989_6 e h a :=
  covered_iff check_8e12f0863989_6 e h a
example : tests check_8e12f0863989_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第六条（节选）　任何单位和个人都有保护瓷业文化遗产的义务，对破坏瓷业文化遗产和相关保护设施的行为有权制止、检举。
单位及个人监督权核对
-/
def check_aead137d30ba_6 : Rule := ⟨.unit, "任何单位和个人都有保护瓷业文化遗产的义务，对破坏瓷业文化遗产和相关保护设施的行为", "制止、检举",
    .stop, [.denounce], none⟩
theorem rule_aead137d30ba_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_aead137d30ba_6 e h a = .listed ↔ covered check_aead137d30ba_6 e h a :=
  covered_iff check_aead137d30ba_6 e h a
example : tests check_aead137d30ba_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第八条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_c261f9d6802e_8 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_c261f9d6802e_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c261f9d6802e_8 e h a = .listed ↔ covered check_c261f9d6802e_8 e h a :=
  covered_iff check_c261f9d6802e_8 e h a
example : tests check_c261f9d6802e_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
