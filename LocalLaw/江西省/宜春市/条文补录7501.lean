import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十九条（节选）　市、县（市、区）城市管理主管部门可以会同有关部门通过报刊、广播、电视、互联网等媒体，
可选会同办理环节
-/
def check_7f6cc3eec192_39 : Rule :=
  ⟨"市、县（市、区）城市管理主管部门可以", "有关部门", "通过报刊、广播、电视、互联网等媒体", true⟩
theorem rule_7f6cc3eec192_39 (e : Evidence) :
    review check_7f6cc3eec192_39 e = .matched ↔ confirmed check_7f6cc3eec192_39 e :=
  matched_iff check_7f6cc3eec192_39 e
example : tests check_7f6cc3eec192_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
