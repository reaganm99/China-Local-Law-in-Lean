import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第七条（节选）　乡镇人民代表大会主席、副主席可以列席本级人民政府的重要会议。
可选议事与提交程序
-/
def check_5e05bcc8fbce_7 : Rule := ⟨"乡镇人民代表大会主席、副主席", none, none, .convene, "列席", "本级人民政府的重要会议"⟩
theorem rule_5e05bcc8fbce_7 (e : Evidence) (c : Claim) :
    review check_5e05bcc8fbce_7 e c = .supported ↔ supported check_5e05bcc8fbce_7 e c :=
  supported_iff check_5e05bcc8fbce_7 e c
example : tests check_5e05bcc8fbce_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十九条（节选）　云台山景区管理委员会根据生态恢复、森林防火、防洪防灾和野生动植物保护的需要，对相关景区、景点可以实行临时性封闭，
可选办理方式
-/
def check_9d14d090eaf7_19 : Rule := ⟨"云台山景区管理委员会根据生态恢复、森林防火、防洪防灾和野生动植物保护的需要，对相关景区、景点", none, none, .method, "实行", "临时性封闭"⟩
theorem rule_9d14d090eaf7_19 (e : Evidence) (c : Claim) :
    review check_9d14d090eaf7_19 e c = .supported ↔ supported check_9d14d090eaf7_19 e c :=
  supported_iff check_9d14d090eaf7_19 e c
example : tests check_9d14d090eaf7_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十一条（节选）　对代表建议、批评和意见的办理工作，省人大常委会可以通过述职评议、组织代表视察、跟踪督办等多种形式加强监督、检查。
可选办理方式
-/
def check_a88871655d06_11 : Rule := ⟨"对代表建议、批评和意见的办理工作，省人大常委会", none, none, .method, "通过", "述职评议、组织代表视察、跟踪督办等多种形式加强监督、检查"⟩
theorem rule_a88871655d06_11 (e : Evidence) (c : Claim) :
    review check_a88871655d06_11 e c = .supported ↔ supported check_a88871655d06_11 e c :=
  supported_iff check_a88871655d06_11 e c
example : tests check_a88871655d06_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第十条（节选）　根据工作需要可以列席省人大常委会主任会议。
可选议事与提交程序
-/
def check_c4b9f16e0b73_10 : Rule := ⟨"根据工作需要", some "根据工作需要", none, .convene, "列席", "省人大常委会主任会议"⟩
theorem rule_c4b9f16e0b73_10 (e : Evidence) (c : Claim) :
    review check_c4b9f16e0b73_10 e c = .supported ↔ supported check_c4b9f16e0b73_10 e c :=
  supported_iff check_c4b9f16e0b73_10 e c
example : tests check_c4b9f16e0b73_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十四条（节选）　省人大常委会讨论、决定重大事项，可以依法组织特定问题调查委员会进行调查。
可选组织及规划
-/
def check_3f32698cdd79_14 : Rule := ⟨"省人大常委会讨论、决定重大事项，", none, some "依法", .organization, "组织", "特定问题调查委员会进行调查"⟩
theorem rule_3f32698cdd79_14 (e : Evidence) (c : Claim) :
    review check_3f32698cdd79_14 e c = .supported ↔ supported check_3f32698cdd79_14 e c :=
  supported_iff check_3f32698cdd79_14 e c
example : tests check_3f32698cdd79_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第九条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_eeb93629a5ec_9 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_eeb93629a5ec_9 (e : Evidence) (c : Claim) :
    review check_eeb93629a5ec_9 e c = .supported ↔ supported check_eeb93629a5ec_9 e c :=
  supported_iff check_eeb93629a5ec_9 e c
example : tests check_eeb93629a5ec_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十三条（节选）　省人大常委会举行会议时，经主任会议决定，可以组织公民旁听。
可选组织及规划
-/
def check_eeb93629a5ec_13 : Rule := ⟨"省人大常委会举行会议时，经主任会议决定，", some "经主任会议决定", none, .organization, "组织", "公民旁听"⟩
theorem rule_eeb93629a5ec_13 (e : Evidence) (c : Claim) :
    review check_eeb93629a5ec_13 e c = .supported ↔ supported check_eeb93629a5ec_13 e c :=
  supported_iff check_eeb93629a5ec_13 e c
example : tests check_eeb93629a5ec_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_eeb93629a5ec_20 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_eeb93629a5ec_20 (e : Evidence) (c : Claim) :
    review check_eeb93629a5ec_20 e c = .supported ↔ supported check_eeb93629a5ec_20 e c :=
  supported_iff check_eeb93629a5ec_20 e c
example : tests check_eeb93629a5ec_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十二条（节选）　特殊情况下可以委托有关部门或者单位主要负责人到会报告。
可选委托、授权及邀请
-/
def check_eeb93629a5ec_32 : Rule := ⟨"特殊情况下", none, none, .entrust, "委托", "有关部门或者单位主要负责人到会报告"⟩
theorem rule_eeb93629a5ec_32 (e : Evidence) (c : Claim) :
    review check_eeb93629a5ec_32 e c = .supported ↔ supported check_eeb93629a5ec_32 e c :=
  supported_iff check_eeb93629a5ec_32 e c
example : tests check_eeb93629a5ec_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十三条（节选）　主任会议可以决定将报告交省人大有关专门委员会审议或者省人大常委会有关工作机构、办事机构办理，
可选决策程序
-/
def check_eeb93629a5ec_33 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将报告交省人大有关专门委员会审议或者省人大常委会有关工作机构、办事机构办理"⟩
theorem rule_eeb93629a5ec_33 (e : Evidence) (c : Claim) :
    review check_eeb93629a5ec_33 e c = .supported ↔ supported check_eeb93629a5ec_33 e c :=
  supported_iff check_eeb93629a5ec_33 e c
