import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十三条（节选）　经主席团决定，其他有关单位、部门和团体的负责人，可以列席乡镇人民代表大会会议。
可选议事与提交程序
-/
def check_f76d631a3164_13 : Rule := ⟨"经主席团决定，其他有关单位、部门和团体的负责人，", some "经主席团决定", none, .convene, "列席", "乡镇人民代表大会会议"⟩
theorem rule_f76d631a3164_13 (e : Evidence) (c : Claim) :
    review check_f76d631a3164_13 e c = .supported ↔ supported check_f76d631a3164_13 e c :=
  supported_iff check_f76d631a3164_13 e c
example : tests check_f76d631a3164_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十九条（节选）　乡镇人民代表大会主席、副主席可以参加乡镇人民政府召开的重要会议。
可选议事与提交程序
-/
def check_f76d631a3164_29 : Rule := ⟨"乡镇人民代表大会主席、副主席", none, none, .convene, "参加", "乡镇人民政府召开的重要会议"⟩
theorem rule_f76d631a3164_29 (e : Evidence) (c : Claim) :
    review check_f76d631a3164_29 e c = .supported ↔ supported check_f76d631a3164_29 e c :=
  supported_iff check_f76d631a3164_29 e c
example : tests check_f76d631a3164_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第二十七条（节选）　人力资源服务机构可以依法成立行业协会，
可选组织及规划
-/
def check_f5bceec54f28_27 : Rule := ⟨"人力资源服务机构", none, some "依法", .organization, "成立", "行业协会"⟩
theorem rule_f5bceec54f28_27 (e : Evidence) (c : Claim) :
    review check_f5bceec54f28_27 e c = .supported ↔ supported check_f5bceec54f28_27 e c :=
  supported_iff check_f5bceec54f28_27 e c
example : tests check_f5bceec54f28_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十三条（节选）　高等学校、科研机构以及其他事业单位和社会组织可以根据工作需要设置特设岗位或者流动岗位，
可选组织及规划
-/
def check_1322f8e03c76_33 : Rule := ⟨"高等学校、科研机构以及其他事业单位和社会组织", none, some "根据工作需要", .organization, "设置", "特设岗位或者流动岗位"⟩
theorem rule_1322f8e03c76_33 (e : Evidence) (c : Claim) :
    review check_1322f8e03c76_33 e c = .supported ↔ supported check_1322f8e03c76_33 e c :=
  supported_iff check_1322f8e03c76_33 e c
example : tests check_1322f8e03c76_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第六条（节选）　拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案涉及专业性、技术性较强的事项以及其他适宜简化相关程序进行听证的事项，可以适用简易程序进行立法听证。
可选办理方式
-/
def check_a853768c455c_6 : Rule := ⟨"拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案涉及专业性、技术性较强的事项以及其他适宜简化相关程序进行听证的事项，", none, none, .method, "适用", "简易程序进行立法听证"⟩
theorem rule_a853768c455c_6 (e : Evidence) (c : Claim) :
    review check_a853768c455c_6 e c = .supported ↔ supported check_a853768c455c_6 e c :=
  supported_iff check_a853768c455c_6 e c
example : tests check_a853768c455c_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十七条（节选）　省人民代表大会常务委员会对提请讨论、决定的重大事项，根据法律、法规和实际情况，可以依法作出决议、决定或者在地方性法规中作出规定；
可选决策程序
-/
def check_015d39ae1895_17 : Rule := ⟨"省人民代表大会常务委员会对提请讨论、决定的重大事项，根据法律、法规和实际情况，", none, some "依法", .decision, "作出", "决议、决定或者在地方性法规中作出规定"⟩
theorem rule_015d39ae1895_17 (e : Evidence) (c : Claim) :
    review check_015d39ae1895_17 e c = .supported ↔ supported check_015d39ae1895_17 e c :=
  supported_iff check_015d39ae1895_17 e c
example : tests check_015d39ae1895_17 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十七条（节选）　常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，可以召开联组会议、分组会议，
可选议事与提交程序
-/
def check_0328901fc30f_27 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "联组会议、分组会议"⟩
theorem rule_0328901fc30f_27 (e : Evidence) (c : Claim) :
    review check_0328901fc30f_27 e c = .supported ↔ supported check_0328901fc30f_27 e c :=
  supported_iff check_0328901fc30f_27 e c
example : tests check_0328901fc30f_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十二条（节选）　本省选举产生的全国人民代表大会代表和其他有关人员，经省人民代表大会常务委员会决定，可以列席省人民代表大会会议。
可选议事与提交程序
-/
def check_54d1c01650ec_22 : Rule := ⟨"本省选举产生的全国人民代表大会代表和其他有关人员，经省人民代表大会常务委员会决定，", some "经省人民代表大会常务委员会决定", none, .convene, "列席", "省人民代表大会会议"⟩
theorem rule_54d1c01650ec_22 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_22 e c = .supported ↔ supported check_54d1c01650ec_22 e c :=
  supported_iff check_54d1c01650ec_22 e c
example : tests check_54d1c01650ec_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十五条（节选）　省人民代表大会在必要的时候，可以举行秘密会议。
可选议事与提交程序
-/
def check_54d1c01650ec_25 : Rule := ⟨"省人民代表大会在必要的时候，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_54d1c01650ec_25 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_25 e c = .supported ↔ supported check_54d1c01650ec_25 e c :=
  supported_iff check_54d1c01650ec_25 e c
example : tests check_54d1c01650ec_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十二条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_54d1c01650ec_32 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_54d1c01650ec_32 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_32 e c = .supported ↔ supported check_54d1c01650ec_32 e c :=
  supported_iff check_54d1c01650ec_32 e c
example : tests check_54d1c01650ec_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十八条（节选）　省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_54d1c01650ec_38 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_54d1c01650ec_38 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_38 e c = .supported ↔ supported check_54d1c01650ec_38 e c :=
  supported_iff check_54d1c01650ec_38 e c
example : tests check_54d1c01650ec_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十八条（节选）　省人民代表大会会议期间，代表十人以上联名可以书面提出对省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
可选申请及提议
-/
def check_54d1c01650ec_58 : Rule := ⟨"省人民代表大会会议期间，代表十人以上联名", none, some "书面", .request, "提出", "对省人民政府及其部门、省监察委员会、省高级人民法院、省人民检察院的质询案"⟩
theorem rule_54d1c01650ec_58 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_58 e c = .supported ↔ supported check_54d1c01650ec_58 e c :=
  supported_iff check_54d1c01650ec_58 e c
