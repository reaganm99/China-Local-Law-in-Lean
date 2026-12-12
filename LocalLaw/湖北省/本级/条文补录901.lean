import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十四条（节选）　企业核心技术人员、高层管理人员达成业绩、服务年限等企业设定条件后，可以按照约定价格购入对应权益。
条件许可行为
-/
def check_db4bbb9103b7_34 : Rule := ⟨.may, some "企业核心技术人员、高层管理人员达成业绩、服务年限等企业设定条件后", none, "按照约定价格购入对应权益"⟩
theorem rule_db4bbb9103b7_34 (x : Request) :
    basis check_db4bbb9103b7_34 x = .allowed ↔ established check_db4bbb9103b7_34 x :=
  basis_iff check_db4bbb9103b7_34 x
example : tests check_db4bbb9103b7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十五条（节选）　公民、法人或者其他组织对管委会制定的规范性文件有异议的，可以提请市人民政府进行审查。
条件许可行为
-/
def check_db4bbb9103b7_45 : Rule := ⟨.may, some "公民、法人或者其他组织对管委会制定的规范性文件有异议的", none, "提请市人民政府进行审查"⟩
theorem rule_db4bbb9103b7_45 (x : Request) :
    basis check_db4bbb9103b7_45 x = .allowed ↔ established check_db4bbb9103b7_45 x :=
  basis_iff check_db4bbb9103b7_45 x
example : tests check_db4bbb9103b7_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十六条（节选）　获得中国专利优秀奖、湖北专利奖的，可以优先推荐申报相关技术职称。
条件许可行为
-/
def check_5516b293877e_16 : Rule := ⟨.may, some "获得中国专利优秀奖、湖北专利奖的", none, "优先推荐申报相关技术职称"⟩
theorem rule_5516b293877e_16 (x : Request) :
    basis check_5516b293877e_16 x = .allowed ↔ established check_5516b293877e_16 x :=
  basis_iff check_5516b293877e_16 x
example : tests check_5516b293877e_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第二十六条（节选）　专利侵权纠纷的当事人请求行政机关处理的，可以依法向侵权行为地或者被请求人所在地专利管理部门提出。
条件许可行为
-/
def check_5516b293877e_26 : Rule := ⟨.may, some "专利侵权纠纷的当事人请求行政机关处理的", none, "依法向侵权行为地或者被请求人所在地专利管理部门提出"⟩
theorem rule_5516b293877e_26 (x : Request) :
    basis check_5516b293877e_26 x = .allowed ↔ established check_5516b293877e_26 x :=
  basis_iff check_5516b293877e_26 x
example : tests check_5516b293877e_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第五条（节选）　乡镇人民代表大会有权撤销乡镇人民政府不适当的决定和命令。
主体权利行使
-/
def check_520d7301fdcd_5 : Rule := ⟨.right, none, some "乡镇人民代表大会", "撤销乡镇人民政府不适当的决定和命令"⟩
theorem rule_520d7301fdcd_5 (x : Request) :
    basis check_520d7301fdcd_5 x = .entitled ↔ established check_520d7301fdcd_5 x :=
  basis_iff check_520d7301fdcd_5 x
example : tests check_520d7301fdcd_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第七条（节选）　需要继续调查核实的，可以延迟提出其当选有效或者无效的意见。
条件许可行为
-/
def check_520d7301fdcd_7 : Rule := ⟨.may, some "需要继续调查核实的", none, "延迟提出其当选有效或者无效的意见"⟩
theorem rule_520d7301fdcd_7 (x : Request) :
    basis check_520d7301fdcd_7 x = .allowed ↔ established check_520d7301fdcd_7 x :=
  basis_iff check_520d7301fdcd_7 x
example : tests check_520d7301fdcd_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十八条（节选）　交工验收合格的，可以试运营。
条件许可行为
-/
def check_23f9fa0dddb8_18 : Rule := ⟨.may, some "交工验收合格的", none, "试运营"⟩
theorem rule_23f9fa0dddb8_18 (x : Request) :
    basis check_23f9fa0dddb8_18 x = .allowed ↔ established check_23f9fa0dddb8_18 x :=
  basis_iff check_23f9fa0dddb8_18 x
example : tests check_23f9fa0dddb8_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第八条（节选）　主任委员因故不能主持工作时，可以委托一名副主任委员临时主持工作。
条件许可行为
-/
def check_d82efa15a255_8 : Rule := ⟨.may, some "主任委员因故不能主持工作时", none, "委托一名副主任委员临时主持工作"⟩
theorem rule_d82efa15a255_8 (x : Request) :
    basis check_d82efa15a255_8 x = .allowed ↔ established check_d82efa15a255_8 x :=
  basis_iff check_d82efa15a255_8 x
example : tests check_d82efa15a255_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第六条（节选）　代表有权对省人民代表大会及其常务委员会、省人民政府及其所属部门、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见。
主体权利行使
-/
def check_b3036c6a0651_6 : Rule := ⟨.right, none, some "代表", "对省人民代表大会及其常务委员会、省人民政府及其所属部门、省高级人民法院、省人民检察院和其他机关、组织的工作提出建议、批评和意见"⟩
theorem rule_b3036c6a0651_6 (x : Request) :
    basis check_b3036c6a0651_6 x = .entitled ↔ established check_b3036c6a0651_6 x :=
  basis_iff check_b3036c6a0651_6 x
example : tests check_b3036c6a0651_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十条（节选）　代表可以撤回本人提出的建议、批评和意见。
主体许可行为
-/
def check_b3036c6a0651_10 : Rule := ⟨.may, none, some "代表", "撤回本人提出的建议、批评和意见"⟩
theorem rule_b3036c6a0651_10 (x : Request) :
    basis check_b3036c6a0651_10 x = .allowed ↔ established check_b3036c6a0651_10 x :=
  basis_iff check_b3036c6a0651_10 x
example : tests check_b3036c6a0651_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十三条（节选）　代表可以直接向承办单位或者通过省人民代表大会常务委员会工作机构了解所提建议、批评和意见的办理情况。
主体许可行为
-/
def check_b3036c6a0651_23 : Rule := ⟨.may, none, some "代表", "直接向承办单位或者通过省人民代表大会常务委员会工作机构了解所提建议、批评和意见的办理情况"⟩
theorem rule_b3036c6a0651_23 (x : Request) :
    basis check_b3036c6a0651_23 x = .allowed ↔ established check_b3036c6a0651_23 x :=
  basis_iff check_b3036c6a0651_23 x
example : tests check_b3036c6a0651_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十八条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_52bf21deac90_38 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_52bf21deac90_38 (x : Request) :
    basis check_52bf21deac90_38 x = .allowed ↔ established check_52bf21deac90_38 x :=
  basis_iff check_52bf21deac90_38 x
example : tests check_52bf21deac90_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十七条（节选）　新闻单位可以采访、报道会议情况。
主体许可行为
-/
def check_38997af1f283_17 : Rule := ⟨.may, none, some "新闻单位", "采访、报道会议情况"⟩
theorem rule_38997af1f283_17 (x : Request) :
    basis check_38997af1f283_17 x = .allowed ↔ established check_38997af1f283_17 x :=
  basis_iff check_38997af1f283_17 x
example : tests check_38997af1f283_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十九条（节选）　常委会组成人员半数以上对受质询机关的答复不满意的，可以继续质询。
条件许可行为
-/
def check_38997af1f283_39 : Rule := ⟨.may, some "常委会组成人员半数以上对受质询机关的答复不满意的", none, "继续质询"⟩
theorem rule_38997af1f283_39 (x : Request) :
    basis check_38997af1f283_39 x = .allowed ↔ established check_38997af1f283_39 x :=
  basis_iff check_38997af1f283_39 x
example : tests check_38997af1f283_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十四条（节选）　不同代表团的代表可以联合提名。
主体许可行为
-/
def check_84590a6880d3_44 : Rule := ⟨.may, none, some "不同代表团的代表", "联合提名"⟩
theorem rule_84590a6880d3_44 (x : Request) :
    basis check_84590a6880d3_44 x = .allowed ↔ established check_84590a6880d3_44 x :=
  basis_iff check_84590a6880d3_44 x
example : tests check_84590a6880d3_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十七条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问；
条件许可行为
-/
def check_84590a6880d3_57 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_84590a6880d3_57 (x : Request) :
    basis check_84590a6880d3_57 x = .allowed ↔ established check_84590a6880d3_57 x :=
  basis_iff check_84590a6880d3_57 x
example : tests check_84590a6880d3_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十二条（节选）　调查委员会可以聘请有关专门人员参加调查工作。
主体许可行为
-/
def check_84590a6880d3_62 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专门人员参加调查工作"⟩
theorem rule_84590a6880d3_62 (x : Request) :
    basis check_84590a6880d3_62 x = .allowed ↔ established check_84590a6880d3_62 x :=
  basis_iff check_84590a6880d3_62 x
example : tests check_84590a6880d3_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第六条（节选）　企业工会履行职责遇到困难时，有权提请上级工会予以帮助。
条件权利行使
-/
def check_a5e0560f81e7_6 : Rule := ⟨.right, some "企业工会履行职责遇到困难时", none, "提请上级工会予以帮助"⟩
theorem rule_a5e0560f81e7_6 (x : Request) :
    basis check_a5e0560f81e7_6 x = .entitled ↔ established check_a5e0560f81e7_6 x :=
  basis_iff check_a5e0560f81e7_6 x