example : tests check_eeb93629a5ec_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十八条（节选）　主席团认为必要时，可以召开大会全体会议进行大会发言，
可选议事与提交程序
-/
def check_f58f26040028_18 : Rule := ⟨"主席团认为必要时，", none, none, .convene, "召开", "大会全体会议进行大会发言"⟩
theorem rule_f58f26040028_18 (e : Evidence) (c : Claim) :
    review check_f58f26040028_18 e c = .supported ↔ supported check_f58f26040028_18 e c :=
  supported_iff check_f58f26040028_18 e c
example : tests check_f58f26040028_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十五条（节选）　省人民代表大会在必要时，由主席团决定，可以举行秘密会议。
可选议事与提交程序
-/
def check_f58f26040028_25 : Rule := ⟨"省人民代表大会在必要时，由主席团决定，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_f58f26040028_25 (e : Evidence) (c : Claim) :
    review check_f58f26040028_25 e c = .supported ↔ supported check_f58f26040028_25 e c :=
  supported_iff check_f58f26040028_25 e c
example : tests check_f58f26040028_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十一条（节选）　省人民代表大会专门委员会审议或者议案审查委员会审查代表提出的议案时，可以根据具体情况邀请议案的领衔人、提案人、有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_f58f26040028_31 : Rule := ⟨"省人民代表大会专门委员会审议或者议案审查委员会审查代表提出的议案时，", none, some "根据具体情况", .entrust, "邀请", "议案的领衔人、提案人、有关方面的代表和专家列席会议"⟩
theorem rule_f58f26040028_31 (e : Evidence) (c : Claim) :
    review check_f58f26040028_31 e c = .supported ↔ supported check_f58f26040028_31 e c :=
  supported_iff check_f58f26040028_31 e c
example : tests check_f58f26040028_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第十条（节选）　企业方和职工方均可以聘请有关专业人员作为集体协商的顾问。
可选委托、授权及邀请
-/
def check_7badb2e6bccf_10 : Rule := ⟨"企业方和职工方均", none, none, .entrust, "聘请", "有关专业人员作为集体协商的顾问"⟩
theorem rule_7badb2e6bccf_10 (e : Evidence) (c : Claim) :
    review check_7badb2e6bccf_10 e c = .supported ↔ supported check_7badb2e6bccf_10 e c :=
  supported_iff check_7badb2e6bccf_10 e c
example : tests check_7badb2e6bccf_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十二条（节选）　供销合作社可以设立社有资本投资公司或者运营公司等运营主体。
可选组织及规划
-/
def check_c61d383ebe2d_32 : Rule := ⟨"供销合作社", none, none, .organization, "设立", "社有资本投资公司或者运营公司等运营主体"⟩
theorem rule_c61d383ebe2d_32 (e : Evidence) (c : Claim) :
    review check_c61d383ebe2d_32 e c = .supported ↔ supported check_c61d383ebe2d_32 e c :=
  supported_iff check_c61d383ebe2d_32 e c
example : tests check_c61d383ebe2d_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十五条（节选）　研究开发机构、高等院校可以设置专职岗位从事科技成果转化。
可选组织及规划
-/
def check_42ea0b1b1720_35 : Rule := ⟨"研究开发机构、高等院校", none, none, .organization, "设置", "专职岗位从事科技成果转化"⟩
theorem rule_42ea0b1b1720_35 (e : Evidence) (c : Claim) :
    review check_42ea0b1b1720_35 e c = .supported ↔ supported check_42ea0b1b1720_35 e c :=
  supported_iff check_42ea0b1b1720_35 e c
example : tests check_42ea0b1b1720_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十九条（节选）　符合规定条件的军人，可以享受服现役所在地户籍人口在教育、养老、医疗、住房保障等方面的相关权益。
可选办理方式
-/
def check_8de74ae6bae2_19 : Rule := ⟨"符合规定条件的军人，", none, none, .method, "享受", "服现役所在地户籍人口在教育、养老、医疗、住房保障等方面的相关权益"⟩
theorem rule_8de74ae6bae2_19 (e : Evidence) (c : Claim) :
    review check_8de74ae6bae2_19 e c = .supported ↔ supported check_8de74ae6bae2_19 e c :=
  supported_iff check_8de74ae6bae2_19 e c
example : tests check_8de74ae6bae2_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十一条（节选）　出资额或者与本社交易量（额）较大的成员按照章程规定，可以享有附加表决权。
可选办理方式
-/
def check_7d6005b5c16f_21 : Rule := ⟨"出资额或者与本社交易量（额）较大的成员按照章程规定，", none, none, .method, "享有", "附加表决权"⟩
theorem rule_7d6005b5c16f_21 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_21 e c = .supported ↔ supported check_7d6005b5c16f_21 e c :=
  supported_iff check_7d6005b5c16f_21 e c
example : tests check_7d6005b5c16f_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十五条（节选）　农民专业合作社可以设立分支机构，
可选组织及规划
-/
def check_7d6005b5c16f_25 : Rule := ⟨"农民专业合作社", none, none, .organization, "设立", "分支机构"⟩
theorem rule_7d6005b5c16f_25 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_25 e c = .supported ↔ supported check_7d6005b5c16f_25 e c :=
  supported_iff check_7d6005b5c16f_25 e c
example : tests check_7d6005b5c16f_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十九条（节选）　农民专业合作社与成员之间发生纠纷时，可以协商解决或者申请调解，
可选办理方式
-/
def check_7d6005b5c16f_39 : Rule := ⟨"农民专业合作社与成员之间发生纠纷时，", none, none, .method, "协商", "解决或者申请调解"⟩
theorem rule_7d6005b5c16f_39 (e : Evidence) (c : Claim) :
    review check_7d6005b5c16f_39 e c = .supported ↔ supported check_7d6005b5c16f_39 e c :=
  supported_iff check_7d6005b5c16f_39 e c
