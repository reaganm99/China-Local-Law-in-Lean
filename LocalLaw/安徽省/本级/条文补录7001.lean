import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第七条（节选）　对特定区域的政策措施，有利于自贸试验区发展的，自贸试验区可以直接适用。
条件与规范方向核对
-/
def check_9698b9dfea35_7 : Rule :=
  ⟨"对特定区域的政策措施，有利于自贸试验区发展", .condition, "自贸试验区", .option, "直接适用"⟩
theorem rule_9698b9dfea35_7 (e : Evidence) :
    (review check_9698b9dfea35_7 e = .missing ∨ review check_9698b9dfea35_7 e = .prohibited) ↔
    conflict check_9698b9dfea35_7 e := conflict_iff check_9698b9dfea35_7 e
example : tests check_9698b9dfea35_7 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十八条（节选）　在任期内一般不应变动，个别确需变动的，由本人向人民代表大会书面提出辞职，在人民代表大会决定接受辞职前，不得离职。
事项发生阶段核对
-/
def check_c2c6ff74b783_28 : Rule :=
  ⟨"在任期内一般不应变动，个别确需变动的，由本人向人民代表大会书面提出辞职，在人民代表大会决定接受辞职", .before, "", .ban, "离职"⟩
theorem rule_c2c6ff74b783_28 (e : Evidence) :
    (review check_c2c6ff74b783_28 e = .missing ∨ review check_c2c6ff74b783_28 e = .prohibited) ↔
    conflict check_c2c6ff74b783_28 e := conflict_iff check_c2c6ff74b783_28 e
example : tests check_c2c6ff74b783_28 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .prohibited, .wrongPhase, .wrongPhase] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十九条（节选）　破产案件经人民法院裁定受理后，破产管理人持人民法院相关文书通知债权人及相关单位进行财产解封的，债权人及相关单位应当予以配合。
条件与规范方向核对
-/
def check_7582db11e014_19 : Rule :=
  ⟨"破产案件经人民法院裁定受理后，破产管理人持人民法院相关文书通知债权人及相关单位进行财产解封", .condition, "债权人及相关单位", .duty, "予以配合"⟩
theorem rule_7582db11e014_19 (e : Evidence) :
    (review check_7582db11e014_19 e = .missing ∨ review check_7582db11e014_19 e = .prohibited) ↔
    conflict check_7582db11e014_19 e := conflict_iff check_7582db11e014_19 e
example : tests check_7582db11e014_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第二十九条（节选）　科技人员符合国家安全管理规定，经所在高等院校、科研院所同意，离岗在本省转化科技成果、创办战略性新兴产业企业的，可以在三年内保留人事关系，与原单位在岗人员同等享受参加职称评聘、岗位等级晋升和社会保险等方面的权利。
条件与规范方向核对
-/
def check_7e7f5cd456b2_29 : Rule :=
  ⟨"科技人员符合国家安全管理规定，经所在高等院校、科研院所同意，离岗在本省转化科技成果、创办战略性新兴产业企业", .condition, "", .option, "在三年内保留人事关系，与原单位在岗人员同等享受参加职称评聘、岗位等级晋升和社会保险等方面的权利"⟩
theorem rule_7e7f5cd456b2_29 (e : Evidence) :
    (review check_7e7f5cd456b2_29 e = .missing ∨ review check_7e7f5cd456b2_29 e = .prohibited) ↔
    conflict check_7e7f5cd456b2_29 e := conflict_iff check_7e7f5cd456b2_29 e
example : tests check_7e7f5cd456b2_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十八条（节选）　受赠人未征得捐赠人的许可，擅自改变捐赠财产的性质、用途的，县级以上人民政府有关部门应当责令改正，给予警告；
条件与规范方向核对
-/
def check_0cd88a91fe5b_18 : Rule :=
  ⟨"受赠人未征得捐赠人的许可，擅自改变捐赠财产的性质、用途", .condition, "县级以上人民政府有关部门", .duty, "责令改正，给予警告"⟩
