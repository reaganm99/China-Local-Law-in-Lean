import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十四条（节选）　制定机关未按照主任会议决定的书面审查研究意见对有关规范性文件予以修改或者废止的，有关委员会或者法工委应当向主任会议提出撤销该规范性文件的议案、建议，由主任会议决定提请市人大常委会会议审议决定。
明列经办方与办理记录
-/
def check_5b5b877011dc_34 : Rule :=
  ⟨"制定机关未按照主任会议决定的书面审查研究意见对有关规范性文件予以修改或者废止的，有关委员会或者法工委应当向主任会议提出撤销该规范性文件的议案、建议，", "主任会议", .listed, "决定提请市人大常委会会议审议决定"⟩
theorem rule_5b5b877011dc_34 (e : Evidence) :
    recorded check_5b5b877011dc_34 e = true ↔ e.inScope check_5b5b877011dc_34.context = true ∧
      e.sameMatter = true ∧ required check_5b5b877011dc_34 e :=
  recorded_iff check_5b5b877011dc_34 e
example : tests check_5b5b877011dc_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
