import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十三条（节选）　历史文化名城的历史文化资源受到严重损害的，由市住房城乡建设主管部门会同文物主管部门提请市人民政府责令所在地县级人民政府限期采取补救措施，
会同机构与办理环节
-/
def check_44cd8f29d895_33 : Rule :=
  ⟨"历史文化名城的历史文化资源受到严重损害的，由市住房城乡建设主管部门", "文物主管部门", "提请市人民政府责令所在地县级人民政府限期采取补救措施", false⟩
theorem rule_44cd8f29d895_33 (e : Evidence) :
    review check_44cd8f29d895_33 e = .matched ↔ confirmed check_44cd8f29d895_33 e :=
  matched_iff check_44cd8f29d895_33 e
example : tests check_44cd8f29d895_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