example : tests check_7d6005b5c16f_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十一条（节选）　民营科技企业科技人员的智力成果可以依法参与收益分配。
可选组织及规划
-/
def check_dbcb42a5546b_21 : Rule := ⟨"民营科技企业科技人员的智力成果", none, some "依法", .organization, "参与", "收益分配"⟩
theorem rule_dbcb42a5546b_21 (e : Evidence) (c : Claim) :
    review check_dbcb42a5546b_21 e c = .supported ↔ supported check_dbcb42a5546b_21 e c :=
  supported_iff check_dbcb42a5546b_21 e c
example : tests check_dbcb42a5546b_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十九条（节选）　重新鉴定可以进行两次。
可选办理方式
-/
def check_d3a4547c00b5_29 : Rule := ⟨"重新鉴定", none, none, .method, "进行", "两次"⟩
theorem rule_d3a4547c00b5_29 (e : Evidence) (c : Claim) :
    review check_d3a4547c00b5_29 e c = .supported ↔ supported check_d3a4547c00b5_29 e c :=
  supported_iff check_d3a4547c00b5_29 e c
example : tests check_d3a4547c00b5_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十九条（节选）　代表视察可以采取听汇报、开座谈会、走访、询问或现场查看等方式了解情况，
可选办理方式
-/
def check_79487aff9e8d_19 : Rule := ⟨"代表视察", none, none, .method, "采取", "听汇报、开座谈会、走访、询问或现场查看等方式了解情况"⟩
theorem rule_79487aff9e8d_19 (e : Evidence) (c : Claim) :
    review check_79487aff9e8d_19 e c = .supported ↔ supported check_79487aff9e8d_19 e c :=
  supported_iff check_79487aff9e8d_19 e c
example : tests check_79487aff9e8d_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二十五条（节选）　备案审查工作机构和相关专委、工委在审查规范性文件时可以要求制定机关书面说明有关情况或者提供有关材料；
可选申请及提议
-/
def check_d76a9909748f_25 : Rule := ⟨"备案审查工作机构和相关专委、工委在审查规范性文件时", none, none, .request, "要求", "制定机关书面说明有关情况或者提供有关材料"⟩
theorem rule_d76a9909748f_25 (e : Evidence) (c : Claim) :
    review check_d76a9909748f_25 e c = .supported ↔ supported check_d76a9909748f_25 e c :=
  supported_iff check_d76a9909748f_25 e c
example : tests check_d76a9909748f_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十一条（节选）　省人民政府对国家土壤污染风险管控标准中未作规定的项目，可以制定地方土壤污染风险管控标准；
可选组织及规划
-/
def check_e299141fd178_11 : Rule := ⟨"省人民政府对国家土壤污染风险管控标准中未作规定的项目，", none, none, .organization, "制定", "地方土壤污染风险管控标准"⟩
theorem rule_e299141fd178_11 (e : Evidence) (c : Claim) :
    review check_e299141fd178_11 e c = .supported ↔ supported check_e299141fd178_11 e c :=
  supported_iff check_e299141fd178_11 e c
example : tests check_e299141fd178_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十六条（节选）　土壤污染责任人无法认定的被污染土地，土地使用权人实际承担土壤污染风险管控和修复的，可以申请土壤污染防治基金，
可选申请及提议
-/
def check_e299141fd178_56 : Rule := ⟨"土壤污染责任人无法认定的被污染土地，土地使用权人实际承担土壤污染风险管控和修复的，", none, none, .request, "申请", "土壤污染防治基金"⟩
theorem rule_e299141fd178_56 (e : Evidence) (c : Claim) :
    review check_e299141fd178_56 e c = .supported ↔ supported check_e299141fd178_56 e c :=
  supported_iff check_e299141fd178_56 e c
example : tests check_e299141fd178_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十四条（节选）　专门委员会和常务委员会工作机构、办事机构进行立法调研，可以邀请有关省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_8f72b9c1c125_24 : Rule := ⟨"专门委员会和常务委员会工作机构、办事机构进行立法调研，", none, none, .entrust, "邀请", "有关省人民代表大会代表参加"⟩
theorem rule_8f72b9c1c125_24 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_24 e c = .supported ↔ supported check_8f72b9c1c125_24 e c :=
  supported_iff check_8f72b9c1c125_24 e c
example : tests check_8f72b9c1c125_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十一条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8f72b9c1c125_31 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8f72b9c1c125_31 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_31 e c = .supported ↔ supported check_8f72b9c1c125_31 e c :=
  supported_iff check_8f72b9c1c125_31 e c
example : tests check_8f72b9c1c125_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8f72b9c1c125_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8f72b9c1c125_33 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_33 e c = .supported ↔ supported check_8f72b9c1c125_33 e c :=
  supported_iff check_8f72b9c1c125_33 e c
example : tests check_8f72b9c1c125_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十四条（节选）　常务委员会审议地方性法规案时，对地方性法规草案中的主要问题，经主任会议决定可以召开联组会议或者全体会议进行讨论。
可选议事与提交程序
-/
def check_8f72b9c1c125_44 : Rule := ⟨"常务委员会审议地方性法规案时，对地方性法规草案中的主要问题，经主任会议决定", some "经主任会议决定", none, .convene, "召开", "联组会议或者全体会议进行讨论"⟩
theorem rule_8f72b9c1c125_44 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_44 e c = .supported ↔ supported check_8f72b9c1c125_44 e c :=
  supported_iff check_8f72b9c1c125_44 e c
