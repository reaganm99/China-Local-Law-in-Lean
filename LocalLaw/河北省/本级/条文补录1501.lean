import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十九条（节选）　鼓励自贸试验区内企业开展多种形式的境外投资合作。
鼓励事项
-/
def check_655c23a0381a_19 : Rule := ⟨.encourage, "", none, "自贸试验区内企业开展多种形式的境外投资合作"⟩
theorem rule_655c23a0381a_19 (e : Evidence) (c : Claim) :
    review check_655c23a0381a_19 e c = .matchesText ↔ applies check_655c23a0381a_19 e c :=
  matches_iff check_655c23a0381a_19 e c
example : tests check_655c23a0381a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十九条（节选）　支持自贸试验区战略性新兴产业和现代服务业开放发展。
支持事项
-/
def check_655c23a0381a_29 : Rule := ⟨.support, "", none, "自贸试验区战略性新兴产业和现代服务业开放发展"⟩
theorem rule_655c23a0381a_29 (e : Evidence) (c : Claim) :
    review check_655c23a0381a_29 e c = .matchesText ↔ applies check_655c23a0381a_29 e c :=
  matches_iff check_655c23a0381a_29 e c
example : tests check_655c23a0381a_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十二条（节选）　鼓励相关机构在自贸试验区开展专业化、国际化的律师、会计、评估、检验、鉴定、监理、公证、认证、知识产权代理、展览等服务。
鼓励事项
-/
def check_655c23a0381a_52 : Rule := ⟨.encourage, "", none, "相关机构在自贸试验区开展专业化、国际化的律师、会计、评估、检验、鉴定、监理、公证、认证、知识产权代理、展览等服务"⟩
theorem rule_655c23a0381a_52 (e : Evidence) (c : Claim) :
    review check_655c23a0381a_52 e c = .matchesText ↔ applies check_655c23a0381a_52 e c :=
  matches_iff check_655c23a0381a_52 e c
example : tests check_655c23a0381a_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十八条（节选）　鼓励和支持自贸试验区内国家机关、事业单位以聘任制等形式吸引高端创新人才和急需人才。
鼓励与支持事项
-/
def check_655c23a0381a_58 : Rule := ⟨.both, "", none, "自贸试验区内国家机关、事业单位以聘任制等形式吸引高端创新人才和急需人才"⟩
theorem rule_655c23a0381a_58 (e : Evidence) (c : Claim) :
    review check_655c23a0381a_58 e c = .matchesText ↔ applies check_655c23a0381a_58 e c :=
  matches_iff check_655c23a0381a_58 e c
example : tests check_655c23a0381a_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十七条（节选）　鼓励、支持拥有专利的单位和个人参与国际标准、国家标准、行业标准以及地方标准的制定。
鼓励与支持事项
-/
def check_d0d27f7af7c3_17 : Rule := ⟨.both, "", none, "拥有专利的单位和个人参与国际标准、国家标准、行业标准以及地方标准的制定"⟩
theorem rule_d0d27f7af7c3_17 (e : Evidence) (c : Claim) :
    review check_d0d27f7af7c3_17 e c = .matchesText ↔ applies check_d0d27f7af7c3_17 e c :=
  matches_iff check_d0d27f7af7c3_17 e c
example : tests check_d0d27f7af7c3_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第四十五条（节选）　鼓励担保机构为专利技术产业化项目提供专利质押融资担保。
鼓励事项
-/
def check_d0d27f7af7c3_45 : Rule := ⟨.encourage, "", none, "担保机构为专利技术产业化项目提供专利质押融资担保"⟩
theorem rule_d0d27f7af7c3_45 (e : Evidence) (c : Claim) :
    review check_d0d27f7af7c3_45 e c = .matchesText ↔ applies check_d0d27f7af7c3_45 e c :=
  matches_iff check_d0d27f7af7c3_45 e c
example : tests check_d0d27f7af7c3_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第四十八条（节选）　鼓励专利代理机构和专利代理师为小微企业以及无收入或者低收入的发明人、设计人提供专利代理援助服务。
鼓励事项
-/
def check_d0d27f7af7c3_48 : Rule := ⟨.encourage, "", none, "专利代理机构和专利代理师为小微企业以及无收入或者低收入的发明人、设计人提供专利代理援助服务"⟩
theorem rule_d0d27f7af7c3_48 (e : Evidence) (c : Claim) :
    review check_d0d27f7af7c3_48 e c = .matchesText ↔ applies check_d0d27f7af7c3_48 e c :=
  matches_iff check_d0d27f7af7c3_48 e c
example : tests check_d0d27f7af7c3_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五十一条（节选）　支持高等学校、职业教育院校和职业技能培训机构与中小企业合作共建实习实践基地。
支持事项
-/
def check_8d41e432a84e_51 : Rule := ⟨.support, "", none, "高等学校、职业教育院校和职业技能培训机构与中小企业合作共建实习实践基地"⟩
theorem rule_8d41e432a84e_51 (e : Evidence) (c : Claim) :
    review check_8d41e432a84e_51 e c = .matchesText ↔ applies check_8d41e432a84e_51 e c :=
  matches_iff check_8d41e432a84e_51 e c
example : tests check_8d41e432a84e_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第五十七条（节选）　支持从农村致富能手、退役军人、返乡创业人员、回乡大中专毕业生等人员中选拔村党支部委员会、村民委员会干部。
支持事项
-/
def check_8d090338a9f8_57 : Rule := ⟨.support, "", none, "从农村致富能手、退役军人、返乡创业人员、回乡大中专毕业生等人员中选拔村党支部委员会、村民委员会干部"⟩
theorem rule_8d090338a9f8_57 (e : Evidence) (c : Claim) :
    review check_8d090338a9f8_57 e c = .matchesText ↔ applies check_8d090338a9f8_57 e c :=
  matches_iff check_8d090338a9f8_57 e c
example : tests check_8d090338a9f8_57 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十二条（节选）　鼓励学生志愿者开展文明用餐、节约用餐宣传、引导、监督活动。
鼓励事项
-/
def check_18b160e79133_22 : Rule := ⟨.encourage, "", none, "学生志愿者开展文明用餐、节约用餐宣传、引导、监督活动"⟩
theorem rule_18b160e79133_22 (e : Evidence) (c : Claim) :
    review check_18b160e79133_22 e c = .matchesText ↔ applies check_18b160e79133_22 e c :=
  matches_iff check_18b160e79133_22 e c
example : tests check_18b160e79133_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十一条（节选）　鼓励和支持新闻媒体对损害营商环境的行为进行舆论监督。
鼓励与支持事项
-/
def check_3fa898fd068d_61 : Rule := ⟨.both, "", none, "新闻媒体对损害营商环境的行为进行舆论监督"⟩
theorem rule_3fa898fd068d_61 (e : Evidence) (c : Claim) :
    review check_3fa898fd068d_61 e c = .matchesText ↔ applies check_3fa898fd068d_61 e c :=
  matches_iff check_3fa898fd068d_61 e c
example : tests check_3fa898fd068d_61 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第二十条（节选）　鼓励国有企业对高端人才实行市场化薪酬制度。
鼓励事项
-/
def check_7f143edc13b5_20 : Rule := ⟨.encourage, "", none, "国有企业对高端人才实行市场化薪酬制度"⟩
theorem rule_7f143edc13b5_20 (e : Evidence) (c : Claim) :
    review check_7f143edc13b5_20 e c = .matchesText ↔ applies check_7f143edc13b5_20 e c :=
  matches_iff check_7f143edc13b5_20 e c
example : tests check_7f143edc13b5_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第二十二条（节选）　鼓励企业与高等院校、科研机构开展科技人员双向流动。
鼓励事项
-/
def check_7f143edc13b5_22 : Rule := ⟨.encourage, "", none, "企业与高等院校、科研机构开展科技人员双向流动"⟩
theorem rule_7f143edc13b5_22 (e : Evidence) (c : Claim) :
    review check_7f143edc13b5_22 e c = .matchesText ↔ applies check_7f143edc13b5_22 e c :=
  matches_iff check_7f143edc13b5_22 e c
example : tests check_7f143edc13b5_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第三十五条（节选）　鼓励企业利用原有工业用地发展新兴产业和嫁接改造技术项目。
鼓励事项
-/
def check_7f143edc13b5_35 : Rule := ⟨.encourage, "", none, "企业利用原有工业用地发展新兴产业和嫁接改造技术项目"⟩
theorem rule_7f143edc13b5_35 (e : Evidence) (c : Claim) :
    review check_7f143edc13b5_35 e c = .matchesText ↔ applies check_7f143edc13b5_35 e c :=
  matches_iff check_7f143edc13b5_35 e c
