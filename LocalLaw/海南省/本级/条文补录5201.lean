import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十六条（节选）　在万泉河从事水上观光旅游、采砂的船只应当持有合法有效的防止水域环境污染的证书或者文书，并按照国家的有关规定配置相应的防污设备和器材。
单类引用要求核对
-/
def check_d858a1088755_26 : Rule :=
  ⟨"在万泉河从事水上观光旅游、采砂的船只应当持有合法有效的防止水域环境污染的证书或者文书，并", "按照国家的有关规定", .national, none, "配置相应的防污设备和器材"⟩
theorem rule_d858a1088755_26 (e : Evidence) :
    review check_d858a1088755_26 e = .conforms ↔ aligned check_d858a1088755_26 e :=
  aligned_iff check_d858a1088755_26 e
example : tests check_d858a1088755_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第十条（节选）　依照国家有关规定设立举报奖励基金，对举报有功人员给予表彰奖励。
单类引用要求核对
-/
def check_70956bc8fbc7_10 : Rule :=
  ⟨"", "依照国家有关规定", .national, none, "设立举报奖励基金，对举报有功人员给予表彰奖励"⟩
theorem rule_70956bc8fbc7_10 (e : Evidence) :
    review check_70956bc8fbc7_10 e = .conforms ↔ aligned check_70956bc8fbc7_10 e :=
  aligned_iff check_70956bc8fbc7_10 e
example : tests check_70956bc8fbc7_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三十一条（节选）　县级以上人民政府按照本省有关规定对接收高龄、失能等经济困难的本地户籍老年人的非营利性养老机构给予床位建设、运营和寄养等补贴。
单类引用要求核对
-/
def check_0d894aa28dd8_31 : Rule :=
  ⟨"县级以上人民政府", "按照本省有关规定", .provincial, none, "对接收高龄、失能等经济困难的本地户籍老年人的非营利性养老机构给予床位建设、运营和寄养等补贴"⟩
theorem rule_0d894aa28dd8_31 (e : Evidence) :
    review check_0d894aa28dd8_31 e = .conforms ↔ aligned check_0d894aa28dd8_31 e :=
  aligned_iff check_0d894aa28dd8_31 e
example : tests check_0d894aa28dd8_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三十三条（节选）　在养老机构就业的城镇登记失业人员、农村转移就业劳动者、高校毕业生、城乡未继续升学的应届初高中毕业生，参加家庭服务、养老服务、居家养老照料、病患陪护等职业培训和职业技能鉴定的，按照本省有关规定，享受相应的补贴。
单类引用要求核对
-/
def check_0d894aa28dd8_33 : Rule :=
  ⟨"在养老机构就业的城镇登记失业人员、农村转移就业劳动者、高校毕业生、城乡未继续升学的应届初高中毕业生，参加家庭服务、养老服务、居家养老照料、病患陪护等职业培训和职业技能鉴定的，", "按照本省有关规定", .provincial, none, "享受相应的补贴"⟩
theorem rule_0d894aa28dd8_33 (e : Evidence) :
    review check_0d894aa28dd8_33 e = .conforms ↔ aligned check_0d894aa28dd8_33 e :=
  aligned_iff check_0d894aa28dd8_33 e
example : tests check_0d894aa28dd8_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十五条（节选）　经济困难的华侨可以按照国家和本省有关规定获得法律援助或者司法救助。
两类引用要求核对
-/
def check_ce186ae79d0c_35 : Rule :=
  ⟨"经济困难的华侨可以", "按照国家和本省有关规定", .national, (some .provincial), "获得法律援助或者司法救助"⟩
theorem rule_ce186ae79d0c_35 (e : Evidence) :
    review check_ce186ae79d0c_35 e = .conforms ↔ aligned check_ce186ae79d0c_35 e :=
  aligned_iff check_ce186ae79d0c_35 e
