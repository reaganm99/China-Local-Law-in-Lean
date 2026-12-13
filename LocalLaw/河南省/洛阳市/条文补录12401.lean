import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十条（节选）　因产权单位或者管理单位要求提高现行设施设备标准或者增加相关管线容量、数量的，提高或者增加部分的费用由产权单位或者管理单位承担。
备选经办方的同案记录
-/
def check_cbeff2c52096_20 : Rule :=
  ⟨"因产权单位或者管理单位要求提高现行设施设备标准或者增加相关管线容量、数量的，提高或者增加部分的费用", "产权单位", .either "管理单位", "承担"⟩
theorem rule_cbeff2c52096_20 (e : Evidence) :
    recorded check_cbeff2c52096_20 e = true ↔ e.inScope check_cbeff2c52096_20.context = true ∧
      e.sameMatter = true ∧ required check_cbeff2c52096_20 e :=
  recorded_iff check_cbeff2c52096_20 e
example : tests check_cbeff2c52096_20 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第二十条（节选）　法制宣传教育工作未达到阶段性要求的单位、部门，由主管机关或者有关部门给予通报批评，责令限期改正。
备选经办方的同案记录
-/
def check_745bc3093c10_20 : Rule :=
  ⟨"法制宣传教育工作未达到阶段性要求的单位、部门，", "主管机关", .either "有关部门", "给予通报批评，责令限期改正"⟩
theorem rule_745bc3093c10_20 (e : Evidence) :
    recorded check_745bc3093c10_20 e = true ↔ e.inScope check_745bc3093c10_20.context = true ∧
      e.sameMatter = true ∧ required check_745bc3093c10_20 e :=
  recorded_iff check_745bc3093c10_20 e
example : tests check_745bc3093c10_20 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
