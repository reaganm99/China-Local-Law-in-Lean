import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十四条（节选）　市人民代表大会各专门委员会负责对口联系单位主办的代表建议、批评和意见的督促办理工作，
分工和事项分别核对
-/
def check_7c242b95790f_34 : Rule :=
  ⟨"市人民代表大会各专门委员会", "", .responsible, none, "对口联系单位主办的代表建议、批评和意见的督促办理工作"⟩
theorem rule_7c242b95790f_34 (e : Evidence) :
    review check_7c242b95790f_34 e = .matched ↔ confirmed check_7c242b95790f_34 e :=
  matched_iff check_7c242b95790f_34 e
example : tests check_7c242b95790f_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第十九条（节选）　价格主管部门组织实施价格监测，
分工和事项分别核对
-/
def check_daec50664faf_19 : Rule :=
  ⟨"价格主管部门", "", .organize, none, "实施价格监测"⟩
theorem rule_daec50664faf_19 (e : Evidence) :
    review check_daec50664faf_19 e = .matched ↔ confirmed check_daec50664faf_19 e :=
  matched_iff check_daec50664faf_19 e
example : tests check_daec50664faf_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第五条（节选）　市场监督管理部门负责统筹协调、推动品牌建设工作，
分工和事项分别核对
-/
def check_c76aa3e69189_5 : Rule :=
  ⟨"市场监督管理部门", "", .responsible, none, "统筹协调、推动品牌建设工作"⟩
theorem rule_c76aa3e69189_5 (e : Evidence) :
    review check_c76aa3e69189_5 e = .matched ↔ confirmed check_c76aa3e69189_5 e :=
  matched_iff check_c76aa3e69189_5 e
example : tests check_c76aa3e69189_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三条（节选）　市城市供水行政主管部门主管全市的城市供水行政管理工作。
分工和明示地域核对
-/
def check_4b925ffb6665_3 : Rule :=
  ⟨"市城市供水行政主管部门", "", .inCharge, (some "全市的"), "城市供水行政管理工作"⟩
theorem rule_4b925ffb6665_3 (e : Evidence) :
    review check_4b925ffb6665_3 e = .matched ↔ confirmed check_4b925ffb6665_3 e :=
  matched_iff check_4b925ffb6665_3 e
example : tests check_4b925ffb6665_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五条（节选）　审计机关对本级人民政府财政部门具体组织本级预算执行的情况和决算草案，
分工和事项分别核对
-/
def check_f4da8b1917eb_5 : Rule :=
  ⟨"审计机关对本级人民政府财政部门", "具体", .organize, none, "本级预算执行的情况和决算草案"⟩
theorem rule_f4da8b1917eb_5 (e : Evidence) :
    review check_f4da8b1917eb_5 e = .matched ↔ confirmed check_f4da8b1917eb_5 e :=
  matched_iff check_f4da8b1917eb_5 e
example : tests check_f4da8b1917eb_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十四条（节选）　生态环境主管部门负责海洋生态环境监测工作，
分工和事项分别核对
-/
def check_aaa49c3aa5b6_14 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "海洋生态环境监测工作"⟩
theorem rule_aaa49c3aa5b6_14 (e : Evidence) :
    review check_aaa49c3aa5b6_14 e = .matched ↔ confirmed check_aaa49c3aa5b6_14 e :=
  matched_iff check_aaa49c3aa5b6_14 e
example : tests check_aaa49c3aa5b6_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六条（节选）　居（村）民委员会负责指导业主大会、业主委员会依法开展业主自治管理，
分工和事项分别核对
-/
def check_8eaa158c8689_6 : Rule :=
  ⟨"居（村）民委员会", "", .responsible, none, "指导业主大会、业主委员会依法开展业主自治管理"⟩
theorem rule_8eaa158c8689_6 (e : Evidence) :
    review check_8eaa158c8689_6 e = .matched ↔ confirmed check_8eaa158c8689_6 e :=
  matched_iff check_8eaa158c8689_6 e
example : tests check_8eaa158c8689_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三条（节选）　市人民代表大会常务委员会预算工作机构协助市人民代表大会财政经济委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作；
分工和事项分别核对
-/
def check_b6efe121ab1a_3 : Rule :=
  ⟨"市人民代表大会常务委员会预算工作机构", "", .assist, none, "市人民代表大会财政经济委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作"⟩
theorem rule_b6efe121ab1a_3 (e : Evidence) :
    review check_b6efe121ab1a_3 e = .matched ↔ confirmed check_b6efe121ab1a_3 e :=
  matched_iff check_b6efe121ab1a_3 e
example : tests check_b6efe121ab1a_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
