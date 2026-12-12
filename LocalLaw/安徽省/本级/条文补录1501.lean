import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十五条（节选）　支持行业领军企业牵头组建体系化、任务型的创新联合体。
支持事项
-/
def check_9698b9dfea35_35 : Rule := ⟨.support, "", none, "行业领军企业牵头组建体系化、任务型的创新联合体"⟩
theorem rule_9698b9dfea35_35 (e : Evidence) (c : Claim) :
    review check_9698b9dfea35_35 e c = .matchesText ↔ applies check_9698b9dfea35_35 e c :=
  matches_iff check_9698b9dfea35_35 e c
example : tests check_9698b9dfea35_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十一条（节选）　鼓励工业、仓储、研发等产业用地多用途混合利用。
鼓励事项
-/
def check_9698b9dfea35_51 : Rule := ⟨.encourage, "", none, "工业、仓储、研发等产业用地多用途混合利用"⟩
theorem rule_9698b9dfea35_51 (e : Evidence) (c : Claim) :
    review check_9698b9dfea35_51 e c = .matchesText ↔ applies check_9698b9dfea35_51 e c :=
  matches_iff check_9698b9dfea35_51 e c
example : tests check_9698b9dfea35_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十四条（节选）　支持长江、淮河中上游地区集装箱在自贸试验区内中转集拼业务发展。
支持事项
-/
def check_9698b9dfea35_54 : Rule := ⟨.support, "", none, "长江、淮河中上游地区集装箱在自贸试验区内中转集拼业务发展"⟩
theorem rule_9698b9dfea35_54 (e : Evidence) (c : Claim) :
    review check_9698b9dfea35_54 e c = .matchesText ↔ applies check_9698b9dfea35_54 e c :=
  matches_iff check_9698b9dfea35_54 e c
example : tests check_9698b9dfea35_54 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第十二条（节选）　支持科技人员申请国家自然科学基金项目。
支持事项
-/
def check_409956503a72_12 : Rule := ⟨.support, "", none, "科技人员申请国家自然科学基金项目"⟩
theorem rule_409956503a72_12 (e : Evidence) (c : Claim) :
    review check_409956503a72_12 e c = .matchesText ↔ applies check_409956503a72_12 e c :=
  matches_iff check_409956503a72_12 e c
example : tests check_409956503a72_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第三十三条（节选）　鼓励探索实施科技项目经费使用包干制。
鼓励事项
-/
def check_409956503a72_33 : Rule := ⟨.encourage, "", none, "探索实施科技项目经费使用包干制"⟩
theorem rule_409956503a72_33 (e : Evidence) (c : Claim) :
    review check_409956503a72_33 e c = .matchesText ↔ applies check_409956503a72_33 e c :=
  matches_iff check_409956503a72_33 e c
example : tests check_409956503a72_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十五条（节选）　鼓励专利权人依法实施其专利。
鼓励事项
-/
def check_f5980266d9bc_15 : Rule := ⟨.encourage, "", none, "专利权人依法实施其专利"⟩
theorem rule_f5980266d9bc_15 (e : Evidence) (c : Claim) :
    review check_f5980266d9bc_15 e c = .matchesText ↔ applies check_f5980266d9bc_15 e c :=
  matches_iff check_f5980266d9bc_15 e c
example : tests check_f5980266d9bc_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十七条（节选）　鼓励拥有相关专利的单位和个人通过相互许可使用、互惠使用等形式开展专利合作。
鼓励事项
-/
def check_f5980266d9bc_17 : Rule := ⟨.encourage, "", none, "拥有相关专利的单位和个人通过相互许可使用、互惠使用等形式开展专利合作"⟩
theorem rule_f5980266d9bc_17 (e : Evidence) (c : Claim) :
    review check_f5980266d9bc_17 e c = .matchesText ↔ applies check_f5980266d9bc_17 e c :=
  matches_iff check_f5980266d9bc_17 e c
example : tests check_f5980266d9bc_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十九条（节选）　鼓励金融机构提供相应服务。
鼓励事项
-/
def check_f5980266d9bc_19 : Rule := ⟨.encourage, "", none, "金融机构提供相应服务"⟩
theorem rule_f5980266d9bc_19 (e : Evidence) (c : Claim) :
    review check_f5980266d9bc_19 e c = .matchesText ↔ applies check_f5980266d9bc_19 e c :=
  matches_iff check_f5980266d9bc_19 e c
example : tests check_f5980266d9bc_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第十三条（节选）　支持有资质的中医药专业技术人员开办中医诊所、门诊部。
支持事项
-/
def check_bf5cddcf6d71_13 : Rule := ⟨.support, "", none, "有资质的中医药专业技术人员开办中医诊所、门诊部"⟩
theorem rule_bf5cddcf6d71_13 (e : Evidence) (c : Claim) :
    review check_bf5cddcf6d71_13 e c = .matchesText ↔ applies check_bf5cddcf6d71_13 e c :=
  matches_iff check_bf5cddcf6d71_13 e c
example : tests check_bf5cddcf6d71_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第十七条（节选）　鼓励退休中医医师到基层提供中医药服务。
鼓励事项
-/
def check_bf5cddcf6d71_17 : Rule := ⟨.encourage, "", none, "退休中医医师到基层提供中医药服务"⟩
theorem rule_bf5cddcf6d71_17 (e : Evidence) (c : Claim) :
    review check_bf5cddcf6d71_17 e c = .matchesText ↔ applies check_bf5cddcf6d71_17 e c :=
  matches_iff check_bf5cddcf6d71_17 e c
example : tests check_bf5cddcf6d71_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第二十三条（节选）　鼓励社会力量举办中医药特色突出的康复医院、老年病医院、护理院等医疗机构。
鼓励事项
-/
def check_bf5cddcf6d71_23 : Rule := ⟨.encourage, "", none, "社会力量举办中医药特色突出的康复医院、老年病医院、护理院等医疗机构"⟩
theorem rule_bf5cddcf6d71_23 (e : Evidence) (c : Claim) :
    review check_bf5cddcf6d71_23 e c = .matchesText ↔ applies check_bf5cddcf6d71_23 e c :=
  matches_iff check_bf5cddcf6d71_23 e c
example : tests check_bf5cddcf6d71_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第二十六条（节选）　鼓励有条件的医疗机构和中医医师运用互联网等技术开展中医远程医疗、移动医疗、智慧医疗服务。
鼓励事项
-/
def check_bf5cddcf6d71_26 : Rule := ⟨.encourage, "", some "有条件的", "医疗机构和中医医师运用互联网等技术开展中医远程医疗、移动医疗、智慧医疗服务"⟩
theorem rule_bf5cddcf6d71_26 (e : Evidence) (c : Claim) :
    review check_bf5cddcf6d71_26 e c = .matchesText ↔ applies check_bf5cddcf6d71_26 e c :=
  matches_iff check_bf5cddcf6d71_26 e c
example : tests check_bf5cddcf6d71_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第九条（节选）　支持人力资源服务机构参选服务业重点企业名录和高新技术企业名录。
支持事项
-/
def check_9979e6132a52_9 : Rule := ⟨.support, "", none, "人力资源服务机构参选服务业重点企业名录和高新技术企业名录"⟩
theorem rule_9979e6132a52_9 (e : Evidence) (c : Claim) :
    review check_9979e6132a52_9 e c = .matchesText ↔ applies check_9979e6132a52_9 e c :=
  matches_iff check_9979e6132a52_9 e c
example : tests check_9979e6132a52_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十二条（节选）　鼓励、支持高级人才寻访、人力资源测评、人力资源管理咨询等新业态发展。
鼓励与支持事项
-/
def check_9979e6132a52_12 : Rule := ⟨.both, "", none, "高级人才寻访、人力资源测评、人力资源管理咨询等新业态发展"⟩
theorem rule_9979e6132a52_12 (e : Evidence) (c : Claim) :
    review check_9979e6132a52_12 e c = .matchesText ↔ applies check_9979e6132a52_12 e c :=
  matches_iff check_9979e6132a52_12 e c
