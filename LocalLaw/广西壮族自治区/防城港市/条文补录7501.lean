import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十三条（节选）　对濒临消失、传承困难的京族文化保护项目，文化主管部门应当会同有关部门制定抢救性保护方案，
会同机构与办理环节
-/
def check_f631fac10cb9_13 : Rule :=
  ⟨"对濒临消失、传承困难的京族文化保护项目，文化主管部门应当", "有关部门", "制定抢救性保护方案", false⟩
theorem rule_f631fac10cb9_13 (e : Evidence) :
    review check_f631fac10cb9_13 e = .matched ↔ confirmed check_f631fac10cb9_13 e :=
  matched_iff check_f631fac10cb9_13 e
example : tests check_f631fac10cb9_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十五条（节选）　对受众较为广泛、活态传承基础较好的京族非物质文化遗产代表性项目，文化主管部门应当会同有关部门制定传承性保护方案，
会同机构与办理环节
-/
def check_f631fac10cb9_15 : Rule :=
  ⟨"对受众较为广泛、活态传承基础较好的京族非物质文化遗产代表性项目，文化主管部门应当", "有关部门", "制定传承性保护方案", false⟩
theorem rule_f631fac10cb9_15 (e : Evidence) :
    review check_f631fac10cb9_15 e = .matched ↔ confirmed check_f631fac10cb9_15 e :=
  matched_iff check_f631fac10cb9_15 e
example : tests check_f631fac10cb9_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第五十六条（节选）　法规解释草案由市人民代表大会常务委员会法制工作机构会同有关的专门委员会研究拟订，
会同机构与办理环节
-/
def check_738e59bdae18_56 : Rule :=
  ⟨"法规解释草案由市人民代表大会常务委员会法制工作机构", "有关的专门委员会", "研究拟订", false⟩
theorem rule_738e59bdae18_56 (e : Evidence) :
    review check_738e59bdae18_56 e = .matched ↔ confirmed check_738e59bdae18_56 e :=
  matched_iff check_738e59bdae18_56 e
example : tests check_738e59bdae18_56 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
