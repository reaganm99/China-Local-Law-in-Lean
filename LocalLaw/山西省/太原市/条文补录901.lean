import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十二条（节选）　当事人对人民政府的处理决定不服的，可以依法向人民法院起诉；
条件许可行为
-/
def check_22dbd4157278_12 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, "依法向人民法院起诉"⟩
theorem rule_22dbd4157278_12 (x : Request) :
    basis check_22dbd4157278_12 x = .allowed ↔ established check_22dbd4157278_12 x :=
  basis_iff check_22dbd4157278_12 x
example : tests check_22dbd4157278_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十七条（节选）　对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_22dbd4157278_17 : Rule := ⟨.may, some "对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_22dbd4157278_17 (x : Request) :
    basis check_22dbd4157278_17 x = .allowed ↔ established check_22dbd4157278_17 x :=
  basis_iff check_22dbd4157278_17 x
example : tests check_22dbd4157278_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第四条（节选）　外国及港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构可以申请缴存住房公积金。
主体许可行为
-/
def check_9910a0d76cfa_4 : Rule := ⟨.may, none, some "外国及港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构", "申请缴存住房公积金"⟩
theorem rule_9910a0d76cfa_4 (x : Request) :
    basis check_9910a0d76cfa_4 x = .allowed ↔ established check_9910a0d76cfa_4 x :=
  basis_iff check_9910a0d76cfa_4 x
example : tests check_9910a0d76cfa_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第八条（节选）　职工有权要求所在单位按照规定为其设立住房公积金账户和按时足额缴存住房公积金；
主体权利行使
-/
def check_9910a0d76cfa_8 : Rule := ⟨.right, none, some "职工", "要求所在单位按照规定为其设立住房公积金账户和按时足额缴存住房公积金"⟩
theorem rule_9910a0d76cfa_8 (x : Request) :
    basis check_9910a0d76cfa_8 x = .entitled ↔ established check_9910a0d76cfa_8 x :=
  basis_iff check_9910a0d76cfa_8 x
example : tests check_9910a0d76cfa_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第七条（节选）　市、县（市、区）人民政府可以采取政府购买服务、专项补贴等方式支持体育事业发展。
主体许可行为
-/
def check_c7284fbcbe79_7 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "采取政府购买服务、专项补贴等方式支持体育事业发展"⟩
theorem rule_c7284fbcbe79_7 (x : Request) :
    basis check_c7284fbcbe79_7 x = .allowed ↔ established check_c7284fbcbe79_7 x :=
  basis_iff check_c7284fbcbe79_7 x
example : tests check_c7284fbcbe79_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十八条（节选）　学校可以根据需要设立专（兼）职教练员岗位。
主体许可行为
-/
def check_c7284fbcbe79_28 : Rule := ⟨.may, none, some "学校", "根据需要设立专（兼）职教练员岗位"⟩
theorem rule_c7284fbcbe79_28 (x : Request) :
    basis check_c7284fbcbe79_28 x = .allowed ↔ established check_c7284fbcbe79_28 x :=
  basis_iff check_c7284fbcbe79_28 x
example : tests check_c7284fbcbe79_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第四十一条（节选）　有关部门可以委托依法成立的管理公园事务的事业性组织实施行政处罚。
主体许可行为
-/
def check_22daefde6d10_41 : Rule := ⟨.may, none, some "有关部门", "委托依法成立的管理公园事务的事业性组织实施行政处罚"⟩
theorem rule_22daefde6d10_41 (x : Request) :
    basis check_22daefde6d10_41 x = .allowed ↔ established check_22daefde6d10_41 x :=
  basis_iff check_22daefde6d10_41 x
example : tests check_22daefde6d10_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十四条（节选）　居民委员会、业主委员会可以划定本居住区内的犬只活动区域。
主体许可行为
-/
def check_8d9d6755b5dc_24 : Rule := ⟨.may, none, some "居民委员会、业主委员会", "划定本居住区内的犬只活动区域"⟩
theorem rule_8d9d6755b5dc_24 (x : Request) :
    basis check_8d9d6755b5dc_24 x = .allowed ↔ established check_8d9d6755b5dc_24 x :=
  basis_iff check_8d9d6755b5dc_24 x
