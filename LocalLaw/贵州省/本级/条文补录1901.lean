import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十三条（节选）　鼓励支持高等院校、科研机构和企业搭建研究开发和转化实施平台，建立专利转移机制，推进专利开发运用。
政策表述与事项
-/
def check_51601a62dbff_13 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和企业搭建研究开发和转化实施平台，建立专利转移机制，推进专利开发运用"⟩
theorem rule_51601a62dbff_13 (e : Evidence) (cs : List Claim) :
    review check_51601a62dbff_13 e cs = .matchesText ↔ applies check_51601a62dbff_13 e cs :=
  matches_iff check_51601a62dbff_13 e cs
example : tests check_51601a62dbff_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十四条（节选）　鼓励支持企业事业单位运用专利参与国际标准、国家标准、行业标准或者地方标准的制定，对纳入标准的专利给予扶持和奖励。
政策表述与事项
-/
def check_51601a62dbff_14 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位运用专利参与国际标准、国家标准、行业标准或者地方标准的制定，对纳入标准的专利给予扶持和奖励"⟩
theorem rule_51601a62dbff_14 (e : Evidence) (cs : List Claim) :
    review check_51601a62dbff_14 e cs = .matchesText ↔ applies check_51601a62dbff_14 e cs :=
  matches_iff check_51601a62dbff_14 e cs
example : tests check_51601a62dbff_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十五条（节选）　鼓励拥有关联专利的单位和个人建立专利联盟，促进专利资源的充分运用。
政策表述与事项
-/
def check_51601a62dbff_15 : Rule := ⟨"", [.encourage], .none, "拥有关联专利的单位和个人建立专利联盟，促进专利资源的充分运用"⟩
theorem rule_51601a62dbff_15 (e : Evidence) (cs : List Claim) :
    review check_51601a62dbff_15 e cs = .matchesText ↔ applies check_51601a62dbff_15 e cs :=
  matches_iff check_51601a62dbff_15 e cs
example : tests check_51601a62dbff_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十三条（节选）　鼓励有条件的地区设立公益性专利维权援助机构，开展专利维权援助服务，重点援助、扶持困难人员和中小企业，实现维权援助的公益化、专业化、规范化。
政策表述与资格
-/
def check_51601a62dbff_33 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区设立公益性专利维权援助机构，开展专利维权援助服务，重点援助、扶持困难人员和中小企业，实现维权援助的公益化、专业化、规范化"⟩
theorem rule_51601a62dbff_33 (e : Evidence) (cs : List Claim) :
    review check_51601a62dbff_33 e cs = .matchesText ↔ applies check_51601a62dbff_33 e cs :=
  matches_iff check_51601a62dbff_33 e cs
example : tests check_51601a62dbff_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三十二条（节选）　支持大型企业与产业链上下游中小企业组建创新联合体，开展产业链共性技术研发和核心技术攻关，构建大型企业和中小企业协同创新、资源共享、融合发展的产业生态。
政策表述与事项
-/
def check_65b7053ef4fc_32 : Rule := ⟨"", [.support], .none, "大型企业与产业链上下游中小企业组建创新联合体，开展产业链共性技术研发和核心技术攻关，构建大型企业和中小企业协同创新、资源共享、融合发展的产业生态"⟩
theorem rule_65b7053ef4fc_32 (e : Evidence) (cs : List Claim) :
    review check_65b7053ef4fc_32 e cs = .matchesText ↔ applies check_65b7053ef4fc_32 e cs :=
  matches_iff check_65b7053ef4fc_32 e cs
example : tests check_65b7053ef4fc_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三十九条（节选）　支持职业院校、技工院校与中小企业开展合作办学，为中小企业培养专业技术、技能应用等方面人才。
政策表述与事项
-/
def check_65b7053ef4fc_39 : Rule := ⟨"", [.support], .none, "职业院校、技工院校与中小企业开展合作办学，为中小企业培养专业技术、技能应用等方面人才"⟩
theorem rule_65b7053ef4fc_39 (e : Evidence) (cs : List Claim) :
    review check_65b7053ef4fc_39 e cs = .matchesText ↔ applies check_65b7053ef4fc_39 e cs :=
  matches_iff check_65b7053ef4fc_39 e cs
example : tests check_65b7053ef4fc_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第八条（节选）　鼓励村（居）民委员会、社会组织、环保志愿者等开展多种形式的乌江流域保护宣传活动，营造乌江流域保护的良好社会氛围。
政策表述与事项
-/
def check_560d0390d2af_8 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会、社会组织、环保志愿者等开展多种形式的乌江流域保护宣传活动，营造乌江流域保护的良好社会氛围"⟩
theorem rule_560d0390d2af_8 (e : Evidence) (cs : List Claim) :
    review check_560d0390d2af_8 e cs = .matchesText ↔ applies check_560d0390d2af_8 e cs :=
  matches_iff check_560d0390d2af_8 e cs
example : tests check_560d0390d2af_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七十四条（节选）　支持符合法律规定的社会组织对乌江流域内发生的污染环境、破坏生态、损害社会公共利益等行为，向人民法院提起公益诉讼。
政策表述与事项
-/
def check_560d0390d2af_74 : Rule := ⟨"", [.support], .none, "符合法律规定的社会组织对乌江流域内发生的污染环境、破坏生态、损害社会公共利益等行为，向人民法院提起公益诉讼"⟩
theorem rule_560d0390d2af_74 (e : Evidence) (cs : List Claim) :
    review check_560d0390d2af_74 e cs = .matchesText ↔ applies check_560d0390d2af_74 e cs :=
  matches_iff check_560d0390d2af_74 e cs
example : tests check_560d0390d2af_74 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十八条（节选）　鼓励农村集体经济组织及其成员通过自营、出租或者租金入股等方式，盘活利用合法闲置住宅，发展民宿、农家乐、乡村电子商务等乡村产业。
政策表述与事项
-/
def check_3d4c7a530326_28 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员通过自营、出租或者租金入股等方式，盘活利用合法闲置住宅，发展民宿、农家乐、乡村电子商务等乡村产业"⟩
theorem rule_3d4c7a530326_28 (e : Evidence) (cs : List Claim) :
    review check_3d4c7a530326_28 e cs = .matchesText ↔ applies check_3d4c7a530326_28 e cs :=
  matches_iff check_3d4c7a530326_28 e cs
example : tests check_3d4c7a530326_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十二条（节选）　支持事业单位专业技术人员按规定到乡村企业挂职、兼职或者在职创办涉农企业，带动农民创业创新。
政策表述与事项
-/
def check_3d4c7a530326_32 : Rule := ⟨"", [.support], .none, "事业单位专业技术人员按规定到乡村企业挂职、兼职或者在职创办涉农企业，带动农民创业创新"⟩
theorem rule_3d4c7a530326_32 (e : Evidence) (cs : List Claim) :
    review check_3d4c7a530326_32 e cs = .matchesText ↔ applies check_3d4c7a530326_32 e cs :=
  matches_iff check_3d4c7a530326_32 e cs
example : tests check_3d4c7a530326_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十三条（节选）　县级以上人民政府鼓励人力资源服务机构承担公益性就业服务项目，并按照规定给予补贴。
政策表述与事项
-/
def check_2b19ec6605ac_13 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "人力资源服务机构承担公益性就业服务项目，并按照规定给予补贴"⟩
theorem rule_2b19ec6605ac_13 (e : Evidence) (cs : List Claim) :
    review check_2b19ec6605ac_13 e cs = .matchesText ↔ applies check_2b19ec6605ac_13 e cs :=
  matches_iff check_2b19ec6605ac_13 e cs
example : tests check_2b19ec6605ac_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十条（节选）　倡导公民、法人和其他组织优先选择人民调解解决民间纠纷。
政策表述与事项
-/
def check_b073536c1d8f_10 : Rule := ⟨"", [.advocate], .none, "公民、法人和其他组织优先选择人民调解解决民间纠纷"⟩
theorem rule_b073536c1d8f_10 (e : Evidence) (cs : List Claim) :
    review check_b073536c1d8f_10 e cs = .matchesText ↔ applies check_b073536c1d8f_10 e cs :=
  matches_iff check_b073536c1d8f_10 e cs
example : tests check_b073536c1d8f_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十一条（节选）　支持市州、县级人民政府政务服务管理机构根据经济社会发展需要，推进劳务对接、社会保险、养老服务、公积金、市场主体登记注册等领域跨省政务服务协作。
政策表述与事项
-/
def check_dfdc5c01499e_41 : Rule := ⟨"", [.support], .none, "市州、县级人民政府政务服务管理机构根据经济社会发展需要，推进劳务对接、社会保险、养老服务、公积金、市场主体登记注册等领域跨省政务服务协作"⟩
theorem rule_dfdc5c01499e_41 (e : Evidence) (cs : List Claim) :
    review check_dfdc5c01499e_41 e cs = .matchesText ↔ applies check_dfdc5c01499e_41 e cs :=
  matches_iff check_dfdc5c01499e_41 e cs
example : tests check_dfdc5c01499e_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第五十四条（节选）　鼓励和支持高等学校、科研院所、行业协会商会等面向企业家开展政策法规、管理知识、科技创新等培训，增强企业家发现机会、整合资源、创造价值、回馈社会的能力。
政策表述与事项
-/
def check_dfdc5c01499e_54 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所、行业协会商会等面向企业家开展政策法规、管理知识、科技创新等培训，增强企业家发现机会、整合资源、创造价值、回馈社会的能力"⟩
theorem rule_dfdc5c01499e_54 (e : Evidence) (cs : List Claim) :
    review check_dfdc5c01499e_54 e cs = .matchesText ↔ applies check_dfdc5c01499e_54 e cs :=
  matches_iff check_dfdc5c01499e_54 e cs
example : tests check_dfdc5c01499e_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十一条（节选）　鼓励支持金融机构、社会力量参与优秀民族文化传承发展和优秀民族文化资源开发利用，依法保障其合法权益。
政策表述与事项
-/
def check_e4d9db9a20ae_31 : Rule := ⟨"", [.encourage, .support], .none, "金融机构、社会力量参与优秀民族文化传承发展和优秀民族文化资源开发利用，依法保障其合法权益"⟩
theorem rule_e4d9db9a20ae_31 (e : Evidence) (cs : List Claim) :
    review check_e4d9db9a20ae_31 e cs = .matchesText ↔ applies check_e4d9db9a20ae_31 e cs :=
  matches_iff check_e4d9db9a20ae_31 e cs
example : tests check_e4d9db9a20ae_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十五条（节选）　鼓励支持城镇商业区、旅游景区以及民族地区建设优秀民族文化风情街区，集民族建筑、民族风情、文艺表演、餐饮美食、文化娱乐和民族特色商业等于一体，开展民族风情展示、休闲娱乐、旅游服务、产品营销、特色餐饮等经营活动。
政策表述与事项
-/
def check_e4d9db9a20ae_35 : Rule := ⟨"", [.encourage, .support], .none, "城镇商业区、旅游景区以及民族地区建设优秀民族文化风情街区，集民族建筑、民族风情、文艺表演、餐饮美食、文化娱乐和民族特色商业等于一体，开展民族风情展示、休闲娱乐、旅游服务、产品营销、特色餐饮等经营活动"⟩
theorem rule_e4d9db9a20ae_35 (e : Evidence) (cs : List Claim) :
    review check_e4d9db9a20ae_35 e cs = .matchesText ↔ applies check_e4d9db9a20ae_35 e cs :=
  matches_iff check_e4d9db9a20ae_35 e cs
example : tests check_e4d9db9a20ae_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十七条（节选）　鼓励支持单位和个人运用现代理念、技术、手段、方法等，对民族建筑、医药、服饰、酿造、饮食、音乐、舞蹈、工艺品等优秀民族文化资源进行升级改造，提高优秀民族文化产业、产品、技艺的市场占有率、竞争力。
政策表述与事项
-/
def check_e4d9db9a20ae_37 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人运用现代理念、技术、手段、方法等，对民族建筑、医药、服饰、酿造、饮食、音乐、舞蹈、工艺品等优秀民族文化资源进行升级改造，提高优秀民族文化产业、产品、技艺的市场占有率、竞争力"⟩
theorem rule_e4d9db9a20ae_37 (e : Evidence) (cs : List Claim) :
    review check_e4d9db9a20ae_37 e cs = .matchesText ↔ applies check_e4d9db9a20ae_37 e cs :=
  matches_iff check_e4d9db9a20ae_37 e cs