example : tests check_8f72b9c1c125_44 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8f72b9c1c125_53 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8f72b9c1c125_53 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_53 e c = .supported ↔ supported check_8f72b9c1c125_53 e c :=
  supported_iff check_8f72b9c1c125_53 e c
example : tests check_8f72b9c1c125_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_8f72b9c1c125_54 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_8f72b9c1c125_54 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_54 e c = .supported ↔ supported check_8f72b9c1c125_54 e c :=
  supported_iff check_8f72b9c1c125_54 e c
example : tests check_8f72b9c1c125_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十二条（节选）　具有典型意义的地质遗迹，可以建立地质遗迹保护区；
可选组织及规划
-/
def check_c9dd69faef50_32 : Rule := ⟨"具有典型意义的地质遗迹，", none, none, .organization, "建立", "地质遗迹保护区"⟩
theorem rule_c9dd69faef50_32 (e : Evidence) (c : Claim) :
    review check_c9dd69faef50_32 e c = .supported ↔ supported check_c9dd69faef50_32 e c :=
  supported_iff check_c9dd69faef50_32 e c
example : tests check_c9dd69faef50_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十一条（节选）　省人民政府对国家大气环境质量标准和大气污染物排放标准中未作规定的项目，可以制定本省地方标准；
可选组织及规划
-/
def check_770015c23e98_11 : Rule := ⟨"省人民政府对国家大气环境质量标准和大气污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "本省地方标准"⟩
theorem rule_770015c23e98_11 (e : Evidence) (c : Claim) :
    review check_770015c23e98_11 e c = .supported ↔ supported check_770015c23e98_11 e c :=
  supported_iff check_770015c23e98_11 e c
example : tests check_770015c23e98_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十二条（节选）　本省可以按照国家规定制定与失业保险相关的优惠政策，
可选组织及规划
-/
def check_7cb307de9bd4_22 : Rule := ⟨"本省", none, some "按照国家规定", .organization, "制定", "与失业保险相关的优惠政策"⟩
theorem rule_7cb307de9bd4_22 (e : Evidence) (c : Claim) :
    review check_7cb307de9bd4_22 e c = .supported ↔ supported check_7cb307de9bd4_22 e c :=
  supported_iff check_7cb307de9bd4_22 e c
example : tests check_7cb307de9bd4_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十三条（节选）　为了公共利益需要，征收宗教团体、宗教院校、宗教活动场所房屋的，宗教团体、宗教院校、宗教活动场所可以选择重建、房屋产权调换或者货币补偿。
可选办理方式
-/
def check_8ac7202f8442_53 : Rule := ⟨"为了公共利益需要，征收宗教团体、宗教院校、宗教活动场所房屋的，宗教团体、宗教院校、宗教活动场所", none, none, .method, "选择", "重建、房屋产权调换或者货币补偿"⟩
theorem rule_8ac7202f8442_53 (e : Evidence) (c : Claim) :
    review check_8ac7202f8442_53 e c = .supported ↔ supported check_8ac7202f8442_53 e c :=
  supported_iff check_8ac7202f8442_53 e c
example : tests check_8ac7202f8442_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第三条（节选）　台湾同胞投资者可以委托亲友作为其投资的代理人。
可选委托、授权及邀请
-/
def check_2ff30bc3e53e_3 : Rule := ⟨"台湾同胞投资者", none, none, .entrust, "委托", "亲友作为其投资的代理人"⟩
theorem rule_2ff30bc3e53e_3 (e : Evidence) (c : Claim) :
    review check_2ff30bc3e53e_3 e c = .supported ↔ supported check_2ff30bc3e53e_3 e c :=
  supported_iff check_2ff30bc3e53e_3 e c
example : tests check_2ff30bc3e53e_3 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二十条（节选）　在台湾同胞投资企业较集中的省辖市，可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_2ff30bc3e53e_20 : Rule := ⟨"在台湾同胞投资企业较集中的省辖市，", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_2ff30bc3e53e_20 (e : Evidence) (c : Claim) :
    review check_2ff30bc3e53e_20 e c = .supported ↔ supported check_2ff30bc3e53e_20 e c :=
  supported_iff check_2ff30bc3e53e_20 e c
example : tests check_2ff30bc3e53e_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十八条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_139da42093eb_18 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_139da42093eb_18 (e : Evidence) (c : Claim) :
    review check_139da42093eb_18 e c = .supported ↔ supported check_139da42093eb_18 e c :=
  supported_iff check_139da42093eb_18 e c
example : tests check_139da42093eb_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十三条（节选）　必要时，主任会议可以决定对专项工作报告开展满意度测评。
可选决策程序
-/
def check_139da42093eb_23 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "对专项工作报告开展满意度测评"⟩
theorem rule_139da42093eb_23 (e : Evidence) (c : Claim) :
    review check_139da42093eb_23 e c = .supported ↔ supported check_139da42093eb_23 e c :=
  supported_iff check_139da42093eb_23 e c
example : tests check_139da42093eb_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十四条（节选）　必要时，可以召开审议意见交办会。
可选议事与提交程序
-/
def check_139da42093eb_24 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "审议意见交办会"⟩
theorem rule_139da42093eb_24 (e : Evidence) (c : Claim) :
    review check_139da42093eb_24 e c = .supported ↔ supported check_139da42093eb_24 e c :=
  supported_iff check_139da42093eb_24 e c
example : tests check_139da42093eb_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十八条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_139da42093eb_38 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_139da42093eb_38 (e : Evidence) (c : Claim) :
    review check_139da42093eb_38 e c = .supported ↔ supported check_139da42093eb_38 e c :=
  supported_iff check_139da42093eb_38 e c
