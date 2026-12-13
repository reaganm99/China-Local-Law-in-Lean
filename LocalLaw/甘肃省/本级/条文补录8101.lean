import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第三十一条（节选）　展览会、展销会、博览会、交易会等展会主办者应当与参展者签订专利保护的相关合同，
与字限定与同案行为核对
-/
def check_a8fc664d59d5_31 : Rule :=
  ⟨"展览会、展销会、博览会、交易会等展会主办者", false, .withParty, "参展者", "签订", "专利保护的相关合同"⟩
theorem rule_a8fc664d59d5_31 (e : Evidence) :
    review check_a8fc664d59d5_31 e = .matched ↔ confirmed check_a8fc664d59d5_31 e :=
  matched_iff check_a8fc664d59d5_31 e
example : tests check_a8fc664d59d5_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十二条（节选）　主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府或者代表十人以上联名，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案。
向字限定与同案行为核对
-/
def check_12b985e4e692_22 : Rule :=
  ⟨"主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府或者代表十人以上联名，", true, .toward, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_12b985e4e692_22 (e : Evidence) :
    review check_12b985e4e692_22 e = .matched ↔ confirmed check_12b985e4e692_22 e :=
  matched_iff check_12b985e4e692_22 e
example : tests check_12b985e4e692_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第六条（节选）　地方性法规制定机关、起草单位应当为公众参与立法提供便利条件。
为字限定与同案行为核对
-/
def check_cd1a8c50214a_6 : Rule :=
  ⟨"地方性法规制定机关、起草单位", false, .forParty, "公众参与立法", "提供", "便利条件"⟩
theorem rule_cd1a8c50214a_6 (e : Evidence) :
    review check_cd1a8c50214a_6 e = .matched ↔ confirmed check_cd1a8c50214a_6 e :=
  matched_iff check_cd1a8c50214a_6 e
example : tests check_cd1a8c50214a_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十一条（节选）　犬猫等动物的饲养者应当对其饲养的动物实施免疫接种、驱虫、排泄物处置等疫病预防措施。
对字限定与同案行为核对
-/
def check_d2738782f38e_21 : Rule :=
  ⟨"犬猫等动物的饲养者", false, .regarding, "其饲养的动物", "实施", "免疫接种、驱虫、排泄物处置等疫病预防措施"⟩
theorem rule_d2738782f38e_21 (e : Evidence) :
    review check_d2738782f38e_21 e = .matched ↔ confirmed check_d2738782f38e_21 e :=
  matched_iff check_d2738782f38e_21 e
example : tests check_d2738782f38e_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十二条（节选）　省人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_32091514bb1a_12 : Rule :=
  ⟨"省人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_32091514bb1a_12 (e : Evidence) :
    review check_32091514bb1a_12 e = .matched ↔ confirmed check_32091514bb1a_12 e :=
  matched_iff check_32091514bb1a_12 e
example : tests check_32091514bb1a_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四条（节选）　国家机关、社会、学校和家庭应当对未成年人进行理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育，
对字限定与同案行为核对
-/
def check_48f5db816f89_4 : Rule :=
  ⟨"国家机关、社会、学校和家庭", false, .regarding, "未成年人", "进行", "理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育"⟩
theorem rule_48f5db816f89_4 (e : Evidence) :
    review check_48f5db816f89_4 e = .matched ↔ confirmed check_48f5db816f89_4 e :=
  matched_iff check_48f5db816f89_4 e
example : tests check_48f5db816f89_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十条（节选）　省和市、州人民政府及有关部门应当对国家和省列贫困县中的民族自治州所属县和民族自治县给予重点扶持。
对字限定与同案行为核对
-/
def check_7db03e26753f_20 : Rule :=
  ⟨"省和市、州人民政府及有关部门", false, .regarding, "国家和省列贫困县中的民族自治州所属县和民族自治县", "给予", "重点扶持"⟩
theorem rule_7db03e26753f_20 (e : Evidence) :
    review check_7db03e26753f_20 e = .matched ↔ confirmed check_7db03e26753f_20 e :=
  matched_iff check_7db03e26753f_20 e
example : tests check_7db03e26753f_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第五十一条（节选）　依法获得取水权的单位和个人，通过采取调整产业结构、改进用水工艺等节约用水措施节约水资源的，在当地人民政府和水行政主管部门的统一管理下，可以对水资源的使用权进行有偿转让。
对字限定与同案行为核对
-/
def check_0c3c655e3f95_51 : Rule :=
  ⟨"依法获得取水权的单位和个人，通过采取调整产业结构、改进用水工艺等节约用水措施节约水资源的，在当地人民政府和水行政主管部门的统一管理下，", true, .regarding, "水资源的使用权", "进行", "有偿转让"⟩
