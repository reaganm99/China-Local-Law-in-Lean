import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第三十条（节选）　本条例的实施细则，由市人力资源和社会保障部门会同市商务等相关部门制定。
会同机构与办理环节
-/
def check_a77f55251856_30 : Rule :=
  ⟨"本条例的实施细则，由市人力资源和社会保障部门", "市商务等相关部门", "制定", false⟩
theorem rule_a77f55251856_30 (e : Evidence) :
    review check_a77f55251856_30 e = .matched ↔ confirmed check_a77f55251856_30 e :=
  matched_iff check_a77f55251856_30 e
example : tests check_a77f55251856_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十六条（节选）　市、县（市、区）文化广电旅游主管部门应当会同市、县（市、区）农业农村主管部门推动瓯柑产业与特色旅游、休闲观光、历史文化等融合发展，
会同机构与办理环节
-/
def check_0c1985eb45d7_26 : Rule :=
  ⟨"市、县（市、区）文化广电旅游主管部门应当", "市、县（市、区）农业农村主管部门", "推动瓯柑产业与特色旅游、休闲观光、历史文化等融合发展", false⟩
theorem rule_0c1985eb45d7_26 (e : Evidence) :
    review check_0c1985eb45d7_26 e = .matched ↔ confirmed check_0c1985eb45d7_26 e :=
  matched_iff check_0c1985eb45d7_26 e
example : tests check_0c1985eb45d7_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