example : tests check_7f143edc13b5_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第二十九条（节选）　鼓励工业余热的有效利用。
鼓励事项
-/
def check_a3771ea957b4_29 : Rule := ⟨.encourage, "", none, "工业余热的有效利用"⟩
theorem rule_a3771ea957b4_29 (e : Evidence) (c : Claim) :
    review check_a3771ea957b4_29 e c = .matchesText ↔ applies check_a3771ea957b4_29 e c :=
  matches_iff check_a3771ea957b4_29 e c
example : tests check_a3771ea957b4_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十八条（节选）　鼓励和支持行业协会、产业联盟、企业等参与制定信息化标准。
鼓励与支持事项
-/
def check_c9b994ca9f88_18 : Rule := ⟨.both, "", none, "行业协会、产业联盟、企业等参与制定信息化标准"⟩
theorem rule_c9b994ca9f88_18 (e : Evidence) (c : Claim) :
    review check_c9b994ca9f88_18 e c = .matchesText ↔ applies check_c9b994ca9f88_18 e c :=
  matches_iff check_c9b994ca9f88_18 e c
example : tests check_c9b994ca9f88_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十一条（节选）　鼓励具备产业基础的地区培育具有国际竞争力的绿色低碳先进制造业集群。
鼓励事项
-/
def check_094226f769fc_31 : Rule := ⟨.encourage, "", none, "具备产业基础的地区培育具有国际竞争力的绿色低碳先进制造业集群"⟩
theorem rule_094226f769fc_31 (e : Evidence) (c : Claim) :
    review check_094226f769fc_31 e c = .matchesText ↔ applies check_094226f769fc_31 e c :=
  matches_iff check_094226f769fc_31 e c
example : tests check_094226f769fc_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第五十五条（节选）　鼓励和支持高等学校、科研机构、企业等参与先进制造业发展政策咨询、产业合作、行业分析、信息交流等。
鼓励与支持事项
-/
def check_094226f769fc_55 : Rule := ⟨.both, "", none, "高等学校、科研机构、企业等参与先进制造业发展政策咨询、产业合作、行业分析、信息交流等"⟩
theorem rule_094226f769fc_55 (e : Evidence) (c : Claim) :
    review check_094226f769fc_55 e c = .matchesText ↔ applies check_094226f769fc_55 e c :=
  matches_iff check_094226f769fc_55 e c
example : tests check_094226f769fc_55 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第二十四条（节选）　鼓励通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务。
鼓励事项
-/
def check_12d8829bab6e_24 : Rule := ⟨.encourage, "", none, "通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务"⟩
theorem rule_12d8829bab6e_24 (e : Evidence) (c : Claim) :
    review check_12d8829bab6e_24 e c = .matchesText ↔ applies check_12d8829bab6e_24 e c :=
  matches_iff check_12d8829bab6e_24 e c
example : tests check_12d8829bab6e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三十六条（节选）　鼓励、支持符合条件的执业医师、护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站。
鼓励与支持事项
-/
def check_12d8829bab6e_36 : Rule := ⟨.both, "", some "符合条件的", "执业医师、护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站"⟩
theorem rule_12d8829bab6e_36 (e : Evidence) (c : Claim) :
    review check_12d8829bab6e_36 e c = .matchesText ↔ applies check_12d8829bab6e_36 e c :=
  matches_iff check_12d8829bab6e_36 e c
example : tests check_12d8829bab6e_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五十三条（节选）　鼓励和支持各类社会组织、机构和个人开展、参与养老志愿服务活动。
鼓励与支持事项
-/
def check_12d8829bab6e_53 : Rule := ⟨.both, "", none, "各类社会组织、机构和个人开展、参与养老志愿服务活动"⟩
theorem rule_12d8829bab6e_53 (e : Evidence) (c : Claim) :
    review check_12d8829bab6e_53 e c = .matchesText ↔ applies check_12d8829bab6e_53 e c :=
  matches_iff check_12d8829bab6e_53 e c
example : tests check_12d8829bab6e_53 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第四十一条（节选）　鼓励各类保险机构研究开发农业机械保险产品。
鼓励事项
-/
def check_f7dd40b06231_41 : Rule := ⟨.encourage, "", none, "各类保险机构研究开发农业机械保险产品"⟩
theorem rule_f7dd40b06231_41 (e : Evidence) (c : Claim) :
    review check_f7dd40b06231_41 e c = .matchesText ↔ applies check_f7dd40b06231_41 e c :=
  matches_iff check_f7dd40b06231_41 e c
example : tests check_f7dd40b06231_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第十六条（节选）　鼓励和支持承包土地向专业大户、家庭农场、农民合作社流转。
鼓励与支持事项
-/
def check_178af47c225c_16 : Rule := ⟨.both, "", none, "承包土地向专业大户、家庭农场、农民合作社流转"⟩
theorem rule_178af47c225c_16 (e : Evidence) (c : Claim) :
    review check_178af47c225c_16 e c = .matchesText ↔ applies check_178af47c225c_16 e c :=
  matches_iff check_178af47c225c_16 e c
example : tests check_178af47c225c_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十条（节选）　鼓励和支持大中专毕业生和其他管理人员、技术人员到农民合作社工作。
鼓励与支持事项
-/
def check_93c79d4d222c_30 : Rule := ⟨.both, "", none, "大中专毕业生和其他管理人员、技术人员到农民合作社工作"⟩
theorem rule_93c79d4d222c_30 (e : Evidence) (c : Claim) :
    review check_93c79d4d222c_30 e c = .matchesText ↔ applies check_93c79d4d222c_30 e c :=
  matches_iff check_93c79d4d222c_30 e c
example : tests check_93c79d4d222c_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十七条（节选）　鼓励商业性保险机构开发涉农保险产品。
鼓励事项
-/
def check_93c79d4d222c_37 : Rule := ⟨.encourage, "", none, "商业性保险机构开发涉农保险产品"⟩
theorem rule_93c79d4d222c_37 (e : Evidence) (c : Claim) :
    review check_93c79d4d222c_37 e c = .matchesText ↔ applies check_93c79d4d222c_37 e c :=
  matches_iff check_93c79d4d222c_37 e c
example : tests check_93c79d4d222c_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十条（节选）　鼓励受水区利用本地水库、地下水源地开展南水北调水资源存蓄。
鼓励事项
-/
def check_2d3df403292f_20 : Rule := ⟨.encourage, "", none, "受水区利用本地水库、地下水源地开展南水北调水资源存蓄"⟩
theorem rule_2d3df403292f_20 (e : Evidence) (c : Claim) :
    review check_2d3df403292f_20 e c = .matchesText ↔ applies check_2d3df403292f_20 e c :=
  matches_iff check_2d3df403292f_20 e c
example : tests check_2d3df403292f_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第八条（节选）　鼓励、支持企业事业单位、社会组织和个人通过出资、捐赠、提供志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_5afa12e380ba_8 : Rule := ⟨.both, "", none, "企业事业单位、社会组织和个人通过出资、捐赠、提供志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_5afa12e380ba_8 (e : Evidence) (c : Claim) :
    review check_5afa12e380ba_8 e c = .matchesText ↔ applies check_5afa12e380ba_8 e c :=
  matches_iff check_5afa12e380ba_8 e c
example : tests check_5afa12e380ba_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十八条（节选）　鼓励用人单位将反家庭暴力纳入员工行为管理规范。
鼓励事项
-/
def check_5afa12e380ba_18 : Rule := ⟨.encourage, "", none, "用人单位将反家庭暴力纳入员工行为管理规范"⟩
theorem rule_5afa12e380ba_18 (e : Evidence) (c : Claim) :
    review check_5afa12e380ba_18 e c = .matchesText ↔ applies check_5afa12e380ba_18 e c :=
  matches_iff check_5afa12e380ba_18 e c
example : tests check_5afa12e380ba_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十条（节选）　鼓励、支持社会工作服务机构、法律服务机构等社会组织为家庭暴力受害人提供应急庇护、心理辅导、家庭教育指导、法律咨询等救助服务。
鼓励与支持事项
-/
def check_5afa12e380ba_40 : Rule := ⟨.both, "", none, "社会工作服务机构、法律服务机构等社会组织为家庭暴力受害人提供应急庇护、心理辅导、家庭教育指导、法律咨询等救助服务"⟩
theorem rule_5afa12e380ba_40 (e : Evidence) (c : Claim) :
    review check_5afa12e380ba_40 e c = .matchesText ↔ applies check_5afa12e380ba_40 e c :=
  matches_iff check_5afa12e380ba_40 e c