example : tests check_54d1c01650ec_58 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十六条（节选）　职工代表大会根据需要可以设立若干职工代表团（组）、专门委员会或者专门小组，
可选组织及规划
-/
def check_fcd91a0acfee_16 : Rule := ⟨"职工代表大会根据需要", none, none, .organization, "设立", "若干职工代表团（组）、专门委员会或者专门小组"⟩
theorem rule_fcd91a0acfee_16 (e : Evidence) (c : Claim) :
    review check_fcd91a0acfee_16 e c = .supported ↔ supported check_fcd91a0acfee_16 e c :=
  supported_iff check_fcd91a0acfee_16 e c
example : tests check_fcd91a0acfee_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十四条（节选）　经注册的业余运动员，可以按照有关规定参加体育竞赛和人员流动。
可选议事与提交程序
-/
def check_3c17d88d1e05_24 : Rule := ⟨"经注册的业余运动员，", none, some "按照有关规定", .convene, "参加", "体育竞赛和人员流动"⟩
theorem rule_3c17d88d1e05_24 (e : Evidence) (c : Claim) :
    review check_3c17d88d1e05_24 e c = .supported ↔ supported check_3c17d88d1e05_24 e c :=
  supported_iff check_3c17d88d1e05_24 e c
example : tests check_3c17d88d1e05_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十八条（节选）　县级以上人民政府可以根据国家和省有关规定，采取招标投标方式确定符合条件的供热企业，
可选办理方式
-/
def check_a01acc47c94e_18 : Rule := ⟨"县级以上人民政府", none, some "根据国家和省有关规定", .method, "采取", "招标投标方式确定符合条件的供热企业"⟩
theorem rule_a01acc47c94e_18 (e : Evidence) (c : Claim) :
    review check_a01acc47c94e_18 e c = .supported ↔ supported check_a01acc47c94e_18 e c :=
  supported_iff check_a01acc47c94e_18 e c
example : tests check_a01acc47c94e_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十七条（节选）　利用财政资金资助的应用类科技项目，项目完成后一年内未实施转化的，成果研发团队或者完成人可以优先实施成果转化。
可选办理方式
-/
def check_e048484a5eee_37 : Rule := ⟨"利用财政资金资助的应用类科技项目，项目完成后一年内未实施转化的，成果研发团队或者完成人", none, some "优先", .method, "实施", "成果转化"⟩
theorem rule_e048484a5eee_37 (e : Evidence) (c : Claim) :
    review check_e048484a5eee_37 e c = .supported ↔ supported check_e048484a5eee_37 e c :=
  supported_iff check_e048484a5eee_37 e c
example : tests check_e048484a5eee_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十四条（节选）　经省人民政府信息化主管部门认定，符合信息产业发展规划的软件开发企业和信息服务企业及其产品，可以享受规定的税收减免优惠。
可选办理方式
-/
def check_e32593167a61_14 : Rule := ⟨"经省人民政府信息化主管部门认定，符合信息产业发展规划的软件开发企业和信息服务企业及其产品，", none, none, .method, "享受", "规定的税收减免优惠"⟩
theorem rule_e32593167a61_14 (e : Evidence) (c : Claim) :
    review check_e32593167a61_14 e c = .supported ↔ supported check_e32593167a61_14 e c :=
  supported_iff check_e32593167a61_14 e c
example : tests check_e32593167a61_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十八条（节选）　农业技术推广机构可以根据推广工作和生产的需要，实行技术与物资结合，
可选办理方式
-/
def check_207bebde888f_28 : Rule := ⟨"农业技术推广机构", none, some "根据推广工作和生产的需要", .method, "实行", "技术与物资结合"⟩
theorem rule_207bebde888f_28 (e : Evidence) (c : Claim) :
    review check_207bebde888f_28 e c = .supported ↔ supported check_207bebde888f_28 e c :=
  supported_iff check_207bebde888f_28 e c
example : tests check_207bebde888f_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十三条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_cac238dd912a_33 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_cac238dd912a_33 (e : Evidence) (c : Claim) :
    review check_cac238dd912a_33 e c = .supported ↔ supported check_cac238dd912a_33 e c :=
  supported_iff check_cac238dd912a_33 e c
example : tests check_cac238dd912a_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十五条（节选）　一般农村公路建设项目可以直接进行施工图设计，
可选办理方式
-/
def check_c8ff79c0c7bf_15 : Rule := ⟨"一般农村公路建设项目", none, some "直接", .method, "进行", "施工图设计"⟩
theorem rule_c8ff79c0c7bf_15 (e : Evidence) (c : Claim) :
    review check_c8ff79c0c7bf_15 e c = .supported ↔ supported check_c8ff79c0c7bf_15 e c :=
  supported_iff check_c8ff79c0c7bf_15 e c
example : tests check_c8ff79c0c7bf_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二十四条（节选）　列入国家农村可再生能源产业发展指导目录、符合信贷条件的建设项目，可以按照国家的有关规定享受财政贴息贷款，
可选办理方式
-/
def check_32692cda7987_24 : Rule := ⟨"列入国家农村可再生能源产业发展指导目录、符合信贷条件的建设项目，", none, some "按照国家的有关规定", .method, "享受", "财政贴息贷款"⟩
theorem rule_32692cda7987_24 (e : Evidence) (c : Claim) :
    review check_32692cda7987_24 e c = .supported ↔ supported check_32692cda7987_24 e c :=
  supported_iff check_32692cda7987_24 e c
example : tests check_32692cda7987_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十一条（节选）　农村集体经济组织依法决定其资产的经营方式，可以实行承包、租赁、拍卖、联营、股份合作、中外合资和合作经营等多种经营方式。
可选办理方式
-/
def check_d4b877a29718_11 : Rule := ⟨"农村集体经济组织依法决定其资产的经营方式，", none, none, .method, "实行", "承包、租赁、拍卖、联营、股份合作、中外合资和合作经营等多种经营方式"⟩
theorem rule_d4b877a29718_11 (e : Evidence) (c : Claim) :
    review check_d4b877a29718_11 e c = .supported ↔ supported check_d4b877a29718_11 e c :=
  supported_iff check_d4b877a29718_11 e c
example : tests check_d4b877a29718_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十三条（节选）　农民专业合作社可以设立分支机构，
可选组织及规划
-/
def check_902dd3cdc014_13 : Rule := ⟨"农民专业合作社", none, none, .organization, "设立", "分支机构"⟩
theorem rule_902dd3cdc014_13 (e : Evidence) (c : Claim) :
    review check_902dd3cdc014_13 e c = .supported ↔ supported check_902dd3cdc014_13 e c :=
  supported_iff check_902dd3cdc014_13 e c
example : tests check_902dd3cdc014_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十八条（节选）　出资额或者与本社交易量或者交易额较大的成员按照章程规定，可以享有附加表决权。
可选办理方式
-/
def check_902dd3cdc014_18 : Rule := ⟨"出资额或者与本社交易量或者交易额较大的成员按照章程规定，", none, none, .method, "享有", "附加表决权"⟩
theorem rule_902dd3cdc014_18 (e : Evidence) (c : Claim) :
    review check_902dd3cdc014_18 e c = .supported ↔ supported check_902dd3cdc014_18 e c :=
  supported_iff check_902dd3cdc014_18 e c