example : tests check_9979e6132a52_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十九条（节选）　鼓励、支持人力资源服务机构引进国际先进人力资源服务理念、标准、技术和管理模式。
鼓励与支持事项
-/
def check_9979e6132a52_19 : Rule := ⟨.both, "", none, "人力资源服务机构引进国际先进人力资源服务理念、标准、技术和管理模式"⟩
theorem rule_9979e6132a52_19 (e : Evidence) (c : Claim) :
    review check_9979e6132a52_19 e c = .matchesText ↔ applies check_9979e6132a52_19 e c :=
  matches_iff check_9979e6132a52_19 e c
example : tests check_9979e6132a52_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第六条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准；
鼓励事项
-/
def check_df579f29d354_6 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求的团体标准、企业标准"⟩
theorem rule_df579f29d354_6 (e : Evidence) (c : Claim) :
    review check_df579f29d354_6 e c = .matchesText ↔ applies check_df579f29d354_6 e c :=
  matches_iff check_df579f29d354_6 e c
example : tests check_df579f29d354_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第八条（节选）　鼓励和支持广播、电视、报刊、网络等新闻媒体对行政机关的管理服务行为和损害营商环境的行为进行舆论监督。
鼓励与支持事项
-/
def check_7582db11e014_8 : Rule := ⟨.both, "", none, "广播、电视、报刊、网络等新闻媒体对行政机关的管理服务行为和损害营商环境的行为进行舆论监督"⟩
theorem rule_7582db11e014_8 (e : Evidence) (c : Claim) :
    review check_7582db11e014_8 e c = .matchesText ↔ applies check_7582db11e014_8 e c :=
  matches_iff check_7582db11e014_8 e c
example : tests check_7582db11e014_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十三条（节选）　支持创设与本省重点发展的战略性新兴产业相关的供应链、产业链、创新链企业组织和国际组织。
支持事项
-/
def check_7582db11e014_13 : Rule := ⟨.support, "", none, "创设与本省重点发展的战略性新兴产业相关的供应链、产业链、创新链企业组织和国际组织"⟩
theorem rule_7582db11e014_13 (e : Evidence) (c : Claim) :
    review check_7582db11e014_13 e c = .matchesText ↔ applies check_7582db11e014_13 e c :=
  matches_iff check_7582db11e014_13 e c
example : tests check_7582db11e014_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第三十九条（节选）　鼓励设立大别山革命老区区域子基金。
鼓励事项
-/
def check_29a923e2d56e_39 : Rule := ⟨.encourage, "", none, "设立大别山革命老区区域子基金"⟩
theorem rule_29a923e2d56e_39 (e : Evidence) (c : Claim) :
    review check_29a923e2d56e_39 e c = .matchesText ↔ applies check_29a923e2d56e_39 e c :=
  matches_iff check_29a923e2d56e_39 e c
example : tests check_29a923e2d56e_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第十七条（节选）　鼓励和支持政府、企业、高等院校、研发机构、用户合作创建具有独立法人资格、运行机制灵活、功能定位清晰、实行企业化管理的新型研发机构。
鼓励与支持事项
-/
def check_7e7f5cd456b2_17 : Rule := ⟨.both, "", none, "政府、企业、高等院校、研发机构、用户合作创建具有独立法人资格、运行机制灵活、功能定位清晰、实行企业化管理的新型研发机构"⟩
theorem rule_7e7f5cd456b2_17 (e : Evidence) (c : Claim) :
    review check_7e7f5cd456b2_17 e c = .matchesText ↔ applies check_7e7f5cd456b2_17 e c :=
  matches_iff check_7e7f5cd456b2_17 e c
example : tests check_7e7f5cd456b2_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十条（节选）　鼓励金融机构创新开发适合茶产业发展需求的金融产品和服务。
鼓励事项
-/
def check_0bfba7b0e29b_30 : Rule := ⟨.encourage, "", none, "金融机构创新开发适合茶产业发展需求的金融产品和服务"⟩
theorem rule_0bfba7b0e29b_30 (e : Evidence) (c : Claim) :
    review check_0bfba7b0e29b_30 e c = .matchesText ↔ applies check_0bfba7b0e29b_30 e c :=
  matches_iff check_0bfba7b0e29b_30 e c
example : tests check_0bfba7b0e29b_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第三十条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施。
鼓励与支持事项
-/
def check_295adec6670b_30 : Rule := ⟨.both, "", none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施"⟩
theorem rule_295adec6670b_30 (e : Evidence) (c : Claim) :
    review check_295adec6670b_30 e c = .matchesText ↔ applies check_295adec6670b_30 e c :=
  matches_iff check_295adec6670b_30 e c
example : tests check_295adec6670b_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第九条（节选）　鼓励律师依法对地方立法、政府决策以及政府管理经济、社会事务提出意见和建议。
鼓励事项
-/
def check_24e6fb19d3e7_9 : Rule := ⟨.encourage, "", none, "律师依法对地方立法、政府决策以及政府管理经济、社会事务提出意见和建议"⟩
theorem rule_24e6fb19d3e7_9 (e : Evidence) (c : Claim) :
    review check_24e6fb19d3e7_9 e c = .matchesText ↔ applies check_24e6fb19d3e7_9 e c :=
  matches_iff check_24e6fb19d3e7_9 e c
example : tests check_24e6fb19d3e7_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十四条（节选）　支持符合条件的老旧小区加装电梯。
支持事项
-/
def check_11ce53b2c413_14 : Rule := ⟨.support, "", some "符合条件的", "老旧小区加装电梯"⟩
theorem rule_11ce53b2c413_14 (e : Evidence) (c : Claim) :
    review check_11ce53b2c413_14 e c = .matchesText ↔ applies check_11ce53b2c413_14 e c :=
  matches_iff check_11ce53b2c413_14 e c
example : tests check_11ce53b2c413_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十一条（节选）　支持物业服务企业、家政服务企业开展物业、家政和养老相结合的社区养老服务。
支持事项
-/
def check_11ce53b2c413_21 : Rule := ⟨.support, "", none, "物业服务企业、家政服务企业开展物业、家政和养老相结合的社区养老服务"⟩
theorem rule_11ce53b2c413_21 (e : Evidence) (c : Claim) :
    review check_11ce53b2c413_21 e c = .matchesText ↔ applies check_11ce53b2c413_21 e c :=
  matches_iff check_11ce53b2c413_21 e c
example : tests check_11ce53b2c413_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十四条（节选）　鼓励探索建立互助性养老服务时间储蓄、兑换等激励回馈机制。
鼓励事项
-/
def check_11ce53b2c413_24 : Rule := ⟨.encourage, "", none, "探索建立互助性养老服务时间储蓄、兑换等激励回馈机制"⟩
theorem rule_11ce53b2c413_24 (e : Evidence) (c : Claim) :
    review check_11ce53b2c413_24 e c = .matchesText ↔ applies check_11ce53b2c413_24 e c :=
  matches_iff check_11ce53b2c413_24 e c
example : tests check_11ce53b2c413_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第五十四条（节选）　鼓励保险公司开发面向养老服务机构的责任保险、财产保险等保险产品。
鼓励事项
-/
def check_11ce53b2c413_54 : Rule := ⟨.encourage, "", none, "保险公司开发面向养老服务机构的责任保险、财产保险等保险产品"⟩
theorem rule_11ce53b2c413_54 (e : Evidence) (c : Claim) :
    review check_11ce53b2c413_54 e c = .matchesText ↔ applies check_11ce53b2c413_54 e c :=
  matches_iff check_11ce53b2c413_54 e c