example : tests check_8d9d6755b5dc_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第八条（节选）　任何单位和个人有权对农村自建房建设中的违法行为进行劝阻或者举报。
主体权利行使
-/
def check_76cfd516c917_8 : Rule := ⟨.right, none, some "任何单位和个人", "对农村自建房建设中的违法行为进行劝阻或者举报"⟩
theorem rule_76cfd516c917_8 (x : Request) :
    basis check_76cfd516c917_8 x = .entitled ↔ established check_76cfd516c917_8 x :=
  basis_iff check_76cfd516c917_8 x
example : tests check_76cfd516c917_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十八条（节选）　单位和个人可以通过志愿者组织参与医疗急救志愿服务活动。
主体许可行为
-/
def check_02613bc8e383_18 : Rule := ⟨.may, none, some "单位和个人", "通过志愿者组织参与医疗急救志愿服务活动"⟩
theorem rule_02613bc8e383_18 (x : Request) :
    basis check_02613bc8e383_18 x = .allowed ↔ established check_02613bc8e383_18 x :=
  basis_iff check_02613bc8e383_18 x
example : tests check_02613bc8e383_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十四条（节选）　市、县（市、区）人民政府可以发起设立博物馆发展社会基金。
主体许可行为
-/
def check_d61fdf7a08d0_14 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "发起设立博物馆发展社会基金"⟩
theorem rule_d61fdf7a08d0_14 (x : Request) :
    basis check_d61fdf7a08d0_14 x = .allowed ↔ established check_d61fdf7a08d0_14 x :=
  basis_iff check_d61fdf7a08d0_14 x
example : tests check_d61fdf7a08d0_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十五条（节选）　任何单位和个人有权劝阻和向各级人民政府及其有关主管部门举报损坏、破坏历史文化名城、名镇、名村、传统村落、历史文化街区和历史建筑的行为。
主体权利行使
-/
def check_0484d56bea63_45 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和向各级人民政府及其有关主管部门举报损坏、破坏历史文化名城、名镇、名村、传统村落、历史文化街区和历史建筑的行为"⟩
theorem rule_0484d56bea63_45 (x : Request) :
    basis check_0484d56bea63_45 x = .entitled ↔ established check_0484d56bea63_45 x :=
  basis_iff check_0484d56bea63_45 x
example : tests check_0484d56bea63_45 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第八条（节选）　任何单位和个人有权对违法生产、销售、使用新型墙体材料以及违法生产、销售、使用粘土砖等行为进行举报投诉。
主体权利行使
-/
def check_fa05841297a5_8 : Rule := ⟨.right, none, some "任何单位和个人", "对违法生产、销售、使用新型墙体材料以及违法生产、销售、使用粘土砖等行为进行举报投诉"⟩
theorem rule_fa05841297a5_8 (x : Request) :
    basis check_fa05841297a5_8 x = .entitled ↔ established check_fa05841297a5_8 x :=
  basis_iff check_fa05841297a5_8 x
example : tests check_fa05841297a5_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第九条（节选）　公民、法人或者其他组织可以依法申请注册新型墙体材料生产企业。
主体许可行为
-/
def check_fa05841297a5_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "依法申请注册新型墙体材料生产企业"⟩
theorem rule_fa05841297a5_9 (x : Request) :
    basis check_fa05841297a5_9 x = .allowed ↔ established check_fa05841297a5_9 x :=
  basis_iff check_fa05841297a5_9 x
example : tests check_fa05841297a5_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第八条（节选）　任何单位和个人有权对破坏城乡环境卫生设施的行为进行举报。
主体权利行使
-/
def check_a40f2a7cf73e_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城乡环境卫生设施的行为进行举报"⟩
theorem rule_a40f2a7cf73e_8 (x : Request) :
    basis check_a40f2a7cf73e_8 x = .entitled ↔ established check_a40f2a7cf73e_8 x :=
  basis_iff check_a40f2a7cf73e_8 x
example : tests check_a40f2a7cf73e_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十七条（节选）　市、县（市、区）人民政府城乡环境卫生主管部门可以根据实际需要在园林绿地、便道、高架桥下等地带设置移动式公共厕所。
主体许可行为
-/
def check_a40f2a7cf73e_17 : Rule := ⟨.may, none, some "市、县（市、区）人民政府城乡环境卫生主管部门", "根据实际需要在园林绿地、便道、高架桥下等地带设置移动式公共厕所"⟩
theorem rule_a40f2a7cf73e_17 (x : Request) :
    basis check_a40f2a7cf73e_17 x = .allowed ↔ established check_a40f2a7cf73e_17 x :=
  basis_iff check_a40f2a7cf73e_17 x