example : tests check_a5e0560f81e7_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第六条（节选）　企业认为人民政府及其他国家机关、组织制定的规范性文件侵犯其合法权益的，可以依法要求制定机关和其他有关机关对规范性文件予以审查。
条件许可行为
-/
def check_26ab622a738a_6 : Rule := ⟨.may, some "企业认为人民政府及其他国家机关、组织制定的规范性文件侵犯其合法权益的", none, "依法要求制定机关和其他有关机关对规范性文件予以审查"⟩
theorem rule_26ab622a738a_6 (x : Request) :
    basis check_26ab622a738a_6 x = .allowed ↔ established check_26ab622a738a_6 x :=
  basis_iff check_26ab622a738a_6 x
example : tests check_26ab622a738a_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十八条（节选）　任何单位和个人有权对增加企业负担的违法行为进行举报、投诉。
主体权利行使
-/
def check_26ab622a738a_18 : Rule := ⟨.right, none, some "任何单位和个人", "对增加企业负担的违法行为进行举报、投诉"⟩
theorem rule_26ab622a738a_18 (x : Request) :
    basis check_26ab622a738a_18 x = .entitled ↔ established check_26ab622a738a_18 x :=
  basis_iff check_26ab622a738a_18 x
example : tests check_26ab622a738a_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十二条（节选）　举报、投诉者对举报、投诉事项的处理结果有异议的，可以向作出处理决定机关的上一级行政机关申请复查。
条件许可行为
-/
def check_26ab622a738a_22 : Rule := ⟨.may, some "举报、投诉者对举报、投诉事项的处理结果有异议的", none, "向作出处理决定机关的上一级行政机关申请复查"⟩
theorem rule_26ab622a738a_22 (x : Request) :
    basis check_26ab622a738a_22 x = .allowed ↔ established check_26ab622a738a_22 x :=
  basis_iff check_26ab622a738a_22 x
example : tests check_26ab622a738a_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第三十七条（节选）　符合志愿服务条件的，可以依照有关规定录入国家志愿服务信息系统。
条件许可行为
-/
def check_bd33d7233293_37 : Rule := ⟨.may, some "符合志愿服务条件的", none, "依照有关规定录入国家志愿服务信息系统"⟩
theorem rule_bd33d7233293_37 (x : Request) :
    basis check_bd33d7233293_37 x = .allowed ↔ established check_bd33d7233293_37 x :=
  basis_iff check_bd33d7233293_37 x
example : tests check_bd33d7233293_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第四十六条（节选）　新建村（社区）卫生服务机构时，可以同步建设医养结合服务设施。
条件许可行为
-/
def check_1fe3565e0c3c_46 : Rule := ⟨.may, some "新建村（社区）卫生服务机构时", none, "同步建设医养结合服务设施"⟩
theorem rule_1fe3565e0c3c_46 (x : Request) :
    basis check_1fe3565e0c3c_46 x = .allowed ↔ established check_1fe3565e0c3c_46 x :=
  basis_iff check_1fe3565e0c3c_46 x
example : tests check_1fe3565e0c3c_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第九条（节选）　其他单位可以根据需要设立内部审计机构或者明确履行内部审计职责的内设机构（以下统称内部审计机构）。
主体许可行为
-/
def check_2db6416b9e89_9 : Rule := ⟨.may, none, some "其他单位", "根据需要设立内部审计机构或者明确履行内部审计职责的内设机构（以下统称内部审计机构）"⟩
theorem rule_2db6416b9e89_9 (x : Request) :
    basis check_2db6416b9e89_9 x = .allowed ↔ established check_2db6416b9e89_9 x :=
  basis_iff check_2db6416b9e89_9 x
example : tests check_2db6416b9e89_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十条（节选）　国有企业可以根据需要建立总审计师制度。
主体许可行为
-/
def check_2db6416b9e89_10 : Rule := ⟨.may, none, some "国有企业", "根据需要建立总审计师制度"⟩
theorem rule_2db6416b9e89_10 (x : Request) :
    basis check_2db6416b9e89_10 x = .allowed ↔ established check_2db6416b9e89_10 x :=
  basis_iff check_2db6416b9e89_10 x
example : tests check_2db6416b9e89_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二十三条（节选）　被审计对象以及相关人员对审计报告有异议的，可以向内部审计机构所在单位提出。
条件许可行为
-/
def check_2db6416b9e89_23 : Rule := ⟨.may, some "被审计对象以及相关人员对审计报告有异议的", none, "向内部审计机构所在单位提出"⟩
theorem rule_2db6416b9e89_23 (x : Request) :
    basis check_2db6416b9e89_23 x = .allowed ↔ established check_2db6416b9e89_23 x :=
  basis_iff check_2db6416b9e89_23 x
example : tests check_2db6416b9e89_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第四十三条（节选）　内部审计机构对单位内部管理的领导人员履行经济责任、自然资源资产管理和生态环境保护责任等情况进行审计时，可以参照执行国家有关审计的规定。
条件许可行为
-/
def check_2db6416b9e89_43 : Rule := ⟨.may, some "内部审计机构对单位内部管理的领导人员履行经济责任、自然资源资产管理和生态环境保护责任等情况进行审计时", none, "参照执行国家有关审计的规定"⟩
theorem rule_2db6416b9e89_43 (x : Request) :
    basis check_2db6416b9e89_43 x = .allowed ↔ established check_2db6416b9e89_43 x :=
  basis_iff check_2db6416b9e89_43 x
example : tests check_2db6416b9e89_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_bed2130fce79_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_bed2130fce79_33 (x : Request) :
    basis check_bed2130fce79_33 x = .allowed ↔ established check_bed2130fce79_33 x :=
  basis_iff check_bed2130fce79_33 x
example : tests check_bed2130fce79_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第二十六条（节选）　发生纠纷的，当事人可以要求生态环境行政主管部门或者农业农村行政主管部门进行处理。
条件许可行为
-/
def check_aefc36a52986_26 : Rule := ⟨.may, some "发生纠纷的", some "当事人", "要求生态环境行政主管部门或者农业农村行政主管部门进行处理"⟩
theorem rule_aefc36a52986_26 (x : Request) :
    basis check_aefc36a52986_26 x = .allowed ↔ established check_aefc36a52986_26 x :=
  basis_iff check_aefc36a52986_26 x
example : tests check_aefc36a52986_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十二条（节选）　农村集体经济组织有权依法决定集体资产的经营方式。
主体权利行使
-/
def check_bf2ee9bb75b2_12 : Rule := ⟨.right, none, some "农村集体经济组织", "依法决定集体资产的经营方式"⟩
theorem rule_bf2ee9bb75b2_12 (x : Request) :
    basis check_bf2ee9bb75b2_12 x = .entitled ↔ established check_bf2ee9bb75b2_12 x :=
  basis_iff check_bf2ee9bb75b2_12 x
example : tests check_bf2ee9bb75b2_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十九条（节选）　当事人对行政处罚不服的，可以依法向作出处罚决定机关的本级人民政府或者上一级主管部门申请复议或向人民法院起诉；
条件许可行为
-/
def check_bf2ee9bb75b2_29 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法向作出处罚决定机关的本级人民政府或者上一级主管部门申请复议或向人民法院起诉"⟩
theorem rule_bf2ee9bb75b2_29 (x : Request) :
    basis check_bf2ee9bb75b2_29 x = .allowed ↔ established check_bf2ee9bb75b2_29 x :=
  basis_iff check_bf2ee9bb75b2_29 x
example : tests check_bf2ee9bb75b2_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四十三条（节选）　逾期不改正的，可以处1千元以上5千元以下罚款。
条件许可行为
-/
def check_9375f55d4569_43 : Rule := ⟨.may, some "逾期不改正的", none, "处1千元以上5千元以下罚款"⟩
theorem rule_9375f55d4569_43 (x : Request) :
    basis check_9375f55d4569_43 x = .allowed ↔ established check_9375f55d4569_43 x :=
  basis_iff check_9375f55d4569_43 x
example : tests check_9375f55d4569_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第七条（节选）　下级人民政府劳动和社会保障行政部门可以将重大监察事项提请上一级人民政府劳动和社会保障行政部门实施劳动和社会保障监察。
主体许可行为
-/
def check_09dc49391441_7 : Rule := ⟨.may, none, some "下级人民政府劳动和社会保障行政部门", "将重大监察事项提请上一级人民政府劳动和社会保障行政部门实施劳动和社会保障监察"⟩
theorem rule_09dc49391441_7 (x : Request) :
    basis check_09dc49391441_7 x = .allowed ↔ established check_09dc49391441_7 x :=
  basis_iff check_09dc49391441_7 x
example : tests check_09dc49391441_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十七条（节选）　华侨出国定居前提出申请的，可以将其职工基本医疗保险个人账户余额一次性支付给本人。
条件许可行为
-/
def check_e4b29cf23f13_17 : Rule := ⟨.may, some "华侨出国定居前提出申请的", none, "将其职工基本医疗保险个人账户余额一次性支付给本人"⟩
theorem rule_e4b29cf23f13_17 (x : Request) :
    basis check_e4b29cf23f13_17 x = .allowed ↔ established check_e4b29cf23f13_17 x :=
  basis_iff check_e4b29cf23f13_17 x
example : tests check_e4b29cf23f13_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十二条（节选）　选民在选举期间外出不能回到所在选区登记的，可以委托其近亲属或者所在单位代为办理登记。
条件许可行为
-/
def check_1baae04b3e56_22 : Rule := ⟨.may, some "选民在选举期间外出不能回到所在选区登记的", none, "委托其近亲属或者所在单位代为办理登记"⟩
theorem rule_1baae04b3e56_22 (x : Request) :
    basis check_1baae04b3e56_22 x = .allowed ↔ established check_1baae04b3e56_22 x :=
  basis_iff check_1baae04b3e56_22 x
