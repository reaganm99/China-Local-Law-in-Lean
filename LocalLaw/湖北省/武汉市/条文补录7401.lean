import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十五条（节选）　风景区管委会应当根据国民经济和社会发展规划，会同市文化和旅游主管部门编制风景区文化旅游发展规划，
明列依据与办理记录核对
-/
def check_423e666bec29_35 : Rule :=
  ⟨"风景区管委会", .duty, .plan, "根据国民经济和社会发展规划", "会同市文化和旅游主管部门编制风景区文化旅游发展规划"⟩
theorem rule_423e666bec29_35 (e : Evidence) :
    review check_423e666bec29_35 e = .matched ↔ confirmed check_423e666bec29_35 e :=
  matched_iff check_423e666bec29_35 e
example : tests check_423e666bec29_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四条（节选）　武汉住房公积金管理委员会（以下简称公积金管委会）是武汉地区住房公积金管理的决策机构，依照国务院《住房公积金管理条例》的规定履行管理职责。
明列依据与办理记录核对
-/
def check_e181b4e11718_4 : Rule :=
  ⟨"武汉住房公积金管理委员会（以下简称公积金管委会）是武汉地区住房公积金管理的决策机构，", .record, .rule, "依照国务院《住房公积金管理条例》的规定", "履行管理职责"⟩
theorem rule_e181b4e11718_4 (e : Evidence) :
    review check_e181b4e11718_4 e = .matched ↔ confirmed check_e181b4e11718_4 e :=
  matched_iff check_e181b4e11718_4 e
example : tests check_e181b4e11718_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十条（节选）　学生在学校或者参加学校组织的校外活动受到人身损害的，按照《中华人民共和国侵权责任法》的有关规定认定责任。
明列依据与办理记录核对
-/
def check_7833e3d77cd0_40 : Rule :=
  ⟨"学生在学校或者参加学校组织的校外活动受到人身损害的，", .record, .rule, "按照《中华人民共和国侵权责任法》的有关规定", "认定责任"⟩
theorem rule_7833e3d77cd0_40 (e : Evidence) :
    review check_7833e3d77cd0_40 e = .matched ↔ confirmed check_7833e3d77cd0_40 e :=
  matched_iff check_7833e3d77cd0_40 e
example : tests check_7833e3d77cd0_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十三条（节选）　新建、改建、扩建居民住宅，应当按照一户一结算水表、水表出户的要求设计、建设供水设施。
明列依据与办理记录核对
-/
def check_91bbf04d9f30_13 : Rule :=
  ⟨"新建、改建、扩建居民住宅，", .duty, .requirement, "按照一户一结算水表、水表出户的要求", "设计、建设供水设施"⟩
theorem rule_91bbf04d9f30_13 (e : Evidence) :
    review check_91bbf04d9f30_13 e = .matched ↔ confirmed check_91bbf04d9f30_13 e :=
  matched_iff check_91bbf04d9f30_13 e
example : tests check_91bbf04d9f30_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十六条（节选）　按照保护传统格局、整体风貌和文化内涵的要求，划定保护紫线，
明列依据与办理记录核对
-/
def check_052e8e0f0cf3_16 : Rule :=
  ⟨"", .record, .requirement, "按照保护传统格局、整体风貌和文化内涵的要求", "划定保护紫线"⟩
theorem rule_052e8e0f0cf3_16 (e : Evidence) :
    review check_052e8e0f0cf3_16 e = .matched ↔ confirmed check_052e8e0f0cf3_16 e :=
  matched_iff check_052e8e0f0cf3_16 e
example : tests check_052e8e0f0cf3_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十二条（节选）　风景名胜区规划的编制和审批，依照国务院《风景名胜区条例》等法规的规定执行。
明列依据与办理记录核对
-/
def check_052e8e0f0cf3_32 : Rule :=
  ⟨"风景名胜区规划的编制和审批，", .record, .rule, "依照国务院《风景名胜区条例》等法规的规定", "执行"⟩