example : tests check_5afa12e380ba_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十五条（节选）　鼓励新建建筑执行绿色建筑标准。
鼓励事项
-/
def check_7403c2f65118_25 : Rule := ⟨.encourage, "", none, "新建建筑执行绿色建筑标准"⟩
theorem rule_7403c2f65118_25 (e : Evidence) (c : Claim) :
    review check_7403c2f65118_25 e c = .matchesText ↔ applies check_7403c2f65118_25 e c :=
  matches_iff check_7403c2f65118_25 e c
example : tests check_7403c2f65118_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第二十六条（节选）　鼓励单位和个人使用节能、环保的交通运输工具。
鼓励事项
-/
def check_7403c2f65118_26 : Rule := ⟨.encourage, "", none, "单位和个人使用节能、环保的交通运输工具"⟩
theorem rule_7403c2f65118_26 (e : Evidence) (c : Claim) :
    review check_7403c2f65118_26 e c = .matchesText ↔ applies check_7403c2f65118_26 e c :=
  matches_iff check_7403c2f65118_26 e c
example : tests check_7403c2f65118_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十一条（节选）　鼓励通过以旧换新、押金等方式回收废弃电器电子产品。
鼓励事项
-/
def check_7403c2f65118_31 : Rule := ⟨.encourage, "", none, "通过以旧换新、押金等方式回收废弃电器电子产品"⟩
theorem rule_7403c2f65118_31 (e : Evidence) (c : Claim) :
    review check_7403c2f65118_31 e c = .matchesText ↔ applies check_7403c2f65118_31 e c :=
  matches_iff check_7403c2f65118_31 e c
example : tests check_7403c2f65118_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十二条（节选）　鼓励节能灯和电池的生产者使用无毒无害原料生产节能灯、电池；
鼓励事项
-/
def check_7403c2f65118_32 : Rule := ⟨.encourage, "", none, "节能灯和电池的生产者使用无毒无害原料生产节能灯、电池"⟩
theorem rule_7403c2f65118_32 (e : Evidence) (c : Claim) :
    review check_7403c2f65118_32 e c = .matchesText ↔ applies check_7403c2f65118_32 e c :=
  matches_iff check_7403c2f65118_32 e c
example : tests check_7403c2f65118_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第五十二条（节选）　鼓励企业为发展循环经济提供资源节约、废弃物管理与资源化利用等专业化服务；
鼓励事项
-/
def check_7403c2f65118_52 : Rule := ⟨.encourage, "", none, "企业为发展循环经济提供资源节约、废弃物管理与资源化利用等专业化服务"⟩
theorem rule_7403c2f65118_52 (e : Evidence) (c : Claim) :
    review check_7403c2f65118_52 e c = .matchesText ↔ applies check_7403c2f65118_52 e c :=
  matches_iff check_7403c2f65118_52 e c
example : tests check_7403c2f65118_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第六条（节选）　鼓励有条件的高等学校成立社科联组织。
鼓励事项
-/
def check_c6ceb3512dff_6 : Rule := ⟨.encourage, "", some "有条件的", "高等学校成立社科联组织"⟩
theorem rule_c6ceb3512dff_6 (e : Evidence) (c : Claim) :
    review check_c6ceb3512dff_6 e c = .matchesText ↔ applies check_c6ceb3512dff_6 e c :=
  matches_iff check_c6ceb3512dff_6 e c
example : tests check_c6ceb3512dff_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十条（节选）　鼓励选择已获得条码印刷资格认可证书的企业印刷商品条码。
鼓励事项
-/
def check_a64179e8574b_20 : Rule := ⟨.encourage, "", none, "选择已获得条码印刷资格认可证书的企业印刷商品条码"⟩
theorem rule_a64179e8574b_20 (e : Evidence) (c : Claim) :
    review check_a64179e8574b_20 e c = .matchesText ↔ applies check_a64179e8574b_20 e c :=
  matches_iff check_a64179e8574b_20 e c
example : tests check_a64179e8574b_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十六条（节选）　鼓励社会团体、企业参与制定固体废物污染环境防治标准和规范。
鼓励事项
-/
def check_9283ed4b6456_16 : Rule := ⟨.encourage, "", none, "社会团体、企业参与制定固体废物污染环境防治标准和规范"⟩
theorem rule_9283ed4b6456_16 (e : Evidence) (c : Claim) :
    review check_9283ed4b6456_16 e c = .matchesText ↔ applies check_9283ed4b6456_16 e c :=
  matches_iff check_9283ed4b6456_16 e c
example : tests check_9283ed4b6456_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第三十一条（节选）　鼓励企业和其他生产经营者开展有害垃圾有偿回收、有奖回收工作。
鼓励事项
-/
def check_9283ed4b6456_31 : Rule := ⟨.encourage, "", none, "企业和其他生产经营者开展有害垃圾有偿回收、有奖回收工作"⟩
theorem rule_9283ed4b6456_31 (e : Evidence) (c : Claim) :
    review check_9283ed4b6456_31 e c = .matchesText ↔ applies check_9283ed4b6456_31 e c :=
  matches_iff check_9283ed4b6456_31 e c
example : tests check_9283ed4b6456_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十九条（节选）　鼓励乡村重点产业和项目使用集体经营性建设用地。
鼓励事项
-/
def check_ee9f3207d4c1_49 : Rule := ⟨.encourage, "", none, "乡村重点产业和项目使用集体经营性建设用地"⟩
theorem rule_ee9f3207d4c1_49 (e : Evidence) (c : Claim) :
    review check_ee9f3207d4c1_49 e c = .matchesText ↔ applies check_ee9f3207d4c1_49 e c :=
  matches_iff check_ee9f3207d4c1_49 e c
example : tests check_ee9f3207d4c1_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五十五条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_ee9f3207d4c1_55 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_ee9f3207d4c1_55 (e : Evidence) (c : Claim) :
    review check_ee9f3207d4c1_55 e c = .matchesText ↔ applies check_ee9f3207d4c1_55 e c :=
  matches_iff check_ee9f3207d4c1_55 e c
example : tests check_ee9f3207d4c1_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十九条（节选）　鼓励农业生产经营者采取有利于防止土壤污染的种养结合、轮作休耕等农业耕作措施；
鼓励事项
-/
def check_81c1a6dd6b79_29 : Rule := ⟨.encourage, "", none, "农业生产经营者采取有利于防止土壤污染的种养结合、轮作休耕等农业耕作措施"⟩
theorem rule_81c1a6dd6b79_29 (e : Evidence) (c : Claim) :
    review check_81c1a6dd6b79_29 e c = .matchesText ↔ applies check_81c1a6dd6b79_29 e c :=
  matches_iff check_81c1a6dd6b79_29 e c
example : tests check_81c1a6dd6b79_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第四十一条（节选）　鼓励单位和个人兴办城市市容和环境卫生作业企业。
鼓励事项
-/
def check_204ded70c591_41 : Rule := ⟨.encourage, "", none, "单位和个人兴办城市市容和环境卫生作业企业"⟩
theorem rule_204ded70c591_41 (e : Evidence) (c : Claim) :
    review check_204ded70c591_41 e c = .matchesText ↔ applies check_204ded70c591_41 e c :=
  matches_iff check_204ded70c591_41 e c
example : tests check_204ded70c591_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十一条（节选）　鼓励当事人优先通过协商自行达成和解。
鼓励事项
-/
def check_e8c1c5396bf2_31 : Rule := ⟨.encourage, "", none, "当事人优先通过协商自行达成和解"⟩
theorem rule_e8c1c5396bf2_31 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_31 e c = .matchesText ↔ applies check_e8c1c5396bf2_31 e c :=
  matches_iff check_e8c1c5396bf2_31 e c
example : tests check_e8c1c5396bf2_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十六条（节选）　鼓励司法鉴定机构、律师事务所和基层法律服务所等法律服务组织提供调解服务。
鼓励事项
-/
def check_e8c1c5396bf2_46 : Rule := ⟨.encourage, "", none, "司法鉴定机构、律师事务所和基层法律服务所等法律服务组织提供调解服务"⟩
theorem rule_e8c1c5396bf2_46 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_46 e c = .matchesText ↔ applies check_e8c1c5396bf2_46 e c :=
  matches_iff check_e8c1c5396bf2_46 e c
example : tests check_e8c1c5396bf2_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十九条（节选）　鼓励和支持人民调解员、法律工作者、社会志愿者等按照规定设立调解工作室。
鼓励与支持事项
-/
def check_e8c1c5396bf2_59 : Rule := ⟨.both, "", none, "人民调解员、法律工作者、社会志愿者等按照规定设立调解工作室"⟩
theorem rule_e8c1c5396bf2_59 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_59 e c = .matchesText ↔ applies check_e8c1c5396bf2_59 e c :=
  matches_iff check_e8c1c5396bf2_59 e c
