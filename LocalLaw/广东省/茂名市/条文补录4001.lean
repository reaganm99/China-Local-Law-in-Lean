import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第九条（节选）　任何单位和个人发现气象灾害或者因气象因素引发的衍生、次生灾害，有权向当地人民政府或者气象主管机构以及有关部门报告。
单位及个人监督权核对
-/
def check_ed55f0012df8_9 : Rule := ⟨.unit, "任何单位和个人发现气象灾害或者因气象因素引发的衍生、次生灾害，", "向当地人民政府或者气象主管机构以及有关部门报告",
    .notify, [], some "当地人民政府或者气象主管机构以及有关部门"⟩
theorem rule_ed55f0012df8_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_ed55f0012df8_9 e h a = .listed ↔ covered check_ed55f0012df8_9 e h a :=
  covered_iff check_ed55f0012df8_9 e h a
example : tests check_ed55f0012df8_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct,
     .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第七条（节选）　任何单位和个人有权对违反相关法律法规和本条例的行为进行投诉和举报。
单位及个人监督权核对
-/
def check_1bec510dfbeb_7 : Rule := ⟨.unit, "任何单位和个人", "对违反相关法律法规和本条例的行为进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_1bec510dfbeb_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_1bec510dfbeb_7 e h a = .listed ↔ covered check_1bec510dfbeb_7 e h a :=
  covered_iff check_1bec510dfbeb_7 e h a
example : tests check_1bec510dfbeb_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