theorem rule_052e8e0f0cf3_32 (e : Evidence) :
    review check_052e8e0f0cf3_32 e = .matched ↔ confirmed check_052e8e0f0cf3_32 e :=
  matched_iff check_052e8e0f0cf3_32 e
example : tests check_052e8e0f0cf3_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三条（节选）　政府其他有关部门，按照各自职责依法行使相关管理职能。
明列依据与办理记录核对
-/
def check_1af9c50b099a_3 : Rule :=
  ⟨"政府其他有关部门，", .record, .division, "按照各自职责", "依法行使相关管理职能"⟩
theorem rule_1af9c50b099a_3 (e : Evidence) :
    review check_1af9c50b099a_3 e = .matched ↔ confirmed check_1af9c50b099a_3 e :=
  matched_iff check_1af9c50b099a_3 e
example : tests check_1af9c50b099a_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第五条（节选）　其他有关管理部门，按照各自职责，做好公园有关管理工作。
明列依据与办理记录核对
-/
def check_2312fd1bb6b7_5 : Rule :=
  ⟨"其他有关管理部门，", .record, .division, "按照各自职责", "做好公园有关管理工作"⟩
theorem rule_2312fd1bb6b7_5 (e : Evidence) :
    review check_2312fd1bb6b7_5 e = .matched ↔ confirmed check_2312fd1bb6b7_5 e :=
  matched_iff check_2312fd1bb6b7_5 e
example : tests check_2312fd1bb6b7_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十三条（节选）　市、区城市综合管理主管部门应当按照城市综合管理考核标准，定期对相关部门和单位的城市综合管理工作进行监督检查和考核，
明列依据与办理记录核对
-/
def check_3af3303b7a9b_53 : Rule :=
  ⟨"市、区城市综合管理主管部门", .duty, .standard, "按照城市综合管理考核标准", "定期对相关部门和单位的城市综合管理工作进行监督检查和考核"⟩
theorem rule_3af3303b7a9b_53 (e : Evidence) :
    review check_3af3303b7a9b_53 e = .matched ↔ confirmed check_3af3303b7a9b_53 e :=
  matched_iff check_3af3303b7a9b_53 e
example : tests check_3af3303b7a9b_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十七条（节选）　行政机关或者法律、法规、规章授权的组织依照法定职责和法定程序，开展行政调解，
明列依据与办理记录核对
-/
def check_a15f76180be2_27 : Rule :=
  ⟨"行政机关或者法律、法规、规章授权的组织", .record, .process, "依照法定职责和法定程序", "开展行政调解"⟩
theorem rule_a15f76180be2_27 (e : Evidence) :
    review check_a15f76180be2_27 e = .matched ↔ confirmed check_a15f76180be2_27 e :=
  matched_iff check_a15f76180be2_27 e
example : tests check_a15f76180be2_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第九条（节选）　出版公开发行的宗教出版物，按照国家出版管理的规定办理。
明列依据与办理记录核对
-/
def check_95f689ff31a6_9 : Rule :=
  ⟨"出版公开发行的宗教出版物，", .record, .rule, "按照国家出版管理的规定", "办理"⟩
theorem rule_95f689ff31a6_9 (e : Evidence) :
    review check_95f689ff31a6_9 e = .matched ↔ confirmed check_95f689ff31a6_9 e :=
  matched_iff check_95f689ff31a6_9 e
example : tests check_95f689ff31a6_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十六条（节选）　采用合同能源管理等方式实施节能改造的，按照规定享受税收优惠、资金补助。
明列依据与办理记录核对
-/
def check_f13be06f7fe1_46 : Rule :=
  ⟨"采用合同能源管理等方式实施节能改造的，", .record, .rule, "按照规定", "享受税收优惠、资金补助"⟩
