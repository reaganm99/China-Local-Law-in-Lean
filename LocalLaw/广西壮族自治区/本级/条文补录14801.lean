import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十九条（节选）　未列入非主要农作物登记目录的品种，符合特异性、一致性和稳定性要求的，选育者可以自愿向自治区人民政府农业农村主管部门申请认定，由自治区人民政府农业农村主管部门按照认定结果发布公告。
明列经办方与办理记录
-/
def check_d4664004c6ae_19 : Rule :=
  ⟨"未列入非主要农作物登记目录的品种，符合特异性、一致性和稳定性要求的，选育者可以自愿向自治区人民政府农业农村主管部门申请认定，", "自治区人民政府农业农村主管部门", .listed, "按照认定结果发布公告"⟩
theorem rule_d4664004c6ae_19 (e : Evidence) :
    recorded check_d4664004c6ae_19 e = true ↔ e.inScope check_d4664004c6ae_19.context = true ∧
      e.sameMatter = true ∧ required check_d4664004c6ae_19 e :=
  recorded_iff check_d4664004c6ae_19 e
example : tests check_d4664004c6ae_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