example : tests check_e8c1c5396bf2_59 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第三十七条（节选）　鼓励非物质文化遗产传承人参与普通高等学校、职业院校教学科研。
鼓励事项
-/
def check_c9a2d7f9d701_37 : Rule := ⟨.encourage, "", none, "非物质文化遗产传承人参与普通高等学校、职业院校教学科研"⟩
theorem rule_c9a2d7f9d701_37 (e : Evidence) (c : Claim) :
    review check_c9a2d7f9d701_37 e c = .matchesText ↔ applies check_c9a2d7f9d701_37 e c :=
  matches_iff check_c9a2d7f9d701_37 e c
example : tests check_c9a2d7f9d701_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第七条（节选）　鼓励具有相应能力的公民对正在实施见义勇为行为的行为人给予积极援助。
鼓励事项
-/
def check_98777e5c8912_7 : Rule := ⟨.encourage, "", none, "具有相应能力的公民对正在实施见义勇为行为的行为人给予积极援助"⟩
theorem rule_98777e5c8912_7 (e : Evidence) (c : Claim) :
    review check_98777e5c8912_7 e c = .matchesText ↔ applies check_98777e5c8912_7 e c :=
  matches_iff check_98777e5c8912_7 e c
example : tests check_98777e5c8912_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第九条（节选）　鼓励公民、法人或者其他组织向见义勇为基金会（协会）、见义勇为行为人及其家庭提供捐赠和志愿服务。
鼓励事项
-/
def check_98777e5c8912_9 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织向见义勇为基金会（协会）、见义勇为行为人及其家庭提供捐赠和志愿服务"⟩
theorem rule_98777e5c8912_9 (e : Evidence) (c : Claim) :
    review check_98777e5c8912_9 e c = .matchesText ↔ applies check_98777e5c8912_9 e c :=
  matches_iff check_98777e5c8912_9 e c
example : tests check_98777e5c8912_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十五条（节选）　鼓励医疗机构、康复机构减收或者免收相关抢救、治疗和康复费用。
鼓励事项
-/
def check_98777e5c8912_25 : Rule := ⟨.encourage, "", none, "医疗机构、康复机构减收或者免收相关抢救、治疗和康复费用"⟩
theorem rule_98777e5c8912_25 (e : Evidence) (c : Claim) :
    review check_98777e5c8912_25 e c = .matchesText ↔ applies check_98777e5c8912_25 e c :=
  matches_iff check_98777e5c8912_25 e c
example : tests check_98777e5c8912_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十二条（节选）　鼓励公办高中阶段学校和省属及以下高等学校免收以上人员就读期间的学费。
鼓励事项
-/
def check_98777e5c8912_32 : Rule := ⟨.encourage, "", none, "公办高中阶段学校和省属及以下高等学校免收以上人员就读期间的学费"⟩
theorem rule_98777e5c8912_32 (e : Evidence) (c : Claim) :
    review check_98777e5c8912_32 e c = .matchesText ↔ applies check_98777e5c8912_32 e c :=
  matches_iff check_98777e5c8912_32 e c
example : tests check_98777e5c8912_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十四条（节选）　鼓励学校为教职工购买人身意外伤害保险。
鼓励事项
-/
def check_e731cc5329d4_44 : Rule := ⟨.encourage, "", none, "学校为教职工购买人身意外伤害保险"⟩
theorem rule_e731cc5329d4_44 (e : Evidence) (c : Claim) :
    review check_e731cc5329d4_44 e c = .matchesText ↔ applies check_e731cc5329d4_44 e c :=
  matches_iff check_e731cc5329d4_44 e c
example : tests check_e731cc5329d4_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第八条（节选）　鼓励公民、法人和其他组织关心和帮助孤残、流浪、贫困适龄儿童、少年接受义务教育。
鼓励事项
-/
def check_f9114d1f9da8_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织关心和帮助孤残、流浪、贫困适龄儿童、少年接受义务教育"⟩
theorem rule_f9114d1f9da8_8 (e : Evidence) (c : Claim) :
    review check_f9114d1f9da8_8 e c = .matchesText ↔ applies check_f9114d1f9da8_8 e c :=
  matches_iff check_f9114d1f9da8_8 e c
example : tests check_f9114d1f9da8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第三十五条（节选）　鼓励各级工会、共产主义青年团、妇女联合会和其他社会组织设立的各类服务机构依法开展就业服务活动。
鼓励事项
-/
def check_72cbf271705b_35 : Rule := ⟨.encourage, "", none, "各级工会、共产主义青年团、妇女联合会和其他社会组织设立的各类服务机构依法开展就业服务活动"⟩
theorem rule_72cbf271705b_35 (e : Evidence) (c : Claim) :
    review check_72cbf271705b_35 e c = .matchesText ↔ applies check_72cbf271705b_35 e c :=
  matches_iff check_72cbf271705b_35 e c
example : tests check_72cbf271705b_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第八条（节选）　鼓励残疾人自尊、自信、自强、自立。
鼓励事项
-/
def check_cfdf99c13294_8 : Rule := ⟨.encourage, "", none, "残疾人自尊、自信、自强、自立"⟩
theorem rule_cfdf99c13294_8 (e : Evidence) (c : Claim) :
    review check_cfdf99c13294_8 e c = .matchesText ↔ applies check_cfdf99c13294_8 e c :=
  matches_iff check_cfdf99c13294_8 e c
example : tests check_cfdf99c13294_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第五十五条（节选）　鼓励有条件的用人单位为残疾职工办理养老、医疗等补充保险。
鼓励事项
-/
def check_cfdf99c13294_55 : Rule := ⟨.encourage, "", some "有条件的", "用人单位为残疾职工办理养老、医疗等补充保险"⟩
theorem rule_cfdf99c13294_55 (e : Evidence) (c : Claim) :
    review check_cfdf99c13294_55 e c = .matchesText ↔ applies check_cfdf99c13294_55 e c :=
  matches_iff check_cfdf99c13294_55 e c
example : tests check_cfdf99c13294_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十五条（节选）　鼓励各类投资者开发、利用水能资源。
鼓励事项
-/
def check_68cbbe0d7045_15 : Rule := ⟨.encourage, "", none, "各类投资者开发、利用水能资源"⟩
theorem rule_68cbbe0d7045_15 (e : Evidence) (c : Claim) :
    review check_68cbbe0d7045_15 e c = .matchesText ↔ applies check_68cbbe0d7045_15 e c :=
  matches_iff check_68cbbe0d7045_15 e c
example : tests check_68cbbe0d7045_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十条（节选）　鼓励省红十字会依照有关规定发起、设立红十字基金会。
鼓励事项
-/
def check_a338067dce67_10 : Rule := ⟨.encourage, "", none, "省红十字会依照有关规定发起、设立红十字基金会"⟩
theorem rule_a338067dce67_10 (e : Evidence) (c : Claim) :
    review check_a338067dce67_10 e c = .matchesText ↔ applies check_a338067dce67_10 e c :=
  matches_iff check_a338067dce67_10 e c
example : tests check_a338067dce67_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十三条（节选）　鼓励发展农村居民间的养老互助服务。
鼓励事项
-/
def check_4a5cec0e75f6_13 : Rule := ⟨.encourage, "", none, "发展农村居民间的养老互助服务"⟩
theorem rule_4a5cec0e75f6_13 (e : Evidence) (c : Claim) :
    review check_4a5cec0e75f6_13 e c = .matchesText ↔ applies check_4a5cec0e75f6_13 e c :=
  matches_iff check_4a5cec0e75f6_13 e c
example : tests check_4a5cec0e75f6_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十四条（节选）　鼓励企业事业单位、社会组织和老年人家庭成员等为老年人购买意外伤害保险。
鼓励事项
-/
def check_4a5cec0e75f6_24 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和老年人家庭成员等为老年人购买意外伤害保险"⟩
theorem rule_4a5cec0e75f6_24 (e : Evidence) (c : Claim) :
    review check_4a5cec0e75f6_24 e c = .matchesText ↔ applies check_4a5cec0e75f6_24 e c :=
  matches_iff check_4a5cec0e75f6_24 e c