example : tests check_ce186ae79d0c_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十四条（节选）　政务部门应当广泛征集社会公众对政务信息资源开放的需求，及时制定和调整政务信息资源开放目录，按照国家和本省有关规定将政务信息资源目录中的开放数据向全省统一的政务数据开放平台汇聚开放。
两类引用要求核对
-/
def check_9693e8ff41f2_24 : Rule :=
  ⟨"政务部门应当广泛征集社会公众对政务信息资源开放的需求，及时制定和调整政务信息资源开放目录，", "按照国家和本省有关规定", .national, (some .provincial), "将政务信息资源目录中的开放数据向全省统一的政务数据开放平台汇聚开放"⟩
theorem rule_9693e8ff41f2_24 (e : Evidence) :
    review check_9693e8ff41f2_24 e = .conforms ↔ aligned check_9693e8ff41f2_24 e :=
  aligned_iff check_9693e8ff41f2_24 e
example : tests check_9693e8ff41f2_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十六条（节选）　涉及国家秘密的数据管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_9693e8ff41f2_56 : Rule :=
  ⟨"涉及国家秘密的数据管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9693e8ff41f2_56 (e : Evidence) :
    review check_9693e8ff41f2_56 e = .conforms ↔ aligned check_9693e8ff41f2_56 e :=
  aligned_iff check_9693e8ff41f2_56 e
example : tests check_9693e8ff41f2_56 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十八条（节选）　因结婚男方到女方落户、妇女离婚后在原居住地生活且无住房，申请建房符合条件的，集体经济组织应当安排宅基地，市、县、自治县人民政府应当依照国家和本省的有关规定予以批准。
两类引用要求核对
-/
def check_ca28d14acef3_18 : Rule :=
  ⟨"因结婚男方到女方落户、妇女离婚后在原居住地生活且无住房，申请建房符合条件的，集体经济组织应当安排宅基地，市、县、自治县人民政府应当", "依照国家和本省的有关规定", .national, (some .provincial), "予以批准"⟩
theorem rule_ca28d14acef3_18 (e : Evidence) :
    review check_ca28d14acef3_18 e = .conforms ↔ aligned check_ca28d14acef3_18 e :=
  aligned_iff check_ca28d14acef3_18 e
example : tests check_ca28d14acef3_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四十二条（节选）　省人民政府应当根据国家规定并结合本省实际，逐步提高义务教育学生人均公用经费标准，学生人均公用经费标准应当高于国家标准。
单类引用要求核对
-/
def check_ad1ec645f7f7_42 : Rule :=
  ⟨"省人民政府应当", "根据国家规定", .national, none, "并结合本省实际，逐步提高义务教育学生人均公用经费标准，学生人均公用经费标准应当高于国家标准"⟩
theorem rule_ad1ec645f7f7_42 (e : Evidence) :
    review check_ad1ec645f7f7_42 e = .conforms ↔ aligned check_ad1ec645f7f7_42 e :=
  aligned_iff check_ad1ec645f7f7_42 e
example : tests check_ad1ec645f7f7_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第八条（节选）　本省实行有利于促进就业的金融政策，按照国家规定推进普惠金融发展，引导金融机构加大普惠型小微企业贷款投放，创新有利于促进就业的普惠金融产品。
单类引用要求核对
-/
def check_b63f335a2243_8 : Rule :=
  ⟨"本省实行有利于促进就业的金融政策，", "按照国家规定", .national, none, "推进普惠金融发展，引导金融机构加大普惠型小微企业贷款投放，创新有利于促进就业的普惠金融产品"⟩
theorem rule_b63f335a2243_8 (e : Evidence) :
    review check_b63f335a2243_8 e = .conforms ↔ aligned check_b63f335a2243_8 e :=
  aligned_iff check_b63f335a2243_8 e
example : tests check_b63f335a2243_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第十四条（节选）　对失业人员在创业孵化基地创业的，按照国家和本省有关规定减免相关费用。
两类引用要求核对
-/
def check_b63f335a2243_14 : Rule :=
  ⟨"对失业人员在创业孵化基地创业的，", "按照国家和本省有关规定", .national, (some .provincial), "减免相关费用"⟩