example : tests check_11ce53b2c413_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第五十六条（节选）　支持专业性的社会组织依法为有需要的高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人提供关爱服务。
支持事项
-/
def check_11ce53b2c413_56 : Rule := ⟨.support, "", none, "专业性的社会组织依法为有需要的高龄、空巢、独居、失能、残疾、计划生育特殊家庭等老年人提供关爱服务"⟩
theorem rule_11ce53b2c413_56 (e : Evidence) (c : Claim) :
    review check_11ce53b2c413_56 e c = .matchesText ↔ applies check_11ce53b2c413_56 e c :=
  matches_iff check_11ce53b2c413_56 e c
example : tests check_11ce53b2c413_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十四条（节选）　鼓励农业生产者使用易降解的农用薄膜。
鼓励事项
-/
def check_41386f0ad75b_14 : Rule := ⟨.encourage, "", none, "农业生产者使用易降解的农用薄膜"⟩
theorem rule_41386f0ad75b_14 (e : Evidence) (c : Claim) :
    review check_41386f0ad75b_14 e c = .matchesText ↔ applies check_41386f0ad75b_14 e c :=
  matches_iff check_41386f0ad75b_14 e c
example : tests check_41386f0ad75b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第七条（节选）　鼓励社会各界、国内外组织和个人通过捐赠等方式资助保护凌家滩遗址。
鼓励事项
-/
def check_a3468dc7078a_7 : Rule := ⟨.encourage, "", none, "社会各界、国内外组织和个人通过捐赠等方式资助保护凌家滩遗址"⟩
theorem rule_a3468dc7078a_7 (e : Evidence) (c : Claim) :
    review check_a3468dc7078a_7 e c = .matchesText ↔ applies check_a3468dc7078a_7 e c :=
  matches_iff check_a3468dc7078a_7 e c
example : tests check_a3468dc7078a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十二条（节选）　鼓励、支持社会力量依法开展劳动人事争议协商咨询、代理服务工作。
鼓励与支持事项
-/
def check_5546a2343297_12 : Rule := ⟨.both, "", none, "社会力量依法开展劳动人事争议协商咨询、代理服务工作"⟩
theorem rule_5546a2343297_12 (e : Evidence) (c : Claim) :
    review check_5546a2343297_12 e c = .matchesText ↔ applies check_5546a2343297_12 e c :=
  matches_iff check_5546a2343297_12 e c
example : tests check_5546a2343297_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十四条（节选）　鼓励利用煤矸石、粉煤灰、尾矿渣、作物秸秆、工业副产石膏、建筑垃圾、河（湖）淤（污）泥等原料生产新型墙体材料。
鼓励事项
-/
def check_f331111242ed_14 : Rule := ⟨.encourage, "", none, "利用煤矸石、粉煤灰、尾矿渣、作物秸秆、工业副产石膏、建筑垃圾、河（湖）淤（污）泥等原料生产新型墙体材料"⟩
theorem rule_f331111242ed_14 (e : Evidence) (c : Claim) :
    review check_f331111242ed_14 e c = .matchesText ↔ applies check_f331111242ed_14 e c :=
  matches_iff check_f331111242ed_14 e c
example : tests check_f331111242ed_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第四十七条（节选）　鼓励金融机构、地方金融组织在风险可控的前提下发展供应链金融。
鼓励事项
-/
def check_1397b993d278_47 : Rule := ⟨.encourage, "", none, "金融机构、地方金融组织在风险可控的前提下发展供应链金融"⟩
theorem rule_1397b993d278_47 (e : Evidence) (c : Claim) :
    review check_1397b993d278_47 e c = .matchesText ↔ applies check_1397b993d278_47 e c :=
  matches_iff check_1397b993d278_47 e c
example : tests check_1397b993d278_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第五条（节选）　鼓励和支持公道正派、群众认可的社会人士和其他社会力量依法参与化解纠纷。
鼓励与支持事项
-/
def check_45e59abc919f_5 : Rule := ⟨.both, "", none, "公道正派、群众认可的社会人士和其他社会力量依法参与化解纠纷"⟩
theorem rule_45e59abc919f_5 (e : Evidence) (c : Claim) :
    review check_45e59abc919f_5 e c = .matchesText ↔ applies check_45e59abc919f_5 e c :=
  matches_iff check_45e59abc919f_5 e c
example : tests check_45e59abc919f_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十二条（节选）　鼓励和支持人民调解员、法律专家和法律服务工作者等依托相应调解组织设立个人调解工作室。
鼓励与支持事项
-/
def check_45e59abc919f_22 : Rule := ⟨.both, "", none, "人民调解员、法律专家和法律服务工作者等依托相应调解组织设立个人调解工作室"⟩
theorem rule_45e59abc919f_22 (e : Evidence) (c : Claim) :
    review check_45e59abc919f_22 e c = .matchesText ↔ applies check_45e59abc919f_22 e c :=
  matches_iff check_45e59abc919f_22 e c
example : tests check_45e59abc919f_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第三十一条（节选）　鼓励和支持符合条件的大数据企业依法进入资本市场融资。
鼓励与支持事项
-/
def check_c9e07fee6bf6_31 : Rule := ⟨.both, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_c9e07fee6bf6_31 (e : Evidence) (c : Claim) :
    review check_c9e07fee6bf6_31 e c = .matchesText ↔ applies check_c9e07fee6bf6_31 e c :=
  matches_iff check_c9e07fee6bf6_31 e c
example : tests check_c9e07fee6bf6_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十三条（节选）　鼓励申办普惠性民办幼儿园。
鼓励事项
-/
def check_4a2203e96636_13 : Rule := ⟨.encourage, "", none, "申办普惠性民办幼儿园"⟩
theorem rule_4a2203e96636_13 (e : Evidence) (c : Claim) :
    review check_4a2203e96636_13 e c = .matchesText ↔ applies check_4a2203e96636_13 e c :=
  matches_iff check_4a2203e96636_13 e c
example : tests check_4a2203e96636_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十二条（节选）　鼓励幼儿园因地制宜自制玩具、教具。
鼓励事项
-/
def check_4a2203e96636_22 : Rule := ⟨.encourage, "", none, "幼儿园因地制宜自制玩具、教具"⟩
theorem rule_4a2203e96636_22 (e : Evidence) (c : Claim) :
    review check_4a2203e96636_22 e c = .matchesText ↔ applies check_4a2203e96636_22 e c :=
  matches_iff check_4a2203e96636_22 e c
example : tests check_4a2203e96636_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第七条（节选）　鼓励、支持企业事业单位和个人参与学校安全工作。
鼓励与支持事项
-/
def check_1e50f183f091_7 : Rule := ⟨.both, "", none, "企业事业单位和个人参与学校安全工作"⟩
theorem rule_1e50f183f091_7 (e : Evidence) (c : Claim) :
    review check_1e50f183f091_7 e c = .matchesText ↔ applies check_1e50f183f091_7 e c :=
  matches_iff check_1e50f183f091_7 e c
example : tests check_1e50f183f091_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十一条（节选）　鼓励开展工业综合体以及其他新业态、新产业、新领域安全风险研究。
鼓励事项
-/
def check_685a58746ce8_11 : Rule := ⟨.encourage, "", none, "开展工业综合体以及其他新业态、新产业、新领域安全风险研究"⟩
theorem rule_685a58746ce8_11 (e : Evidence) (c : Claim) :
    review check_685a58746ce8_11 e c = .matchesText ↔ applies check_685a58746ce8_11 e c :=
  matches_iff check_685a58746ce8_11 e c
example : tests check_685a58746ce8_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十条（节选）　鼓励使用灵活用工人员的生产经营单位为其提供购置场所责任保险等保障措施。
鼓励事项
-/
def check_685a58746ce8_20 : Rule := ⟨.encourage, "", none, "使用灵活用工人员的生产经营单位为其提供购置场所责任保险等保障措施"⟩
theorem rule_685a58746ce8_20 (e : Evidence) (c : Claim) :
    review check_685a58746ce8_20 e c = .matchesText ↔ applies check_685a58746ce8_20 e c :=
  matches_iff check_685a58746ce8_20 e c