example : tests check_e4d9db9a20ae_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十九条（节选）　鼓励支持单位和个人依法设立民族文化团体，从事优秀民族文化传承、研究、宣传、表演、交流合作等活动。
政策表述与事项
-/
def check_e4d9db9a20ae_39 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人依法设立民族文化团体，从事优秀民族文化传承、研究、宣传、表演、交流合作等活动"⟩
theorem rule_e4d9db9a20ae_39 (e : Evidence) (cs : List Claim) :
    review check_e4d9db9a20ae_39 e cs = .matchesText ↔ applies check_e4d9db9a20ae_39 e cs :=
  matches_iff check_e4d9db9a20ae_39 e cs
example : tests check_e4d9db9a20ae_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第七条（节选）　鼓励新闻媒体积极宣传传统村落及其保护和发展工作，增强全民保护和发展传统村落意识。
政策表述与事项
-/
def check_bc7c48a1e45f_7 : Rule := ⟨"", [.encourage], .none, "新闻媒体积极宣传传统村落及其保护和发展工作，增强全民保护和发展传统村落意识"⟩
theorem rule_bc7c48a1e45f_7 (e : Evidence) (cs : List Claim) :
    review check_bc7c48a1e45f_7 e cs = .matchesText ↔ applies check_bc7c48a1e45f_7 e cs :=
  matches_iff check_bc7c48a1e45f_7 e cs
example : tests check_bc7c48a1e45f_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第三十二条（节选）　县级以上人民政府鼓励和支持企业、高等学校、科研机构、体育组织加大研发投入，采用新技术、新工艺、新材料，促进体育用品制造业创新发展。
政策表述与事项
-/
def check_c455b91e5b79_32 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "企业、高等学校、科研机构、体育组织加大研发投入，采用新技术、新工艺、新材料，促进体育用品制造业创新发展"⟩
theorem rule_c455b91e5b79_32 (e : Evidence) (cs : List Claim) :
    review check_c455b91e5b79_32 e cs = .matchesText ↔ applies check_c455b91e5b79_32 e cs :=
  matches_iff check_c455b91e5b79_32 e cs
example : tests check_c455b91e5b79_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第三十五条（节选）　鼓励和引导企业事业单位、社会组织和个人依法举办具有地方特色的体育赛事活动。
政策表述与事项
-/
def check_c455b91e5b79_35 : Rule := ⟨"", [.encourage, .guide], .none, "企业事业单位、社会组织和个人依法举办具有地方特色的体育赛事活动"⟩
theorem rule_c455b91e5b79_35 (e : Evidence) (cs : List Claim) :
    review check_c455b91e5b79_35 e cs = .matchesText ↔ applies check_c455b91e5b79_35 e cs :=
  matches_iff check_c455b91e5b79_35 e cs
example : tests check_c455b91e5b79_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第三十八条（节选）　鼓励有条件的高等学校设置体育产业相关专业，开展校企合作，加强职业教育和培训，培养体育产业专业人才，形成有效支撑体育产业发展的人才队伍。
政策表述与资格
-/
def check_c455b91e5b79_38 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校设置体育产业相关专业，开展校企合作，加强职业教育和培训，培养体育产业专业人才，形成有效支撑体育产业发展的人才队伍"⟩
theorem rule_c455b91e5b79_38 (e : Evidence) (cs : List Claim) :
    review check_c455b91e5b79_38 e cs = .matchesText ↔ applies check_c455b91e5b79_38 e cs :=
  matches_iff check_c455b91e5b79_38 e cs
example : tests check_c455b91e5b79_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四十一条（节选）　鼓励和支持因地制宜发展山地骑行、山地越野跑、攀岩等山地户外运动和龙舟、独竹漂、陀螺、赛马等民族、民间、民俗传统体育项目，推动山地民族特色体育项目的普及与发展。
政策表述与事项
-/
def check_c455b91e5b79_41 : Rule := ⟨"", [.encourage, .support], .none, "因地制宜发展山地骑行、山地越野跑、攀岩等山地户外运动和龙舟、独竹漂、陀螺、赛马等民族、民间、民俗传统体育项目，推动山地民族特色体育项目的普及与发展"⟩
theorem rule_c455b91e5b79_41 (e : Evidence) (cs : List Claim) :
    review check_c455b91e5b79_41 e cs = .matchesText ↔ applies check_c455b91e5b79_41 e cs :=
  matches_iff check_c455b91e5b79_41 e cs
example : tests check_c455b91e5b79_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第五十一条（节选）　鼓励引进国内外高水平运动员、教练员、裁判员等体育专业人才，以及体育产业、体育科研、运动医学等领域专业人才。
政策表述与事项
-/
def check_c455b91e5b79_51 : Rule := ⟨"", [.encourage], .none, "引进国内外高水平运动员、教练员、裁判员等体育专业人才，以及体育产业、体育科研、运动医学等领域专业人才"⟩
theorem rule_c455b91e5b79_51 (e : Evidence) (cs : List Claim) :
    review check_c455b91e5b79_51 e cs = .matchesText ↔ applies check_c455b91e5b79_51 e cs :=
  matches_iff check_c455b91e5b79_51 e cs
example : tests check_c455b91e5b79_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十五条（节选）　鼓励和支持企业与研究开发机构、高等院校及其他组织，根据产业和区域发展需要，共同建设研发平台，开展技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等活动。
政策表述与事项
-/
def check_cbe903034ad2_25 : Rule := ⟨"", [.encourage, .support], .none, "企业与研究开发机构、高等院校及其他组织，根据产业和区域发展需要，共同建设研发平台，开展技术集成、共性技术研究开发、中间试验和工业性试验、科技成果系统化和工程化开发、技术推广与示范等活动"⟩
theorem rule_cbe903034ad2_25 (e : Evidence) (cs : List Claim) :
    review check_cbe903034ad2_25 e cs = .matchesText ↔ applies check_cbe903034ad2_25 e cs :=
  matches_iff check_cbe903034ad2_25 e cs
example : tests check_cbe903034ad2_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十六条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等激励方式与研究开发机构、高等院校科技人员开展科技成果转化。
政策表述与事项
-/
def check_cbe903034ad2_26 : Rule := ⟨"", [.encourage], .none, "企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等激励方式与研究开发机构、高等院校科技人员开展科技成果转化"⟩
theorem rule_cbe903034ad2_26 (e : Evidence) (cs : List Claim) :
    review check_cbe903034ad2_26 e cs = .matchesText ↔ applies check_cbe903034ad2_26 e cs :=
  matches_iff check_cbe903034ad2_26 e cs
example : tests check_cbe903034ad2_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第五条（节选）　鼓励和支持保健用品生产企业研究开发产品，促进企业创新，提高产品质量，积极推进保健用品生产质量管理规范认证。
政策表述与事项
-/
def check_a61d605622df_5 : Rule := ⟨"", [.encourage, .support], .none, "保健用品生产企业研究开发产品，促进企业创新，提高产品质量，积极推进保健用品生产质量管理规范认证"⟩
theorem rule_a61d605622df_5 (e : Evidence) (cs : List Claim) :
    review check_a61d605622df_5 e cs = .matchesText ↔ applies check_a61d605622df_5 e cs :=
  matches_iff check_a61d605622df_5 e cs
example : tests check_a61d605622df_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第七条（节选）　鼓励和支持信息化研究、信息技术相关人才的培养和引进，加强各种信息化知识和技能普及。
政策表述与事项
-/
def check_ad01ba2e01b0_7 : Rule := ⟨"", [.encourage, .support], .none, "信息化研究、信息技术相关人才的培养和引进，加强各种信息化知识和技能普及"⟩
theorem rule_ad01ba2e01b0_7 (e : Evidence) (cs : List Claim) :
    review check_ad01ba2e01b0_7 e cs = .matchesText ↔ applies check_ad01ba2e01b0_7 e cs :=
  matches_iff check_ad01ba2e01b0_7 e cs
example : tests check_ad01ba2e01b0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十一条（节选）　鼓励和支持信息技术人才的培养和使用，扶持信息技术社会培训机构发展，推动政府、企业、高等院校及社会培训机构的交流合作，推动人才培养与企业人才需求紧密结合，提高人才培养的针对性和适用性。
政策表述与事项
-/
def check_ad01ba2e01b0_31 : Rule := ⟨"", [.encourage, .support], .none, "信息技术人才的培养和使用，扶持信息技术社会培训机构发展，推动政府、企业、高等院校及社会培训机构的交流合作，推动人才培养与企业人才需求紧密结合，提高人才培养的针对性和适用性"⟩
theorem rule_ad01ba2e01b0_31 (e : Evidence) (cs : List Claim) :
    review check_ad01ba2e01b0_31 e cs = .matchesText ↔ applies check_ad01ba2e01b0_31 e cs :=
  matches_iff check_ad01ba2e01b0_31 e cs
example : tests check_ad01ba2e01b0_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第六条（节选）　鼓励和支持大数据、互联网、人工智能等相关信息技术的开发应用，促进全民阅读平台建设，实现资源共享。
政策表述与事项
-/
def check_7fc973665ef2_6 : Rule := ⟨"", [.encourage, .support], .none, "大数据、互联网、人工智能等相关信息技术的开发应用，促进全民阅读平台建设，实现资源共享"⟩
theorem rule_7fc973665ef2_6 (e : Evidence) (cs : List Claim) :
    review check_7fc973665ef2_6 e cs = .matchesText ↔ applies check_7fc973665ef2_6 e cs :=
  matches_iff check_7fc973665ef2_6 e cs
example : tests check_7fc973665ef2_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十九条（节选）　鼓励公共图书馆联合社区书屋、农家书屋、职工书屋、实体书店、学校图书馆、科研机构图书馆及其他类型图书馆开展全民阅读活动，实现阅读资源共享。
政策表述与事项
-/
def check_7fc973665ef2_29 : Rule := ⟨"", [.encourage], .none, "公共图书馆联合社区书屋、农家书屋、职工书屋、实体书店、学校图书馆、科研机构图书馆及其他类型图书馆开展全民阅读活动，实现阅读资源共享"⟩
theorem rule_7fc973665ef2_29 (e : Evidence) (cs : List Claim) :
    review check_7fc973665ef2_29 e cs = .matchesText ↔ applies check_7fc973665ef2_29 e cs :=
  matches_iff check_7fc973665ef2_29 e cs
example : tests check_7fc973665ef2_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十二条（节选）　鼓励和支持创新管理体制机制，促进公共图书馆服务社会化发展。
政策表述与事项
-/
def check_3b1abaed1961_42 : Rule := ⟨"", [.encourage, .support], .none, "创新管理体制机制，促进公共图书馆服务社会化发展"⟩
theorem rule_3b1abaed1961_42 (e : Evidence) (cs : List Claim) :
    review check_3b1abaed1961_42 e cs = .matchesText ↔ applies check_3b1abaed1961_42 e cs :=
  matches_iff check_3b1abaed1961_42 e cs
example : tests check_3b1abaed1961_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十二条（节选）　鼓励和支持社会力量参与公共文化服务，培育相关社会组织和规范其公共文化服务行为。
政策表述与事项
-/
def check_9e8339ab0789_12 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与公共文化服务，培育相关社会组织和规范其公共文化服务行为"⟩
theorem rule_9e8339ab0789_12 (e : Evidence) (cs : List Claim) :
    review check_9e8339ab0789_12 e cs = .matchesText ↔ applies check_9e8339ab0789_12 e cs :=
  matches_iff check_9e8339ab0789_12 e cs
example : tests check_9e8339ab0789_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十九条（节选）　鼓励和支持通过文化展演、竞技比赛等方式，利用铜鼓坪、鼓楼、芦笙场、风雨桥、乡村戏台等传统文化空间开展公共文化服务活动，促进优秀传统文化的传承和传播。
政策表述与方式
-/
def check_9e8339ab0789_19 : Rule := ⟨"", [.encourage, .support], .method "通过文化展演、竞技比赛等方式", "利用铜鼓坪、鼓楼、芦笙场、风雨桥、乡村戏台等传统文化空间开展公共文化服务活动，促进优秀传统文化的传承和传播"⟩
theorem rule_9e8339ab0789_19 (e : Evidence) (cs : List Claim) :
    review check_9e8339ab0789_19 e cs = .matchesText ↔ applies check_9e8339ab0789_19 e cs :=
  matches_iff check_9e8339ab0789_19 e cs