theorem rule_b63f335a2243_14 (e : Evidence) :
    review check_b63f335a2243_14 e = .conforms ↔ aligned check_b63f335a2243_14 e :=
  aligned_iff check_b63f335a2243_14 e
example : tests check_b63f335a2243_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十五条（节选）　供应商提供的货物、工程或者服务存在质量问题的，依照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_fcd4a79e07d1_45 : Rule :=
  ⟨"供应商提供的货物、工程或者服务存在质量问题的，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_fcd4a79e07d1_45 (e : Evidence) :
    review check_fcd4a79e07d1_45 e = .conforms ↔ aligned check_fcd4a79e07d1_45 e :=
  aligned_iff check_fcd4a79e07d1_45 e
example : tests check_fcd4a79e07d1_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三条（节选）　学校、其他教育机构和有关办学单位根据国家和本省的有关规定，自主进行教师管理工作。
两类引用要求核对
-/
def check_bc78baa2e6bb_3 : Rule :=
  ⟨"学校、其他教育机构和有关办学单位", "根据国家和本省的有关规定", .national, (some .provincial), "自主进行教师管理工作"⟩
theorem rule_bc78baa2e6bb_3 (e : Evidence) :
    review check_bc78baa2e6bb_3 e = .conforms ↔ aligned check_bc78baa2e6bb_3 e :=
  aligned_iff check_bc78baa2e6bb_3 e
example : tests check_bc78baa2e6bb_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十二条（节选）　民办学校教师的工资、社会保险、住房和福利，按照国家和本省有关规定由举办者予以保障。
两类引用要求核对
-/
def check_bc78baa2e6bb_22 : Rule :=
  ⟨"民办学校教师的工资、社会保险、住房和福利，", "按照国家和本省有关规定", .national, (some .provincial), "由举办者予以保障"⟩
theorem rule_bc78baa2e6bb_22 (e : Evidence) :
    review check_bc78baa2e6bb_22 e = .conforms ↔ aligned check_bc78baa2e6bb_22 e :=
  aligned_iff check_bc78baa2e6bb_22 e
example : tests check_bc78baa2e6bb_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第四条（节选）　市、县、自治县残疾人联合会按照国家有关规定组织残疾评定，发放《中华人民共和国残疾人证》。
单类引用要求核对
-/
def check_557cbf929148_4 : Rule :=
  ⟨"市、县、自治县残疾人联合会", "按照国家有关规定", .national, none, "组织残疾评定，发放《中华人民共和国残疾人证》"⟩
theorem rule_557cbf929148_4 (e : Evidence) :
    review check_557cbf929148_4 e = .conforms ↔ aligned check_557cbf929148_4 e :=
  aligned_iff check_557cbf929148_4 e
example : tests check_557cbf929148_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第九条（节选）　省人民政府扶持民族自治地方的民族贸易、少数民族特需商品和传统手工业品生产发展，依照国家有关规定对民族贸易企业、少数民族特需商品定点生产企业在投资、金融、税收和财政政策方面给予照顾。
单类引用要求核对
-/
def check_682abff5c0bc_9 : Rule :=
  ⟨"省人民政府扶持民族自治地方的民族贸易、少数民族特需商品和传统手工业品生产发展，", "依照国家有关规定", .national, none, "对民族贸易企业、少数民族特需商品定点生产企业在投资、金融、税收和财政政策方面给予照顾"⟩
theorem rule_682abff5c0bc_9 (e : Evidence) :
    review check_682abff5c0bc_9 e = .conforms ↔ aligned check_682abff5c0bc_9 e :=
  aligned_iff check_682abff5c0bc_9 e
example : tests check_682abff5c0bc_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十二条（节选）　单位和个人应当凭渔业船网工具指标批准书制造、更新改造海洋捕捞渔船，并按照国家和本省有关规定办理渔业船舶相关证书证件后，方可出海作业。
两类引用要求核对
-/
def check_0e1f08581592_22 : Rule :=
  ⟨"单位和个人应当凭渔业船网工具指标批准书制造、更新改造海洋捕捞渔船，并", "按照国家和本省有关规定", .national, (some .provincial), "办理渔业船舶相关证书证件后，方可出海作业"⟩