example : tests check_685a58746ce8_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第十三条（节选）　鼓励工会每年组织开展全民健身活动。
鼓励事项
-/
def check_e178674ad6ff_13 : Rule := ⟨.encourage, "", none, "工会每年组织开展全民健身活动"⟩
theorem rule_e178674ad6ff_13 (e : Evidence) (c : Claim) :
    review check_e178674ad6ff_13 e c = .matchesText ↔ applies check_e178674ad6ff_13 e c :=
  matches_iff check_e178674ad6ff_13 e c
example : tests check_e178674ad6ff_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第二十九条（节选）　支持农民专业合作社开展农技推广、土地托管、代耕代种、统防统治、烘干收储、采集运输等农业生产性服务。
支持事项
-/
def check_df2309c455d7_29 : Rule := ⟨.support, "", none, "农民专业合作社开展农技推广、土地托管、代耕代种、统防统治、烘干收储、采集运输等农业生产性服务"⟩
theorem rule_df2309c455d7_29 (e : Evidence) (c : Claim) :
    review check_df2309c455d7_29 e c = .matchesText ↔ applies check_df2309c455d7_29 e c :=
  matches_iff check_df2309c455d7_29 e c
example : tests check_df2309c455d7_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十五条（节选）　鼓励、支持通过购买服务的方式开展心理健康咨询、家庭关系指导、家庭暴力预防知识教育等活动。
鼓励与支持事项
-/
def check_d3fa09ece13e_15 : Rule := ⟨.both, "", none, "通过购买服务的方式开展心理健康咨询、家庭关系指导、家庭暴力预防知识教育等活动"⟩
theorem rule_d3fa09ece13e_15 (e : Evidence) (c : Claim) :
    review check_d3fa09ece13e_15 e c = .matchesText ↔ applies check_d3fa09ece13e_15 e c :=
  matches_iff check_d3fa09ece13e_15 e c
example : tests check_d3fa09ece13e_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十八条（节选）　鼓励危险废物产生量大的工业园区、单位配套建设危险废物集中处置设施、场所。
鼓励事项
-/
def check_0f9032ecef29_48 : Rule := ⟨.encourage, "", none, "危险废物产生量大的工业园区、单位配套建设危险废物集中处置设施、场所"⟩
theorem rule_0f9032ecef29_48 (e : Evidence) (c : Claim) :
    review check_0f9032ecef29_48 e c = .matchesText ↔ applies check_0f9032ecef29_48 e c :=
  matches_iff check_0f9032ecef29_48 e c
example : tests check_0f9032ecef29_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十一条（节选）　鼓励使用有机环保的防尘网。
鼓励事项
-/
def check_f81f171ae96c_21 : Rule := ⟨.encourage, "", none, "使用有机环保的防尘网"⟩
theorem rule_f81f171ae96c_21 (e : Evidence) (c : Claim) :
    review check_f81f171ae96c_21 e c = .matchesText ↔ applies check_f81f171ae96c_21 e c :=
  matches_iff check_f81f171ae96c_21 e c
example : tests check_f81f171ae96c_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第四条（节选）　支持在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇联等妇女组织。
支持事项
-/
def check_a8e4bc7c704c_4 : Rule := ⟨.support, "", none, "在新经济组织、新社会组织、新就业群体等新领域按照规定建立妇联等妇女组织"⟩
theorem rule_a8e4bc7c704c_4 (e : Evidence) (c : Claim) :
    review check_a8e4bc7c704c_4 e c = .matchesText ↔ applies check_a8e4bc7c704c_4 e c :=
  matches_iff check_a8e4bc7c704c_4 e c
example : tests check_a8e4bc7c704c_4 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十一条（节选）　鼓励用人单位有计划地对女职工进行上岗、在岗、转岗的职业教育和技能培训。
鼓励事项
-/
def check_a8e4bc7c704c_21 : Rule := ⟨.encourage, "", none, "用人单位有计划地对女职工进行上岗、在岗、转岗的职业教育和技能培训"⟩
theorem rule_a8e4bc7c704c_21 (e : Evidence) (c : Claim) :
    review check_a8e4bc7c704c_21 e c = .matchesText ↔ applies check_a8e4bc7c704c_21 e c :=
  matches_iff check_a8e4bc7c704c_21 e c
example : tests check_a8e4bc7c704c_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十二条（节选）　支持有条件的地方和单位组织举办妇女体育运动会。
支持事项
-/
def check_a8e4bc7c704c_22 : Rule := ⟨.support, "", some "有条件的", "地方和单位组织举办妇女体育运动会"⟩
theorem rule_a8e4bc7c704c_22 (e : Evidence) (c : Claim) :
    review check_a8e4bc7c704c_22 e c = .matchesText ↔ applies check_a8e4bc7c704c_22 e c :=
  matches_iff check_a8e4bc7c704c_22 e c
example : tests check_a8e4bc7c704c_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十二条（节选）　鼓励高校毕业生到城乡基层、非公有制企业和中小企业就业。
鼓励事项
-/
def check_f70dffa541a2_22 : Rule := ⟨.encourage, "", none, "高校毕业生到城乡基层、非公有制企业和中小企业就业"⟩
theorem rule_f70dffa541a2_22 (e : Evidence) (c : Claim) :
    review check_f70dffa541a2_22 e c = .matchesText ↔ applies check_f70dffa541a2_22 e c :=
  matches_iff check_f70dffa541a2_22 e c
example : tests check_f70dffa541a2_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十六条（节选）　鼓励和支持各类职业院校、职业技能培训机构和用人单位依法开展就业前培训、在职培训、再就业培训和创业培训；
鼓励与支持事项
-/
def check_f70dffa541a2_36 : Rule := ⟨.both, "", none, "各类职业院校、职业技能培训机构和用人单位依法开展就业前培训、在职培训、再就业培训和创业培训"⟩
theorem rule_f70dffa541a2_36 (e : Evidence) (c : Claim) :
    review check_f70dffa541a2_36 e c = .matchesText ↔ applies check_f70dffa541a2_36 e c :=
  matches_iff check_f70dffa541a2_36 e c
example : tests check_f70dffa541a2_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十二条（节选）　鼓励用人单位优先录用见习的高校毕业生。
鼓励事项
-/
def check_f70dffa541a2_42 : Rule := ⟨.encourage, "", none, "用人单位优先录用见习的高校毕业生"⟩
theorem rule_f70dffa541a2_42 (e : Evidence) (c : Claim) :
    review check_f70dffa541a2_42 e c = .matchesText ↔ applies check_f70dffa541a2_42 e c :=
  matches_iff check_f70dffa541a2_42 e c
example : tests check_f70dffa541a2_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十三条（节选）　鼓励全社会共同参与慈善活动。
鼓励事项
-/
def check_60c3ae8f77e9_23 : Rule := ⟨.encourage, "", none, "全社会共同参与慈善活动"⟩
theorem rule_60c3ae8f77e9_23 (e : Evidence) (c : Claim) :
    review check_60c3ae8f77e9_23 e c = .matchesText ↔ applies check_60c3ae8f77e9_23 e c :=
  matches_iff check_60c3ae8f77e9_23 e c
example : tests check_60c3ae8f77e9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二十一条（节选）　鼓励社会团体、企业向社会公开其团体标准、企业标准的实施情况以及相关检测报告、认证证书等验证信息。
鼓励事项
-/
def check_bf4738d333a2_21 : Rule := ⟨.encourage, "", none, "社会团体、企业向社会公开其团体标准、企业标准的实施情况以及相关检测报告、认证证书等验证信息"⟩
theorem rule_bf4738d333a2_21 (e : Evidence) (c : Claim) :
    review check_bf4738d333a2_21 e c = .matchesText ↔ applies check_bf4738d333a2_21 e c :=
  matches_iff check_bf4738d333a2_21 e c
