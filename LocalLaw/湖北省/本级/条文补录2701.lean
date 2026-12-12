import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十四条（节选）　在示范区设立的仲裁机构应当依据法律、法规并借鉴国际民商事仲裁惯例，创新和完善仲裁规则，
遵照依据核对
-/
def check_db4bbb9103b7_44 : Rule := ⟨"在示范区设立的仲裁机构", .source, "依据", "法律、法规并借鉴国际民商事仲裁惯例", "创新和完善仲裁规则"⟩
theorem rule_db4bbb9103b7_44 (e : Evidence) :
    review check_db4bbb9103b7_44 e = .met ↔ fulfilled check_db4bbb9103b7_44 e :=
  met_iff check_db4bbb9103b7_44 e
example : tests check_db4bbb9103b7_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十七条（节选）　仲裁机构应当依据中国缔结的国际条约、法律法规并借鉴国际商事仲裁惯例，适应自贸试验区特点，
遵照依据核对
-/
def check_42a3bf1a96dd_67 : Rule := ⟨"仲裁机构", .source, "依据", "中国缔结的国际条约、法律法规并借鉴国际商事仲裁惯例", "适应自贸试验区特点"⟩
theorem rule_42a3bf1a96dd_67 (e : Evidence) :
    review check_42a3bf1a96dd_67 e = .met ↔ fulfilled check_42a3bf1a96dd_67 e :=
  met_iff check_42a3bf1a96dd_67 e
example : tests check_42a3bf1a96dd_67 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第九条（节选）　乡村振兴规划的编制，应当与国土空间规划相衔接，
衔接关系核对
-/
def check_e980e999d395_9 : Rule := ⟨"乡村振兴规划的编制，", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_e980e999d395_9 (e : Evidence) :
    review check_e980e999d395_9 e = .met ↔ fulfilled check_e980e999d395_9 e :=
  met_iff check_e980e999d395_9 e
example : tests check_e980e999d395_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十三条（节选）　法制委员会应当根据常务委员会组成人员、有关专门委员会和各方面提出的意见，作审议情况的说明和提出批准的决议草案。
遵照依据核对
-/
def check_d82efa15a255_13 : Rule := ⟨"法制委员会", .source, "根据", "常务委员会组成人员、有关专门委员会和各方面提出的意见", "作审议情况的说明和提出批准的决议草案"⟩
theorem rule_d82efa15a255_13 (e : Evidence) :
    review check_d82efa15a255_13 e = .met ↔ fulfilled check_d82efa15a255_13 e :=
  met_iff check_d82efa15a255_13 e
example : tests check_d82efa15a255_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第九条（节选）　代表联名提出的，领衔代表应当通过介绍情况、集体讨论等方式，使其他联名代表了解建议、批评和意见的内容，
明示途径核对
-/
def check_b3036c6a0651_9 : Rule := ⟨"代表联名提出的，领衔代表", .means, "通过", "介绍情况、集体讨论等方式", "使其他联名代表了解建议、批评和意见的内容"⟩
theorem rule_b3036c6a0651_9 (e : Evidence) :
    review check_b3036c6a0651_9 e = .met ↔ fulfilled check_b3036c6a0651_9 e :=
  met_iff check_b3036c6a0651_9 e
example : tests check_b3036c6a0651_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十二条（节选）　省监察委员会、省高级人民法院、省人民检察院提请常委会会议审议的人事任免事项，应当按照法定程序办理。
遵照依据核对
-/
def check_38997af1f283_22 : Rule := ⟨"省监察委员会、省高级人民法院、省人民检察院提请常委会会议审议的人事任免事项，", .source, "按照", "法定程序", "办理"⟩
theorem rule_38997af1f283_22 (e : Evidence) :
    review check_38997af1f283_22 e = .met ↔ fulfilled check_38997af1f283_22 e :=
  met_iff check_38997af1f283_22 e
example : tests check_38997af1f283_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第八条（节选）　履行出资人职责的机构应当按照国家有关规定，定期向本级人民政府报告有关国有资产总量、结构、变动、收益等情况。
遵照依据核对
-/
def check_1607f82761db_8 : Rule := ⟨"履行出资人职责的机构", .source, "按照", "国家有关规定", "定期向本级人民政府报告有关国有资产总量、结构、变动、收益等情况"⟩
theorem rule_1607f82761db_8 (e : Evidence) :
    review check_1607f82761db_8 e = .met ↔ fulfilled check_1607f82761db_8 e :=
  met_iff check_1607f82761db_8 e