theorem rule_0e1f08581592_22 (e : Evidence) :
    review check_0e1f08581592_22 e = .conforms ↔ aligned check_0e1f08581592_22 e :=
  aligned_iff check_0e1f08581592_22 e
example : tests check_0e1f08581592_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十二条（节选）　职业教育机构的学生学业期满，经所在教育机构考核合格，由职业教育机构按照国家规定发给学历证书或培训证书。
单类引用要求核对
-/
def check_467d15cffff0_22 : Rule :=
  ⟨"职业教育机构的学生学业期满，经所在教育机构考核合格，由职业教育机构", "按照国家规定", .national, none, "发给学历证书或培训证书"⟩
theorem rule_467d15cffff0_22 (e : Evidence) :
    review check_467d15cffff0_22 e = .conforms ↔ aligned check_467d15cffff0_22 e :=
  aligned_iff check_467d15cffff0_22 e
example : tests check_467d15cffff0_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六条（节选）　审计机关依照有关法律、法规的规定，公开审计结果。
两类引用要求核对
-/
def check_c1ad6430e66b_6 : Rule :=
  ⟨"审计机关", "依照有关法律、法规的规定", .laws, (some .regulations), "公开审计结果"⟩
theorem rule_c1ad6430e66b_6 (e : Evidence) :
    review check_c1ad6430e66b_6 e = .conforms ↔ aligned check_c1ad6430e66b_6 e :=
  aligned_iff check_c1ad6430e66b_6 e
example : tests check_c1ad6430e66b_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十一条（节选）　松涛水库饮用水水源保护区由省人民政府依法划定，其等级划分和管理依照国家有关规定执行。
单类引用要求核对
-/
def check_112288aac7f6_11 : Rule :=
  ⟨"松涛水库饮用水水源保护区由省人民政府依法划定，其等级划分和管理", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_112288aac7f6_11 (e : Evidence) :
    review check_112288aac7f6_11 e = .conforms ↔ aligned check_112288aac7f6_11 e :=
  aligned_iff check_112288aac7f6_11 e
example : tests check_112288aac7f6_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十五条（节选）　森林防火专用车辆按照国家有关规定配备，喷涂标志图案，安装警报器和标志灯具。
单类引用要求核对
-/
def check_e9152350f818_25 : Rule :=
  ⟨"森林防火专用车辆", "按照国家有关规定", .national, none, "配备，喷涂标志图案，安装警报器和标志灯具"⟩
theorem rule_e9152350f818_25 (e : Evidence) :
    review check_e9152350f818_25 e = .conforms ↔ aligned check_e9152350f818_25 e :=
  aligned_iff check_e9152350f818_25 e
example : tests check_e9152350f818_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第八条（节选）　本省实行河长制，按照国家和本省有关规定建立河长体系，分级分段组织领导本行政区域江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护机制。
两类引用要求核对
-/
def check_92329498e39f_8 : Rule :=
  ⟨"本省实行河长制，", "按照国家和本省有关规定", .national, (some .provincial), "建立河长体系，分级分段组织领导本行政区域江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护机制"⟩
theorem rule_92329498e39f_8 (e : Evidence) :
    review check_92329498e39f_8 e = .conforms ↔ aligned check_92329498e39f_8 e :=
  aligned_iff check_92329498e39f_8 e
example : tests check_92329498e39f_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第二十条（节选）　河长、湖长的考核按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_74a952cfd2f9_20 : Rule :=
  ⟨"河长、湖长的考核", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_74a952cfd2f9_20 (e : Evidence) :
    review check_74a952cfd2f9_20 e = .conforms ↔ aligned check_74a952cfd2f9_20 e :=
  aligned_iff check_74a952cfd2f9_20 e
example : tests check_74a952cfd2f9_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十条（节选）　省和沿海市、县、自治县人民政府应当依照国家和本省有关规定储备海上搜救设备、物资，确保海上搜救工作需要。
两类引用要求核对
-/
def check_40a5c8f5e54a_30 : Rule :=
  ⟨"省和沿海市、县、自治县人民政府应当", "依照国家和本省有关规定", .national, (some .provincial), "储备海上搜救设备、物资，确保海上搜救工作需要"⟩
