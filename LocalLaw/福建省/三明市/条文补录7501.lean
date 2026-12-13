import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十四条（节选）　市水行政主管部门会同市生态环境主管部门确定并调整东牙溪和薯沙溪水库的合理水位，
会同机构与办理环节
-/
def check_c728bf1fa98c_24 : Rule :=
  ⟨"市水行政主管部门", "市生态环境主管部门", "确定并调整东牙溪和薯沙溪水库的合理水位", false⟩
theorem rule_c728bf1fa98c_24 (e : Evidence) :
    review check_c728bf1fa98c_24 e = .matched ↔ confirmed check_c728bf1fa98c_24 e :=
  matched_iff check_c728bf1fa98c_24 e
example : tests check_c728bf1fa98c_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十七条（节选）　实行文明积分制度和不文明行为曝光制度，具体办法由市精神文明建设工作指导机构会同有关部门制定。
会同机构与办理环节
-/
def check_1ad5a704dfeb_27 : Rule :=
  ⟨"实行文明积分制度和不文明行为曝光制度，具体办法由市精神文明建设工作指导机构", "有关部门", "制定", false⟩
theorem rule_1ad5a704dfeb_27 (e : Evidence) :
    review check_1ad5a704dfeb_27 e = .matched ↔ confirmed check_1ad5a704dfeb_27 e :=
  matched_iff check_1ad5a704dfeb_27 e
example : tests check_1ad5a704dfeb_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
