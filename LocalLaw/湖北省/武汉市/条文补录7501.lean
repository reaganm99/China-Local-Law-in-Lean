import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十四条（节选）　市绿化主管部门应当会同相关部门和区人民政府制订迁出或者拆除计划，
会同机构与办理环节
-/
def check_141d63126827_14 : Rule :=
  ⟨"市绿化主管部门应当", "相关部门和区人民政府", "制订迁出或者拆除计划", false⟩
theorem rule_141d63126827_14 (e : Evidence) :
    review check_141d63126827_14 e = .matched ↔ confirmed check_141d63126827_14 e :=
  matched_iff check_141d63126827_14 e
example : tests check_141d63126827_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十五条（节选）　市测绘主管部门会同市人民政府有关部门组织编制全市基础测绘规划和年度计划，
会同机构与办理环节
-/
def check_b34aa2023799_15 : Rule :=
  ⟨"市测绘主管部门", "市人民政府有关部门", "组织编制全市基础测绘规划和年度计划", false⟩
theorem rule_b34aa2023799_15 (e : Evidence) :
    review check_b34aa2023799_15 e = .matched ↔ confirmed check_b34aa2023799_15 e :=
  matched_iff check_b34aa2023799_15 e
example : tests check_b34aa2023799_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十八条（节选）　科技专项基金由市科学技术主管部门会同有关部门管理。
会同机构与办理环节
-/
def check_7255433f243b_38 : Rule :=
  ⟨"科技专项基金由市科学技术主管部门", "有关部门", "管理", false⟩
theorem rule_7255433f243b_38 (e : Evidence) :
    review check_7255433f243b_38 e = .matched ↔ confirmed check_7255433f243b_38 e :=
  matched_iff check_7255433f243b_38 e
example : tests check_7255433f243b_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