theorem rule_0c3c655e3f95_51 (e : Evidence) :
    review check_0c3c655e3f95_51 e = .matched ↔ confirmed check_0c3c655e3f95_51 e :=
  matched_iff check_0c3c655e3f95_51 e
example : tests check_0c3c655e3f95_51 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十八条（节选）　在车站、码头、广场、街道、楼宇等公共场所和公共交通工具内进行电视播放的，应当向县级以上广播电视行政部门备案，
向字限定与同案行为核对
-/
def check_f2d1f22e0c42_28 : Rule :=
  ⟨"在车站、码头、广场、街道、楼宇等公共场所和公共交通工具内进行电视播放的，", false, .toward, "县级以上广播电视行政部门", "备案", ""⟩
theorem rule_f2d1f22e0c42_28 (e : Evidence) :
    review check_f2d1f22e0c42_28 e = .matched ↔ confirmed check_f2d1f22e0c42_28 e :=
  matched_iff check_f2d1f22e0c42_28 e
example : tests check_f2d1f22e0c42_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十四条（节选）　申请废旧农膜回收利用财政补贴的企业，应当与县级农业生态与资源保护机构签订包片回收责任书。
与字限定与同案行为核对
-/
def check_ca489e241d4b_14 : Rule :=
  ⟨"申请废旧农膜回收利用财政补贴的企业，", false, .withParty, "县级农业生态与资源保护机构", "签订", "包片回收责任书"⟩
theorem rule_ca489e241d4b_14 (e : Evidence) :
    review check_ca489e241d4b_14 e = .matched ↔ confirmed check_ca489e241d4b_14 e :=
  matched_iff check_ca489e241d4b_14 e
example : tests check_ca489e241d4b_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第七条（节选）　从事建筑活动的企业应当向建设行政主管部门提出资质申请，
向字限定与同案行为核对
-/
def check_29f5b95a65f5_7 : Rule :=
  ⟨"从事建筑活动的企业", false, .toward, "建设行政主管部门", "提出", "资质申请"⟩
theorem rule_29f5b95a65f5_7 (e : Evidence) :
    review check_29f5b95a65f5_7 e = .matched ↔ confirmed check_29f5b95a65f5_7 e :=
  matched_iff check_29f5b95a65f5_7 e
example : tests check_29f5b95a65f5_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三十一条（节选）　建筑工程质量安全监管机构应当对建筑工程施工过程加强监督检查，
对字限定与同案行为核对
-/
def check_29f5b95a65f5_31 : Rule :=
  ⟨"建筑工程质量安全监管机构", false, .regarding, "建筑工程施工过程", "加强", "监督检查"⟩
theorem rule_29f5b95a65f5_31 (e : Evidence) :
    review check_29f5b95a65f5_31 e = .matched ↔ confirmed check_29f5b95a65f5_31 e :=
  matched_iff check_29f5b95a65f5_31 e
example : tests check_29f5b95a65f5_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十四条（节选）　承担精神文明建设工作的部门在开展精神文明建设先进典型选树宣传活动中，应当将文明行为表现情况作为推荐条件，
将字限定与同案行为核对
-/
def check_7b990d1ddba2_34 : Rule :=
  ⟨"承担精神文明建设工作的部门在开展精神文明建设先进典型选树宣传活动中，", false, .object, "文明行为表现情况", "作为", "推荐条件"⟩
theorem rule_7b990d1ddba2_34 (e : Evidence) :
    review check_7b990d1ddba2_34 e = .matched ↔ confirmed check_7b990d1ddba2_34 e :=
  matched_iff check_7b990d1ddba2_34 e
example : tests check_7b990d1ddba2_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第四十一条（节选）　商务、文化和旅游、卫生健康主管部门应当将文明服务纳入行业服务标准，
将字限定与同案行为核对
-/
def check_7b990d1ddba2_41 : Rule :=
  ⟨"商务、文化和旅游、卫生健康主管部门", false, .object, "文明服务", "纳入", "行业服务标准"⟩
theorem rule_7b990d1ddba2_41 (e : Evidence) :
    review check_7b990d1ddba2_41 e = .matched ↔ confirmed check_7b990d1ddba2_41 e :=
  matched_iff check_7b990d1ddba2_41 e
