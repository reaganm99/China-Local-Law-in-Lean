import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四条（节选）　试验区应当坚持简政放权、放管结合、优化服务的原则，
并列原则核对
-/
def check_7fc69fc23cde_4 : Rule := ⟨.principles, "试验区", "坚持", "简政放权", ["放管结合", "优化服务"]⟩
theorem rule_7fc69fc23cde_4 (e : Evidence) :
    review check_7fc69fc23cde_4 e = .unmet ↔ gap check_7fc69fc23cde_4 e :=
  gap_iff check_7fc69fc23cde_4 e
example : tests check_7fc69fc23cde_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第十二条（节选）　专业技术人员每年参加继续教育的累计时间应当符合国家有关规定。
规定要求核对
-/
def check_f57fb986f099_12 : Rule := ⟨.provisions, "专业技术人员每年参加继续教育的累计时间", "符合", "国家有关规定", []⟩
theorem rule_f57fb986f099_12 (e : Evidence) :
    review check_f57fb986f099_12 e = .unmet ↔ gap check_f57fb986f099_12 e :=
  gap_iff check_f57fb986f099_12 e
example : tests check_f57fb986f099_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三条（节选）　专利促进工作应当遵循激励创造、有效运用、科学管理、合理保护的原则，
并列原则核对
-/
def check_7a93a91a588b_3 : Rule := ⟨.principles, "专利促进工作", "遵循", "激励创造", ["有效运用", "科学管理", "合理保护"]⟩
theorem rule_7a93a91a588b_3 (e : Evidence) :
    review check_7a93a91a588b_3 e = .unmet ↔ gap check_7a93a91a588b_3 e :=
  gap_iff check_7a93a91a588b_3 e
example : tests check_7a93a91a588b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第二十七条（节选）　中药材的繁育应当遵循科学的种植养殖标准，
标准规范核对
-/
def check_ce5961234a58_27 : Rule := ⟨.technical, "中药材的繁育", "遵循", "科学的种植养殖标准", []⟩
theorem rule_ce5961234a58_27 (e : Evidence) :
    review check_ce5961234a58_27 e = .unmet ↔ gap check_ce5961234a58_27 e :=
  gap_iff check_ce5961234a58_27 e
example : tests check_ce5961234a58_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第七十三条（节选）　县级以上地方人民政府应当坚持取之于农、主要用之于农的原则，
并列原则核对
-/
def check_5137605e8517_73 : Rule := ⟨.principles, "县级以上地方人民政府", "坚持", "取之于农", ["主要用之于农"]⟩
theorem rule_5137605e8517_73 (e : Evidence) :
    review check_5137605e8517_73 e = .unmet ↔ gap check_5137605e8517_73 e :=
  gap_iff check_5137605e8517_73 e
example : tests check_5137605e8517_73 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第九条（节选）　从业单位及其从业人员应当遵守交通建设工程质量和安全生产法律、法规、规章等规定，
规定要求核对
-/
def check_9b3bd28c1598_9 : Rule := ⟨.provisions, "从业单位及其从业人员", "遵守", "交通建设工程质量和安全生产法律、法规、规章等规定", []⟩
theorem rule_9b3bd28c1598_9 (e : Evidence) :
    review check_9b3bd28c1598_9 e = .unmet ↔ gap check_9b3bd28c1598_9 e :=
  gap_iff check_9b3bd28c1598_9 e
example : tests check_9b3bd28c1598_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十九条（节选）　举办大型现场招聘会，应当符合《大型群众性活动安全管理条例》等法律法规的规定。
规定要求核对
-/
def check_4ca68e2d3199_39 : Rule := ⟨.provisions, "举办大型现场招聘会，", "符合", "《大型群众性活动安全管理条例》等法律法规的规定", []⟩
theorem rule_4ca68e2d3199_39 (e : Evidence) :
    review check_4ca68e2d3199_39 e = .unmet ↔ gap check_4ca68e2d3199_39 e :=
  gap_iff check_4ca68e2d3199_39 e
example : tests check_4ca68e2d3199_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第二十三条（节选）　单位治安保卫人员的职业健康保障，应当符合国家和省有关标准。
标准规范核对
-/
def check_dfb792b14ae0_23 : Rule := ⟨.technical, "单位治安保卫人员的职业健康保障，", "符合", "国家和省有关标准", []⟩
theorem rule_dfb792b14ae0_23 (e : Evidence) :
    review check_dfb792b14ae0_23 e = .unmet ↔ gap check_dfb792b14ae0_23 e :=
  gap_iff check_dfb792b14ae0_23 e
example : tests check_dfb792b14ae0_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第三条（节选）　企业实行民主管理，应当坚持有利于保障职工合法权益、有利于企业发展的原则。
并列原则核对
-/
def check_ae37a3ab3520_3 : Rule := ⟨.principles, "企业实行民主管理，", "坚持", "有利于保障职工合法权益", ["有利于企业发展"]⟩
theorem rule_ae37a3ab3520_3 (e : Evidence) :
    review check_ae37a3ab3520_3 e = .unmet ↔ gap check_ae37a3ab3520_3 e :=
  gap_iff check_ae37a3ab3520_3 e
example : tests check_ae37a3ab3520_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第二十一条（节选）　评选工作应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_3a6dba065945_21 : Rule := ⟨.principles, "评选工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_3a6dba065945_21 (e : Evidence) :
    review check_3a6dba065945_21 e = .unmet ↔ gap check_3a6dba065945_21 e :=
  gap_iff check_3a6dba065945_21 e
example : tests check_3a6dba065945_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十四条（节选）　科技成果转化专业服务机构从事科技成果转化服务，应当遵循公正、客观的原则，
并列原则核对
-/
def check_dffa907e08c8_34 : Rule := ⟨.principles, "科技成果转化专业服务机构从事科技成果转化服务，", "遵循", "公正", ["客观"]⟩
theorem rule_dffa907e08c8_34 (e : Evidence) :
    review check_dffa907e08c8_34 e = .unmet ↔ gap check_dffa907e08c8_34 e :=
  gap_iff check_dffa907e08c8_34 e
example : tests check_dffa907e08c8_34 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十九条（节选）　吴江区国土空间详细规划、国土空间相关专项规划应当符合示范区国土空间总体规划。
规划方案核对
-/
def check_49cd1e9671ef_19 : Rule := ⟨.planning, "吴江区国土空间详细规划、国土空间相关专项规划", "符合", "示范区国土空间总体规划", []⟩
theorem rule_49cd1e9671ef_19 (e : Evidence) :
    review check_49cd1e9671ef_19 e = .unmet ↔ gap check_49cd1e9671ef_19 e :=
  gap_iff check_49cd1e9671ef_19 e
example : tests check_49cd1e9671ef_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十一条（节选）　台湾同胞投资者在本省投资应当符合国家和本省的产业政策、投资导向要求，
规定要求核对
-/
def check_0ceedc21338d_11 : Rule := ⟨.provisions, "台湾同胞投资者在本省投资", "符合", "国家和本省的产业政策、投资导向要求", []⟩
theorem rule_0ceedc21338d_11 (e : Evidence) :
    review check_0ceedc21338d_11 e = .unmet ↔ gap check_0ceedc21338d_11 e :=
  gap_iff check_0ceedc21338d_11 e
example : tests check_0ceedc21338d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第四条（节选）　保障和促进宜兴陶瓷高质量发展，应当坚持规划引领、统筹推进、保护优先、强化传承、合理利用、创新发展的原则。
并列原则核对
-/
def check_31fb58e69907_4 : Rule := ⟨.principles, "保障和促进宜兴陶瓷高质量发展，", "坚持", "规划引领", ["统筹推进", "保护优先", "强化传承", "合理利用", "创新发展"]⟩
theorem rule_31fb58e69907_4 (e : Evidence) :
    review check_31fb58e69907_4 e = .unmet ↔ gap check_31fb58e69907_4 e :=
  gap_iff check_31fb58e69907_4 e
example : tests check_31fb58e69907_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第十六条（节选）　全民健身设施应当符合保障人体健康、人身财产安全的标准，
标准规范核对
-/
def check_1e18a7c7c51a_16 : Rule := ⟨.technical, "全民健身设施", "符合", "保障人体健康、人身财产安全的标准", []⟩
theorem rule_1e18a7c7c51a_16 (e : Evidence) :
    review check_1e18a7c7c51a_16 e = .unmet ↔ gap check_1e18a7c7c51a_16 e :=
  gap_iff check_1e18a7c7c51a_16 e
example : tests check_1e18a7c7c51a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十二条（节选）　公共图书馆建设应当符合相关法律法规、国家有关建设标准和建筑设计规范。
标准规范核对
-/
def check_4e288de2f90d_12 : Rule := ⟨.technical, "公共图书馆建设", "符合", "相关法律法规、国家有关建设标准和建筑设计规范", []⟩
theorem rule_4e288de2f90d_12 (e : Evidence) :
    review check_4e288de2f90d_12 e = .unmet ↔ gap check_4e288de2f90d_12 e :=
  gap_iff check_4e288de2f90d_12 e
example : tests check_4e288de2f90d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十八条（节选）　文献信息的收集和使用应当遵守有关法律、行政法规的规定。
规定要求核对
-/
def check_4e288de2f90d_18 : Rule := ⟨.provisions, "文献信息的收集和使用", "遵守", "有关法律、行政法规的规定", []⟩
theorem rule_4e288de2f90d_18 (e : Evidence) :
    review check_4e288de2f90d_18 e = .unmet ↔ gap check_4e288de2f90d_18 e :=
  gap_iff check_4e288de2f90d_18 e
example : tests check_4e288de2f90d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十五条（节选）　对古籍的安全管理，还应当遵守文物保护等法律、法规规定。
规定要求核对
-/
def check_4e288de2f90d_45 : Rule := ⟨.provisions, "对古籍的安全管理，还", "遵守", "文物保护等法律、法规规定", []⟩
theorem rule_4e288de2f90d_45 (e : Evidence) :
    review check_4e288de2f90d_45 e = .unmet ↔ gap check_4e288de2f90d_45 e :=
  gap_iff check_4e288de2f90d_45 e