example : tests check_139da42093eb_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十九条（节选）　必要时，可以召开审议意见交办会。
可选议事与提交程序
-/
def check_139da42093eb_39 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "审议意见交办会"⟩
theorem rule_139da42093eb_39 (e : Evidence) (c : Claim) :
    review check_139da42093eb_39 e c = .supported ↔ supported check_139da42093eb_39 e c :=
  supported_iff check_139da42093eb_39 e c
example : tests check_139da42093eb_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十四条（节选）　省人民代表大会常务委员会根据需要，可以委托下一级人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查，
可选委托、授权及邀请
-/
def check_139da42093eb_44 : Rule := ⟨"省人民代表大会常务委员会根据需要，", none, none, .entrust, "委托", "下一级人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查"⟩
theorem rule_139da42093eb_44 (e : Evidence) (c : Claim) :
    review check_139da42093eb_44 e c = .supported ↔ supported check_139da42093eb_44 e c :=
  supported_iff check_139da42093eb_44 e c
example : tests check_139da42093eb_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十七条（节选）　必要时，可以召开执法检查工作动员会。
可选议事与提交程序
-/
def check_139da42093eb_47 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "执法检查工作动员会"⟩
theorem rule_139da42093eb_47 (e : Evidence) (c : Claim) :
    review check_139da42093eb_47 e c = .supported ↔ supported check_139da42093eb_47 e c :=
  supported_iff check_139da42093eb_47 e c
example : tests check_139da42093eb_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十一条（节选）　对执法检查发现的重大问题或者法律法规实施中存在的普遍性、倾向性问题，常务委员会可以依法开展专题调研、专题询问或者质询。
可选组织及规划
-/
def check_139da42093eb_51 : Rule := ⟨"对执法检查发现的重大问题或者法律法规实施中存在的普遍性、倾向性问题，常务委员会", none, some "依法", .organization, "开展", "专题调研、专题询问或者质询"⟩
theorem rule_139da42093eb_51 (e : Evidence) (c : Claim) :
    review check_139da42093eb_51 e c = .supported ↔ supported check_139da42093eb_51 e c :=
  supported_iff check_139da42093eb_51 e c
example : tests check_139da42093eb_51 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十五条（节选）　人民代表大会常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_139da42093eb_55 : Rule := ⟨"人民代表大会常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_139da42093eb_55 (e : Evidence) (c : Claim) :
    review check_139da42093eb_55 e c = .supported ↔ supported check_139da42093eb_55 e c :=
  supported_iff check_139da42093eb_55 e c
example : tests check_139da42093eb_55 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十八条（节选）　必要时，主任会议可以决定开展满意度测评。
可选决策程序
-/
def check_139da42093eb_58 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "开展满意度测评"⟩
theorem rule_139da42093eb_58 (e : Evidence) (c : Claim) :
    review check_139da42093eb_58 e c = .supported ↔ supported check_139da42093eb_58 e c :=
  supported_iff check_139da42093eb_58 e c
example : tests check_139da42093eb_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十九条（节选）　必要时，主任会议可以决定将研究处理情况报告提请常务委员会审议。
可选决策程序
-/
def check_139da42093eb_59 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "将研究处理情况报告提请常务委员会审议"⟩
theorem rule_139da42093eb_59 (e : Evidence) (c : Claim) :
    review check_139da42093eb_59 e c = .supported ↔ supported check_139da42093eb_59 e c :=
  supported_iff check_139da42093eb_59 e c
example : tests check_139da42093eb_59 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十一条（节选）　农村村民住宅用地，涉及农用地转用的，可以授权县（市）人民政府批准。
可选委托、授权及邀请
-/
def check_c587b7d92cc5_31 : Rule := ⟨"农村村民住宅用地，涉及农用地转用的，", none, none, .entrust, "授权", "县（市）人民政府批准"⟩
theorem rule_c587b7d92cc5_31 (e : Evidence) (c : Claim) :
    review check_c587b7d92cc5_31 e c = .supported ↔ supported check_c587b7d92cc5_31 e c :=
  supported_iff check_c587b7d92cc5_31 e c
example : tests check_c587b7d92cc5_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第七条（节选）　省农业、林业行政主管部门可以根据需要建立种质资源库、种质资源保护区或者种质资源保护地，
可选组织及规划
-/
def check_58f859f8a158_7 : Rule := ⟨"省农业、林业行政主管部门", none, some "根据需要", .organization, "建立", "种质资源库、种质资源保护区或者种质资源保护地"⟩
theorem rule_58f859f8a158_7 (e : Evidence) (c : Claim) :
    review check_58f859f8a158_7 e c = .supported ↔ supported check_58f859f8a158_7 e c :=
  supported_iff check_58f859f8a158_7 e c
example : tests check_58f859f8a158_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十三条（节选）　县级以上红十字会可以依法设立红十字基金会，
可选组织及规划
-/
def check_43d84fba478b_13 : Rule := ⟨"县级以上红十字会", none, some "依法", .organization, "设立", "红十字基金会"⟩
theorem rule_43d84fba478b_13 (e : Evidence) (c : Claim) :
    review check_43d84fba478b_13 e c = .supported ↔ supported check_43d84fba478b_13 e c :=
  supported_iff check_43d84fba478b_13 e c
example : tests check_43d84fba478b_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十八条（节选）　在少数民族人口较多的地方，可以根据实际情况，建立民族小学、民族中学。
可选组织及规划
-/
def check_07f843d22685_28 : Rule := ⟨"在少数民族人口较多的地方，", none, some "根据实际情况", .organization, "建立", "民族小学、民族中学"⟩
theorem rule_07f843d22685_28 (e : Evidence) (c : Claim) :
    review check_07f843d22685_28 e c = .supported ↔ supported check_07f843d22685_28 e c :=
  supported_iff check_07f843d22685_28 e c