example : tests check_7b990d1ddba2_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十条（节选）　工程造林组织者或者实施主体应当与林木种苗生产者签订合同，
与字限定与同案行为核对
-/
def check_72699bfb0296_20 : Rule :=
  ⟨"工程造林组织者或者实施主体", false, .withParty, "林木种苗生产者", "签订", "合同"⟩
theorem rule_72699bfb0296_20 (e : Evidence) :
    review check_72699bfb0296_20 e = .matched ↔ confirmed check_72699bfb0296_20 e :=
  matched_iff check_72699bfb0296_20 e
example : tests check_72699bfb0296_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十七条（节选）　任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源的，应当向省林业主管部门提出申请并提交国家共享惠益的方案，
向字限定与同案行为核对
-/
def check_72699bfb0296_27 : Rule :=
  ⟨"任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源的，", false, .toward, "省林业主管部门", "提出", "申请并提交国家共享惠益的方案"⟩
theorem rule_72699bfb0296_27 (e : Evidence) :
    review check_72699bfb0296_27 e = .matched ↔ confirmed check_72699bfb0296_27 e :=
  matched_iff check_72699bfb0296_27 e
example : tests check_72699bfb0296_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十二条（节选）　在气象灾害易发区进行重大基础设施建设、公共工程建设，在可行性研究阶段应当对气象灾害风险进行评估。
对字限定与同案行为核对
-/
def check_fbe069d32dbf_22 : Rule :=
  ⟨"在气象灾害易发区进行重大基础设施建设、公共工程建设，在可行性研究阶段", false, .regarding, "气象灾害风险", "进行", "评估"⟩
theorem rule_fbe069d32dbf_22 (e : Evidence) :
    review check_fbe069d32dbf_22 e = .matched ↔ confirmed check_fbe069d32dbf_22 e :=
  matched_iff check_fbe069d32dbf_22 e
example : tests check_fbe069d32dbf_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第九条（节选）　县级以上人民政府水行政主管部门，应当对水利骨干工程组建专业管理机构进行管理。
对字限定与同案行为核对
-/
def check_a3309b8c371f_9 : Rule :=
  ⟨"县级以上人民政府水行政主管部门，", false, .regarding, "水利骨干工程组建专业管理机构", "进行", "管理"⟩
theorem rule_a3309b8c371f_9 (e : Evidence) :
    review check_a3309b8c371f_9 e = .matched ↔ confirmed check_a3309b8c371f_9 e :=
  matched_iff check_a3309b8c371f_9 e
example : tests check_a3309b8c371f_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十四条（节选）　瓶装燃气经营者在向燃气用户配送瓶装燃气时，应当对燃气燃烧器具、连接软管的状况进行检查，
对字限定与同案行为核对
-/
def check_35cd305b4b5f_34 : Rule :=
  ⟨"瓶装燃气经营者在向燃气用户配送瓶装燃气时，", false, .regarding, "燃气燃烧器具、连接软管的状况", "进行", "检查"⟩
theorem rule_35cd305b4b5f_34 (e : Evidence) :
    review check_35cd305b4b5f_34 e = .matched ↔ confirmed check_35cd305b4b5f_34 e :=
  matched_iff check_35cd305b4b5f_34 e
example : tests check_35cd305b4b5f_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第四十三条（节选）　供电、供水、供气、通讯、电信、有线电视等服务行业，应当为老年人提供优先、便利服务。
为字限定与同案行为核对
-/
def check_7f384622ee36_43 : Rule :=
  ⟨"供电、供水、供气、通讯、电信、有线电视等服务行业，", false, .forParty, "老年人", "提供", "优先、便利服务"⟩
theorem rule_7f384622ee36_43 (e : Evidence) :
    review check_7f384622ee36_43 e = .matched ↔ confirmed check_7f384622ee36_43 e :=
  matched_iff check_7f384622ee36_43 e
example : tests check_7f384622ee36_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第六条（节选）　自然保护区主管部门应当在自然保护区内设立管理机构，
在字限定与同案行为核对
-/
def check_a20a495ffee9_6 : Rule :=
  ⟨"自然保护区主管部门", false, .setting, "自然保护区内", "设立", "管理机构"⟩
theorem rule_a20a495ffee9_6 (e : Evidence) :
    review check_a20a495ffee9_6 e = .matched ↔ confirmed check_a20a495ffee9_6 e :=
  matched_iff check_a20a495ffee9_6 e