example : tests check_902dd3cdc014_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十条（节选）　各级人民政府支持农业和农村经济发展的农业综合开发、扶贫开发、土地整理、国土绿化、中低产田改造、农业机械化技术推广、农田水利建设、水土保持、农业产业化等建设项目，可以安排有条件的农民专业合作社实施。
可选组织及规划
-/
def check_902dd3cdc014_40 : Rule := ⟨"各级人民政府支持农业和农村经济发展的农业综合开发、扶贫开发、土地整理、国土绿化、中低产田改造、农业机械化技术推广、农田水利建设、水土保持、农业产业化等建设项目，", none, none, .organization, "安排", "有条件的农民专业合作社实施"⟩
theorem rule_902dd3cdc014_40 (e : Evidence) (c : Claim) :
    review check_902dd3cdc014_40 e c = .supported ↔ supported check_902dd3cdc014_40 e c :=
  supported_iff check_902dd3cdc014_40 e c
example : tests check_902dd3cdc014_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第十九条（节选）　当事人、法定代理人可以委托一至二名代理人参加仲裁活动。
可选委托、授权及邀请
-/
def check_ad20becafe1b_19 : Rule := ⟨"当事人、法定代理人", none, none, .entrust, "委托", "一至二名代理人参加仲裁活动"⟩
theorem rule_ad20becafe1b_19 (e : Evidence) (c : Claim) :
    review check_ad20becafe1b_19 e c = .supported ↔ supported check_ad20becafe1b_19 e c :=
  supported_iff check_ad20becafe1b_19 e c
example : tests check_ad20becafe1b_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十八条（节选）　当事人对专门性问题申请鉴定的，经仲裁庭同意，可以协商确定鉴定机构进行鉴定；
可选办理方式
-/
def check_ad20becafe1b_28 : Rule := ⟨"当事人对专门性问题申请鉴定的，经仲裁庭同意，", some "经仲裁庭同意", none, .method, "协商", "确定鉴定机构进行鉴定"⟩
theorem rule_ad20becafe1b_28 (e : Evidence) (c : Claim) :
    review check_ad20becafe1b_28 e c = .supported ↔ supported check_ad20becafe1b_28 e c :=
  supported_iff check_ad20becafe1b_28 e c
example : tests check_ad20becafe1b_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十九条（节选）　仲裁庭作出裁决前，当事人达成和解协议的，申请人可以撤回仲裁申请。
可选决策程序
-/
def check_ad20becafe1b_29 : Rule := ⟨"仲裁庭作出裁决前，当事人达成和解协议的，申请人", none, none, .decision, "撤回", "仲裁申请"⟩
theorem rule_ad20becafe1b_29 (e : Evidence) (c : Claim) :
    review check_ad20becafe1b_29 e c = .supported ↔ supported check_ad20becafe1b_29 e c :=
  supported_iff check_ad20becafe1b_29 e c
example : tests check_ad20becafe1b_29 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十三条（节选）　仲裁庭裁决集体争议案件或者因履行集体合同发生的争议案件，可以组织工会、企业联合会、工商业联合会、行业主管部门等参加调解仲裁活动，
可选组织及规划
-/
def check_ad20becafe1b_43 : Rule := ⟨"仲裁庭裁决集体争议案件或者因履行集体合同发生的争议案件，", none, none, .organization, "组织", "工会、企业联合会、工商业联合会、行业主管部门等参加调解仲裁活动"⟩
theorem rule_ad20becafe1b_43 (e : Evidence) (c : Claim) :
    review check_ad20becafe1b_43 e c = .supported ↔ supported check_ad20becafe1b_43 e c :=
  supported_iff check_ad20becafe1b_43 e c
example : tests check_ad20becafe1b_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十三条（节选）　用人单位与劳动者协商一致，可以订立固定期限劳动合同、无固定期限劳动合同或者以完成一定工作任务为期限的劳动合同。
可选办理方式
-/
def check_7912c8cb29ce_13 : Rule := ⟨"用人单位与劳动者协商一致，", none, none, .method, "订立", "固定期限劳动合同、无固定期限劳动合同或者以完成一定工作任务为期限的劳动合同"⟩
theorem rule_7912c8cb29ce_13 (e : Evidence) (c : Claim) :
    review check_7912c8cb29ce_13 e c = .supported ↔ supported check_7912c8cb29ce_13 e c :=
  supported_iff check_7912c8cb29ce_13 e c
example : tests check_7912c8cb29ce_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第四十七条（节选）　因履行集体合同发生争议，当事人协商解决不成的，可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_7912c8cb29ce_47 : Rule := ⟨"因履行集体合同发生争议，当事人协商解决不成的，", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_7912c8cb29ce_47 (e : Evidence) (c : Claim) :
    review check_7912c8cb29ce_47 e c = .supported ↔ supported check_7912c8cb29ce_47 e c :=
  supported_iff check_7912c8cb29ce_47 e c
example : tests check_7912c8cb29ce_47 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第九条（节选）　华侨可以申请来本省定居，
可选申请及提议
-/
def check_bd37acf5fbc1_9 : Rule := ⟨"华侨", none, none, .request, "申请", "来本省定居"⟩
theorem rule_bd37acf5fbc1_9 (e : Evidence) (c : Claim) :
    review check_bd37acf5fbc1_9 e c = .supported ↔ supported check_bd37acf5fbc1_9 e c :=
  supported_iff check_bd37acf5fbc1_9 e c
example : tests check_bd37acf5fbc1_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十五条（节选）　监护人实施家庭暴力严重侵害被监护人合法权益的，人民法院可以依法撤销其监护人资格，
可选决策程序
-/
def check_056e36bc6b07_35 : Rule := ⟨"监护人实施家庭暴力严重侵害被监护人合法权益的，人民法院", none, some "依法", .decision, "撤销", "其监护人资格"⟩
theorem rule_056e36bc6b07_35 (e : Evidence) (c : Claim) :
    review check_056e36bc6b07_35 e c = .supported ↔ supported check_056e36bc6b07_35 e c :=
  supported_iff check_056e36bc6b07_35 e c
example : tests check_056e36bc6b07_35 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三十一条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_f9bad2dc8c42_31 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_f9bad2dc8c42_31 (e : Evidence) (c : Claim) :
    review check_f9bad2dc8c42_31 e c = .supported ↔ supported check_f9bad2dc8c42_31 e c :=
  supported_iff check_f9bad2dc8c42_31 e c