example : tests check_4a5cec0e75f6_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十四条（节选）　鼓励和支持有关单位、街道（乡、镇）、社区与志愿服务组织建立志愿服务供需对接机制。
鼓励与支持事项
-/
def check_7e0768fe959d_34 : Rule := ⟨.both, "", none, "有关单位、街道（乡、镇）、社区与志愿服务组织建立志愿服务供需对接机制"⟩
theorem rule_7e0768fe959d_34 (e : Evidence) (c : Claim) :
    review check_7e0768fe959d_34 e c = .matchesText ↔ applies check_7e0768fe959d_34 e c :=
  matches_iff check_7e0768fe959d_34 e c
example : tests check_7e0768fe959d_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十一条（节选）　鼓励依法设立志愿服务基金会或者志愿服务基金。
鼓励事项
-/
def check_7e0768fe959d_41 : Rule := ⟨.encourage, "", none, "依法设立志愿服务基金会或者志愿服务基金"⟩
theorem rule_7e0768fe959d_41 (e : Evidence) (c : Claim) :
    review check_7e0768fe959d_41 e c = .matchesText ↔ applies check_7e0768fe959d_41 e c :=
  matches_iff check_7e0768fe959d_41 e c
example : tests check_7e0768fe959d_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十二条（节选）　鼓励自然人、法人和其他组织向志愿服务基金会、志愿服务基金和志愿服务组织捐赠。
鼓励事项
-/
def check_7e0768fe959d_42 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织向志愿服务基金会、志愿服务基金和志愿服务组织捐赠"⟩
theorem rule_7e0768fe959d_42 (e : Evidence) (c : Claim) :
    review check_7e0768fe959d_42 e c = .matchesText ↔ applies check_7e0768fe959d_42 e c :=
  matches_iff check_7e0768fe959d_42 e c
example : tests check_7e0768fe959d_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十四条（节选）　本省鼓励通过社会保障卡发放工资、国家助学金和奖学金、查询和提取住房公积金等。
鼓励事项
-/
def check_e02e09e1c7c2_14 : Rule := ⟨.encourage, "本省", none, "通过社会保障卡发放工资、国家助学金和奖学金、查询和提取住房公积金等"⟩
theorem rule_e02e09e1c7c2_14 (e : Evidence) (c : Claim) :
    review check_e02e09e1c7c2_14 e c = .matchesText ↔ applies check_e02e09e1c7c2_14 e c :=
  matches_iff check_e02e09e1c7c2_14 e c
example : tests check_e02e09e1c7c2_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十五条（节选）　本省鼓励雄安新区以及各设区的市、县级人民政府探索推进社会保障卡一卡通在交通出行、旅游观光、文化体验等领域对其他地区实现同城服务和待遇。
鼓励事项
-/
def check_e02e09e1c7c2_15 : Rule := ⟨.encourage, "本省", none, "雄安新区以及各设区的市、县级人民政府探索推进社会保障卡一卡通在交通出行、旅游观光、文化体验等领域对其他地区实现同城服务和待遇"⟩
theorem rule_e02e09e1c7c2_15 (e : Evidence) (c : Claim) :
    review check_e02e09e1c7c2_15 e c = .matchesText ↔ applies check_e02e09e1c7c2_15 e c :=
  matches_iff check_e02e09e1c7c2_15 e c
example : tests check_e02e09e1c7c2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十二条（节选）　鼓励优先开放对民生服务、社会治理和产业发展具有重要价值的数据。
鼓励事项
-/
def check_85c95cf21135_22 : Rule := ⟨.encourage, "", none, "优先开放对民生服务、社会治理和产业发展具有重要价值的数据"⟩
theorem rule_85c95cf21135_22 (e : Evidence) (c : Claim) :
    review check_85c95cf21135_22 e c = .matchesText ↔ applies check_85c95cf21135_22 e c :=
  matches_iff check_85c95cf21135_22 e c
example : tests check_85c95cf21135_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十三条（节选）　鼓励有关单位、组织和个人为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_011995cd4a72_23 : Rule := ⟨.encourage, "", none, "有关单位、组织和个人为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_011995cd4a72_23 (e : Evidence) (c : Claim) :
    review check_011995cd4a72_23 e c = .matchesText ↔ applies check_011995cd4a72_23 e c :=
  matches_iff check_011995cd4a72_23 e c
example : tests check_011995cd4a72_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第七条（节选）　鼓励和支持新闻媒体、社会组织等单位开展相关公益宣传。
鼓励与支持事项
-/
def check_a72f1bb9e6b2_7 : Rule := ⟨.both, "", none, "新闻媒体、社会组织等单位开展相关公益宣传"⟩
theorem rule_a72f1bb9e6b2_7 (e : Evidence) (c : Claim) :
    review check_a72f1bb9e6b2_7 e c = .matchesText ↔ applies check_a72f1bb9e6b2_7 e c :=
  matches_iff check_a72f1bb9e6b2_7 e c
example : tests check_a72f1bb9e6b2_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十五条（节选）　鼓励单位和个人将其所有的对国家和社会具有重要保存价值的档案向国家档案馆捐献。
鼓励事项
-/
def check_eba6ccc7c2d7_25 : Rule := ⟨.encourage, "", none, "单位和个人将其所有的对国家和社会具有重要保存价值的档案向国家档案馆捐献"⟩
theorem rule_eba6ccc7c2d7_25 (e : Evidence) (c : Claim) :
    review check_eba6ccc7c2d7_25 e c = .matchesText ↔ applies check_eba6ccc7c2d7_25 e c :=
  matches_iff check_eba6ccc7c2d7_25 e c
example : tests check_eba6ccc7c2d7_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十九条（节选）　鼓励配套建设雨水收集利用设施。
鼓励事项
-/
def check_b8f215997880_19 : Rule := ⟨.encourage, "", none, "配套建设雨水收集利用设施"⟩
theorem rule_b8f215997880_19 (e : Evidence) (c : Claim) :
    review check_b8f215997880_19 e c = .matchesText ↔ applies check_b8f215997880_19 e c :=
  matches_iff check_b8f215997880_19 e c
example : tests check_b8f215997880_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十二条（节选）　鼓励应用先进技术手段从事气候资源探测。
鼓励事项
-/
def check_bae668b900a5_12 : Rule := ⟨.encourage, "", none, "应用先进技术手段从事气候资源探测"⟩
theorem rule_bae668b900a5_12 (e : Evidence) (c : Claim) :
    review check_bae668b900a5_12 e c = .matchesText ↔ applies check_bae668b900a5_12 e c :=
  matches_iff check_bae668b900a5_12 e c
example : tests check_bae668b900a5_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第九条（节选）　鼓励和支持企业、其他组织以及个人开展和参与法治宣传教育。
鼓励与支持事项
-/
def check_413d8c4abd9b_9 : Rule := ⟨.both, "", none, "企业、其他组织以及个人开展和参与法治宣传教育"⟩
theorem rule_413d8c4abd9b_9 (e : Evidence) (c : Claim) :
    review check_413d8c4abd9b_9 e c = .matchesText ↔ applies check_413d8c4abd9b_9 e c :=
  matches_iff check_413d8c4abd9b_9 e c
example : tests check_413d8c4abd9b_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十四条（节选）　鼓励和支持企业事业单位、社会团体、其他组织以及个人通过公益捐赠、提供场地、志愿服务、文创开发等方式参与法治宣传教育。
鼓励与支持事项
-/
def check_413d8c4abd9b_24 : Rule := ⟨.both, "", none, "企业事业单位、社会团体、其他组织以及个人通过公益捐赠、提供场地、志愿服务、文创开发等方式参与法治宣传教育"⟩
theorem rule_413d8c4abd9b_24 (e : Evidence) (c : Claim) :
    review check_413d8c4abd9b_24 e c = .matchesText ↔ applies check_413d8c4abd9b_24 e c :=
  matches_iff check_413d8c4abd9b_24 e c
example : tests check_413d8c4abd9b_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二十五条（节选）　鼓励经营者购买单用途商业预付凭证履约保证保险。
鼓励事项
-/
def check_e832468b6ebf_25 : Rule := ⟨.encourage, "", none, "经营者购买单用途商业预付凭证履约保证保险"⟩
theorem rule_e832468b6ebf_25 (e : Evidence) (c : Claim) :
    review check_e832468b6ebf_25 e c = .matchesText ↔ applies check_e832468b6ebf_25 e c :=
  matches_iff check_e832468b6ebf_25 e c
example : tests check_e832468b6ebf_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十二条（节选）　鼓励互联网租赁自行车经营者采用免押金方式提供租赁服务。
鼓励事项
-/
def check_e832468b6ebf_42 : Rule := ⟨.encourage, "", none, "互联网租赁自行车经营者采用免押金方式提供租赁服务"⟩
theorem rule_e832468b6ebf_42 (e : Evidence) (c : Claim) :
    review check_e832468b6ebf_42 e c = .matchesText ↔ applies check_e832468b6ebf_42 e c :=
  matches_iff check_e832468b6ebf_42 e c