example : tests check_4e288de2f90d_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第十九条（节选）　公共法律服务热线平台、网络平台应当符合相关无障碍设计标准，
标准规范核对
-/
def check_0c30386814eb_19 : Rule := ⟨.technical, "公共法律服务热线平台、网络平台", "符合", "相关无障碍设计标准", []⟩
theorem rule_0c30386814eb_19 (e : Evidence) :
    review check_0c30386814eb_19 e = .unmet ↔ gap check_0c30386814eb_19 e :=
  gap_iff check_0c30386814eb_19 e
example : tests check_0c30386814eb_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十二条（节选）　公证机构收取公证费，应当执行国务院和省人民政府价格主管部门会同有关部门制定的规定。
规定要求核对
-/
def check_0b7b3c3720a4_22 : Rule := ⟨.provisions, "公证机构收取公证费，", "执行", "国务院和省人民政府价格主管部门会同有关部门制定的规定", []⟩
theorem rule_0b7b3c3720a4_22 (e : Evidence) :
    review check_0b7b3c3720a4_22 e = .unmet ↔ gap check_0b7b3c3720a4_22 e :=
  gap_iff check_0b7b3c3720a4_22 e
example : tests check_0b7b3c3720a4_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第八条（节选）　公路规划应当符合国家公路总体规划要求，
规划方案核对
-/
def check_e1ae4f51926f_8 : Rule := ⟨.planning, "公路规划", "符合", "国家公路总体规划要求", []⟩
theorem rule_e1ae4f51926f_8 (e : Evidence) :
    review check_e1ae4f51926f_8 e = .unmet ↔ gap check_e1ae4f51926f_8 e :=
  gap_iff check_e1ae4f51926f_8 e
example : tests check_e1ae4f51926f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十条（节选）　编制公路建设用地计划应当符合国土空间规划，
规划方案核对
-/
def check_e1ae4f51926f_10 : Rule := ⟨.planning, "编制公路建设用地计划", "符合", "国土空间规划", []⟩
theorem rule_e1ae4f51926f_10 (e : Evidence) :
    review check_e1ae4f51926f_10 e = .unmet ↔ gap check_e1ae4f51926f_10 e :=
  gap_iff check_e1ae4f51926f_10 e
example : tests check_e1ae4f51926f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十二条（节选）　通过公路渡口的车辆和人员，应当遵守渡口管理的规定，
规定要求核对
-/
def check_e1ae4f51926f_42 : Rule := ⟨.provisions, "通过公路渡口的车辆和人员，", "遵守", "渡口管理的规定", []⟩
theorem rule_e1ae4f51926f_42 (e : Evidence) :
    review check_e1ae4f51926f_42 e = .unmet ↔ gap check_e1ae4f51926f_42 e :=
  gap_iff check_e1ae4f51926f_42 e
example : tests check_e1ae4f51926f_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十六条（节选）　设立收费公路应当符合法律、行政法规的规定。
规定要求核对
-/
def check_e1ae4f51926f_56 : Rule := ⟨.provisions, "设立收费公路", "符合", "法律、行政法规的规定", []⟩
theorem rule_e1ae4f51926f_56 (e : Evidence) :
    review check_e1ae4f51926f_56 e = .unmet ↔ gap check_e1ae4f51926f_56 e :=
  gap_iff check_e1ae4f51926f_56 e
example : tests check_e1ae4f51926f_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第七条（节选）　船舶结构和设备应当符合国家和省有关防污染规范、标准和要求。
规定要求核对
-/
def check_7881c7da7e2e_7 : Rule := ⟨.provisions, "船舶结构和设备", "符合", "国家和省有关防污染规范、标准和要求", []⟩
theorem rule_7881c7da7e2e_7 (e : Evidence) :
    review check_7881c7da7e2e_7 e = .unmet ↔ gap check_7881c7da7e2e_7 e :=
  gap_iff check_7881c7da7e2e_7 e
example : tests check_7881c7da7e2e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十七条（节选）　上道路行驶的拖拉机及其驾驶人应当遵守《中华人民共和国道路交通安全法》等法律、法规的有关规定。
规定要求核对
-/
def check_6b293e4f4efd_27 : Rule := ⟨.provisions, "上道路行驶的拖拉机及其驾驶人", "遵守", "《中华人民共和国道路交通安全法》等法律、法规的有关规定", []⟩
theorem rule_6b293e4f4efd_27 (e : Evidence) :
    review check_6b293e4f4efd_27 e = .unmet ↔ gap check_6b293e4f4efd_27 e :=
  gap_iff check_6b293e4f4efd_27 e
example : tests check_6b293e4f4efd_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十三条（节选）　储存、运输农产品应当遵守国家有关强制性标准以及其他农产品质量安全规定。
规定要求核对
-/
def check_712c51b3bf79_33 : Rule := ⟨.provisions, "储存、运输农产品", "遵守", "国家有关强制性标准以及其他农产品质量安全规定", []⟩
theorem rule_712c51b3bf79_33 (e : Evidence) :
    review check_712c51b3bf79_33 e = .unmet ↔ gap check_712c51b3bf79_33 e :=
  gap_iff check_712c51b3bf79_33 e
example : tests check_712c51b3bf79_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十一条（节选）　农村公路规划应当符合国土空间规划，
规划方案核对
-/
def check_d1053381eeca_11 : Rule := ⟨.planning, "农村公路规划", "符合", "国土空间规划", []⟩
theorem rule_d1053381eeca_11 (e : Evidence) :
    review check_d1053381eeca_11 e = .unmet ↔ gap check_d1053381eeca_11 e :=
  gap_iff check_d1053381eeca_11 e
example : tests check_d1053381eeca_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第五条（节选）　村规民约应当符合法律、法规和国家政策规定。
规定要求核对
-/
def check_39d80c234802_5 : Rule := ⟨.provisions, "村规民约", "符合", "法律、法规和国家政策规定", []⟩
theorem rule_39d80c234802_5 (e : Evidence) :
    review check_39d80c234802_5 e = .unmet ↔ gap check_39d80c234802_5 e :=
  gap_iff check_39d80c234802_5 e
example : tests check_39d80c234802_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十二条（节选）　农村水利工程建设应当符合农村水利专项规划，
规划方案核对
-/
def check_f9e081984c0b_12 : Rule := ⟨.planning, "农村水利工程建设", "符合", "农村水利专项规划", []⟩
theorem rule_f9e081984c0b_12 (e : Evidence) :
    review check_f9e081984c0b_12 e = .unmet ↔ gap check_f9e081984c0b_12 e :=
  gap_iff check_f9e081984c0b_12 e
example : tests check_f9e081984c0b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十条（节选）　农村集体经济组织成员应当遵守法律、法规、规章和章程，
规定要求核对
-/
def check_59d375b99fa9_20 : Rule := ⟨.provisions, "农村集体经济组织成员", "遵守", "法律、法规、规章和章程", []⟩
theorem rule_59d375b99fa9_20 (e : Evidence) :
    review check_59d375b99fa9_20 e = .unmet ↔ gap check_59d375b99fa9_20 e :=
  gap_iff check_59d375b99fa9_20 e
example : tests check_59d375b99fa9_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十一条（节选）　农民专业合作社成员的出资方式应当符合法律、行政法规的规定。
规定要求核对
-/
def check_fdf7ffda665f_11 : Rule := ⟨.provisions, "农民专业合作社成员的出资方式", "符合", "法律、行政法规的规定", []⟩
theorem rule_fdf7ffda665f_11 (e : Evidence) :
    review check_fdf7ffda665f_11 e = .unmet ↔ gap check_fdf7ffda665f_11 e :=
  gap_iff check_fdf7ffda665f_11 e
example : tests check_fdf7ffda665f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十四条（节选）　医疗保障基金使用应当符合国家规定的支付范围和省规定的支付项目、标准，
标准规范核对
-/
def check_270edf5e71bd_34 : Rule := ⟨.technical, "医疗保障基金使用", "符合", "国家规定的支付范围和省规定的支付项目、标准", []⟩
theorem rule_270edf5e71bd_34 (e : Evidence) :
    review check_270edf5e71bd_34 e = .unmet ↔ gap check_270edf5e71bd_34 e :=
  gap_iff check_270edf5e71bd_34 e
example : tests check_270edf5e71bd_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第十一条（节选）　医疗机构应当执行药品、医疗服务项目价格管理规定，
规定要求核对
-/
def check_140d761491b5_11 : Rule := ⟨.provisions, "医疗机构", "执行", "药品、医疗服务项目价格管理规定", []⟩
theorem rule_140d761491b5_11 (e : Evidence) :
    review check_140d761491b5_11 e = .unmet ↔ gap check_140d761491b5_11 e :=
  gap_iff check_140d761491b5_11 e
example : tests check_140d761491b5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第四条（节选）　历史文化名城、名镇和历史文化保护区的保护应当坚持统筹规划、有效保护、合理利用、科学管理的原则，
并列原则核对
-/
def check_2890a8c09f0c_4 : Rule := ⟨.principles, "历史文化名城、名镇和历史文化保护区的保护", "坚持", "统筹规划", ["有效保护", "合理利用", "科学管理"]⟩
theorem rule_2890a8c09f0c_4 (e : Evidence) :
    review check_2890a8c09f0c_4 e = .unmet ↔ gap check_2890a8c09f0c_4 e :=
  gap_iff check_2890a8c09f0c_4 e