example : tests check_f9bad2dc8c42_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十七条（节选）　县级以上人民政府可以设立专业性两岸产业合作区或者台湾投资企业园区，
可选组织及规划
-/
def check_78a160f67446_17 : Rule := ⟨"县级以上人民政府", none, none, .organization, "设立", "专业性两岸产业合作区或者台湾投资企业园区"⟩
theorem rule_78a160f67446_17 (e : Evidence) (c : Claim) :
    review check_78a160f67446_17 e c = .supported ↔ supported check_78a160f67446_17 e c :=
  supported_iff check_78a160f67446_17 e c
example : tests check_78a160f67446_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十八条（节选）　委托鉴定的事项超出名册中司法鉴定机构登记的业务范围，可以委托其他具备鉴定能力的社会组织进行鉴定。
可选委托、授权及邀请
-/
def check_980f8451f170_28 : Rule := ⟨"委托鉴定的事项超出名册中司法鉴定机构登记的业务范围，", none, none, .entrust, "委托", "其他具备鉴定能力的社会组织进行鉴定"⟩
theorem rule_980f8451f170_28 (e : Evidence) (c : Claim) :
    review check_980f8451f170_28 e c = .supported ↔ supported check_980f8451f170_28 e c :=
  supported_iff check_980f8451f170_28 e c
example : tests check_980f8451f170_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三十七条（节选）　司法鉴定机构对涉及重大案件或者特别复杂、疑难的鉴定事项，经委托人同意，可以申请司法鉴定协会组织有关专家进行论证，
可选申请及提议
-/
def check_980f8451f170_37 : Rule := ⟨"司法鉴定机构对涉及重大案件或者特别复杂、疑难的鉴定事项，经委托人同意，", some "经委托人同意", none, .request, "申请", "司法鉴定协会组织有关专家进行论证"⟩
theorem rule_980f8451f170_37 (e : Evidence) (c : Claim) :
    review check_980f8451f170_37 e c = .supported ↔ supported check_980f8451f170_37 e c :=
  supported_iff check_980f8451f170_37 e c
example : tests check_980f8451f170_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四十一条（节选）　当事人对司法鉴定意见有异议并经人民法院同意，或者人民法院认为需要的，可以委托司法鉴定协会组织有关专家进行论证，
可选委托、授权及邀请
-/
def check_980f8451f170_41 : Rule := ⟨"当事人对司法鉴定意见有异议并经人民法院同意，或者人民法院认为需要的，", none, none, .entrust, "委托", "司法鉴定协会组织有关专家进行论证"⟩
theorem rule_980f8451f170_41 (e : Evidence) (c : Claim) :
    review check_980f8451f170_41 e c = .supported ↔ supported check_980f8451f170_41 e c :=
  supported_iff check_980f8451f170_41 e c
example : tests check_980f8451f170_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十九条（节选）　有条件的国有林场，可以按规定设立森林公园和开展森林旅游活动。
可选组织及规划
-/
def check_da28f18c756f_19 : Rule := ⟨"有条件的国有林场，", none, some "按规定", .organization, "设立", "森林公园和开展森林旅游活动"⟩
theorem rule_da28f18c756f_19 (e : Evidence) (c : Claim) :
    review check_da28f18c756f_19 e c = .supported ↔ supported check_da28f18c756f_19 e c :=
  supported_iff check_da28f18c756f_19 e c
example : tests check_da28f18c756f_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十五条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_da28f18c756f_35 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_da28f18c756f_35 (e : Evidence) (c : Claim) :
    review check_da28f18c756f_35 e c = .supported ↔ supported check_da28f18c756f_35 e c :=
  supported_iff check_da28f18c756f_35 e c
example : tests check_da28f18c756f_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六十三条（节选）　土壤污染责任人无法认定的污染地块，土地使用权人实际承担土壤污染风险管控和修复的，可以按照规定申请土壤污染防治基金，
可选申请及提议
-/
def check_3bab600ae07f_63 : Rule := ⟨"土壤污染责任人无法认定的污染地块，土地使用权人实际承担土壤污染风险管控和修复的，", none, some "按照规定", .request, "申请", "土壤污染防治基金"⟩
theorem rule_3bab600ae07f_63 (e : Evidence) (c : Claim) :
    review check_3bab600ae07f_63 e c = .supported ↔ supported check_3bab600ae07f_63 e c :=
  supported_iff check_3bab600ae07f_63 e c
example : tests check_3bab600ae07f_63 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十四条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定。
可选决策程序
-/
def check_0a3ad8d73c99_14 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省地方性法规的部分规定"⟩
theorem rule_0a3ad8d73c99_14 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_14 e c = .supported ↔ supported check_0a3ad8d73c99_14 e c :=
  supported_iff check_0a3ad8d73c99_14 e c
example : tests check_0a3ad8d73c99_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0a3ad8d73c99_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_0a3ad8d73c99_22 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_22 e c = .supported ↔ supported check_0a3ad8d73c99_22 e c :=
  supported_iff check_0a3ad8d73c99_22 e c
example : tests check_0a3ad8d73c99_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十八条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_0a3ad8d73c99_28 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_0a3ad8d73c99_28 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_28 e c = .supported ↔ supported check_0a3ad8d73c99_28 e c :=
  supported_iff check_0a3ad8d73c99_28 e c
example : tests check_0a3ad8d73c99_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0a3ad8d73c99_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0a3ad8d73c99_30 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_30 e c = .supported ↔ supported check_0a3ad8d73c99_30 e c :=
  supported_iff check_0a3ad8d73c99_30 e c
example : tests check_0a3ad8d73c99_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十九条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_0a3ad8d73c99_39 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_0a3ad8d73c99_39 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_39 e c = .supported ↔ supported check_0a3ad8d73c99_39 e c :=
  supported_iff check_0a3ad8d73c99_39 e c
example : tests check_0a3ad8d73c99_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0a3ad8d73c99_50 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0a3ad8d73c99_50 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_50 e c = .supported ↔ supported check_0a3ad8d73c99_50 e c :=
  supported_iff check_0a3ad8d73c99_50 e c
example : tests check_0a3ad8d73c99_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_0a3ad8d73c99_52 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_0a3ad8d73c99_52 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_52 e c = .supported ↔ supported check_0a3ad8d73c99_52 e c :=
  supported_iff check_0a3ad8d73c99_52 e c
example : tests check_0a3ad8d73c99_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十五条（节选）　设区的市可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_0a3ad8d73c99_55 : Rule := ⟨"设区的市", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_0a3ad8d73c99_55 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_55 e c = .supported ↔ supported check_0a3ad8d73c99_55 e c :=
  supported_iff check_0a3ad8d73c99_55 e c
example : tests check_0a3ad8d73c99_55 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十九条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_3bf4cc48da8f_29 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_3bf4cc48da8f_29 (e : Evidence) (c : Claim) :
    review check_3bf4cc48da8f_29 e c = .supported ↔ supported check_3bf4cc48da8f_29 e c :=
  supported_iff check_3bf4cc48da8f_29 e c