example : tests check_a40f2a7cf73e_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十条（节选）　市、县（市、区）人民政府城乡环境卫生主管部门可以委托城乡环境卫生专业产权单位或者经营单位管理和维护城乡环境卫生设施的保洁、保养、维修和更新等工作。
主体许可行为
-/
def check_a40f2a7cf73e_20 : Rule := ⟨.may, none, some "市、县（市、区）人民政府城乡环境卫生主管部门", "委托城乡环境卫生专业产权单位或者经营单位管理和维护城乡环境卫生设施的保洁、保养、维修和更新等工作"⟩
theorem rule_a40f2a7cf73e_20 (x : Request) :
    basis check_a40f2a7cf73e_20 x = .allowed ↔ established check_a40f2a7cf73e_20 x :=
  basis_iff check_a40f2a7cf73e_20 x
example : tests check_a40f2a7cf73e_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十九条（节选）　用户对计量水表准确度有异议的，可以向城市供水企业提出校表申请。
条件许可行为
-/
def check_ab59f7882512_29 : Rule := ⟨.may, some "用户对计量水表准确度有异议的", none, "向城市供水企业提出校表申请"⟩
theorem rule_ab59f7882512_29 (x : Request) :
    basis check_ab59f7882512_29 x = .allowed ↔ established check_ab59f7882512_29 x :=
  basis_iff check_ab59f7882512_29 x
example : tests check_ab59f7882512_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第五十条（节选）　收取预付款的，可以并处已收取的预付款百分之一以下的罚款。
条件许可行为
-/
def check_e25811167d23_50 : Rule := ⟨.may, some "收取预付款的", none, "并处已收取的预付款百分之一以下的罚款"⟩
theorem rule_e25811167d23_50 (x : Request) :
    basis check_e25811167d23_50 x = .allowed ↔ established check_e25811167d23_50 x :=
  basis_iff check_e25811167d23_50 x
example : tests check_e25811167d23_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十四条（节选）　逾期不完成的，可以处绿化工程造价百分之五以上百分之十以下罚款。
条件许可行为
-/
def check_c2ddfae5d921_44 : Rule := ⟨.may, some "逾期不完成的", none, "处绿化工程造价百分之五以上百分之十以下罚款"⟩
theorem rule_c2ddfae5d921_44 (x : Request) :
    basis check_c2ddfae5d921_44 x = .allowed ↔ established check_c2ddfae5d921_44 x :=
  basis_iff check_c2ddfae5d921_44 x
example : tests check_c2ddfae5d921_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二十条（节选）　对有条件使用再生水而不使用的，城市节约用水主管部门可以核减用水计划。
条件许可行为
-/
def check_eb9b05a7743c_20 : Rule := ⟨.may, some "对有条件使用再生水而不使用的", some "城市节约用水主管部门", "核减用水计划"⟩
theorem rule_eb9b05a7743c_20 (x : Request) :
    basis check_eb9b05a7743c_20 x = .allowed ↔ established check_eb9b05a7743c_20 x :=
  basis_iff check_eb9b05a7743c_20 x
example : tests check_eb9b05a7743c_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十四条（节选）　规划主管部门在对违法建设工程处理结案前，可以停止办理违法建设单位或者个人其他建设工程的规划审批手续。
条件许可行为
-/
def check_177735afc76c_44 : Rule := ⟨.may, some "规划主管部门在对违法建设工程处理结案前", none, "停止办理违法建设单位或者个人其他建设工程的规划审批手续"⟩
theorem rule_177735afc76c_44 (x : Request) :
    basis check_177735afc76c_44 x = .allowed ↔ established check_177735afc76c_44 x :=
  basis_iff check_177735afc76c_44 x
example : tests check_177735afc76c_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十三条（节选）　制止无效时，可以要求市或者县（市、区）市容环境卫生主管部门予以处理。
条件许可行为
-/
def check_978e1ca95937_13 : Rule := ⟨.may, some "制止无效时", none, "要求市或者县（市、区）市容环境卫生主管部门予以处理"⟩
theorem rule_978e1ca95937_13 (x : Request) :
    basis check_978e1ca95937_13 x = .allowed ↔ established check_978e1ca95937_13 x :=
  basis_iff check_978e1ca95937_13 x