example : tests check_1baae04b3e56_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十八条（节选）　选民如果是文盲或者因病残原因不能填写选票的，可以委托其信任的人代写。
条件许可行为
-/
def check_1baae04b3e56_38 : Rule := ⟨.may, some "选民如果是文盲或者因病残原因不能填写选票的", none, "委托其信任的人代写"⟩
theorem rule_1baae04b3e56_38 (x : Request) :
    basis check_1baae04b3e56_38 x = .allowed ↔ established check_1baae04b3e56_38 x :=
  basis_iff check_1baae04b3e56_38 x
example : tests check_1baae04b3e56_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十一条（节选）　乡级人民代表大会代表可以向本级人民代表大会书面提出辞职。
主体许可行为
-/
def check_1baae04b3e56_51 : Rule := ⟨.may, none, some "乡级人民代表大会代表", "向本级人民代表大会书面提出辞职"⟩
theorem rule_1baae04b3e56_51 (x : Request) :
    basis check_1baae04b3e56_51 x = .allowed ↔ established check_1baae04b3e56_51 x :=
  basis_iff check_1baae04b3e56_51 x
example : tests check_1baae04b3e56_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第七条（节选）　任何单位和个人有权对正在发生的家庭暴力予以劝阻、制止、举报。
主体权利行使
-/
def check_6a402c77fa88_7 : Rule := ⟨.right, none, some "任何单位和个人", "对正在发生的家庭暴力予以劝阻、制止、举报"⟩
theorem rule_6a402c77fa88_7 (x : Request) :
    basis check_6a402c77fa88_7 x = .entitled ↔ established check_6a402c77fa88_7 x :=
  basis_iff check_6a402c77fa88_7 x
example : tests check_6a402c77fa88_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十二条（节选）　受害人因遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_6a402c77fa88_32 : Rule := ⟨.may, some "受害人因遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_6a402c77fa88_32 (x : Request) :
    basis check_6a402c77fa88_32 x = .allowed ↔ established check_6a402c77fa88_32 x :=
  basis_iff check_6a402c77fa88_32 x
example : tests check_6a402c77fa88_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十九条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_062169a98956_19 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_062169a98956_19 (x : Request) :
    basis check_062169a98956_19 x = .allowed ↔ established check_062169a98956_19 x :=
  basis_iff check_062169a98956_19 x
example : tests check_062169a98956_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十六条（节选）　省市场监督管理部门对格式条款进行监督时，可以提请有关行政主管部门或者行业组织进行监督、指导和处理。
条件许可行为
-/
def check_9334f90994ee_16 : Rule := ⟨.may, some "省市场监督管理部门对格式条款进行监督时", none, "提请有关行政主管部门或者行业组织进行监督、指导和处理"⟩
theorem rule_9334f90994ee_16 (x : Request) :
    basis check_9334f90994ee_16 x = .allowed ↔ established check_9334f90994ee_16 x :=
  basis_iff check_9334f90994ee_16 x
example : tests check_9334f90994ee_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十八条（节选）　经教育不改的，可以给予行政处分或行政处罚。
条件许可行为
-/
def check_767fbe7d3fb1_18 : Rule := ⟨.may, some "经教育不改的", none, "给予行政处分或行政处罚"⟩
theorem rule_767fbe7d3fb1_18 (x : Request) :
    basis check_767fbe7d3fb1_18 x = .allowed ↔ established check_767fbe7d3fb1_18 x :=
  basis_iff check_767fbe7d3fb1_18 x
example : tests check_767fbe7d3fb1_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十八条（节选）　县以上土地行政主管部门可以建立国有土地使用权交易市场。
主体许可行为
-/
def check_4631bcea6ac5_38 : Rule := ⟨.may, none, some "县以上土地行政主管部门", "建立国有土地使用权交易市场"⟩
theorem rule_4631bcea6ac5_38 (x : Request) :
    basis check_4631bcea6ac5_38 x = .allowed ↔ established check_4631bcea6ac5_38 x :=
  basis_iff check_4631bcea6ac5_38 x
example : tests check_4631bcea6ac5_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十三条（节选）　拒不查处的，上级土地行政主管部门有权责令其处理或者直接处理。
条件权利行使
-/
def check_4631bcea6ac5_43 : Rule := ⟨.right, some "拒不查处的", some "上级土地行政主管部门", "责令其处理或者直接处理"⟩
theorem rule_4631bcea6ac5_43 (x : Request) :
    basis check_4631bcea6ac5_43 x = .entitled ↔ established check_4631bcea6ac5_43 x :=
  basis_iff check_4631bcea6ac5_43 x
example : tests check_4631bcea6ac5_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五十一条（节选）　当事人对土地行政主管部门作出的行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_4631bcea6ac5_51 : Rule := ⟨.may, some "当事人对土地行政主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_4631bcea6ac5_51 (x : Request) :
    basis check_4631bcea6ac5_51 x = .allowed ↔ established check_4631bcea6ac5_51 x :=
  basis_iff check_4631bcea6ac5_51 x
example : tests check_4631bcea6ac5_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第四十六条（节选）　任何组织和个人有权对地方金融领域违法违规行为进行投诉和举报。
主体权利行使
-/
def check_4f44de9d7fdf_46 : Rule := ⟨.right, none, some "任何组织和个人", "对地方金融领域违法违规行为进行投诉和举报"⟩
theorem rule_4f44de9d7fdf_46 (x : Request) :
    basis check_4f44de9d7fdf_46 x = .entitled ↔ established check_4f44de9d7fdf_46 x :=
  basis_iff check_4f44de9d7fdf_46 x
example : tests check_4f44de9d7fdf_46 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十六条（节选）　县级以上人民政府生态环境、交通运输主管部门可以在机动车船集中停放地、维修地对在用机动车船的污染物排放状况进行监督抽测。
主体许可行为
-/
def check_5be3f7717b57_46 : Rule := ⟨.may, none, some "县级以上人民政府生态环境、交通运输主管部门", "在机动车船集中停放地、维修地对在用机动车船的污染物排放状况进行监督抽测"⟩
theorem rule_5be3f7717b57_46 (x : Request) :
    basis check_5be3f7717b57_46 x = .allowed ↔ established check_5be3f7717b57_46 x :=
  basis_iff check_5be3f7717b57_46 x
example : tests check_5be3f7717b57_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十一条（节选）　监察机关、人民检察院可以介入事故调查。
主体许可行为
-/
def check_aada10e7d458_61 : Rule := ⟨.may, none, some "监察机关、人民检察院", "介入事故调查"⟩
theorem rule_aada10e7d458_61 (x : Request) :
    basis check_aada10e7d458_61 x = .allowed ↔ established check_aada10e7d458_61 x :=
  basis_iff check_aada10e7d458_61 x
example : tests check_aada10e7d458_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十二条（节选）　安全生产委员会可以对下级人民政府负责的生产安全事故调查处理实行督办。
主体许可行为
-/
def check_aada10e7d458_62 : Rule := ⟨.may, none, some "安全生产委员会", "对下级人民政府负责的生产安全事故调查处理实行督办"⟩
theorem rule_aada10e7d458_62 (x : Request) :
    basis check_aada10e7d458_62 x = .allowed ↔ established check_aada10e7d458_62 x :=
  basis_iff check_aada10e7d458_62 x
example : tests check_aada10e7d458_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十五条（节选）　逾期未改正的，可以处5千元以上1万元以下罚款。
条件许可行为
-/
def check_aada10e7d458_65 : Rule := ⟨.may, some "逾期未改正的", none, "处5千元以上1万元以下罚款"⟩
theorem rule_aada10e7d458_65 (x : Request) :
    basis check_aada10e7d458_65 x = .allowed ↔ established check_aada10e7d458_65 x :=
  basis_iff check_aada10e7d458_65 x
example : tests check_aada10e7d458_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十四条（节选）　县级以上人民政府相关部门可以依法组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_eb60720ae008_54 : Rule := ⟨.may, none, some "县级以上人民政府相关部门", "依法组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_eb60720ae008_54 (x : Request) :
    basis check_eb60720ae008_54 x = .allowed ↔ established check_eb60720ae008_54 x :=
  basis_iff check_eb60720ae008_54 x
example : tests check_eb60720ae008_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第二十三条（节选）　中小企业可以通过租赁、先租后让、租让结合等方式取得工业用地使用权。
主体许可行为
-/
def check_d76a19df33c5_23 : Rule := ⟨.may, none, some "中小企业", "通过租赁、先租后让、租让结合等方式取得工业用地使用权"⟩
theorem rule_d76a19df33c5_23 (x : Request) :
    basis check_d76a19df33c5_23 x = .allowed ↔ established check_d76a19df33c5_23 x :=
  basis_iff check_d76a19df33c5_23 x
example : tests check_d76a19df33c5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十五条（节选）　用户、消费者有权就产品质量问题向产品的生产者、销售者查询；
主体权利行使
-/
def check_eb8144c73feb_25 : Rule := ⟨.right, none, some "用户、消费者", "就产品质量问题向产品的生产者、销售者查询"⟩
theorem rule_eb8144c73feb_25 (x : Request) :
    basis check_eb8144c73feb_25 x = .entitled ↔ established check_eb8144c73feb_25 x :=
  basis_iff check_eb8144c73feb_25 x