example : tests check_9e8339ab0789_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第三十二条（节选）　鼓励和支持机关、学校和其他企业事业单位的文化体育设施向公众有序开放，探索共建共享模式，并在设施维修、管理以及意外伤害保险等方面给予相应经费补助。
政策表述与事项
-/
def check_9e8339ab0789_32 : Rule := ⟨"", [.encourage, .support], .none, "机关、学校和其他企业事业单位的文化体育设施向公众有序开放，探索共建共享模式，并在设施维修、管理以及意外伤害保险等方面给予相应经费补助"⟩
theorem rule_9e8339ab0789_32 (e : Evidence) (cs : List Claim) :
    review check_9e8339ab0789_32 e cs = .matchesText ↔ applies check_9e8339ab0789_32 e cs :=
  matches_iff check_9e8339ab0789_32 e cs
example : tests check_9e8339ab0789_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第四十八条（节选）　鼓励和支持公共文化机构、高等院校、科研机构、科技企业合作开展研究，促进现代科技成果在公共文化服务领域的运用，提高公共文化服务质量。
政策表述与事项
-/
def check_9e8339ab0789_48 : Rule := ⟨"", [.encourage, .support], .none, "公共文化机构、高等院校、科研机构、科技企业合作开展研究，促进现代科技成果在公共文化服务领域的运用，提高公共文化服务质量"⟩
theorem rule_9e8339ab0789_48 (e : Evidence) (cs : List Claim) :
    review check_9e8339ab0789_48 e cs = .matchesText ↔ applies check_9e8339ab0789_48 e cs :=
  matches_iff check_9e8339ab0789_48 e cs
example : tests check_9e8339ab0789_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五十一条（节选）　鼓励创新公共文化设施管理模式，探索开展公共文化设施社会化运营试点，吸引社会组织和企业依法参与公共文化设施的运营。
政策表述与事项
-/
def check_9e8339ab0789_51 : Rule := ⟨"", [.encourage], .none, "创新公共文化设施管理模式，探索开展公共文化设施社会化运营试点，吸引社会组织和企业依法参与公共文化设施的运营"⟩
theorem rule_9e8339ab0789_51 (e : Evidence) (cs : List Claim) :
    review check_9e8339ab0789_51 e cs = .matchesText ↔ applies check_9e8339ab0789_51 e cs :=
  matches_iff check_9e8339ab0789_51 e cs
example : tests check_9e8339ab0789_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十一条（节选）　鼓励和支持社会力量通过多种方式提供养老服务，提升自然人、法人等市场主体活力，形成开放、竞争、公平、有序的养老服务市场。
政策表述与事项
-/
def check_452161a4cf5b_11 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过多种方式提供养老服务，提升自然人、法人等市场主体活力，形成开放、竞争、公平、有序的养老服务市场"⟩
theorem rule_452161a4cf5b_11 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_11 e cs = .matchesText ↔ applies check_452161a4cf5b_11 e cs :=
  matches_iff check_452161a4cf5b_11 e cs
example : tests check_452161a4cf5b_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十条（节选）　鼓励居家社区养老服务组织通过投资新建、购买房屋、利用自有房屋、租赁场地等方式建设或者获得养老服务设施，依法设立服务网点，为社区老年人提供养老服务。
政策表述与事项
-/
def check_452161a4cf5b_30 : Rule := ⟨"", [.encourage], .none, "居家社区养老服务组织通过投资新建、购买房屋、利用自有房屋、租赁场地等方式建设或者获得养老服务设施，依法设立服务网点，为社区老年人提供养老服务"⟩
theorem rule_452161a4cf5b_30 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_30 e cs = .matchesText ↔ applies check_452161a4cf5b_30 e cs :=
  matches_iff check_452161a4cf5b_30 e cs
example : tests check_452161a4cf5b_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十四条（节选）　鼓励物业服务企业按照有关规定，将小区闲置或者低效使用的房屋和设施改造用于居家社区养老服务。
政策表述与事项
-/
def check_452161a4cf5b_34 : Rule := ⟨"", [.encourage], .none, "物业服务企业按照有关规定，将小区闲置或者低效使用的房屋和设施改造用于居家社区养老服务"⟩
theorem rule_452161a4cf5b_34 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_34 e cs = .matchesText ↔ applies check_452161a4cf5b_34 e cs :=
  matches_iff check_452161a4cf5b_34 e cs
example : tests check_452161a4cf5b_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十五条（节选）　鼓励物业服务企业因地制宜开办老年餐桌，提供文体健康指导、高龄独居老年人安全预警等服务。
政策表述与事项
-/
def check_452161a4cf5b_35 : Rule := ⟨"", [.encourage], .none, "物业服务企业因地制宜开办老年餐桌，提供文体健康指导、高龄独居老年人安全预警等服务"⟩
theorem rule_452161a4cf5b_35 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_35 e cs = .matchesText ↔ applies check_452161a4cf5b_35 e cs :=
  matches_iff check_452161a4cf5b_35 e cs
example : tests check_452161a4cf5b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十六条（节选）　鼓励发展产教融合型家政服务企业，通过现代学徒制、订单培养等方式，培训具备养老护理能力的家政员，参与居家社区养老服务。
政策表述与事项
-/
def check_452161a4cf5b_36 : Rule := ⟨"", [.encourage], .none, "发展产教融合型家政服务企业，通过现代学徒制、订单培养等方式，培训具备养老护理能力的家政员，参与居家社区养老服务"⟩
theorem rule_452161a4cf5b_36 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_36 e cs = .matchesText ↔ applies check_452161a4cf5b_36 e cs :=
  matches_iff check_452161a4cf5b_36 e cs
example : tests check_452161a4cf5b_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十八条（节选）　鼓励、支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡低龄健康老年人帮助高龄、独居、失能（失智）、计划生育特殊家庭等老年人。
政策表述与事项
-/
def check_452161a4cf5b_38 : Rule := ⟨"", [.encourage, .support], .none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡低龄健康老年人帮助高龄、独居、失能（失智）、计划生育特殊家庭等老年人"⟩
theorem rule_452161a4cf5b_38 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_38 e cs = .matchesText ↔ applies check_452161a4cf5b_38 e cs :=
  matches_iff check_452161a4cf5b_38 e cs
example : tests check_452161a4cf5b_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十九条（节选）　鼓励村（居）民委员会、老年协会等组织利用农村幸福院等养老设施开展养老服务工作，为农村老年人提供助餐、助医、文化娱乐等服务。
政策表述与事项
-/
def check_452161a4cf5b_39 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会、老年协会等组织利用农村幸福院等养老设施开展养老服务工作，为农村老年人提供助餐、助医、文化娱乐等服务"⟩
theorem rule_452161a4cf5b_39 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_39 e cs = .matchesText ↔ applies check_452161a4cf5b_39 e cs :=
  matches_iff check_452161a4cf5b_39 e cs
example : tests check_452161a4cf5b_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十六条（节选）　鼓励和支持公立中医院以品牌、技术、人才、管理等优势资源与民政部门以及社会资本等开展合作，新建、托管、协作举办非营利性医养结合机构，具体办法由省人民政府规定。
政策表述与事项
-/
def check_452161a4cf5b_56 : Rule := ⟨"", [.encourage, .support], .none, "公立中医院以品牌、技术、人才、管理等优势资源与民政部门以及社会资本等开展合作，新建、托管、协作举办非营利性医养结合机构，具体办法由省人民政府规定"⟩
theorem rule_452161a4cf5b_56 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_56 e cs = .matchesText ↔ applies check_452161a4cf5b_56 e cs :=
  matches_iff check_452161a4cf5b_56 e cs
example : tests check_452161a4cf5b_56 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十七条（节选）　鼓励各地依托气候、森林、温泉、民族医药、红色文化、民族文化等特色资源，开发健康养老、避暑养老、旅游养老、生态疗养、中医保健等为核心内容的地方特色品牌康养项目。
政策表述与事项
-/
def check_452161a4cf5b_57 : Rule := ⟨"", [.encourage], .none, "各地依托气候、森林、温泉、民族医药、红色文化、民族文化等特色资源，开发健康养老、避暑养老、旅游养老、生态疗养、中医保健等为核心内容的地方特色品牌康养项目"⟩
theorem rule_452161a4cf5b_57 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_57 e cs = .matchesText ↔ applies check_452161a4cf5b_57 e cs :=
  matches_iff check_452161a4cf5b_57 e cs
example : tests check_452161a4cf5b_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六十三条（节选）　支持职业院校建设养老服务实训基地，在养老服务组织、医疗机构设立教学实习基地。
政策表述与事项
-/
def check_452161a4cf5b_63 : Rule := ⟨"", [.support], .none, "职业院校建设养老服务实训基地，在养老服务组织、医疗机构设立教学实习基地"⟩
theorem rule_452161a4cf5b_63 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_63 e cs = .matchesText ↔ applies check_452161a4cf5b_63 e cs :=
  matches_iff check_452161a4cf5b_63 e cs
example : tests check_452161a4cf5b_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六十六条（节选）　支持商业保险机构发展与长期护理保险相衔接的商业护理保险，参与政策性长期护理保险经办服务。
政策表述与事项
-/
def check_452161a4cf5b_66 : Rule := ⟨"", [.support], .none, "商业保险机构发展与长期护理保险相衔接的商业护理保险，参与政策性长期护理保险经办服务"⟩
theorem rule_452161a4cf5b_66 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_66 e cs = .matchesText ↔ applies check_452161a4cf5b_66 e cs :=
  matches_iff check_452161a4cf5b_66 e cs
example : tests check_452161a4cf5b_66 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六十七条（节选）　鼓励采取发行企业债券等方式筹集资金，用于兴办养老机构、建设养老设施、购置设备和收购改造社会闲置资源等。
政策表述与事项
-/
def check_452161a4cf5b_67 : Rule := ⟨"", [.encourage], .none, "采取发行企业债券等方式筹集资金，用于兴办养老机构、建设养老设施、购置设备和收购改造社会闲置资源等"⟩
theorem rule_452161a4cf5b_67 (e : Evidence) (cs : List Claim) :
    review check_452161a4cf5b_67 e cs = .matchesText ↔ applies check_452161a4cf5b_67 e cs :=
  matches_iff check_452161a4cf5b_67 e cs
example : tests check_452161a4cf5b_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十条（节选）　鼓励和支持乡、镇农业机械管理服务站大力发展农机服务组织、农机专业合作社，开展多种形式的服务。
政策表述与事项
-/
def check_ab3ae86e2ad9_10 : Rule := ⟨"", [.encourage, .support], .none, "乡、镇农业机械管理服务站大力发展农机服务组织、农机专业合作社，开展多种形式的服务"⟩
theorem rule_ab3ae86e2ad9_10 (e : Evidence) (cs : List Claim) :
    review check_ab3ae86e2ad9_10 e cs = .matchesText ↔ applies check_ab3ae86e2ad9_10 e cs :=
  matches_iff check_ab3ae86e2ad9_10 e cs
example : tests check_ab3ae86e2ad9_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十三条（节选）　鼓励和支持华侨在本省依法设立研发机构，研究开发新技术、新产品、新工艺。
政策表述与事项
-/
def check_4e438a91b81e_23 : Rule := ⟨"", [.encourage, .support], .none, "华侨在本省依法设立研发机构，研究开发新技术、新产品、新工艺"⟩
theorem rule_4e438a91b81e_23 (e : Evidence) (cs : List Claim) :
    review check_4e438a91b81e_23 e cs = .matchesText ↔ applies check_4e438a91b81e_23 e cs :=
  matches_iff check_4e438a91b81e_23 e cs
example : tests check_4e438a91b81e_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十八条（节选）　鼓励和支持村（居）民委员会、妇联等单位成立具有民族特点或者地域特色的调解组织，开展反家庭暴力教育、宣传、调解等工作。
政策表述与事项
-/
def check_3bca8d2c5830_18 : Rule := ⟨"", [.encourage, .support], .none, "村（居）民委员会、妇联等单位成立具有民族特点或者地域特色的调解组织，开展反家庭暴力教育、宣传、调解等工作"⟩
theorem rule_3bca8d2c5830_18 (e : Evidence) (cs : List Claim) :
    review check_3bca8d2c5830_18 e cs = .matchesText ↔ applies check_3bca8d2c5830_18 e cs :=
  matches_iff check_3bca8d2c5830_18 e cs