example : tests check_3bf4cc48da8f_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十四条（节选）　家长可以通过志愿服务等形式参与幼儿园保育教育活动。
可选办理方式
-/
def check_1aa457435d95_44 : Rule := ⟨"家长", none, none, .method, "通过", "志愿服务等形式参与幼儿园保育教育活动"⟩
theorem rule_1aa457435d95_44 (e : Evidence) (c : Claim) :
    review check_1aa457435d95_44 e c = .supported ↔ supported check_1aa457435d95_44 e c :=
  supported_iff check_1aa457435d95_44 e c
example : tests check_1aa457435d95_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十八条（节选）　存在可能迟报、漏报、谎报、瞒报事故，事故特别复杂或者社会影响特别重大等情形的，上级人民政府可以按照有关规定决定提级调查。
可选决策程序
-/
def check_f2944509df6c_68 : Rule := ⟨"存在可能迟报、漏报、谎报、瞒报事故，事故特别复杂或者社会影响特别重大等情形的，上级人民政府", none, some "按照有关规定", .decision, "决定", "提级调查"⟩
theorem rule_f2944509df6c_68 (e : Evidence) (c : Claim) :
    review check_f2944509df6c_68 e c = .supported ↔ supported check_f2944509df6c_68 e c :=
  supported_iff check_f2944509df6c_68 e c
example : tests check_f2944509df6c_68 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十五条（节选）　经批准设立的宗教院校，可以按照有关规定申请法人登记。
可选申请及提议
-/
def check_7c497a7af6eb_15 : Rule := ⟨"经批准设立的宗教院校，", none, some "按照有关规定", .request, "申请", "法人登记"⟩
theorem rule_7c497a7af6eb_15 (e : Evidence) (c : Claim) :
    review check_7c497a7af6eb_15 e c = .supported ↔ supported check_7c497a7af6eb_15 e c :=
  supported_iff check_7c497a7af6eb_15 e c
example : tests check_7c497a7af6eb_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第五十条（节选）　宗教团体、宗教院校或者宗教活动场所可以选择房屋产权调换、重建或者货币补偿。
可选办理方式
-/
def check_7c497a7af6eb_50 : Rule := ⟨"宗教团体、宗教院校或者宗教活动场所", none, none, .method, "选择", "房屋产权调换、重建或者货币补偿"⟩
theorem rule_7c497a7af6eb_50 (e : Evidence) (c : Claim) :
    review check_7c497a7af6eb_50 e c = .supported ↔ supported check_7c497a7af6eb_50 e c :=
  supported_iff check_7c497a7af6eb_50 e c
example : tests check_7c497a7af6eb_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十二条（节选）　未建立工会的用人单位，上级工会可以派员帮助和指导职工依法组建工会，
可选委托、授权及邀请
-/
def check_b99f33e7e036_12 : Rule := ⟨"未建立工会的用人单位，上级工会", none, none, .entrust, "派员", "帮助和指导职工依法组建工会"⟩
theorem rule_b99f33e7e036_12 (e : Evidence) (c : Claim) :
    review check_b99f33e7e036_12 e c = .supported ↔ supported check_b99f33e7e036_12 e c :=
  supported_iff check_b99f33e7e036_12 e c
example : tests check_b99f33e7e036_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十一条（节选）　对患有疾病等原因行动不便的村民，可以设立流动票箱。
可选组织及规划
-/
def check_6b19ac689f38_21 : Rule := ⟨"对患有疾病等原因行动不便的村民，", none, none, .organization, "设立", "流动票箱"⟩
theorem rule_6b19ac689f38_21 (e : Evidence) (c : Claim) :
    review check_6b19ac689f38_21 e c = .supported ↔ supported check_6b19ac689f38_21 e c :=
  supported_iff check_6b19ac689f38_21 e c
example : tests check_6b19ac689f38_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三十五条（节选）　村民会议可以授权村民代表会议审议村民委员会的年度工作报告，
可选委托、授权及邀请
-/
def check_6b19ac689f38_35 : Rule := ⟨"村民会议", none, none, .entrust, "授权", "村民代表会议审议村民委员会的年度工作报告"⟩
theorem rule_6b19ac689f38_35 (e : Evidence) (c : Claim) :
    review check_6b19ac689f38_35 e c = .supported ↔ supported check_6b19ac689f38_35 e c :=
  supported_iff check_6b19ac689f38_35 e c
example : tests check_6b19ac689f38_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六十条（节选）　残疾人的合法权益受到侵害的，可以要求有关部门依法处理，
可选申请及提议
-/
def check_e6aa27b1e2a6_60 : Rule := ⟨"残疾人的合法权益受到侵害的，", none, none, .request, "要求", "有关部门依法处理"⟩
theorem rule_e6aa27b1e2a6_60 (e : Evidence) (c : Claim) :
    review check_e6aa27b1e2a6_60 e c = .supported ↔ supported check_e6aa27b1e2a6_60 e c :=
  supported_iff check_e6aa27b1e2a6_60 e c
example : tests check_e6aa27b1e2a6_60 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十五条（节选）　对献血者，所在单位可以给予适当补贴。
可选办理方式
-/
def check_0a7041358959_15 : Rule := ⟨"对献血者，所在单位", none, none, .method, "给予", "适当补贴"⟩
theorem rule_0a7041358959_15 (e : Evidence) (c : Claim) :
    review check_0a7041358959_15 e c = .supported ↔ supported check_0a7041358959_15 e c :=
  supported_iff check_0a7041358959_15 e c
example : tests check_0a7041358959_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十六条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_79f283f17670_36 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_79f283f17670_36 (e : Evidence) (c : Claim) :
    review check_79f283f17670_36 e c = .supported ↔ supported check_79f283f17670_36 e c :=
  supported_iff check_79f283f17670_36 e c
example : tests check_79f283f17670_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十六条（节选）　开发区因自身发展需要、国家重点项目实施以及国土空间规划调整等原因，可以根据国家和省有关规定申请扩区、调区。
可选申请及提议
-/
def check_18d6218f977b_16 : Rule := ⟨"开发区因自身发展需要、国家重点项目实施以及国土空间规划调整等原因，", none, some "根据国家和省有关规定", .request, "申请", "扩区、调区"⟩
theorem rule_18d6218f977b_16 (e : Evidence) (c : Claim) :
    review check_18d6218f977b_16 e c = .supported ↔ supported check_18d6218f977b_16 e c :=
  supported_iff check_18d6218f977b_16 e c
example : tests check_18d6218f977b_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第二十一条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_75da99fbd1ba_21 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_75da99fbd1ba_21 (e : Evidence) (c : Claim) :
    review check_75da99fbd1ba_21 e c = .supported ↔ supported check_75da99fbd1ba_21 e c :=
  supported_iff check_75da99fbd1ba_21 e c