example : tests check_e832468b6ebf_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第七条（节选）　鼓励和支持社会力量开展消防志愿服务等公益活动。
鼓励与支持事项
-/
def check_7f6d626aee9b_7 : Rule := ⟨.both, "", none, "社会力量开展消防志愿服务等公益活动"⟩
theorem rule_7f6d626aee9b_7 (e : Evidence) (c : Claim) :
    review check_7f6d626aee9b_7 e c = .matchesText ↔ applies check_7f6d626aee9b_7 e c :=
  matches_iff check_7f6d626aee9b_7 e c
example : tests check_7f6d626aee9b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十一条（节选）　鼓励政府专职消防员参加各类职业技能培训。
鼓励事项
-/
def check_7f6d626aee9b_51 : Rule := ⟨.encourage, "", none, "政府专职消防员参加各类职业技能培训"⟩
theorem rule_7f6d626aee9b_51 (e : Evidence) (c : Claim) :
    review check_7f6d626aee9b_51 e c = .matchesText ↔ applies check_7f6d626aee9b_51 e c :=
  matches_iff check_7f6d626aee9b_51 e c
example : tests check_7f6d626aee9b_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十三条（节选）　鼓励志愿消防队组建单位为消防队员投保人身意外伤害保险。
鼓励事项
-/
def check_7f6d626aee9b_53 : Rule := ⟨.encourage, "", none, "志愿消防队组建单位为消防队员投保人身意外伤害保险"⟩
theorem rule_7f6d626aee9b_53 (e : Evidence) (c : Claim) :
    review check_7f6d626aee9b_53 e c = .matchesText ↔ applies check_7f6d626aee9b_53 e c :=
  matches_iff check_7f6d626aee9b_53 e c
example : tests check_7f6d626aee9b_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五十五条（节选）　鼓励渔业船舶所有者或者经营者为其从业人员办理渔业互助保险。
鼓励事项
-/
def check_aadfa7586b43_55 : Rule := ⟨.encourage, "", none, "渔业船舶所有者或者经营者为其从业人员办理渔业互助保险"⟩
theorem rule_aadfa7586b43_55 (e : Evidence) (c : Claim) :
    review check_aadfa7586b43_55 e c = .matchesText ↔ applies check_aadfa7586b43_55 e c :=
  matches_iff check_aadfa7586b43_55 e c
example : tests check_aadfa7586b43_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十四条（节选）　鼓励多种方式筹集建设、维护资金。
鼓励事项
-/
def check_eec7fa385f1c_34 : Rule := ⟨.encourage, "", none, "多种方式筹集建设、维护资金"⟩
theorem rule_eec7fa385f1c_34 (e : Evidence) (c : Claim) :
    review check_eec7fa385f1c_34 e c = .matchesText ↔ applies check_eec7fa385f1c_34 e c :=
  matches_iff check_eec7fa385f1c_34 e c
example : tests check_eec7fa385f1c_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十四条（节选）　鼓励单位和个人开展港口疏浚物资源化综合利用。
鼓励事项
-/
def check_abfd3a490c9c_14 : Rule := ⟨.encourage, "", none, "单位和个人开展港口疏浚物资源化综合利用"⟩
theorem rule_abfd3a490c9c_14 (e : Evidence) (c : Claim) :
    review check_abfd3a490c9c_14 e c = .matchesText ↔ applies check_abfd3a490c9c_14 e c :=
  matches_iff check_abfd3a490c9c_14 e c
example : tests check_abfd3a490c9c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十九条（节选）　鼓励和支持湿地技术人员、学校、科研机构、社会组织以及志愿者等开展湿地科普教育、现场教学、学术交流等活动；
鼓励与支持事项
-/
def check_a1e3bca57542_39 : Rule := ⟨.both, "", none, "湿地技术人员、学校、科研机构、社会组织以及志愿者等开展湿地科普教育、现场教学、学术交流等活动"⟩
theorem rule_a1e3bca57542_39 (e : Evidence) (c : Claim) :
    review check_a1e3bca57542_39 e c = .matchesText ↔ applies check_a1e3bca57542_39 e c :=
  matches_iff check_a1e3bca57542_39 e c
example : tests check_a1e3bca57542_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四条（节选）　鼓励国家工作人员、现役军人、科研院所和高等学校在读学生率先献血。
鼓励事项
-/
def check_f605177db084_4 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人、科研院所和高等学校在读学生率先献血"⟩
theorem rule_f605177db084_4 (e : Evidence) (c : Claim) :
    review check_f605177db084_4 e c = .matchesText ↔ applies check_f605177db084_4 e c :=
  matches_iff check_f605177db084_4 e c
example : tests check_f605177db084_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十七条（节选）　鼓励单位和个人对献血公益事业进行捐赠。
鼓励事项
-/
def check_f605177db084_17 : Rule := ⟨.encourage, "", none, "单位和个人对献血公益事业进行捐赠"⟩
theorem rule_f605177db084_17 (e : Evidence) (c : Claim) :
    review check_f605177db084_17 e c = .matchesText ↔ applies check_f605177db084_17 e c :=
  matches_iff check_f605177db084_17 e c
example : tests check_f605177db084_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十一条（节选）　支持品牌商贸企业通过直营连锁、加盟连锁等模式跨区域拓展。
支持事项
-/
def check_6271251644c5_21 : Rule := ⟨.support, "", none, "品牌商贸企业通过直营连锁、加盟连锁等模式跨区域拓展"⟩
theorem rule_6271251644c5_21 (e : Evidence) (c : Claim) :
    review check_6271251644c5_21 e c = .matchesText ↔ applies check_6271251644c5_21 e c :=
  matches_iff check_6271251644c5_21 e c
example : tests check_6271251644c5_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十七条（节选）　鼓励大中型载货低空航空器在异地货站驳运、航运物资补给中的应用；
鼓励事项
-/
def check_6271251644c5_37 : Rule := ⟨.encourage, "", none, "大中型载货低空航空器在异地货站驳运、航运物资补给中的应用"⟩
theorem rule_6271251644c5_37 (e : Evidence) (c : Claim) :
    review check_6271251644c5_37 e c = .matchesText ↔ applies check_6271251644c5_37 e c :=
  matches_iff check_6271251644c5_37 e c
example : tests check_6271251644c5_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第四十三条（节选）　鼓励和支持中小商贸物流企业专业化、精细化、特色化发展。
鼓励与支持事项
-/
def check_6271251644c5_43 : Rule := ⟨.both, "", none, "中小商贸物流企业专业化、精细化、特色化发展"⟩
theorem rule_6271251644c5_43 (e : Evidence) (c : Claim) :
    review check_6271251644c5_43 e c = .matchesText ↔ applies check_6271251644c5_43 e c :=
  matches_iff check_6271251644c5_43 e c
example : tests check_6271251644c5_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三十二条（节选）　鼓励和支持企业事业单位和其他生产经营者投保环境污染责任保险。
鼓励与支持事项
-/
def check_11bc839b1335_32 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者投保环境污染责任保险"⟩
theorem rule_11bc839b1335_32 (e : Evidence) (c : Claim) :
    review check_11bc839b1335_32 e c = .matchesText ↔ applies check_11bc839b1335_32 e c :=
  matches_iff check_11bc839b1335_32 e c
example : tests check_11bc839b1335_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第四十条（节选）　鼓励企业事业单位和其他生产经营者建设防治污染备用设施。
鼓励事项
-/
def check_11bc839b1335_40 : Rule := ⟨.encourage, "", none, "企业事业单位和其他生产经营者建设防治污染备用设施"⟩
theorem rule_11bc839b1335_40 (e : Evidence) (c : Claim) :
    review check_11bc839b1335_40 e c = .matchesText ↔ applies check_11bc839b1335_40 e c :=
  matches_iff check_11bc839b1335_40 e c
example : tests check_11bc839b1335_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第六条（节选）　鼓励民间资本按照国家有关规定参与电信设施的建设和维护。
鼓励事项
-/
def check_a9ba5b68939c_6 : Rule := ⟨.encourage, "", none, "民间资本按照国家有关规定参与电信设施的建设和维护"⟩
theorem rule_a9ba5b68939c_6 (e : Evidence) (c : Claim) :
    review check_a9ba5b68939c_6 e c = .matchesText ↔ applies check_a9ba5b68939c_6 e c :=
  matches_iff check_a9ba5b68939c_6 e c