example : tests check_2890a8c09f0c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十三条（节选）　历史文化名城、名镇和历史文化保护区内的土地利用和各项建设，应当符合保护规划的规定。
规划方案核对
-/
def check_2890a8c09f0c_23 : Rule := ⟨.planning, "历史文化名城、名镇和历史文化保护区内的土地利用和各项建设，", "符合", "保护规划的规定", []⟩
theorem rule_2890a8c09f0c_23 (e : Evidence) :
    review check_2890a8c09f0c_23 e = .unmet ↔ gap check_2890a8c09f0c_23 e :=
  gap_iff check_2890a8c09f0c_23 e
example : tests check_2890a8c09f0c_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第二十三条（节选）　县级以上地方人民政府以及有关部门应当遵守发展规划以及专项规划、区域规划，
规划方案核对
-/
def check_e55bd150b552_23 : Rule := ⟨.planning, "县级以上地方人民政府以及有关部门", "遵守", "发展规划以及专项规划、区域规划", []⟩
theorem rule_e55bd150b552_23 (e : Evidence) :
    review check_e55bd150b552_23 e = .unmet ↔ gap check_e55bd150b552_23 e :=
  gap_iff check_e55bd150b552_23 e
example : tests check_e55bd150b552_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第四条（节选）　司法鉴定应当遵循客观、公正、科学的原则。
并列原则核对
-/
def check_8fa0cd95c18d_4 : Rule := ⟨.principles, "司法鉴定", "遵循", "客观", ["公正", "科学"]⟩
theorem rule_8fa0cd95c18d_4 (e : Evidence) :
    review check_8fa0cd95c18d_4 e = .unmet ↔ gap check_8fa0cd95c18d_4 e :=
  gap_iff check_8fa0cd95c18d_4 e
example : tests check_8fa0cd95c18d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十五条（节选）　确定社会科学基金资助项目，应当坚持宏观引导、自主申请、平等竞争、同行评审、择优支持的原则。
并列原则核对
-/
def check_2d0a2d9c3018_35 : Rule := ⟨.principles, "确定社会科学基金资助项目，", "坚持", "宏观引导", ["自主申请", "平等竞争", "同行评审", "择优支持"]⟩
theorem rule_2d0a2d9c3018_35 (e : Evidence) :
    review check_2d0a2d9c3018_35 e = .unmet ↔ gap check_2d0a2d9c3018_35 e :=
  gap_iff check_2d0a2d9c3018_35 e
example : tests check_2d0a2d9c3018_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三条（节选）　固体废物污染环境防治应当遵循减量化、资源化、无害化和污染担责的原则。
并列原则核对
-/
def check_b3896a6eb331_3 : Rule := ⟨.principles, "固体废物污染环境防治", "遵循", "减量化", ["资源化", "无害化和污染担责"]⟩
theorem rule_b3896a6eb331_3 (e : Evidence) :
    review check_b3896a6eb331_3 e = .unmet ↔ gap check_b3896a6eb331_3 e :=
  gap_iff check_b3896a6eb331_3 e
example : tests check_b3896a6eb331_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十三条（节选）　利用、处置工业废水处理产生的污泥应当符合国家和省有关规定。
规定要求核对
-/
def check_b3896a6eb331_23 : Rule := ⟨.provisions, "利用、处置工业废水处理产生的污泥", "符合", "国家和省有关规定", []⟩
theorem rule_b3896a6eb331_23 (e : Evidence) :
    review check_b3896a6eb331_23 e = .unmet ↔ gap check_b3896a6eb331_23 e :=
  gap_iff check_b3896a6eb331_23 e
example : tests check_b3896a6eb331_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十条（节选）　农村村民建住宅，应当符合国土空间规划，
规划方案核对
-/
def check_9ab3ca9b6267_60 : Rule := ⟨.planning, "农村村民建住宅，", "符合", "国土空间规划", []⟩
theorem rule_9ab3ca9b6267_60 (e : Evidence) :
    review check_9ab3ca9b6267_60 e = .unmet ↔ gap check_9ab3ca9b6267_60 e :=
  gap_iff check_9ab3ca9b6267_60 e
example : tests check_9ab3ca9b6267_60 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十二条（节选）　开发利用地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_9ab3ca9b6267_62 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_9ab3ca9b6267_62 (e : Evidence) :
    review check_9ab3ca9b6267_62 e = .unmet ↔ gap check_9ab3ca9b6267_62 e :=
  gap_iff check_9ab3ca9b6267_62 e
example : tests check_9ab3ca9b6267_62 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十三条（节选）　土地开发利用应当符合土壤环境质量要求，
标准规范核对
-/
def check_0a2b1f5bf235_43 : Rule := ⟨.technical, "土地开发利用", "符合", "土壤环境质量要求", []⟩
theorem rule_0a2b1f5bf235_43 (e : Evidence) :
    review check_0a2b1f5bf235_43 e = .unmet ↔ gap check_0a2b1f5bf235_43 e :=
  gap_iff check_0a2b1f5bf235_43 e
example : tests check_0a2b1f5bf235_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第八条（节选）　地名的命名、更名应当遵守法律、行政法规规定的命名规则和国家、省有关规定，
规定要求核对
-/
def check_fb58d434371f_8 : Rule := ⟨.provisions, "地名的命名、更名", "遵守", "法律、行政法规规定的命名规则和国家、省有关规定", []⟩
theorem rule_fb58d434371f_8 (e : Evidence) :
    review check_fb58d434371f_8 e = .unmet ↔ gap check_fb58d434371f_8 e :=
  gap_iff check_fb58d434371f_8 e
example : tests check_fb58d434371f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第二十条（节选）　地名标志的设置应当符合国家标准和规范要求。
规定要求核对
-/
def check_fb58d434371f_20 : Rule := ⟨.provisions, "地名标志的设置", "符合", "国家标准和规范要求", []⟩
theorem rule_fb58d434371f_20 (e : Evidence) :
    review check_fb58d434371f_20 e = .unmet ↔ gap check_fb58d434371f_20 e :=
  gap_iff check_fb58d434371f_20 e
example : tests check_fb58d434371f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三条（节选）　地方金融工作应当遵循安全审慎、规范有序、创新发展的原则，
并列原则核对
-/
def check_76758f2bcbd7_3 : Rule := ⟨.principles, "地方金融工作", "遵循", "安全审慎", ["规范有序", "创新发展"]⟩
theorem rule_76758f2bcbd7_3 (e : Evidence) :
    review check_76758f2bcbd7_3 e = .unmet ↔ gap check_76758f2bcbd7_3 e :=
  gap_iff check_76758f2bcbd7_3 e
example : tests check_76758f2bcbd7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十八条（节选）　在地质遗迹保护区内从事参观、旅游、科学研究、教学实习以及标本、化石采集等活动，应当遵守国家有关规定。
规定要求核对
-/
def check_e47db444bd04_28 : Rule := ⟨.provisions, "在地质遗迹保护区内从事参观、旅游、科学研究、教学实习以及标本、化石采集等活动，", "遵守", "国家有关规定", []⟩
theorem rule_e47db444bd04_28 (e : Evidence) :
    review check_e47db444bd04_28 e = .unmet ↔ gap check_e47db444bd04_28 e :=
  gap_iff check_e47db444bd04_28 e
example : tests check_e47db444bd04_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十七条（节选）　二次供水设施的设计应当符合国家和地方二次供水设施卫生规范、二次供水工程技术规程。
标准规范核对
-/
def check_447d787a3cf1_17 : Rule := ⟨.technical, "二次供水设施的设计", "符合", "国家和地方二次供水设施卫生规范、二次供水工程技术规程", []⟩
theorem rule_447d787a3cf1_17 (e : Evidence) :
    review check_447d787a3cf1_17 e = .unmet ↔ gap check_447d787a3cf1_17 e :=
  gap_iff check_447d787a3cf1_17 e
example : tests check_447d787a3cf1_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第三十八条（节选）　城乡供水价格的确定，应当遵循覆盖成本、合理收益、公平负担的原则，
并列原则核对
-/
def check_447d787a3cf1_38 : Rule := ⟨.principles, "城乡供水价格的确定，", "遵循", "覆盖成本", ["合理收益", "公平负担"]⟩
theorem rule_447d787a3cf1_38 (e : Evidence) :
    review check_447d787a3cf1_38 e = .unmet ↔ gap check_447d787a3cf1_38 e :=
  gap_iff check_447d787a3cf1_38 e
example : tests check_447d787a3cf1_38 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十一条（节选）　城市市容管理及其相关活动应当符合国家和省城市容貌有关标准，
标准规范核对
-/
def check_1761c1f1f33c_11 : Rule := ⟨.technical, "城市市容管理及其相关活动", "符合", "国家和省城市容貌有关标准", []⟩
theorem rule_1761c1f1f33c_11 (e : Evidence) :
    review check_1761c1f1f33c_11 e = .unmet ↔ gap check_1761c1f1f33c_11 e :=
  gap_iff check_1761c1f1f33c_11 e
example : tests check_1761c1f1f33c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十六条（节选）　利用建（构）筑物、广告设施以及道路、广场、绿地等设置景观照明设施的，应当遵循安全美观、节能环保的原则，
并列原则核对
-/
def check_1761c1f1f33c_26 : Rule := ⟨.principles, "利用建（构）筑物、广告设施以及道路、广场、绿地等设置景观照明设施的，", "遵循", "安全美观", ["节能环保"]⟩
theorem rule_1761c1f1f33c_26 (e : Evidence) :
    review check_1761c1f1f33c_26 e = .unmet ↔ gap check_1761c1f1f33c_26 e :=
  gap_iff check_1761c1f1f33c_26 e
example : tests check_1761c1f1f33c_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十条（节选）　生活垃圾分类收集设施设备的设置、摆放和标识应当符合国家和省相关要求。
规定要求核对
-/
def check_1761c1f1f33c_40 : Rule := ⟨.provisions, "生活垃圾分类收集设施设备的设置、摆放和标识", "符合", "国家和省相关要求", []⟩
theorem rule_1761c1f1f33c_40 (e : Evidence) :
    review check_1761c1f1f33c_40 e = .unmet ↔ gap check_1761c1f1f33c_40 e :=
  gap_iff check_1761c1f1f33c_40 e