example : tests check_75da99fbd1ba_21 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十一条（节选）　以技术开发、技术转让、技术咨询、技术服务为内容的技术承包合同、技术产权交易合同，可以根据合同内容确定合同的类型，
可选决策程序
-/
def check_65ecae6791f3_21 : Rule := ⟨"以技术开发、技术转让、技术咨询、技术服务为内容的技术承包合同、技术产权交易合同，", none, some "根据合同内容", .decision, "确定", "合同的类型"⟩
theorem rule_65ecae6791f3_21 (e : Evidence) (c : Claim) :
    review check_65ecae6791f3_21 e c = .supported ↔ supported check_65ecae6791f3_21 e c :=
  supported_iff check_65ecae6791f3_21 e c
example : tests check_65ecae6791f3_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十九条（节选）　对临时监护的未成年人，民政部门可以采取委托亲属抚养、家庭寄养等方式进行安置，
可选办理方式
-/
def check_bb709dcc5de3_69 : Rule := ⟨"对临时监护的未成年人，民政部门", none, none, .method, "采取", "委托亲属抚养、家庭寄养等方式进行安置"⟩
theorem rule_bb709dcc5de3_69 (e : Evidence) (c : Claim) :
    review check_bb709dcc5de3_69 e c = .supported ↔ supported check_bb709dcc5de3_69 e c :=
  supported_iff check_bb709dcc5de3_69 e c
example : tests check_bb709dcc5de3_69 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十五条（节选）　村务监督委员会接受乡镇人民政府指导，向村民会议和村民代表会议负责，其成员可以列席村民委员会会议。
可选议事与提交程序
-/
def check_73c4da83116c_15 : Rule := ⟨"村务监督委员会接受乡镇人民政府指导，向村民会议和村民代表会议负责，其成员", none, none, .convene, "列席", "村民委员会会议"⟩
theorem rule_73c4da83116c_15 (e : Evidence) (c : Claim) :
    review check_73c4da83116c_15 e c = .supported ↔ supported check_73c4da83116c_15 e c :=
  supported_iff check_73c4da83116c_15 e c
example : tests check_73c4da83116c_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十四条（节选）　档案馆提供档案和咨询服务，可以按照国家和省有关规定收取费用。
可选办理方式
-/
def check_053f8eff7652_34 : Rule := ⟨"档案馆提供档案和咨询服务，", none, some "按照国家和省有关规定", .method, "收取", "费用"⟩
theorem rule_053f8eff7652_34 (e : Evidence) (c : Claim) :
    review check_053f8eff7652_34 e c = .supported ↔ supported check_053f8eff7652_34 e c :=
  supported_iff check_053f8eff7652_34 e c
example : tests check_053f8eff7652_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第六条（节选）　省住房城乡建设主管部门可以根据本省实际情况，组织编制严于国家标准或者行业标准的地方建筑节能标准，
可选组织及规划
-/
def check_0962f592862f_6 : Rule := ⟨"省住房城乡建设主管部门", none, some "根据本省实际情况", .organization, "组织编制", "严于国家标准或者行业标准的地方建筑节能标准"⟩
theorem rule_0962f592862f_6 (e : Evidence) (c : Claim) :
    review check_0962f592862f_6 e c = .supported ↔ supported check_0962f592862f_6 e c :=
  supported_iff check_0962f592862f_6 e c
example : tests check_0962f592862f_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十七条（节选）　人民法院对拖欠中小民营经济组织账款案件依法及时立案、审理、执行，可以根据自愿和合法的原则进行调解，
可选办理方式
-/
def check_84990a8038d7_27 : Rule := ⟨"人民法院对拖欠中小民营经济组织账款案件依法及时立案、审理、执行，", none, some "根据自愿和合法的原则", .method, "进行", "调解"⟩
theorem rule_84990a8038d7_27 (e : Evidence) (c : Claim) :
    review check_84990a8038d7_27 e c = .supported ↔ supported check_84990a8038d7_27 e c :=
  supported_iff check_84990a8038d7_27 e c
example : tests check_84990a8038d7_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十条（节选）　县级以上人民政府根据依法批准的流域水生态环境保护规划和实际需要，可以组织编制本行政区域的水生态环境保护规划或者实施方案。
可选组织及规划
-/
def check_8979e7549857_10 : Rule := ⟨"县级以上人民政府根据依法批准的流域水生态环境保护规划和实际需要，", none, none, .organization, "组织编制", "本行政区域的水生态环境保护规划或者实施方案"⟩
theorem rule_8979e7549857_10 (e : Evidence) (c : Claim) :
    review check_8979e7549857_10 e c = .supported ↔ supported check_8979e7549857_10 e c :=
  supported_iff check_8979e7549857_10 e c
example : tests check_8979e7549857_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十三条（节选）　省人民政府对国家水生态环境质量标准和水污染物排放标准中未作规定的项目，可以制定本省的地方标准；
可选组织及规划
-/
def check_8979e7549857_13 : Rule := ⟨"省人民政府对国家水生态环境质量标准和水污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "本省的地方标准"⟩
theorem rule_8979e7549857_13 (e : Evidence) (c : Claim) :
    review check_8979e7549857_13 e c = .supported ↔ supported check_8979e7549857_13 e c :=
  supported_iff check_8979e7549857_13 e c
example : tests check_8979e7549857_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十五条（节选）　省际货物运输和省内客运、散装液体危险货物运输航线、水域出现运力严重过剩，影响或者可能影响水路运输安全的情形时，省交通运输主管部门可以决定暂停新增运力。
可选决策程序
-/
def check_be691cf34257_35 : Rule := ⟨"省际货物运输和省内客运、散装液体危险货物运输航线、水域出现运力严重过剩，影响或者可能影响水路运输安全的情形时，省交通运输主管部门", none, none, .decision, "决定", "暂停新增运力"⟩
theorem rule_be691cf34257_35 (e : Evidence) (c : Claim) :
    review check_be691cf34257_35 e c = .supported ↔ supported check_be691cf34257_35 e c :=
  supported_iff check_be691cf34257_35 e c
example : tests check_be691cf34257_35 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第八条（节选）　公民为维护自身权益，因经济困难没有委托代理人的，可以申请法律援助。
可选申请及提议
-/
def check_5df19917c446_8 : Rule := ⟨"公民为维护自身权益，因经济困难没有委托代理人的，", none, none, .request, "申请", "法律援助"⟩
theorem rule_5df19917c446_8 (e : Evidence) (c : Claim) :
    review check_5df19917c446_8 e c = .supported ↔ supported check_5df19917c446_8 e c :=
  supported_iff check_5df19917c446_8 e c