example : tests check_a9ba5b68939c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_5929cc01053f_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧和不符合强制性国家标准的电动自行车"⟩
theorem rule_5929cc01053f_12 (e : Evidence) (c : Claim) :
    review check_5929cc01053f_12 e c = .matchesText ↔ applies check_5929cc01053f_12 e c :=
  matches_iff check_5929cc01053f_12 e c
example : tests check_5929cc01053f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十六条（节选）　鼓励电动自行车所有人投保电动自行车第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_5929cc01053f_36 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保电动自行车第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_5929cc01053f_36 (e : Evidence) (c : Claim) :
    review check_5929cc01053f_36 e c = .matchesText ↔ applies check_5929cc01053f_36 e c :=
  matches_iff check_5929cc01053f_36 e c
example : tests check_5929cc01053f_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十条（节选）　鼓励和支持雄安新区、中国（河北）自由贸易试验区在知识产权培育创造、质量提升、转化运用、服务开放以及跨境电子商务知识产权保护等方面先行先试和制度创新。
鼓励与支持事项
-/
def check_e6bc2931737d_10 : Rule := ⟨.both, "", none, "雄安新区、中国（河北）自由贸易试验区在知识产权培育创造、质量提升、转化运用、服务开放以及跨境电子商务知识产权保护等方面先行先试和制度创新"⟩
theorem rule_e6bc2931737d_10 (e : Evidence) (c : Claim) :
    review check_e6bc2931737d_10 e c = .matchesText ↔ applies check_e6bc2931737d_10 e c :=
  matches_iff check_e6bc2931737d_10 e c
example : tests check_e6bc2931737d_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五十六条（节选）　鼓励知识产权权利人运用公证手段保护自身权益；
鼓励事项
-/
def check_e6bc2931737d_56 : Rule := ⟨.encourage, "", none, "知识产权权利人运用公证手段保护自身权益"⟩
theorem rule_e6bc2931737d_56 (e : Evidence) (c : Claim) :
    review check_e6bc2931737d_56 e c = .matchesText ↔ applies check_e6bc2931737d_56 e c :=
  matches_iff check_e6bc2931737d_56 e c
example : tests check_e6bc2931737d_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五十八条（节选）　鼓励和支持企业、高等学校、科研机构引进、培养和使用知识产权人才；
鼓励与支持事项
-/
def check_e6bc2931737d_58 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构引进、培养和使用知识产权人才"⟩
theorem rule_e6bc2931737d_58 (e : Evidence) (c : Claim) :
    review check_e6bc2931737d_58 e c = .matchesText ↔ applies check_e6bc2931737d_58 e c :=
  matches_iff check_e6bc2931737d_58 e c
example : tests check_e6bc2931737d_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第九条（节选）　鼓励在各类教育和培训中开展社会公德、职业道德、家庭美德和个人品德教育。
鼓励事项
-/
def check_c80fa973b298_9 : Rule := ⟨.encourage, "", none, "在各类教育和培训中开展社会公德、职业道德、家庭美德和个人品德教育"⟩
theorem rule_c80fa973b298_9 (e : Evidence) (c : Claim) :
    review check_c80fa973b298_9 e c = .matchesText ↔ applies check_c80fa973b298_9 e c :=
  matches_iff check_c80fa973b298_9 e c
example : tests check_c80fa973b298_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十三条（节选）　鼓励、支持社区矫正对象自发参加公益活动。
鼓励与支持事项
-/
def check_6a4ee9848080_23 : Rule := ⟨.both, "", none, "社区矫正对象自发参加公益活动"⟩
theorem rule_6a4ee9848080_23 (e : Evidence) (c : Claim) :
    review check_6a4ee9848080_23 e c = .matchesText ↔ applies check_6a4ee9848080_23 e c :=
  matches_iff check_6a4ee9848080_23 e c
example : tests check_6a4ee9848080_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第十五条（节选）　鼓励居民委员会、村民委员会在村规民约中规定禁毒的内容。
鼓励事项
-/
def check_4797477adf6c_15 : Rule := ⟨.encourage, "", none, "居民委员会、村民委员会在村规民约中规定禁毒的内容"⟩
theorem rule_4797477adf6c_15 (e : Evidence) (c : Claim) :
    review check_4797477adf6c_15 e c = .matchesText ↔ applies check_4797477adf6c_15 e c :=
  matches_iff check_4797477adf6c_15 e c
example : tests check_4797477adf6c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十三条（节选）　鼓励和支持保险机构开展种业生产保险。
鼓励与支持事项
-/
def check_072129e34398_63 : Rule := ⟨.both, "", none, "保险机构开展种业生产保险"⟩
theorem rule_072129e34398_63 (e : Evidence) (c : Claim) :
    review check_072129e34398_63 e c = .matchesText ↔ applies check_072129e34398_63 e c :=
  matches_iff check_072129e34398_63 e c
example : tests check_072129e34398_63 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十四条（节选）　鼓励和支持有条件的优势种业企业申报和承担国家、本省有关科技计划和重点项目。
鼓励与支持事项
-/
def check_072129e34398_64 : Rule := ⟨.both, "", some "有条件的", "优势种业企业申报和承担国家、本省有关科技计划和重点项目"⟩
theorem rule_072129e34398_64 (e : Evidence) (c : Claim) :
    review check_072129e34398_64 e c = .matchesText ↔ applies check_072129e34398_64 e c :=
  matches_iff check_072129e34398_64 e c
example : tests check_072129e34398_64 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七条（节选）　鼓励社会力量依法设立科学技术奖励基金和奖项。
鼓励事项
-/
def check_cbd3cffa2f55_7 : Rule := ⟨.encourage, "", none, "社会力量依法设立科学技术奖励基金和奖项"⟩
theorem rule_cbd3cffa2f55_7 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_7 e c = .matchesText ↔ applies check_cbd3cffa2f55_7 e c :=
  matches_iff check_cbd3cffa2f55_7 e c
example : tests check_cbd3cffa2f55_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四十九条（节选）　鼓励企业设立科学技术研究开发机构。
鼓励事项
-/
def check_cbd3cffa2f55_49 : Rule := ⟨.encourage, "", none, "企业设立科学技术研究开发机构"⟩
theorem rule_cbd3cffa2f55_49 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_49 e c = .matchesText ↔ applies check_cbd3cffa2f55_49 e c :=
  matches_iff check_cbd3cffa2f55_49 e c
example : tests check_cbd3cffa2f55_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第五十七条（节选）　支持企业参与重大技术装备、重点新材料创新。
支持事项
-/
def check_cbd3cffa2f55_57 : Rule := ⟨.support, "", none, "企业参与重大技术装备、重点新材料创新"⟩
theorem rule_cbd3cffa2f55_57 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_57 e c = .matchesText ↔ applies check_cbd3cffa2f55_57 e c :=
  matches_iff check_cbd3cffa2f55_57 e c
example : tests check_cbd3cffa2f55_57 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十三条（节选）　鼓励社会力量举办各类科研机构。
鼓励事项
-/
def check_cbd3cffa2f55_63 : Rule := ⟨.encourage, "", none, "社会力量举办各类科研机构"⟩
theorem rule_cbd3cffa2f55_63 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_63 e c = .matchesText ↔ applies check_cbd3cffa2f55_63 e c :=
  matches_iff check_cbd3cffa2f55_63 e c
example : tests check_cbd3cffa2f55_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十九条（节选）　鼓励科学技术研究开发机构、高等院校和企业之间的科学技术人才双向流动。
鼓励事项
-/
def check_cbd3cffa2f55_69 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等院校和企业之间的科学技术人才双向流动"⟩
theorem rule_cbd3cffa2f55_69 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_69 e c = .matchesText ↔ applies check_cbd3cffa2f55_69 e c :=
  matches_iff check_cbd3cffa2f55_69 e c
example : tests check_cbd3cffa2f55_69 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七十三条（节选）　鼓励科学技术人员创办科技型企业。
鼓励事项
-/
def check_cbd3cffa2f55_73 : Rule := ⟨.encourage, "", none, "科学技术人员创办科技型企业"⟩
theorem rule_cbd3cffa2f55_73 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_73 e c = .matchesText ↔ applies check_cbd3cffa2f55_73 e c :=
  matches_iff check_cbd3cffa2f55_73 e c
example : tests check_cbd3cffa2f55_73 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第六条（节选）　鼓励公民为终身教育提供志愿服务。
鼓励事项
-/
def check_1b439d67e303_6 : Rule := ⟨.encourage, "", none, "公民为终身教育提供志愿服务"⟩
theorem rule_1b439d67e303_6 (e : Evidence) (c : Claim) :
    review check_1b439d67e303_6 e c = .matchesText ↔ applies check_1b439d67e303_6 e c :=
  matches_iff check_1b439d67e303_6 e c