theorem rule_0cd88a91fe5b_18 (e : Evidence) :
    (review check_0cd88a91fe5b_18 e = .missing ∨ review check_0cd88a91fe5b_18 e = .prohibited) ↔
    conflict check_0cd88a91fe5b_18 e := conflict_iff check_0cd88a91fe5b_18 e
example : tests check_0cd88a91fe5b_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十五条（节选）　违反本条例规定，未经依法登记从事司法鉴定业务的，设区的市人民政府司法行政部门应当责令其停止司法鉴定活动；
条件与规范方向核对
-/
def check_f750bbe7913a_45 : Rule :=
  ⟨"违反本条例规定，未经依法登记从事司法鉴定业务", .condition, "设区的市人民政府司法行政部门", .duty, "责令其停止司法鉴定活动"⟩
theorem rule_f750bbe7913a_45 (e : Evidence) :
    (review check_f750bbe7913a_45 e = .missing ∨ review check_f750bbe7913a_45 e = .prohibited) ↔
    conflict check_f750bbe7913a_45 e := conflict_iff check_f750bbe7913a_45 e
example : tests check_f750bbe7913a_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第五十六条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_c6e0413dde15_56 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_c6e0413dde15_56 (e : Evidence) :
    (review check_c6e0413dde15_56 e = .missing ∨ review check_c6e0413dde15_56 e = .prohibited) ↔
    conflict check_c6e0413dde15_56 e := conflict_iff check_c6e0413dde15_56 e
example : tests check_c6e0413dde15_56 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十八条（节选）　按照建设法律、法规规定，责令限期拆除违法建筑物、构筑物或者其他设施的，违法当事人应当自行拆除。
条件与规范方向核对
-/
def check_3ba6a20c9171_18 : Rule :=
  ⟨"按照建设法律、法规规定，责令限期拆除违法建筑物、构筑物或者其他设施", .condition, "违法当事人", .duty, "自行拆除"⟩
theorem rule_3ba6a20c9171_18 (e : Evidence) :
    (review check_3ba6a20c9171_18 e = .missing ∨ review check_3ba6a20c9171_18 e = .prohibited) ↔
    conflict check_3ba6a20c9171_18 e := conflict_iff check_3ba6a20c9171_18 e
example : tests check_3ba6a20c9171_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第十条（节选）　为促销产品，赠与或者奖励消费者其他产品的，赠与者或者奖励者应当依法对所赠与或者奖励的产品质量负责。
条件与规范方向核对
-/
def check_2ddd2eea2da8_10 : Rule :=
  ⟨"为促销产品，赠与或者奖励消费者其他产品", .condition, "赠与者或者奖励者", .duty, "依法对所赠与或者奖励的产品质量负责"⟩
theorem rule_2ddd2eea2da8_10 (e : Evidence) :
    (review check_2ddd2eea2da8_10 e = .missing ∨ review check_2ddd2eea2da8_10 e = .prohibited) ↔
    conflict check_2ddd2eea2da8_10 e := conflict_iff check_2ddd2eea2da8_10 e
example : tests check_2ddd2eea2da8_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十七条（节选）　本省各级人民代表大会代表，因故不能出席本级人民代表大会会议的，应当在会议召开前书面向本级人民代表大会常务委员会，乡、民族乡、镇人民代表大会主席团请假。
条件与规范方向核对
-/
def check_18ed021294cb_37 : Rule :=
  ⟨"本省各级人民代表大会代表，因故不能出席本级人民代表大会会议", .condition, "", .duty, "在会议召开前书面向本级人民代表大会常务委员会，乡、民族乡、镇人民代表大会主席团请假"⟩
theorem rule_18ed021294cb_37 (e : Evidence) :
    (review check_18ed021294cb_37 e = .missing ∨ review check_18ed021294cb_37 e = .prohibited) ↔
    conflict check_18ed021294cb_37 e := conflict_iff check_18ed021294cb_37 e
example : tests check_18ed021294cb_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第二十条（节选）　水土保持设施未经验收或者验收不合格的，生产建设项目不得投入使用。
条件与规范方向核对
-/
def check_7613982e552a_20 : Rule :=
  ⟨"水土保持设施未经验收或者验收不合格", .condition, "生产建设项目", .ban, "投入使用"⟩
