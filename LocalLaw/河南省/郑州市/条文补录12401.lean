import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四十三条（节选）　强制或者变相强制房地产开发企业参加评比、达标、赞助和展销等活动的，由同级人民政府或者有关主管部门责令改正，给予通报批评，并依照有关规定对相关责任人员进行处理。
备选经办方的同案记录
-/
def check_5ff23682b654_43 : Rule :=
  ⟨"强制或者变相强制房地产开发企业参加评比、达标、赞助和展销等活动的，", "同级人民政府", .either "有关主管部门", "责令改正，给予通报批评，并依照有关规定对相关责任人员进行处理"⟩
theorem rule_5ff23682b654_43 (e : Evidence) :
    recorded check_5ff23682b654_43 e = true ↔ e.inScope check_5ff23682b654_43.context = true ∧
      e.sameMatter = true ∧ required check_5ff23682b654_43 e :=
  recorded_iff check_5ff23682b654_43 e
example : tests check_5ff23682b654_43 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三十六条（节选）　未按批准用途使用国有土地的或者未经原批准机关同意连续二年未使用的，由市、县（市）人民政府收回土地使用权。
明列经办方与办理记录
-/
def check_3a24525bf72e_36 : Rule :=
  ⟨"未按批准用途使用国有土地的或者未经原批准机关同意连续二年未使用的，", "市、县（市）人民政府", .listed, "收回土地使用权"⟩
theorem rule_3a24525bf72e_36 (e : Evidence) :
    recorded check_3a24525bf72e_36 e = true ↔ e.inScope check_3a24525bf72e_36.context = true ∧
      e.sameMatter = true ∧ required check_3a24525bf72e_36 e :=
  recorded_iff check_3a24525bf72e_36 e
example : tests check_3a24525bf72e_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