example : tests check_1607f82761db_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第八条（节选）　女职工代表比例应当与企业女职工所占全体职工人数的比例相适应。
适应关系核对
-/
def check_b9e68fa0a43b_8 : Rule := ⟨"女职工代表比例", .relation, "与", "企业女职工所占全体职工人数的比例", "相适应"⟩
theorem rule_b9e68fa0a43b_8 (e : Evidence) :
    review check_b9e68fa0a43b_8 e = .met ↔ fulfilled check_b9e68fa0a43b_8 e :=
  met_iff check_b9e68fa0a43b_8 e
example : tests check_b9e68fa0a43b_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十三条（节选）　公共图书馆应当按照国家公布的标准和技术规范，对新入藏的文献信息及时加工、整序，
遵照依据核对
-/
def check_50741d75a530_23 : Rule := ⟨"公共图书馆", .source, "按照", "国家公布的标准和技术规范", "对新入藏的文献信息及时加工、整序"⟩
theorem rule_50741d75a530_23 (e : Evidence) :
    review check_50741d75a530_23 e = .met ↔ fulfilled check_50741d75a530_23 e :=
  met_iff check_50741d75a530_23 e
example : tests check_50741d75a530_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十五条（节选）　村（居）法律顾问应当按照有关规定为村（居）治理提供法律意见，为村（居）民提供法律咨询，
遵照依据核对
-/
def check_bd33d7233293_15 : Rule := ⟨"村（居）法律顾问", .source, "按照", "有关规定为村（居）治理提供法律意见", "为村（居）民提供法律咨询"⟩
theorem rule_bd33d7233293_15 (e : Evidence) :
    review check_bd33d7233293_15 e = .met ↔ fulfilled check_bd33d7233293_15 e :=
  met_iff check_bd33d7233293_15 e
example : tests check_bd33d7233293_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当采取措施，健全保障供养对象权益的各项制度，
明示途径核对
-/
def check_d1ef06c1e5ea_6 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .means, "采取", "措施", "健全保障供养对象权益的各项制度"⟩
theorem rule_d1ef06c1e5ea_6 (e : Evidence) :
    review check_d1ef06c1e5ea_6 e = .met ↔ fulfilled check_d1ef06c1e5ea_6 e :=
  met_iff check_d1ef06c1e5ea_6 e
example : tests check_d1ef06c1e5ea_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十九条（节选）　各级人民政府及其相关部门、企业事业单位应当采取措施，对分散供养对象的基本生活保障支出给予政策优惠。
明示途径核对
-/
def check_d1ef06c1e5ea_19 : Rule := ⟨"各级人民政府及其相关部门、企业事业单位", .means, "采取", "措施", "对分散供养对象的基本生活保障支出给予政策优惠"⟩
theorem rule_d1ef06c1e5ea_19 (e : Evidence) :
    review check_d1ef06c1e5ea_19 e = .met ↔ fulfilled check_d1ef06c1e5ea_19 e :=
  met_iff check_d1ef06c1e5ea_19 e
example : tests check_d1ef06c1e5ea_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第八条（节选）　农村公路规划应当根据国民经济和社会发展以及人民群众生产生活、农业生态环境的实际编制，
遵照依据核对
-/
def check_d1ff492bedb4_8 : Rule := ⟨"农村公路规划", .source, "根据", "国民经济和社会发展以及人民群众生产生活、农业生态环境的实际", "编制"⟩
theorem rule_d1ff492bedb4_8 (e : Evidence) :
    review check_d1ff492bedb4_8 e = .met ↔ fulfilled check_d1ff492bedb4_8 e :=
  met_iff check_d1ff492bedb4_8 e
example : tests check_d1ff492bedb4_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十三条（节选）　县级以上人民政府应当按照土地整理规划，因地制宜推进农村土地集中连片整治，
遵照依据核对
-/
def check_5f82e110aae9_33 : Rule := ⟨"县级以上人民政府", .source, "按照", "土地整理规划", "因地制宜推进农村土地集中连片整治"⟩
theorem rule_5f82e110aae9_33 (e : Evidence) :
    review check_5f82e110aae9_33 e = .met ↔ fulfilled check_5f82e110aae9_33 e :=
  met_iff check_5f82e110aae9_33 e
example : tests check_5f82e110aae9_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十五条（节选）　土壤污染防治规划应当与土地利用总体规划、城乡规划相衔接。
衔接关系核对
-/
def check_b306c911ce54_15 : Rule := ⟨"土壤污染防治规划", .relation, "与", "土地利用总体规划、城乡规划", "相衔接"⟩
theorem rule_b306c911ce54_15 (e : Evidence) :
    review check_b306c911ce54_15 e = .met ↔ fulfilled check_b306c911ce54_15 e :=
  met_iff check_b306c911ce54_15 e
