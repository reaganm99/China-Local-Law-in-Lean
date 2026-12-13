import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十三条（节选）　保障性住房租赁合同或者货币补贴协议期限届满需要续期的，申请人应当在期满前三个月重新提出申请并申报有关材料，由主管部门予以审核并公示。
明列经办方与办理记录
-/
def check_7257f4aa1490_43 : Rule :=
  ⟨"保障性住房租赁合同或者货币补贴协议期限届满需要续期的，申请人应当在期满前三个月重新提出申请并申报有关材料，", "主管部门", .listed, "予以审核并公示"⟩
theorem rule_7257f4aa1490_43 (e : Evidence) :
    recorded check_7257f4aa1490_43 e = true ↔ e.inScope check_7257f4aa1490_43.context = true ∧
      e.sameMatter = true ∧ required check_7257f4aa1490_43 e :=
  recorded_iff check_7257f4aa1490_43 e
example : tests check_7257f4aa1490_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十四条（节选）　常务委员会法制工作机构编制常务委员会立法规划，由常务委员会主任会议通过后书面报告常务委员会。
明列经办方与办理记录
-/
def check_eed50226ea34_14 : Rule :=
  ⟨"常务委员会法制工作机构编制常务委员会立法规划，", "常务委员会主任会议", .listed, "通过后书面报告常务委员会"⟩
theorem rule_eed50226ea34_14 (e : Evidence) :
    recorded check_eed50226ea34_14 e = true ↔ e.inScope check_eed50226ea34_14.context = true ∧
      e.sameMatter = true ∧ required check_eed50226ea34_14 e :=
  recorded_iff check_eed50226ea34_14 e
example : tests check_eed50226ea34_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