example : tests check_bf4738d333a2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第三十四条（节选）　支持企业在对外投资、商贸服务等活动中宣传和推广国家标准、行业标准和本省制定的地方标准、团体标准、企业标准。
支持事项
-/
def check_bf4738d333a2_34 : Rule := ⟨.support, "", none, "企业在对外投资、商贸服务等活动中宣传和推广国家标准、行业标准和本省制定的地方标准、团体标准、企业标准"⟩
theorem rule_bf4738d333a2_34 (e : Evidence) (c : Claim) :
    review check_bf4738d333a2_34 e c = .matchesText ↔ applies check_bf4738d333a2_34 e c :=
  matches_iff check_bf4738d333a2_34 e c
example : tests check_bf4738d333a2_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十一条（节选）　鼓励单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆。
鼓励事项
-/
def check_2e0a6486a30a_21 : Rule := ⟨.encourage, "", none, "单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆"⟩
theorem rule_2e0a6486a30a_21 (e : Evidence) (c : Claim) :
    review check_2e0a6486a30a_21 e c = .matchesText ↔ applies check_2e0a6486a30a_21 e c :=
  matches_iff check_2e0a6486a30a_21 e c
example : tests check_2e0a6486a30a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三十条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织开展数字档案室建设。
鼓励与支持事项
-/
def check_2e0a6486a30a_30 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位和其他组织开展数字档案室建设"⟩
theorem rule_2e0a6486a30a_30 (e : Evidence) (c : Claim) :
    review check_2e0a6486a30a_30 e c = .matchesText ↔ applies check_2e0a6486a30a_30 e c :=
  matches_iff check_2e0a6486a30a_30 e c
example : tests check_2e0a6486a30a_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第十四条（节选）　鼓励国有企业与民营经济组织依法组成联合体参与投标。
鼓励事项
-/
def check_3156a40e9e32_14 : Rule := ⟨.encourage, "", none, "国有企业与民营经济组织依法组成联合体参与投标"⟩
theorem rule_3156a40e9e32_14 (e : Evidence) (c : Claim) :
    review check_3156a40e9e32_14 e c = .matchesText ↔ applies check_3156a40e9e32_14 e c :=
  matches_iff check_3156a40e9e32_14 e c
example : tests check_3156a40e9e32_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第十六条（节选）　支持民营经济组织参与国家重大战略、重大工程。
支持事项
-/
def check_3156a40e9e32_16 : Rule := ⟨.support, "", none, "民营经济组织参与国家重大战略、重大工程"⟩
theorem rule_3156a40e9e32_16 (e : Evidence) (c : Claim) :
    review check_3156a40e9e32_16 e c = .matchesText ↔ applies check_3156a40e9e32_16 e c :=
  matches_iff check_3156a40e9e32_16 e c
example : tests check_3156a40e9e32_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十七条（节选）　鼓励银行业金融机构将民营经济组织实际生产经营产生的现金流、企业资信、发展前景等作为授信重要依据。
鼓励事项
-/
def check_3156a40e9e32_27 : Rule := ⟨.encourage, "", none, "银行业金融机构将民营经济组织实际生产经营产生的现金流、企业资信、发展前景等作为授信重要依据"⟩
theorem rule_3156a40e9e32_27 (e : Evidence) (c : Claim) :
    review check_3156a40e9e32_27 e c = .matchesText ↔ applies check_3156a40e9e32_27 e c :=
  matches_iff check_3156a40e9e32_27 e c
example : tests check_3156a40e9e32_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第十八条（节选）　鼓励优先安排当地居民参与湿地管护；
鼓励事项
-/
def check_cfc8f1578083_18 : Rule := ⟨.encourage, "", none, "优先安排当地居民参与湿地管护"⟩
theorem rule_cfc8f1578083_18 (e : Evidence) (c : Claim) :
    review check_cfc8f1578083_18 e c = .matchesText ↔ applies check_cfc8f1578083_18 e c :=
  matches_iff check_cfc8f1578083_18 e c
example : tests check_cfc8f1578083_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第九条（节选）　鼓励单位和个人选择符合其捐赠意愿的公益性社会团体和公益性非营利的事业单位对献血公益事业进行捐赠。
鼓励事项
-/
def check_b50419df9aef_9 : Rule := ⟨.encourage, "", none, "单位和个人选择符合其捐赠意愿的公益性社会团体和公益性非营利的事业单位对献血公益事业进行捐赠"⟩
theorem rule_b50419df9aef_9 (e : Evidence) (c : Claim) :
    review check_b50419df9aef_9 e c = .matchesText ↔ applies check_b50419df9aef_9 e c :=
  matches_iff check_b50419df9aef_9 e c
example : tests check_b50419df9aef_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十一条（节选）　鼓励已投入使用的住宅小区、办公楼和商业综合体建设充电设施。
鼓励事项
-/
def check_b06286f3bb1d_51 : Rule := ⟨.encourage, "", none, "已投入使用的住宅小区、办公楼和商业综合体建设充电设施"⟩
theorem rule_b06286f3bb1d_51 (e : Evidence) (c : Claim) :
    review check_b06286f3bb1d_51 e c = .matchesText ↔ applies check_b06286f3bb1d_51 e c :=
  matches_iff check_b06286f3bb1d_51 e c
example : tests check_b06286f3bb1d_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第四条（节选）　鼓励市、县级红十字会开展区域交流协作。
鼓励事项
-/
def check_91d7f8d04b25_4 : Rule := ⟨.encourage, "", none, "市、县级红十字会开展区域交流协作"⟩
theorem rule_91d7f8d04b25_4 (e : Evidence) (c : Claim) :
    review check_91d7f8d04b25_4 e c = .matchesText ↔ applies check_91d7f8d04b25_4 e c :=
  matches_iff check_91d7f8d04b25_4 e c
example : tests check_91d7f8d04b25_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十五条（节选）　鼓励车站、机场、公园、广场、商场、影剧院、体育场馆等公共场所经营管理者为红十字会开展公益活动提供便利。
鼓励事项
-/
def check_91d7f8d04b25_15 : Rule := ⟨.encourage, "", none, "车站、机场、公园、广场、商场、影剧院、体育场馆等公共场所经营管理者为红十字会开展公益活动提供便利"⟩
theorem rule_91d7f8d04b25_15 (e : Evidence) (c : Claim) :
    review check_91d7f8d04b25_15 e c = .matchesText ↔ applies check_91d7f8d04b25_15 e c :=
  matches_iff check_91d7f8d04b25_15 e c
example : tests check_91d7f8d04b25_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十条（节选）　鼓励用人单位为职工办理补充养老保险和补充医疗保险。
鼓励事项
-/
def check_c7d8836680aa_20 : Rule := ⟨.encourage, "", none, "用人单位为职工办理补充养老保险和补充医疗保险"⟩
theorem rule_c7d8836680aa_20 (e : Evidence) (c : Claim) :
    review check_c7d8836680aa_20 e c = .matchesText ↔ applies check_c7d8836680aa_20 e c :=
  matches_iff check_c7d8836680aa_20 e c
example : tests check_c7d8836680aa_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十三条（节选）　鼓励商业保险机构提供商业长期护理保险产品。
鼓励事项
-/
def check_c7d8836680aa_23 : Rule := ⟨.encourage, "", none, "商业保险机构提供商业长期护理保险产品"⟩
theorem rule_c7d8836680aa_23 (e : Evidence) (c : Claim) :
    review check_c7d8836680aa_23 e c = .matchesText ↔ applies check_c7d8836680aa_23 e c :=
  matches_iff check_c7d8836680aa_23 e c