example : tests check_b306c911ce54_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十七条（节选）　采矿权人在采矿过程中，必须按照边开采边恢复的原则，对因采矿活动破坏的矿山地质环境及时进行恢复治理。
遵照依据核对
-/
def check_0c3a3bae48f9_17 : Rule := ⟨"采矿权人在采矿过程中，", .source, "按照", "边开采边恢复的原则", "对因采矿活动破坏的矿山地质环境及时进行恢复治理"⟩
theorem rule_0c3a3bae48f9_17 (e : Evidence) :
    review check_0c3a3bae48f9_17 e = .met ↔ fulfilled check_0c3a3bae48f9_17 e :=
  met_iff check_0c3a3bae48f9_17 e
example : tests check_0c3a3bae48f9_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十七条（节选）　乡镇、村庄行政区划调整方案，应当与城乡规划中有关布局规划相衔接。
衔接关系核对
-/
def check_8182a9dcd187_27 : Rule := ⟨"乡镇、村庄行政区划调整方案，", .relation, "与", "城乡规划中有关布局规划", "相衔接"⟩
theorem rule_8182a9dcd187_27 (e : Evidence) :
    review check_8182a9dcd187_27 e = .met ↔ fulfilled check_8182a9dcd187_27 e :=
  met_iff check_8182a9dcd187_27 e
example : tests check_8182a9dcd187_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十五条（节选）　市、县人民政府应当按照水污染防治法律法规关于饮用水水源保护区的规定，组织生态环境等部门完善特别保护制度和措施，
遵照依据核对
-/
def check_8d89cff50cae_15 : Rule := ⟨"市、县人民政府", .source, "按照", "水污染防治法律法规关于饮用水水源保护区的规定", "组织生态环境等部门完善特别保护制度和措施"⟩
theorem rule_8d89cff50cae_15 (e : Evidence) :
    review check_8d89cff50cae_15 e = .met ↔ fulfilled check_8d89cff50cae_15 e :=
  met_iff check_8d89cff50cae_15 e
example : tests check_8d89cff50cae_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第九条（节选）　中小企业发展专项资金应当采取贷款贴息、政府购买服务、资助、奖励等方式安排使用，
明示途径核对
-/
def check_d76a19df33c5_9 : Rule := ⟨"中小企业发展专项资金", .means, "采取", "贷款贴息、政府购买服务、资助、奖励等方式", "安排使用"⟩
theorem rule_d76a19df33c5_9 (e : Evidence) :
    review check_d76a19df33c5_9 e = .met ↔ fulfilled check_d76a19df33c5_9 e :=
  met_iff check_d76a19df33c5_9 e
example : tests check_d76a19df33c5_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十六条（节选）　对涉及人体健康、人身财产安全和关系国计民生的产品，市场监督管理部门应当通过严格生产许可证、强制性产品认证制度，加强监督管理。
明示途径核对
-/
def check_eb8144c73feb_16 : Rule := ⟨"对涉及人体健康、人身财产安全和关系国计民生的产品，市场监督管理部门", .means, "通过", "严格生产许可证、强制性产品认证制度", "加强监督管理"⟩
theorem rule_eb8144c73feb_16 (e : Evidence) :
    review check_eb8144c73feb_16 e = .met ↔ fulfilled check_eb8144c73feb_16 e :=
  met_iff check_eb8144c73feb_16 e
example : tests check_eb8144c73feb_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十六条（节选）　县级以上国防动员委员会及其专业办公室在编制国防动员计划时，应当与国民经济和社会发展计划相协调，
协调关系核对
-/
def check_34a2ba448c9c_16 : Rule := ⟨"县级以上国防动员委员会及其专业办公室在编制国防动员计划时，", .relation, "与", "国民经济和社会发展计划", "相协调"⟩
theorem rule_34a2ba448c9c_16 (e : Evidence) :
    review check_34a2ba448c9c_16 e = .met ↔ fulfilled check_34a2ba448c9c_16 e :=
  met_iff check_34a2ba448c9c_16 e
example : tests check_34a2ba448c9c_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十六条（节选）　师范专业毕业生应当按照培养目标，分配到教育教学岗位工作。
遵照依据核对
-/
def check_db3efb96d407_16 : Rule := ⟨"师范专业毕业生", .source, "按照", "培养目标", "分配到教育教学岗位工作"⟩
theorem rule_db3efb96d407_16 (e : Evidence) :
    review check_db3efb96d407_16 e = .met ↔ fulfilled check_db3efb96d407_16 e :=
  met_iff check_db3efb96d407_16 e