example : tests check_eb8144c73feb_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十八条（节选）　财政部门有权对会计师事务所出具的审计报告进行质量抽查。
主体权利行使
-/
def check_b2205d435db5_18 : Rule := ⟨.right, none, some "财政部门", "对会计师事务所出具的审计报告进行质量抽查"⟩
theorem rule_b2205d435db5_18 (x : Request) :
    basis check_b2205d435db5_18 x = .entitled ↔ established check_b2205d435db5_18 x :=
  basis_iff check_b2205d435db5_18 x
example : tests check_b2205d435db5_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十条（节选）　担任领导职务的科技人员同时也是对完成、转化职务科技成果作出重要贡献的人员的，可以按照国家有关规定获得转化收益。
条件许可行为
-/
def check_3c92c55ac398_20 : Rule := ⟨.may, some "担任领导职务的科技人员同时也是对完成、转化职务科技成果作出重要贡献的人员的", none, "按照国家有关规定获得转化收益"⟩
theorem rule_3c92c55ac398_20 (x : Request) :
    basis check_3c92c55ac398_20 x = .allowed ↔ established check_3c92c55ac398_20 x :=
  basis_iff check_3c92c55ac398_20 x
example : tests check_3c92c55ac398_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十六条（节选）　不符合要求的，可以经修改后重新提出或者改作代表建议、批评和意见提出。
条件许可行为
-/
def check_8ce4bcdbcd26_16 : Rule := ⟨.may, some "不符合要求的", none, "经修改后重新提出或者改作代表建议、批评和意见提出"⟩
theorem rule_8ce4bcdbcd26_16 (x : Request) :
    basis check_8ce4bcdbcd26_16 x = .allowed ↔ established check_8ce4bcdbcd26_16 x :=
  basis_iff check_8ce4bcdbcd26_16 x
example : tests check_8ce4bcdbcd26_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十八条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_8ce4bcdbcd26_18 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_8ce4bcdbcd26_18 (x : Request) :
    basis check_8ce4bcdbcd26_18 x = .allowed ↔ established check_8ce4bcdbcd26_18 x :=
  basis_iff check_8ce4bcdbcd26_18 x
example : tests check_8ce4bcdbcd26_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十九条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_8ce4bcdbcd26_19 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_8ce4bcdbcd26_19 (x : Request) :
    basis check_8ce4bcdbcd26_19 x = .allowed ↔ established check_8ce4bcdbcd26_19 x :=
  basis_iff check_8ce4bcdbcd26_19 x
example : tests check_8ce4bcdbcd26_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_8ce4bcdbcd26_20 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_8ce4bcdbcd26_20 (x : Request) :
    basis check_8ce4bcdbcd26_20 x = .allowed ↔ established check_8ce4bcdbcd26_20 x :=
  basis_iff check_8ce4bcdbcd26_20 x
example : tests check_8ce4bcdbcd26_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十四条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_8ce4bcdbcd26_24 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_8ce4bcdbcd26_24 (x : Request) :
    basis check_8ce4bcdbcd26_24 x = .entitled ↔ established check_8ce4bcdbcd26_24 x :=
  basis_iff check_8ce4bcdbcd26_24 x
example : tests check_8ce4bcdbcd26_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十六条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位以及人民群众的意见和要求。
主体许可行为
-/
def check_8ce4bcdbcd26_26 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位以及人民群众的意见和要求"⟩
theorem rule_8ce4bcdbcd26_26 (x : Request) :
    basis check_8ce4bcdbcd26_26 x = .allowed ↔ established check_8ce4bcdbcd26_26 x :=
  basis_iff check_8ce4bcdbcd26_26 x
example : tests check_8ce4bcdbcd26_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_8ce4bcdbcd26_30 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_8ce4bcdbcd26_30 (x : Request) :
    basis check_8ce4bcdbcd26_30 x = .allowed ↔ established check_8ce4bcdbcd26_30 x :=
  basis_iff check_8ce4bcdbcd26_30 x
example : tests check_8ce4bcdbcd26_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十三条（节选）　代表有权依照法律规定的程序提议临时召集本级人民代表大会会议。
主体权利行使
-/
def check_8ce4bcdbcd26_33 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序提议临时召集本级人民代表大会会议"⟩
theorem rule_8ce4bcdbcd26_33 (x : Request) :
    basis check_8ce4bcdbcd26_33 x = .entitled ↔ established check_8ce4bcdbcd26_33 x :=
  basis_iff check_8ce4bcdbcd26_33 x
example : tests check_8ce4bcdbcd26_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十五条（节选）　县级的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_8ce4bcdbcd26_35 : Rule := ⟨.may, none, some "县级的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_8ce4bcdbcd26_35 (x : Request) :
    basis check_8ce4bcdbcd26_35 x = .allowed ↔ established check_8ce4bcdbcd26_35 x :=
  basis_iff check_8ce4bcdbcd26_35 x
example : tests check_8ce4bcdbcd26_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十七条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_8ce4bcdbcd26_37 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_8ce4bcdbcd26_37 (x : Request) :
    basis check_8ce4bcdbcd26_37 x = .entitled ↔ established check_8ce4bcdbcd26_37 x :=
  basis_iff check_8ce4bcdbcd26_37 x
example : tests check_8ce4bcdbcd26_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第六十二条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_8ce4bcdbcd26_62 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_8ce4bcdbcd26_62 (x : Request) :
    basis check_8ce4bcdbcd26_62 x = .entitled ↔ established check_8ce4bcdbcd26_62 x :=
  basis_iff check_8ce4bcdbcd26_62 x
example : tests check_8ce4bcdbcd26_62 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第七条（节选）　常务委员会听取和审议专项工作报告前开展视察或者专题调查研究时，可以邀请当地人民代表大会代表以及相关专家参加。
条件许可行为
-/
def check_7398f4c8ec8c_7 : Rule := ⟨.may, some "常务委员会听取和审议专项工作报告前开展视察或者专题调查研究时", none, "邀请当地人民代表大会代表以及相关专家参加"⟩
theorem rule_7398f4c8ec8c_7 (x : Request) :
    basis check_7398f4c8ec8c_7 x = .allowed ↔ established check_7398f4c8ec8c_7 x :=
  basis_iff check_7398f4c8ec8c_7 x
example : tests check_7398f4c8ec8c_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十条（节选）　院长、检察长因故不能作报告的，可以委托副院长、副检察长向常务委员会会议作报告。
条件许可行为
-/
def check_7398f4c8ec8c_10 : Rule := ⟨.may, some "院长、检察长因故不能作报告的", none, "委托副院长、副检察长向常务委员会会议作报告"⟩
theorem rule_7398f4c8ec8c_10 (x : Request) :
    basis check_7398f4c8ec8c_10 x = .allowed ↔ established check_7398f4c8ec8c_10 x :=
  basis_iff check_7398f4c8ec8c_10 x
example : tests check_7398f4c8ec8c_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十七条（节选）　常务委员会可以要求同级人民政府对重大问题提出专项审计报告。
主体许可行为
-/
def check_7398f4c8ec8c_17 : Rule := ⟨.may, none, some "常务委员会", "要求同级人民政府对重大问题提出专项审计报告"⟩
theorem rule_7398f4c8ec8c_17 (x : Request) :
    basis check_7398f4c8ec8c_17 x = .allowed ↔ established check_7398f4c8ec8c_17 x :=
  basis_iff check_7398f4c8ec8c_17 x
example : tests check_7398f4c8ec8c_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十六条（节选）　常务委员会发现本级人民政府所属工作部门制定的文件有不适当情形的，可以交由本级人民政府研究处理；
条件许可行为
-/
def check_7398f4c8ec8c_36 : Rule := ⟨.may, some "常务委员会发现本级人民政府所属工作部门制定的文件有不适当情形的", none, "交由本级人民政府研究处理"⟩
theorem rule_7398f4c8ec8c_36 (x : Request) :
    basis check_7398f4c8ec8c_36 x = .allowed ↔ established check_7398f4c8ec8c_36 x :=
  basis_iff check_7398f4c8ec8c_36 x
example : tests check_7398f4c8ec8c_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五十条（节选）　常务委员会可以听取对人民群众来信来访处理情况的专项工作报告。
主体许可行为
-/
def check_7398f4c8ec8c_50 : Rule := ⟨.may, none, some "常务委员会", "听取对人民群众来信来访处理情况的专项工作报告"⟩
theorem rule_7398f4c8ec8c_50 (x : Request) :
    basis check_7398f4c8ec8c_50 x = .allowed ↔ established check_7398f4c8ec8c_50 x :=
  basis_iff check_7398f4c8ec8c_50 x
example : tests check_7398f4c8ec8c_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五十三条（节选）　常务委员会举行会议时，可以邀请公民旁听。
条件许可行为
-/
def check_7398f4c8ec8c_53 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请公民旁听"⟩
theorem rule_7398f4c8ec8c_53 (x : Request) :
    basis check_7398f4c8ec8c_53 x = .allowed ↔ established check_7398f4c8ec8c_53 x :=
  basis_iff check_7398f4c8ec8c_53 x
example : tests check_7398f4c8ec8c_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_fda55aeaff0f_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_fda55aeaff0f_42 (x : Request) :
    basis check_fda55aeaff0f_42 x = .allowed ↔ established check_fda55aeaff0f_42 x :=
  basis_iff check_fda55aeaff0f_42 x
