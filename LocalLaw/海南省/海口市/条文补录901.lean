import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十三条（节选）　需要较长时间办理的，可以按照规定的期限分阶段报告。
条件许可行为
-/
def check_c70c2068c099_13 : Rule := ⟨.may, some "需要较长时间办理的", none, "按照规定的期限分阶段报告"⟩
theorem rule_c70c2068c099_13 (x : Request) :
    basis check_c70c2068c099_13 x = .allowed ↔ established check_c70c2068c099_13 x :=
  basis_iff check_c70c2068c099_13 x
example : tests check_c70c2068c099_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十三条（节选）　议案审查委员会或者有关专门委员会审议议案时，可以邀请提案人、有关代表和专家列席会议发表意见。
条件许可行为
-/
def check_7088bbed4a44_23 : Rule := ⟨.may, some "议案审查委员会或者有关专门委员会审议议案时", none, "邀请提案人、有关代表和专家列席会议发表意见"⟩
theorem rule_7088bbed4a44_23 (x : Request) :
    basis check_7088bbed4a44_23 x = .allowed ↔ established check_7088bbed4a44_23 x :=
  basis_iff check_7088bbed4a44_23 x
example : tests check_7088bbed4a44_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十二条（节选）　市人民代表大会会议审议工作报告时，可以作出相应的决议。
条件许可行为
-/
def check_7088bbed4a44_32 : Rule := ⟨.may, some "市人民代表大会会议审议工作报告时", none, "作出相应的决议"⟩
theorem rule_7088bbed4a44_32 (x : Request) :
    basis check_7088bbed4a44_32 x = .allowed ↔ established check_7088bbed4a44_32 x :=
  basis_iff check_7088bbed4a44_32 x
example : tests check_7088bbed4a44_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十五条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_7088bbed4a44_55 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_7088bbed4a44_55 (x : Request) :
    basis check_7088bbed4a44_55 x = .allowed ↔ established check_7088bbed4a44_55 x :=
  basis_iff check_7088bbed4a44_55 x
example : tests check_7088bbed4a44_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第七条（节选）　市人民政府可以结合本市传统村落的保护情况建立市级传统村落名录。
主体许可行为
-/
def check_4ad65a9a9418_7 : Rule := ⟨.may, none, some "市人民政府", "结合本市传统村落的保护情况建立市级传统村落名录"⟩
theorem rule_4ad65a9a9418_7 (x : Request) :
    basis check_4ad65a9a9418_7 x = .allowed ↔ established check_4ad65a9a9418_7 x :=
  basis_iff check_4ad65a9a9418_7 x
example : tests check_4ad65a9a9418_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十三条（节选）　其他国家机关、政党、社会团体、企业事业组织和公民可以向市人大常委会有关工作机构和有地方性法规议案权的机关提出地方性法规草案建议稿。
主体许可行为
-/
def check_8857ef91bd5b_13 : Rule := ⟨.may, none, some "其他国家机关、政党、社会团体、企业事业组织和公民", "向市人大常委会有关工作机构和有地方性法规议案权的机关提出地方性法规草案建议稿"⟩
theorem rule_8857ef91bd5b_13 (x : Request) :
    basis check_8857ef91bd5b_13 x = .allowed ↔ established check_8857ef91bd5b_13 x :=
  basis_iff check_8857ef91bd5b_13 x
example : tests check_8857ef91bd5b_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十八条（节选）　市人民代表大会有关专门委员会、市人大常委会工作机构可以组织对有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_8857ef91bd5b_58 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、市人大常委会工作机构", "组织对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_8857ef91bd5b_58 (x : Request) :
    basis check_8857ef91bd5b_58 x = .allowed ↔ established check_8857ef91bd5b_58 x :=
  basis_iff check_8857ef91bd5b_58 x
example : tests check_8857ef91bd5b_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d1ddec3364b8_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d1ddec3364b8_30 (x : Request) :
    basis check_d1ddec3364b8_30 x = .allowed ↔ established check_d1ddec3364b8_30 x :=
  basis_iff check_d1ddec3364b8_30 x
example : tests check_d1ddec3364b8_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十三条（节选）　临时停车场、停车泊位划设条件发生变化的，市公安机关交通管理部门可以视具体情况撤销或者变更道路临时停车场、停车泊位。
条件许可行为
-/
def check_383742da7f32_33 : Rule := ⟨.may, some "临时停车场、停车泊位划设条件发生变化的", some "市公安机关交通管理部门", "视具体情况撤销或者变更道路临时停车场、停车泊位"⟩
theorem rule_383742da7f32_33 (x : Request) :
    basis check_383742da7f32_33 x = .allowed ↔ established check_383742da7f32_33 x :=
  basis_iff check_383742da7f32_33 x
