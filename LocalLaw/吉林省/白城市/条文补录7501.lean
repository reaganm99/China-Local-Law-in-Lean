import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四十二条（节选）　实行不文明行为记录制度，记录办法由市、县（市、区）精神文明建设指导委员会办公室会同有关部门制定。
会同机构与办理环节
-/
def check_54c40e0d3ebe_42 : Rule :=
  ⟨"实行不文明行为记录制度，记录办法由市、县（市、区）精神文明建设指导委员会办公室", "有关部门", "制定", false⟩
theorem rule_54c40e0d3ebe_42 (e : Evidence) :
    review check_54c40e0d3ebe_42 e = .matched ↔ confirmed check_54c40e0d3ebe_42 e :=
  matched_iff check_54c40e0d3ebe_42 e
example : tests check_54c40e0d3ebe_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第九条（节选）　市、县（市、区）人民政府自然资源主管部门会同草原等有关部门定期开展草原资源调查，
会同机构与办理环节
-/
def check_d2b66277f2e8_9 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源主管部门", "草原等有关部门", "定期开展草原资源调查", false⟩
theorem rule_d2b66277f2e8_9 (e : Evidence) :
    review check_d2b66277f2e8_9 e = .matched ↔ confirmed check_d2b66277f2e8_9 e :=
  matched_iff check_d2b66277f2e8_9 e
example : tests check_d2b66277f2e8_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