example : tests check_db3efb96d407_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十七条（节选）　对因父母进城务工而随父母进城接受义务教育的未成年人，流入地人民政府应当采取措施，保障其享有与当地城镇居民子女同等的受教育权；
明示途径核对
-/
def check_e363feb4d1f9_37 : Rule := ⟨"对因父母进城务工而随父母进城接受义务教育的未成年人，流入地人民政府", .means, "采取", "措施", "保障其享有与当地城镇居民子女同等的受教育权"⟩
theorem rule_e363feb4d1f9_37 (e : Evidence) :
    review check_e363feb4d1f9_37 e = .met ↔ fulfilled check_e363feb4d1f9_37 e :=
  met_iff check_e363feb4d1f9_37 e
example : tests check_e363feb4d1f9_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十七条（节选）　民族自治地方应当根据有关规定，发展以国家银行为主体的多种金融机构，
遵照依据核对
-/
def check_b8a9cbb76102_17 : Rule := ⟨"民族自治地方", .source, "根据", "有关规定", "发展以国家银行为主体的多种金融机构"⟩
theorem rule_b8a9cbb76102_17 (e : Evidence) :
    review check_b8a9cbb76102_17 e = .met ↔ fulfilled check_b8a9cbb76102_17 e :=
  met_iff check_b8a9cbb76102_17 e
example : tests check_b8a9cbb76102_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十五条（节选）　高等学校、中等专业学校、技工学校在招生时，应当按照国家和省里的规定，对民族自治地方的考生，
遵照依据核对
-/
def check_b8a9cbb76102_25 : Rule := ⟨"高等学校、中等专业学校、技工学校在招生时，", .source, "按照", "国家和省里的规定", "对民族自治地方的考生"⟩
theorem rule_b8a9cbb76102_25 (e : Evidence) :
    review check_b8a9cbb76102_25 e = .met ↔ fulfilled check_b8a9cbb76102_25 e :=
  met_iff check_b8a9cbb76102_25 e
example : tests check_b8a9cbb76102_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第八条（节选）　新增气象台站和大型气象设备，引进国外气象探测装备，应当按国家和省的有关规定实施。
遵照依据核对
-/
def check_cb57d4479c58_8 : Rule := ⟨"新增气象台站和大型气象设备，引进国外气象探测装备，", .source, "按", "国家和省的有关规定", "实施"⟩
theorem rule_cb57d4479c58_8 (e : Evidence) :
    review check_cb57d4479c58_8 e = .met ↔ fulfilled check_cb57d4479c58_8 e :=
  met_iff check_cb57d4479c58_8 e
example : tests check_cb57d4479c58_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第七条（节选）　县级以上人民政府及其有关部门，应当采取措施，鼓励和支持渔业生产的发展。
明示途径核对
-/
def check_0cb718d21210_7 : Rule := ⟨"县级以上人民政府及其有关部门，", .means, "采取", "措施", "鼓励和支持渔业生产的发展"⟩
theorem rule_0cb718d21210_7 (e : Evidence) :
    review check_0cb718d21210_7 e = .met ↔ fulfilled check_0cb718d21210_7 e :=
  met_iff check_0cb718d21210_7 e
example : tests check_0cb718d21210_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十三条（节选）　公路客运车辆、重型载货汽车、半挂牵引车、危险货物运输车应当按规定安装和使用符合国家标准的行驶记录设备。
遵照依据核对
-/
def check_c95c89e21102_13 : Rule := ⟨"公路客运车辆、重型载货汽车、半挂牵引车、危险货物运输车", .source, "按", "规定", "安装和使用符合国家标准的行驶记录设备"⟩
theorem rule_c95c89e21102_13 (e : Evidence) :
    review check_c95c89e21102_13 e = .met ↔ fulfilled check_c95c89e21102_13 e :=
  met_iff check_c95c89e21102_13 e
example : tests check_c95c89e21102_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十八条（节选）　县级以上人民政府应当按照《湖北省农业投资条例》的规定，每年在本级财政预算中安排资金，
遵照依据核对
-/
def check_b04108c9d107_28 : Rule := ⟨"县级以上人民政府", .source, "按照", "《湖北省农业投资条例》的规定", "每年在本级财政预算中安排资金"⟩
theorem rule_b04108c9d107_28 (e : Evidence) :
    review check_b04108c9d107_28 e = .met ↔ fulfilled check_b04108c9d107_28 e :=
  met_iff check_b04108c9d107_28 e
example : tests check_b04108c9d107_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十六条（节选）　新闻媒体应当通过各类报道和公益广告等多种形式，开展经常性的家庭教育公益性宣传，
明示途径核对
-/
def check_ab603a8d45d2_46 : Rule := ⟨"新闻媒体", .means, "通过", "各类报道和公益广告等多种形式", "开展经常性的家庭教育公益性宣传"⟩
theorem rule_ab603a8d45d2_46 (e : Evidence) :
    review check_ab603a8d45d2_46 e = .met ↔ fulfilled check_ab603a8d45d2_46 e :=
  met_iff check_ab603a8d45d2_46 e