example : tests check_1b439d67e303_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第五十三条（节选）　鼓励单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化。
鼓励事项
-/
def check_9227b2ae6c0c_53 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、认建、认养和自愿服务等形式参与绿化"⟩
theorem rule_9227b2ae6c0c_53 (e : Evidence) (c : Claim) :
    review check_9227b2ae6c0c_53 e c = .matchesText ↔ applies check_9227b2ae6c0c_53 e c :=
  matches_iff check_9227b2ae6c0c_53 e c
example : tests check_9227b2ae6c0c_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十三条（节选）　鼓励用人单位为职工办理补充养老保险和补充医疗保险。
鼓励事项
-/
def check_278e2a2c3dd0_23 : Rule := ⟨.encourage, "", none, "用人单位为职工办理补充养老保险和补充医疗保险"⟩
theorem rule_278e2a2c3dd0_23 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_23 e c = .matchesText ↔ applies check_278e2a2c3dd0_23 e c :=
  matches_iff check_278e2a2c3dd0_23 e c
example : tests check_278e2a2c3dd0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十八条（节选）　鼓励利用农村闲置的村集体土地、房屋、农家院等建设农村幸福院等养老服务设施。
鼓励事项
-/
def check_278e2a2c3dd0_28 : Rule := ⟨.encourage, "", none, "利用农村闲置的村集体土地、房屋、农家院等建设农村幸福院等养老服务设施"⟩
theorem rule_278e2a2c3dd0_28 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_28 e c = .matchesText ↔ applies check_278e2a2c3dd0_28 e c :=
  matches_iff check_278e2a2c3dd0_28 e c
example : tests check_278e2a2c3dd0_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三十七条（节选）　支持社区低龄老年志愿者开展与高龄老年人的结对关爱活动。
支持事项
-/
def check_278e2a2c3dd0_37 : Rule := ⟨.support, "", none, "社区低龄老年志愿者开展与高龄老年人的结对关爱活动"⟩
theorem rule_278e2a2c3dd0_37 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_37 e c = .matchesText ↔ applies check_278e2a2c3dd0_37 e c :=
  matches_iff check_278e2a2c3dd0_37 e c
example : tests check_278e2a2c3dd0_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第四十一条（节选）　鼓励对乘坐城市公共交通车辆的六十五周岁以上老年人给予免费优待；
鼓励事项
-/
def check_278e2a2c3dd0_41 : Rule := ⟨.encourage, "", none, "对乘坐城市公共交通车辆的六十五周岁以上老年人给予免费优待"⟩
theorem rule_278e2a2c3dd0_41 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_41 e c = .matchesText ↔ applies check_278e2a2c3dd0_41 e c :=
  matches_iff check_278e2a2c3dd0_41 e c
example : tests check_278e2a2c3dd0_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第四十二条（节选）　鼓励经营性文化体育单位为老年人优惠提供活动场地。
鼓励事项
-/
def check_278e2a2c3dd0_42 : Rule := ⟨.encourage, "", none, "经营性文化体育单位为老年人优惠提供活动场地"⟩
theorem rule_278e2a2c3dd0_42 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_42 e c = .matchesText ↔ applies check_278e2a2c3dd0_42 e c :=
  matches_iff check_278e2a2c3dd0_42 e c
example : tests check_278e2a2c3dd0_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第二十八条（节选）　鼓励设立出租汽车综合服务区和服务站。
鼓励事项
-/
def check_58bf283e4050_28 : Rule := ⟨.encourage, "", none, "设立出租汽车综合服务区和服务站"⟩
theorem rule_58bf283e4050_28 (e : Evidence) (c : Claim) :
    review check_58bf283e4050_28 e c = .matchesText ↔ applies check_58bf283e4050_28 e c :=
  matches_iff check_58bf283e4050_28 e c
example : tests check_58bf283e4050_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第四十条（节选）　鼓励道路货物运输站（场）经营者、货物运输代理经营者采用无车承运等方式发展货物运输。
鼓励事项
-/
def check_58bf283e4050_40 : Rule := ⟨.encourage, "", none, "道路货物运输站（场）经营者、货物运输代理经营者采用无车承运等方式发展货物运输"⟩
theorem rule_58bf283e4050_40 (e : Evidence) (c : Claim) :
    review check_58bf283e4050_40 e c = .matchesText ↔ applies check_58bf283e4050_40 e c :=
  matches_iff check_58bf283e4050_40 e c
example : tests check_58bf283e4050_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第七条（节选）　鼓励邮政企业、快递企业或者智能快件箱运营企业根据服务需要在上述场所设置智能末端服务设施。
鼓励事项
-/
def check_65ee4754b1f2_7 : Rule := ⟨.encourage, "", none, "邮政企业、快递企业或者智能快件箱运营企业根据服务需要在上述场所设置智能末端服务设施"⟩
theorem rule_65ee4754b1f2_7 (e : Evidence) (c : Claim) :
    review check_65ee4754b1f2_7 e c = .matchesText ↔ applies check_65ee4754b1f2_7 e c :=
  matches_iff check_65ee4754b1f2_7 e c
example : tests check_65ee4754b1f2_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十五条（节选）　鼓励在车站、机场、码头、公共交通工具、商业营业场所、公园、景区等公共场所开展长城公益宣传；
鼓励事项
-/
def check_ef59704e481b_45 : Rule := ⟨.encourage, "", none, "在车站、机场、码头、公共交通工具、商业营业场所、公园、景区等公共场所开展长城公益宣传"⟩
theorem rule_ef59704e481b_45 (e : Evidence) (c : Claim) :
    review check_ef59704e481b_45 e c = .matchesText ↔ applies check_ef59704e481b_45 e c :=
  matches_iff check_ef59704e481b_45 e c
example : tests check_ef59704e481b_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十七条（节选）　鼓励有条件的县对本行政区域内的天气变化情况、雨情水情进行跟踪监测和预测预判。
鼓励事项
-/
def check_959df57371de_17 : Rule := ⟨.encourage, "", some "有条件的", "县对本行政区域内的天气变化情况、雨情水情进行跟踪监测和预测预判"⟩
theorem rule_959df57371de_17 (e : Evidence) (c : Claim) :
    review check_959df57371de_17 e c = .matchesText ↔ applies check_959df57371de_17 e c :=
  matches_iff check_959df57371de_17 e c
example : tests check_959df57371de_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十五条（节选）　支持和鼓励社会组织、有关机构参与观护教育工作。
鼓励与支持事项
-/
def check_b7359f663cf3_25 : Rule := ⟨.both, "", none, "社会组织、有关机构参与观护教育工作"⟩
theorem rule_b7359f663cf3_25 (e : Evidence) (c : Claim) :
    review check_b7359f663cf3_25 e c = .matchesText ↔ applies check_b7359f663cf3_25 e c :=
  matches_iff check_b7359f663cf3_25 e c
example : tests check_b7359f663cf3_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第八条（节选）　鼓励符合风景名胜区设立条件的风景名胜资源所在地人民政府提出设立申请。
鼓励事项
-/
def check_f177ee929501_8 : Rule := ⟨.encourage, "", none, "符合风景名胜区设立条件的风景名胜资源所在地人民政府提出设立申请"⟩
theorem rule_f177ee929501_8 (e : Evidence) (c : Claim) :
    review check_f177ee929501_8 e c = .matchesText ↔ applies check_f177ee929501_8 e c :=
  matches_iff check_f177ee929501_8 e c
example : tests check_f177ee929501_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十一条（节选）　鼓励银行业金融机构加强与外部投资机构合作开展相关业务。
鼓励事项
-/
def check_c3cbbfd622d8_41 : Rule := ⟨.encourage, "", none, "银行业金融机构加强与外部投资机构合作开展相关业务"⟩
theorem rule_c3cbbfd622d8_41 (e : Evidence) (c : Claim) :
    review check_c3cbbfd622d8_41 e c = .matchesText ↔ applies check_c3cbbfd622d8_41 e c :=
  matches_iff check_c3cbbfd622d8_41 e c
example : tests check_c3cbbfd622d8_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十六条（节选）　鼓励支持采取退养等还湖还湿措施保护和恢复湿地。
鼓励与支持事项
-/
def check_98953e5f8e97_36 : Rule := ⟨.both, "", none, "采取退养等还湖还湿措施保护和恢复湿地"⟩
theorem rule_98953e5f8e97_36 (e : Evidence) (c : Claim) :
    review check_98953e5f8e97_36 e c = .matchesText ↔ applies check_98953e5f8e97_36 e c :=
  matches_iff check_98953e5f8e97_36 e c
example : tests check_98953e5f8e97_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
