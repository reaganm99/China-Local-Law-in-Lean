import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十四条（节选）　历史风貌保护区和历史建筑的认定和调整，由市住房和城乡建设部门会同文物主管部门组织专家论证后提出方案，
会同机构与办理环节
-/
def check_6327cbbf263b_14 : Rule :=
  ⟨"历史风貌保护区和历史建筑的认定和调整，由市住房和城乡建设部门", "文物主管部门", "组织专家论证后提出方案", false⟩
theorem rule_6327cbbf263b_14 (e : Evidence) :
    review check_6327cbbf263b_14 e = .matched ↔ confirmed check_6327cbbf263b_14 e :=
  matched_iff check_6327cbbf263b_14 e
example : tests check_6327cbbf263b_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十五条（节选）　保护区管理机构会同市人民政府有关部门编制保护区总体规划，
会同机构与办理环节
-/
def check_6c24c17b7428_15 : Rule :=
  ⟨"保护区管理机构", "市人民政府有关部门", "编制保护区总体规划", false⟩
theorem rule_6c24c17b7428_15 (e : Evidence) :
    review check_6c24c17b7428_15 e = .matched ↔ confirmed check_6c24c17b7428_15 e :=
  matched_iff check_6c24c17b7428_15 e
example : tests check_6c24c17b7428_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
