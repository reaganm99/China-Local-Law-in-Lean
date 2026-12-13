import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第三条（节选）　国家和社会应当为代表执行代表职务提供保障。
为字限定与同案行为核对
-/
def check_271db2382d6f_3 : Rule :=
  ⟨"国家和社会", false, .forParty, "代表执行代表职务", "提供", "保障"⟩
theorem rule_271db2382d6f_3 (e : Evidence) :
    review check_271db2382d6f_3 e = .matched ↔ confirmed check_271db2382d6f_3 e :=
  matched_iff check_271db2382d6f_3 e
example : tests check_271db2382d6f_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十六条（节选）　市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
向字限定与同案行为核对
-/
def check_c55ad1cb84af_26 : Rule :=
  ⟨"市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府", true, .toward, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_c55ad1cb84af_26 (e : Evidence) :
    review check_c55ad1cb84af_26 e = .matched ↔ confirmed check_c55ad1cb84af_26 e :=
  matched_iff check_c55ad1cb84af_26 e
example : tests check_c55ad1cb84af_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十二条（节选）　旗、县、区及开发区绿化委员会办公室应当对完成情况进行检查验收，
对字限定与同案行为核对
-/
def check_8b889ea7ac66_12 : Rule :=
  ⟨"旗、县、区及开发区绿化委员会办公室", false, .regarding, "完成情况", "进行", "检查验收"⟩
theorem rule_8b889ea7ac66_12 (e : Evidence) :
    review check_8b889ea7ac66_12 e = .matched ↔ confirmed check_8b889ea7ac66_12 e :=
  matched_iff check_8b889ea7ac66_12 e
example : tests check_8b889ea7ac66_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十三条（节选）　规划和新建村镇、开发区，应当与公路保持规定的距离，
与字限定与同案行为核对
-/
def check_36fb88c595ba_23 : Rule :=
  ⟨"规划和新建村镇、开发区，", false, .withParty, "公路", "保持", "规定的距离"⟩
theorem rule_36fb88c595ba_23 (e : Evidence) :
    review check_36fb88c595ba_23 e = .matched ↔ confirmed check_36fb88c595ba_23 e :=
  matched_iff check_36fb88c595ba_23 e
example : tests check_36fb88c595ba_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十九条（节选）　市、旗县区人民政府应当对展陈规模较大、地方特色较强、藏品价值较高的非国有博物馆加大财政、税收、金融、用地等方面的扶持力度，
对字限定与同案行为核对
-/
def check_088866b86a31_29 : Rule :=
  ⟨"市、旗县区人民政府", false, .regarding, "展陈规模较大、地方特色较强、藏品价值较高的非国有博物馆", "加大", "财政、税收、金融、用地等方面的扶持力度"⟩
theorem rule_088866b86a31_29 (e : Evidence) :
    review check_088866b86a31_29 e = .matched ↔ confirmed check_088866b86a31_29 e :=
  matched_iff check_088866b86a31_29 e
example : tests check_088866b86a31_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十二条（节选）　市、旗县区人民政府文物主管部门、人力资源和社会保障等相关部门应当对博物馆专业技术人员评定专业技术职称给予支持。
对字限定与同案行为核对
-/
def check_088866b86a31_32 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门、人力资源和社会保障等相关部门", false, .regarding, "博物馆专业技术人员评定专业技术职称", "给予", "支持"⟩
theorem rule_088866b86a31_32 (e : Evidence) :
    review check_088866b86a31_32 e = .matched ↔ confirmed check_088866b86a31_32 e :=
  matched_iff check_088866b86a31_32 e
example : tests check_088866b86a31_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十三条（节选）　市、旗县区人民政府文物主管部门应当对博物馆科研人员、展陈人员、专业技术人员、讲解人员进行专业培训，
对字限定与同案行为核对
-/
def check_088866b86a31_33 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门", false, .regarding, "博物馆科研人员、展陈人员、专业技术人员、讲解人员", "进行", "专业培训"⟩
theorem rule_088866b86a31_33 (e : Evidence) :
    review check_088866b86a31_33 e = .matched ↔ confirmed check_088866b86a31_33 e :=
  matched_iff check_088866b86a31_33 e
example : tests check_088866b86a31_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十八条（节选）　建设单位或者个人在建设工程竣工后六个月内，应当向城建档案管理机构报送齐全、准确的建设工程竣工资料。
向字限定与同案行为核对
-/
def check_24cb41f81f3e_48 : Rule :=
  ⟨"建设单位或者个人在建设工程竣工后六个月内，", false, .toward, "城建档案管理机构", "报送", "齐全、准确的建设工程竣工资料"⟩