example : tests check_ab603a8d45d2_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十九条（节选）　各级人民政府在资源开采型城市和独立工矿区发展与市场需求相适应的产业，有关部门应当采取区域协作、劳务输出、移民搬迁等措施，引导劳动者转移就业。
明示途径核对
-/
def check_436973e351c5_29 : Rule := ⟨"各级人民政府在资源开采型城市和独立工矿区发展与市场需求相适应的产业，有关部门", .means, "采取", "区域协作、劳务输出、移民搬迁等措施", "引导劳动者转移就业"⟩
theorem rule_436973e351c5_29 (e : Evidence) :
    review check_436973e351c5_29 e = .met ↔ fulfilled check_436973e351c5_29 e :=
  met_iff check_436973e351c5_29 e
example : tests check_436973e351c5_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十七条（节选）　迁建广播电视设施应当按照先建设后拆除的原则进行，
遵照依据核对
-/
def check_361ff688f952_17 : Rule := ⟨"迁建广播电视设施", .source, "按照", "先建设后拆除的原则", "进行"⟩
theorem rule_361ff688f952_17 (e : Evidence) :
    review check_361ff688f952_17 e = .met ↔ fulfilled check_361ff688f952_17 e :=
  met_iff check_361ff688f952_17 e
example : tests check_361ff688f952_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十五条（节选）　中标人应当按照合同的约定履行义务，
遵照依据核对
-/
def check_6f4ef5f0be3e_25 : Rule := ⟨"中标人", .source, "按照", "合同的约定", "履行义务"⟩
theorem rule_6f4ef5f0be3e_25 (e : Evidence) :
    review check_6f4ef5f0be3e_25 e = .met ↔ fulfilled check_6f4ef5f0be3e_25 e :=
  met_iff check_6f4ef5f0be3e_25 e
example : tests check_6f4ef5f0be3e_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第八条（节选）　民族乡（镇）人民政府的工作人员中，少数民族干部所占比例应当与少数民族人口比例相适应。
适应关系核对
-/
def check_862d13e5b518_8 : Rule := ⟨"民族乡（镇）人民政府的工作人员中，少数民族干部所占比例", .relation, "与", "少数民族人口比例", "相适应"⟩
theorem rule_862d13e5b518_8 (e : Evidence) :
    review check_862d13e5b518_8 e = .met ↔ fulfilled check_862d13e5b518_8 e :=
  met_iff check_862d13e5b518_8 e
example : tests check_862d13e5b518_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十三条（节选）　民族街的街道居民委员会成员中，散居少数民族公民所占比例应当与其人口比例相适应。
适应关系核对
-/
def check_862d13e5b518_13 : Rule := ⟨"民族街的街道居民委员会成员中，散居少数民族公民所占比例", .relation, "与", "其人口比例", "相适应"⟩
theorem rule_862d13e5b518_13 (e : Evidence) :
    review check_862d13e5b518_13 e = .met ↔ fulfilled check_862d13e5b518_13 e :=
  met_iff check_862d13e5b518_13 e
example : tests check_862d13e5b518_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第二十一条（节选）　公共管理和服务机构应当按照国家和省有关规定，对收集、管理的公共数据进行分类分级管理。
遵照依据核对
-/
def check_20f8718c0a5b_21 : Rule := ⟨"公共管理和服务机构", .source, "按照", "国家和省有关规定", "对收集、管理的公共数据进行分类分级管理"⟩
theorem rule_20f8718c0a5b_21 (e : Evidence) :
    review check_20f8718c0a5b_21 e = .met ↔ fulfilled check_20f8718c0a5b_21 e :=
  met_iff check_20f8718c0a5b_21 e
example : tests check_20f8718c0a5b_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十条（节选）　采用地源热泵技术的建筑项目，应当采取安全、环保的回灌措施，确保所抽取的地下水全部回灌；
明示途径核对
-/
def check_eb0208c26ead_30 : Rule := ⟨"采用地源热泵技术的建筑项目，", .means, "采取", "安全、环保的回灌措施", "确保所抽取的地下水全部回灌"⟩
theorem rule_eb0208c26ead_30 (e : Evidence) :
    review check_eb0208c26ead_30 e = .met ↔ fulfilled check_eb0208c26ead_30 e :=
  met_iff check_eb0208c26ead_30 e
example : tests check_eb0208c26ead_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第二十条（节选）　新建、改建、扩建建（构）筑物应当采取喷淋、覆盖、围挡、绿化、封闭施工等防尘措施，减少大气污染；
明示途径核对
-/
def check_abc73e5515db_20 : Rule := ⟨"新建、改建、扩建建（构）筑物", .means, "采取", "喷淋、覆盖、围挡、绿化、封闭施工等防尘措施", "减少大气污染"⟩
theorem rule_abc73e5515db_20 (e : Evidence) :
    review check_abc73e5515db_20 e = .met ↔ fulfilled check_abc73e5515db_20 e :=
  met_iff check_abc73e5515db_20 e