example : tests check_1761c1f1f33c_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第四条（节选）　房地产交易应当遵循合法、公平、自愿和诚实信用的原则。
并列原则核对
-/
def check_6f9de4c4238f_4 : Rule := ⟨.principles, "房地产交易", "遵循", "合法", ["公平", "自愿和诚实信用"]⟩
theorem rule_6f9de4c4238f_4 (e : Evidence) :
    review check_6f9de4c4238f_4 e = .unmet ↔ gap check_6f9de4c4238f_4 e :=
  gap_iff check_6f9de4c4238f_4 e
example : tests check_6f9de4c4238f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十条（节选）　在太湖流域制定经济社会发展的有关规划和进行各类开发建设活动，应当符合太湖流域水污染防治规划。
规划方案核对
-/
def check_f5c26ac4078e_10 : Rule := ⟨.planning, "在太湖流域制定经济社会发展的有关规划和进行各类开发建设活动，", "符合", "太湖流域水污染防治规划", []⟩
theorem rule_f5c26ac4078e_10 (e : Evidence) :
    review check_f5c26ac4078e_10 e = .unmet ↔ gap check_f5c26ac4078e_10 e :=
  gap_iff check_f5c26ac4078e_10 e
example : tests check_f5c26ac4078e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十六条（节选）　太湖流域的水污染防治，还应当执行《中华人民共和国长江保护法》的有关规定。
规定要求核对
-/
def check_f5c26ac4078e_66 : Rule := ⟨.provisions, "太湖流域的水污染防治，还", "执行", "《中华人民共和国长江保护法》的有关规定", []⟩
theorem rule_f5c26ac4078e_66 (e : Evidence) :
    review check_f5c26ac4078e_66 e = .unmet ↔ gap check_f5c26ac4078e_66 e :=
  gap_iff check_f5c26ac4078e_66 e
example : tests check_f5c26ac4078e_66 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第九条（节选）　太湖风景名胜区详细规划应当符合总体规划，
规划方案核对
-/
def check_7cb34833cf75_9 : Rule := ⟨.planning, "太湖风景名胜区详细规划", "符合", "总体规划", []⟩
theorem rule_7cb34833cf75_9 (e : Evidence) :
    review check_7cb34833cf75_9 e = .unmet ↔ gap check_7cb34833cf75_9 e :=
  gap_iff check_7cb34833cf75_9 e
example : tests check_7cb34833cf75_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第六条（节选）　普通话和规范汉字的使用，应当符合国家颁布的国家通用语言文字的规范和标准。
标准规范核对
-/
def check_19eec91bc319_6 : Rule := ⟨.technical, "普通话和规范汉字的使用，", "符合", "国家颁布的国家通用语言文字的规范和标准", []⟩
theorem rule_19eec91bc319_6 (e : Evidence) :
    review check_19eec91bc319_6 e = .unmet ↔ gap check_19eec91bc319_6 e :=
  gap_iff check_19eec91bc319_6 e
example : tests check_19eec91bc319_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第九条（节选）　以汉语文出版的报纸、期刊、图书、音像制品、电子出版物等出版物应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_19eec91bc319_9 : Rule := ⟨.technical, "以汉语文出版的报纸、期刊、图书、音像制品、电子出版物等出版物", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_19eec91bc319_9 (e : Evidence) :
    review check_19eec91bc319_9 e = .unmet ↔ gap check_19eec91bc319_9 e :=
  gap_iff check_19eec91bc319_9 e
example : tests check_19eec91bc319_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二条（节选）　农民工工资支付还应当遵守国务院《保障农民工工资支付条例》等法律、法规的规定。
规定要求核对
-/
def check_3a48a7636af6_2 : Rule := ⟨.provisions, "农民工工资支付还", "遵守", "国务院《保障农民工工资支付条例》等法律、法规的规定", []⟩
theorem rule_3a48a7636af6_2 (e : Evidence) :
    review check_3a48a7636af6_2 e = .unmet ↔ gap check_3a48a7636af6_2 e :=
  gap_iff check_3a48a7636af6_2 e
example : tests check_3a48a7636af6_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第八条（节选）　广告中使用的数字、标点符号和计量单位等，应当符合国家标准和有关规定。
规定要求核对
-/
def check_48cf6f57df5d_8 : Rule := ⟨.provisions, "广告中使用的数字、标点符号和计量单位等，", "符合", "国家标准和有关规定", []⟩
theorem rule_48cf6f57df5d_8 (e : Evidence) :
    review check_48cf6f57df5d_8 e = .unmet ↔ gap check_48cf6f57df5d_8 e :=
  gap_iff check_48cf6f57df5d_8 e
example : tests check_48cf6f57df5d_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第九条（节选）　广告内容应当符合法律、法规规定，
规定要求核对
-/
def check_48cf6f57df5d_9 : Rule := ⟨.provisions, "广告内容", "符合", "法律、法规规定", []⟩
theorem rule_48cf6f57df5d_9 (e : Evidence) :
    review check_48cf6f57df5d_9 e = .unmet ↔ gap check_48cf6f57df5d_9 e :=
  gap_iff check_48cf6f57df5d_9 e
example : tests check_48cf6f57df5d_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十六条（节选）　保健食品广告应当符合法律、行政法规的规定。
规定要求核对
-/
def check_48cf6f57df5d_16 : Rule := ⟨.provisions, "保健食品广告", "符合", "法律、行政法规的规定", []⟩
theorem rule_48cf6f57df5d_16 (e : Evidence) :
    review check_48cf6f57df5d_16 e = .unmet ↔ gap check_48cf6f57df5d_16 e :=
  gap_iff check_48cf6f57df5d_16 e
example : tests check_48cf6f57df5d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第九条（节选）　设立广播电台、电视台，应当符合国家有关规定，
规定要求核对
-/
def check_5d84512d94fc_9 : Rule := ⟨.provisions, "设立广播电台、电视台，", "符合", "国家有关规定", []⟩
theorem rule_5d84512d94fc_9 (e : Evidence) :
    review check_5d84512d94fc_9 e = .unmet ↔ gap check_5d84512d94fc_9 e :=
  gap_iff check_5d84512d94fc_9 e
example : tests check_5d84512d94fc_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第五条（节选）　省、设区的市开发区总体发展规划应当符合本地区国民经济和社会发展规划、主体功能区规划、土地利用总体规划、城市总体规划、城镇体系规划和生态环境保护规划。
规划方案核对
-/
def check_4b9c0512a750_5 : Rule := ⟨.planning, "省、设区的市开发区总体发展规划", "符合", "本地区国民经济和社会发展规划、主体功能区规划、土地利用总体规划、城市总体规划、城镇体系规划和生态环境保护规划", []⟩
theorem rule_4b9c0512a750_5 (e : Evidence) :
    review check_4b9c0512a750_5 e = .unmet ↔ gap check_4b9c0512a750_5 e :=
  gap_iff check_4b9c0512a750_5 e
example : tests check_4b9c0512a750_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十二条（节选）　开发利用土地应当符合土地利用总体规划，
规划方案核对
-/
def check_e3de8dab7a2d_22 : Rule := ⟨.planning, "开发利用土地", "符合", "土地利用总体规划", []⟩
theorem rule_e3de8dab7a2d_22 (e : Evidence) :
    review check_e3de8dab7a2d_22 e = .unmet ↔ gap check_e3de8dab7a2d_22 e :=
  gap_iff check_e3de8dab7a2d_22 e
example : tests check_e3de8dab7a2d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十五条（节选）　公共建筑物室内温度调节应当符合国家和本省的规定。
规定要求核对
-/
def check_e3de8dab7a2d_25 : Rule := ⟨.provisions, "公共建筑物室内温度调节", "符合", "国家和本省的规定", []⟩
theorem rule_e3de8dab7a2d_25 (e : Evidence) :
    review check_e3de8dab7a2d_25 e = .unmet ↔ gap check_e3de8dab7a2d_25 e :=
  gap_iff check_e3de8dab7a2d_25 e
example : tests check_e3de8dab7a2d_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_1f012bf1d8d5_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_1f012bf1d8d5_3 (e : Evidence) :
    review check_1f012bf1d8d5_3 e = .unmet ↔ gap check_1f012bf1d8d5_3 e :=
  gap_iff check_1f012bf1d8d5_3 e
example : tests check_1f012bf1d8d5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第七条（节选）　各类电子招标投标交易系统以及相关软件和工具应当符合国家规定的技术标准规范，
规定要求核对
-/
def check_1f012bf1d8d5_7 : Rule := ⟨.provisions, "各类电子招标投标交易系统以及相关软件和工具", "符合", "国家规定的技术标准规范", []⟩
theorem rule_1f012bf1d8d5_7 (e : Evidence) :
    review check_1f012bf1d8d5_7 e = .unmet ↔ gap check_1f012bf1d8d5_7 e :=
  gap_iff check_1f012bf1d8d5_7 e
example : tests check_1f012bf1d8d5_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第九条（节选）　旅游发展规划应当符合主体功能区规划和上一级旅游发展规划。
规划方案核对
-/
def check_744ed1c0d3b9_9 : Rule := ⟨.planning, "旅游发展规划", "符合", "主体功能区规划和上一级旅游发展规划", []⟩
theorem rule_744ed1c0d3b9_9 (e : Evidence) :
    review check_744ed1c0d3b9_9 e = .unmet ↔ gap check_744ed1c0d3b9_9 e :=
  gap_iff check_744ed1c0d3b9_9 e
example : tests check_744ed1c0d3b9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第十一条（节选）　旅游资源开发应当符合旅游发展规划，
规划方案核对
-/
def check_744ed1c0d3b9_11 : Rule := ⟨.planning, "旅游资源开发", "符合", "旅游发展规划", []⟩
theorem rule_744ed1c0d3b9_11 (e : Evidence) :
    review check_744ed1c0d3b9_11 e = .unmet ↔ gap check_744ed1c0d3b9_11 e :=
  gap_iff check_744ed1c0d3b9_11 e