example : tests check_3bca8d2c5830_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第七条（节选）　鼓励单位和个人维护供用电秩序，举报窃电和生产、销售、提供窃电装置的行为。
政策表述与事项
-/
def check_2774958a63df_7 : Rule := ⟨"", [.encourage], .none, "单位和个人维护供用电秩序，举报窃电和生产、销售、提供窃电装置的行为"⟩
theorem rule_2774958a63df_7 (e : Evidence) (cs : List Claim) :
    review check_2774958a63df_7 e cs = .matchesText ↔ applies check_2774958a63df_7 e cs :=
  matches_iff check_2774958a63df_7 e cs
example : tests check_2774958a63df_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十条（节选）　鼓励生产者和销售者对其生产销售的产品及包装物，进行回收再利用。
政策表述与事项
-/
def check_8be41f09ca4b_30 : Rule := ⟨"", [.encourage], .none, "生产者和销售者对其生产销售的产品及包装物，进行回收再利用"⟩
theorem rule_8be41f09ca4b_30 (e : Evidence) (cs : List Claim) :
    review check_8be41f09ca4b_30 e cs = .matchesText ↔ applies check_8be41f09ca4b_30 e cs :=
  matches_iff check_8be41f09ca4b_30 e cs
example : tests check_8be41f09ca4b_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十二条（节选）　鼓励农村集体经济组织及其成员、村民委员会通过自主经营、合作经营、委托经营等方式，依法依规发展农家乐、民宿、乡村旅游等，盘活利用合法取得的闲置宅基地和闲置的合法住宅。
政策表述与事项
-/
def check_8fb18be3bb51_52 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员、村民委员会通过自主经营、合作经营、委托经营等方式，依法依规发展农家乐、民宿、乡村旅游等，盘活利用合法取得的闲置宅基地和闲置的合法住宅"⟩
theorem rule_8fb18be3bb51_52 (e : Evidence) (cs : List Claim) :
    review check_8fb18be3bb51_52 e cs = .matchesText ↔ applies check_8fb18be3bb51_52 e cs :=
  matches_iff check_8fb18be3bb51_52 e cs
example : tests check_8fb18be3bb51_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第九条（节选）　鼓励城乡规划科学技术研究，推广先进技术，增强城乡规划的科学性。
政策表述与事项
-/
def check_92bb440979f4_9 : Rule := ⟨"", [.encourage], .none, "城乡规划科学技术研究，推广先进技术，增强城乡规划的科学性"⟩
theorem rule_92bb440979f4_9 (e : Evidence) (cs : List Claim) :
    review check_92bb440979f4_9 e cs = .matchesText ↔ applies check_92bb440979f4_9 e cs :=
  matches_iff check_92bb440979f4_9 e cs
example : tests check_92bb440979f4_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第六条（节选）　鼓励城市公共交通经营者规模化经营，推广应用新技术、新设备，为公众提供安全可靠、方便快捷、经济舒适、节能环保的服务。
政策表述与事项
-/
def check_92abd2f60118_6 : Rule := ⟨"", [.encourage], .none, "城市公共交通经营者规模化经营，推广应用新技术、新设备，为公众提供安全可靠、方便快捷、经济舒适、节能环保的服务"⟩
theorem rule_92abd2f60118_6 (e : Evidence) (cs : List Claim) :
    review check_92abd2f60118_6 e cs = .matchesText ↔ applies check_92abd2f60118_6 e cs :=
  matches_iff check_92abd2f60118_6 e cs
example : tests check_92abd2f60118_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十条（节选）　鼓励保险机构在贫困地区建立基层服务站点，发展农业特色保险。
政策表述与事项
-/
def check_fbfe4831ebdb_30 : Rule := ⟨"", [.encourage], .none, "保险机构在贫困地区建立基层服务站点，发展农业特色保险"⟩
theorem rule_fbfe4831ebdb_30 (e : Evidence) (cs : List Claim) :
    review check_fbfe4831ebdb_30 e cs = .matchesText ↔ applies check_fbfe4831ebdb_30 e cs :=
  matches_iff check_fbfe4831ebdb_30 e cs
example : tests check_fbfe4831ebdb_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十六条（节选）　鼓励民主党派、工商联和工会、共青团、妇联等人民团体、群众团体和其他社会组织积极引进项目、资金、人才和技术等参与扶贫开发活动，帮助贫困地区发展教育、科技、文化、卫生等社会事业，改善基础设施条件，促进特色优势产业发展。
政策表述与事项
-/
def check_fbfe4831ebdb_36 : Rule := ⟨"", [.encourage], .none, "民主党派、工商联和工会、共青团、妇联等人民团体、群众团体和其他社会组织积极引进项目、资金、人才和技术等参与扶贫开发活动，帮助贫困地区发展教育、科技、文化、卫生等社会事业，改善基础设施条件，促进特色优势产业发展"⟩
theorem rule_fbfe4831ebdb_36 (e : Evidence) (cs : List Claim) :
    review check_fbfe4831ebdb_36 e cs = .matchesText ↔ applies check_fbfe4831ebdb_36 e cs :=
  matches_iff check_fbfe4831ebdb_36 e cs
example : tests check_fbfe4831ebdb_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十九条（节选）　鼓励和引导各类社会组织、社会力量捐款捐物，开展助教、助医、助学、助残等扶贫公益活动。
政策表述与事项
-/
def check_fbfe4831ebdb_39 : Rule := ⟨"", [.encourage, .guide], .none, "各类社会组织、社会力量捐款捐物，开展助教、助医、助学、助残等扶贫公益活动"⟩
theorem rule_fbfe4831ebdb_39 (e : Evidence) (cs : List Claim) :
    review check_fbfe4831ebdb_39 e cs = .matchesText ↔ applies check_fbfe4831ebdb_39 e cs :=
  matches_iff check_fbfe4831ebdb_39 e cs
example : tests check_fbfe4831ebdb_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第十一条（节选）　鼓励供电企业通过错峰供电、负载调整、算电协同等方式保障数据中心电力供应高效稳定，降低用电成本。
政策表述与事项
-/
def check_825fbb2010b8_11 : Rule := ⟨"", [.encourage], .none, "供电企业通过错峰供电、负载调整、算电协同等方式保障数据中心电力供应高效稳定，降低用电成本"⟩
theorem rule_825fbb2010b8_11 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_11 e cs = .matchesText ↔ applies check_825fbb2010b8_11 e cs :=
  matches_iff check_825fbb2010b8_11 e cs
example : tests check_825fbb2010b8_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第十八条（节选）　鼓励和引导企业强化数据资源体系建设，开展数据采集治理、合规登记、开发利用、流通交易，推动数据资产化、资本化。
政策表述与事项
-/
def check_825fbb2010b8_18 : Rule := ⟨"", [.encourage, .guide], .none, "企业强化数据资源体系建设，开展数据采集治理、合规登记、开发利用、流通交易，推动数据资产化、资本化"⟩
theorem rule_825fbb2010b8_18 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_18 e cs = .matchesText ↔ applies check_825fbb2010b8_18 e cs :=
  matches_iff check_825fbb2010b8_18 e cs
example : tests check_825fbb2010b8_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第二十四条（节选）　支持有条件的地区加强城市运行一网统管建设，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推进城市全域数字化转型。
政策表述与资格
-/
def check_825fbb2010b8_24 : Rule := ⟨"", [.support], .qualification "有条件的", "地区加强城市运行一网统管建设，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推进城市全域数字化转型"⟩
theorem rule_825fbb2010b8_24 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_24 e cs = .matchesText ↔ applies check_825fbb2010b8_24 e cs :=
  matches_iff check_825fbb2010b8_24 e cs
example : tests check_825fbb2010b8_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十二条（节选）　引导和支持以高质量数据集为重点的数据产业创新发展，建设数据标注产业基地，壮大数据标注产业，培育数据资源企业、数据技术企业、数据服务企业、数据应用企业、数据安全企业、数据基础设施企业和第三方专业服务机构，丰富数据产品和服务。
政策表述与事项
-/
def check_825fbb2010b8_32 : Rule := ⟨"", [.guide, .support], .none, "以高质量数据集为重点的数据产业创新发展，建设数据标注产业基地，壮大数据标注产业，培育数据资源企业、数据技术企业、数据服务企业、数据应用企业、数据安全企业、数据基础设施企业和第三方专业服务机构，丰富数据产品和服务"⟩
theorem rule_825fbb2010b8_32 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_32 e cs = .matchesText ↔ applies check_825fbb2010b8_32 e cs :=
  matches_iff check_825fbb2010b8_32 e cs
example : tests check_825fbb2010b8_32 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十三条（节选）　引导和支持以行业大模型为重点的人工智能产业创新发展，引进人工智能大模型开发和应用服务商，培育人工智能行业大模型产品，推进人工智能在科学技术、产业发展、消费提质、民生福祉、治理能力等领域的应用。
政策表述与事项
-/
def check_825fbb2010b8_33 : Rule := ⟨"", [.guide, .support], .none, "以行业大模型为重点的人工智能产业创新发展，引进人工智能大模型开发和应用服务商，培育人工智能行业大模型产品，推进人工智能在科学技术、产业发展、消费提质、民生福祉、治理能力等领域的应用"⟩
theorem rule_825fbb2010b8_33 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_33 e cs = .matchesText ↔ applies check_825fbb2010b8_33 e cs :=
  matches_iff check_825fbb2010b8_33 e cs
example : tests check_825fbb2010b8_33 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十四条（节选）　引导和支持以数智化为特色的电子信息产业创新发展，培育壮大电子元器件、智能终端制造、软件和信息技术服务等产业，加强产业链上下游对接配套，促进产业集聚发展。
政策表述与事项
-/
def check_825fbb2010b8_34 : Rule := ⟨"", [.guide, .support], .none, "以数智化为特色的电子信息产业创新发展，培育壮大电子元器件、智能终端制造、软件和信息技术服务等产业，加强产业链上下游对接配套，促进产业集聚发展"⟩
theorem rule_825fbb2010b8_34 (e : Evidence) (cs : List Claim) :
    review check_825fbb2010b8_34 e cs = .matchesText ↔ applies check_825fbb2010b8_34 e cs :=
  matches_iff check_825fbb2010b8_34 e cs
example : tests check_825fbb2010b8_34 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十一条（节选）　鼓励开展大数据安全知识宣传普及、教育培训，增强全社会大数据安全意识，提高大数据安全风险防范能力。
政策表述与事项
-/
def check_a29264758ec6_11 : Rule := ⟨"", [.encourage], .none, "开展大数据安全知识宣传普及、教育培训，增强全社会大数据安全意识，提高大数据安全风险防范能力"⟩
theorem rule_a29264758ec6_11 (e : Evidence) (cs : List Claim) :
    review check_a29264758ec6_11 e cs = .matchesText ↔ applies check_a29264758ec6_11 e cs :=
  matches_iff check_a29264758ec6_11 e cs
example : tests check_a29264758ec6_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十二条（节选）　鼓励、支持成立大数据安全联盟、行业协会等社会组织，开展行业自律、交流合作和安全技术研究等大数据安全工作。
政策表述与事项
-/
def check_a29264758ec6_12 : Rule := ⟨"", [.encourage, .support], .none, "成立大数据安全联盟、行业协会等社会组织，开展行业自律、交流合作和安全技术研究等大数据安全工作"⟩
theorem rule_a29264758ec6_12 (e : Evidence) (cs : List Claim) :
    review check_a29264758ec6_12 e cs = .matchesText ↔ applies check_a29264758ec6_12 e cs :=
  matches_iff check_a29264758ec6_12 e cs
example : tests check_a29264758ec6_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十二条（节选）　鼓励广播、电视、报刊、网络、自媒体等媒体广泛开展公益宣传，营造尊重、关心、爱护学前儿童的社会氛围。
政策表述与事项
-/
def check_6a8eee119388_22 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络、自媒体等媒体广泛开展公益宣传，营造尊重、关心、爱护学前儿童的社会氛围"⟩
theorem rule_6a8eee119388_22 (e : Evidence) (cs : List Claim) :
    review check_6a8eee119388_22 e cs = .matchesText ↔ applies check_6a8eee119388_22 e cs :=
  matches_iff check_6a8eee119388_22 e cs
