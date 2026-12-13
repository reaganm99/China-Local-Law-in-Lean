import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十三条（节选）　县级人民政府农业农村主管部门会同文体旅游主管部门、乡镇人民政府、街道办事处推动大江沿岸生态农业科学布局，
会同机构与办理环节
-/
def check_fb2863c7aff1_13 : Rule :=
  ⟨"县级人民政府农业农村主管部门", "文体旅游主管部门、乡镇人民政府、街道办事处", "推动大江沿岸生态农业科学布局", false⟩
theorem rule_fb2863c7aff1_13 (e : Evidence) :
    review check_fb2863c7aff1_13 e = .matched ↔ confirmed check_fb2863c7aff1_13 e :=
  matched_iff check_fb2863c7aff1_13 e
example : tests check_fb2863c7aff1_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十六条（节选）　县级人民政府水行政主管部门会同生态环境主管部门对大江现有运行水电站开展生态流量监测，
会同机构与办理环节
-/
def check_fb2863c7aff1_16 : Rule :=
  ⟨"县级人民政府水行政主管部门", "生态环境主管部门", "对大江现有运行水电站开展生态流量监测", false⟩
theorem rule_fb2863c7aff1_16 (e : Evidence) :
    review check_fb2863c7aff1_16 e = .matched ↔ confirmed check_fb2863c7aff1_16 e :=
  matched_iff check_fb2863c7aff1_16 e
example : tests check_fb2863c7aff1_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
