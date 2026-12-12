import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第六条（节选）　任何组织和个人均有权对违反劳动和社会保障法律、法规的行为进行举报。
组织及个人监督权核对
-/
def check_d625ad9909b8_6 : Rule := ⟨.organization, "任何组织和个人均", "对违反劳动和社会保障法律、法规的行为进行举报",
    .report, [], none⟩
theorem rule_d625ad9909b8_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d625ad9909b8_6 e h a = .listed ↔ covered check_d625ad9909b8_6 e h a :=
  covered_iff check_d625ad9909b8_6 e h a
example : tests check_d625ad9909b8_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第七条（节选）　任何单位或者个人都有遵守土地管理法律、法规的义务，并有权对违反土地管理法律、法规的行为提出检举和控告。
单位及个人监督权核对
-/
def check_ee9f3207d4c1_7 : Rule := ⟨.unit, "任何单位或者个人都有遵守土地管理法律、法规的义务，并", "对违反土地管理法律、法规的行为提出检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_ee9f3207d4c1_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ee9f3207d4c1_7 e h a = .listed ↔ covered check_ee9f3207d4c1_7 e h a :=
  covered_iff check_ee9f3207d4c1_7 e h a
example : tests check_ee9f3207d4c1_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第四条（节选）　任何单位和个人都有保护基本农田的义务，对侵占、破坏基本农田以及其他违反本条例的行为有权检举、控告。
单位及个人监督权核对
-/
def check_701435618c7e_4 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，对侵占、破坏基本农田以及其他违反本条例的行为", "检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_701435618c7e_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_701435618c7e_4 e h a = .listed ↔ covered check_701435618c7e_4 e h a :=
  covered_iff check_701435618c7e_4 e h a
example : tests check_701435618c7e_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第六条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并有权检举破坏防洪工程设施的行为。
单位及个人监督权核对
-/
def check_b1dc87ef592f_6 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并", "检举破坏防洪工程设施的行为",
    .denounce, [], none⟩
theorem rule_b1dc87ef592f_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_b1dc87ef592f_6 e h a = .listed ↔ covered check_b1dc87ef592f_6 e h a :=
  covered_iff check_b1dc87ef592f_6 e h a
example : tests check_b1dc87ef592f_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第二十二条（节选）　任何单位和个人发现建筑装饰装修违法行为，均有权向当地乡（镇）人民政府、街道办事处或者县级以上人民政府住房城乡建设等有关部门投诉、举报。
单位及个人监督权核对
-/
def check_a922e41480ae_22 : Rule := ⟨.unit, "任何单位和个人发现建筑装饰装修违法行为，均", "向当地乡（镇）人民政府、街道办事处或者县级以上人民政府住房城乡建设等有关部门投诉、举报",
    .complain, [.report], some "当地乡（镇）人民政府、街道办事处或者县级以上人民政府住房城乡建设等有关部门"⟩
theorem rule_a922e41480ae_22 (e : Evidence) (h : Holder) (a : Act) :
    review check_a922e41480ae_22 e h a = .listed ↔ covered check_a922e41480ae_22 e h a :=
  covered_iff check_a922e41480ae_22 e h a
example : tests check_a922e41480ae_22 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第九条（节选）　任何单位和个人都有节约用水的义务，有权举报浪费水资源的行为。
单位及个人监督权核对
-/
def check_353a25516855_9 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，", "举报浪费水资源的行为",
    .report, [], none⟩
theorem rule_353a25516855_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_353a25516855_9 e h a = .listed ↔ covered check_353a25516855_9 e h a :=
  covered_iff check_353a25516855_9 e h a
example : tests check_353a25516855_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十条（节选）　任何单位和个人都有权对道路运输违法经营行为进行投诉举报。
单位及个人监督权核对
-/
def check_58bf283e4050_10 : Rule := ⟨.unit, "任何单位和个人都", "对道路运输违法经营行为进行投诉举报",
    .complain, [.report], none⟩
theorem rule_58bf283e4050_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_58bf283e4050_10 e h a = .listed ↔ covered check_58bf283e4050_10 e h a :=
  covered_iff check_58bf283e4050_10 e h a
example : tests check_58bf283e4050_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十四条（节选）　任何单位和个人都有维护邮政通信安全、畅通和保护邮政设施的义务，并有权制止、举报危害邮政通信安全、畅通和破坏邮政设施的行为。
单位及个人监督权核对
-/
def check_65ee4754b1f2_34 : Rule := ⟨.unit, "任何单位和个人都有维护邮政通信安全、畅通和保护邮政设施的义务，并", "制止、举报危害邮政通信安全、畅通和破坏邮政设施的行为",
    .stop, [.report], none⟩
theorem rule_65ee4754b1f2_34 (e : Evidence) (h : Holder) (a : Act) :
    review check_65ee4754b1f2_34 e h a = .listed ↔ covered check_65ee4754b1f2_34 e h a :=
  covered_iff check_65ee4754b1f2_34 e h a
example : tests check_65ee4754b1f2_34 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