example : tests check_383742da7f32_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十二条（节选）　综合执法部门查处违法行为时，可以依法查封、扣押与违法行为有关的工具和物品。
条件许可行为
-/
def check_d98fb19957b8_22 : Rule := ⟨.may, some "综合执法部门查处违法行为时", none, "依法查封、扣押与违法行为有关的工具和物品"⟩
theorem rule_d98fb19957b8_22 (x : Request) :
    basis check_d98fb19957b8_22 x = .allowed ↔ established check_d98fb19957b8_22 x :=
  basis_iff check_d98fb19957b8_22 x
example : tests check_d98fb19957b8_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十七条（节选）　市园林绿化行政主管部门可以依法将其行使的行政许可委托区园林绿化行政主管部门行使。
主体许可行为
-/
def check_3b0caa63b752_37 : Rule := ⟨.may, none, some "市园林绿化行政主管部门", "依法将其行使的行政许可委托区园林绿化行政主管部门行使"⟩
theorem rule_3b0caa63b752_37 (x : Request) :
    basis check_3b0caa63b752_37 x = .allowed ↔ established check_3b0caa63b752_37 x :=
  basis_iff check_3b0caa63b752_37 x
example : tests check_3b0caa63b752_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第九条（节选）　已建成住宅小区占地面积较小的，可以与周边住宅小区统筹配置居家养老服务用房。
条件许可行为
-/
def check_53b99561f587_9 : Rule := ⟨.may, some "已建成住宅小区占地面积较小的", none, "与周边住宅小区统筹配置居家养老服务用房"⟩
theorem rule_53b99561f587_9 (x : Request) :
    basis check_53b99561f587_9 x = .allowed ↔ established check_53b99561f587_9 x :=
  basis_iff check_53b99561f587_9 x
example : tests check_53b99561f587_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十五条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_fd2b0c6a2d57_35 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_fd2b0c6a2d57_35 (x : Request) :
    basis check_fd2b0c6a2d57_35 x = .allowed ↔ established check_fd2b0c6a2d57_35 x :=
  basis_iff check_fd2b0c6a2d57_35 x
example : tests check_fd2b0c6a2d57_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三十四条（节选）　中介服务机构赔偿后，可以向有故意或者重大过失的中介服务人员追偿。
条件许可行为
-/
def check_30a32e3b248e_34 : Rule := ⟨.may, some "中介服务机构赔偿后", none, "向有故意或者重大过失的中介服务人员追偿"⟩
theorem rule_30a32e3b248e_34 (x : Request) :
    basis check_30a32e3b248e_34 x = .allowed ↔ established check_30a32e3b248e_34 x :=
  basis_iff check_30a32e3b248e_34 x
example : tests check_30a32e3b248e_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十五条（节选）　经审查房屋安全责任人确不具备维护和修缮能力的，市、区房屋行政管理部门可以在房屋安全管理经费中予以资助；
条件许可行为
-/
def check_60382a2061a4_35 : Rule := ⟨.may, some "经审查房屋安全责任人确不具备维护和修缮能力的", some "市、区房屋行政管理部门", "在房屋安全管理经费中予以资助"⟩
theorem rule_60382a2061a4_35 (x : Request) :
    basis check_60382a2061a4_35 x = .allowed ↔ established check_60382a2061a4_35 x :=
  basis_iff check_60382a2061a4_35 x
example : tests check_60382a2061a4_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十一条（节选）　房屋租赁备案证明遗失的，可以向原开具证明的房屋行政管理部门申请补发。
条件许可行为
-/
def check_817aa7a2d896_21 : Rule := ⟨.may, some "房屋租赁备案证明遗失的", none, "向原开具证明的房屋行政管理部门申请补发"⟩
theorem rule_817aa7a2d896_21 (x : Request) :
    basis check_817aa7a2d896_21 x = .allowed ↔ established check_817aa7a2d896_21 x :=
  basis_iff check_817aa7a2d896_21 x
example : tests check_817aa7a2d896_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十八条（节选）　生态环境行政主管部门可以会同市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门实施联合执法检查。
主体许可行为
-/
def check_11e05a88ce23_28 : Rule := ⟨.may, none, some "生态环境行政主管部门", "会同市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门实施联合执法检查"⟩
theorem rule_11e05a88ce23_28 (x : Request) :
    basis check_11e05a88ce23_28 x = .allowed ↔ established check_11e05a88ce23_28 x :=
  basis_iff check_11e05a88ce23_28 x