example : tests check_5df19917c446_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十条（节选）　公民因重大疾病、自然灾害或者其他不可抗力无力支付法律服务费用的，可以申请法律援助，
可选申请及提议
-/
def check_5df19917c446_10 : Rule := ⟨"公民因重大疾病、自然灾害或者其他不可抗力无力支付法律服务费用的，", none, none, .request, "申请", "法律援助"⟩
theorem rule_5df19917c446_10 (e : Evidence) (c : Claim) :
    review check_5df19917c446_10 e c = .supported ↔ supported check_5df19917c446_10 e c :=
  supported_iff check_5df19917c446_10 e c
example : tests check_5df19917c446_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十二条（节选）　在搜寻救助过程中，出现可能直接危及救助人员生命安全的紧急情况时，现场指挥或者海上搜救中心可以决定暂时撤离救助人员。
可选决策程序
-/
def check_b778c354ebb3_32 : Rule := ⟨"在搜寻救助过程中，出现可能直接危及救助人员生命安全的紧急情况时，现场指挥或者海上搜救中心", none, none, .decision, "决定", "暂时撤离救助人员"⟩
theorem rule_b778c354ebb3_32 (e : Evidence) (c : Claim) :
    review check_b778c354ebb3_32 e c = .supported ↔ supported check_b778c354ebb3_32 e c :=
  supported_iff check_b778c354ebb3_32 e c
example : tests check_b778c354ebb3_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府可以根据国家和省有关规定，实行管道燃气特许经营制度，
可选办理方式
-/
def check_ed4cfe40233d_18 : Rule := ⟨"设区的市、县（市、区）人民政府", none, some "根据国家和省有关规定", .method, "实行", "管道燃气特许经营制度"⟩
theorem rule_ed4cfe40233d_18 (e : Evidence) (c : Claim) :
    review check_ed4cfe40233d_18 e c = .supported ↔ supported check_ed4cfe40233d_18 e c :=
  supported_iff check_ed4cfe40233d_18 e c
example : tests check_ed4cfe40233d_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四十条（节选）　抢险抢修人员在处理燃气事故紧急情况时，对影响抢险抢修的其他设施，可以采取必要的应急措施，
可选办理方式
-/
def check_ed4cfe40233d_40 : Rule := ⟨"抢险抢修人员在处理燃气事故紧急情况时，对影响抢险抢修的其他设施，", none, none, .method, "采取", "必要的应急措施"⟩
theorem rule_ed4cfe40233d_40 (e : Evidence) (c : Claim) :
    review check_ed4cfe40233d_40 e c = .supported ↔ supported check_ed4cfe40233d_40 e c :=
  supported_iff check_ed4cfe40233d_40 e c
example : tests check_ed4cfe40233d_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十四条（节选）　公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_ed99be269c28_34 : Rule := ⟨"公民、法人或者其他组织认为行政机关作出的具体行政行为侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_ed99be269c28_34 (e : Evidence) (c : Claim) :
    review check_ed99be269c28_34 e c = .supported ↔ supported check_ed99be269c28_34 e c :=
  supported_iff check_ed99be269c28_34 e c
example : tests check_ed99be269c28_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第十五条（节选）　经评估暂不适应普通幼儿园生活的特殊需要儿童，可以选择到特殊教育幼儿园或者特殊教育学校、儿童福利机构、残疾儿童康复机构的学前部（班）接受学前教育和康复训练。
可选办理方式
-/
def check_8055cd1bac91_15 : Rule := ⟨"经评估暂不适应普通幼儿园生活的特殊需要儿童，", none, none, .method, "选择", "到特殊教育幼儿园或者特殊教育学校、儿童福利机构、残疾儿童康复机构的学前部（班）接受学前教育和康复训练"⟩
theorem rule_8055cd1bac91_15 (e : Evidence) (c : Claim) :
    review check_8055cd1bac91_15 e c = .supported ↔ supported check_8055cd1bac91_15 e c :=
  supported_iff check_8055cd1bac91_15 e c
example : tests check_8055cd1bac91_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十六条（节选）　在特殊教育学校学习的学生，经教育、康复训练后能够接受普通教育的，学校可以建议学生的父母或者其他监护人将其转入或者升入普通学校接受义务教育。
可选申请及提议
-/
def check_8055cd1bac91_26 : Rule := ⟨"在特殊教育学校学习的学生，经教育、康复训练后能够接受普通教育的，学校", none, none, .request, "建议", "学生的父母或者其他监护人将其转入或者升入普通学校接受义务教育"⟩
theorem rule_8055cd1bac91_26 (e : Evidence) (c : Claim) :
    review check_8055cd1bac91_26 e c = .supported ↔ supported check_8055cd1bac91_26 e c :=
  supported_iff check_8055cd1bac91_26 e c
example : tests check_8055cd1bac91_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十七条（节选）　在发生自然灾害或者突发性事件等可能危及电力设施安全的紧急情况时，电力设施产权人可以先行采取紧急措施，
可选办理方式
-/
def check_eb386d22c9e8_17 : Rule := ⟨"在发生自然灾害或者突发性事件等可能危及电力设施安全的紧急情况时，电力设施产权人", none, some "先行", .method, "采取", "紧急措施"⟩
theorem rule_eb386d22c9e8_17 (e : Evidence) (c : Claim) :
    review check_eb386d22c9e8_17 e c = .supported ↔ supported check_eb386d22c9e8_17 e c :=
  supported_iff check_eb386d22c9e8_17 e c
example : tests check_eb386d22c9e8_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第三十五条（节选）　必要时，省人民政府可以依照《中华人民共和国价格法》的规定采取相应措施。
可选办理方式
-/
def check_3d89f5a2f877_35 : Rule := ⟨"必要时，省人民政府", some "必要时", some "依照《中华人民共和国价格法》的规定", .method, "采取", "相应措施"⟩
theorem rule_3d89f5a2f877_35 (e : Evidence) (c : Claim) :
    review check_3d89f5a2f877_35 e c = .supported ↔ supported check_3d89f5a2f877_35 e c :=
  supported_iff check_3d89f5a2f877_35 e c
example : tests check_3d89f5a2f877_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第四十八条（节选）　县级以上人民政府对非营利性职业学校和职业培训机构可以采取政府补贴、基金奖励、捐资激励等扶持措施，
可选办理方式
-/
def check_e10d17b81038_48 : Rule := ⟨"县级以上人民政府对非营利性职业学校和职业培训机构", none, none, .method, "采取", "政府补贴、基金奖励、捐资激励等扶持措施"⟩
theorem rule_e10d17b81038_48 (e : Evidence) (c : Claim) :
    review check_e10d17b81038_48 e c = .supported ↔ supported check_e10d17b81038_48 e c :=
  supported_iff check_e10d17b81038_48 e c