example : tests check_744ed1c0d3b9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第十三条（节选）　国有旅游资源经营权经批准有偿出让的，应当遵循公平、公正、公开和诚实信用的原则，
并列原则核对
-/
def check_744ed1c0d3b9_13 : Rule := ⟨.principles, "国有旅游资源经营权经批准有偿出让的，", "遵循", "公平", ["公正", "公开和诚实信用"]⟩
theorem rule_744ed1c0d3b9_13 (e : Evidence) :
    review check_744ed1c0d3b9_13 e = .unmet ↔ gap check_744ed1c0d3b9_13 e :=
  gap_iff check_744ed1c0d3b9_13 e
example : tests check_744ed1c0d3b9_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第六十一条（节选）　旅游者在旅游活动中应当遵守相关的安全警示规定，
规定要求核对
-/
def check_744ed1c0d3b9_61 : Rule := ⟨.provisions, "旅游者在旅游活动中", "遵守", "相关的安全警示规定", []⟩
theorem rule_744ed1c0d3b9_61 (e : Evidence) :
    review check_744ed1c0d3b9_61 e = .unmet ↔ gap check_744ed1c0d3b9_61 e :=
  gap_iff check_744ed1c0d3b9_61 e
example : tests check_744ed1c0d3b9_61 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十四条（节选）　设置、使用无线电台（站）的单位和个人应当遵守国家和省有关无线电台（站）管理的规定，
规定要求核对
-/
def check_e2af60b177f9_14 : Rule := ⟨.provisions, "设置、使用无线电台（站）的单位和个人", "遵守", "国家和省有关无线电台（站）管理的规定", []⟩
theorem rule_e2af60b177f9_14 (e : Evidence) :
    review check_e2af60b177f9_14 e = .unmet ↔ gap check_e2af60b177f9_14 e :=
  gap_iff check_e2af60b177f9_14 e
example : tests check_e2af60b177f9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第十八条（节选）　学校应当执行国家关于教学制度、教学内容和课程设置的规定，
规定要求核对
-/
def check_46d6ebc11c89_18 : Rule := ⟨.provisions, "学校", "执行", "国家关于教学制度、教学内容和课程设置的规定", []⟩
theorem rule_46d6ebc11c89_18 (e : Evidence) :
    review check_46d6ebc11c89_18 e = .unmet ↔ gap check_46d6ebc11c89_18 e :=
  gap_iff check_46d6ebc11c89_18 e
example : tests check_46d6ebc11c89_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第四条（节选）　实施机动车维修管理，应当遵循统一开放、公开公正的原则，
并列原则核对
-/
def check_dfc0bd9a91ff_4 : Rule := ⟨.principles, "实施机动车维修管理，", "遵循", "统一开放", ["公开公正"]⟩
theorem rule_dfc0bd9a91ff_4 (e : Evidence) :
    review check_dfc0bd9a91ff_4 e = .unmet ↔ gap check_dfc0bd9a91ff_4 e :=
  gap_iff check_dfc0bd9a91ff_4 e
example : tests check_dfc0bd9a91ff_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三条（节选）　核事故预防和应急工作应当坚持安全第一、保护公众、保护环境的原则，
并列原则核对
-/
def check_933d4736365f_3 : Rule := ⟨.principles, "核事故预防和应急工作", "坚持", "安全第一", ["保护公众", "保护环境"]⟩
theorem rule_933d4736365f_3 (e : Evidence) :
    review check_933d4736365f_3 e = .unmet ↔ gap check_933d4736365f_3 e :=
  gap_iff check_933d4736365f_3 e
example : tests check_933d4736365f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第四条（节选）　从事检验检测活动，应当遵守法律、法规的规定，
规定要求核对
-/
def check_b8e7e3acf88d_4 : Rule := ⟨.provisions, "从事检验检测活动，", "遵守", "法律、法规的规定", []⟩
theorem rule_b8e7e3acf88d_4 (e : Evidence) :
    review check_b8e7e3acf88d_4 e = .unmet ↔ gap check_b8e7e3acf88d_4 e :=
  gap_iff check_b8e7e3acf88d_4 e
example : tests check_b8e7e3acf88d_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第五十五条（节选）　新建、改建、扩建的城乡道路、公共建筑、公共场所、交通运输设施、居住建筑、居住区等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_fa87354493a0_55 : Rule := ⟨.technical, "新建、改建、扩建的城乡道路、公共建筑、公共场所、交通运输设施、居住建筑、居住区等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_fa87354493a0_55 (e : Evidence) :
    review check_fa87354493a0_55 e = .unmet ↔ gap check_fa87354493a0_55 e :=
  gap_iff check_fa87354493a0_55 e
example : tests check_fa87354493a0_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三条（节选）　殡葬管理应当遵循依法依规、公益惠民、保护环境、节约用地的原则，
并列原则核对
-/
def check_13b1277af2ef_3 : Rule := ⟨.principles, "殡葬管理", "遵循", "依法依规", ["公益惠民", "保护环境", "节约用地"]⟩
theorem rule_13b1277af2ef_3 (e : Evidence) :
    review check_13b1277af2ef_3 e = .unmet ↔ gap check_13b1277af2ef_3 e :=
  gap_iff check_13b1277af2ef_3 e
example : tests check_13b1277af2ef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十六条（节选）　办理丧事活动应当遵循文明、节约的原则，
并列原则核对
-/
def check_13b1277af2ef_36 : Rule := ⟨.principles, "办理丧事活动", "遵循", "文明", ["节约"]⟩
theorem rule_13b1277af2ef_36 (e : Evidence) :
    review check_13b1277af2ef_36 e = .unmet ↔ gap check_13b1277af2ef_36 e :=
  gap_iff check_13b1277af2ef_36 e
example : tests check_13b1277af2ef_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十九条（节选）　在公墓、骨灰堂等安葬地进行祭扫活动应当遵守公墓、骨灰堂运营管理单位的管理规定。
规定要求核对
-/
def check_13b1277af2ef_39 : Rule := ⟨.provisions, "在公墓、骨灰堂等安葬地进行祭扫活动", "遵守", "公墓、骨灰堂运营管理单位的管理规定", []⟩
theorem rule_13b1277af2ef_39 (e : Evidence) :
    review check_13b1277af2ef_39 e = .unmet ↔ gap check_13b1277af2ef_39 e :=
  gap_iff check_13b1277af2ef_39 e
example : tests check_13b1277af2ef_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第八条（节选）　运输机场的规划、建设应当符合国家有关标准和规范，
规定要求核对
-/
def check_7995fee0d640_8 : Rule := ⟨.provisions, "运输机场的规划、建设", "符合", "国家有关标准和规范", []⟩
theorem rule_7995fee0d640_8 (e : Evidence) :
    review check_7995fee0d640_8 e = .unmet ↔ gap check_7995fee0d640_8 e :=
  gap_iff check_7995fee0d640_8 e
example : tests check_7995fee0d640_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十五条（节选）　在运输机场地区取得经营权的经营者应当遵守相关法律、法规规定，
规定要求核对
-/
def check_7995fee0d640_25 : Rule := ⟨.provisions, "在运输机场地区取得经营权的经营者", "遵守", "相关法律、法规规定", []⟩
theorem rule_7995fee0d640_25 (e : Evidence) :
    review check_7995fee0d640_25 e = .unmet ↔ gap check_7995fee0d640_25 e :=
  gap_iff check_7995fee0d640_25 e
example : tests check_7995fee0d640_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第十条（节选）　气候资源探测资料的收集、审核、处理、存储、传输应当遵守国家有关技术规范和保密规定。
规定要求核对
-/
def check_e79c9ce463b2_10 : Rule := ⟨.provisions, "气候资源探测资料的收集、审核、处理、存储、传输", "遵守", "国家有关技术规范和保密规定", []⟩
theorem rule_e79c9ce463b2_10 (e : Evidence) :
    review check_e79c9ce463b2_10 e = .unmet ↔ gap check_e79c9ce463b2_10 e :=
  gap_iff check_e79c9ce463b2_10 e
example : tests check_e79c9ce463b2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十四条（节选）　治理水土流失应当符合国家和省有关技术规范和要求，
规定要求核对
-/
def check_b711265250c9_24 : Rule := ⟨.provisions, "治理水土流失", "符合", "国家和省有关技术规范和要求", []⟩
theorem rule_b711265250c9_24 (e : Evidence) :
    review check_b711265250c9_24 e = .unmet ↔ gap check_b711265250c9_24 e :=
  gap_iff check_b711265250c9_24 e
example : tests check_b711265250c9_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第五条（节选）　水库管理和保护规划应当符合国土空间规划、流域区域综合规划，
规划方案核对
-/
def check_d62f180aa3a4_5 : Rule := ⟨.planning, "水库管理和保护规划", "符合", "国土空间规划、流域区域综合规划", []⟩
theorem rule_d62f180aa3a4_5 (e : Evidence) :
    review check_d62f180aa3a4_5 e = .unmet ↔ gap check_d62f180aa3a4_5 e :=
  gap_iff check_d62f180aa3a4_5 e
example : tests check_d62f180aa3a4_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三十九条（节选）　水库集水区域已划定生态保护红线的，生态保护红线范围内的区域还应当执行国家和省有关生态保护红线管理的规定。
规定要求核对
-/
def check_d62f180aa3a4_39 : Rule := ⟨.provisions, "水库集水区域已划定生态保护红线的，生态保护红线范围内的区域还", "执行", "国家和省有关生态保护红线管理的规定", []⟩
theorem rule_d62f180aa3a4_39 (e : Evidence) :
    review check_d62f180aa3a4_39 e = .unmet ↔ gap check_d62f180aa3a4_39 e :=
  gap_iff check_d62f180aa3a4_39 e
