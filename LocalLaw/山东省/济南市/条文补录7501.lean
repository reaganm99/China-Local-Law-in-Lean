import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十八条（节选）　生态环境主管部门会同相关行业主管部门对非道路移动机械污染物排放状况进行监督检查，
会同机构与办理环节
-/
def check_e93ddb2ef599_28 : Rule :=
  ⟨"生态环境主管部门", "相关行业主管部门", "对非道路移动机械污染物排放状况进行监督检查", false⟩
theorem rule_e93ddb2ef599_28 (e : Evidence) :
    review check_e93ddb2ef599_28 e = .matched ↔ confirmed check_e93ddb2ef599_28 e :=
  matched_iff check_e93ddb2ef599_28 e
example : tests check_e93ddb2ef599_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第九条（节选）　市、区县水行政主管部门会同有关部门编制水资源综合规划，
会同机构与办理环节
-/
def check_c2dd07cbd482_9 : Rule :=
  ⟨"市、区县水行政主管部门", "有关部门", "编制水资源综合规划", false⟩
theorem rule_c2dd07cbd482_9 (e : Evidence) :
    review check_c2dd07cbd482_9 e = .matched ↔ confirmed check_c2dd07cbd482_9 e :=
  matched_iff check_c2dd07cbd482_9 e
example : tests check_c2dd07cbd482_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