example : tests check_07f843d22685_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第九条（节选）　同一行业或者性质相近的几个行业，可以根据需要建立地方产业工会或者行业性工会联合会。
可选组织及规划
-/
def check_7ed7c9915be5_9 : Rule := ⟨"同一行业或者性质相近的几个行业，", none, some "根据需要", .organization, "建立", "地方产业工会或者行业性工会联合会"⟩
theorem rule_7ed7c9915be5_9 (e : Evidence) (c : Claim) :
    review check_7ed7c9915be5_9 e c = .supported ↔ supported check_7ed7c9915be5_9 e c :=
  supported_iff check_7ed7c9915be5_9 e c
example : tests check_7ed7c9915be5_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十一条（节选）　当事人有异议的，可以申请工程质量监督机构予以认定，
可选申请及提议
-/
def check_904001405ac8_31 : Rule := ⟨"当事人有异议的，", none, none, .request, "申请", "工程质量监督机构予以认定"⟩
theorem rule_904001405ac8_31 (e : Evidence) (c : Claim) :
    review check_904001405ac8_31 e c = .supported ↔ supported check_904001405ac8_31 e c :=
  supported_iff check_904001405ac8_31 e c
example : tests check_904001405ac8_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十五条（节选）　开发区管理机构行政审批部门对能够通过信用承诺、事中事后监管且风险可控的行政审批事项，可以采取告知承诺的方式实施行政审批。
可选办理方式
-/
def check_1674a4dea68b_15 : Rule := ⟨"开发区管理机构行政审批部门对能够通过信用承诺、事中事后监管且风险可控的行政审批事项，", none, none, .method, "采取", "告知承诺的方式实施行政审批"⟩
theorem rule_1674a4dea68b_15 (e : Evidence) (c : Claim) :
    review check_1674a4dea68b_15 e c = .supported ↔ supported check_1674a4dea68b_15 e c :=
  supported_iff check_1674a4dea68b_15 e c
example : tests check_1674a4dea68b_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十四条（节选）　省、省辖市、县（市、区）可以依法成立志愿服务协会。
可选组织及规划
-/
def check_e57ef731a3a7_14 : Rule := ⟨"省、省辖市、县（市、区）", none, some "依法", .organization, "成立", "志愿服务协会"⟩
theorem rule_e57ef731a3a7_14 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_14 e c = .supported ↔ supported check_e57ef731a3a7_14 e c :=
  supported_iff check_e57ef731a3a7_14 e c
example : tests check_e57ef731a3a7_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十二条（节选）　志愿服务组织开展志愿服务活动，可以使用志愿服务标志。
可选办理方式
-/
def check_e57ef731a3a7_22 : Rule := ⟨"志愿服务组织开展志愿服务活动，", none, none, .method, "使用", "志愿服务标志"⟩
theorem rule_e57ef731a3a7_22 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_22 e c = .supported ↔ supported check_e57ef731a3a7_22 e c :=
  supported_iff check_e57ef731a3a7_22 e c
example : tests check_e57ef731a3a7_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十四条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，
可选组织及规划
-/
def check_e57ef731a3a7_24 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织开展的志愿服务活动"⟩
theorem rule_e57ef731a3a7_24 (e : Evidence) (c : Claim) :
    review check_e57ef731a3a7_24 e c = .supported ↔ supported check_e57ef731a3a7_24 e c :=
  supported_iff check_e57ef731a3a7_24 e c
example : tests check_e57ef731a3a7_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十三条（节选）　审计机关根据工作需要可以聘请具有与审计事项相关专业知识的人员参加审计。
可选委托、授权及邀请
-/
def check_53c7c4463d2e_13 : Rule := ⟨"审计机关根据工作需要", none, none, .entrust, "聘请", "具有与审计事项相关专业知识的人员参加审计"⟩
theorem rule_53c7c4463d2e_13 (e : Evidence) (c : Claim) :
    review check_53c7c4463d2e_13 e c = .supported ↔ supported check_53c7c4463d2e_13 e c :=
  supported_iff check_53c7c4463d2e_13 e c
example : tests check_53c7c4463d2e_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十一条（节选）　为满足地方自然条件、风俗习惯等特殊技术要求，省人民政府标准化行政主管部门和经其批准的设区的市人民政府标准化行政主管部门可以制定地方标准。
可选组织及规划
-/
def check_e1751eec006a_11 : Rule := ⟨"为满足地方自然条件、风俗习惯等特殊技术要求，省人民政府标准化行政主管部门和经其批准的设区的市人民政府标准化行政主管部门", none, none, .organization, "制定", "地方标准"⟩
theorem rule_e1751eec006a_11 (e : Evidence) (c : Claim) :
    review check_e1751eec006a_11 e c = .supported ↔ supported check_e1751eec006a_11 e c :=
  supported_iff check_e1751eec006a_11 e c
example : tests check_e1751eec006a_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十五条（节选）　水文机构设立的承担大气降水量、地表水、地下水、水质和土壤墒情等观测任务的水文测站，可以委托单位或者个人承担相应的水文监测任务。
可选委托、授权及邀请
-/
def check_458597ad7836_15 : Rule := ⟨"水文机构设立的承担大气降水量、地表水、地下水、水质和土壤墒情等观测任务的水文测站，", none, none, .entrust, "委托", "单位或者个人承担相应的水文监测任务"⟩
theorem rule_458597ad7836_15 (e : Evidence) (c : Claim) :
    review check_458597ad7836_15 e c = .supported ↔ supported check_458597ad7836_15 e c :=
  supported_iff check_458597ad7836_15 e c