example : tests check_fda55aeaff0f_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十一条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_404c86af48be_11 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_404c86af48be_11 (x : Request) :
    basis check_404c86af48be_11 x = .entitled ↔ established check_404c86af48be_11 x :=
  basis_iff check_404c86af48be_11 x
example : tests check_404c86af48be_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三十二条（节选）　适龄女性未成年人随其父母或者其他监护人在非户籍所在地居住的，可以在其父母或者其他监护人工作或者居住地接受义务教育。
条件许可行为
-/
def check_404c86af48be_32 : Rule := ⟨.may, some "适龄女性未成年人随其父母或者其他监护人在非户籍所在地居住的", none, "在其父母或者其他监护人工作或者居住地接受义务教育"⟩
theorem rule_404c86af48be_32 (x : Request) :
    basis check_404c86af48be_32 x = .allowed ↔ established check_404c86af48be_32 x :=
  basis_iff check_404c86af48be_32 x
example : tests check_404c86af48be_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十五条（节选）　妇女因受到强制、威吓等原因无法申请的，其近亲属、公安机关、妇女联合会、村（居）民委员会、救助管理机构可以代为申请。
条件许可行为
-/
def check_404c86af48be_55 : Rule := ⟨.may, some "妇女因受到强制、威吓等原因无法申请的", some "其近亲属、公安机关、妇女联合会、村（居）民委员会、救助管理机构", "代为申请"⟩
theorem rule_404c86af48be_55 (x : Request) :
    basis check_404c86af48be_55 x = .allowed ↔ established check_404c86af48be_55 x :=
  basis_iff check_404c86af48be_55 x
example : tests check_404c86af48be_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十八条（节选）　符合法定情形的，检察机关可以依法提起公益诉讼。
条件许可行为
-/
def check_404c86af48be_58 : Rule := ⟨.may, some "符合法定情形的", some "检察机关", "依法提起公益诉讼"⟩
theorem rule_404c86af48be_58 (x : Request) :
    basis check_404c86af48be_58 x = .allowed ↔ established check_404c86af48be_58 x :=
  basis_iff check_404c86af48be_58 x
example : tests check_404c86af48be_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十九条（节选）　国家机关、人民团体和国有及其控股企业事业单位的归侨、侨眷职工经批准出境探亲的，可以按照有关规定享受探亲假和报销国内旅费；
条件许可行为
-/
def check_51376753f2ce_29 : Rule := ⟨.may, some "国家机关、人民团体和国有及其控股企业事业单位的归侨、侨眷职工经批准出境探亲的", none, "按照有关规定享受探亲假和报销国内旅费"⟩
theorem rule_51376753f2ce_29 (x : Request) :
    basis check_51376753f2ce_29 x = .allowed ↔ established check_51376753f2ce_29 x :=
  basis_iff check_51376753f2ce_29 x
example : tests check_51376753f2ce_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十二条（节选）　归侨、侨眷全家获准出境定居的，可以要求保留原承租居住的公房1年。
条件许可行为
-/
def check_51376753f2ce_32 : Rule := ⟨.may, some "归侨、侨眷全家获准出境定居的", none, "要求保留原承租居住的公房1年"⟩
theorem rule_51376753f2ce_32 (x : Request) :
    basis check_51376753f2ce_32 x = .allowed ↔ established check_51376753f2ce_32 x :=
  basis_iff check_51376753f2ce_32 x
example : tests check_51376753f2ce_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十九条（节选）　文物收藏单位可以根据其收藏的性质和任务征集藏品。
主体许可行为
-/
def check_803b2cd5f430_19 : Rule := ⟨.may, none, some "文物收藏单位", "根据其收藏的性质和任务征集藏品"⟩
theorem rule_803b2cd5f430_19 (x : Request) :
    basis check_803b2cd5f430_19 x = .allowed ↔ established check_803b2cd5f430_19 x :=
  basis_iff check_803b2cd5f430_19 x
example : tests check_803b2cd5f430_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十八条（节选）　无力管教或者管教无效的，可以按照有关规定送专门学校继续接受教育。
条件许可行为
-/
def check_e363feb4d1f9_18 : Rule := ⟨.may, some "无力管教或者管教无效的", none, "按照有关规定送专门学校继续接受教育"⟩
theorem rule_e363feb4d1f9_18 (x : Request) :
    basis check_e363feb4d1f9_18 x = .allowed ↔ established check_e363feb4d1f9_18 x :=
  basis_iff check_e363feb4d1f9_18 x
example : tests check_e363feb4d1f9_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_55aa4e3a1c75_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_55aa4e3a1c75_34 (x : Request) :
    basis check_55aa4e3a1c75_34 x = .allowed ↔ established check_55aa4e3a1c75_34 x :=
  basis_iff check_55aa4e3a1c75_34 x
example : tests check_55aa4e3a1c75_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第九条（节选）　烟叶种植者对烟叶等级质量有异议的，可以向复核组申请复核。
条件许可行为
-/
def check_2ebef7767791_9 : Rule := ⟨.may, some "烟叶种植者对烟叶等级质量有异议的", none, "向复核组申请复核"⟩
theorem rule_2ebef7767791_9 (x : Request) :
    basis check_2ebef7767791_9 x = .allowed ↔ established check_2ebef7767791_9 x :=
  basis_iff check_2ebef7767791_9 x
example : tests check_2ebef7767791_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_1b9e4bea41df_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院提起行政诉讼"⟩
theorem rule_1b9e4bea41df_34 (x : Request) :
    basis check_1b9e4bea41df_34 x = .allowed ↔ established check_1b9e4bea41df_34 x :=
  basis_iff check_1b9e4bea41df_34 x
example : tests check_1b9e4bea41df_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第三十二条（节选）　农村集体经济组织可以将农村集体经济、农村土地流转等收益的一定比例用于本村老年人的养老支出。
主体许可行为
-/
def check_ae7d3f2562ee_32 : Rule := ⟨.may, none, some "农村集体经济组织", "将农村集体经济、农村土地流转等收益的一定比例用于本村老年人的养老支出"⟩
theorem rule_ae7d3f2562ee_32 (x : Request) :
    basis check_ae7d3f2562ee_32 x = .allowed ↔ established check_ae7d3f2562ee_32 x :=
  basis_iff check_ae7d3f2562ee_32 x
example : tests check_ae7d3f2562ee_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第七条（节选）　企业事业组织可以依法举办或者联合举办职业教育机构；
主体许可行为
-/
def check_f1126cabf11c_7 : Rule := ⟨.may, none, some "企业事业组织", "依法举办或者联合举办职业教育机构"⟩
theorem rule_f1126cabf11c_7 (x : Request) :
    basis check_f1126cabf11c_7 x = .allowed ↔ established check_f1126cabf11c_7 x :=
  basis_iff check_f1126cabf11c_7 x
example : tests check_f1126cabf11c_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第七条（节选）　节能行政主管部门可以委托其所属的节能监察机构具体实施节能监察工作。
主体许可行为
-/
def check_60eb3371f326_7 : Rule := ⟨.may, none, some "节能行政主管部门", "委托其所属的节能监察机构具体实施节能监察工作"⟩
theorem rule_60eb3371f326_7 (x : Request) :
    basis check_60eb3371f326_7 x = .allowed ↔ established check_60eb3371f326_7 x :=
  basis_iff check_60eb3371f326_7 x
example : tests check_60eb3371f326_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十五条（节选）　省会城市和设区的市人民政府报经省人民政府批准后，可以对城区电动自行车采取适当的控制措施。
条件许可行为
-/
def check_c95c89e21102_15 : Rule := ⟨.may, some "省会城市和设区的市人民政府报经省人民政府批准后", none, "对城区电动自行车采取适当的控制措施"⟩
theorem rule_c95c89e21102_15 (x : Request) :
    basis check_c95c89e21102_15 x = .allowed ↔ established check_c95c89e21102_15 x :=
  basis_iff check_c95c89e21102_15 x
example : tests check_c95c89e21102_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十八条（节选）　省会城市和设区的市人民政府可以对城区行驶的摩托车实行总量控制。
主体许可行为
-/
def check_c95c89e21102_28 : Rule := ⟨.may, none, some "省会城市和设区的市人民政府", "对城区行驶的摩托车实行总量控制"⟩
theorem rule_c95c89e21102_28 (x : Request) :
    basis check_c95c89e21102_28 x = .allowed ↔ established check_c95c89e21102_28 x :=
  basis_iff check_c95c89e21102_28 x
example : tests check_c95c89e21102_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十九条（节选）　野生动物行政主管部门有权对猎捕者的行猎情况进行检查。
主体权利行使
-/
def check_5354f9d80627_19 : Rule := ⟨.right, none, some "野生动物行政主管部门", "对猎捕者的行猎情况进行检查"⟩
theorem rule_5354f9d80627_19 (x : Request) :
    basis check_5354f9d80627_19 x = .entitled ↔ established check_5354f9d80627_19 x :=
  basis_iff check_5354f9d80627_19 x
example : tests check_5354f9d80627_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第三十二条（节选）　期满不申请复议或者不起诉又不履行的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_5354f9d80627_32 : Rule := ⟨.may, some "期满不申请复议或者不起诉又不履行的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_5354f9d80627_32 (x : Request) :
    basis check_5354f9d80627_32 x = .allowed ↔ established check_5354f9d80627_32 x :=
  basis_iff check_5354f9d80627_32 x