example : tests check_d62f180aa3a4_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第八条（节选）　排放水污染物，应当符合国家和省规定的水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_68c7c935e7ba_8 : Rule := ⟨.provisions, "排放水污染物，", "符合", "国家和省规定的水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_68c7c935e7ba_8 (e : Evidence) :
    review check_68c7c935e7ba_8 e = .unmet ↔ gap check_68c7c935e7ba_8 e :=
  gap_iff check_68c7c935e7ba_8 e
example : tests check_68c7c935e7ba_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五十八条（节选）　饮用水水源保护区的划定和范围调整应当符合国家和省有关规定，
规定要求核对
-/
def check_68c7c935e7ba_58 : Rule := ⟨.provisions, "饮用水水源保护区的划定和范围调整", "符合", "国家和省有关规定", []⟩
theorem rule_68c7c935e7ba_58 (e : Evidence) :
    review check_68c7c935e7ba_58 e = .unmet ↔ gap check_68c7c935e7ba_58 e :=
  gap_iff check_68c7c935e7ba_58 e
example : tests check_68c7c935e7ba_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第八十三条（节选）　本省长江流域的水污染防治，还应当执行《中华人民共和国长江保护法》的有关规定。
规定要求核对
-/
def check_68c7c935e7ba_83 : Rule := ⟨.provisions, "本省长江流域的水污染防治，还", "执行", "《中华人民共和国长江保护法》的有关规定", []⟩
theorem rule_68c7c935e7ba_83 (e : Evidence) :
    review check_68c7c935e7ba_83 e = .unmet ↔ gap check_68c7c935e7ba_83 e :=
  gap_iff check_68c7c935e7ba_83 e
example : tests check_68c7c935e7ba_83 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三条（节选）　水路交通运输发展应当遵循统筹协调、创新驱动、绿色发展、安全畅通、高效便民的原则。
并列原则核对
-/
def check_cea0c0e1bcaa_3 : Rule := ⟨.principles, "水路交通运输发展", "遵循", "统筹协调", ["创新驱动", "绿色发展", "安全畅通", "高效便民"]⟩
theorem rule_cea0c0e1bcaa_3 (e : Evidence) :
    review check_cea0c0e1bcaa_3 e = .unmet ↔ gap check_cea0c0e1bcaa_3 e :=
  gap_iff check_cea0c0e1bcaa_3 e
example : tests check_cea0c0e1bcaa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第九条（节选）　港口总体规划应当符合港口布局规划。
规划方案核对
-/
def check_cea0c0e1bcaa_9 : Rule := ⟨.planning, "港口总体规划", "符合", "港口布局规划", []⟩
theorem rule_cea0c0e1bcaa_9 (e : Evidence) :
    review check_cea0c0e1bcaa_9 e = .unmet ↔ gap check_cea0c0e1bcaa_9 e :=
  gap_iff check_cea0c0e1bcaa_9 e
example : tests check_cea0c0e1bcaa_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十四条（节选）　在航道规划控制范围内，规划、建设永久性设施的，应当符合航道规划控制的要求。
规定要求核对
-/
def check_cea0c0e1bcaa_24 : Rule := ⟨.provisions, "在航道规划控制范围内，规划、建设永久性设施的，", "符合", "航道规划控制的要求", []⟩
theorem rule_cea0c0e1bcaa_24 (e : Evidence) :
    review check_cea0c0e1bcaa_24 e = .unmet ↔ gap check_cea0c0e1bcaa_24 e :=
  gap_iff check_cea0c0e1bcaa_24 e
example : tests check_cea0c0e1bcaa_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十六条（节选）　在河道管理范围内开展水上旅游、水上运动等活动，应当符合河道保护规划，
规划方案核对
-/
def check_8acff79b0580_36 : Rule := ⟨.planning, "在河道管理范围内开展水上旅游、水上运动等活动，", "符合", "河道保护规划", []⟩
theorem rule_8acff79b0580_36 (e : Evidence) :
    review check_8acff79b0580_36 e = .unmet ↔ gap check_8acff79b0580_36 e :=
  gap_iff check_8acff79b0580_36 e
example : tests check_8acff79b0580_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第十八条（节选）　在洪泽湖保护范围内开展水上旅游、水上运动等活动，应当符合洪泽湖保护规划，
规划方案核对
-/
def check_5e510dac9013_18 : Rule := ⟨.planning, "在洪泽湖保护范围内开展水上旅游、水上运动等活动，", "符合", "洪泽湖保护规划", []⟩
theorem rule_5e510dac9013_18 (e : Evidence) :
    review check_5e510dac9013_18 e = .unmet ↔ gap check_5e510dac9013_18 e :=
  gap_iff check_5e510dac9013_18 e
example : tests check_5e510dac9013_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十三条（节选）　测绘成果资料档案的存放设施与条件，应当符合国家保密、网络信息安全、消防及档案管理的规定和要求，
规定要求核对
-/
def check_c6c452e0011e_23 : Rule := ⟨.provisions, "测绘成果资料档案的存放设施与条件，", "符合", "国家保密、网络信息安全、消防及档案管理的规定和要求", []⟩
theorem rule_c6c452e0011e_23 (e : Evidence) :
    review check_c6c452e0011e_23 e = .unmet ↔ gap check_c6c452e0011e_23 e :=
  gap_iff check_c6c452e0011e_23 e
example : tests check_c6c452e0011e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十条（节选）　入海排污口的设置和使用、向海洋倾倒废弃物以及向海域排放陆源污染物，应当符合《中华人民共和国海洋环境保护法》的规定。
规定要求核对
-/
def check_4a1e892b9c1c_30 : Rule := ⟨.provisions, "入海排污口的设置和使用、向海洋倾倒废弃物以及向海域排放陆源污染物，", "符合", "《中华人民共和国海洋环境保护法》的规定", []⟩
theorem rule_4a1e892b9c1c_30 (e : Evidence) :
    review check_4a1e892b9c1c_30 e = .unmet ↔ gap check_4a1e892b9c1c_30 e :=
  gap_iff check_4a1e892b9c1c_30 e
example : tests check_4a1e892b9c1c_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十六条（节选）　经营者处理消费者个人信息，应当遵循个人信息保护法律、法规的规定。
规定要求核对
-/
def check_5105daa0642a_16 : Rule := ⟨.provisions, "经营者处理消费者个人信息，", "遵循", "个人信息保护法律、法规的规定", []⟩
theorem rule_5105daa0642a_16 (e : Evidence) :
    review check_5105daa0642a_16 e = .unmet ↔ gap check_5105daa0642a_16 e :=
  gap_iff check_5105daa0642a_16 e
example : tests check_5105daa0642a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十八条（节选）　消防救援人员、单位专职消防队员的职业健康保障，应当符合国家有关标准。
标准规范核对
-/
def check_01a9c73ee46d_28 : Rule := ⟨.technical, "消防救援人员、单位专职消防队员的职业健康保障，", "符合", "国家有关标准", []⟩
theorem rule_01a9c73ee46d_28 (e : Evidence) :
    review check_01a9c73ee46d_28 e = .unmet ↔ gap check_01a9c73ee46d_28 e :=
  gap_iff check_01a9c73ee46d_28 e
example : tests check_01a9c73ee46d_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十五条（节选）　建筑施工搭建的临时建筑物、构筑物，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_01a9c73ee46d_35 : Rule := ⟨.provisions, "建筑施工搭建的临时建筑物、构筑物，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_01a9c73ee46d_35 (e : Evidence) :
    review check_01a9c73ee46d_35 e = .unmet ↔ gap check_01a9c73ee46d_35 e :=
  gap_iff check_01a9c73ee46d_35 e
example : tests check_01a9c73ee46d_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十二条（节选）　电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，应当符合消防技术标准和有关管理规定。
规定要求核对
-/
def check_01a9c73ee46d_52 : Rule := ⟨.provisions, "电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，", "符合", "消防技术标准和有关管理规定", []⟩
theorem rule_01a9c73ee46d_52 (e : Evidence) :
    review check_01a9c73ee46d_52 e = .unmet ↔ gap check_01a9c73ee46d_52 e :=
  gap_iff check_01a9c73ee46d_52 e
example : tests check_01a9c73ee46d_52 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第七条（节选）　渔业港口建设应当符合渔业港口布局规划和渔业港口总体规划。
规划方案核对
-/
def check_8b440ac3f355_7 : Rule := ⟨.planning, "渔业港口建设", "符合", "渔业港口布局规划和渔业港口总体规划", []⟩
theorem rule_8b440ac3f355_7 (e : Evidence) :
    review check_8b440ac3f355_7 e = .unmet ↔ gap check_8b440ac3f355_7 e :=
  gap_iff check_8b440ac3f355_7 e
example : tests check_8b440ac3f355_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第三条（节选）　湖泊保护应当遵循统筹兼顾、科学利用、保护优先、协调发展的原则。
并列原则核对
-/
def check_d6e230d5e98c_3 : Rule := ⟨.principles, "湖泊保护", "遵循", "统筹兼顾", ["科学利用", "保护优先", "协调发展"]⟩
theorem rule_d6e230d5e98c_3 (e : Evidence) :
    review check_d6e230d5e98c_3 e = .unmet ↔ gap check_d6e230d5e98c_3 e :=
  gap_iff check_d6e230d5e98c_3 e
example : tests check_d6e230d5e98c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第十四条（节选）　在湖泊保护范围内，开发旅游资源项目应当符合湖泊保护规划的要求，
规划方案核对
-/
def check_d6e230d5e98c_14 : Rule := ⟨.planning, "在湖泊保护范围内，开发旅游资源项目", "符合", "湖泊保护规划的要求", []⟩
theorem rule_d6e230d5e98c_14 (e : Evidence) :
    review check_d6e230d5e98c_14 e = .unmet ↔ gap check_d6e230d5e98c_14 e :=
  gap_iff check_d6e230d5e98c_14 e
