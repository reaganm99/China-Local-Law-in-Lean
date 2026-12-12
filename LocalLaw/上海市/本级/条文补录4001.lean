import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十九条（节选）　任何单位和个人发现违反本条例规定的行为，有权向市电力运行主管部门举报。
单位及个人监督权核对
-/
def check_bcdf40d25b74_29 : Rule := ⟨.unit, "任何单位和个人发现违反本条例规定的行为，", "向市电力运行主管部门举报",
    .report, [], some "市电力运行主管部门"⟩
theorem rule_bcdf40d25b74_29 (e : Evidence) (h : Holder) (a : Act) :
    review check_bcdf40d25b74_29 e h a = .listed ↔ covered check_bcdf40d25b74_29 e h a :=
  covered_iff check_bcdf40d25b74_29 e h a
example : tests check_bcdf40d25b74_29 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第四十条（节选）　任何单位和个人发现违反历史文化名镇保护规定的行为，有权向相关管理部门投诉、举报；
单位及个人监督权核对
-/
def check_7bb476508a3b_40 : Rule := ⟨.unit, "任何单位和个人发现违反历史文化名镇保护规定的行为，", "向相关管理部门投诉、举报",
    .complain, [.report], some "相关管理部门"⟩
theorem rule_7bb476508a3b_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_7bb476508a3b_40 e h a = .listed ↔ covered check_7bb476508a3b_40 e h a :=
  covered_iff check_7bb476508a3b_40 e h a
example : tests check_7bb476508a3b_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十三条（节选）　对于违反城市更新相关规定的行为，任何单位和个人有权向市、区人民政府及其有关部门投诉、举报；
单位及个人监督权核对
-/
def check_6b4826a0ef79_53 : Rule := ⟨.unit, "对于违反城市更新相关规定的行为，任何单位和个人", "向市、区人民政府及其有关部门投诉、举报",
    .complain, [.report], some "市、区人民政府及其有关部门"⟩
theorem rule_6b4826a0ef79_53 (e : Evidence) (h : Holder) (a : Act) :
    review check_6b4826a0ef79_53 e h a = .listed ↔ covered check_6b4826a0ef79_53 e h a :=
  covered_iff check_6b4826a0ef79_53 e h a
example : tests check_6b4826a0ef79_53 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第五条（节选）　任何单位和个人都有依法参加防震减灾活动的义务，有权对违反防震减灾法律、行政法规和本办法的行为进行举报、投诉。
单位及个人监督权核对
-/
def check_5883591698f6_5 : Rule := ⟨.unit, "任何单位和个人都有依法参加防震减灾活动的义务，", "对违反防震减灾法律、行政法规和本办法的行为进行举报、投诉",
    .report, [.complain], none⟩
theorem rule_5883591698f6_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_5883591698f6_5 e h a = .listed ↔ covered check_5883591698f6_5 e h a :=
  covered_iff check_5883591698f6_5 e h a
example : tests check_5883591698f6_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第四十三条（节选）　任何组织和个人对违反本条例规定的行为，有权向相关部门举报。
组织及个人监督权核对
-/
def check_374ee63cd649_43 : Rule := ⟨.organization, "任何组织和个人对违反本条例规定的行为，", "向相关部门举报",
    .report, [], some "相关部门"⟩
theorem rule_374ee63cd649_43 (e : Evidence) (h : Holder) (a : Act) :
    review check_374ee63cd649_43 e h a = .listed ↔ covered check_374ee63cd649_43 e h a :=
  covered_iff check_374ee63cd649_43 e h a
example : tests check_374ee63cd649_43 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第九条（节选）　任何单位和个人都有保护河道堤防等水工程安全、保护水环境和依法参加防汛抢险的义务，并有权制止和检举违反河道管理的行为。
单位及个人监督权核对
-/
def check_b15b03ef2e8b_9 : Rule := ⟨.unit, "任何单位和个人都有保护河道堤防等水工程安全、保护水环境和依法参加防汛抢险的义务，并", "制止和检举违反河道管理的行为",
    .stop, [.denounce], none⟩
theorem rule_b15b03ef2e8b_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b15b03ef2e8b_9 e h a = .listed ↔ covered check_b15b03ef2e8b_9 e h a :=
  covered_iff check_b15b03ef2e8b_9 e h a
example : tests check_b15b03ef2e8b_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第七条（节选）　任何单位和个人都有享受良好绿化环境的权利，有保护绿化和绿化设施的义务，对破坏绿化和绿化设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_56ed3d6c96c9_7 : Rule := ⟨.unit, "任何单位和个人都有享受良好绿化环境的权利，有保护绿化和绿化设施的义务，对破坏绿化和绿化设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_56ed3d6c96c9_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_56ed3d6c96c9_7 e h a = .listed ↔ covered check_56ed3d6c96c9_7 e h a :=
  covered_iff check_56ed3d6c96c9_7 e h a
example : tests check_56ed3d6c96c9_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第六条（节选）　任何单位、个人都有保护防汛工程设施和依法参加防汛抢险的义务，有权制止和检举危害或者影响防汛安全的行为。
单位及个人监督权核对
-/
def check_80cb2a349fed_6 : Rule := ⟨.unit, "任何单位、个人都有保护防汛工程设施和依法参加防汛抢险的义务，", "制止和检举危害或者影响防汛安全的行为",
    .stop, [.denounce], none⟩
theorem rule_80cb2a349fed_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_80cb2a349fed_6 e h a = .listed ↔ covered check_80cb2a349fed_6 e h a :=
  covered_iff check_80cb2a349fed_6 e h a
example : tests check_80cb2a349fed_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五十三条（节选）　对违反滨水公共空间管理规定的行为，任何单位和个人有权向有关部门投诉和举报。
单位及个人监督权核对
-/
def check_4eb9d9312d05_53 : Rule := ⟨.unit, "对违反滨水公共空间管理规定的行为，任何单位和个人", "向有关部门投诉和举报",
    .complain, [.report], some "有关部门"⟩
theorem rule_4eb9d9312d05_53 (e : Evidence) (h : Holder) (a : Act) :
    review check_4eb9d9312d05_53 e h a = .listed ↔ covered check_4eb9d9312d05_53 e h a :=
  covered_iff check_4eb9d9312d05_53 e h a
example : tests check_4eb9d9312d05_53 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