example : tests check_c7d8836680aa_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第三十条（节选）　鼓励养老服务企业和社会组织上门为居家老年人提供定制服务。
鼓励事项
-/
def check_c7d8836680aa_30 : Rule := ⟨.encourage, "", none, "养老服务企业和社会组织上门为居家老年人提供定制服务"⟩
theorem rule_c7d8836680aa_30 (e : Evidence) (c : Claim) :
    review check_c7d8836680aa_30 e c = .matchesText ↔ applies check_c7d8836680aa_30 e c :=
  matches_iff check_c7d8836680aa_30 e c
example : tests check_c7d8836680aa_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第十一条（节选）　支持具有硕士学位授予权的普通高等学校与产教融合型企业联合培养专业硕士。
支持事项
-/
def check_43547675e9f6_11 : Rule := ⟨.support, "", none, "具有硕士学位授予权的普通高等学校与产教融合型企业联合培养专业硕士"⟩
theorem rule_43547675e9f6_11 (e : Evidence) (c : Claim) :
    review check_43547675e9f6_11 e c = .matchesText ↔ applies check_43547675e9f6_11 e c :=
  matches_iff check_43547675e9f6_11 e c
example : tests check_43547675e9f6_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十五条（节选）　鼓励用人单位为职工提供家庭教育服务。
鼓励事项
-/
def check_129b2d25c469_25 : Rule := ⟨.encourage, "", none, "用人单位为职工提供家庭教育服务"⟩
theorem rule_129b2d25c469_25 (e : Evidence) (c : Claim) :
    review check_129b2d25c469_25 e c = .matchesText ↔ applies check_129b2d25c469_25 e c :=
  matches_iff check_129b2d25c469_25 e c
example : tests check_129b2d25c469_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十条（节选）　鼓励社会资本投资建设市政设施。
鼓励事项
-/
def check_e721475e534e_10 : Rule := ⟨.encourage, "", none, "社会资本投资建设市政设施"⟩
theorem rule_e721475e534e_10 (e : Evidence) (c : Claim) :
    review check_e721475e534e_10 e c = .matchesText ↔ applies check_e721475e534e_10 e c :=
  matches_iff check_e721475e534e_10 e c
example : tests check_e721475e534e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十条（节选）　鼓励社会资本投入引江济淮工程的建设、运营和维护。
鼓励事项
-/
def check_69948308459d_10 : Rule := ⟨.encourage, "", none, "社会资本投入引江济淮工程的建设、运营和维护"⟩
theorem rule_69948308459d_10 (e : Evidence) (c : Claim) :
    review check_69948308459d_10 e c = .matchesText ↔ applies check_69948308459d_10 e c :=
  matches_iff check_69948308459d_10 e c
example : tests check_69948308459d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第五条（节选）　鼓励公民参加志愿服务活动。
鼓励事项
-/
def check_66b8747fe55b_5 : Rule := ⟨.encourage, "", none, "公民参加志愿服务活动"⟩
theorem rule_66b8747fe55b_5 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_5 e c = .matchesText ↔ applies check_66b8747fe55b_5 e c :=
  matches_iff check_66b8747fe55b_5 e c
example : tests check_66b8747fe55b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十五条（节选）　鼓励自然人、法人和其他组织捐赠财产用于志愿服务。
鼓励事项
-/
def check_66b8747fe55b_15 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织捐赠财产用于志愿服务"⟩
theorem rule_66b8747fe55b_15 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_15 e c = .matchesText ↔ applies check_66b8747fe55b_15 e c :=
  matches_iff check_66b8747fe55b_15 e c
example : tests check_66b8747fe55b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十六条（节选）　鼓励志愿者、志愿服务组织优先为未成年人、老年人、残疾人和其他有特殊困难的群体提供志愿服务。
鼓励事项
-/
def check_66b8747fe55b_26 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织优先为未成年人、老年人、残疾人和其他有特殊困难的群体提供志愿服务"⟩
theorem rule_66b8747fe55b_26 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_26 e c = .matchesText ↔ applies check_66b8747fe55b_26 e c :=
  matches_iff check_66b8747fe55b_26 e c
example : tests check_66b8747fe55b_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十八条（节选）　鼓励高等学校、科研院所和社会组织开展志愿服务相关研究。
鼓励事项
-/
def check_66b8747fe55b_28 : Rule := ⟨.encourage, "", none, "高等学校、科研院所和社会组织开展志愿服务相关研究"⟩
theorem rule_66b8747fe55b_28 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_28 e c = .matchesText ↔ applies check_66b8747fe55b_28 e c :=
  matches_iff check_66b8747fe55b_28 e c
example : tests check_66b8747fe55b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十一条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_66b8747fe55b_31 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_66b8747fe55b_31 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_31 e c = .matchesText ↔ applies check_66b8747fe55b_31 e c :=
  matches_iff check_66b8747fe55b_31 e c
example : tests check_66b8747fe55b_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十六条（节选）　鼓励国家机关、社会团体、企业事业单位和其他组织为志愿者提供便利和相应优惠待遇。
鼓励事项
-/
def check_66b8747fe55b_36 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位和其他组织为志愿者提供便利和相应优惠待遇"⟩
theorem rule_66b8747fe55b_36 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_36 e c = .matchesText ↔ applies check_66b8747fe55b_36 e c :=
  matches_iff check_66b8747fe55b_36 e c
example : tests check_66b8747fe55b_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十七条（节选）　鼓励公共文化场所、服务窗口、机场车站、广场公园、景区景点等建立志愿服务站点。
鼓励事项
-/
def check_66b8747fe55b_37 : Rule := ⟨.encourage, "", none, "公共文化场所、服务窗口、机场车站、广场公园、景区景点等建立志愿服务站点"⟩
theorem rule_66b8747fe55b_37 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_37 e c = .matchesText ↔ applies check_66b8747fe55b_37 e c :=
  matches_iff check_66b8747fe55b_37 e c
example : tests check_66b8747fe55b_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十九条（节选）　鼓励社会力量举办的医疗卫生机构为抚恤优待对象就医提供优待服务。
鼓励事项
-/
def check_95cb8e645411_29 : Rule := ⟨.encourage, "", none, "社会力量举办的医疗卫生机构为抚恤优待对象就医提供优待服务"⟩
theorem rule_95cb8e645411_29 (e : Evidence) (c : Claim) :
    review check_95cb8e645411_29 e c = .matchesText ↔ applies check_95cb8e645411_29 e c :=
  matches_iff check_95cb8e645411_29 e c
example : tests check_95cb8e645411_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第六条（节选）　鼓励和支持学生及其家长、社会组织、社会公众有序参与教育督导。
鼓励与支持事项
-/
def check_96c7bb66ac1e_6 : Rule := ⟨.both, "", none, "学生及其家长、社会组织、社会公众有序参与教育督导"⟩
theorem rule_96c7bb66ac1e_6 (e : Evidence) (c : Claim) :
    review check_96c7bb66ac1e_6 e c = .matchesText ↔ applies check_96c7bb66ac1e_6 e c :=
  matches_iff check_96c7bb66ac1e_6 e c
example : tests check_96c7bb66ac1e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第七条（节选）　鼓励支持企业、高等院校、科研机构、产业联盟、基金管理机构及新能源汽车相关行业协会商会等组织和个人参与新能源汽车产业集群发展的相关活动。
鼓励与支持事项
-/
def check_935fed87757d_7 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构、产业联盟、基金管理机构及新能源汽车相关行业协会商会等组织和个人参与新能源汽车产业集群发展的相关活动"⟩
theorem rule_935fed87757d_7 (e : Evidence) (c : Claim) :
    review check_935fed87757d_7 e c = .matchesText ↔ applies check_935fed87757d_7 e c :=
  matches_iff check_935fed87757d_7 e c