example : tests check_978e1ca95937_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第九条（节选）　任何单位和个人有权对违反城市规划设置户外广告设施的行为进行检举和控告。
主体权利行使
-/
def check_ade98f2ce3fb_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违反城市规划设置户外广告设施的行为进行检举和控告"⟩
theorem rule_ade98f2ce3fb_9 (x : Request) :
    basis check_ade98f2ce3fb_9 x = .entitled ↔ established check_ade98f2ce3fb_9 x :=
  basis_iff check_ade98f2ce3fb_9 x
example : tests check_ade98f2ce3fb_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十六条（节选）　当事人对规划行政部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_ade98f2ce3fb_36 : Rule := ⟨.may, some "当事人对规划行政部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ade98f2ce3fb_36 (x : Request) :
    basis check_ade98f2ce3fb_36 x = .allowed ↔ established check_ade98f2ce3fb_36 x :=
  basis_iff check_ade98f2ce3fb_36 x
example : tests check_ade98f2ce3fb_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十七条（节选）　女职工集中的国家机关、企业事业单位可以按照有关规定配备独立的母婴室。
主体许可行为
-/
def check_d817394c7037_27 : Rule := ⟨.may, none, some "女职工集中的国家机关、企业事业单位", "按照有关规定配备独立的母婴室"⟩
theorem rule_d817394c7037_27 (x : Request) :
    basis check_d817394c7037_27 x = .allowed ↔ established check_d817394c7037_27 x :=
  basis_iff check_d817394c7037_27 x
example : tests check_d817394c7037_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第十一条（节选）　指定专人的，可以聘请文物保护员负责管理。
条件许可行为
-/
def check_b305528cc6c1_11 : Rule := ⟨.may, some "指定专人的", none, "聘请文物保护员负责管理"⟩
theorem rule_b305528cc6c1_11 (x : Request) :
    basis check_b305528cc6c1_11 x = .allowed ↔ established check_b305528cc6c1_11 x :=
  basis_iff check_b305528cc6c1_11 x
example : tests check_b305528cc6c1_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十五条（节选）　逾期未改正的，文物主管部门可以指定其他具备文物收藏条件的文物收藏单位代为保管。
条件许可行为
-/
def check_b305528cc6c1_25 : Rule := ⟨.may, some "逾期未改正的", some "文物主管部门", "指定其他具备文物收藏条件的文物收藏单位代为保管"⟩
theorem rule_b305528cc6c1_25 (x : Request) :
    basis check_b305528cc6c1_25 x = .allowed ↔ established check_b305528cc6c1_25 x :=
  basis_iff check_b305528cc6c1_25 x
example : tests check_b305528cc6c1_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第八条（节选）　任何单位和个人有权对破坏晋阳湖生态环境的行为进行劝阻或者举报。
主体权利行使
-/
def check_d7d3b02e592c_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏晋阳湖生态环境的行为进行劝阻或者举报"⟩
theorem rule_d7d3b02e592c_8 (x : Request) :
    basis check_d7d3b02e592c_8 x = .entitled ↔ established check_d7d3b02e592c_8 x :=
  basis_iff check_d7d3b02e592c_8 x
example : tests check_d7d3b02e592c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十条（节选）　市、县（市、区）生态环境主管部门可以在机动车集中停放地、维修地对在用机动车大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_6ba9e0822b7a_20 : Rule := ⟨.may, none, some "市、县（市、区）生态环境主管部门", "在机动车集中停放地、维修地对在用机动车大气污染物排放状况进行监督抽测"⟩
theorem rule_6ba9e0822b7a_20 (x : Request) :
    basis check_6ba9e0822b7a_20 x = .allowed ↔ established check_6ba9e0822b7a_20 x :=
  basis_iff check_6ba9e0822b7a_20 x