example : tests check_abc73e5515db_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十一条（节选）　县级以上人民代表大会常务委员会应当通过听取和审议专项工作报告、组织执法检查、开展专题询问、质询等方式，对本级人民政府水污染防治工作依法履行监督职责；
明示途径核对
-/
def check_11584eabb1f8_51 : Rule := ⟨"县级以上人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、组织执法检查、开展专题询问、质询等方式", "对本级人民政府水污染防治工作依法履行监督职责"⟩
theorem rule_11584eabb1f8_51 (e : Evidence) :
    review check_11584eabb1f8_51 e = .met ↔ fulfilled check_11584eabb1f8_51 e :=
  met_iff check_11584eabb1f8_51 e
example : tests check_11584eabb1f8_51 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十二条（节选）　渡口应当根据其渡运对象的种类、数量、水域情况和过渡要求，合理设置码头、引道，
遵照依据核对
-/
def check_9e49b8e8a7f1_52 : Rule := ⟨"渡口", .source, "根据", "其渡运对象的种类、数量、水域情况和过渡要求", "合理设置码头、引道"⟩
theorem rule_9e49b8e8a7f1_52 (e : Evidence) :
    review check_9e49b8e8a7f1_52 e = .met ↔ fulfilled check_9e49b8e8a7f1_52 e :=
  met_iff check_9e49b8e8a7f1_52 e
example : tests check_9e49b8e8a7f1_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第十五条（节选）　工会、共青团、妇联等组织应当根据其工作特点宣传和普及法律知识，
遵照依据核对
-/
def check_aee6523730c0_15 : Rule := ⟨"工会、共青团、妇联等组织", .source, "根据", "其工作特点", "宣传和普及法律知识"⟩
theorem rule_aee6523730c0_15 (e : Evidence) :
    review check_aee6523730c0_15 e = .met ↔ fulfilled check_aee6523730c0_15 e :=
  met_iff check_aee6523730c0_15 e
example : tests check_aee6523730c0_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十三条（节选）　经营者以广告、产品说明书、格式条款、店堂告示、通知、声明等方式向消费者作出的质量、价格、售后服务等承诺，视为与消费者的约定，经营者应当按照约定履行义务。
遵照依据核对
-/
def check_95bd2cc527c3_13 : Rule := ⟨"经营者以广告、产品说明书、格式条款、店堂告示、通知、声明等方式向消费者作出的质量、价格、售后服务等承诺，视为与消费者的约定，经营者", .source, "按照", "约定", "履行义务"⟩
theorem rule_95bd2cc527c3_13 (e : Evidence) :
    review check_95bd2cc527c3_13 e = .met ↔ fulfilled check_95bd2cc527c3_13 e :=
  met_iff check_95bd2cc527c3_13 e
example : tests check_95bd2cc527c3_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十条（节选）　清江流域市（州）人民政府应当依照相关规定划定本行政区域内清江支流的水功能区类别，报省人民政府批准后实施。
遵照依据核对
-/
def check_c29499afb362_10 : Rule := ⟨"清江流域市（州）人民政府", .source, "依照", "相关规定划定本行政区域内清江支流的水功能区类别", "报省人民政府批准后实施"⟩
theorem rule_c29499afb362_10 (e : Evidence) :
    review check_c29499afb362_10 e = .met ↔ fulfilled check_c29499afb362_10 e :=
  met_iff check_c29499afb362_10 e
example : tests check_c29499afb362_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第三十九条（节选）　清江流域内的水电站应当按照要求安装生态流量监测监控设施，
遵照依据核对
-/
def check_c29499afb362_39 : Rule := ⟨"清江流域内的水电站", .source, "按照", "要求", "安装生态流量监测监控设施"⟩
theorem rule_c29499afb362_39 (e : Evidence) :
    review check_c29499afb362_39 e = .met ↔ fulfilled check_c29499afb362_39 e :=
  met_iff check_c29499afb362_39 e
example : tests check_c29499afb362_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十八条（节选）　城区饮食业经营者，必须采取有效措施，防治油烟等有害物质对附近环境的污染。
明示途径核对
-/
def check_9b9720f8ac2b_18 : Rule := ⟨"城区饮食业经营者，", .means, "采取", "有效措施", "防治油烟等有害物质对附近环境的污染"⟩
theorem rule_9b9720f8ac2b_18 (e : Evidence) :
    review check_9b9720f8ac2b_18 e = .met ↔ fulfilled check_9b9720f8ac2b_18 e :=
  met_iff check_9b9720f8ac2b_18 e