example : tests check_a20a495ffee9_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十五条（节选）　县级以上人民政府应当在本级财政预算中安排节约能源专项资金，
在字限定与同案行为核对
-/
def check_458f84237c09_25 : Rule :=
  ⟨"县级以上人民政府", false, .setting, "本级财政预算中", "安排", "节约能源专项资金"⟩
theorem rule_458f84237c09_25 (e : Evidence) :
    review check_458f84237c09_25 e = .matched ↔ confirmed check_458f84237c09_25 e :=
  matched_iff check_458f84237c09_25 e
example : tests check_458f84237c09_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第二十四条（节选）　邮政企业、快递企业应当对其从业人员加强法律法规、职业道德、操作规范、安全生产、交通安全、绿色环保和包装技能等方面的教育和培训，
对字限定与同案行为核对
-/
def check_8bdce6e75612_24 : Rule :=
  ⟨"邮政企业、快递企业", false, .regarding, "其从业人员", "加强", "法律法规、职业道德、操作规范、安全生产、交通安全、绿色环保和包装技能等方面的教育和培训"⟩
theorem rule_8bdce6e75612_24 (e : Evidence) :
    review check_8bdce6e75612_24 e = .matched ↔ confirmed check_8bdce6e75612_24 e :=
  matched_iff check_8bdce6e75612_24 e
example : tests check_8bdce6e75612_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十四条（节选）　有条件的地方可以将长城保护员纳入当地社会公益性岗位管理。
将字限定与同案行为核对
-/
def check_3652e865cf0c_14 : Rule :=
  ⟨"有条件的地方", true, .object, "长城保护员", "纳入", "当地社会公益性岗位管理"⟩
theorem rule_3652e865cf0c_14 (e : Evidence) :
    review check_3652e865cf0c_14 e = .matched ↔ confirmed check_3652e865cf0c_14 e :=
  matched_iff check_3652e865cf0c_14 e
example : tests check_3652e865cf0c_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十四条（节选）　县级以上人民政府应当将陇剧保护传承纳入本地基本公共文化服务标准和公共文化服务目录，
将字限定与同案行为核对
-/
def check_41afca0ff24d_14 : Rule :=
  ⟨"县级以上人民政府", false, .object, "陇剧保护传承", "纳入", "本地基本公共文化服务标准和公共文化服务目录"⟩
theorem rule_41afca0ff24d_14 (e : Evidence) :
    review check_41afca0ff24d_14 e = .matched ↔ confirmed check_41afca0ff24d_14 e :=
  matched_iff check_41afca0ff24d_14 e
example : tests check_41afca0ff24d_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十五条（节选）　必要时，可以对审计查出问题整改情况报告作出决议。
对字限定与同案行为核对
-/
def check_82d8b8c1f167_55 : Rule :=
  ⟨"必要时，", true, .regarding, "审计查出问题整改情况报告", "作出", "决议"⟩
theorem rule_82d8b8c1f167_55 (e : Evidence) :
    review check_82d8b8c1f167_55 e = .matched ↔ confirmed check_82d8b8c1f167_55 e :=
  matched_iff check_82d8b8c1f167_55 e
example : tests check_82d8b8c1f167_55 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十三条（节选）　食品小作坊、小经营店和小摊点应当在生产经营场所显著位置公示登记证（卡）、食品添加剂使用情况、食品安全承诺、从业人员健康证明等相关信息。
在字限定与同案行为核对
-/
def check_7331dedaea1a_13 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点", false, .setting, "生产经营场所显著位置", "公示", "登记证（卡）、食品添加剂使用情况、食品安全承诺、从业人员健康证明等相关信息"⟩
theorem rule_7331dedaea1a_13 (e : Evidence) :
    review check_7331dedaea1a_13 e = .matched ↔ confirmed check_7331dedaea1a_13 e :=
  matched_iff check_7331dedaea1a_13 e
example : tests check_7331dedaea1a_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十五条（节选）　食品小作坊、小经营店和小摊点应当将厉行节约纳入生产、加工、服务全过程。
将字限定与同案行为核对
-/
def check_7331dedaea1a_15 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点", false, .object, "厉行节约", "纳入", "生产、加工、服务全过程"⟩
theorem rule_7331dedaea1a_15 (e : Evidence) :
    review check_7331dedaea1a_15 e = .matched ↔ confirmed check_7331dedaea1a_15 e :=
  matched_iff check_7331dedaea1a_15 e
example : tests check_7331dedaea1a_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