theorem rule_f13be06f7fe1_46 (e : Evidence) :
    review check_f13be06f7fe1_46 e = .matched ↔ confirmed check_f13be06f7fe1_46 e :=
  matched_iff check_f13be06f7fe1_46 e
example : tests check_f13be06f7fe1_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第五条（节选）　政府有关部门按照职责规定，共同做好残疾人工作，
明列依据与办理记录核对
-/
def check_088f7da97324_5 : Rule :=
  ⟨"政府有关部门", .record, .rule, "按照职责规定", "共同做好残疾人工作"⟩
theorem rule_088f7da97324_5 (e : Evidence) :
    review check_088f7da97324_5 e = .matched ↔ confirmed check_088f7da97324_5 e :=
  matched_iff check_088f7da97324_5 e
example : tests check_088f7da97324_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十九条（节选）　高速公路通行规定按照道路交通安全法律、法规的有关规定执行。
明列依据与办理记录核对
-/
def check_d0d85bf6baa2_79 : Rule :=
  ⟨"高速公路通行规定", .record, .rule, "按照道路交通安全法律、法规的有关规定", "执行"⟩
theorem rule_d0d85bf6baa2_79 (e : Evidence) :
    review check_d0d85bf6baa2_79 e = .matched ↔ confirmed check_d0d85bf6baa2_79 e :=
  matched_iff check_d0d85bf6baa2_79 e
example : tests check_d0d85bf6baa2_79 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十七条（节选）　民族用品定点生产企业按国家规定享受优惠待遇。
明列依据与办理记录核对
-/
def check_99f506cd5744_17 : Rule :=
  ⟨"民族用品定点生产企业", .record, .rule, "按国家规定", "享受优惠待遇"⟩
theorem rule_99f506cd5744_17 (e : Evidence) :
    review check_99f506cd5744_17 e = .matched ↔ confirmed check_99f506cd5744_17 e :=
  matched_iff check_99f506cd5744_17 e
example : tests check_99f506cd5744_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十九条（节选）　少数民族公民参加本民族重大节日活动的，假期和待遇按国家有关规定执行。
明列依据与办理记录核对
-/
def check_99f506cd5744_29 : Rule :=
  ⟨"少数民族公民参加本民族重大节日活动的，假期和待遇", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_99f506cd5744_29 (e : Evidence) :
    review check_99f506cd5744_29 e = .matched ↔ confirmed check_99f506cd5744_29 e :=
  matched_iff check_99f506cd5744_29 e
example : tests check_99f506cd5744_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十四条（节选）　工会会员按月缴纳会费，会费标准按照中华全国总工会有关规定执行。
明列依据与办理记录核对
-/
def check_045fd4103b9f_34 : Rule :=
  ⟨"工会会员按月缴纳会费，会费标准", .record, .rule, "按照中华全国总工会有关规定", "执行"⟩
theorem rule_045fd4103b9f_34 (e : Evidence) :
    review check_045fd4103b9f_34 e = .matched ↔ confirmed check_045fd4103b9f_34 e :=
  matched_iff check_045fd4103b9f_34 e
example : tests check_045fd4103b9f_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第七条（节选）　市人民政府根据国土空间规划，组织编制环境卫生设施、景观灯光设施、户外广告设施等市容环境卫生专项规划。
明列依据与办理记录核对
-/
def check_9ac0f760eb03_7 : Rule :=
  ⟨"市人民政府", .record, .plan, "根据国土空间规划", "组织编制环境卫生设施、景观灯光设施、户外广告设施等市容环境卫生专项规划"⟩
theorem rule_9ac0f760eb03_7 (e : Evidence) :
    review check_9ac0f760eb03_7 e = .matched ↔ confirmed check_9ac0f760eb03_7 e :=
  matched_iff check_9ac0f760eb03_7 e