example : tests check_9b9720f8ac2b_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十五条（节选）　电力设施建设应当按照电力发展规划及电力设施布局规划进行。
遵照依据核对
-/
def check_1bdfdbe77caf_15 : Rule := ⟨"电力设施建设", .source, "按照", "电力发展规划及电力设施布局规划", "进行"⟩
theorem rule_1bdfdbe77caf_15 (e : Evidence) :
    review check_1bdfdbe77caf_15 e = .met ↔ fulfilled check_1bdfdbe77caf_15 e :=
  met_iff check_1bdfdbe77caf_15 e
example : tests check_1bdfdbe77caf_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十四条（节选）　电梯机房内应当采取安装空调等通风降温措施，保证电梯机房内温度符合相关标准要求。
明示途径核对
-/
def check_12ea15f0c5c4_14 : Rule := ⟨"电梯机房内", .means, "采取", "安装空调等通风降温措施", "保证电梯机房内温度符合相关标准要求"⟩
theorem rule_12ea15f0c5c4_14 (e : Evidence) :
    review check_12ea15f0c5c4_14 e = .met ↔ fulfilled check_12ea15f0c5c4_14 e :=
  met_iff check_12ea15f0c5c4_14 e
example : tests check_12ea15f0c5c4_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十三条（节选）　省人民政府应当依据国家和省主体功能区划的统筹安排，指导各地建立与区域资源相协调的畜牧产业结构，
遵照依据核对
-/
def check_84aaa05e14de_13 : Rule := ⟨"省人民政府", .source, "依据", "国家和省主体功能区划的统筹安排", "指导各地建立与区域资源相协调的畜牧产业结构"⟩
theorem rule_84aaa05e14de_13 (e : Evidence) :
    review check_84aaa05e14de_13 e = .met ↔ fulfilled check_84aaa05e14de_13 e :=
  met_iff check_84aaa05e14de_13 e
example : tests check_84aaa05e14de_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当通过新闻报道、专题专栏、公益广告等形式，宣传和普及社会信用知识，
明示途径核对
-/
def check_6b9207781be9_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "新闻报道、专题专栏、公益广告等形式", "宣传和普及社会信用知识"⟩
theorem rule_6b9207781be9_8 (e : Evidence) :
    review check_6b9207781be9_8 e = .met ↔ fulfilled check_6b9207781be9_8 e :=
  met_iff check_6b9207781be9_8 e
example : tests check_6b9207781be9_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十九条（节选）　医疗卫生机构和旅游景点、公园、商场、机场、车站、码头、影剧院、体育场馆等经营管理单位，应当根据各自的特点，利用相应的场所，
遵照依据核对
-/
def check_b4ddbfb06af1_19 : Rule := ⟨"医疗卫生机构和旅游景点、公园、商场、机场、车站、码头、影剧院、体育场馆等经营管理单位，", .source, "根据", "各自的特点", "利用相应的场所"⟩
theorem rule_b4ddbfb06af1_19 (e : Evidence) :
    review check_b4ddbfb06af1_19 e = .met ↔ fulfilled check_b4ddbfb06af1_19 e :=
  met_iff check_b4ddbfb06af1_19 e
example : tests check_b4ddbfb06af1_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十一条（节选）　城镇新建民用建筑和既有大型公共建筑节能改造应当按照国家和本省有关规定，采用一种及以上可再生能源。
遵照依据核对
-/
def check_eae75f59858a_31 : Rule := ⟨"城镇新建民用建筑和既有大型公共建筑节能改造", .source, "按照", "国家和本省有关规定", "采用一种及以上可再生能源"⟩
theorem rule_eae75f59858a_31 (e : Evidence) :
    review check_eae75f59858a_31 e = .met ↔ fulfilled check_eae75f59858a_31 e :=
  met_iff check_eae75f59858a_31 e
example : tests check_eae75f59858a_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第九条（节选）　县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体，应当通过多种形式宣传老年教育，
明示途径核对
-/
def check_f8543bf344ec_9 : Rule := ⟨"县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体，", .means, "通过", "多种形式", "宣传老年教育"⟩
theorem rule_f8543bf344ec_9 (e : Evidence) :
    review check_f8543bf344ec_9 e = .met ↔ fulfilled check_f8543bf344ec_9 e :=
  met_iff check_f8543bf344ec_9 e
