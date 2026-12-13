import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二十四条（节选）　无主管部门的矿山企业，由安监部门责令其执行。
明列经办方与办理记录
-/
def check_0450a1482a92_24 : Rule :=
  ⟨"无主管部门的矿山企业，", "安监部门", .listed, "责令其执行"⟩
theorem rule_0450a1482a92_24 (e : Evidence) :
    recorded check_0450a1482a92_24 e = true ↔ e.inScope check_0450a1482a92_24.context = true ∧
      e.sameMatter = true ∧ required check_0450a1482a92_24 e :=
  recorded_iff check_0450a1482a92_24 e
example : tests check_0450a1482a92_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第六条（节选）　水产品质量安全国家标准、行业标准和地方标准由县级以上人民政府农业农村行政主管部门、市场监督管理部门等相关部门组织实施。
明列经办方与办理记录
-/
def check_60ca16bfb4cf_6 : Rule :=
  ⟨"水产品质量安全国家标准、行业标准和地方标准", "县级以上人民政府农业农村行政主管部门、市场监督管理部门等相关部门", .listed, "组织实施"⟩
theorem rule_60ca16bfb4cf_6 (e : Evidence) :
    recorded check_60ca16bfb4cf_6 e = true ↔ e.inScope check_60ca16bfb4cf_6.context = true ∧
      e.sameMatter = true ∧ required check_60ca16bfb4cf_6 e :=
  recorded_iff check_60ca16bfb4cf_6 e
example : tests check_60ca16bfb4cf_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