example : tests check_d6e230d5e98c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、保障安全、确保供应、规范服务、节能环保的原则。
并列原则核对
-/
def check_bd58f25bb91e_3 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能环保"]⟩
theorem rule_bd58f25bb91e_3 (e : Evidence) :
    review check_bd58f25bb91e_3 e = .unmet ↔ gap check_bd58f25bb91e_3 e :=
  gap_iff check_bd58f25bb91e_3 e
example : tests check_bd58f25bb91e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十三条（节选）　燃气工程的勘察、设计、施工、监理和设备、材料的选用，应当执行国家和省有关标准和规范。
规定要求核对
-/
def check_bd58f25bb91e_13 : Rule := ⟨.provisions, "燃气工程的勘察、设计、施工、监理和设备、材料的选用，", "执行", "国家和省有关标准和规范", []⟩
theorem rule_bd58f25bb91e_13 (e : Evidence) :
    review check_bd58f25bb91e_13 e = .unmet ↔ gap check_bd58f25bb91e_13 e :=
  gap_iff check_bd58f25bb91e_13 e
example : tests check_bd58f25bb91e_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十一条（节选）　燃气价格以及相关服务收费项目和标准的制定、调整，应当遵守价格法律、法规的有关规定。
规定要求核对
-/
def check_bd58f25bb91e_31 : Rule := ⟨.provisions, "燃气价格以及相关服务收费项目和标准的制定、调整，", "遵守", "价格法律、法规的有关规定", []⟩
theorem rule_bd58f25bb91e_31 (e : Evidence) :
    review check_bd58f25bb91e_31 e = .unmet ↔ gap check_bd58f25bb91e_31 e :=
  gap_iff check_bd58f25bb91e_31 e
example : tests check_bd58f25bb91e_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十条（节选）　特种设备安装、改造、修理施工过程中，施工单位应当遵守施工现场的安全生产要求，
规定要求核对
-/
def check_0f7841316b79_20 : Rule := ⟨.provisions, "特种设备安装、改造、修理施工过程中，施工单位", "遵守", "施工现场的安全生产要求", []⟩
theorem rule_0f7841316b79_20 (e : Evidence) :
    review check_0f7841316b79_20 e = .unmet ↔ gap check_0f7841316b79_20 e :=
  gap_iff check_0f7841316b79_20 e
example : tests check_0f7841316b79_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十一条（节选）　管控措施应当符合相关法律、法规和标准规范要求。
规定要求核对
-/
def check_b926d136596c_11 : Rule := ⟨.provisions, "管控措施", "符合", "相关法律、法规和标准规范要求", []⟩
theorem rule_b926d136596c_11 (e : Evidence) :
    review check_b926d136596c_11 e = .unmet ↔ gap check_b926d136596c_11 e :=
  gap_iff check_b926d136596c_11 e
example : tests check_b926d136596c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十四条（节选）　设备安装应当符合国家相关标准和规范。
规定要求核对
-/
def check_9ee561c83228_14 : Rule := ⟨.provisions, "设备安装", "符合", "国家相关标准和规范", []⟩
theorem rule_9ee561c83228_14 (e : Evidence) :
    review check_9ee561c83228_14 e = .unmet ↔ gap check_9ee561c83228_14 e :=
  gap_iff check_9ee561c83228_14 e
example : tests check_9ee561c83228_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第四条（节选）　电力发展应当坚持清洁低碳、安全高效的原则，
并列原则核对
-/
def check_f19cabe5c762_4 : Rule := ⟨.principles, "电力发展", "坚持", "清洁低碳", ["安全高效"]⟩
theorem rule_f19cabe5c762_4 (e : Evidence) :
    review check_f19cabe5c762_4 e = .unmet ↔ gap check_f19cabe5c762_4 e :=
  gap_iff check_f19cabe5c762_4 e
example : tests check_f19cabe5c762_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十五条（节选）　供配电设施建设工程设计施工应当符合供配电设施建设标准。
标准规范核对
-/
def check_f19cabe5c762_55 : Rule := ⟨.technical, "供配电设施建设工程设计施工", "符合", "供配电设施建设标准", []⟩
theorem rule_f19cabe5c762_55 (e : Evidence) :
    review check_f19cabe5c762_55 e = .unmet ↔ gap check_f19cabe5c762_55 e :=
  gap_iff check_f19cabe5c762_55 e
example : tests check_f19cabe5c762_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第五条（节选）　社会保险基金监督应当遵循公开、公正、合法、效率的原则，
并列原则核对
-/
def check_c4ffbea6240c_5 : Rule := ⟨.principles, "社会保险基金监督", "遵循", "公开", ["公正", "合法", "效率"]⟩
theorem rule_c4ffbea6240c_5 (e : Evidence) :
    review check_c4ffbea6240c_5 e = .unmet ↔ gap check_c4ffbea6240c_5 e :=
  gap_iff check_c4ffbea6240c_5 e
example : tests check_c4ffbea6240c_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五条（节选）　社会信用体系建设应当遵循政府推动、社会共建、依法依规、保护权益、公正公开、奖惩结合的原则。
并列原则核对
-/
def check_1e7b9c7ee0a1_5 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "政府推动", ["社会共建", "依法依规", "保护权益", "公正公开", "奖惩结合"]⟩
theorem rule_1e7b9c7ee0a1_5 (e : Evidence) :
    review check_1e7b9c7ee0a1_5 e = .unmet ↔ gap check_1e7b9c7ee0a1_5 e :=
  gap_iff check_1e7b9c7ee0a1_5 e
example : tests check_1e7b9c7ee0a1_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十二条（节选）　市场信用信息的采集，应当遵循合法、正当、必要的原则。
并列原则核对
-/
def check_1e7b9c7ee0a1_42 : Rule := ⟨.principles, "市场信用信息的采集，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_1e7b9c7ee0a1_42 (e : Evidence) :
    review check_1e7b9c7ee0a1_42 e = .unmet ↔ gap check_1e7b9c7ee0a1_42 e :=
  gap_iff check_1e7b9c7ee0a1_42 e
example : tests check_1e7b9c7ee0a1_42 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十四条（节选）　信用服务机构使用、加工信用信息，提供信用产品，应当遵循合法、客观、公正和审慎的原则，
并列原则核对
-/
def check_1e7b9c7ee0a1_54 : Rule := ⟨.principles, "信用服务机构使用、加工信用信息，提供信用产品，", "遵循", "合法", ["客观", "公正和审慎"]⟩
theorem rule_1e7b9c7ee0a1_54 (e : Evidence) :
    review check_1e7b9c7ee0a1_54 e = .unmet ↔ gap check_1e7b9c7ee0a1_54 e :=
  gap_iff check_1e7b9c7ee0a1_54 e
example : tests check_1e7b9c7ee0a1_54 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第六条（节选）　储备的种子应当符合国家种子质量标准，
标准规范核对
-/
def check_29db3561825c_6 : Rule := ⟨.technical, "储备的种子", "符合", "国家种子质量标准", []⟩
theorem rule_29db3561825c_6 (e : Evidence) :
    review check_29db3561825c_6 e = .unmet ↔ gap check_29db3561825c_6 e :=
  gap_iff check_29db3561825c_6 e
example : tests check_29db3561825c_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十三条（节选）　科学技术中介服务机构及其从业人员应当遵守相关法律、法规等规定，
规定要求核对
-/
def check_1ee820d50066_83 : Rule := ⟨.provisions, "科学技术中介服务机构及其从业人员", "遵守", "相关法律、法规等规定", []⟩
theorem rule_1ee820d50066_83 (e : Evidence) :
    review check_1ee820d50066_83 e = .unmet ↔ gap check_1ee820d50066_83 e :=
  gap_iff check_1ee820d50066_83 e
example : tests check_1ee820d50066_83 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第十四条（节选）　从事粮食的食品生产，应当符合食品安全法律、法规和标准规定的条件和要求，
规定要求核对
-/
def check_41ab8e815aa6_14 : Rule := ⟨.provisions, "从事粮食的食品生产，", "符合", "食品安全法律、法规和标准规定的条件和要求", []⟩
theorem rule_41ab8e815aa6_14 (e : Evidence) :
    review check_41ab8e815aa6_14 e = .unmet ↔ gap check_41ab8e815aa6_14 e :=
  gap_iff check_41ab8e815aa6_14 e
example : tests check_41ab8e815aa6_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十二条（节选）　可移动红色物质资源的修复、复制、拓印，应当遵守相关技术规范。
标准规范核对
-/
def check_0b778cd6cc46_22 : Rule := ⟨.technical, "可移动红色物质资源的修复、复制、拓印，", "遵守", "相关技术规范", []⟩
theorem rule_0b778cd6cc46_22 (e : Evidence) :
    review check_0b778cd6cc46_22 e = .unmet ↔ gap check_0b778cd6cc46_22 e :=
  gap_iff check_0b778cd6cc46_22 e
example : tests check_0b778cd6cc46_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十九条（节选）　方案设计、初步设计、施工图设计等建筑工程设计文件应当符合绿色建筑等级标准，
标准规范核对
-/
def check_8714c60de370_19 : Rule := ⟨.technical, "方案设计、初步设计、施工图设计等建筑工程设计文件", "符合", "绿色建筑等级标准", []⟩
theorem rule_8714c60de370_19 (e : Evidence) :
    review check_8714c60de370_19 e = .unmet ↔ gap check_8714c60de370_19 e :=
  gap_iff check_8714c60de370_19 e
example : tests check_8714c60de370_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第二十一条（节选）　耕地灌溉用水应当符合国家农业用水质量标准。
标准规范核对
-/
def check_997d26a5c758_21 : Rule := ⟨.technical, "耕地灌溉用水", "符合", "国家农业用水质量标准", []⟩
theorem rule_997d26a5c758_21 (e : Evidence) :
    review check_997d26a5c758_21 e = .unmet ↔ gap check_997d26a5c758_21 e :=
  gap_iff check_997d26a5c758_21 e