example : tests check_9ac0f760eb03_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十五条（节选）　吸纳符合条件劳动者的托育服务组织，按照规定享受社会保险补贴。
明列依据与办理记录核对
-/
def check_a361da0f0272_25 : Rule :=
  ⟨"吸纳符合条件劳动者的托育服务组织，", .record, .rule, "按照规定", "享受社会保险补贴"⟩
theorem rule_a361da0f0272_25 (e : Evidence) :
    review check_a361da0f0272_25 e = .matched ↔ confirmed check_a361da0f0272_25 e :=
  matched_iff check_a361da0f0272_25 e
example : tests check_a361da0f0272_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第五条（节选）　其他有关部门按照各自职责做好与技术市场相关的管理和服务工作，
明列依据与办理记录核对
-/
def check_95c40482375e_5 : Rule :=
  ⟨"其他有关部门", .record, .division, "按照各自职责", "做好与技术市场相关的管理和服务工作"⟩
theorem rule_95c40482375e_5 (e : Evidence) :
    review check_95c40482375e_5 e = .matched ↔ confirmed check_95c40482375e_5 e :=
  matched_iff check_95c40482375e_5 e
example : tests check_95c40482375e_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二条（节选）　电影放映和文物经营活动，按国家、省有关规定管理。
明列依据与办理记录核对
-/
def check_1ec5836c191b_2 : Rule :=
  ⟨"电影放映和文物经营活动，", .record, .rule, "按国家、省有关规定", "管理"⟩
theorem rule_1ec5836c191b_2 (e : Evidence) :
    review check_1ec5836c191b_2 e = .matched ↔ confirmed check_1ec5836c191b_2 e :=
  matched_iff check_1ec5836c191b_2 e
example : tests check_1ec5836c191b_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十六条（节选）　奖励和表彰见义勇为人员，按照规定保障其合法权益，
明列依据与办理记录核对
-/
def check_5d0326d43d71_16 : Rule :=
  ⟨"奖励和表彰见义勇为人员，", .record, .rule, "按照规定", "保障其合法权益"⟩
theorem rule_5d0326d43d71_16 (e : Evidence) :
    review check_5d0326d43d71_16 e = .matched ↔ confirmed check_5d0326d43d71_16 e :=
  matched_iff check_5d0326d43d71_16 e
example : tests check_5d0326d43d71_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五十一条（节选）　评定和复核的标准、程序，按照国家、省和市有关规定执行。
明列依据与办理记录核对
-/
def check_8ae7d6606ffe_51 : Rule :=
  ⟨"评定和复核的标准、程序，", .record, .rule, "按照国家、省和市有关规定", "执行"⟩
theorem rule_8ae7d6606ffe_51 (e : Evidence) :
    review check_8ae7d6606ffe_51 e = .matched ↔ confirmed check_8ae7d6606ffe_51 e :=
  matched_iff check_8ae7d6606ffe_51 e
example : tests check_8ae7d6606ffe_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十一条（节选）　工程建设、科学技术研究等项目的档案鉴定、验收按《湖北省档案管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_2b7db9dc2ddb_11 : Rule :=
  ⟨"工程建设、科学技术研究等项目的档案鉴定、验收", .record, .rule, "按《湖北省档案管理条例》的规定", "执行"⟩
theorem rule_2b7db9dc2ddb_11 (e : Evidence) :
    review check_2b7db9dc2ddb_11 e = .matched ↔ confirmed check_2b7db9dc2ddb_11 e :=
  matched_iff check_2b7db9dc2ddb_11 e
example : tests check_2b7db9dc2ddb_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十四条（节选）　国有企业产权或经营方式发生变动的，其档案处置按国家有关规定办理。
明列依据与办理记录核对
-/
def check_2b7db9dc2ddb_14 : Rule :=
  ⟨"国有企业产权或经营方式发生变动的，其档案处置", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_2b7db9dc2ddb_14 (e : Evidence) :
    review check_2b7db9dc2ddb_14 e = .matched ↔ confirmed check_2b7db9dc2ddb_14 e :=
  matched_iff check_2b7db9dc2ddb_14 e
