import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十七条（节选）　生态环境主管部门应当会同农业农村、水利主管部门加强对农田灌溉用水水质的管理，
会同机构与办理环节
-/
def check_92d345c53998_27 : Rule :=
  ⟨"生态环境主管部门应当", "农业农村、水利主管部门", "加强对农田灌溉用水水质的管理", false⟩
theorem rule_92d345c53998_27 (e : Evidence) :
    review check_92d345c53998_27 e = .matched ↔ confirmed check_92d345c53998_27 e :=
  matched_iff check_92d345c53998_27 e
example : tests check_92d345c53998_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十八条（节选）　县级以上人民政府粮食和储备行政管理部门会同市场监督管理部门依法对储备粮价格执行情况进行监督检查。
会同机构与办理环节
-/
def check_1fdda9137c3d_38 : Rule :=
  ⟨"县级以上人民政府粮食和储备行政管理部门", "市场监督管理部门", "依法对储备粮价格执行情况进行监督检查", false⟩
theorem rule_1fdda9137c3d_38 (e : Evidence) :
    review check_1fdda9137c3d_38 e = .matched ↔ confirmed check_1fdda9137c3d_38 e :=
  matched_iff check_1fdda9137c3d_38 e
example : tests check_1fdda9137c3d_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十五条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府林业草原（枸杞）管理部门应当会同有关部门加强枸杞产业专业人才队伍建设，
会同机构与办理环节
-/
def check_acb9fa39af93_15 : Rule :=
  ⟨"自治区人民政府和枸杞产区设区的市、县（市、区）人民政府林业草原（枸杞）管理部门应当", "有关部门", "加强枸杞产业专业人才队伍建设", false⟩
theorem rule_acb9fa39af93_15 (e : Evidence) :
    review check_acb9fa39af93_15 e = .matched ↔ confirmed check_acb9fa39af93_15 e :=
  matched_iff check_acb9fa39af93_15 e
example : tests check_acb9fa39af93_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