example : tests check_997d26a5c758_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三条（节选）　职业教育校企合作应当坚持育人为本、平等自愿、互惠共赢的原则，
并列原则核对
-/
def check_0b90049f13c7_3 : Rule := ⟨.principles, "职业教育校企合作", "坚持", "育人为本", ["平等自愿", "互惠共赢"]⟩
theorem rule_0b90049f13c7_3 (e : Evidence) :
    review check_0b90049f13c7_3 e = .unmet ↔ gap check_0b90049f13c7_3 e :=
  gap_iff check_0b90049f13c7_3 e
example : tests check_0b90049f13c7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十八条（节选）　订立行政协议应当遵循维护国家利益和社会公共利益、公开竞争、自愿的原则。
并列原则核对
-/
def check_9058c6e11002_118 : Rule := ⟨.principles, "订立行政协议", "遵循", "维护国家利益和社会公共利益", ["公开竞争", "自愿"]⟩
theorem rule_9058c6e11002_118 (e : Evidence) :
    review check_9058c6e11002_118 e = .unmet ↔ gap check_9058c6e11002_118 e :=
  gap_iff check_9058c6e11002_118 e
example : tests check_9058c6e11002_118 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三条（节选）　通榆河以及主要供水河道的水质应当符合国家地表水生态环境质量Ⅲ类以上标准。
标准规范核对
-/
def check_0da37261e464_3 : Rule := ⟨.technical, "通榆河以及主要供水河道的水质", "符合", "国家地表水生态环境质量Ⅲ类以上标准", []⟩
theorem rule_0da37261e464_3 (e : Evidence) :
    review check_0da37261e464_3 e = .unmet ↔ gap check_0da37261e464_3 e :=
  gap_iff check_0da37261e464_3 e
example : tests check_0da37261e464_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十四条（节选）　沿线地区排放水污染物，应当符合《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》和其他有关法律、法规的要求，
规定要求核对
-/
def check_0da37261e464_34 : Rule := ⟨.provisions, "沿线地区排放水污染物，", "符合", "《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》和其他有关法律、法规的要求", []⟩
theorem rule_0da37261e464_34 (e : Evidence) :
    review check_0da37261e464_34 e = .unmet ↔ gap check_0da37261e464_34 e :=
  gap_iff check_0da37261e464_34 e
example : tests check_0da37261e464_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十七条（节选）　在沿线地区新建、改建、扩建港口、码头，应当符合港口布局规划、港口总体规划。
规划方案核对
-/
def check_0da37261e464_37 : Rule := ⟨.planning, "在沿线地区新建、改建、扩建港口、码头，", "符合", "港口布局规划、港口总体规划", []⟩
theorem rule_0da37261e464_37 (e : Evidence) :
    review check_0da37261e464_37 e = .unmet ↔ gap check_0da37261e464_37 e :=
  gap_iff check_0da37261e464_37 e
example : tests check_0da37261e464_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十五条（节选）　邮政、快递、外卖等配送单位使用的配送车辆应当符合机动车国家安全技术标准和非机动车强制性国家标准。
标准规范核对
-/
def check_ea992f929534_15 : Rule := ⟨.technical, "邮政、快递、外卖等配送单位使用的配送车辆", "符合", "机动车国家安全技术标准和非机动车强制性国家标准", []⟩
theorem rule_ea992f929534_15 (e : Evidence) :
    review check_ea992f929534_15 e = .unmet ↔ gap check_ea992f929534_15 e :=
  gap_iff check_ea992f929534_15 e
example : tests check_ea992f929534_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第四条（节选）　道路运输管理应当遵循公平、公正、公开、高效、便民的原则，
并列原则核对
-/
def check_11c787d5efb1_4 : Rule := ⟨.principles, "道路运输管理", "遵循", "公平", ["公正", "公开", "高效", "便民"]⟩
theorem rule_11c787d5efb1_4 (e : Evidence) :
    review check_11c787d5efb1_4 e = .unmet ↔ gap check_11c787d5efb1_4 e :=
  gap_iff check_11c787d5efb1_4 e
example : tests check_11c787d5efb1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十六条（节选）　从事货运经营应当遵守有关普通货物运输、专用运输、大型物件运输和危险货物运输的法律、法规、规章的规定。
规定要求核对
-/
def check_11c787d5efb1_36 : Rule := ⟨.provisions, "从事货运经营", "遵守", "有关普通货物运输、专用运输、大型物件运输和危险货物运输的法律、法规、规章的规定", []⟩
theorem rule_11c787d5efb1_36 (e : Evidence) :
    review check_11c787d5efb1_36 e = .unmet ↔ gap check_11c787d5efb1_36 e :=
  gap_iff check_11c787d5efb1_36 e
example : tests check_11c787d5efb1_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十四条（节选）　客运、货运驾驶人员驾驶时间应当符合国家有关规定，
规定要求核对
-/
def check_11c787d5efb1_54 : Rule := ⟨.provisions, "客运、货运驾驶人员驾驶时间", "符合", "国家有关规定", []⟩
theorem rule_11c787d5efb1_54 (e : Evidence) :
    review check_11c787d5efb1_54 e = .unmet ↔ gap check_11c787d5efb1_54 e :=
  gap_iff check_11c787d5efb1_54 e
example : tests check_11c787d5efb1_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十七条（节选）　道路运输经营者、车辆智能监控设备服务提供商应当遵守网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求，
规定要求核对
-/
def check_11c787d5efb1_57 : Rule := ⟨.provisions, "道路运输经营者、车辆智能监控设备服务提供商", "遵守", "网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求", []⟩
theorem rule_11c787d5efb1_57 (e : Evidence) :
    review check_11c787d5efb1_57 e = .unmet ↔ gap check_11c787d5efb1_57 e :=
  gap_iff check_11c787d5efb1_57 e
example : tests check_11c787d5efb1_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十四条（节选）　经营快递业务的企业提供的快递运单应当符合《中华人民共和国民法典》关于合同格式条款的规定。
规定要求核对
-/
def check_9bfbcb0f3f29_34 : Rule := ⟨.provisions, "经营快递业务的企业提供的快递运单", "符合", "《中华人民共和国民法典》关于合同格式条款的规定", []⟩
theorem rule_9bfbcb0f3f29_34 (e : Evidence) :
    review check_9bfbcb0f3f29_34 e = .unmet ↔ gap check_9bfbcb0f3f29_34 e :=
  gap_iff check_9bfbcb0f3f29_34 e
example : tests check_9bfbcb0f3f29_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十二条（节选）　铁路建设应当符合铁路发展规划，
规划方案核对
-/
def check_3dd2126df802_12 : Rule := ⟨.planning, "铁路建设", "符合", "铁路发展规划", []⟩
theorem rule_3dd2126df802_12 (e : Evidence) :
    review check_3dd2126df802_12 e = .unmet ↔ gap check_3dd2126df802_12 e :=
  gap_iff check_3dd2126df802_12 e
example : tests check_3dd2126df802_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十六条（节选）　旅客应当遵守铁路安全管理规定，
规定要求核对
-/
def check_3dd2126df802_46 : Rule := ⟨.provisions, "旅客", "遵守", "铁路安全管理规定", []⟩
theorem rule_3dd2126df802_46 (e : Evidence) :
    review check_3dd2126df802_46 e = .unmet ↔ gap check_3dd2126df802_46 e :=
  gap_iff check_3dd2126df802_46 e
example : tests check_3dd2126df802_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十一条（节选）　从事水产养殖的，养殖的方式和投放的饲料应当符合国家和省有关规定。
规定要求核对
-/
def check_d9f6219c5c9a_31 : Rule := ⟨.provisions, "从事水产养殖的，养殖的方式和投放的饲料", "符合", "国家和省有关规定", []⟩
theorem rule_d9f6219c5c9a_31 (e : Evidence) :
    review check_d9f6219c5c9a_31 e = .unmet ↔ gap check_d9f6219c5c9a_31 e :=
  gap_iff check_d9f6219c5c9a_31 e
example : tests check_d9f6219c5c9a_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十六条（节选）　尾气排放应当符合国家大气污染物排放控制要求，
规定要求核对
-/
def check_f7c43b52ef60_36 : Rule := ⟨.provisions, "尾气排放", "符合", "国家大气污染物排放控制要求", []⟩
theorem rule_f7c43b52ef60_36 (e : Evidence) :
    review check_f7c43b52ef60_36 e = .unmet ↔ gap check_f7c43b52ef60_36 e :=
  gap_iff check_f7c43b52ef60_36 e
example : tests check_f7c43b52ef60_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十四条（节选）　开发利用河道、湖泊、湖荡、滩涂，包括岸线、荡滩、水面等，必须符合本地区的防洪规划，
规划方案核对
-/
def check_3744af96fb70_14 : Rule := ⟨.planning, "开发利用河道、湖泊、湖荡、滩涂，包括岸线、荡滩、水面等，", "符合", "本地区的防洪规划", []⟩
theorem rule_3744af96fb70_14 (e : Evidence) :
    review check_3744af96fb70_14 e = .unmet ↔ gap check_3744af96fb70_14 e :=
  gap_iff check_3744af96fb70_14 e
example : tests check_3744af96fb70_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第四条（节选）　非税收入管理应当遵循依法、公开、高效和便民的原则。
并列原则核对
-/
def check_77baf3d05e85_4 : Rule := ⟨.principles, "非税收入管理", "遵循", "依法", ["公开", "高效和便民"]⟩
theorem rule_77baf3d05e85_4 (e : Evidence) :
    review check_77baf3d05e85_4 e = .unmet ↔ gap check_77baf3d05e85_4 e :=
  gap_iff check_77baf3d05e85_4 e
example : tests check_77baf3d05e85_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