example : tests check_11e05a88ce23_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十四条（节选）　在招生计划执行过程中，可以根据实际情况作适当调整。
条件许可行为
-/
def check_039f9bb9df6c_14 : Rule := ⟨.may, some "在招生计划执行过程中", none, "根据实际情况作适当调整"⟩
theorem rule_039f9bb9df6c_14 (x : Request) :
    basis check_039f9bb9df6c_14 x = .allowed ↔ established check_039f9bb9df6c_14 x :=
  basis_iff check_039f9bb9df6c_14 x
example : tests check_039f9bb9df6c_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第五条（节选）　区法律援助机构受理的法律援助事项属于重大、疑难、复杂的，区司法行政部门可以依法提请市司法行政部门将该法律援助事项交由市法律援助机构办理。
条件许可行为
-/
def check_bae2b395882f_5 : Rule := ⟨.may, some "区法律援助机构受理的法律援助事项属于重大、疑难、复杂的", some "区司法行政部门", "依法提请市司法行政部门将该法律援助事项交由市法律援助机构办理"⟩
theorem rule_bae2b395882f_5 (x : Request) :
    basis check_bae2b395882f_5 x = .allowed ↔ established check_bae2b395882f_5 x :=
  basis_iff check_bae2b395882f_5 x
example : tests check_bae2b395882f_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十条（节选）　单位可以自行对建筑消防设施进行维护保养或者委托消防技术服务机构进行维护保养；
主体许可行为
-/
def check_bb1b3e249e94_20 : Rule := ⟨.may, none, some "单位", "自行对建筑消防设施进行维护保养或者委托消防技术服务机构进行维护保养"⟩
theorem rule_bb1b3e249e94_20 (x : Request) :
    basis check_bb1b3e249e94_20 x = .allowed ↔ established check_bb1b3e249e94_20 x :=
  basis_iff check_bb1b3e249e94_20 x
example : tests check_bb1b3e249e94_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十四条（节选）　火灾事故调查事项较为复杂的，市人民政府可以提级调查。
条件许可行为
-/
def check_bb1b3e249e94_34 : Rule := ⟨.may, some "火灾事故调查事项较为复杂的", some "市人民政府", "提级调查"⟩
theorem rule_bb1b3e249e94_34 (x : Request) :
    basis check_bb1b3e249e94_34 x = .allowed ↔ established check_bb1b3e249e94_34 x :=
  basis_iff check_bb1b3e249e94_34 x
example : tests check_bb1b3e249e94_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十九条（节选）　燃气经营企业予以赔偿后，有权向造成抢修事故的责任者追偿。
条件权利行使
-/
def check_a85441047056_29 : Rule := ⟨.right, some "燃气经营企业予以赔偿后", none, "向造成抢修事故的责任者追偿"⟩
theorem rule_a85441047056_29 (x : Request) :
    basis check_a85441047056_29 x = .entitled ↔ established check_a85441047056_29 x :=
  basis_iff check_a85441047056_29 x
example : tests check_a85441047056_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_a85441047056_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_a85441047056_33 (x : Request) :
    basis check_a85441047056_33 x = .allowed ↔ established check_a85441047056_33 x :=
  basis_iff check_a85441047056_33 x
example : tests check_a85441047056_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十二条（节选）　市、区环境卫生行政主管部门可以聘请生活垃圾分类管理义务监督员。
主体许可行为
-/
def check_3275fa3ccb9d_32 : Rule := ⟨.may, none, some "市、区环境卫生行政主管部门", "聘请生活垃圾分类管理义务监督员"⟩
theorem rule_3275fa3ccb9d_32 (x : Request) :
    basis check_3275fa3ccb9d_32 x = .allowed ↔ established check_3275fa3ccb9d_32 x :=
  basis_iff check_3275fa3ccb9d_32 x
example : tests check_3275fa3ccb9d_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第二十八条（节选）　市人民政府及其有关部门划设非机动车道时，可以根据实际情况配套建设非机动车停车场和停车泊位。
条件许可行为
-/
def check_c6156c519629_28 : Rule := ⟨.may, some "市人民政府及其有关部门划设非机动车道时", none, "根据实际情况配套建设非机动车停车场和停车泊位"⟩
theorem rule_c6156c519629_28 (x : Request) :
    basis check_c6156c519629_28 x = .allowed ↔ established check_c6156c519629_28 x :=
  basis_iff check_c6156c519629_28 x
