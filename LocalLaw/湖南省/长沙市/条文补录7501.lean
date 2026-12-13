import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第八条（节选）　市容环境卫生责任区的责任人不明确的，由市容环境卫生行政管理部门会同所在地街道办事处、镇人民政府确定并予书面告知。
会同机构与办理环节
-/
def check_010ccf4d1ae8_8 : Rule :=
  ⟨"市容环境卫生责任区的责任人不明确的，由市容环境卫生行政管理部门", "所在地街道办事处、镇人民政府", "确定并予书面告知", false⟩
theorem rule_010ccf4d1ae8_8 (e : Evidence) :
    review check_010ccf4d1ae8_8 e = .matched ↔ confirmed check_010ccf4d1ae8_8 e :=
  matched_iff check_010ccf4d1ae8_8 e
example : tests check_010ccf4d1ae8_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十五条（节选）　违反本条例第十三条第二款规定，擅自兴建殡葬设施的，由民政部门会同自然资源和规划等部门依法处理。
会同机构与办理环节
-/
def check_7017398b2769_35 : Rule :=
  ⟨"违反本条例第十三条第二款规定，擅自兴建殡葬设施的，由民政部门", "自然资源和规划等部门", "依法处理", false⟩
theorem rule_7017398b2769_35 (e : Evidence) :
    review check_7017398b2769_35 e = .matched ↔ confirmed check_7017398b2769_35 e :=
  matched_iff check_7017398b2769_35 e
example : tests check_7017398b2769_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