example : tests check_6ba9e0822b7a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第十六条（节选）　一个物业管理区域内业主在300户以上的，可以采取楼（幢）、单元、楼层等为单位的方式推举一名业主参加业主大会会议。
条件许可行为
-/
def check_a9475638fdb3_16 : Rule := ⟨.may, some "一个物业管理区域内业主在300户以上的", none, "采取楼（幢）、单元、楼层等为单位的方式推举一名业主参加业主大会会议"⟩
theorem rule_a9475638fdb3_16 (x : Request) :
    basis check_a9475638fdb3_16 x = .allowed ↔ established check_a9475638fdb3_16 x :=
  basis_iff check_a9475638fdb3_16 x
example : tests check_a9475638fdb3_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十二条（节选）　物业服务企业可以选聘专业性服务企业承担专项服务业务。
主体许可行为
-/
def check_a9475638fdb3_32 : Rule := ⟨.may, none, some "物业服务企业", "选聘专业性服务企业承担专项服务业务"⟩
theorem rule_a9475638fdb3_32 (x : Request) :
    basis check_a9475638fdb3_32 x = .allowed ↔ established check_a9475638fdb3_32 x :=
  basis_iff check_a9475638fdb3_32 x
example : tests check_a9475638fdb3_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第九条（节选）　科技风险投资机构可以采用有限责任公司、股份有限公司、有限合伙等企业组织形式。
主体许可行为
-/
def check_4bca7d91571b_9 : Rule := ⟨.may, none, some "科技风险投资机构", "采用有限责任公司、股份有限公司、有限合伙等企业组织形式"⟩
theorem rule_4bca7d91571b_9 (x : Request) :
    basis check_4bca7d91571b_9 x = .allowed ↔ established check_4bca7d91571b_9 x :=
  basis_iff check_4bca7d91571b_9 x
example : tests check_4bca7d91571b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十二条（节选）　如果主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_ed9f88aacf0d_32 : Rule := ⟨.may, some "如果主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_ed9f88aacf0d_32 (x : Request) :
    basis check_ed9f88aacf0d_32 x = .allowed ↔ established check_ed9f88aacf0d_32 x :=
  basis_iff check_ed9f88aacf0d_32 x
example : tests check_ed9f88aacf0d_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十三条（节选）　市人民政府、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释要求。
主体许可行为
-/
def check_ed9f88aacf0d_53 : Rule := ⟨.may, none, some "市人民政府、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", "向市人民代表大会常务委员会提出法规解释要求"⟩
theorem rule_ed9f88aacf0d_53 (x : Request) :
    basis check_ed9f88aacf0d_53 x = .allowed ↔ established check_ed9f88aacf0d_53 x :=
  basis_iff check_ed9f88aacf0d_53 x
example : tests check_ed9f88aacf0d_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十三条（节选）　地方性法规实施后，市人民代表大会有关专门委员会、常务委员会工作机构可以适时组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
条件许可行为
-/
def check_ed9f88aacf0d_73 : Rule := ⟨.may, some "地方性法规实施后", some "市人民代表大会有关专门委员会、常务委员会工作机构", "适时组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_ed9f88aacf0d_73 (x : Request) :
    basis check_ed9f88aacf0d_73 x = .allowed ↔ established check_ed9f88aacf0d_73 x :=
  basis_iff check_ed9f88aacf0d_73 x
example : tests check_ed9f88aacf0d_73 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十五条（节选）　尚无国家标准、行业标准的，市人民政府可以组织拟定地方绿色标准。
条件许可行为
-/
def check_85861e3d6f3a_15 : Rule := ⟨.may, some "尚无国家标准、行业标准的", some "市人民政府", "组织拟定地方绿色标准"⟩
theorem rule_85861e3d6f3a_15 (x : Request) :
    basis check_85861e3d6f3a_15 x = .allowed ↔ established check_85861e3d6f3a_15 x :=
  basis_iff check_85861e3d6f3a_15 x
example : tests check_85861e3d6f3a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十二条（节选）　市、县（市、区）人民政府可以委托有条件的行业协会等社会组织开展促进绿色转型的公共服务。
主体许可行为
-/
def check_85861e3d6f3a_52 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "委托有条件的行业协会等社会组织开展促进绿色转型的公共服务"⟩
theorem rule_85861e3d6f3a_52 (x : Request) :
    basis check_85861e3d6f3a_52 x = .allowed ↔ established check_85861e3d6f3a_52 x :=
  basis_iff check_85861e3d6f3a_52 x
example : tests check_85861e3d6f3a_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