example : tests check_6a8eee119388_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第三十三条（节选）　鼓励有条件的幼儿园开设托班，提供托育服务。
政策表述与资格
-/
def check_6a8eee119388_33 : Rule := ⟨"", [.encourage], .qualification "有条件的", "幼儿园开设托班，提供托育服务"⟩
theorem rule_6a8eee119388_33 (e : Evidence) (cs : List Claim) :
    review check_6a8eee119388_33 e cs = .matchesText ↔ applies check_6a8eee119388_33 e cs :=
  matches_iff check_6a8eee119388_33 e cs
example : tests check_6a8eee119388_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十二条（节选）　鼓励、支持技防科学研究，发展技防产业，推广使用先进的技防产品、技防设施。
政策表述与事项
-/
def check_5f40d56fd4fe_12 : Rule := ⟨"", [.encourage, .support], .none, "技防科学研究，发展技防产业，推广使用先进的技防产品、技防设施"⟩
theorem rule_5f40d56fd4fe_12 (e : Evidence) (cs : List Claim) :
    review check_5f40d56fd4fe_12 e cs = .matchesText ↔ applies check_5f40d56fd4fe_12 e cs :=
  matches_iff check_5f40d56fd4fe_12 e cs
example : tests check_5f40d56fd4fe_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十九条（节选）　鼓励社会各界投资对安顺屯堡保护区内的街、巷、民居、寺庙等进行维护、修缮，并合理利用。
政策表述与事项
-/
def check_f0a9db752601_29 : Rule := ⟨"", [.encourage], .none, "社会各界投资对安顺屯堡保护区内的街、巷、民居、寺庙等进行维护、修缮，并合理利用"⟩
theorem rule_f0a9db752601_29 (e : Evidence) (cs : List Claim) :
    review check_f0a9db752601_29 e cs = .matchesText ↔ applies check_f0a9db752601_29 e cs :=
  matches_iff check_f0a9db752601_29 e cs
example : tests check_f0a9db752601_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十三条（节选）　鼓励、支持和引导单位和个人将安顺屯堡文化遗产及其创新成果依法申请专利、注册商标、申请地理标志保护、登记版权等。
政策表述与事项
-/
def check_f0a9db752601_33 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人将安顺屯堡文化遗产及其创新成果依法申请专利、注册商标、申请地理标志保护、登记版权等"⟩
theorem rule_f0a9db752601_33 (e : Evidence) (cs : List Claim) :
    review check_f0a9db752601_33 e cs = .matchesText ↔ applies check_f0a9db752601_33 e cs :=
  matches_iff check_f0a9db752601_33 e cs
example : tests check_f0a9db752601_33 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第十一条（节选）　鼓励和支持民族自治地方根据经济和社会发展的需要，依法设立地方商业银行和城乡信用合作组织。
政策表述与事项
-/
def check_3c5c2a096c79_11 : Rule := ⟨"", [.encourage, .support], .none, "民族自治地方根据经济和社会发展的需要，依法设立地方商业银行和城乡信用合作组织"⟩
theorem rule_3c5c2a096c79_11 (e : Evidence) (cs : List Claim) :
    review check_3c5c2a096c79_11 e cs = .matchesText ↔ applies check_3c5c2a096c79_11 e cs :=
  matches_iff check_3c5c2a096c79_11 e cs
example : tests check_3c5c2a096c79_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十六条（节选）　鼓励社会力量在民族自治地方依法办学，发展民办教育。
政策表述与事项
-/
def check_3c5c2a096c79_26 : Rule := ⟨"", [.encourage], .none, "社会力量在民族自治地方依法办学，发展民办教育"⟩
theorem rule_3c5c2a096c79_26 (e : Evidence) (cs : List Claim) :
    review check_3c5c2a096c79_26 e cs = .matchesText ↔ applies check_3c5c2a096c79_26 e cs :=
  matches_iff check_3c5c2a096c79_26 e cs
example : tests check_3c5c2a096c79_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十二条（节选）　鼓励单位和个人依法开发、利用水资源，并保护其合法权益。
政策表述与事项
-/
def check_76fa98a93921_12 : Rule := ⟨"", [.encourage], .none, "单位和个人依法开发、利用水资源，并保护其合法权益"⟩
theorem rule_76fa98a93921_12 (e : Evidence) (cs : List Claim) :
    review check_76fa98a93921_12 e cs = .matchesText ↔ applies check_76fa98a93921_12 e cs :=
  matches_iff check_76fa98a93921_12 e cs
example : tests check_76fa98a93921_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第四条（节选）　鼓励、支持应用人工智能、大数据、云计算、物联网等现代信息技术推动烟草产业数字化、智能化、绿色化转型，提升烟草专卖治理效能。
政策表述与事项
-/
def check_ed63417f03ac_4 : Rule := ⟨"", [.encourage, .support], .none, "应用人工智能、大数据、云计算、物联网等现代信息技术推动烟草产业数字化、智能化、绿色化转型，提升烟草专卖治理效能"⟩
theorem rule_ed63417f03ac_4 (e : Evidence) (cs : List Claim) :
    review check_ed63417f03ac_4 e cs = .matchesText ↔ applies check_ed63417f03ac_4 e cs :=
  matches_iff check_ed63417f03ac_4 e cs
example : tests check_ed63417f03ac_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十二条（节选）　鼓励工会加强数智化建设，运用大数据、人工智能、云计算等现代技术手段提升工会服务职工的能力水平。
政策表述与事项
-/
def check_43176c0f8570_32 : Rule := ⟨"", [.encourage], .none, "工会加强数智化建设，运用大数据、人工智能、云计算等现代技术手段提升工会服务职工的能力水平"⟩
theorem rule_43176c0f8570_32 (e : Evidence) (cs : List Claim) :
    review check_43176c0f8570_32 e cs = .matchesText ↔ applies check_43176c0f8570_32 e cs :=
  matches_iff check_43176c0f8570_32 e cs
example : tests check_43176c0f8570_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十一条（节选）　鼓励国内外企业、其他经济组织或者个人、对口帮扶城市以及国内其他地区，通过委托管理、投资合作等多种形式，合作共建开发区。
政策表述与事项
-/
def check_0a3fa4418af9_21 : Rule := ⟨"", [.encourage], .none, "国内外企业、其他经济组织或者个人、对口帮扶城市以及国内其他地区，通过委托管理、投资合作等多种形式，合作共建开发区"⟩
theorem rule_0a3fa4418af9_21 (e : Evidence) (cs : List Claim) :
    review check_0a3fa4418af9_21 e cs = .matchesText ↔ applies check_0a3fa4418af9_21 e cs :=
  matches_iff check_0a3fa4418af9_21 e cs
example : tests check_0a3fa4418af9_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十二条（节选）　鼓励和支持省内的县（区、市）利用资本和资源，联合兴办开发区或者到开发区创办产业集聚区，协议分配产值、劳动指标等。
政策表述与事项
-/
def check_0a3fa4418af9_22 : Rule := ⟨"", [.encourage, .support], .none, "省内的县（区、市）利用资本和资源，联合兴办开发区或者到开发区创办产业集聚区，协议分配产值、劳动指标等"⟩
theorem rule_0a3fa4418af9_22 (e : Evidence) (cs : List Claim) :
    review check_0a3fa4418af9_22 e cs = .matchesText ↔ applies check_0a3fa4418af9_22 e cs :=
  matches_iff check_0a3fa4418af9_22 e cs
example : tests check_0a3fa4418af9_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十五条（节选）　鼓励在开发区内设立金融、担保、保险、法律、会计、评估、咨询、劳动力培训等服务机构和科研机构，为单位和个人的生产、经营、科技创新和创业活动提供全面的服务。
政策表述与事项
-/
def check_0a3fa4418af9_25 : Rule := ⟨"", [.encourage], .none, "在开发区内设立金融、担保、保险、法律、会计、评估、咨询、劳动力培训等服务机构和科研机构，为单位和个人的生产、经营、科技创新和创业活动提供全面的服务"⟩
theorem rule_0a3fa4418af9_25 (e : Evidence) (cs : List Claim) :
    review check_0a3fa4418af9_25 e cs = .matchesText ↔ applies check_0a3fa4418af9_25 e cs :=
  matches_iff check_0a3fa4418af9_25 e cs
example : tests check_0a3fa4418af9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十一条（节选）　鼓励和引导开发区建设向未利用低丘缓坡发展，对荒坡、荒地实施成块连片开发的，按照规定免缴行政事业性收费。
政策表述与事项
-/
def check_0a3fa4418af9_31 : Rule := ⟨"", [.encourage, .guide], .none, "开发区建设向未利用低丘缓坡发展，对荒坡、荒地实施成块连片开发的，按照规定免缴行政事业性收费"⟩
theorem rule_0a3fa4418af9_31 (e : Evidence) (cs : List Claim) :
    review check_0a3fa4418af9_31 e cs = .matchesText ↔ applies check_0a3fa4418af9_31 e cs :=
  matches_iff check_0a3fa4418af9_31 e cs
example : tests check_0a3fa4418af9_31 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十二条（节选）　鼓励和支持自然人、法人和非法人组织积极进行捐赠，运用自身资源或者智力、体力、技能等开展慈善服务。
政策表述与事项
-/
def check_d6c709412b76_22 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织积极进行捐赠，运用自身资源或者智力、体力、技能等开展慈善服务"⟩
theorem rule_d6c709412b76_22 (e : Evidence) (cs : List Claim) :
    review check_d6c709412b76_22 e cs = .matchesText ↔ applies check_d6c709412b76_22 e cs :=
  matches_iff check_d6c709412b76_22 e cs
example : tests check_d6c709412b76_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第三十条（节选）　鼓励媒体预留一定比例的公益广告播出时间或者版面用于公益宣传慈善活动、普及慈善知识、传播慈善文化，为慈善公益宣传减免相关费用。
政策表述与事项
-/
def check_d6c709412b76_30 : Rule := ⟨"", [.encourage], .none, "媒体预留一定比例的公益广告播出时间或者版面用于公益宣传慈善活动、普及慈善知识、传播慈善文化，为慈善公益宣传减免相关费用"⟩
theorem rule_d6c709412b76_30 (e : Evidence) (cs : List Claim) :
    review check_d6c709412b76_30 e cs = .matchesText ↔ applies check_d6c709412b76_30 e cs :=
  matches_iff check_d6c709412b76_30 e cs
example : tests check_d6c709412b76_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第三十一条（节选）　鼓励会展场所、体育场馆、车站、机场、公园、商场、景区、文化广场等公共场所、经营场所的经营者、管理者，为开展慈善活动提供场所和其他便利条件。
政策表述与事项
-/
def check_d6c709412b76_31 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、车站、机场、公园、商场、景区、文化广场等公共场所、经营场所的经营者、管理者，为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_d6c709412b76_31 (e : Evidence) (cs : List Claim) :
    review check_d6c709412b76_31 e cs = .matchesText ↔ applies check_d6c709412b76_31 e cs :=
  matches_iff check_d6c709412b76_31 e cs
example : tests check_d6c709412b76_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十九条（节选）　鼓励公民、法人或者其他组织利用政府数据资源创新产品、技术和服务，构建农业、工业、金融、交通、教育、城市管理、公共资源交易等领域规范化数据开发利用的场景，培育数字经济新产业、新业态和新模式，发挥政府数据资源的经济价值和社会效益。
政策表述与事项
-/
def check_edf5d9e01731_29 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织利用政府数据资源创新产品、技术和服务，构建农业、工业、金融、交通、教育、城市管理、公共资源交易等领域规范化数据开发利用的场景，培育数字经济新产业、新业态和新模式，发挥政府数据资源的经济价值和社会效益"⟩
theorem rule_edf5d9e01731_29 (e : Evidence) (cs : List Claim) :
    review check_edf5d9e01731_29 e cs = .matchesText ↔ applies check_edf5d9e01731_29 e cs :=
  matches_iff check_edf5d9e01731_29 e cs