theorem rule_7613982e552a_20 (e : Evidence) :
    (review check_7613982e552a_20 e = .missing ∨ review check_7613982e552a_20 e = .prohibited) ↔
    conflict check_7613982e552a_20 e := conflict_iff check_7613982e552a_20 e
example : tests check_7613982e552a_20 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第二十七条（节选）　在项目建设、运行过程中产生不符合经审批的环境影响评价文件的情形的，建设单位应当组织环境影响的后评价，采取改进措施，并报原环境影响评价文件审批部门和建设项目审批部门备案；
条件与规范方向核对
-/
def check_ae52862f7280_27 : Rule :=
  ⟨"在项目建设、运行过程中产生不符合经审批的环境影响评价文件的情形", .condition, "建设单位", .duty, "组织环境影响的后评价，采取改进措施，并报原环境影响评价文件审批部门和建设项目审批部门备案"⟩
theorem rule_ae52862f7280_27 (e : Evidence) :
    (review check_ae52862f7280_27 e = .missing ∨ review check_ae52862f7280_27 e = .prohibited) ↔
    conflict check_ae52862f7280_27 e := conflict_iff check_ae52862f7280_27 e
example : tests check_ae52862f7280_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十条（节选）　矿山企业主管部门应在收到综合报告15日内，组织劳动行政主管部门和其他有关部门，按照矿山安全规程和行业技术规范进行验收，验收不合格的，不得投入生产。
条件与规范方向核对
-/
def check_f641ea2e23fc_10 : Rule :=
  ⟨"矿山企业主管部门应在收到综合报告15日内，组织劳动行政主管部门和其他有关部门，按照矿山安全规程和行业技术规范进行验收，验收不合格", .condition, "", .ban, "投入生产"⟩
theorem rule_f641ea2e23fc_10 (e : Evidence) :
    (review check_f641ea2e23fc_10 e = .missing ∨ review check_f641ea2e23fc_10 e = .prohibited) ↔
    conflict check_f641ea2e23fc_10 e := conflict_iff check_f641ea2e23fc_10 e
example : tests check_f641ea2e23fc_10 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十七条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_c7d8836680aa_17 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_c7d8836680aa_17 (e : Evidence) :
    (review check_c7d8836680aa_17 e = .missing ∨ review check_c7d8836680aa_17 e = .prohibited) ↔
    conflict check_c7d8836680aa_17 e := conflict_iff check_c7d8836680aa_17 e
example : tests check_c7d8836680aa_17 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第三十条（节选）　企业、高等学校、科学技术研究开发机构的科技人员，从事技术开发、科技成果转化取得显著经济社会效益的，其成果应当作为评定专业技术资格的业绩。
条件与规范方向核对
-/
def check_0eb8de38e23c_30 : Rule :=
  ⟨"企业、高等学校、科学技术研究开发机构的科技人员，从事技术开发、科技成果转化取得显著经济社会效益", .condition, "其成果", .duty, "作为评定专业技术资格的业绩"⟩
theorem rule_0eb8de38e23c_30 (e : Evidence) :
    (review check_0eb8de38e23c_30 e = .missing ∨ review check_0eb8de38e23c_30 e = .prohibited) ↔
    conflict check_0eb8de38e23c_30 e := conflict_iff check_0eb8de38e23c_30 e
example : tests check_0eb8de38e23c_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第四十条（节选）　违反本条例第二十六条规定，广播电台、电视台播放明知或者应知是虚假广告的，应当依法承担连带民事责任。
条件与规范方向核对
-/
def check_a6fb4b4326b4_40 : Rule :=
  ⟨"违反本条例第二十六条规定，广播电台、电视台播放明知或者应知是虚假广告", .condition, "", .duty, "依法承担连带民事责任"⟩
