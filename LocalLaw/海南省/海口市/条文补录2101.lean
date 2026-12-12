import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第九条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_7088bbed4a44_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_7088bbed4a44_9 (e : Evidence) :
    review check_7088bbed4a44_9 e = .allowed ↔ established check_7088bbed4a44_9 e :=
  established_iff check_7088bbed4a44_9 e
example : tests check_7088bbed4a44_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十九条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_7088bbed4a44_19 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_7088bbed4a44_19 (e : Evidence) :
    review check_7088bbed4a44_19 e = .allowed ↔ established check_7088bbed4a44_19 e :=
  established_iff check_7088bbed4a44_19 e
example : tests check_7088bbed4a44_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第二十一条（节选）　镇人民政府、村民委员会可以聘请义务监督员，从事农村人居环境整治的宣传教育、巡查、违法行为劝阻等工作。
许可条件与完整事项
-/
def check_11d69a996a9d_21 : Rule := ⟨.may, none, some "镇人民政府、村民委员会", .none, "聘请义务监督员，从事农村人居环境整治的宣传教育、巡查、违法行为劝阻等工作"⟩
theorem rule_11d69a996a9d_21 (e : Evidence) :
    review check_11d69a996a9d_21 e = .allowed ↔ established check_11d69a996a9d_21 e :=
  established_iff check_11d69a996a9d_21 e
example : tests check_11d69a996a9d_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十二条（节选）　主任会议根据实际情况，可以对立法规划进行部分调整和对年度立法计划进行调整。
许可条件与完整事项
-/
def check_8857ef91bd5b_12 : Rule := ⟨.may, some "主任会议根据实际情况", none, .none, "对立法规划进行部分调整和对年度立法计划进行调整"⟩
theorem rule_8857ef91bd5b_12 (e : Evidence) :
    review check_8857ef91bd5b_12 e = .allowed ↔ established check_8857ef91bd5b_12 e :=
  established_iff check_8857ef91bd5b_12 e
example : tests check_8857ef91bd5b_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十九条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会可以向市人大常委会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_8857ef91bd5b_49 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会", .none, "向市人大常委会提出地方性法规解释要求"⟩
theorem rule_8857ef91bd5b_49 (e : Evidence) :
    review check_8857ef91bd5b_49 e = .allowed ↔ established check_8857ef91bd5b_49 e :=
  established_iff check_8857ef91bd5b_49 e
example : tests check_8857ef91bd5b_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第七十条（节选）　居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的，有权予以制止，并及时向城乡规划主管部门、镇人民政府报告。
行使条件与完整事项
-/
def check_bfbbf9ab7d58_70 : Rule := ⟨.right, some "居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的", none, .none, "予以制止，并及时向城乡规划主管部门、镇人民政府报告"⟩
theorem rule_bfbbf9ab7d58_70 (e : Evidence) :
    review check_bfbbf9ab7d58_70 e = .entitled ↔ established check_bfbbf9ab7d58_70 e :=
  established_iff check_bfbbf9ab7d58_70 e
example : tests check_bfbbf9ab7d58_70 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十九条（节选）　市人民政府可以根据城市容貌管理的需要，制定本规定的实施细则。
许可条件与依据
-/
def check_383742da7f32_39 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市容貌管理的需要", "制定本规定的实施细则"⟩
theorem rule_383742da7f32_39 (e : Evidence) :
    review check_383742da7f32_39 e = .allowed ↔ established check_383742da7f32_39 e :=
  established_iff check_383742da7f32_39 e
example : tests check_383742da7f32_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十一条（节选）　志愿服务组织可以根据志愿服务实际需要和自身条件，为志愿者办理相应的保险。
许可条件与依据
-/
def check_fd2b0c6a2d57_21 : Rule := ⟨.may, none, some "志愿服务组织", .basis "根据志愿服务实际需要和自身条件", "为志愿者办理相应的保险"⟩
theorem rule_fd2b0c6a2d57_21 (e : Evidence) :
    review check_fd2b0c6a2d57_21 e = .allowed ↔ established check_fd2b0c6a2d57_21 e :=
  established_iff check_fd2b0c6a2d57_21 e
example : tests check_fd2b0c6a2d57_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第五条（节选）　房地产中介服务机构和人员可以依法组织行业协会，对房地产中介服务行业的经营服务进行自律监督；
许可条件与完整事项
-/
def check_30a32e3b248e_5 : Rule := ⟨.may, none, some "房地产中介服务机构和人员", .none, "依法组织行业协会，对房地产中介服务行业的经营服务进行自律监督"⟩
theorem rule_30a32e3b248e_5 (e : Evidence) :
    review check_30a32e3b248e_5 e = .allowed ↔ established check_30a32e3b248e_5 e :=
  established_iff check_30a32e3b248e_5 e
example : tests check_30a32e3b248e_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十五条（节选）　市人民政府可以根据道路和交通流量等情况，按照公开、公平、公正的原则制定具体办法，向社会公布后实施。
许可条件与依据
-/
def check_c6156c519629_15 : Rule := ⟨.may, none, some "市人民政府", .basis "根据道路和交通流量等情况", "按照公开、公平、公正的原则制定具体办法，向社会公布后实施"⟩
theorem rule_c6156c519629_15 (e : Evidence) :
    review check_c6156c519629_15 e = .allowed ↔ established check_c6156c519629_15 e :=
  established_iff check_c6156c519629_15 e
example : tests check_c6156c519629_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第十九条（节选）　市、区人民政府可以根据本行政区域旧住宅区改造和老旧电梯安全管理的需要，建立电梯修理、改造、更新经费筹措机制。
许可条件与依据
-/
def check_fd313632330b_19 : Rule := ⟨.may, none, some "市、区人民政府", .basis "根据本行政区域旧住宅区改造和老旧电梯安全管理的需要", "建立电梯修理、改造、更新经费筹措机制"⟩
theorem rule_fd313632330b_19 (e : Evidence) :
    review check_fd313632330b_19 e = .allowed ↔ established check_fd313632330b_19 e :=
  established_iff check_fd313632330b_19 e
example : tests check_fd313632330b_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十二条（节选）　市人民政府可以依法采取弹性年期、先租后让、租让结合、招挂结合等方式供应土地，保障本市重点产业科技创新项目用地需求。
许可条件与完整事项
-/
def check_199af14e04bf_22 : Rule := ⟨.may, none, some "市人民政府", .none, "依法采取弹性年期、先租后让、租让结合、招挂结合等方式供应土地，保障本市重点产业科技创新项目用地需求"⟩
theorem rule_199af14e04bf_22 (e : Evidence) :
    review check_199af14e04bf_22 e = .allowed ↔ established check_199af14e04bf_22 e :=
  established_iff check_199af14e04bf_22 e
example : tests check_199af14e04bf_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第二十条（节选）　沿河镇人民政府、街道办事处可以聘请义务监督员，从事美舍河保护管理的宣传教育、巡查、违法行为劝阻等工作。
许可条件与完整事项
-/
def check_c31ffc7ce71c_20 : Rule := ⟨.may, none, some "沿河镇人民政府、街道办事处", .none, "聘请义务监督员，从事美舍河保护管理的宣传教育、巡查、违法行为劝阻等工作"⟩
theorem rule_c31ffc7ce71c_20 (e : Evidence) :
    review check_c31ffc7ce71c_20 e = .allowed ↔ established check_c31ffc7ce71c_20 e :=
  established_iff check_c31ffc7ce71c_20 e
example : tests check_c31ffc7ce71c_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