theorem rule_24cb41f81f3e_48 (e : Evidence) :
    review check_24cb41f81f3e_48 e = .matched ↔ confirmed check_24cb41f81f3e_48 e :=
  matched_iff check_24cb41f81f3e_48 e
example : tests check_24cb41f81f3e_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十六条（节选）　热源单位、建设单位和供热单位应当对其管理的供热设施进行定期检查、维护和更新改造，
对字限定与同案行为核对
-/
def check_56ef24c27cfe_16 : Rule :=
  ⟨"热源单位、建设单位和供热单位", false, .regarding, "其管理的供热设施", "进行", "定期检查、维护和更新改造"⟩
theorem rule_56ef24c27cfe_16 (e : Evidence) :
    review check_56ef24c27cfe_16 e = .matched ↔ confirmed check_56ef24c27cfe_16 e :=
  matched_iff check_56ef24c27cfe_16 e
example : tests check_56ef24c27cfe_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十条（节选）　城市建设的各种管线及其他设施应当与城市绿地保持国家规范标准规定的安全距离。
与字限定与同案行为核对
-/
def check_e4c762e9c138_20 : Rule :=
  ⟨"城市建设的各种管线及其他设施", false, .withParty, "城市绿地", "保持", "国家规范标准规定的安全距离"⟩
theorem rule_e4c762e9c138_20 (e : Evidence) :
    review check_e4c762e9c138_20 e = .matched ↔ confirmed check_e4c762e9c138_20 e :=
  matched_iff check_e4c762e9c138_20 e
example : tests check_e4c762e9c138_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第六条（节选）　市、旗县区人民政府及其有关部门应当通过报刊、广播、电视、网络等大众媒体开展水土保持宣传教育，
通过字限定与同案行为核对
-/
def check_15edd20c3e19_6 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", false, .channel, "报刊、广播、电视、网络等大众媒体", "开展", "水土保持宣传教育"⟩
theorem rule_15edd20c3e19_6 (e : Evidence) :
    review check_15edd20c3e19_6 e = .matched ↔ confirmed check_15edd20c3e19_6 e :=
  matched_iff check_15edd20c3e19_6 e
example : tests check_15edd20c3e19_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十三条（节选）　开展规划水资源论证、水资源论证区域评估和建设项目水资源论证，应当对非常规水配置利用的合规性及其利用规模、方式、对象等的合理性进行论证，
对字限定与同案行为核对
-/
def check_254c8a2a0995_43 : Rule :=
  ⟨"开展规划水资源论证、水资源论证区域评估和建设项目水资源论证，", false, .regarding, "非常规水配置利用的合规性及其利用规模、方式、对象等的合理性", "进行", "论证"⟩
theorem rule_254c8a2a0995_43 (e : Evidence) :
    review check_254c8a2a0995_43 e = .matched ↔ confirmed check_254c8a2a0995_43 e :=
  matched_iff check_254c8a2a0995_43 e
example : tests check_254c8a2a0995_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第二十条（节选）　市、旗县区人民政府应当将市政公用海绵城市建设项目运营和维护管理费用纳入本级财政年度预算。
将字限定与同案行为核对
-/
def check_ca3361116b48_20 : Rule :=
  ⟨"市、旗县区人民政府", false, .object, "市政公用海绵城市建设项目运营和维护管理费用", "纳入", "本级财政年度预算"⟩
theorem rule_ca3361116b48_20 (e : Evidence) :
    review check_ca3361116b48_20 e = .matched ↔ confirmed check_ca3361116b48_20 e :=
  matched_iff check_ca3361116b48_20 e
example : tests check_ca3361116b48_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第二十五条（节选）　市、旗县区人民政府应当对现行建设工程行政审批事项、流程、条件、内容进行整合，
对字限定与同案行为核对
-/
def check_ca3361116b48_25 : Rule :=
  ⟨"市、旗县区人民政府", false, .regarding, "现行建设工程行政审批事项、流程、条件、内容", "进行", "整合"⟩
theorem rule_ca3361116b48_25 (e : Evidence) :
    review check_ca3361116b48_25 e = .matched ↔ confirmed check_ca3361116b48_25 e :=
  matched_iff check_ca3361116b48_25 e
example : tests check_ca3361116b48_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
