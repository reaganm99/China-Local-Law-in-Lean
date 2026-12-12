import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十八条（节选）　任何组织和个人都有依法保护有价值的文博资源的义务，对损毁、破坏、侵占等博物馆展陈的行为有权进行劝阻、投诉和举报。
组织及个人监督权核对
-/
def check_088866b86a31_38 : Rule := ⟨.organization, "任何组织和个人都有依法保护有价值的文博资源的义务，对损毁、破坏、侵占等博物馆展陈的行为", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_088866b86a31_38 (e : Evidence) (h : Holder) (a : Act) :
    review check_088866b86a31_38 e h a = .listed ↔ covered check_088866b86a31_38 e h a :=
  covered_iff check_088866b86a31_38 e h a
example : tests check_088866b86a31_38 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第七条（节选）　任何单位和个人都有责任保护城市绿地及城市绿化设施，有权制止和举报损坏城市绿地及城市绿化设施的行为。
单位及个人监督权核对
-/
def check_e4c762e9c138_7 : Rule := ⟨.unit, "任何单位和个人都有责任保护城市绿地及城市绿化设施，", "制止和举报损坏城市绿地及城市绿化设施的行为",
    .stop, [.report], none⟩
theorem rule_e4c762e9c138_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_e4c762e9c138_7 e h a = .listed ↔ covered check_e4c762e9c138_7 e h a :=
  covered_iff check_e4c762e9c138_7 e h a
example : tests check_e4c762e9c138_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第七条（节选）　任何单位和个人都有使用城市道路设施的权利和保护城市道路设施的义务，并有权对违反本条例的行为进行检举和控告。
单位及个人监督权核对
-/
def check_096d2dc21377_7 : Rule := ⟨.unit, "任何单位和个人都有使用城市道路设施的权利和保护城市道路设施的义务，并", "对违反本条例的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_096d2dc21377_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_096d2dc21377_7 e h a = .listed ↔ covered check_096d2dc21377_7 e h a :=
  covered_iff check_096d2dc21377_7 e h a
example : tests check_096d2dc21377_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第七条（节选）　任何单位和个人都有保护基本菜田的义务，有权举报侵占、破坏基本菜田的行为。
单位及个人监督权核对
-/
def check_e87c20c9ba9e_7 : Rule := ⟨.unit, "任何单位和个人都有保护基本菜田的义务，", "举报侵占、破坏基本菜田的行为",
    .report, [], none⟩
theorem rule_e87c20c9ba9e_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_e87c20c9ba9e_7 e h a = .listed ↔ covered check_e87c20c9ba9e_7 e h a :=
  covered_iff check_e87c20c9ba9e_7 e h a
example : tests check_e87c20c9ba9e_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第七条（节选）　任何单位和个人都有保护大气环境的义务，并有权对污染和破坏大气环境的单位和个人进行举报。
单位及个人监督权核对
-/
def check_27e40f54ab2c_7 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，并", "对污染和破坏大气环境的单位和个人进行举报",
    .report, [], none⟩
theorem rule_27e40f54ab2c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_27e40f54ab2c_7 e h a = .listed ↔ covered check_27e40f54ab2c_7 e h a :=
  covered_iff check_27e40f54ab2c_7 e h a
example : tests check_27e40f54ab2c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第八条（节选）　任何单位和个人均有保护大青山前坡生态的义务，并有权对破坏大青山前坡生态的行为进行制止、举报和控告。
单位及个人监督权核对
-/
def check_ccca55c5d98f_8 : Rule := ⟨.unit, "任何单位和个人均有保护大青山前坡生态的义务，并", "对破坏大青山前坡生态的行为进行制止、举报和控告",
    .stop, [.report, .accuse], none⟩
theorem rule_ccca55c5d98f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ccca55c5d98f_8 e h a = .listed ↔ covered check_ccca55c5d98f_8 e h a :=
  covered_iff check_ccca55c5d98f_8 e h a
example : tests check_ccca55c5d98f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第八条（节选）　任何单位和个人都有保护水资源、节约用水的义务，有权对破坏、浪费、污染水资源的行为进行举报。
单位及个人监督权核对
-/
def check_254c8a2a0995_8 : Rule := ⟨.unit, "任何单位和个人都有保护水资源、节约用水的义务，", "对破坏、浪费、污染水资源的行为进行举报",
    .report, [], none⟩
theorem rule_254c8a2a0995_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_254c8a2a0995_8 e h a = .listed ↔ covered check_254c8a2a0995_8 e h a :=
  covered_iff check_254c8a2a0995_8 e h a
example : tests check_254c8a2a0995_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