theorem rule_40a5c8f5e54a_30 (e : Evidence) :
    review check_40a5c8f5e54a_30 e = .conforms ↔ aligned check_40a5c8f5e54a_30 e :=
  aligned_iff check_40a5c8f5e54a_30 e
example : tests check_40a5c8f5e54a_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二条（节选）　中央驻琼单位对企业实施行政检查依照国家有关规定执行。
单类引用要求核对
-/
def check_ea681ae97780_2 : Rule :=
  ⟨"中央驻琼单位对企业实施行政检查", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_ea681ae97780_2 (e : Evidence) :
    review check_ea681ae97780_2 e = .conforms ↔ aligned check_ea681ae97780_2 e :=
  aligned_iff check_ea681ae97780_2 e
example : tests check_ea681ae97780_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十七条（节选）　对于生态保护红线准入目录以外，确需占用生态保护红线的国家重大战略项目和国家有关规定允许开展的项目，按照国家相关规定办理。
单类引用要求核对
-/
def check_5b94af03ea2b_17 : Rule :=
  ⟨"对于生态保护红线准入目录以外，确需占用生态保护红线的国家重大战略项目和国家有关规定允许开展的项目，", "按照国家相关规定", .national, none, "办理"⟩
theorem rule_5b94af03ea2b_17 (e : Evidence) :
    review check_5b94af03ea2b_17 e = .conforms ↔ aligned check_5b94af03ea2b_17 e :=
  aligned_iff check_5b94af03ea2b_17 e
example : tests check_5b94af03ea2b_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十一条（节选）　各市县间耕地、永久基本农田、林地、建设用地指标调剂的生态保护补偿按照本省有关规定执行。
单类引用要求核对
-/
def check_edc8d98f497f_11 : Rule :=
  ⟨"各市县间耕地、永久基本农田、林地、建设用地指标调剂的生态保护补偿", "按照本省有关规定", .provincial, none, "执行"⟩
theorem rule_edc8d98f497f_11 (e : Evidence) :
    review check_edc8d98f497f_11 e = .conforms ↔ aligned check_edc8d98f497f_11 e :=
  aligned_iff check_edc8d98f497f_11 e
example : tests check_edc8d98f497f_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十条（节选）　对架空电力线路走廊和地下电缆通道等不改变土地用途的新建电力设施项目和既有管线更新、维护工程，可以根据有关法规的规定实行建设工程规划许可豁免。
单类引用要求核对
-/
def check_b939f600d908_10 : Rule :=
  ⟨"对架空电力线路走廊和地下电缆通道等不改变土地用途的新建电力设施项目和既有管线更新、维护工程，可以", "根据有关法规的规定", .regulations, none, "实行建设工程规划许可豁免"⟩
theorem rule_b939f600d908_10 (e : Evidence) :
    review check_b939f600d908_10 e = .conforms ↔ aligned check_b939f600d908_10 e :=
  aligned_iff check_b939f600d908_10 e
example : tests check_b939f600d908_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第九条（节选）　勘查、开采矿产资源需要占用、使用土地、海域的，依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_06c0be1e6aae_9 : Rule :=
  ⟨"勘查、开采矿产资源需要占用、使用土地、海域的，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_06c0be1e6aae_9 (e : Evidence) :
    review check_06c0be1e6aae_9 e = .conforms ↔ aligned check_06c0be1e6aae_9 e :=
  aligned_iff check_06c0be1e6aae_9 e
example : tests check_06c0be1e6aae_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十条（节选）　省人民政府有关主管部门和市、县、自治县人民政府规范矿产资源开发秩序、整顿违法开发行为不力，自然景观和地质环境遭到严重破坏的，依照国家和本省有关规定对其主要负责人、直接责任人予以问责。
两类引用要求核对
-/
def check_06c0be1e6aae_80 : Rule :=
  ⟨"省人民政府有关主管部门和市、县、自治县人民政府规范矿产资源开发秩序、整顿违法开发行为不力，自然景观和地质环境遭到严重破坏的，", "依照国家和本省有关规定", .national, (some .provincial), "对其主要负责人、直接责任人予以问责"⟩