example : tests check_f8543bf344ec_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十三条（节选）　市（州）、县（市、区）人民政府退役军人工作主管部门应当按照省退役军人工作主管部门统一制定的编码规则，对零散英雄烈士纪念设施实行编码和数字化管理。
遵照依据核对
-/
def check_ebb28f10c8a3_23 : Rule := ⟨"市（州）、县（市、区）人民政府退役军人工作主管部门", .source, "按照", "省退役军人工作主管部门统一制定的编码规则", "对零散英雄烈士纪念设施实行编码和数字化管理"⟩
theorem rule_ebb28f10c8a3_23 (e : Evidence) :
    review check_ebb28f10c8a3_23 e = .met ↔ fulfilled check_ebb28f10c8a3_23 e :=
  met_iff check_ebb28f10c8a3_23 e
example : tests check_ebb28f10c8a3_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十六条（节选）　所作出的行政处罚应当与行政相对人违法行为的情节轻重及具体情况相适应；
适应关系核对
-/
def check_5c25e84629db_26 : Rule := ⟨"所作出的行政处罚", .relation, "与", "行政相对人违法行为的情节轻重及具体情况", "相适应"⟩
theorem rule_5c25e84629db_26 (e : Evidence) :
    review check_5c25e84629db_26 e = .met ↔ fulfilled check_5c25e84629db_26 e :=
  met_iff check_5c25e84629db_26 e
example : tests check_5c25e84629db_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第七条（节选）　行业协会应当按照章程建立健全行业经营自律规范、自律公约，
遵照依据核对
-/
def check_6d187b069b10_7 : Rule := ⟨"行业协会", .source, "按照", "章程", "建立健全行业经营自律规范、自律公约"⟩
theorem rule_6d187b069b10_7 (e : Evidence) :
    review check_6d187b069b10_7 e = .met ↔ fulfilled check_6d187b069b10_7 e :=
  met_iff check_6d187b069b10_7 e
example : tests check_6d187b069b10_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第八条（节选）　企业开展资源综合利用生产的产品应当依据国家标准、行业标准或地方标准组织生产，
遵照依据核对
-/
def check_1e422418cc69_8 : Rule := ⟨"企业开展资源综合利用生产的产品", .source, "依据", "国家标准、行业标准或地方标准", "组织生产"⟩
theorem rule_1e422418cc69_8 (e : Evidence) :
    review check_1e422418cc69_8 e = .met ↔ fulfilled check_1e422418cc69_8 e :=
  met_iff check_1e422418cc69_8 e
example : tests check_1e422418cc69_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四条（节选）　对非物质文化遗产应当采取认定、记录、建档等措施予以保存，
明示途径核对
-/
def check_2bdfbe7f95fd_4 : Rule := ⟨"对非物质文化遗产", .means, "采取", "认定、记录、建档等措施", "予以保存"⟩
theorem rule_2bdfbe7f95fd_4 (e : Evidence) :
    review check_2bdfbe7f95fd_4 e = .met ↔ fulfilled check_2bdfbe7f95fd_4 e :=
  met_iff check_2bdfbe7f95fd_4 e
example : tests check_2bdfbe7f95fd_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十二条（节选）　风景名胜区内建设项目的选址、布局及其造型、风格、色调、高度、体量等，应当与周围景观、文物古迹和生态环境相协调，
协调关系核对
-/
def check_bb41621a16cb_22 : Rule := ⟨"风景名胜区内建设项目的选址、布局及其造型、风格、色调、高度、体量等，", .relation, "与", "周围景观、文物古迹和生态环境", "相协调"⟩
theorem rule_bb41621a16cb_22 (e : Evidence) :
    review check_bb41621a16cb_22 e = .met ↔ fulfilled check_bb41621a16cb_22 e :=
  met_iff check_bb41621a16cb_22 e
example : tests check_bb41621a16cb_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十八条（节选）　风景名胜区管理机构应当根据风景名胜区规划，合理利用风景名胜资源，
遵照依据核对
-/
def check_bb41621a16cb_28 : Rule := ⟨"风景名胜区管理机构", .source, "根据", "风景名胜区规划", "合理利用风景名胜资源"⟩
theorem rule_bb41621a16cb_28 (e : Evidence) :
    review check_bb41621a16cb_28 e = .met ↔ fulfilled check_bb41621a16cb_28 e :=
  met_iff check_bb41621a16cb_28 e
example : tests check_bb41621a16cb_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十三条（节选）　在高速公路规划、建设和经营管理过程中，应当采取措施，保护生态环境和文物古迹，
明示途径核对
-/
def check_b3ba3e7c2f82_13 : Rule := ⟨"在高速公路规划、建设和经营管理过程中，", .means, "采取", "措施", "保护生态环境和文物古迹"⟩
theorem rule_b3ba3e7c2f82_13 (e : Evidence) :
    review check_b3ba3e7c2f82_13 e = .met ↔ fulfilled check_b3ba3e7c2f82_13 e :=
  met_iff check_b3ba3e7c2f82_13 e
example : tests check_b3ba3e7c2f82_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