example : tests check_5354f9d80627_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十三条（节选）　未成年人的父母或者其他监护人履行家庭教育义务确有困难的，可以向未成年人所在学校、幼儿园或者居住地的村（居）民委员会申请家庭教育指导和帮助。
条件许可行为
-/
def check_ab603a8d45d2_33 : Rule := ⟨.may, some "未成年人的父母或者其他监护人履行家庭教育义务确有困难的", none, "向未成年人所在学校、幼儿园或者居住地的村（居）民委员会申请家庭教育指导和帮助"⟩
theorem rule_ab603a8d45d2_33 (x : Request) :
    basis check_ab603a8d45d2_33 x = .allowed ↔ established check_ab603a8d45d2_33 x :=
  basis_iff check_ab603a8d45d2_33 x
example : tests check_ab603a8d45d2_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十三条（节选）　失业人员在领取失业保险金期间创办个体、私营企业的，可以按规定一次性领取应享受期限的失业保险金。
条件许可行为
-/
def check_436973e351c5_23 : Rule := ⟨.may, some "失业人员在领取失业保险金期间创办个体、私营企业的", none, "按规定一次性领取应享受期限的失业保险金"⟩
theorem rule_436973e351c5_23 (x : Request) :
    basis check_436973e351c5_23 x = .allowed ↔ established check_436973e351c5_23 x :=
  basis_iff check_436973e351c5_23 x
example : tests check_436973e351c5_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十六条（节选）　就业困难人员可以向住所地乡镇、街道、社区公共就业服务机构申请就业援助。
主体许可行为
-/
def check_436973e351c5_26 : Rule := ⟨.may, none, some "就业困难人员", "向住所地乡镇、街道、社区公共就业服务机构申请就业援助"⟩
theorem rule_436973e351c5_26 (x : Request) :
    basis check_436973e351c5_26 x = .allowed ↔ established check_436973e351c5_26 x :=
  basis_iff check_436973e351c5_26 x
example : tests check_436973e351c5_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第二十七条（节选）　公益性岗位安置就业困难人员的，可以按规定在一定期限内享受社会保险补贴和岗位补贴；
条件许可行为
-/
def check_436973e351c5_27 : Rule := ⟨.may, some "公益性岗位安置就业困难人员的", none, "按规定在一定期限内享受社会保险补贴和岗位补贴"⟩
theorem rule_436973e351c5_27 (x : Request) :
    basis check_436973e351c5_27 x = .allowed ↔ established check_436973e351c5_27 x :=
  basis_iff check_436973e351c5_27 x
example : tests check_436973e351c5_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十七条（节选）　新就业形态劳动者可以向工会反映对企业劳动管理的意见建议。
主体许可行为
-/
def check_72726385ed4a_17 : Rule := ⟨.may, none, some "新就业形态劳动者", "向工会反映对企业劳动管理的意见建议"⟩
theorem rule_72726385ed4a_17 (x : Request) :
    basis check_72726385ed4a_17 x = .allowed ↔ established check_72726385ed4a_17 x :=
  basis_iff check_72726385ed4a_17 x
example : tests check_72726385ed4a_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十二条（节选）　招标人具有编制招标文件和组织评标能力的，可以自行办理招标事宜。
条件许可行为
-/
def check_6f4ef5f0be3e_22 : Rule := ⟨.may, some "招标人具有编制招标文件和组织评标能力的", none, "自行办理招标事宜"⟩
theorem rule_6f4ef5f0be3e_22 (x : Request) :
    basis check_6f4ef5f0be3e_22 x = .allowed ↔ established check_6f4ef5f0be3e_22 x :=
  basis_iff check_6f4ef5f0be3e_22 x
example : tests check_6f4ef5f0be3e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第八条（节选）　开发区所在地人民政府及其有关部门可以依法委托开发区管理机构行使相应的行政执法权。
主体许可行为
-/
def check_6bc1d3a5fdd7_8 : Rule := ⟨.may, none, some "开发区所在地人民政府及其有关部门", "依法委托开发区管理机构行使相应的行政执法权"⟩
theorem rule_6bc1d3a5fdd7_8 (x : Request) :
    basis check_6bc1d3a5fdd7_8 x = .allowed ↔ established check_6bc1d3a5fdd7_8 x :=
  basis_iff check_6bc1d3a5fdd7_8 x
example : tests check_6bc1d3a5fdd7_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十五条（节选）　县级以上人民政府可以将志愿服务工作纳入创建文明城区、文明街道（乡镇）、文明社区（村）、文明单位的考核内容。
主体许可行为
-/
def check_2ea001829bc1_35 : Rule := ⟨.may, none, some "县级以上人民政府", "将志愿服务工作纳入创建文明城区、文明街道（乡镇）、文明社区（村）、文明单位的考核内容"⟩
theorem rule_2ea001829bc1_35 (x : Request) :
    basis check_2ea001829bc1_35 x = .allowed ↔ established check_2ea001829bc1_35 x :=
  basis_iff check_2ea001829bc1_35 x
example : tests check_2ea001829bc1_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十七条（节选）　志愿者参加志愿服务的工时，可以换取一定的社区服务。
条件许可行为
-/
def check_2ea001829bc1_37 : Rule := ⟨.may, some "志愿者参加志愿服务的工时", none, "换取一定的社区服务"⟩
theorem rule_2ea001829bc1_37 (x : Request) :
    basis check_2ea001829bc1_37 x = .allowed ↔ established check_2ea001829bc1_37 x :=
  basis_iff check_2ea001829bc1_37 x
example : tests check_2ea001829bc1_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十条（节选）　受益人未按照协议使用慈善财产或者有其他严重违反约定情形的，慈善组织有权要求其改正；
条件权利行使
-/
def check_43035e93b678_10 : Rule := ⟨.right, some "受益人未按照协议使用慈善财产或者有其他严重违反约定情形的", some "慈善组织", "要求其改正"⟩
theorem rule_43035e93b678_10 (x : Request) :
    basis check_43035e93b678_10 x = .entitled ↔ established check_43035e93b678_10 x :=
  basis_iff check_43035e93b678_10 x
example : tests check_43035e93b678_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十条（节选）　公允价值难以计量的，可以采用第三方专业机构评估等方式确定。
条件许可行为
-/
def check_43035e93b678_20 : Rule := ⟨.may, some "公允价值难以计量的", none, "采用第三方专业机构评估等方式确定"⟩
theorem rule_43035e93b678_20 (x : Request) :
    basis check_43035e93b678_20 x = .allowed ↔ established check_43035e93b678_20 x :=
  basis_iff check_43035e93b678_20 x
example : tests check_43035e93b678_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十五条（节选）　任何单位或者个人有权投诉、举报无线电违法行为。
主体权利行使
-/
def check_f4f7a9a06d81_35 : Rule := ⟨.right, none, some "任何单位或者个人", "投诉、举报无线电违法行为"⟩
theorem rule_f4f7a9a06d81_35 (x : Request) :
    basis check_f4f7a9a06d81_35 x = .entitled ↔ established check_f4f7a9a06d81_35 x :=
  basis_iff check_f4f7a9a06d81_35 x
example : tests check_f4f7a9a06d81_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十六条（节选）　参加投票的村民因故不能填写选票的，可以委托候选人以外的其他人代写。
条件许可行为
-/
def check_1fce0984abe0_26 : Rule := ⟨.may, some "参加投票的村民因故不能填写选票的", none, "委托候选人以外的其他人代写"⟩
theorem rule_1fce0984abe0_26 (x : Request) :
    basis check_1fce0984abe0_26 x = .allowed ↔ established check_1fce0984abe0_26 x :=
  basis_iff check_1fce0984abe0_26 x
example : tests check_1fce0984abe0_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第三十条（节选）　期满不申请复议或者不起诉又不履行的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_f689939c800a_30 : Rule := ⟨.may, some "期满不申请复议或者不起诉又不履行的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_f689939c800a_30 (x : Request) :
    basis check_f689939c800a_30 x = .allowed ↔ established check_f689939c800a_30 x :=
  basis_iff check_f689939c800a_30 x
example : tests check_f689939c800a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十八条（节选）　期满不申请复议或者不起诉又不履行的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_c5379a1fe1a7_28 : Rule := ⟨.may, some "期满不申请复议或者不起诉又不履行的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_c5379a1fe1a7_28 (x : Request) :
    basis check_c5379a1fe1a7_28 x = .allowed ↔ established check_c5379a1fe1a7_28 x :=
  basis_iff check_c5379a1fe1a7_28 x
example : tests check_c5379a1fe1a7_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十一条（节选）　流转期间依法征收、征用和占用林地的，林权权利人有权依法获得补偿。
条件权利行使
-/
def check_e2a8a2e390c8_21 : Rule := ⟨.right, some "流转期间依法征收、征用和占用林地的", some "林权权利人", "依法获得补偿"⟩
theorem rule_e2a8a2e390c8_21 (x : Request) :
    basis check_e2a8a2e390c8_21 x = .entitled ↔ established check_e2a8a2e390c8_21 x :=
  basis_iff check_e2a8a2e390c8_21 x
example : tests check_e2a8a2e390c8_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十五条（节选）　发现人民政府及其负有水污染防治监督管理职责的部门不依法履行职责的，可以向其上级机关或者监察机关举报。
条件许可行为
-/
def check_11584eabb1f8_65 : Rule := ⟨.may, some "发现人民政府及其负有水污染防治监督管理职责的部门不依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_11584eabb1f8_65 (x : Request) :
    basis check_11584eabb1f8_65 x = .allowed ↔ established check_11584eabb1f8_65 x :=
  basis_iff check_11584eabb1f8_65 x
