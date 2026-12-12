import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十四条（节选）　非政府投资的重大公共基础性信息化工程或信息安全工程，建设单位应当自竣工之日起三个月内将设计和施工方案报市或县（市）、区信息化行政部门备案。
登记备案要求
-/
def check_ee8ab006d478_14 : Rule := ⟨"非政府投资的重大公共基础性信息化工程或信息安全工程，建设单位", none, "自竣工之日起三个月内将设计和施工方案报市或县（市）、区信息化行政部门", none, .register, "备案", ""⟩
theorem rule_ee8ab006d478_14 (e : Evidence) :
    review check_ee8ab006d478_14 e = .missing ↔ gap check_ee8ab006d478_14 e :=
  gap_iff check_ee8ab006d478_14 e
example : tests check_ee8ab006d478_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第四条（节选）　区县（市）人民政府应当将重点管理区的具体范围及时向社会公布。
公示公开要求
-/
def check_7b35da58f37a_4 : Rule := ⟨"区县（市）人民政府", none, "将重点管理区的具体范围及时", some "向社会", .publish, "公布", ""⟩
theorem rule_7b35da58f37a_4 (e : Evidence) :
    review check_7b35da58f37a_4 e = .missing ↔ gap check_7b35da58f37a_4 e :=
  gap_iff check_7b35da58f37a_4 e
example : tests check_7b35da58f37a_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十条（节选）　宗教活动场所所有的房屋和使用的土地等不动产，应当依法向县级以上地方人民政府不动产登记机构申请不动产登记，
登记备案要求
-/
def check_674c77bc9eb8_20 : Rule := ⟨"宗教活动场所所有的房屋和使用的土地等不动产，", some "依法", "向县级以上地方人民政府不动产登记机构申请不动产", none, .register, "登记", ""⟩
theorem rule_674c77bc9eb8_20 (e : Evidence) :
    review check_674c77bc9eb8_20 e = .missing ↔ gap check_674c77bc9eb8_20 e :=
  gap_iff check_674c77bc9eb8_20 e
example : tests check_674c77bc9eb8_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十条（节选）　聘请的工会劳动保障法律监督员应当报上一级工会备案。
登记备案要求
-/
def check_832f856add25_10 : Rule := ⟨"聘请的工会劳动保障法律监督员", none, "报上一级工会", none, .register, "备案", ""⟩
theorem rule_832f856add25_10 (e : Evidence) :
    review check_832f856add25_10 e = .missing ↔ gap check_832f856add25_10 e :=
  gap_iff check_832f856add25_10 e
example : tests check_832f856add25_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三十四条（节选）　设置大型户外广告设施的,还应当提交具备相应资质的专业设计机构出具的结构设计图、施工说明书和施工结构图。
报告报送要求
-/
def check_df9634484fae_34 : Rule := ⟨"设置大型户外广告设施的,还", none, "", none, .report, "提交", "具备相应资质的专业设计机构出具的结构设计图、施工说明书和施工结构图"⟩
theorem rule_df9634484fae_34 (e : Evidence) :
    review check_df9634484fae_34 e = .missing ↔ gap check_df9634484fae_34 e :=
  gap_iff check_df9634484fae_34 e
example : tests check_df9634484fae_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十九条（节选）　河道管理信息应当向社会公开，
公示公开要求
-/
def check_4b613b7f200e_29 : Rule := ⟨"河道管理信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_4b613b7f200e_29 (e : Evidence) :
    review check_4b613b7f200e_29 e = .missing ↔ gap check_4b613b7f200e_29 e :=
  gap_iff check_4b613b7f200e_29 e
example : tests check_4b613b7f200e_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十条（节选）　市和区县（市）环境保护主管部门和其他负有环境保护监督管理职责的部门应当依法公开环境信息，
公示公开要求
-/
def check_2acdb610d04e_10 : Rule := ⟨"市和区县（市）环境保护主管部门和其他负有环境保护监督管理职责的部门", some "依法", "", none, .publish, "公开", "环境信息"⟩
theorem rule_2acdb610d04e_10 (e : Evidence) :
    review check_2acdb610d04e_10 e = .missing ↔ gap check_2acdb610d04e_10 e :=
  gap_iff check_2acdb610d04e_10 e
example : tests check_2acdb610d04e_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者应当向环境保护主管部门备案，
登记备案要求
-/
def check_2acdb610d04e_21 : Rule := ⟨"企业事业单位和其他生产经营者", none, "向环境保护主管部门", none, .register, "备案", ""⟩
theorem rule_2acdb610d04e_21 (e : Evidence) :
    review check_2acdb610d04e_21 e = .missing ↔ gap check_2acdb610d04e_21 e :=
  gap_iff check_2acdb610d04e_21 e
example : tests check_2acdb610d04e_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十三条（节选）　市和区（县、市）人民政府及其有关部门、镇（乡）人民政府、街道办事处应当依法公开政务信息，
公示公开要求
-/
def check_ad1ef6f1b9bd_13 : Rule := ⟨"市和区（县、市）人民政府及其有关部门、镇（乡）人民政府、街道办事处", some "依法", "", none, .publish, "公开", "政务信息"⟩
theorem rule_ad1ef6f1b9bd_13 (e : Evidence) :
    review check_ad1ef6f1b9bd_13 e = .missing ↔ gap check_ad1ef6f1b9bd_13 e :=
  gap_iff check_ad1ef6f1b9bd_13 e
example : tests check_ad1ef6f1b9bd_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十条（节选）　销售者向消费者出具的销售凭证中应当载明车辆的生产厂家、品牌、型号、车架编号、电机号码等事项。
登记备案要求
-/
def check_019cb12078a6_10 : Rule := ⟨"销售者向消费者出具的销售凭证中", none, "", none, .register, "载明", "车辆的生产厂家、品牌、型号、车架编号、电机号码等事项"⟩
theorem rule_019cb12078a6_10 (e : Evidence) :
    review check_019cb12078a6_10 e = .missing ↔ gap check_019cb12078a6_10 e :=
  gap_iff check_019cb12078a6_10 e
example : tests check_019cb12078a6_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
