import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十二条（节选）　未经市人民政府批准，擅自批准调整中学、小学、幼儿园规划预留建设用地的，批准文件无效，调整的土地由市人民政府责令退回。
明列经办方与办理记录
-/
def check_1979440c2432_12 : Rule :=
  ⟨"未经市人民政府批准，擅自批准调整中学、小学、幼儿园规划预留建设用地的，批准文件无效，调整的土地", "市人民政府", .listed, "责令退回"⟩
theorem rule_1979440c2432_12 (e : Evidence) :
    recorded check_1979440c2432_12 e = true ↔ e.inScope check_1979440c2432_12.context = true ∧
      e.sameMatter = true ∧ required check_1979440c2432_12 e :=
  recorded_iff check_1979440c2432_12 e
example : tests check_1979440c2432_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十条（节选）　物业服务区域是指只成立一个业主大会、相对独立的，并由一个物业服务企业实施统一物业服务的区域。
明列经办方与办理记录
-/
def check_e2cc5eec283e_10 : Rule :=
  ⟨"物业服务区域是指只成立一个业主大会、相对独立的，并", "一个物业服务企业", .listed, "实施统一物业服务的区域"⟩
theorem rule_e2cc5eec283e_10 (e : Evidence) :
    recorded check_e2cc5eec283e_10 e = true ↔ e.inScope check_e2cc5eec283e_10.context = true ∧
      e.sameMatter = true ∧ required check_e2cc5eec283e_10 e :=
  recorded_iff check_e2cc5eec283e_10 e
example : tests check_e2cc5eec283e_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十五条（节选）　对在统计工作中作出贡献和严格依法办事，坚持原则，敢于同违反统计法规和统计制度行为进行斗争的统计机构或者统计人员，由各级人民政府、各部门、各单位给予表彰和奖励。
明列经办方与办理记录
-/
def check_92a800910462_15 : Rule :=
  ⟨"对在统计工作中作出贡献和严格依法办事，坚持原则，敢于同违反统计法规和统计制度行为进行斗争的统计机构或者统计人员，", "各级人民政府、各部门、各单位", .listed, "给予表彰和奖励"⟩
theorem rule_92a800910462_15 (e : Evidence) :
    recorded check_92a800910462_15 e = true ↔ e.inScope check_92a800910462_15.context = true ∧
      e.sameMatter = true ∧ required check_92a800910462_15 e :=
  recorded_iff check_92a800910462_15 e
example : tests check_92a800910462_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十九条（节选）　违反本条例规定，弄虚作假骗取各项荣誉称号的，由市、县(市、区)人民政府统计机构提请授予机关予以撤销。
明列经办方与办理记录
-/
def check_92a800910462_19 : Rule :=
  ⟨"违反本条例规定，弄虚作假骗取各项荣誉称号的，", "市、县(市、区)人民政府统计机构", .listed, "提请授予机关予以撤销"⟩
theorem rule_92a800910462_19 (e : Evidence) :
    recorded check_92a800910462_19 e = true ↔ e.inScope check_92a800910462_19.context = true ∧
      e.sameMatter = true ∧ required check_92a800910462_19 e :=
  recorded_iff check_92a800910462_19 e
example : tests check_92a800910462_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
