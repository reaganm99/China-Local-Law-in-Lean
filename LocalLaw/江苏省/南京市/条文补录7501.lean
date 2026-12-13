import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十九条（节选）　城乡建设主管部门会同人力资源和社会保障、农业农村等部门组织开展传统工匠专业培训和职业技能认定，
会同机构与办理环节
-/
def check_9c6f3c48c5e0_49 : Rule :=
  ⟨"城乡建设主管部门", "人力资源和社会保障、农业农村等部门", "组织开展传统工匠专业培训和职业技能认定", false⟩
theorem rule_9c6f3c48c5e0_49 (e : Evidence) :
    review check_9c6f3c48c5e0_49 e = .matched ↔ confirmed check_9c6f3c48c5e0_49 e :=
  matched_iff check_9c6f3c48c5e0_49 e
example : tests check_9c6f3c48c5e0_49 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五十二条（节选）　交通运输行政主管部门会同财政、价格、审计部门制定公共汽车客运经营成本费用评价制度并进行年度审计与评价，
会同机构与办理环节
-/
def check_ea838167428b_52 : Rule :=
  ⟨"交通运输行政主管部门", "财政、价格、审计部门", "制定公共汽车客运经营成本费用评价制度并进行年度审计与评价", false⟩
theorem rule_ea838167428b_52 (e : Evidence) :
    review check_ea838167428b_52 e = .matched ↔ confirmed check_ea838167428b_52 e :=
  matched_iff check_ea838167428b_52 e
example : tests check_ea838167428b_52 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第九条（节选）　县道规划由县（区）交通主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_a7603b28a18e_9 : Rule :=
  ⟨"县道规划由县（区）交通主管部门", "有关部门", "编制", false⟩
theorem rule_a7603b28a18e_9 (e : Evidence) :
    review check_a7603b28a18e_9 e = .matched ↔ confirmed check_a7603b28a18e_9 e :=
  matched_iff check_a7603b28a18e_9 e
example : tests check_a7603b28a18e_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第九条（节选）　市数据主管部门会同有关部门制定城市运行物联感知标准规范，
会同机构与办理环节
-/
def check_b209d5eb9e30_9 : Rule :=
  ⟨"市数据主管部门", "有关部门", "制定城市运行物联感知标准规范", false⟩
theorem rule_b209d5eb9e30_9 (e : Evidence) :
    review check_b209d5eb9e30_9 e = .matched ↔ confirmed check_b209d5eb9e30_9 e :=
  matched_iff check_b209d5eb9e30_9 e
example : tests check_b209d5eb9e30_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十七条（节选）　建立湿地保护小区，由区林业主管部门会同有关部门组织专家评估论证，
会同机构与办理环节
-/
def check_917950f65257_27 : Rule :=
  ⟨"建立湿地保护小区，由区林业主管部门", "有关部门", "组织专家评估论证", false⟩
theorem rule_917950f65257_27 (e : Evidence) :
    review check_917950f65257_27 e = .matched ↔ confirmed check_917950f65257_27 e :=
  matched_iff check_917950f65257_27 e
example : tests check_917950f65257_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