theorem rule_a6fb4b4326b4_40 (e : Evidence) :
    (review check_a6fb4b4326b4_40 e = .missing ∨ review check_a6fb4b4326b4_40 e = .prohibited) ↔
    conflict check_a6fb4b4326b4_40 e := conflict_iff check_a6fb4b4326b4_40 e
example : tests check_a6fb4b4326b4_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十二条（节选）　已在户籍所在村、居住村登记参加选举的，不得再参加其他地方村民委员会的选举。
条件与规范方向核对
-/
def check_c9e3feb27a86_12 : Rule :=
  ⟨"已在户籍所在村、居住村登记参加选举", .condition, "", .ban, "再参加其他地方村民委员会的选举"⟩
theorem rule_c9e3feb27a86_12 (e : Evidence) :
    (review check_c9e3feb27a86_12 e = .missing ∨ review check_c9e3feb27a86_12 e = .prohibited) ↔
    conflict check_c9e3feb27a86_12 e := conflict_iff check_c9e3feb27a86_12 e
example : tests check_c9e3feb27a86_12 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十九条（节选）　社会中介机构及其工作人员违反本条例第十三条第三款规定，制作、出具虚假鉴证报告的，财政部门应当责令其改正；
条件与规范方向核对
-/
def check_76ddd516d4d6_29 : Rule :=
  ⟨"社会中介机构及其工作人员违反本条例第十三条第三款规定，制作、出具虚假鉴证报告", .condition, "财政部门", .duty, "责令其改正"⟩
theorem rule_76ddd516d4d6_29 (e : Evidence) :
    (review check_76ddd516d4d6_29 e = .missing ∨ review check_76ddd516d4d6_29 e = .prohibited) ↔
    conflict check_76ddd516d4d6_29 e := conflict_iff check_76ddd516d4d6_29 e
example : tests check_76ddd516d4d6_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十七条（节选）　抗震设防不符合要求的，建设工程不得投入使用。
条件与规范方向核对
-/
def check_ef08af2fbc0a_17 : Rule :=
  ⟨"抗震设防不符合要求", .condition, "建设工程", .ban, "投入使用"⟩
theorem rule_ef08af2fbc0a_17 (e : Evidence) :
    (review check_ef08af2fbc0a_17 e = .missing ∨ review check_ef08af2fbc0a_17 e = .prohibited) ↔
    conflict check_ef08af2fbc0a_17 e := conflict_iff check_ef08af2fbc0a_17 e
example : tests check_ef08af2fbc0a_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十九条（节选）　违反本条例规定，在集体协商、订立和履行集体合同过程中，用人单位妨碍工会依法履行职责的，工会有权提请县级以上人民政府劳动行政部门依法处理。
条件与规范方向核对
-/
def check_cd8f31594cfb_49 : Rule :=
  ⟨"违反本条例规定，在集体协商、订立和履行集体合同过程中，用人单位妨碍工会依法履行职责", .condition, "工会", .right, "提请县级以上人民政府劳动行政部门依法处理"⟩
theorem rule_cd8f31594cfb_49 (e : Evidence) :
    (review check_cd8f31594cfb_49 e = .missing ∨ review check_cd8f31594cfb_49 e = .prohibited) ↔
    conflict check_cd8f31594cfb_49 e := conflict_iff check_cd8f31594cfb_49 e
example : tests check_cd8f31594cfb_49 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十七条（节选）　在预算执行中，因上级人民政府返还及转移支付而引起预算收支变化的，接受返还及转移支付的人民政府应当每半年向本级人民代表大会常务委员会报告有关情况。
条件与规范方向核对
-/
def check_b59635758246_27 : Rule :=
  ⟨"在预算执行中，因上级人民政府返还及转移支付而引起预算收支变化", .condition, "接受返还及转移支付的人民政府", .duty, "每半年向本级人民代表大会常务委员会报告有关情况"⟩
theorem rule_b59635758246_27 (e : Evidence) :
    (review check_b59635758246_27 e = .missing ∨ review check_b59635758246_27 e = .prohibited) ↔
    conflict check_b59635758246_27 e := conflict_iff check_b59635758246_27 e
example : tests check_b59635758246_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