example : tests check_2b7db9dc2ddb_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十七条（节选）　国家所有的档案复制件的交换、转让和出卖，按国家规定办理。
明列依据与办理记录核对
-/
def check_2b7db9dc2ddb_17 : Rule :=
  ⟨"国家所有的档案复制件的交换、转让和出卖，", .record, .rule, "按国家规定", "办理"⟩
theorem rule_2b7db9dc2ddb_17 (e : Evidence) :
    review check_2b7db9dc2ddb_17 e = .matched ↔ confirmed check_2b7db9dc2ddb_17 e :=
  matched_iff check_2b7db9dc2ddb_17 e
example : tests check_2b7db9dc2ddb_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十四条（节选）　林果种苗的选育、引进、生产、经营、使用和管理，按照《中华人民共和国种子法》的规定执行。
明列依据与办理记录核对
-/
def check_5119c85ef7da_24 : Rule :=
  ⟨"林果种苗的选育、引进、生产、经营、使用和管理，", .record, .rule, "按照《中华人民共和国种子法》的规定", "执行"⟩
theorem rule_5119c85ef7da_24 (e : Evidence) :
    review check_5119c85ef7da_24 e = .matched ↔ confirmed check_5119c85ef7da_24 e :=
  matched_iff check_5119c85ef7da_24 e
example : tests check_5119c85ef7da_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十三条（节选）　皆伐林木，按照国家和省的有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_5119c85ef7da_33 : Rule :=
  ⟨"皆伐林木，", .record, .rule, "按照国家和省的有关法律、法规的规定", "执行"⟩
theorem rule_5119c85ef7da_33 (e : Evidence) :
    review check_5119c85ef7da_33 e = .matched ↔ confirmed check_5119c85ef7da_33 e :=
  matched_iff check_5119c85ef7da_33 e
example : tests check_5119c85ef7da_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十六条（节选）　市人民政府有关部门会同市测绘主管部门，按照职责分工编制专业测绘规划，
明列依据与办理记录核对
-/
def check_b34aa2023799_16 : Rule :=
  ⟨"市人民政府有关部门会同市测绘主管部门，", .record, .division, "按照职责分工", "编制专业测绘规划"⟩
theorem rule_b34aa2023799_16 (e : Evidence) :
    review check_b34aa2023799_16 e = .matched ↔ confirmed check_b34aa2023799_16 e :=
  matched_iff check_b34aa2023799_16 e
example : tests check_b34aa2023799_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十三条（节选）　台湾同胞投资者开发利用国有荒山、荒滩的，按照国家和本省节约集约用地的有关规定办理；
明列依据与办理记录核对
-/
def check_22888001b60e_13 : Rule :=
  ⟨"台湾同胞投资者开发利用国有荒山、荒滩的，", .record, .rule, "按照国家和本省节约集约用地的有关规定", "办理"⟩
theorem rule_22888001b60e_13 (e : Evidence) :
    review check_22888001b60e_13 e = .matched ↔ confirmed check_22888001b60e_13 e :=
  matched_iff check_22888001b60e_13 e
example : tests check_22888001b60e_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三条（节选）　开发区实行沿海开放城市经济技术开发区的政策和管理体制，按照武汉市经济发展长远规划，遵循外引和内联相结合的原则，
明列依据与办理记录核对
-/
def check_159c8e3f5e67_3 : Rule :=
  ⟨"开发区实行沿海开放城市经济技术开发区的政策和管理体制，", .record, .plan, "按照武汉市经济发展长远规划", "遵循外引和内联相结合的原则"⟩
theorem rule_159c8e3f5e67_3 (e : Evidence) :
    review check_159c8e3f5e67_3 e = .matched ↔ confirmed check_159c8e3f5e67_3 e :=
  matched_iff check_159c8e3f5e67_3 e
example : tests check_159c8e3f5e67_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