example : tests check_458597ad7836_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十三条（节选）　约谈可以邀请媒体及相关公众代表列席，
可选委托、授权及邀请
-/
def check_59572cad7cb7_23 : Rule := ⟨"约谈", none, none, .entrust, "邀请", "媒体及相关公众代表列席"⟩
theorem rule_59572cad7cb7_23 (e : Evidence) (c : Claim) :
    review check_59572cad7cb7_23 e c = .supported ↔ supported check_59572cad7cb7_23 e c :=
  supported_iff check_59572cad7cb7_23 e c
example : tests check_59572cad7cb7_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十七条（节选）　其他消费者组织，依照《社会团体登记管理条例》的规定设立，可以开展旨在维护消费者合法权益的社会监督。
可选组织及规划
-/
def check_c45a9b0f604d_37 : Rule := ⟨"其他消费者组织，依照《社会团体登记管理条例》的规定设立，", none, none, .organization, "开展", "旨在维护消费者合法权益的社会监督"⟩
theorem rule_c45a9b0f604d_37 (e : Evidence) (c : Claim) :
    review check_c45a9b0f604d_37 e c = .supported ↔ supported check_c45a9b0f604d_37 e c :=
  supported_iff check_c45a9b0f604d_37 e c
example : tests check_c45a9b0f604d_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十七条（节选）　业主可以依法委托物业使用人行使业主权利、履行业主义务，
可选委托、授权及邀请
-/
def check_f97e84ca3def_17 : Rule := ⟨"业主", none, some "依法", .entrust, "委托", "物业使用人行使业主权利、履行业主义务"⟩
theorem rule_f97e84ca3def_17 (e : Evidence) (c : Claim) :
    review check_f97e84ca3def_17 e c = .supported ↔ supported check_f97e84ca3def_17 e c :=
  supported_iff check_f97e84ca3def_17 e c
example : tests check_f97e84ca3def_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十条（节选）　业主户数超过三百户的，可以成立业主代表大会，
可选组织及规划
-/
def check_f97e84ca3def_20 : Rule := ⟨"业主户数超过三百户的，", none, none, .organization, "成立", "业主代表大会"⟩
theorem rule_f97e84ca3def_20 (e : Evidence) (c : Claim) :
    review check_f97e84ca3def_20 e c = .supported ↔ supported check_f97e84ca3def_20 e c :=
  supported_iff check_f97e84ca3def_20 e c
example : tests check_f97e84ca3def_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第三十六条（节选）　业主大会可以设立业主监事会或者独立监事，
可选组织及规划
-/
def check_f97e84ca3def_36 : Rule := ⟨"业主大会", none, none, .organization, "设立", "业主监事会或者独立监事"⟩
theorem rule_f97e84ca3def_36 (e : Evidence) (c : Claim) :
    review check_f97e84ca3def_36 e c = .supported ↔ supported check_f97e84ca3def_36 e c :=
  supported_iff check_f97e84ca3def_36 e c
example : tests check_f97e84ca3def_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十七条（节选）　用人单位招用就业困难的戒毒人员，签订劳动合同并交纳社会保险费的，可以按照规定享受国家和省有关优惠政策。
可选办理方式
-/
def check_cfdbd5f9f651_37 : Rule := ⟨"用人单位招用就业困难的戒毒人员，签订劳动合同并交纳社会保险费的，", none, some "按照规定", .method, "享受", "国家和省有关优惠政策"⟩
theorem rule_cfdbd5f9f651_37 (e : Evidence) (c : Claim) :
    review check_cfdbd5f9f651_37 e c = .supported ↔ supported check_cfdbd5f9f651_37 e c :=
  supported_iff check_cfdbd5f9f651_37 e c
example : tests check_cfdbd5f9f651_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十六条（节选）　科学、教育基金可以设立科普专项资金，
可选组织及规划
-/
def check_0f80bf35f19a_26 : Rule := ⟨"科学、教育基金", none, none, .organization, "设立", "科普专项资金"⟩
theorem rule_0f80bf35f19a_26 (e : Evidence) (c : Claim) :
    review check_0f80bf35f19a_26 e c = .supported ↔ supported check_0f80bf35f19a_26 e c :=
  supported_iff check_0f80bf35f19a_26 e c
example : tests check_0f80bf35f19a_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十一条（节选）　在企业和经费自收自支的科学技术研究开发机构中，直接参加技术开发、技术引进和技术改造的科学技术工作者，可以实行联效计酬。
可选办理方式
-/
def check_5f8c0b41b568_31 : Rule := ⟨"在企业和经费自收自支的科学技术研究开发机构中，直接参加技术开发、技术引进和技术改造的科学技术工作者，", none, none, .method, "实行", "联效计酬"⟩
theorem rule_5f8c0b41b568_31 (e : Evidence) (c : Claim) :
    review check_5f8c0b41b568_31 e c = .supported ↔ supported check_5f8c0b41b568_31 e c :=
  supported_iff check_5f8c0b41b568_31 e c
example : tests check_5f8c0b41b568_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第七条（节选）　对在绿色建筑工作中作出显著成绩的单位和个人，县级以上人民政府可以按照国家有关规定给予表彰和奖励。
可选办理方式
-/
def check_9e22f5844bb1_7 : Rule := ⟨"对在绿色建筑工作中作出显著成绩的单位和个人，县级以上人民政府", none, some "按照国家有关规定", .method, "给予", "表彰和奖励"⟩
theorem rule_9e22f5844bb1_7 (e : Evidence) (c : Claim) :
    review check_9e22f5844bb1_7 e c = .supported ↔ supported check_9e22f5844bb1_7 e c :=
  supported_iff check_9e22f5844bb1_7 e c
