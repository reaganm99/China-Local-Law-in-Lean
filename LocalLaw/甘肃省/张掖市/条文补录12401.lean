import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二十九条（节选）　非林地由市、县（区）人民政府有关部门依照相关法律、法规处理。
明列经办方与办理记录
-/
def check_2f7c55b5111f_29 : Rule :=
  ⟨"非林地", "市、县（区）人民政府有关部门", .listed, "依照相关法律、法规处理"⟩
theorem rule_2f7c55b5111f_29 (e : Evidence) :
    recorded check_2f7c55b5111f_29 e = true ↔ e.inScope check_2f7c55b5111f_29.context = true ∧
      e.sameMatter = true ∧ required check_2f7c55b5111f_29 e :=
  recorded_iff check_2f7c55b5111f_29 e
example : tests check_2f7c55b5111f_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十一条（节选）　违反本条例第十五条第三项规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_5a6c76bd6ca1_31 : Rule :=
  ⟨"违反本条例第十五条第三项规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，", "城市绿化行政主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_5a6c76bd6ca1_31 (e : Evidence) :
    recorded check_5a6c76bd6ca1_31 e = true ↔ e.inScope check_5a6c76bd6ca1_31.context = true ∧
      e.sameMatter = true ∧ required check_5a6c76bd6ca1_31 e :=
  recorded_iff check_5a6c76bd6ca1_31 e
example : tests check_5a6c76bd6ca1_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
