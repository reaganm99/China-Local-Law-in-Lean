import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十条（节选）　任何单位和个人都有享受良好城市绿化环境的权利，有保护城市绿化及其设施的义务，对破坏城市绿化及其设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_4ab6886f219c_10 : Rule := ⟨.unit, "任何单位和个人都有享受良好城市绿化环境的权利，有保护城市绿化及其设施的义务，对破坏城市绿化及其设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_4ab6886f219c_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_4ab6886f219c_10 e h a = .listed ↔ covered check_4ab6886f219c_10 e h a :=
  covered_iff check_4ab6886f219c_10 e h a
example : tests check_4ab6886f219c_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第七条（节选）　任何单位和个人都有节约用水的义务，对浪费水资源和损毁节约用水设施设备、不履行节约用水监督管理职责的行为有权依法监督和举报。
单位及个人监督权核对
-/
def check_4e54edfe860c_7 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，对浪费水资源和损毁节约用水设施设备、不履行节约用水监督管理职责的行为", "依法监督和举报",
    .oversee, [.report], none⟩
theorem rule_4e54edfe860c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_4e54edfe860c_7 e h a = .listed ↔ covered check_4e54edfe860c_7 e h a :=
  covered_iff check_4e54edfe860c_7 e h a
example : tests check_4e54edfe860c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