example : tests check_935fed87757d_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三十四条（节选）　鼓励国内外单位和个人投资开发、建设、经营森林公园。
鼓励事项
-/
def check_e7ee7db05ead_34 : Rule := ⟨.encourage, "", none, "国内外单位和个人投资开发、建设、经营森林公园"⟩
theorem rule_e7ee7db05ead_34 (e : Evidence) (c : Claim) :
    review check_e7ee7db05ead_34 e c = .matchesText ↔ applies check_e7ee7db05ead_34 e c :=
  matches_iff check_e7ee7db05ead_34 e c
example : tests check_e7ee7db05ead_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第七条（节选）　鼓励社会组织和个人为残疾人提供捐助和服务。
鼓励事项
-/
def check_37b92f9c4313_7 : Rule := ⟨.encourage, "", none, "社会组织和个人为残疾人提供捐助和服务"⟩
theorem rule_37b92f9c4313_7 (e : Evidence) (c : Claim) :
    review check_37b92f9c4313_7 e c = .matchesText ↔ applies check_37b92f9c4313_7 e c :=
  matches_iff check_37b92f9c4313_7 e c
example : tests check_37b92f9c4313_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二十条（节选）　鼓励有条件的高等学校设立民族预科班。
鼓励事项
-/
def check_0c2e78fc951c_20 : Rule := ⟨.encourage, "", some "有条件的", "高等学校设立民族预科班"⟩
theorem rule_0c2e78fc951c_20 (e : Evidence) (c : Claim) :
    review check_0c2e78fc951c_20 e c = .matchesText ↔ applies check_0c2e78fc951c_20 e c :=
  matches_iff check_0c2e78fc951c_20 e c
example : tests check_0c2e78fc951c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十六条（节选）　鼓励社会组织和普法志愿者开展法治宣传教育志愿公益活动。
鼓励事项
-/
def check_2c3c4f340eb3_26 : Rule := ⟨.encourage, "", none, "社会组织和普法志愿者开展法治宣传教育志愿公益活动"⟩
theorem rule_2c3c4f340eb3_26 (e : Evidence) (c : Claim) :
    review check_2c3c4f340eb3_26 e c = .matchesText ↔ applies check_2c3c4f340eb3_26 e c :=
  matches_iff check_2c3c4f340eb3_26 e c
example : tests check_2c3c4f340eb3_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十四条（节选）　鼓励消费者与经营者采取协商和解的方式解决消费争议。
鼓励事项
-/
def check_eb3019d1c5c5_54 : Rule := ⟨.encourage, "", none, "消费者与经营者采取协商和解的方式解决消费争议"⟩
theorem rule_eb3019d1c5c5_54 (e : Evidence) (c : Claim) :
    review check_eb3019d1c5c5_54 e c = .matchesText ↔ applies check_eb3019d1c5c5_54 e c :=
  matches_iff check_eb3019d1c5c5_54 e c
example : tests check_eb3019d1c5c5_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第八条（节选）　鼓励、支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_e5f7a5454c9e_8 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_e5f7a5454c9e_8 (e : Evidence) (c : Claim) :
    review check_e5f7a5454c9e_8 e c = .matchesText ↔ applies check_e5f7a5454c9e_8 e c :=
  matches_iff check_e5f7a5454c9e_8 e c
example : tests check_e5f7a5454c9e_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十七条（节选）　鼓励医疗卫生机构通过开设戒烟门诊、设置戒烟咨询热线等形式向公众提供戒烟服务。
鼓励事项
-/
def check_e5f7a5454c9e_37 : Rule := ⟨.encourage, "", none, "医疗卫生机构通过开设戒烟门诊、设置戒烟咨询热线等形式向公众提供戒烟服务"⟩
theorem rule_e5f7a5454c9e_37 (e : Evidence) (c : Claim) :
    review check_e5f7a5454c9e_37 e c = .matchesText ↔ applies check_e5f7a5454c9e_37 e c :=
  matches_iff check_e5f7a5454c9e_37 e c
example : tests check_e5f7a5454c9e_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八条（节选）　支持、鼓励物业服务企业加入行业协会。
鼓励与支持事项
-/
def check_4e5abe519af4_8 : Rule := ⟨.both, "", none, "物业服务企业加入行业协会"⟩
theorem rule_4e5abe519af4_8 (e : Evidence) (c : Claim) :
    review check_4e5abe519af4_8 e c = .matchesText ↔ applies check_4e5abe519af4_8 e c :=
  matches_iff check_4e5abe519af4_8 e c
example : tests check_4e5abe519af4_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十七条（节选）　鼓励提供可循环利用的消费用品。
鼓励事项
-/
def check_10eb88f5813f_17 : Rule := ⟨.encourage, "", none, "提供可循环利用的消费用品"⟩
theorem rule_10eb88f5813f_17 (e : Evidence) (c : Claim) :
    review check_10eb88f5813f_17 e c = .matchesText ↔ applies check_10eb88f5813f_17 e c :=
  matches_iff check_10eb88f5813f_17 e c
example : tests check_10eb88f5813f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十九条（节选）　鼓励农村就近就地对厨余垃圾进行资源化利用。
鼓励事项
-/
def check_10eb88f5813f_29 : Rule := ⟨.encourage, "", none, "农村就近就地对厨余垃圾进行资源化利用"⟩
theorem rule_10eb88f5813f_29 (e : Evidence) (c : Claim) :
    review check_10eb88f5813f_29 e c = .matchesText ↔ applies check_10eb88f5813f_29 e c :=
  matches_iff check_10eb88f5813f_29 e c
example : tests check_10eb88f5813f_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三十四条（节选）　鼓励社会组织和志愿者参与生活垃圾分类宣传、培训、引导、监督等工作。
鼓励事项
-/
def check_10eb88f5813f_34 : Rule := ⟨.encourage, "", none, "社会组织和志愿者参与生活垃圾分类宣传、培训、引导、监督等工作"⟩
theorem rule_10eb88f5813f_34 (e : Evidence) (c : Claim) :
    review check_10eb88f5813f_34 e c = .matchesText ↔ applies check_10eb88f5813f_34 e c :=
  matches_iff check_10eb88f5813f_34 e c
example : tests check_10eb88f5813f_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三十五条（节选）　鼓励将生活垃圾源头减量和分类要求纳入村（居）民公约和管理规约。
鼓励事项
-/
def check_10eb88f5813f_35 : Rule := ⟨.encourage, "", none, "将生活垃圾源头减量和分类要求纳入村（居）民公约和管理规约"⟩
theorem rule_10eb88f5813f_35 (e : Evidence) (c : Claim) :
    review check_10eb88f5813f_35 e c = .matchesText ↔ applies check_10eb88f5813f_35 e c :=
  matches_iff check_10eb88f5813f_35 e c
example : tests check_10eb88f5813f_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_8b0b2a698710_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车"⟩
theorem rule_8b0b2a698710_12 (e : Evidence) (c : Claim) :
    review check_8b0b2a698710_12 e c = .matchesText ↔ applies check_8b0b2a698710_12 e c :=
  matches_iff check_8b0b2a698710_12 e c
example : tests check_8b0b2a698710_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十二条（节选）　鼓励电动自行车所有人投保第三者责任保险、驾乘人员人身意外伤害保险等险种。
鼓励事项
-/
def check_8b0b2a698710_32 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任保险、驾乘人员人身意外伤害保险等险种"⟩
theorem rule_8b0b2a698710_32 (e : Evidence) (c : Claim) :
    review check_8b0b2a698710_32 e c = .matchesText ↔ applies check_8b0b2a698710_32 e c :=
  matches_iff check_8b0b2a698710_32 e c
example : tests check_8b0b2a698710_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十条（节选）　鼓励和支持开展禁毒科研及成果转化运用。
鼓励与支持事项
-/
def check_5438c35b5889_10 : Rule := ⟨.both, "", none, "开展禁毒科研及成果转化运用"⟩
theorem rule_5438c35b5889_10 (e : Evidence) (c : Claim) :
    review check_5438c35b5889_10 e c = .matchesText ↔ applies check_5438c35b5889_10 e c :=
  matches_iff check_5438c35b5889_10 e c