theorem rule_06c0be1e6aae_80 (e : Evidence) :
    review check_06c0be1e6aae_80 e = .conforms ↔ aligned check_06c0be1e6aae_80 e :=
  aligned_iff check_06c0be1e6aae_80 e
example : tests check_06c0be1e6aae_80 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第六条（节选）　科协所属科技团体的设立、撤销、变更，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_6ad3129aa173_6 : Rule :=
  ⟨"科协所属科技团体的设立、撤销、变更，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_6ad3129aa173_6 (e : Evidence) :
    review check_6ad3129aa173_6 e = .conforms ↔ aligned check_6ad3129aa173_6 e :=
  aligned_iff check_6ad3129aa173_6 e
example : tests check_6ad3129aa173_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十一条（节选）　科协所属企业、事业单位从事技术开发、技术转让、技术咨询、技术培训，依照国家和本省有关规定，享受与同类科技企业事业单位同等优惠待遇。
两类引用要求核对
-/
def check_6ad3129aa173_21 : Rule :=
  ⟨"科协所属企业、事业单位从事技术开发、技术转让、技术咨询、技术培训，", "依照国家和本省有关规定", .national, (some .provincial), "享受与同类科技企业事业单位同等优惠待遇"⟩
theorem rule_6ad3129aa173_21 (e : Evidence) :
    review check_6ad3129aa173_21 e = .conforms ↔ aligned check_6ad3129aa173_21 e :=
  aligned_iff check_6ad3129aa173_21 e
example : tests check_6ad3129aa173_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第七条（节选）　具体划分标准依照国家和本省规定执行。
两类引用要求核对
-/
def check_91fccf5c65b4_7 : Rule :=
  ⟨"具体划分标准", "依照国家和本省规定", .national, (some .provincial), "执行"⟩
theorem rule_91fccf5c65b4_7 (e : Evidence) :
    review check_91fccf5c65b4_7 e = .conforms ↔ aligned check_91fccf5c65b4_7 e :=
  aligned_iff check_91fccf5c65b4_7 e
example : tests check_91fccf5c65b4_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十条（节选）　本省按照国家规定实行有利于节能的价格政策，运用价格手段引导用能单位和个人节能。
单类引用要求核对
-/
def check_2eb23fab9946_30 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "实行有利于节能的价格政策，运用价格手段引导用能单位和个人节能"⟩
theorem rule_2eb23fab9946_30 (e : Evidence) :
    review check_2eb23fab9946_30 e = .conforms ↔ aligned check_2eb23fab9946_30 e :=
  aligned_iff check_2eb23fab9946_30 e
example : tests check_2eb23fab9946_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第十六条（节选）　县级以上人民政府及有关部门应当对合理利用代表性项目的公民、法人和其他组织，在场所提供、宣传推介、产品销售等方面予以支持，按照国家和本省有关规定保障其在税收、行政事业性收费等方面所享受的优惠政策和待遇，并可以根据工作需要采购非物质文化遗产相关产品和服务。
两类引用要求核对
-/
def check_bd265aa28a01_16 : Rule :=
  ⟨"县级以上人民政府及有关部门应当对合理利用代表性项目的公民、法人和其他组织，在场所提供、宣传推介、产品销售等方面予以支持，", "按照国家和本省有关规定", .national, (some .provincial), "保障其在税收、行政事业性收费等方面所享受的优惠政策和待遇，并可以根据工作需要采购非物质文化遗产相关产品和服务"⟩
theorem rule_bd265aa28a01_16 (e : Evidence) :
    review check_bd265aa28a01_16 e = .conforms ↔ aligned check_bd265aa28a01_16 e :=
  aligned_iff check_bd265aa28a01_16 e
example : tests check_bd265aa28a01_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
