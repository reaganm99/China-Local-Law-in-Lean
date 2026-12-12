import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第七条（节选）　任何单位和个人对危害房屋使用安全的行为，有权进行投诉、举报。
单位及个人监督权核对
-/
def check_07aa9b60418a_7 : Rule := ⟨.unit, "任何单位和个人对危害房屋使用安全的行为，", "进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_07aa9b60418a_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_07aa9b60418a_7 e h a = .listed ↔ covered check_07aa9b60418a_7 e h a :=
  covered_iff check_07aa9b60418a_7 e h a
example : tests check_07aa9b60418a_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第八条（节选）　任何单位和个人都有保护海岸带的义务，有权对侵占、破坏海岸带的违法违规行为进行劝阻制止和投诉举报。
单位及个人监督权核对
-/
def check_3b89890049c7_8 : Rule := ⟨.unit, "任何单位和个人都有保护海岸带的义务，", "对侵占、破坏海岸带的违法违规行为进行劝阻制止和投诉举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_3b89890049c7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_3b89890049c7_8 e h a = .listed ↔ covered check_3b89890049c7_8 e h a :=
  covered_iff check_3b89890049c7_8 e h a
example : tests check_3b89890049c7_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第七条（节选）　任何单位和个人对违反海绵城市建设和管理相关规定的行为，有权投诉或者举报。
单位及个人监督权核对
-/
def check_dc5d019adc77_7 : Rule := ⟨.unit, "任何单位和个人对违反海绵城市建设和管理相关规定的行为，", "投诉或者举报",
    .complain, [.report], none⟩
theorem rule_dc5d019adc77_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_dc5d019adc77_7 e h a = .listed ↔ covered check_dc5d019adc77_7 e h a :=
  covered_iff check_dc5d019adc77_7 e h a
example : tests check_dc5d019adc77_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十三条（节选）　任何单位和个人都有节约用水的义务，有权对浪费水资源和破坏节水设施的行为进行举报。
单位及个人监督权核对
-/
def check_6401d47f0ce9_33 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，", "对浪费水资源和破坏节水设施的行为进行举报",
    .report, [], none⟩
theorem rule_6401d47f0ce9_33 (e : Evidence) (h : Holder) (a : Act) :
    review check_6401d47f0ce9_33 e h a = .listed ↔ covered check_6401d47f0ce9_33 e h a :=
  covered_iff check_6401d47f0ce9_33 e h a
example : tests check_6401d47f0ce9_33 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