example : tests check_edf5d9e01731_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十三条（节选）　支持企业在生产经营活动中采集加工的数据依法依规流通使用，加强数据要素供给激励。
政策表述与事项
-/
def check_10153274ecca_13 : Rule := ⟨"", [.support], .none, "企业在生产经营活动中采集加工的数据依法依规流通使用，加强数据要素供给激励"⟩
theorem rule_10153274ecca_13 (e : Evidence) (cs : List Claim) :
    review check_10153274ecca_13 e cs = .matchesText ↔ applies check_10153274ecca_13 e cs :=
  matches_iff check_10153274ecca_13 e cs
example : tests check_10153274ecca_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十四条（节选）　鼓励企业开展数据治理与数据资产评估工作，探索企业数据授权使用新模式，促进数据要素依法依规供给使用。
政策表述与事项
-/
def check_10153274ecca_14 : Rule := ⟨"", [.encourage], .none, "企业开展数据治理与数据资产评估工作，探索企业数据授权使用新模式，促进数据要素依法依规供给使用"⟩
theorem rule_10153274ecca_14 (e : Evidence) (cs : List Claim) :
    review check_10153274ecca_14 e cs = .matchesText ↔ applies check_10153274ecca_14 e cs :=
  matches_iff check_10153274ecca_14 e cs
example : tests check_10153274ecca_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十九条（节选）　鼓励数据流通交易主体按照数据要素登记服务的具体办法，对数据要素以及在流通交易活动中的数据资源持有、数据加工使用、数据产品经营等权益进行登记记录。
政策表述与事项
-/
def check_10153274ecca_19 : Rule := ⟨"", [.encourage], .none, "数据流通交易主体按照数据要素登记服务的具体办法，对数据要素以及在流通交易活动中的数据资源持有、数据加工使用、数据产品经营等权益进行登记记录"⟩
theorem rule_10153274ecca_19 (e : Evidence) (cs : List Claim) :
    review check_10153274ecca_19 e cs = .matchesText ↔ applies check_10153274ecca_19 e cs :=
  matches_iff check_10153274ecca_19 e cs
example : tests check_10153274ecca_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十五条（节选）　支持数据流通交易主体依法依规采取开放、共享、交换、交易等方式流通数据，创新数据流通技术和模式，推进数据采集和接口标准化，推动数据跨区域、跨行业流通使用。
政策表述与事项
-/
def check_10153274ecca_25 : Rule := ⟨"", [.support], .none, "数据流通交易主体依法依规采取开放、共享、交换、交易等方式流通数据，创新数据流通技术和模式，推进数据采集和接口标准化，推动数据跨区域、跨行业流通使用"⟩
theorem rule_10153274ecca_25 (e : Evidence) (cs : List Claim) :
    review check_10153274ecca_25 e cs = .matchesText ↔ applies check_10153274ecca_25 e cs :=
  matches_iff check_10153274ecca_25 e cs
example : tests check_10153274ecca_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十三条（节选）　鼓励、支持公民、法人和其他组织参与慈善活动，依法保护慈善组织和从事慈善活动人员的合法权益。
政策表述与事项
-/
def check_0b7bbd2bd614_33 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织参与慈善活动，依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_0b7bbd2bd614_33 (e : Evidence) (cs : List Claim) :
    review check_0b7bbd2bd614_33 e cs = .matchesText ↔ applies check_0b7bbd2bd614_33 e cs :=
  matches_iff check_0b7bbd2bd614_33 e cs
example : tests check_0b7bbd2bd614_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十四条（节选）　鼓励公民无偿献血、自愿捐献遗体及器官，依法保护其合法权益。
政策表述与事项
-/
def check_0b7bbd2bd614_34 : Rule := ⟨"", [.encourage], .none, "公民无偿献血、自愿捐献遗体及器官，依法保护其合法权益"⟩
theorem rule_0b7bbd2bd614_34 (e : Evidence) (cs : List Claim) :
    review check_0b7bbd2bd614_34 e cs = .matchesText ↔ applies check_0b7bbd2bd614_34 e cs :=
  matches_iff check_0b7bbd2bd614_34 e cs
example : tests check_0b7bbd2bd614_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五条（节选）　鼓励逐步通过减免门票、免费开放景区和设施等方式体现公益性，提高人民群众的生活品质。
政策表述与事项
-/
def check_c368abf7ef45_5 : Rule := ⟨"", [.encourage], .none, "逐步通过减免门票、免费开放景区和设施等方式体现公益性，提高人民群众的生活品质"⟩
theorem rule_c368abf7ef45_5 (e : Evidence) (cs : List Claim) :
    review check_c368abf7ef45_5 e cs = .matchesText ↔ applies check_c368abf7ef45_5 e cs :=
  matches_iff check_c368abf7ef45_5 e cs
example : tests check_c368abf7ef45_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十条（节选）　县级以上人民政府鼓励和支持博物馆、纪念馆、美术馆、文化馆等公共文化服务单位开发和推广文创产品，完善旅游配套设施，提升旅游便利性。
政策表述与事项
-/
def check_c368abf7ef45_30 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "博物馆、纪念馆、美术馆、文化馆等公共文化服务单位开发和推广文创产品，完善旅游配套设施，提升旅游便利性"⟩
theorem rule_c368abf7ef45_30 (e : Evidence) (cs : List Claim) :
    review check_c368abf7ef45_30 e cs = .matchesText ↔ applies check_c368abf7ef45_30 e cs :=
  matches_iff check_c368abf7ef45_30 e cs
example : tests check_c368abf7ef45_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十一条（节选）　鼓励旅游经营者推行先进的质量管理方法，实施标准化管理。
政策表述与事项
-/
def check_c368abf7ef45_61 : Rule := ⟨"", [.encourage], .none, "旅游经营者推行先进的质量管理方法，实施标准化管理"⟩
theorem rule_c368abf7ef45_61 (e : Evidence) (cs : List Claim) :
    review check_c368abf7ef45_61 e cs = .matchesText ↔ applies check_c368abf7ef45_61 e cs :=
  matches_iff check_c368abf7ef45_61 e cs
example : tests check_c368abf7ef45_61 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十二条（节选）　引导未成年人树立健康的审美标准和审美追求，陶冶高尚情操，提升文明素质。
政策表述与事项
-/
def check_89d8fa268aac_12 : Rule := ⟨"", [.guide], .none, "未成年人树立健康的审美标准和审美追求，陶冶高尚情操，提升文明素质"⟩
theorem rule_89d8fa268aac_12 (e : Evidence) (cs : List Claim) :
    review check_89d8fa268aac_12 e cs = .matchesText ↔ applies check_89d8fa268aac_12 e cs :=
  matches_iff check_89d8fa268aac_12 e cs
example : tests check_89d8fa268aac_12 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第五十四条（节选）　鼓励和支持人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助。
政策表述与事项
-/
def check_89d8fa268aac_54 : Rule := ⟨"", [.encourage, .support], .none, "人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助"⟩
theorem rule_89d8fa268aac_54 (e : Evidence) (cs : List Claim) :
    review check_89d8fa268aac_54 e cs = .matchesText ↔ applies check_89d8fa268aac_54 e cs :=
  matches_iff check_89d8fa268aac_54 e cs
example : tests check_89d8fa268aac_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七十九条（节选）　鼓励社会工作服务机构、公益慈善组织、志愿服务组织等社会组织，为留守未成年人、困境未成年人捐赠资金物资、实施慈善项目、提供专业服务。
政策表述与事项
-/
def check_89d8fa268aac_79 : Rule := ⟨"", [.encourage], .none, "社会工作服务机构、公益慈善组织、志愿服务组织等社会组织，为留守未成年人、困境未成年人捐赠资金物资、实施慈善项目、提供专业服务"⟩
theorem rule_89d8fa268aac_79 (e : Evidence) (cs : List Claim) :
    review check_89d8fa268aac_79 e cs = .matchesText ↔ applies check_89d8fa268aac_79 e cs :=
  matches_iff check_89d8fa268aac_79 e cs
example : tests check_89d8fa268aac_79 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第四条（节选）　倡导全社会注重家庭、家教、家风。
政策表述与事项
-/
def check_fa3cc8e38677_4 : Rule := ⟨"", [.advocate], .none, "全社会注重家庭、家教、家风"⟩
theorem rule_fa3cc8e38677_4 (e : Evidence) (cs : List Claim) :
    review check_fa3cc8e38677_4 e cs = .matchesText ↔ applies check_fa3cc8e38677_4 e cs :=
  matches_iff check_fa3cc8e38677_4 e cs
example : tests check_fa3cc8e38677_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十八条（节选）　鼓励有条件的单位和个人创办家长学校，开展规范化的家庭教育指导服务活动。
政策表述与资格
-/
def check_fa3cc8e38677_28 : Rule := ⟨"", [.encourage], .qualification "有条件的", "单位和个人创办家长学校，开展规范化的家庭教育指导服务活动"⟩
theorem rule_fa3cc8e38677_28 (e : Evidence) (cs : List Claim) :
    review check_fa3cc8e38677_28 e cs = .matchesText ↔ applies check_fa3cc8e38677_28 e cs :=
  matches_iff check_fa3cc8e38677_28 e cs
example : tests check_fa3cc8e38677_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第三十一条（节选）　鼓励医疗机构和其他社会组织建立孕妇学校、新生儿父母学校，开展公益性早期家庭教育指导。
政策表述与事项
-/
def check_fa3cc8e38677_31 : Rule := ⟨"", [.encourage], .none, "医疗机构和其他社会组织建立孕妇学校、新生儿父母学校，开展公益性早期家庭教育指导"⟩
theorem rule_fa3cc8e38677_31 (e : Evidence) (cs : List Claim) :
    review check_fa3cc8e38677_31 e cs = .matchesText ↔ applies check_fa3cc8e38677_31 e cs :=
  matches_iff check_fa3cc8e38677_31 e cs
example : tests check_fa3cc8e38677_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十条（节选）　倡导、鼓励就地取材和就简就便使用竹木制品、藤草制品、纸袋布袋等可降解绿色环保包装物，减少塑料袋等一次性塑料制品的使用。
政策表述与事项
-/
def check_11dd5901e280_20 : Rule := ⟨"", [.advocate, .encourage], .none, "就地取材和就简就便使用竹木制品、藤草制品、纸袋布袋等可降解绿色环保包装物，减少塑料袋等一次性塑料制品的使用"⟩
theorem rule_11dd5901e280_20 (e : Evidence) (cs : List Claim) :
    review check_11dd5901e280_20 e cs = .matchesText ↔ applies check_11dd5901e280_20 e cs :=
  matches_iff check_11dd5901e280_20 e cs
example : tests check_11dd5901e280_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十七条（节选）　鼓励采取政府购买服务的方式，通过聘请清洁服务机构、村（居）民个体承包等，推进乡村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务。
政策表述与事项
-/
def check_11dd5901e280_27 : Rule := ⟨"", [.encourage], .none, "采取政府购买服务的方式，通过聘请清洁服务机构、村（居）民个体承包等，推进乡村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务"⟩
theorem rule_11dd5901e280_27 (e : Evidence) (cs : List Claim) :
    review check_11dd5901e280_27 e cs = .matchesText ↔ applies check_11dd5901e280_27 e cs :=
  matches_iff check_11dd5901e280_27 e cs
example : tests check_11dd5901e280_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第三十二条（节选）　鼓励和引导村（居）民做好庭院和房前屋后的绿化美化，改善宜居环境。
政策表述与事项
-/
def check_11dd5901e280_32 : Rule := ⟨"", [.encourage, .guide], .none, "村（居）民做好庭院和房前屋后的绿化美化，改善宜居环境"⟩
theorem rule_11dd5901e280_32 (e : Evidence) (cs : List Claim) :
    review check_11dd5901e280_32 e cs = .matchesText ↔ applies check_11dd5901e280_32 e cs :=
  matches_iff check_11dd5901e280_32 e cs
example : tests check_11dd5901e280_32 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十一条（节选）　县级以上人民政府鼓励推广和使用林木良种，扶持林木良种繁育基地建设。
政策表述与事项
-/
def check_bf9b91065aed_21 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "推广和使用林木良种，扶持林木良种繁育基地建设"⟩
theorem rule_bf9b91065aed_21 (e : Evidence) (cs : List Claim) :
    review check_bf9b91065aed_21 e cs = .matchesText ↔ applies check_bf9b91065aed_21 e cs :=
  matches_iff check_bf9b91065aed_21 e cs