example : tests check_11584eabb1f8_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十二条（节选）　流动人口随迁子女符合规定条件的，可以在居住地参加高级中等学校和普通高等学校招生考试。
条件许可行为
-/
def check_176346ce7c47_12 : Rule := ⟨.may, some "流动人口随迁子女符合规定条件的", none, "在居住地参加高级中等学校和普通高等学校招生考试"⟩
theorem rule_176346ce7c47_12 (x : Request) :
    basis check_176346ce7c47_12 x = .allowed ↔ established check_176346ce7c47_12 x :=
  basis_iff check_176346ce7c47_12 x
example : tests check_176346ce7c47_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十五条（节选）　流动人口符合居住地规定条件的，可以申请法律咨询、法律援助、司法救助等法律服务。
条件许可行为
-/
def check_176346ce7c47_15 : Rule := ⟨.may, some "流动人口符合居住地规定条件的", none, "申请法律咨询、法律援助、司法救助等法律服务"⟩
theorem rule_176346ce7c47_15 (x : Request) :
    basis check_176346ce7c47_15 x = .allowed ↔ established check_176346ce7c47_15 x :=
  basis_iff check_176346ce7c47_15 x
example : tests check_176346ce7c47_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第五十三条（节选）　居住证持证人在居住地有合法稳定的职业和住所、连续居住并依法缴纳社会保险费满一定期限、符合计划生育政策并依法纳税的，可以申请居住地常住户口；
条件许可行为
-/
def check_176346ce7c47_53 : Rule := ⟨.may, some "居住证持证人在居住地有合法稳定的职业和住所、连续居住并依法缴纳社会保险费满一定期限、符合计划生育政策并依法纳税的", none, "申请居住地常住户口"⟩
theorem rule_176346ce7c47_53 (x : Request) :
    basis check_176346ce7c47_53 x = .allowed ↔ established check_176346ce7c47_53 x :=
  basis_iff check_176346ce7c47_53 x
example : tests check_176346ce7c47_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第六条（节选）　任何组织和个人有权对损害消费者合法权益的行为进行监督。
主体权利行使
-/
def check_95bd2cc527c3_6 : Rule := ⟨.right, none, some "任何组织和个人", "对损害消费者合法权益的行为进行监督"⟩
theorem rule_95bd2cc527c3_6 (x : Request) :
    basis check_95bd2cc527c3_6 x = .entitled ↔ established check_95bd2cc527c3_6 x :=
  basis_iff check_95bd2cc527c3_6 x
example : tests check_95bd2cc527c3_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第八条（节选）　消费者有权要求经营者提供的商品和服务符合保障人身财产安全的要求。
主体权利行使
-/
def check_95bd2cc527c3_8 : Rule := ⟨.right, none, some "消费者", "要求经营者提供的商品和服务符合保障人身财产安全的要求"⟩
theorem rule_95bd2cc527c3_8 (x : Request) :
    basis check_95bd2cc527c3_8 x = .entitled ↔ established check_95bd2cc527c3_8 x :=
  basis_iff check_95bd2cc527c3_8 x
example : tests check_95bd2cc527c3_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十五条（节选）　消费者和经营者发生权益争议的，可以通过协商和解、调解、投诉、仲裁、诉讼的途径解决。
条件许可行为
-/
def check_95bd2cc527c3_45 : Rule := ⟨.may, some "消费者和经营者发生权益争议的", none, "通过协商和解、调解、投诉、仲裁、诉讼的途径解决"⟩
theorem rule_95bd2cc527c3_45 (x : Request) :
    basis check_95bd2cc527c3_45 x = .allowed ↔ established check_95bd2cc527c3_45 x :=
  basis_iff check_95bd2cc527c3_45 x
example : tests check_95bd2cc527c3_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十五条（节选）　国家综合性消防救援队在执行扑救火灾任务时，可以对因占用消防车通道而影响消防车辆通行的障碍物实施强制让道或者拆除。
条件许可行为
-/
def check_0292a1a33743_45 : Rule := ⟨.may, some "国家综合性消防救援队在执行扑救火灾任务时", none, "对因占用消防车通道而影响消防车辆通行的障碍物实施强制让道或者拆除"⟩
theorem rule_0292a1a33743_45 (x : Request) :
    basis check_0292a1a33743_45 x = .allowed ↔ established check_0292a1a33743_45 x :=
  basis_iff check_0292a1a33743_45 x
example : tests check_0292a1a33743_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五十七条（节选）　任何单位和个人有权对住房和城乡建设主管部门、消防救援机构及其工作人员的违法、违纪行为进行检举、控告。
主体权利行使
-/
def check_0292a1a33743_57 : Rule := ⟨.right, none, some "任何单位和个人", "对住房和城乡建设主管部门、消防救援机构及其工作人员的违法、违纪行为进行检举、控告"⟩
theorem rule_0292a1a33743_57 (x : Request) :
    basis check_0292a1a33743_57 x = .entitled ↔ established check_0292a1a33743_57 x :=
  basis_iff check_0292a1a33743_57 x
example : tests check_0292a1a33743_57 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第六条（节选）　县级以上人民政府价格主管部门可以聘请相关专业机构或者专业人员为价格认定活动提供支持。
主体许可行为
-/
def check_b5ad06b48b6d_6 : Rule := ⟨.may, none, some "县级以上人民政府价格主管部门", "聘请相关专业机构或者专业人员为价格认定活动提供支持"⟩
theorem rule_b5ad06b48b6d_6 (x : Request) :
    basis check_b5ad06b48b6d_6 x = .allowed ↔ established check_b5ad06b48b6d_6 x :=
  basis_iff check_b5ad06b48b6d_6 x
example : tests check_b5ad06b48b6d_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十八条（节选）　业主可以依法委托物业使用人行使业主权利、履行业主义务。
主体许可行为
-/
def check_298c3d502484_18 : Rule := ⟨.may, none, some "业主", "依法委托物业使用人行使业主权利、履行业主义务"⟩
theorem rule_298c3d502484_18 (x : Request) :
    basis check_298c3d502484_18 x = .allowed ↔ established check_298c3d502484_18 x :=
  basis_iff check_298c3d502484_18 x
example : tests check_298c3d502484_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第四十八条（节选）　业主、物业使用人未按照合同约定交纳物业服务费用的，物业服务企业可以依法申请仲裁或者提起诉讼。
条件许可行为
-/
def check_298c3d502484_48 : Rule := ⟨.may, some "业主、物业使用人未按照合同约定交纳物业服务费用的", some "物业服务企业", "依法申请仲裁或者提起诉讼"⟩
theorem rule_298c3d502484_48 (x : Request) :
    basis check_298c3d502484_48 x = .allowed ↔ established check_298c3d502484_48 x :=
  basis_iff check_298c3d502484_48 x
example : tests check_298c3d502484_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十四条（节选）　本单元业主或者其他利害关系人对加装电梯有异议的，可以通过相关当事人协商、调解、诉讼等方式解决。
条件许可行为
-/
def check_12ea15f0c5c4_34 : Rule := ⟨.may, some "本单元业主或者其他利害关系人对加装电梯有异议的", none, "通过相关当事人协商、调解、诉讼等方式解决"⟩
theorem rule_12ea15f0c5c4_34 (x : Request) :
    basis check_12ea15f0c5c4_34 x = .allowed ↔ established check_12ea15f0c5c4_34 x :=
  basis_iff check_12ea15f0c5c4_34 x
example : tests check_12ea15f0c5c4_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十条（节选）　知识产权权利人可以依法采取自行实施、入股、转让、许可、质押等方式转化运用知识产权。
主体许可行为
-/
def check_770b46c47394_20 : Rule := ⟨.may, none, some "知识产权权利人", "依法采取自行实施、入股、转让、许可、质押等方式转化运用知识产权"⟩
theorem rule_770b46c47394_20 (x : Request) :
    basis check_770b46c47394_20 x = .allowed ↔ established check_770b46c47394_20 x :=
  basis_iff check_770b46c47394_20 x
example : tests check_770b46c47394_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十七条（节选）　知识产权纠纷达成调解协议的，当事人可以依法向人民法院申请确认其效力；
条件许可行为
-/
def check_770b46c47394_37 : Rule := ⟨.may, some "知识产权纠纷达成调解协议的", some "当事人", "依法向人民法院申请确认其效力"⟩
theorem rule_770b46c47394_37 (x : Request) :
    basis check_770b46c47394_37 x = .allowed ↔ established check_770b46c47394_37 x :=
  basis_iff check_770b46c47394_37 x
example : tests check_770b46c47394_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第四十五条（节选）　任何组织和个人有权向负有知识产权促进和保护职责的部门举报知识产权违法行为。
主体权利行使
-/
def check_770b46c47394_45 : Rule := ⟨.right, none, some "任何组织和个人", "向负有知识产权促进和保护职责的部门举报知识产权违法行为"⟩
theorem rule_770b46c47394_45 (x : Request) :
    basis check_770b46c47394_45 x = .entitled ↔ established check_770b46c47394_45 x :=
  basis_iff check_770b46c47394_45 x
example : tests check_770b46c47394_45 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十二条（节选）　省和天门市教育行政部门可以将石家河等遗址的历史文化知识纳入教育内容；
主体许可行为
-/
def check_a11a0060db5d_32 : Rule := ⟨.may, none, some "省和天门市教育行政部门", "将石家河等遗址的历史文化知识纳入教育内容"⟩
theorem rule_a11a0060db5d_32 (x : Request) :
    basis check_a11a0060db5d_32 x = .allowed ↔ established check_a11a0060db5d_32 x :=
  basis_iff check_a11a0060db5d_32 x