example : tests check_9e22f5844bb1_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十四条（节选）　行政机关在其法定职权范围内，依照法律、法规、规章的规定，可以委托其他行政机关或者组织行使行政执法权。
可选委托、授权及邀请
-/
def check_65b80b004d44_14 : Rule := ⟨"行政机关在其法定职权范围内，依照法律、法规、规章的规定，", none, none, .entrust, "委托", "其他行政机关或者组织行使行政执法权"⟩
theorem rule_65b80b004d44_14 (e : Evidence) (c : Claim) :
    review check_65b80b004d44_14 e c = .supported ↔ supported check_65b80b004d44_14 e c :=
  supported_iff check_65b80b004d44_14 e c
example : tests check_65b80b004d44_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十八条（节选）　对涉及两个以上行政执法机关共同办理的行政执法事项，县级以上人民政府可以确定一个行政执法机关受理并转告有关行政执法机关分别提出意见后统一办理，
可选决策程序
-/
def check_65b80b004d44_18 : Rule := ⟨"对涉及两个以上行政执法机关共同办理的行政执法事项，县级以上人民政府", none, none, .decision, "确定", "一个行政执法机关受理并转告有关行政执法机关分别提出意见后统一办理"⟩
theorem rule_65b80b004d44_18 (e : Evidence) (c : Claim) :
    review check_65b80b004d44_18 e c = .supported ↔ supported check_65b80b004d44_18 e c :=
  supported_iff check_65b80b004d44_18 e c
example : tests check_65b80b004d44_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十三条（节选）　人大街道工委可以组织街道居民议事会议代表对街道民生实事项目的实施情况进行监督。
可选组织及规划
-/
def check_b24ce65ddeb5_13 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "街道居民议事会议代表对街道民生实事项目的实施情况进行监督"⟩
theorem rule_b24ce65ddeb5_13 (e : Evidence) (c : Claim) :
    review check_b24ce65ddeb5_13 e c = .supported ↔ supported check_b24ce65ddeb5_13 e c :=
  supported_iff check_b24ce65ddeb5_13 e c
example : tests check_b24ce65ddeb5_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第三十二条（节选）　从事个体经营的务工人员可以按照务工就业所在地灵活就业人员参加社会保险的有关规定参加务工就业所在地的社会保险，
可选议事与提交程序
-/
def check_22cf6d0080c0_32 : Rule := ⟨"从事个体经营的务工人员", none, some "按照务工就业所在地灵活就业人员参加社会保险的有关规定", .convene, "参加", "务工就业所在地的社会保险"⟩
theorem rule_22cf6d0080c0_32 (e : Evidence) (c : Claim) :
    review check_22cf6d0080c0_32 e c = .supported ↔ supported check_22cf6d0080c0_32 e c :=
  supported_iff check_22cf6d0080c0_32 e c
example : tests check_22cf6d0080c0_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十四条（节选）　用户的合法权益受到损害的，可以要求总部快递企业赔偿，
可选申请及提议
-/
def check_4bce119aadf3_24 : Rule := ⟨"用户的合法权益受到损害的，", none, none, .request, "要求", "总部快递企业赔偿"⟩
theorem rule_4bce119aadf3_24 (e : Evidence) (c : Claim) :
    review check_4bce119aadf3_24 e c = .supported ↔ supported check_4bce119aadf3_24 e c :=
  supported_iff check_4bce119aadf3_24 e c
example : tests check_4bce119aadf3_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十一条（节选）　已经发布地震短期预报意见的地区，如果发现明显临震异常，在紧急情况下，省辖市、县（市）人民政府可以发布四十八小时之内的临震预报意见，
可选办理方式
-/
def check_8ce0bf711ffe_21 : Rule := ⟨"已经发布地震短期预报意见的地区，如果发现明显临震异常，在紧急情况下，省辖市、县（市）人民政府", none, none, .method, "发布", "四十八小时之内的临震预报意见"⟩
theorem rule_8ce0bf711ffe_21 (e : Evidence) (c : Claim) :
    review check_8ce0bf711ffe_21 e c = .supported ↔ supported check_8ce0bf711ffe_21 e c :=
  supported_iff check_8ce0bf711ffe_21 e c
example : tests check_8ce0bf711ffe_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十四条（节选）　地震监测设施管理单位在不影响地震监测的前提下，可以设立开放日，
可选组织及规划
-/
def check_8ce0bf711ffe_24 : Rule := ⟨"地震监测设施管理单位在不影响地震监测的前提下，", none, none, .organization, "设立", "开放日"⟩
theorem rule_8ce0bf711ffe_24 (e : Evidence) (c : Claim) :
    review check_8ce0bf711ffe_24 e c = .supported ↔ supported check_8ce0bf711ffe_24 e c :=
  supported_iff check_8ce0bf711ffe_24 e c
example : tests check_8ce0bf711ffe_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十一条（节选）　支持培育发展高新技术企业，对符合培育条件的企业可以按照规定给予奖励、补助。
可选办理方式
-/
def check_031ee4911312_21 : Rule := ⟨"支持培育发展高新技术企业，对符合培育条件的企业", none, some "按照规定", .method, "给予", "奖励、补助"⟩
theorem rule_031ee4911312_21 (e : Evidence) (c : Claim) :
    review check_031ee4911312_21 e c = .supported ↔ supported check_031ee4911312_21 e c :=
  supported_iff check_031ee4911312_21 e c
example : tests check_031ee4911312_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十九条（节选）　自主创新示范区对不适应自主创新示范区发展的地方性法规、规章和规范性文件，可以提出修改建议。
可选申请及提议
-/
def check_031ee4911312_59 : Rule := ⟨"自主创新示范区对不适应自主创新示范区发展的地方性法规、规章和规范性文件，", none, none, .request, "提出", "修改建议"⟩
theorem rule_031ee4911312_59 (e : Evidence) (c : Claim) :
    review check_031ee4911312_59 e c = .supported ↔ supported check_031ee4911312_59 e c :=
  supported_iff check_031ee4911312_59 e c
example : tests check_031ee4911312_59 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