example : tests check_bf9b91065aed_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第七条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果和大数据、人工智能等先进技术在档案收集、整理、保护、利用等方面的转化和应用，推动档案科技进步。
政策表述与事项
-/
def check_97a7792f7b11_7 : Rule := ⟨"", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和大数据、人工智能等先进技术在档案收集、整理、保护、利用等方面的转化和应用，推动档案科技进步"⟩
theorem rule_97a7792f7b11_7 (e : Evidence) (cs : List Claim) :
    review check_97a7792f7b11_7 e cs = .matchesText ↔ applies check_97a7792f7b11_7 e cs :=
  matches_iff check_97a7792f7b11_7 e cs
example : tests check_97a7792f7b11_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十三条（节选）　鼓励和支持具有地域特色的珍贵档案申报档案文献遗产，促进档案文化的传承与发展。
政策表述与事项
-/
def check_97a7792f7b11_33 : Rule := ⟨"", [.encourage, .support], .none, "具有地域特色的珍贵档案申报档案文献遗产，促进档案文化的传承与发展"⟩
theorem rule_97a7792f7b11_33 (e : Evidence) (cs : List Claim) :
    review check_97a7792f7b11_33 e cs = .matchesText ↔ applies check_97a7792f7b11_33 e cs :=
  matches_iff check_97a7792f7b11_33 e cs
example : tests check_97a7792f7b11_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织开展数字档案室建设，提升本单位的档案信息化水平。
政策表述与事项
-/
def check_97a7792f7b11_40 : Rule := ⟨"", [.encourage, .support], .none, "机关、团体、企业事业单位和其他组织开展数字档案室建设，提升本单位的档案信息化水平"⟩
theorem rule_97a7792f7b11_40 (e : Evidence) (cs : List Claim) :
    review check_97a7792f7b11_40 e cs = .matchesText ↔ applies check_97a7792f7b11_40 e cs :=
  matches_iff check_97a7792f7b11_40 e cs
example : tests check_97a7792f7b11_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十条（节选）　鼓励和支持森林林木林地经营单位和个人参加森林保险，提高抵御森林火灾风险的能力。
政策表述与事项
-/
def check_ac5a545a3520_30 : Rule := ⟨"", [.encourage, .support], .none, "森林林木林地经营单位和个人参加森林保险，提高抵御森林火灾风险的能力"⟩
theorem rule_ac5a545a3520_30 (e : Evidence) (cs : List Claim) :
    review check_ac5a545a3520_30 e cs = .matchesText ↔ applies check_ac5a545a3520_30 e cs :=
  matches_iff check_ac5a545a3520_30 e cs
example : tests check_ac5a545a3520_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第九条（节选）　鼓励残疾人自尊、自信、自强、自立，为社会主义建设贡献力量。
政策表述与事项
-/
def check_0cb752a9e8f6_9 : Rule := ⟨"", [.encourage], .none, "残疾人自尊、自信、自强、自立，为社会主义建设贡献力量"⟩
theorem rule_0cb752a9e8f6_9 (e : Evidence) (cs : List Claim) :
    review check_0cb752a9e8f6_9 e cs = .matchesText ↔ applies check_0cb752a9e8f6_9 e cs :=
  matches_iff check_0cb752a9e8f6_9 e cs
example : tests check_0cb752a9e8f6_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十条（节选）　引导和鼓励民族乡创新农村经济发展经营机制，推进农村资源、资产、资金有效整合和合理利用，壮大农村集体经济。
政策表述与事项
-/
def check_ed8ac5f24ffd_20 : Rule := ⟨"", [.guide, .encourage], .none, "民族乡创新农村经济发展经营机制，推进农村资源、资产、资金有效整合和合理利用，壮大农村集体经济"⟩
theorem rule_ed8ac5f24ffd_20 (e : Evidence) (cs : List Claim) :
    review check_ed8ac5f24ffd_20 e cs = .matchesText ↔ applies check_ed8ac5f24ffd_20 e cs :=
  matches_iff check_ed8ac5f24ffd_20 e cs
example : tests check_ed8ac5f24ffd_20 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十七条（节选）　支持和鼓励绿色建材产业发展，逐步提高建筑墙体保温与结构一体化技术、高性能混凝土、高强度钢筋在建筑中应用的比例。
政策表述与事项
-/
def check_0149c14be79d_47 : Rule := ⟨"", [.support, .encourage], .none, "绿色建材产业发展，逐步提高建筑墙体保温与结构一体化技术、高性能混凝土、高强度钢筋在建筑中应用的比例"⟩
theorem rule_0149c14be79d_47 (e : Evidence) (cs : List Claim) :
    review check_0149c14be79d_47 e cs = .matchesText ↔ applies check_0149c14be79d_47 e cs :=
  matches_iff check_0149c14be79d_47 e cs
example : tests check_0149c14be79d_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十七条（节选）　鼓励政府投资基金加大投资力度，投资符合国家和本省规定重点投资产业领域的民营经济组织，促进民营经济组织产业升级、创新创业。
政策表述与事项
-/
def check_8717252db81a_17 : Rule := ⟨"", [.encourage], .none, "政府投资基金加大投资力度，投资符合国家和本省规定重点投资产业领域的民营经济组织，促进民营经济组织产业升级、创新创业"⟩
theorem rule_8717252db81a_17 (e : Evidence) (cs : List Claim) :
    review check_8717252db81a_17 e cs = .matchesText ↔ applies check_8717252db81a_17 e cs :=
  matches_iff check_8717252db81a_17 e cs
example : tests check_8717252db81a_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十九条（节选）　支持民营经济组织通过产权交易、并购重组、不良资产收购处置等方式盘活存量资产，提高再投资能力，提升资产质量和效益。
政策表述与事项
-/
def check_8717252db81a_19 : Rule := ⟨"", [.support], .none, "民营经济组织通过产权交易、并购重组、不良资产收购处置等方式盘活存量资产，提高再投资能力，提升资产质量和效益"⟩
theorem rule_8717252db81a_19 (e : Evidence) (cs : List Claim) :
    review check_8717252db81a_19 e cs = .matchesText ↔ applies check_8717252db81a_19 e cs :=
  matches_iff check_8717252db81a_19 e cs
example : tests check_8717252db81a_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十八条（节选）　鼓励和引导各类企业、高等学校、科研机构、职业学校等与民营经济组织按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，推进资源共用、人才交流、项目共担、成果共享，开展技术交流和成果转移转化，推动产学研深度融合。
政策表述与事项
-/
def check_8717252db81a_28 : Rule := ⟨"", [.encourage, .guide], .none, "各类企业、高等学校、科研机构、职业学校等与民营经济组织按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，推进资源共用、人才交流、项目共担、成果共享，开展技术交流和成果转移转化，推动产学研深度融合"⟩
theorem rule_8717252db81a_28 (e : Evidence) (cs : List Claim) :
    review check_8717252db81a_28 e cs = .matchesText ↔ applies check_8717252db81a_28 e cs :=
  matches_iff check_8717252db81a_28 e cs
example : tests check_8717252db81a_28 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十条（节选）　支持民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据。
政策表述与事项
-/
def check_8717252db81a_30 : Rule := ⟨"", [.support], .none, "民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据"⟩
theorem rule_8717252db81a_30 (e : Evidence) (cs : List Claim) :
    review check_8717252db81a_30 e cs = .matchesText ↔ applies check_8717252db81a_30 e cs :=
  matches_iff check_8717252db81a_30 e cs
example : tests check_8717252db81a_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十九条（节选）　鼓励和支持工商业联合会以及行业协会、商会等社会组织依法设立行业性、专业性调解组织或者商事调解组织，参与涉及民营经济组织的纠纷调解。
政策表述与事项
-/
def check_8717252db81a_49 : Rule := ⟨"", [.encourage, .support], .none, "工商业联合会以及行业协会、商会等社会组织依法设立行业性、专业性调解组织或者商事调解组织，参与涉及民营经济组织的纠纷调解"⟩
theorem rule_8717252db81a_49 (e : Evidence) (cs : List Claim) :
    review check_8717252db81a_49 e cs = .matchesText ↔ applies check_8717252db81a_49 e cs :=
  matches_iff check_8717252db81a_49 e cs
example : tests check_8717252db81a_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第四条（节选）　鼓励农村集体经济组织、农民用水合作组织及其他组织或者个人投资兴建、持有或者经营管理小型水利工程，其合法权利受法律保护。
政策表述与事项
-/
def check_7a1225cc6167_4 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织、农民用水合作组织及其他组织或者个人投资兴建、持有或者经营管理小型水利工程，其合法权利受法律保护"⟩
theorem rule_7a1225cc6167_4 (e : Evidence) (cs : List Claim) :
    review check_7a1225cc6167_4 e cs = .matchesText ↔ applies check_7a1225cc6167_4 e cs :=
  matches_iff check_7a1225cc6167_4 e cs
example : tests check_7a1225cc6167_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十二条（节选）　鼓励建设再生水回用设施，使用再生水。
政策表述与事项
-/
def check_065fd24002b8_42 : Rule := ⟨"", [.encourage], .none, "建设再生水回用设施，使用再生水"⟩
theorem rule_065fd24002b8_42 (e : Evidence) (cs : List Claim) :
    review check_065fd24002b8_42 e cs = .matchesText ↔ applies check_065fd24002b8_42 e cs :=
  matches_iff check_065fd24002b8_42 e cs
example : tests check_065fd24002b8_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第七条（节选）　鼓励和支持测绘科学技术创新和进步，加强关键技术的研究开发，推动军民融合，促进测绘成果的推广和应用。
政策表述与事项
-/
def check_67148e06e594_7 : Rule := ⟨"", [.encourage, .support], .none, "测绘科学技术创新和进步，加强关键技术的研究开发，推动军民融合，促进测绘成果的推广和应用"⟩
theorem rule_67148e06e594_7 (e : Evidence) (cs : List Claim) :
    review check_67148e06e594_7 e cs = .matchesText ↔ applies check_67148e06e594_7 e cs :=
  matches_iff check_67148e06e594_7 e cs
example : tests check_67148e06e594_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十三条（节选）　鼓励和支持企事业单位依托云计算、大数据等现代信息技术，提升地理信息服务能力，打造智慧便民生活圈，丰富购物消费、居家生活、养老托育、家政服务、智慧旅游等数字化应用场景。
政策表述与事项
-/
def check_67148e06e594_33 : Rule := ⟨"", [.encourage, .support], .none, "企事业单位依托云计算、大数据等现代信息技术，提升地理信息服务能力，打造智慧便民生活圈，丰富购物消费、居家生活、养老托育、家政服务、智慧旅游等数字化应用场景"⟩
theorem rule_67148e06e594_33 (e : Evidence) (cs : List Claim) :
    review check_67148e06e594_33 e cs = .matchesText ↔ applies check_67148e06e594_33 e cs :=
  matches_iff check_67148e06e594_33 e cs
example : tests check_67148e06e594_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十四条（节选）　鼓励社会力量进行地理信息资源开发利用，加强具有自主知识产权的地理信息关键核心技术研究开发，促进地理信息资源在位置服务、平台经济、人工智能、自动驾驶等数字经济新业态方面的应用。
政策表述与事项
-/
def check_67148e06e594_34 : Rule := ⟨"", [.encourage], .none, "社会力量进行地理信息资源开发利用，加强具有自主知识产权的地理信息关键核心技术研究开发，促进地理信息资源在位置服务、平台经济、人工智能、自动驾驶等数字经济新业态方面的应用"⟩
theorem rule_67148e06e594_34 (e : Evidence) (cs : List Claim) :
    review check_67148e06e594_34 e cs = .matchesText ↔ applies check_67148e06e594_34 e cs :=
  matches_iff check_67148e06e594_34 e cs
example : tests check_67148e06e594_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第六条（节选）　鼓励国家工作人员、现役军人、高等院校在校学生及卫生工作者率先无偿献血，为树立社会新风尚作表率。
政策表述与事项
-/
def check_fc22918bcd9f_6 : Rule := ⟨"", [.encourage], .none, "国家工作人员、现役军人、高等院校在校学生及卫生工作者率先无偿献血，为树立社会新风尚作表率"⟩
theorem rule_fc22918bcd9f_6 (e : Evidence) (cs : List Claim) :
    review check_fc22918bcd9f_6 e cs = .matchesText ↔ applies check_fc22918bcd9f_6 e cs :=
  matches_iff check_fc22918bcd9f_6 e cs
