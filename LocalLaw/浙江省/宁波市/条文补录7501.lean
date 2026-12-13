import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第三条（节选）　岛屿和岩礁名录由市海洋行政主管部门会同市民政行政主管部门公布。
会同机构与办理环节
-/
def check_f9bcf2b6665a_3 : Rule :=
  ⟨"岛屿和岩礁名录由市海洋行政主管部门", "市民政行政主管部门", "公布", false⟩
theorem rule_f9bcf2b6665a_3 (e : Evidence) :
    review check_f9bcf2b6665a_3 e = .matched ↔ confirmed check_f9bcf2b6665a_3 e :=
  matched_iff check_f9bcf2b6665a_3 e
example : tests check_f9bcf2b6665a_3 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
