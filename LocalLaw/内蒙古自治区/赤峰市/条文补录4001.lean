import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第九条（节选）　任何单位和个人都有保护红山文化遗址群的义务，并有权对破坏红山文化遗址群及其保护设施、盗掘文物以及其他有损红山文化遗址群保护的违法行为进行检举和控告。
单位及个人监督权核对
-/
def check_5bf3dd6a2f04_9 : Rule := ⟨.unit, "任何单位和个人都有保护红山文化遗址群的义务，并", "对破坏红山文化遗址群及其保护设施、盗掘文物以及其他有损红山文化遗址群保护的违法行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_5bf3dd6a2f04_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_5bf3dd6a2f04_9 e h a = .listed ↔ covered check_5bf3dd6a2f04_9 e h a :=
  covered_iff check_5bf3dd6a2f04_9 e h a
example : tests check_5bf3dd6a2f04_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第八条（节选）　任何单位和个人都有依法保护辽代都城州城帝陵遗址的义务，对破坏辽代都城州城帝陵遗址的行为有权进行劝阻、举报。
单位及个人监督权核对
-/
def check_f4b4f5e90d3d_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护辽代都城州城帝陵遗址的义务，对破坏辽代都城州城帝陵遗址的行为", "进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_f4b4f5e90d3d_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_f4b4f5e90d3d_8 e h a = .listed ↔ covered check_f4b4f5e90d3d_8 e h a :=
  covered_iff check_f4b4f5e90d3d_8 e h a
example : tests check_f4b4f5e90d3d_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十八条（节选）　任何单位和个人对违反本条例的野外用火行为有权进行举报、投诉。
单位及个人监督权核对
-/
def check_467676a4929c_18 : Rule := ⟨.unit, "任何单位和个人对违反本条例的野外用火行为", "进行举报、投诉",
    .report, [.complain], none⟩
theorem rule_467676a4929c_18 (e : Evidence) (h : Holder) (a : Act) :
    review check_467676a4929c_18 e h a = .listed ↔ covered check_467676a4929c_18 e h a :=
  covered_iff check_467676a4929c_18 e h a
example : tests check_467676a4929c_18 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第九条（节选）　任何组织和个人都有依法保护长城的义务，有权对破坏长城及其环境风貌的行为依法予以劝阻和举报。
组织及个人监督权核对
-/
def check_f87695877851_9 : Rule := ⟨.organization, "任何组织和个人都有依法保护长城的义务，", "对破坏长城及其环境风貌的行为依法予以劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_f87695877851_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f87695877851_9 e h a = .listed ↔ covered check_f87695877851_9 e h a :=
  covered_iff check_f87695877851_9 e h a
example : tests check_f87695877851_9 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