example : tests check_a11a0060db5d_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第七条（节选）　任何单位和个人有权对造成磷石膏污染环境的行为进行举报。
主体权利行使
-/
def check_218f6b4eadcd_7 : Rule := ⟨.right, none, some "任何单位和个人", "对造成磷石膏污染环境的行为进行举报"⟩
theorem rule_218f6b4eadcd_7 (x : Request) :
    basis check_218f6b4eadcd_7 x = .entitled ↔ established check_218f6b4eadcd_7 x :=
  basis_iff check_218f6b4eadcd_7 x
example : tests check_218f6b4eadcd_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十三条（节选）　经认证合格的，可以在包装上使用认证标识。
条件许可行为
-/
def check_359a14a5b043_33 : Rule := ⟨.may, some "经认证合格的", none, "在包装上使用认证标识"⟩
theorem rule_359a14a5b043_33 (x : Request) :
    basis check_359a14a5b043_33 x = .allowed ↔ established check_359a14a5b043_33 x :=
  basis_iff check_359a14a5b043_33 x
example : tests check_359a14a5b043_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三十四条（节选）　离岗创业的，可以按照规定保留原单位人事关系；
条件许可行为
-/
def check_b5e8166d7f08_34 : Rule := ⟨.may, some "离岗创业的", none, "按照规定保留原单位人事关系"⟩
theorem rule_b5e8166d7f08_34 (x : Request) :
    basis check_b5e8166d7f08_34 x = .allowed ↔ established check_b5e8166d7f08_34 x :=
  basis_iff check_b5e8166d7f08_34 x
example : tests check_b5e8166d7f08_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第三条（节选）　统计人员有权抵制和检举统计违法行为。
主体权利行使
-/
def check_a92d71086f35_3 : Rule := ⟨.right, none, some "统计人员", "抵制和检举统计违法行为"⟩
theorem rule_a92d71086f35_3 (x : Request) :
    basis check_a92d71086f35_3 x = .entitled ↔ established check_a92d71086f35_3 x :=
  basis_iff check_a92d71086f35_3 x
example : tests check_a92d71086f35_3 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第五条（节选）　省、市、州药品监督管理部门可以依法委托下级药品监督管理部门履行行政许可等有关药品监督管理职能。
主体许可行为
-/
def check_85d358200c7f_5 : Rule := ⟨.may, none, some "省、市、州药品监督管理部门", "依法委托下级药品监督管理部门履行行政许可等有关药品监督管理职能"⟩
theorem rule_85d358200c7f_5 (x : Request) :
    basis check_85d358200c7f_5 x = .allowed ↔ established check_85d358200c7f_5 x :=
  basis_iff check_85d358200c7f_5 x
example : tests check_85d358200c7f_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十一条（节选）　不能调剂的，可以采用购置、建设、租用等方式。
条件许可行为
-/
def check_c95021a4b8fc_11 : Rule := ⟨.may, some "不能调剂的", none, "采用购置、建设、租用等方式"⟩
theorem rule_c95021a4b8fc_11 (x : Request) :
    basis check_c95021a4b8fc_11 x = .allowed ↔ established check_c95021a4b8fc_11 x :=
  basis_iff check_c95021a4b8fc_11 x
example : tests check_c95021a4b8fc_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第六条（节选）　其合法权益因行政执法机关及其行政执法人员违法行使职权而受到损害的，有权依法要求赔偿。
条件权利行使
-/
def check_5c25e84629db_6 : Rule := ⟨.right, some "其合法权益因行政执法机关及其行政执法人员违法行使职权而受到损害的", none, "依法要求赔偿"⟩
theorem rule_5c25e84629db_6 (x : Request) :
    basis check_5c25e84629db_6 x = .entitled ↔ established check_5c25e84629db_6 x :=
  basis_iff check_5c25e84629db_6 x
example : tests check_5c25e84629db_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十六条（节选）　需要对其计量保证体系和提供数据的有效性进行评定的，可以向省市场监督管理部门申请计量确认。
条件许可行为
-/
def check_419863ec2cee_16 : Rule := ⟨.may, some "需要对其计量保证体系和提供数据的有效性进行评定的", none, "向省市场监督管理部门申请计量确认"⟩
theorem rule_419863ec2cee_16 (x : Request) :
    basis check_419863ec2cee_16 x = .allowed ↔ established check_419863ec2cee_16 x :=
  basis_iff check_419863ec2cee_16 x
example : tests check_419863ec2cee_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十一条（节选）　运管机构可以采取干支线路合并招标等方式开行偏远地区客运线路。
主体许可行为
-/
def check_6c94a8a8a5c2_11 : Rule := ⟨.may, none, some "运管机构", "采取干支线路合并招标等方式开行偏远地区客运线路"⟩
theorem rule_6c94a8a8a5c2_11 (x : Request) :
    basis check_6c94a8a8a5c2_11 x = .allowed ↔ established check_6c94a8a8a5c2_11 x :=
  basis_iff check_6c94a8a8a5c2_11 x
example : tests check_6c94a8a8a5c2_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十七条（节选）　运管机构工作人员可以对运行状态监控设备所采集的信息进行检查。
主体许可行为
-/
def check_6c94a8a8a5c2_17 : Rule := ⟨.may, none, some "运管机构工作人员", "对运行状态监控设备所采集的信息进行检查"⟩
theorem rule_6c94a8a8a5c2_17 (x : Request) :
    basis check_6c94a8a8a5c2_17 x = .allowed ↔ established check_6c94a8a8a5c2_17 x :=
  basis_iff check_6c94a8a8a5c2_17 x
example : tests check_6c94a8a8a5c2_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十六条（节选）　铁路运输企业有权对填报的货物、包裹的品名、重量、数量进行检查。
主体权利行使
-/
def check_de1fa597a792_36 : Rule := ⟨.right, none, some "铁路运输企业", "对填报的货物、包裹的品名、重量、数量进行检查"⟩
theorem rule_de1fa597a792_36 (x : Request) :
    basis check_de1fa597a792_36 x = .entitled ↔ established check_de1fa597a792_36 x :=
  basis_iff check_de1fa597a792_36 x
example : tests check_de1fa597a792_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十八条（节选）　单位和个人观测到可能与地震有关的异常现象时，可以向所在地县级以上人民政府地震工作主管部门或者乡镇人民政府、街道办事处、社区、村（居）委员会报告。
条件许可行为
-/
def check_2a344d7569b3_18 : Rule := ⟨.may, some "单位和个人观测到可能与地震有关的异常现象时", none, "向所在地县级以上人民政府地震工作主管部门或者乡镇人民政府、街道办事处、社区、村（居）委员会报告"⟩
theorem rule_2a344d7569b3_18 (x : Request) :
    basis check_2a344d7569b3_18 x = .allowed ↔ established check_2a344d7569b3_18 x :=
  basis_iff check_2a344d7569b3_18 x
example : tests check_2a344d7569b3_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第二十五条（节选）　工会提出集体协商要求确有困难的，可以委托其上一级工会向用人单位提出集体协商要求。
条件许可行为
-/
def check_a22c73038ed0_25 : Rule := ⟨.may, some "工会提出集体协商要求确有困难的", none, "委托其上一级工会向用人单位提出集体协商要求"⟩
theorem rule_a22c73038ed0_25 (x : Request) :
    basis check_a22c73038ed0_25 x = .allowed ↔ established check_a22c73038ed0_25 x :=
  basis_iff check_a22c73038ed0_25 x
example : tests check_a22c73038ed0_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十二条（节选）　协商不成或者达成和解协议后不履行的，可以向劳动调解组织申请调解或者直接向劳动争议仲裁机构申请仲裁；
条件许可行为
-/
def check_a22c73038ed0_42 : Rule := ⟨.may, some "协商不成或者达成和解协议后不履行的", none, "向劳动调解组织申请调解或者直接向劳动争议仲裁机构申请仲裁"⟩
theorem rule_a22c73038ed0_42 (x : Request) :
    basis check_a22c73038ed0_42 x = .allowed ↔ established check_a22c73038ed0_42 x :=
  basis_iff check_a22c73038ed0_42 x
example : tests check_a22c73038ed0_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第十五条（节选）　公民、法人和其他组织可以向县级以上人民政府文化主管部门提出将非物质文化遗产列入代表性项目名录的申请或者建议。
主体许可行为
-/
def check_2bdfbe7f95fd_15 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向县级以上人民政府文化主管部门提出将非物质文化遗产列入代表性项目名录的申请或者建议"⟩
theorem rule_2bdfbe7f95fd_15 (x : Request) :
    basis check_2bdfbe7f95fd_15 x = .allowed ↔ established check_2bdfbe7f95fd_15 x :=
  basis_iff check_2bdfbe7f95fd_15 x
example : tests check_2bdfbe7f95fd_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第十六条（节选）　市（州）、县级人民政府可以从本级非物质文化遗产代表性项目名录中向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
主体许可行为
-/
def check_2bdfbe7f95fd_16 : Rule := ⟨.may, none, some "市（州）、县级人民政府", "从本级非物质文化遗产代表性项目名录中向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_2bdfbe7f95fd_16 (x : Request) :
    basis check_2bdfbe7f95fd_16 x = .allowed ↔ established check_2bdfbe7f95fd_16 x :=
  basis_iff check_2bdfbe7f95fd_16 x
example : tests check_2bdfbe7f95fd_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