example : tests check_5438c35b5889_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十八条（节选）　鼓励境内外的社会组织和个人捐赠财产资助科普事业或者投资建设科普场馆、设施。
鼓励事项
-/
def check_253f3f6f4997_38 : Rule := ⟨.encourage, "", none, "境内外的社会组织和个人捐赠财产资助科普事业或者投资建设科普场馆、设施"⟩
theorem rule_253f3f6f4997_38 (e : Evidence) (c : Claim) :
    review check_253f3f6f4997_38 e c = .matchesText ↔ applies check_253f3f6f4997_38 e c :=
  matches_iff check_253f3f6f4997_38 e c
example : tests check_253f3f6f4997_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三十八条（节选）　鼓励申报革命文物保护利用片区。
鼓励事项
-/
def check_e62c607305a7_38 : Rule := ⟨.encourage, "", none, "申报革命文物保护利用片区"⟩
theorem rule_e62c607305a7_38 (e : Evidence) (c : Claim) :
    review check_e62c607305a7_38 e c = .matchesText ↔ applies check_e62c607305a7_38 e c :=
  matches_iff check_e62c607305a7_38 e c
example : tests check_e62c607305a7_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十四条（节选）　鼓励建筑节能服务机构为绿色建筑运行、民用建筑节能节水改造等提供合同能源、合同节水管理服务。
鼓励事项
-/
def check_f0a440e9a47d_24 : Rule := ⟨.encourage, "", none, "建筑节能服务机构为绿色建筑运行、民用建筑节能节水改造等提供合同能源、合同节水管理服务"⟩
theorem rule_f0a440e9a47d_24 (e : Evidence) (c : Claim) :
    review check_f0a440e9a47d_24 e c = .matchesText ↔ applies check_f0a440e9a47d_24 e c :=
  matches_iff check_f0a440e9a47d_24 e c
example : tests check_f0a440e9a47d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十六条（节选）　支持光伏建筑一体化、无接触空中交互等先进性、智能化新技术在本省推广应用。
支持事项
-/
def check_f0a440e9a47d_26 : Rule := ⟨.support, "", none, "光伏建筑一体化、无接触空中交互等先进性、智能化新技术在本省推广应用"⟩
theorem rule_f0a440e9a47d_26 (e : Evidence) (c : Claim) :
    review check_f0a440e9a47d_26 e c = .matchesText ↔ applies check_f0a440e9a47d_26 e c :=
  matches_iff check_f0a440e9a47d_26 e c
example : tests check_f0a440e9a47d_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第四十一条（节选）　鼓励工业厂房、农村自建住宅参照绿色建筑标准设计建造或者采用绿色建筑技术建造。
鼓励事项
-/
def check_f0a440e9a47d_41 : Rule := ⟨.encourage, "", none, "工业厂房、农村自建住宅参照绿色建筑标准设计建造或者采用绿色建筑技术建造"⟩
theorem rule_f0a440e9a47d_41 (e : Evidence) (c : Claim) :
    review check_f0a440e9a47d_41 e c = .matchesText ↔ applies check_f0a440e9a47d_41 e c :=
  matches_iff check_f0a440e9a47d_41 e c
example : tests check_f0a440e9a47d_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第二十一条（节选）　鼓励建立商业保险、风险基金等多种形式相结合的自建房屋使用安全风险管理机制。
鼓励事项
-/
def check_79468768a60d_21 : Rule := ⟨.encourage, "", none, "建立商业保险、风险基金等多种形式相结合的自建房屋使用安全风险管理机制"⟩
theorem rule_79468768a60d_21 (e : Evidence) (c : Claim) :
    review check_79468768a60d_21 e c = .matchesText ↔ applies check_79468768a60d_21 e c :=
  matches_iff check_79468768a60d_21 e c
example : tests check_79468768a60d_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三十八条（节选）　支持规模农业使用高效节水灌溉技术；
支持事项
-/
def check_bbd6fd231906_38 : Rule := ⟨.support, "", none, "规模农业使用高效节水灌溉技术"⟩
theorem rule_bbd6fd231906_38 (e : Evidence) (c : Claim) :
    review check_bbd6fd231906_38 e c = .matchesText ↔ applies check_bbd6fd231906_38 e c :=
  matches_iff check_bbd6fd231906_38 e c
example : tests check_bbd6fd231906_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第四十一条（节选）　鼓励支持企业、科研机构、高等院校等单位和个人研究开发新能源和可再生能源及节能新技术、新工艺、新产品、新材料。
鼓励与支持事项
-/
def check_2b082d3eb167_41 : Rule := ⟨.both, "", none, "企业、科研机构、高等院校等单位和个人研究开发新能源和可再生能源及节能新技术、新工艺、新产品、新材料"⟩
theorem rule_2b082d3eb167_41 (e : Evidence) (c : Claim) :
    review check_2b082d3eb167_41 e c = .matchesText ↔ applies check_2b082d3eb167_41 e c :=
  matches_iff check_2b082d3eb167_41 e c
example : tests check_2b082d3eb167_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第五条（节选）　鼓励社会组织和个人资助血防工作。
鼓励事项
-/
def check_8719fa7cbd7e_5 : Rule := ⟨.encourage, "", none, "社会组织和个人资助血防工作"⟩
theorem rule_8719fa7cbd7e_5 (e : Evidence) (c : Claim) :
    review check_8719fa7cbd7e_5 e c = .matchesText ↔ applies check_8719fa7cbd7e_5 e c :=
  matches_iff check_8719fa7cbd7e_5 e c
example : tests check_8719fa7cbd7e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与质量促进活动。
鼓励事项
-/
def check_9caecd392556_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与质量促进活动"⟩
theorem rule_9caecd392556_8 (e : Evidence) (c : Claim) :
    review check_9caecd392556_8 e c = .matchesText ↔ applies check_9caecd392556_8 e c :=
  matches_iff check_9caecd392556_8 e c
example : tests check_9caecd392556_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第三十六条（节选）　鼓励银行业金融机构将质量水平、标准水平、品牌价值等纳入企业信用评价指标和贷款发放参考因素。
鼓励事项
-/
def check_9caecd392556_36 : Rule := ⟨.encourage, "", none, "银行业金融机构将质量水平、标准水平、品牌价值等纳入企业信用评价指标和贷款发放参考因素"⟩
theorem rule_9caecd392556_36 (e : Evidence) (c : Claim) :
    review check_9caecd392556_36 e c = .matchesText ↔ applies check_9caecd392556_36 e c :=
  matches_iff check_9caecd392556_36 e c
example : tests check_9caecd392556_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第四十二条（节选）　鼓励高等院校、科研机构、企业、社会团体共同参与质量发展研究。
鼓励事项
-/
def check_9caecd392556_42 : Rule := ⟨.encourage, "", none, "高等院校、科研机构、企业、社会团体共同参与质量发展研究"⟩
theorem rule_9caecd392556_42 (e : Evidence) (c : Claim) :
    review check_9caecd392556_42 e c = .matchesText ↔ applies check_9caecd392556_42 e c :=
  matches_iff check_9caecd392556_42 e c
example : tests check_9caecd392556_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十六条（节选）　鼓励使用智能污水柜、智能垃圾桶等智能化设施设备记录船舶污染物信息。
鼓励事项
-/
def check_a0207cd7bf41_26 : Rule := ⟨.encourage, "", none, "使用智能污水柜、智能垃圾桶等智能化设施设备记录船舶污染物信息"⟩
theorem rule_a0207cd7bf41_26 (e : Evidence) (c : Claim) :
    review check_a0207cd7bf41_26 e c = .matchesText ↔ applies check_a0207cd7bf41_26 e c :=
  matches_iff check_a0207cd7bf41_26 e c
example : tests check_a0207cd7bf41_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
