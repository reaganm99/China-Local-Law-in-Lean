import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第二十九条（节选）　进入省级绿色矿山名录库的矿山企业，如发生矿区范围变更（不含缩小矿区范围情形）、变更开采方法、变更开采规模、企业分立或合并的，应参照申报程序向矿山所在地县级自然资源部门提出复查申请，由市级自然资源部门审核，报省级自然资源部门核准。
明列经办方与办理记录
-/
def check_04824f619835_29 : Rule :=
  ⟨"进入省级绿色矿山名录库的矿山企业，如发生矿区范围变更（不含缩小矿区范围情形）、变更开采方法、变更开采规模、企业分立或合并的，应参照申报程序向矿山所在地县级自然资源部门提出复查申请，", "市级自然资源部门", .listed, "审核，报省级自然资源部门核准"⟩
theorem rule_04824f619835_29 (e : Evidence) :
    recorded check_04824f619835_29 e = true ↔ e.inScope check_04824f619835_29.context = true ∧
      e.sameMatter = true ∧ required check_04824f619835_29 e :=
  recorded_iff check_04824f619835_29 e
example : tests check_04824f619835_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
