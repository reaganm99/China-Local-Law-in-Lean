import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十三条（节选）　对达不到保管条件的国有文物收藏单位，市文物行政管理部门会同有关部门责令其限期整改；
会同机构与办理环节
-/
def check_a32a112b6f94_13 : Rule :=
  ⟨"对达不到保管条件的国有文物收藏单位，市文物行政管理部门", "有关部门", "责令其限期整改", false⟩
theorem rule_a32a112b6f94_13 (e : Evidence) :
    review check_a32a112b6f94_13 e = .matched ↔ confirmed check_a32a112b6f94_13 e :=
  matched_iff check_a32a112b6f94_13 e
example : tests check_a32a112b6f94_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十九条（节选）　智慧经济阶段性发展重点由市经济与信息化主管部门会同有关部门研究提出，
会同机构与办理环节
-/
def check_f7d7a0ce10e0_19 : Rule :=
  ⟨"智慧经济阶段性发展重点由市经济与信息化主管部门", "有关部门", "研究提出", false⟩
theorem rule_f7d7a0ce10e0_19 (e : Evidence) :
    review check_f7d7a0ce10e0_19 e = .matched ↔ confirmed check_f7d7a0ce10e0_19 e :=
  matched_iff check_f7d7a0ce10e0_19 e
example : tests check_f7d7a0ce10e0_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