example : tests check_fc22918bcd9f_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十五条（节选）　鼓励城市污水集中处理、生活垃圾集中处理等环保设施的运营管理单位向社会公众开放，为公众学习了解相关环境保护知识提供便利。
政策表述与事项
-/
def check_99ecb89ee271_55 : Rule := ⟨"", [.encourage], .none, "城市污水集中处理、生活垃圾集中处理等环保设施的运营管理单位向社会公众开放，为公众学习了解相关环境保护知识提供便利"⟩
theorem rule_99ecb89ee271_55 (e : Evidence) (cs : List Claim) :
    review check_99ecb89ee271_55 e cs = .matchesText ↔ applies check_99ecb89ee271_55 e cs :=
  matches_iff check_99ecb89ee271_55 e cs
example : tests check_99ecb89ee271_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十六条（节选）　鼓励和支持依法设立的生态环境保护社会组织开展保护生态环境的活动，依法参与生态环境监督，促进保护和改善生态环境。
政策表述与事项
-/
def check_99ecb89ee271_56 : Rule := ⟨"", [.encourage, .support], .none, "依法设立的生态环境保护社会组织开展保护生态环境的活动，依法参与生态环境监督，促进保护和改善生态环境"⟩
theorem rule_99ecb89ee271_56 (e : Evidence) (cs : List Claim) :
    review check_99ecb89ee271_56 e cs = .matchesText ↔ applies check_99ecb89ee271_56 e cs :=
  matches_iff check_99ecb89ee271_56 e cs
example : tests check_99ecb89ee271_56 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十三条（节选）　鼓励有条件的地方吸纳专业化、高素质人才建立专业化调解组织，对知识产权、大数据、金融等专业、行业领域矛盾纠纷开展调解工作。
政策表述与资格
-/
def check_5c30ecbae853_33 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方吸纳专业化、高素质人才建立专业化调解组织，对知识产权、大数据、金融等专业、行业领域矛盾纠纷开展调解工作"⟩
theorem rule_5c30ecbae853_33 (e : Evidence) (cs : List Claim) :
    review check_5c30ecbae853_33 e cs = .matchesText ↔ applies check_5c30ecbae853_33 e cs :=
  matches_iff check_5c30ecbae853_33 e cs
example : tests check_5c30ecbae853_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十四条（节选）　鼓励设立心理工作室，为矛盾纠纷当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务。
政策表述与事项
-/
def check_5c30ecbae853_34 : Rule := ⟨"", [.encourage], .none, "设立心理工作室，为矛盾纠纷当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务"⟩
theorem rule_5c30ecbae853_34 (e : Evidence) (cs : List Claim) :
    review check_5c30ecbae853_34 e cs = .matchesText ↔ applies check_5c30ecbae853_34 e cs :=
  matches_iff check_5c30ecbae853_34 e cs
example : tests check_5c30ecbae853_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第八条（节选）　鼓励新闻媒体开展管道保护法律、法规和管道保护知识的公益宣传，对危害管道的行为进行舆论监督。
政策表述与事项
-/
def check_6e85c9b5517a_8 : Rule := ⟨"", [.encourage], .none, "新闻媒体开展管道保护法律、法规和管道保护知识的公益宣传，对危害管道的行为进行舆论监督"⟩
theorem rule_6e85c9b5517a_8 (e : Evidence) (cs : List Claim) :
    review check_6e85c9b5517a_8 e cs = .matchesText ↔ applies check_6e85c9b5517a_8 e cs :=
  matches_iff check_6e85c9b5517a_8 e cs
example : tests check_6e85c9b5517a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十四条（节选）　鼓励运用大数据、云计算、人工智能等数字技术，优化提升矿产资源勘查技术，加强关键技术的自主创新，提高矿产资源勘查综合能力。
政策表述与事项
-/
def check_7d8b127ab40a_24 : Rule := ⟨"", [.encourage], .none, "运用大数据、云计算、人工智能等数字技术，优化提升矿产资源勘查技术，加强关键技术的自主创新，提高矿产资源勘查综合能力"⟩
theorem rule_7d8b127ab40a_24 (e : Evidence) (cs : List Claim) :
    review check_7d8b127ab40a_24 e cs = .matchesText ↔ applies check_7d8b127ab40a_24 e cs :=
  matches_iff check_7d8b127ab40a_24 e cs
example : tests check_7d8b127ab40a_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十九条（节选）　鼓励采矿权人与高等院校、科研机构合作，开展矿产资源综合利用关键技术攻关和科技成果转化。
政策表述与事项
-/
def check_7d8b127ab40a_29 : Rule := ⟨"", [.encourage], .none, "采矿权人与高等院校、科研机构合作，开展矿产资源综合利用关键技术攻关和科技成果转化"⟩
theorem rule_7d8b127ab40a_29 (e : Evidence) (cs : List Claim) :
    review check_7d8b127ab40a_29 e cs = .matchesText ↔ applies check_7d8b127ab40a_29 e cs :=
  matches_iff check_7d8b127ab40a_29 e cs
example : tests check_7d8b127ab40a_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十四条（节选）　县级以上人民政府引导市场主体推进煤、磷、铝、锰、氟等各类矿产资源精深加工，促进矿产资源采掘、选冶、加工一体化发展，延伸产业链条。
政策表述与事项
-/
def check_7d8b127ab40a_34 : Rule := ⟨"县级以上人民政府", [.guide], .none, "市场主体推进煤、磷、铝、锰、氟等各类矿产资源精深加工，促进矿产资源采掘、选冶、加工一体化发展，延伸产业链条"⟩
theorem rule_7d8b127ab40a_34 (e : Evidence) (cs : List Claim) :
    review check_7d8b127ab40a_34 e cs = .matchesText ↔ applies check_7d8b127ab40a_34 e cs :=
  matches_iff check_7d8b127ab40a_34 e cs
example : tests check_7d8b127ab40a_34 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第八条（节选）　鼓励和支持社会各方共同参与社会信用体系建设，共同推动守信联合激励和失信联合惩戒，积极参与诚信教育和信用监督活动，弘扬守信光荣、失信可耻的社会风气。
政策表述与事项
-/
def check_12718b360098_8 : Rule := ⟨"", [.encourage, .support], .none, "社会各方共同参与社会信用体系建设，共同推动守信联合激励和失信联合惩戒，积极参与诚信教育和信用监督活动，弘扬守信光荣、失信可耻的社会风气"⟩
theorem rule_12718b360098_8 (e : Evidence) (cs : List Claim) :
    review check_12718b360098_8 e cs = .matchesText ↔ applies check_12718b360098_8 e cs :=
  matches_iff check_12718b360098_8 e cs
example : tests check_12718b360098_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十三条（节选）　鼓励信用主体以声明、自主申报、社会承诺等形式，向信用信息共享平台提供自身社会信用信息，并保证信息真实、合法。
政策表述与事项
-/
def check_12718b360098_13 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自主申报、社会承诺等形式，向信用信息共享平台提供自身社会信用信息，并保证信息真实、合法"⟩
theorem rule_12718b360098_13 (e : Evidence) (cs : List Claim) :
    review check_12718b360098_13 e cs = .matchesText ↔ applies check_12718b360098_13 e cs :=
  matches_iff check_12718b360098_13 e cs
example : tests check_12718b360098_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四十七条（节选）　鼓励行业协会商会与信用服务机构合作，按照公平、自愿原则，开展业内信用等级分类和信用评价，依据章程对信用状况良好的信用主体采取重点推荐、提升会员级别等激励措施，对失信主体采取业内警告、通报批评、降低会员级别、取消会员资格等惩戒措施。
政策表述与事项
-/
def check_12718b360098_47 : Rule := ⟨"", [.encourage], .none, "行业协会商会与信用服务机构合作，按照公平、自愿原则，开展业内信用等级分类和信用评价，依据章程对信用状况良好的信用主体采取重点推荐、提升会员级别等激励措施，对失信主体采取业内警告、通报批评、降低会员级别、取消会员资格等惩戒措施"⟩
theorem rule_12718b360098_47 (e : Evidence) (cs : List Claim) :
    review check_12718b360098_47 e cs = .matchesText ↔ applies check_12718b360098_47 e cs :=
  matches_iff check_12718b360098_47 e cs
example : tests check_12718b360098_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四十九条（节选）　鼓励市场主体在市场准入前向社会作出公开承诺，违法失信经营后自愿接受约束和惩戒。
政策表述与事项
-/
def check_12718b360098_49 : Rule := ⟨"", [.encourage], .none, "市场主体在市场准入前向社会作出公开承诺，违法失信经营后自愿接受约束和惩戒"⟩
theorem rule_12718b360098_49 (e : Evidence) (cs : List Claim) :
    review check_12718b360098_49 e cs = .matchesText ↔ applies check_12718b360098_49 e cs :=
  matches_iff check_12718b360098_49 e cs
example : tests check_12718b360098_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十四条（节选）　鼓励国内外组织和个人资助科学研究和技术开发以及对科技人才的奖励，允许以个人或者组织名义依法设立科技专项资金。
政策表述与事项
-/
def check_4f9d5559754f_14 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人资助科学研究和技术开发以及对科技人才的奖励，允许以个人或者组织名义依法设立科技专项资金"⟩
theorem rule_4f9d5559754f_14 (e : Evidence) (cs : List Claim) :
    review check_4f9d5559754f_14 e cs = .matchesText ↔ applies check_4f9d5559754f_14 e cs :=
  matches_iff check_4f9d5559754f_14 e cs
example : tests check_4f9d5559754f_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第七条（节选）　鼓励、支持科学技术研究开发机构、高等学校、企业等发挥自身优势，加强基础研究，推动原始创新。
政策表述与事项
-/
def check_48c96caf5639_7 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等学校、企业等发挥自身优势，加强基础研究，推动原始创新"⟩
theorem rule_48c96caf5639_7 (e : Evidence) (cs : List Claim) :
    review check_48c96caf5639_7 e cs = .matchesText ↔ applies check_48c96caf5639_7 e cs :=
  matches_iff check_48c96caf5639_7 e cs
example : tests check_48c96caf5639_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第八条（节选）　鼓励、支持科学技术研究开发机构、高等学校、企业等发挥自身优势，开展关键核心技术攻关。
政策表述与事项
-/
def check_48c96caf5639_8 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等学校、企业等发挥自身优势，开展关键核心技术攻关"⟩
theorem rule_48c96caf5639_8 (e : Evidence) (cs : List Claim) :
    review check_48c96caf5639_8 e cs = .matchesText ↔ applies check_48c96caf5639_8 e cs :=
  matches_iff check_48c96caf5639_8 e cs
example : tests check_48c96caf5639_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十条（节选）　鼓励企业增加科技创新投入，加强信息化建设，研究开发新产品、新技术、新工艺，形成自主知识产权。
政策表述与事项
-/
def check_48c96caf5639_20 : Rule := ⟨"", [.encourage], .none, "企业增加科技创新投入，加强信息化建设，研究开发新产品、新技术、新工艺，形成自主知识产权"⟩
theorem rule_48c96caf5639_20 (e : Evidence) (cs : List Claim) :
    review check_48c96caf5639_20 e cs = .matchesText ↔ applies check_48c96caf5639_20 e cs :=
  matches_iff check_48c96caf5639_20 e cs
example : tests check_48c96caf5639_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十五条（节选）　鼓励、支持科学技术研究开发机构、高等学校、企业、社会组织等开展国际科技合作与交流，融入全球科技创新网络，加快对国外先进技术和科技成果引进消化吸收再创新，提升创新能力。
政策表述与事项
-/
def check_48c96caf5639_35 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等学校、企业、社会组织等开展国际科技合作与交流，融入全球科技创新网络，加快对国外先进技术和科技成果引进消化吸收再创新，提升创新能力"⟩
theorem rule_48c96caf5639_35 (e : Evidence) (cs : List Claim) :
    review check_48c96caf5639_35 e cs = .matchesText ↔ applies check_48c96caf5639_35 e cs :=
  matches_iff check_48c96caf5639_35 e cs
example : tests check_48c96caf5639_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
