import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十八条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，
会同机构与办理环节
-/
def check_4f6fbe856662_38 : Rule :=
  ⟨"市人民政府有关部门", "三市（州）人民政府有关部门", "建立健全黄河文化信息共享系统", false⟩
theorem rule_4f6fbe856662_38 (e : Evidence) :
    review check_4f6fbe856662_38 e = .matched ↔ confirmed check_4f6fbe856662_38 e :=
  matched_iff check_4f6fbe856662_38 e
example : tests check_4f6fbe856662_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十九条（节选）　市人民政府会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护，
会同机构与办理环节
-/
def check_4f6fbe856662_39 : Rule :=
  ⟨"市人民政府", "三市（州）人民政府", "加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护", false⟩
theorem rule_4f6fbe856662_39 (e : Evidence) :
    review check_4f6fbe856662_39 e = .matched ↔ confirmed check_4f6fbe856662_39 e :=
  matched_iff check_4f6fbe856662_39 e
example : tests check_4f6fbe856662_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门共同推动设计开发系列化、特色化的黄河文化创意产品，
会同机构与办理环节
-/
def check_4f6fbe856662_40 : Rule :=
  ⟨"市人民政府有关部门", "三市（州）人民政府有关部门", "共同推动设计开发系列化、特色化的黄河文化创意产品", false⟩
theorem rule_4f6fbe856662_40 (e : Evidence) :
    review check_4f6fbe856662_40 e = .matched ↔ confirmed check_4f6fbe856662_40 e :=
  matched_iff check_4f6fbe856662_40 e
example : tests check_4f6fbe856662_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