example : tests check_e10d17b81038_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十二条（节选）　省住房城乡建设主管部门可以制定地方建筑节能标准，
可选组织及规划
-/
def check_62624f09fc8b_12 : Rule := ⟨"省住房城乡建设主管部门", none, none, .organization, "制定", "地方建筑节能标准"⟩
theorem rule_62624f09fc8b_12 (e : Evidence) (c : Claim) :
    review check_62624f09fc8b_12 e c = .supported ↔ supported check_62624f09fc8b_12 e c :=
  supported_iff check_62624f09fc8b_12 e c
example : tests check_62624f09fc8b_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十一条（节选）　著作权行政管理部门就专门性问题可以委托鉴定机构和专家进行作品鉴定。
可选委托、授权及邀请
-/
def check_db26ec271489_31 : Rule := ⟨"著作权行政管理部门就专门性问题", none, none, .entrust, "委托", "鉴定机构和专家进行作品鉴定"⟩
theorem rule_db26ec271489_31 (e : Evidence) (c : Claim) :
    review check_db26ec271489_31 e c = .supported ↔ supported check_db26ec271489_31 e c :=
  supported_iff check_db26ec271489_31 e c
example : tests check_db26ec271489_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十四条（节选）　行政执法监督机关在实施行政执法监督过程中，认为行政执法监督事项涉及有关单位职责和权限的，可以提请有关单位予以协助。
可选议事与提交程序
-/
def check_127d0f78f220_24 : Rule := ⟨"行政执法监督机关在实施行政执法监督过程中，认为行政执法监督事项涉及有关单位职责和权限的，", none, none, .convene, "提请", "有关单位予以协助"⟩
theorem rule_127d0f78f220_24 (e : Evidence) (c : Claim) :
    review check_127d0f78f220_24 e c = .supported ↔ supported check_127d0f78f220_24 e c :=
  supported_iff check_127d0f78f220_24 e c
example : tests check_127d0f78f220_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十五条（节选）　有条件的可以建立退役军人创业孵化基地和创业园区，
可选组织及规划
-/
def check_264d51e8f2ad_35 : Rule := ⟨"有条件的", none, none, .organization, "建立", "退役军人创业孵化基地和创业园区"⟩
theorem rule_264d51e8f2ad_35 (e : Evidence) (c : Claim) :
    review check_264d51e8f2ad_35 e c = .supported ↔ supported check_264d51e8f2ad_35 e c :=
  supported_iff check_264d51e8f2ad_35 e c
example : tests check_264d51e8f2ad_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十条（节选）　机动车检验检测机构依法取得市场监督管理部门颁发的计量认证证书，可以开展机动车综合性能检测业务。
可选组织及规划
-/
def check_9086c9792e3b_10 : Rule := ⟨"机动车检验检测机构依法取得市场监督管理部门颁发的计量认证证书，", none, none, .organization, "开展", "机动车综合性能检测业务"⟩
theorem rule_9086c9792e3b_10 (e : Evidence) (c : Claim) :
    review check_9086c9792e3b_10 e c = .supported ↔ supported check_9086c9792e3b_10 e c :=
  supported_iff check_9086c9792e3b_10 e c
example : tests check_9086c9792e3b_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十九条（节选）　货运经营者和货物托运人可以采用道路货物运单的形式订立道路货物运输合同。
可选办理方式
-/
def check_9086c9792e3b_29 : Rule := ⟨"货运经营者和货物托运人", none, none, .method, "采用", "道路货物运单的形式订立道路货物运输合同"⟩
theorem rule_9086c9792e3b_29 (e : Evidence) (c : Claim) :
    review check_9086c9792e3b_29 e c = .supported ↔ supported check_9086c9792e3b_29 e c :=
  supported_iff check_9086c9792e3b_29 e c
example : tests check_9086c9792e3b_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十四条（节选）　办理遗体捐献登记手续后，捐献人可以变更登记内容或者撤销登记。
可选决策程序
-/
def check_f5adfa62d31a_14 : Rule := ⟨"办理遗体捐献登记手续后，捐献人", none, none, .decision, "变更", "登记内容或者撤销登记"⟩
theorem rule_f5adfa62d31a_14 (e : Evidence) (c : Claim) :
    review check_f5adfa62d31a_14 e c = .supported ↔ supported check_f5adfa62d31a_14 e c :=
  supported_iff check_f5adfa62d31a_14 e c
example : tests check_f5adfa62d31a_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十四条（节选）　境内外企业及其他经济组织和个人，在保税港区可以依法取得土地使用权或者承租、购置房产，
可选办理方式
-/
def check_39e54b726faf_14 : Rule := ⟨"境内外企业及其他经济组织和个人，在保税港区", none, some "依法", .method, "取得", "土地使用权或者承租、购置房产"⟩
theorem rule_39e54b726faf_14 (e : Evidence) (c : Claim) :
    review check_39e54b726faf_14 e c = .supported ↔ supported check_39e54b726faf_14 e c :=
  supported_iff check_39e54b726faf_14 e c
example : tests check_39e54b726faf_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十四条（节选）　对保税港区内因业务需要经常出国、出境的人员，可以按照有关规定实行一次审批、一年内多次有效的出国审批办法，
可选办理方式
-/
def check_39e54b726faf_34 : Rule := ⟨"对保税港区内因业务需要经常出国、出境的人员，", none, some "按照有关规定", .method, "实行", "一次审批、一年内多次有效的出国审批办法"⟩
theorem rule_39e54b726faf_34 (e : Evidence) (c : Claim) :
    review check_39e54b726faf_34 e c = .supported ↔ supported check_39e54b726faf_34 e c :=
  supported_iff check_39e54b726faf_34 e c
example : tests check_39e54b726faf_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十三条（节选）　西海岸新区可以根据发展需要以及国家和省有关规定，制定招商引资和产业扶持政策，
可选组织及规划
-/
def check_6408202c07ad_43 : Rule := ⟨"西海岸新区", none, some "根据发展需要以及国家和省有关规定", .organization, "制定", "招商引资和产业扶持政策"⟩
theorem rule_6408202c07ad_43 (e : Evidence) (c : Claim) :
    review check_6408202c07ad_43 e c = .supported ↔ supported check_6408202c07ad_43 e c :=
  supported_iff check_6408202c07ad_43 e c
example : tests check_6408202c07ad_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三十八条（节选）　转化拥有自主知识产权的职务高新技术成果的，成果完成人可以根据不同的转化方式获得与其贡献相当的股权、收益或者奖励。
可选办理方式
-/
def check_320154dd1bad_38 : Rule := ⟨"转化拥有自主知识产权的职务高新技术成果的，成果完成人", none, some "根据不同的转化方式", .method, "获得", "与其贡献相当的股权、收益或者奖励"⟩
theorem rule_320154dd1bad_38 (e : Evidence) (c : Claim) :
    review check_320154dd1bad_38 e c = .supported ↔ supported check_320154dd1bad_38 e c :=
  supported_iff check_320154dd1bad_38 e c
example : tests check_320154dd1bad_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
