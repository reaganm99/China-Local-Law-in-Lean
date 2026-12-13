import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十八条（节选）　地方性法规、自治条例、单行条例的解释草案由常务委员会法制工作机构会同有关专门委员会研究拟订，
会同机构与办理环节
-/
def check_0c4bde179be1_68 : Rule :=
  ⟨"地方性法规、自治条例、单行条例的解释草案由常务委员会法制工作机构", "有关专门委员会", "研究拟订", false⟩
theorem rule_0c4bde179be1_68 (e : Evidence) :
    review check_0c4bde179be1_68 e = .matched ↔ confirmed check_0c4bde179be1_68 e :=
  matched_iff check_0c4bde179be1_68 e
example : tests check_0c4bde179be1_68 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十二条（节选）　采集样品费用的支付办法由自治区人民政府食品安全监督管理部门会同有关部门制定并向社会公布。
会同机构与办理环节
-/
def check_17b6ffb4d880_12 : Rule :=
  ⟨"采集样品费用的支付办法由自治区人民政府食品安全监督管理部门", "有关部门", "制定并向社会公布", false⟩
theorem rule_17b6ffb4d880_12 (e : Evidence) :
    review check_17b6ffb4d880_12 e = .matched ↔ confirmed check_17b6ffb4d880_12 e :=
  matched_iff check_17b6ffb4d880_12 e
example : tests check_17b6ffb4d880_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十二条（节选）　协商不成的，由自治区水行政主管部门会同同级发展改革、国土资源、环境保护、住房和城乡建设、林业、卫生等部门提出意见，
会同机构与办理环节
-/
def check_7196138b4e4e_12 : Rule :=
  ⟨"协商不成的，由自治区水行政主管部门", "同级发展改革、国土资源、环境保护、住房和城乡建设、林业、卫生等部门", "提出意见", false⟩
theorem rule_7196138b4e4e_12 (e : Evidence) :
    review check_7196138b4e4e_12 e = .matched ↔ confirmed check_7196138b4e4e_12 e :=
  matched_iff check_7196138b4e4e_12 e
example : tests check_7196138b4e4e_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