example : tests check_c6156c519629_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十条（节选）　市公安机关交通管理部门在对违法驾驶人实施行政处罚时，可以进行法制宣传教育并考试；
条件许可行为
-/
def check_c6156c519629_40 : Rule := ⟨.may, some "市公安机关交通管理部门在对违法驾驶人实施行政处罚时", none, "进行法制宣传教育并考试"⟩
theorem rule_c6156c519629_40 (x : Request) :
    basis check_c6156c519629_40 x = .allowed ↔ established check_c6156c519629_40 x :=
  basis_iff check_c6156c519629_40 x
example : tests check_c6156c519629_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c6156c519629_56 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c6156c519629_56 (x : Request) :
    basis check_c6156c519629_56 x = .allowed ↔ established check_c6156c519629_56 x :=
  basis_iff check_c6156c519629_56 x
example : tests check_c6156c519629_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第二十五条（节选）　质监部门可以对有证据表明不符合安全技术规范要求或者存在严重事故隐患的电梯依法实施查封。
主体许可行为
-/
def check_fd313632330b_25 : Rule := ⟨.may, none, some "质监部门", "对有证据表明不符合安全技术规范要求或者存在严重事故隐患的电梯依法实施查封"⟩
theorem rule_fd313632330b_25 (x : Request) :
    basis check_fd313632330b_25 x = .allowed ↔ established check_fd313632330b_25 x :=
  basis_iff check_fd313632330b_25 x
example : tests check_fd313632330b_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第十条（节选）　任何单位和个人有权对违反本办法的行为进行举报、投诉。
主体权利行使
-/
def check_8d2962a991d6_10 : Rule := ⟨.right, none, some "任何单位和个人", "对违反本办法的行为进行举报、投诉"⟩
theorem rule_8d2962a991d6_10 (x : Request) :
    basis check_8d2962a991d6_10 x = .entitled ↔ established check_8d2962a991d6_10 x :=
  basis_iff check_8d2962a991d6_10 x
example : tests check_8d2962a991d6_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第二十四条（节选）　各责任主体需要对预防控制效果进行监测或者评估的，可以委托疾病预防控制机构或者其他专业机构提供服务。
条件许可行为
-/
def check_8d2962a991d6_24 : Rule := ⟨.may, some "各责任主体需要对预防控制效果进行监测或者评估的", none, "委托疾病预防控制机构或者其他专业机构提供服务"⟩
theorem rule_8d2962a991d6_24 (x : Request) :
    basis check_8d2962a991d6_24 x = .allowed ↔ established check_8d2962a991d6_24 x :=
  basis_iff check_8d2962a991d6_24 x
example : tests check_8d2962a991d6_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十四条（节选）　科普组织和科普工作者在科普活动中创造显著社会效益的，可以依照国家和省有关规定申报科技进步奖。
条件许可行为
-/
def check_beea3571e9a6_34 : Rule := ⟨.may, some "科普组织和科普工作者在科普活动中创造显著社会效益的", none, "依照国家和省有关规定申报科技进步奖"⟩
theorem rule_beea3571e9a6_34 (x : Request) :
    basis check_beea3571e9a6_34 x = .allowed ↔ established check_beea3571e9a6_34 x :=
  basis_iff check_beea3571e9a6_34 x
example : tests check_beea3571e9a6_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十四条（节选）　建设单位或者个人拒不停止建设的，城管执法部门可以依法采取查封施工现场和设施等措施。
条件许可行为
-/
def check_8ed4966f512e_14 : Rule := ⟨.may, some "建设单位或者个人拒不停止建设的", some "城管执法部门", "依法采取查封施工现场和设施等措施"⟩
theorem rule_8ed4966f512e_14 (x : Request) :
    basis check_8ed4966f512e_14 x = .allowed ↔ established check_8ed4966f512e_14 x :=
  basis_iff check_8ed4966f512e_14 x
example : tests check_8ed4966f512e_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第九条（节选）　公民、法人和其他组织可以向旅游和文化主管部门提出列入市级或者区级非物质文化遗产代表性项目名录的建议。
主体许可行为
-/
def check_52658ddc8f99_9 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向旅游和文化主管部门提出列入市级或者区级非物质文化遗产代表性项目名录的建议"⟩
theorem rule_52658ddc8f99_9 (x : Request) :
    basis check_52658ddc8f99_9 x = .allowed ↔ established check_52658ddc8f99_9 x :=
  basis_iff check_52658ddc8f99_9 x
example : tests check_52658ddc8f99_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
