import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十条（节选）　在处理实用新型或者外观设计专利侵权纠纷过程中，专利管理部门可以根据案情需要，要求请求人出具由国务院专利行政部门作出的专利权评价报告。
可选申请及提议
-/
def check_51601a62dbff_20 : Rule := ⟨"在处理实用新型或者外观设计专利侵权纠纷过程中，专利管理部门", none, some "根据案情需要", .request, "要求", "请求人出具由国务院专利行政部门作出的专利权评价报告"⟩
theorem rule_51601a62dbff_20 (e : Evidence) (c : Claim) :
    review check_51601a62dbff_20 e c = .supported ↔ supported check_51601a62dbff_20 e c :=
  supported_iff check_51601a62dbff_20 e c
example : tests check_51601a62dbff_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十二条（节选）　专利管理部门处理专利侵权纠纷、调解专利纠纷，根据需要或者当事人的申请，可以组织专家进行咨询论证或者委托有关单位进行技术鉴定。
可选组织及规划
-/
def check_51601a62dbff_22 : Rule := ⟨"专利管理部门处理专利侵权纠纷、调解专利纠纷，根据需要或者当事人的申请，", none, none, .organization, "组织", "专家进行咨询论证或者委托有关单位进行技术鉴定"⟩
theorem rule_51601a62dbff_22 (e : Evidence) (c : Claim) :
    review check_51601a62dbff_22 e c = .supported ↔ supported check_51601a62dbff_22 e c :=
  supported_iff check_51601a62dbff_22 e c
example : tests check_51601a62dbff_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十八条（节选）　案件特别复杂需要延长期限的，经专利管理部门负责人批准，最多可以延长1个月。
可选决策程序
-/
def check_51601a62dbff_28 : Rule := ⟨"案件特别复杂需要延长期限的，经专利管理部门负责人批准，最多", some "经专利管理部门负责人批准", none, .decision, "延长", "1个月"⟩
theorem rule_51601a62dbff_28 (e : Evidence) (c : Claim) :
    review check_51601a62dbff_28 e c = .supported ↔ supported check_51601a62dbff_28 e c :=
  supported_iff check_51601a62dbff_28 e c
example : tests check_51601a62dbff_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五十五条（节选）　招收民族学生为主的义务教育阶段学校，可以使用民族通用的语言文字进行双语教学。
可选办理方式
-/
def check_a3325c4dc336_55 : Rule := ⟨"招收民族学生为主的义务教育阶段学校，", none, none, .method, "使用", "民族通用的语言文字进行双语教学"⟩
theorem rule_a3325c4dc336_55 (e : Evidence) (c : Claim) :
    review check_a3325c4dc336_55 e c = .supported ↔ supported check_a3325c4dc336_55 e c :=
  supported_iff check_a3325c4dc336_55 e c
example : tests check_a3325c4dc336_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十一条（节选）　乡、民族乡、镇人民代表大会举行会议的时候，可以设立财政审查、议案审查等委员会，
可选组织及规划
-/
def check_4e7888ee4e7a_11 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议的时候，", none, none, .organization, "设立", "财政审查、议案审查等委员会"⟩
theorem rule_4e7888ee4e7a_11 (e : Evidence) (c : Claim) :
    review check_4e7888ee4e7a_11 e c = .supported ↔ supported check_4e7888ee4e7a_11 e c :=
  supported_iff check_4e7888ee4e7a_11 e c
example : tests check_4e7888ee4e7a_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十六条（节选）　企业和民间资本可以依法参与人工影响天气活动。
可选组织及规划
-/
def check_ee558237ce8d_16 : Rule := ⟨"企业和民间资本", none, some "依法", .organization, "参与", "人工影响天气活动"⟩
theorem rule_ee558237ce8d_16 (e : Evidence) (c : Claim) :
    review check_ee558237ce8d_16 e c = .supported ↔ supported check_ee558237ce8d_16 e c :=
  supported_iff check_ee558237ce8d_16 e c
example : tests check_ee558237ce8d_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十条（节选）　常务委员会可以邀请市、州和部分县级人民代表大会常务委员会主任或者副主任1人，
可选委托、授权及邀请
-/
def check_8e9648ee3ad4_10 : Rule := ⟨"常务委员会", none, none, .entrust, "邀请", "市、州和部分县级人民代表大会常务委员会主任或者副主任1人"⟩
theorem rule_8e9648ee3ad4_10 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_10 e c = .supported ↔ supported check_8e9648ee3ad4_10 e c :=
  supported_iff check_8e9648ee3ad4_10 e c
example : tests check_8e9648ee3ad4_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十二条（节选）　年度议题计划在执行中可以根据实际情况进行部分调整。
可选办理方式
-/
def check_8e9648ee3ad4_12 : Rule := ⟨"年度议题计划在执行中", none, some "根据实际情况", .method, "进行", "部分调整"⟩
theorem rule_8e9648ee3ad4_12 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_12 e c = .supported ↔ supported check_8e9648ee3ad4_12 e c :=
  supported_iff check_8e9648ee3ad4_12 e c
example : tests check_8e9648ee3ad4_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十四条（节选）　常务委员会举行会议的时候，可以邀请公民旁听。
可选委托、授权及邀请
-/
def check_8e9648ee3ad4_14 : Rule := ⟨"常务委员会举行会议的时候，", none, none, .entrust, "邀请", "公民旁听"⟩
theorem rule_8e9648ee3ad4_14 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_14 e c = .supported ↔ supported check_8e9648ee3ad4_14 e c :=
  supported_iff check_8e9648ee3ad4_14 e c
example : tests check_8e9648ee3ad4_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十一条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_8e9648ee3ad4_21 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_8e9648ee3ad4_21 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_21 e c = .supported ↔ supported check_8e9648ee3ad4_21 e c :=
  supported_iff check_8e9648ee3ad4_21 e c
example : tests check_8e9648ee3ad4_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十二条（节选）　主任会议可以提出专题询问的议题，
可选申请及提议
-/
def check_8e9648ee3ad4_32 : Rule := ⟨"主任会议", none, none, .request, "提出", "专题询问的议题"⟩
theorem rule_8e9648ee3ad4_32 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_32 e c = .supported ↔ supported check_8e9648ee3ad4_32 e c :=
  supported_iff check_8e9648ee3ad4_32 e c
example : tests check_8e9648ee3ad4_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十六条（节选）　在省人民代表大会会议上，少数民族代表可以使用本民族语言发言和使用本民族文字提出议案、建议、批评、意见；
可选办理方式
-/
def check_98c09cfc92aa_26 : Rule := ⟨"在省人民代表大会会议上，少数民族代表", none, none, .method, "使用", "本民族语言发言和使用本民族文字提出议案、建议、批评、意见"⟩
theorem rule_98c09cfc92aa_26 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_26 e c = .supported ↔ supported check_98c09cfc92aa_26 e c :=
  supported_iff check_98c09cfc92aa_26 e c
example : tests check_98c09cfc92aa_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十三条（节选）　省人民代表大会财政经济委员会在审查关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案时，可以邀请省人民代表大会其他专门委员会组成人员、代表团负责人、部分代表、专家学者列席会议。
可选委托、授权及邀请
-/
def check_98c09cfc92aa_43 : Rule := ⟨"省人民代表大会财政经济委员会在审查关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案时，", none, none, .entrust, "邀请", "省人民代表大会其他专门委员会组成人员、代表团负责人、部分代表、专家学者列席会议"⟩
theorem rule_98c09cfc92aa_43 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_43 e c = .supported ↔ supported check_98c09cfc92aa_43 e c :=
  supported_iff check_98c09cfc92aa_43 e c
example : tests check_98c09cfc92aa_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十七条（节选）　省人民代表大会举行会议期间，代表十人以上联名可以书面提出对省人民政府及其工作部门和省监察委员会、省高级人民法院、省人民检察院的质询案。
可选申请及提议
-/
def check_98c09cfc92aa_57 : Rule := ⟨"省人民代表大会举行会议期间，代表十人以上联名", none, some "书面", .request, "提出", "对省人民政府及其工作部门和省监察委员会、省高级人民法院、省人民检察院的质询案"⟩
theorem rule_98c09cfc92aa_57 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_57 e c = .supported ↔ supported check_98c09cfc92aa_57 e c :=
  supported_iff check_98c09cfc92aa_57 e c
example : tests check_98c09cfc92aa_57 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十六条（节选）　人民调解员在征得当事人同意后，可以邀请当事人的亲属、邻里、同事或者当事人所在单位派员协助调解，
可选委托、授权及邀请
-/
def check_b073536c1d8f_36 : Rule := ⟨"人民调解员在征得当事人同意后，", none, none, .entrust, "邀请", "当事人的亲属、邻里、同事或者当事人所在单位派员协助调解"⟩
theorem rule_b073536c1d8f_36 (e : Evidence) (c : Claim) :
    review check_b073536c1d8f_36 e c = .supported ↔ supported check_b073536c1d8f_36 e c :=
  supported_iff check_b073536c1d8f_36 e c
example : tests check_b073536c1d8f_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第十九条（节选）　学校可以根据工作实际，设立专（兼）职体育教练员岗位，
可选组织及规划
-/
def check_c455b91e5b79_19 : Rule := ⟨"学校", none, some "根据工作实际", .organization, "设立", "专（兼）职体育教练员岗位"⟩
theorem rule_c455b91e5b79_19 (e : Evidence) (c : Claim) :
    review check_c455b91e5b79_19 e c = .supported ↔ supported check_c455b91e5b79_19 e c :=
  supported_iff check_c455b91e5b79_19 e c
example : tests check_c455b91e5b79_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十四条（节选）　有条件的地区可以设立少年儿童图书馆。
可选组织及规划
-/
def check_3b1abaed1961_34 : Rule := ⟨"有条件的地区", none, none, .organization, "设立", "少年儿童图书馆"⟩
theorem rule_3b1abaed1961_34 (e : Evidence) (c : Claim) :
    review check_3b1abaed1961_34 e c = .supported ↔ supported check_3b1abaed1961_34 e c :=
  supported_iff check_3b1abaed1961_34 e c
example : tests check_3b1abaed1961_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十二条（节选）　对于可能灭失或者以后难以取得的证据，当事人可以申请公证机构办理证据保全公证。
可选申请及提议
-/
def check_a9b8c7ab3dbf_12 : Rule := ⟨"对于可能灭失或者以后难以取得的证据，当事人", none, none, .request, "申请", "公证机构办理证据保全公证"⟩
theorem rule_a9b8c7ab3dbf_12 (e : Evidence) (c : Claim) :
    review check_a9b8c7ab3dbf_12 e c = .supported ↔ supported check_a9b8c7ab3dbf_12 e c :=
  supported_iff check_a9b8c7ab3dbf_12 e c
example : tests check_a9b8c7ab3dbf_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第九条（节选）　建设政府还贷公路，可以依法实行统一管理、统一贷款、统一还款。
可选办理方式
-/
def check_fe13ece2359a_9 : Rule := ⟨"建设政府还贷公路，", none, some "依法", .method, "实行", "统一管理、统一贷款、统一还款"⟩
theorem rule_fe13ece2359a_9 (e : Evidence) (c : Claim) :
    review check_fe13ece2359a_9 e c = .supported ↔ supported check_fe13ece2359a_9 e c :=
  supported_iff check_fe13ece2359a_9 e c
example : tests check_fe13ece2359a_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十八条（节选）　农村公路建设项目的交工、竣工验收可以合并进行。
可选办理方式
-/
def check_fe13ece2359a_48 : Rule := ⟨"农村公路建设项目的交工、竣工验收", none, none, .method, "合并", "进行"⟩
theorem rule_fe13ece2359a_48 (e : Evidence) (c : Claim) :
    review check_fe13ece2359a_48 e c = .supported ↔ supported check_fe13ece2359a_48 e c :=
  supported_iff check_fe13ece2359a_48 e c
example : tests check_fe13ece2359a_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十九条（节选）　企业事业单位、社会团体或者个人可以投资成立居家社区养老服务组织，
可选组织及规划
-/
def check_452161a4cf5b_29 : Rule := ⟨"企业事业单位、社会团体或者个人", none, none, .organization, "投资", "成立居家社区养老服务组织"⟩
theorem rule_452161a4cf5b_29 (e : Evidence) (c : Claim) :
    review check_452161a4cf5b_29 e c = .supported ↔ supported check_452161a4cf5b_29 e c :=
  supported_iff check_452161a4cf5b_29 e c
example : tests check_452161a4cf5b_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十三条（节选）　农业技术推广机构和农业技术人员，可以采用多种形式对农业生产项目进行技术承包或者集团承包。
可选办理方式
-/
def check_84fb2e1917f4_23 : Rule := ⟨"农业技术推广机构和农业技术人员，", none, none, .method, "采用", "多种形式对农业生产项目进行技术承包或者集团承包"⟩
theorem rule_84fb2e1917f4_23 (e : Evidence) (c : Claim) :
    review check_84fb2e1917f4_23 e c = .supported ↔ supported check_84fb2e1917f4_23 e c :=
  supported_iff check_84fb2e1917f4_23 e c
example : tests check_84fb2e1917f4_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十九条（节选）　对在华侨捐赠工作中做出突出成绩的单位和个人，可以给予表彰和鼓励。
可选办理方式
-/
def check_003ff34e21d9_19 : Rule := ⟨"对在华侨捐赠工作中做出突出成绩的单位和个人，", none, none, .method, "给予", "表彰和鼓励"⟩
theorem rule_003ff34e21d9_19 (e : Evidence) (c : Claim) :
    review check_003ff34e21d9_19 e c = .supported ↔ supported check_003ff34e21d9_19 e c :=
  supported_iff check_003ff34e21d9_19 e c
example : tests check_003ff34e21d9_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第八条（节选）　华侨依法享有参政议政权利，省和市、州人民代表大会、政治协商会议可以邀请华侨列席会议。
可选委托、授权及邀请
-/
def check_4e438a91b81e_8 : Rule := ⟨"华侨依法享有参政议政权利，省和市、州人民代表大会、政治协商会议", none, none, .entrust, "邀请", "华侨列席会议"⟩
theorem rule_4e438a91b81e_8 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_8 e c = .supported ↔ supported check_4e438a91b81e_8 e c :=
  supported_iff check_4e438a91b81e_8 e c
example : tests check_4e438a91b81e_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第九条（节选）　符合相关条件的华侨可以参加原户籍所在村（居）的村（居）民委员会选举。
可选议事与提交程序
-/
def check_4e438a91b81e_9 : Rule := ⟨"符合相关条件的华侨", none, none, .convene, "参加", "原户籍所在村（居）的村（居）民委员会选举"⟩
theorem rule_4e438a91b81e_9 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_9 e c = .supported ↔ supported check_4e438a91b81e_9 e c :=
  supported_iff check_4e438a91b81e_9 e c
example : tests check_4e438a91b81e_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十六条（节选）　华侨在本省从事专业技术工作，可以按规定参加相关专业技术职务任职资格评审和专业技术人员资格考试，
可选议事与提交程序
-/
def check_4e438a91b81e_26 : Rule := ⟨"华侨在本省从事专业技术工作，", none, some "按规定", .convene, "参加", "相关专业技术职务任职资格评审和专业技术人员资格考试"⟩
theorem rule_4e438a91b81e_26 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_26 e c = .supported ↔ supported check_4e438a91b81e_26 e c :=
  supported_iff check_4e438a91b81e_26 e c
example : tests check_4e438a91b81e_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十八条（节选）　华侨可以按照国家和省有关规定获得法律援助或者司法救助。
可选办理方式
-/
def check_4e438a91b81e_28 : Rule := ⟨"华侨", none, some "按照国家和省有关规定", .method, "获得", "法律援助或者司法救助"⟩
theorem rule_4e438a91b81e_28 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_28 e c = .supported ↔ supported check_4e438a91b81e_28 e c :=
  supported_iff check_4e438a91b81e_28 e c
example : tests check_4e438a91b81e_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第八条（节选）　省和市州可以设立司法鉴定行业协会，
可选组织及规划
-/
def check_7c4598d5db53_8 : Rule := ⟨"省和市州", none, none, .organization, "设立", "司法鉴定行业协会"⟩
theorem rule_7c4598d5db53_8 (e : Evidence) (c : Claim) :
    review check_7c4598d5db53_8 e c = .supported ↔ supported check_7c4598d5db53_8 e c :=
  supported_iff check_7c4598d5db53_8 e c
example : tests check_7c4598d5db53_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十一条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_dd21c7ed0347_11 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_dd21c7ed0347_11 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_11 e c = .supported ↔ supported check_dd21c7ed0347_11 e c :=
  supported_iff check_dd21c7ed0347_11 e c
example : tests check_dd21c7ed0347_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十五条（节选）　常务委员会听取和审议专项工作报告，可以依法组织常务委员会组成人员和应邀列席会议的本级人民代表大会代表进行工作评议。
可选组织及规划
-/
def check_dd21c7ed0347_15 : Rule := ⟨"常务委员会听取和审议专项工作报告，", none, some "依法", .organization, "组织", "常务委员会组成人员和应邀列席会议的本级人民代表大会代表进行工作评议"⟩
theorem rule_dd21c7ed0347_15 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_15 e c = .supported ↔ supported check_dd21c7ed0347_15 e c :=
  supported_iff check_dd21c7ed0347_15 e c
example : tests check_dd21c7ed0347_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十六条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_dd21c7ed0347_16 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_dd21c7ed0347_16 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_16 e c = .supported ↔ supported check_dd21c7ed0347_16 e c :=
  supported_iff check_dd21c7ed0347_16 e c
example : tests check_dd21c7ed0347_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十七条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_dd21c7ed0347_27 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_dd21c7ed0347_27 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_27 e c = .supported ↔ supported check_dd21c7ed0347_27 e c :=
  supported_iff check_dd21c7ed0347_27 e c
example : tests check_dd21c7ed0347_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十八条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_dd21c7ed0347_28 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_dd21c7ed0347_28 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_28 e c = .supported ↔ supported check_dd21c7ed0347_28 e c :=
  supported_iff check_dd21c7ed0347_28 e c
example : tests check_dd21c7ed0347_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十六条（节选）　主任会议可以决定将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议；
可选决策程序
-/
def check_dd21c7ed0347_36 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_dd21c7ed0347_36 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_36 e c = .supported ↔ supported check_dd21c7ed0347_36 e c :=
  supported_iff check_dd21c7ed0347_36 e c
example : tests check_dd21c7ed0347_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十八条（节选）　各级人民代表大会常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_dd21c7ed0347_38 : Rule := ⟨"各级人民代表大会常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_dd21c7ed0347_38 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_38 e c = .supported ↔ supported check_dd21c7ed0347_38 e c :=
  supported_iff check_dd21c7ed0347_38 e c
example : tests check_dd21c7ed0347_38 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第五十五条（节选）　年度监督工作计划可以根据实际需要作出适当调整。
可选决策程序
-/
def check_dd21c7ed0347_55 : Rule := ⟨"年度监督工作计划", none, some "根据实际需要", .decision, "作出", "适当调整"⟩
theorem rule_dd21c7ed0347_55 (e : Evidence) (c : Claim) :
    review check_dd21c7ed0347_55 e c = .supported ↔ supported check_dd21c7ed0347_55 e c :=
  supported_iff check_dd21c7ed0347_55 e c
example : tests check_dd21c7ed0347_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二十九条（节选）　备案审查工作机构、专门委员会、常委会其他工作机构对规范性文件进行审查时，可以要求制定机关书面说明有关情况或者补充有关材料，
可选申请及提议
-/
def check_934a29169caa_29 : Rule := ⟨"备案审查工作机构、专门委员会、常委会其他工作机构对规范性文件进行审查时，", none, none, .request, "要求", "制定机关书面说明有关情况或者补充有关材料"⟩
theorem rule_934a29169caa_29 (e : Evidence) (c : Claim) :
    review check_934a29169caa_29 e c = .supported ↔ supported check_934a29169caa_29 e c :=
  supported_iff check_934a29169caa_29 e c
example : tests check_934a29169caa_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十一条（节选）　对规范性文件进行审查，根据需要可以进行实地调研，
可选办理方式
-/
def check_934a29169caa_31 : Rule := ⟨"对规范性文件进行审查，根据需要", some "根据需要", none, .method, "进行", "实地调研"⟩
theorem rule_934a29169caa_31 (e : Evidence) (c : Claim) :
    review check_934a29169caa_31 e c = .supported ↔ supported check_934a29169caa_31 e c :=
  supported_iff check_934a29169caa_31 e c
example : tests check_934a29169caa_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十五条（节选）　对通过备案审查信息平台提出的审查建议，可以通过备案审查信息平台进行反馈。
可选办理方式
-/
def check_934a29169caa_45 : Rule := ⟨"对通过备案审查信息平台提出的审查建议，", none, none, .method, "通过", "备案审查信息平台进行反馈"⟩
theorem rule_934a29169caa_45 (e : Evidence) (c : Claim) :
    review check_934a29169caa_45 e c = .supported ↔ supported check_934a29169caa_45 e c :=
  supported_iff check_934a29169caa_45 e c
example : tests check_934a29169caa_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十八条（节选）　市州、县级人民代表大会常务委员会可以根据本条例规定和本地实际情况，制定本级人民代表大会常务委员会规范性文件备案审查工作具体办法。
可选组织及规划
-/
def check_934a29169caa_58 : Rule := ⟨"市州、县级人民代表大会常务委员会", none, some "根据本条例规定和本地实际情况", .organization, "制定", "本级人民代表大会常务委员会规范性文件备案审查工作具体办法"⟩
theorem rule_934a29169caa_58 (e : Evidence) (c : Claim) :
    review check_934a29169caa_58 e c = .supported ↔ supported check_934a29169caa_58 e c :=
  supported_iff check_934a29169caa_58 e c
example : tests check_934a29169caa_58 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第十三条（节选）　本省可以根据国家噪声排放标准和本行政区域声环境状况，制定严于国家噪声排放标准的地方噪声排放标准。
可选组织及规划
-/
def check_b581e6e7ef0b_13 : Rule := ⟨"本省", none, some "根据国家噪声排放标准和本行政区域声环境状况", .organization, "制定", "严于国家噪声排放标准的地方噪声排放标准"⟩
theorem rule_b581e6e7ef0b_13 (e : Evidence) (c : Claim) :
    review check_b581e6e7ef0b_13 e c = .supported ↔ supported check_b581e6e7ef0b_13 e c :=
  supported_iff check_b581e6e7ef0b_13 e c
example : tests check_b581e6e7ef0b_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十四条（节选）　行政区划变动，可以依法变更国有林场隶属关系。
可选决策程序
-/
def check_d2f6205bd09d_14 : Rule := ⟨"行政区划变动，", none, some "依法", .decision, "变更", "国有林场隶属关系"⟩
theorem rule_d2f6205bd09d_14 (e : Evidence) (c : Claim) :
    review check_d2f6205bd09d_14 e c = .supported ↔ supported check_d2f6205bd09d_14 e c :=
  supported_iff check_d2f6205bd09d_14 e c
example : tests check_d2f6205bd09d_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第八条（节选）　县级以上人民政府对具有独立存史价值的重大事件和活动，以及独特的地域文化和历史风物等，可以决定编纂地方专题志书。
可选决策程序
-/
def check_351b49f9a7e9_8 : Rule := ⟨"县级以上人民政府对具有独立存史价值的重大事件和活动，以及独特的地域文化和历史风物等，", none, none, .decision, "决定", "编纂地方专题志书"⟩
theorem rule_351b49f9a7e9_8 (e : Evidence) (c : Claim) :
    review check_351b49f9a7e9_8 e c = .supported ↔ supported check_351b49f9a7e9_8 e c :=
  supported_iff check_351b49f9a7e9_8 e c
example : tests check_351b49f9a7e9_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第九条（节选）　专门委员会和省人民代表大会常务委员会法制工作机构（以下简称法制工作机构）进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_3f94a88eb82f_9 : Rule := ⟨"专门委员会和省人民代表大会常务委员会法制工作机构（以下简称法制工作机构）进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_3f94a88eb82f_9 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_9 e c = .supported ↔ supported check_3f94a88eb82f_9 e c :=
  supported_iff check_3f94a88eb82f_9 e c
example : tests check_3f94a88eb82f_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会根据代表的意见进行审议、作出决定，
可选委托、授权及邀请
-/
def check_3f94a88eb82f_16 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "省人民代表大会常务委员会根据代表的意见进行审议、作出决定"⟩
theorem rule_3f94a88eb82f_16 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_16 e c = .supported ↔ supported check_3f94a88eb82f_16 e c :=
  supported_iff check_3f94a88eb82f_16 e c
example : tests check_3f94a88eb82f_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_3f94a88eb82f_35 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3f94a88eb82f_35 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_35 e c = .supported ↔ supported check_3f94a88eb82f_35 e c :=
  supported_iff check_3f94a88eb82f_35 e c
example : tests check_3f94a88eb82f_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十八条（节选）　主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_3f94a88eb82f_38 : Rule := ⟨"主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3f94a88eb82f_38 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_38 e c = .supported ↔ supported check_3f94a88eb82f_38 e c :=
  supported_iff check_3f94a88eb82f_38 e c
example : tests check_3f94a88eb82f_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十三条（节选）　省和市、州可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_3f94a88eb82f_53 : Rule := ⟨"省和市、州", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_3f94a88eb82f_53 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_53 e c = .supported ↔ supported check_3f94a88eb82f_53 e c :=
  supported_iff check_3f94a88eb82f_53 e c
example : tests check_3f94a88eb82f_53 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十条（节选）　三十日不能作出决定的，经本行政机关负责人批准，可以延长十日，
可选决策程序
-/
def check_92bb440979f4_30 : Rule := ⟨"三十日不能作出决定的，经本行政机关负责人批准，", some "经本行政机关负责人批准", none, .decision, "延长", "十日"⟩
theorem rule_92bb440979f4_30 (e : Evidence) (c : Claim) :
    review check_92bb440979f4_30 e c = .supported ↔ supported check_92bb440979f4_30 e c :=
  supported_iff check_92bb440979f4_30 e c
example : tests check_92bb440979f4_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第四十条（节选）　安顺屯堡村寨村(居)民可以根据有关法律法规订立村规民约，
可选办理方式
-/
def check_f0a9db752601_40 : Rule := ⟨"安顺屯堡村寨村(居)民", none, some "根据有关法律法规", .method, "订立", "村规民约"⟩
theorem rule_f0a9db752601_40 (e : Evidence) (c : Claim) :
    review check_f0a9db752601_40 e c = .supported ↔ supported check_f0a9db752601_40 e c :=
  supported_iff check_f0a9db752601_40 e c
example : tests check_f0a9db752601_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第十六条（节选）　村民会议可以授权村民代表会议审议村民委员会的年度工作报告，
可选委托、授权及邀请
-/
def check_9c33de8baf07_16 : Rule := ⟨"村民会议", none, none, .entrust, "授权", "村民代表会议审议村民委员会的年度工作报告"⟩
theorem rule_9c33de8baf07_16 (e : Evidence) (c : Claim) :
    review check_9c33de8baf07_16 e c = .supported ↔ supported check_9c33de8baf07_16 e c :=
  supported_iff check_9c33de8baf07_16 e c
example : tests check_9c33de8baf07_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十六条（节选）　权属明确的林地，使用权可以依法通过承包、租赁、转让、拍卖、协商、划拨等形式进行流转。
可选办理方式
-/
def check_8c6fef6b2cdb_26 : Rule := ⟨"权属明确的林地，使用权", none, some "依法", .method, "通过", "承包、租赁、转让、拍卖、协商、划拨等形式进行流转"⟩
theorem rule_8c6fef6b2cdb_26 (e : Evidence) (c : Claim) :
    review check_8c6fef6b2cdb_26 e c = .supported ↔ supported check_8c6fef6b2cdb_26 e c :=
  supported_iff check_8c6fef6b2cdb_26 e c
example : tests check_8c6fef6b2cdb_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十四条（节选）　林木种苗生产经营者、使用者因生产经营活动需要，可以委托林木种苗检验机构对所生产经营或者使用林木种苗的品种和质量进行检验。
可选委托、授权及邀请
-/
def check_bf9b91065aed_34 : Rule := ⟨"林木种苗生产经营者、使用者因生产经营活动需要，", none, none, .entrust, "委托", "林木种苗检验机构对所生产经营或者使用林木种苗的品种和质量进行检验"⟩
theorem rule_bf9b91065aed_34 (e : Evidence) (c : Claim) :
    review check_bf9b91065aed_34 e c = .supported ↔ supported check_bf9b91065aed_34 e c :=
  supported_iff check_bf9b91065aed_34 e c
example : tests check_bf9b91065aed_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十条（节选）　向档案馆移交、捐献、寄存档案的单位和个人，可以优先利用该档案，
可选办理方式
-/
def check_97a7792f7b11_30 : Rule := ⟨"向档案馆移交、捐献、寄存档案的单位和个人，", none, some "优先", .method, "利用", "该档案"⟩
theorem rule_97a7792f7b11_30 (e : Evidence) (c : Claim) :
    review check_97a7792f7b11_30 e c = .supported ↔ supported check_97a7792f7b11_30 e c :=
  supported_iff check_97a7792f7b11_30 e c
example : tests check_97a7792f7b11_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十四条（节选）　森林公园可以收取门票，
可选办理方式
-/
def check_3449659e2555_34 : Rule := ⟨"森林公园", none, none, .method, "收取", "门票"⟩
theorem rule_3449659e2555_34 (e : Evidence) (c : Claim) :
    review check_3449659e2555_34 e c = .supported ↔ supported check_3449659e2555_34 e c :=
  supported_iff check_3449659e2555_34 e c
example : tests check_3449659e2555_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二十条（节选）　对义务教育年龄段内不能到学校就读的重度和多重残疾儿童、少年，有条件的可以组织送教上门服务。
可选组织及规划
-/
def check_0cb752a9e8f6_20 : Rule := ⟨"对义务教育年龄段内不能到学校就读的重度和多重残疾儿童、少年，有条件的", none, none, .organization, "组织", "送教上门服务"⟩
theorem rule_0cb752a9e8f6_20 (e : Evidence) (c : Claim) :
    review check_0cb752a9e8f6_20 e c = .supported ↔ supported check_0cb752a9e8f6_20 e c :=
  supported_iff check_0cb752a9e8f6_20 e c
example : tests check_0cb752a9e8f6_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第十二条（节选）　民族传统文化历史悠久、特色鲜明，生态环境良好的民族乡，可以申请命名为民族文化生态示范乡。
可选申请及提议
-/
def check_ed8ac5f24ffd_12 : Rule := ⟨"民族传统文化历史悠久、特色鲜明，生态环境良好的民族乡，", none, none, .request, "申请", "命名为民族文化生态示范乡"⟩
theorem rule_ed8ac5f24ffd_12 (e : Evidence) (c : Claim) :
    review check_ed8ac5f24ffd_12 e c = .supported ↔ supported check_ed8ac5f24ffd_12 e c :=
  supported_iff check_ed8ac5f24ffd_12 e c
example : tests check_ed8ac5f24ffd_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第七条（节选）　上级人民政府水行政主管部门管理的水库，可以根据实际需要指定下一级人民政府水行政主管部门管理。
可选委托、授权及邀请
-/
def check_7a1225cc6167_7 : Rule := ⟨"上级人民政府水行政主管部门管理的水库，", none, some "根据实际需要", .entrust, "指定", "下一级人民政府水行政主管部门管理"⟩
theorem rule_7a1225cc6167_7 (e : Evidence) (c : Claim) :
    review check_7a1225cc6167_7 e c = .supported ↔ supported check_7a1225cc6167_7 e c :=
  supported_iff check_7a1225cc6167_7 e c
example : tests check_7a1225cc6167_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十六条（节选）　河道堤防工程实行专业化管理与社会化管理相结合的管理体制，并按照水系实行统一管理和按照行政区划实行分级管理，可以通过政府购买服务方式进行管理。
可选办理方式
-/
def check_e26f067e61cc_26 : Rule := ⟨"河道堤防工程实行专业化管理与社会化管理相结合的管理体制，并按照水系实行统一管理和按照行政区划实行分级管理，", none, none, .method, "通过", "政府购买服务方式进行管理"⟩
theorem rule_e26f067e61cc_26 (e : Evidence) (c : Claim) :
    review check_e26f067e61cc_26 e c = .supported ↔ supported check_e26f067e61cc_26 e c :=
  supported_iff check_e26f067e61cc_26 e c
example : tests check_e26f067e61cc_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第六条（节选）　法律援助机构负责组织实施法律援助志愿服务活动，可以委托企业事业单位、社会组织招募法律援助志愿者开展法律援助志愿服务活动。
可选委托、授权及邀请
-/
def check_be512f61fbd4_6 : Rule := ⟨"法律援助机构负责组织实施法律援助志愿服务活动，", none, none, .entrust, "委托", "企业事业单位、社会组织招募法律援助志愿者开展法律援助志愿服务活动"⟩
theorem rule_be512f61fbd4_6 (e : Evidence) (c : Claim) :
    review check_be512f61fbd4_6 e c = .supported ↔ supported check_be512f61fbd4_6 e c :=
  supported_iff check_be512f61fbd4_6 e c
example : tests check_be512f61fbd4_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十四条（节选）　经认定公布的湿地，县级以上人民政府可以采取建立湿地自然保护区、湿地公园、湿地保护小区等形式进行保护。
可选办理方式
-/
def check_e9596a42e5c3_14 : Rule := ⟨"经认定公布的湿地，县级以上人民政府", none, none, .method, "采取", "建立湿地自然保护区、湿地公园、湿地保护小区等形式进行保护"⟩
theorem rule_e9596a42e5c3_14 (e : Evidence) (c : Claim) :
    review check_e9596a42e5c3_14 e c = .supported ↔ supported check_e9596a42e5c3_14 e c :=
  supported_iff check_e9596a42e5c3_14 e c
example : tests check_e9596a42e5c3_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十五条（节选）　行政机关依职权处理具有民事权利义务内容的矛盾纠纷时，经双方当事人同意，可以委托相关调解组织调解。
可选委托、授权及邀请
-/
def check_5c30ecbae853_25 : Rule := ⟨"行政机关依职权处理具有民事权利义务内容的矛盾纠纷时，经双方当事人同意，", some "经双方当事人同意", none, .entrust, "委托", "相关调解组织调解"⟩
theorem rule_5c30ecbae853_25 (e : Evidence) (c : Claim) :
    review check_5c30ecbae853_25 e c = .supported ↔ supported check_5c30ecbae853_25 e c :=
  supported_iff check_5c30ecbae853_25 e c
example : tests check_5c30ecbae853_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十八条（节选）　县级人民政府可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
可选组织及规划
-/
def check_7d8b127ab40a_48 : Rule := ⟨"县级人民政府", none, some "根据采矿权人的申请", .organization, "组织", "埋设界桩或者设置地面标志"⟩
theorem rule_7d8b127ab40a_48 (e : Evidence) (c : Claim) :
    review check_7d8b127ab40a_48 e c = .supported ↔ supported check_7d8b127ab40a_48 e c :=
  supported_iff check_7d8b127ab40a_48 e c
example : tests check_7d8b127ab40a_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十二条（节选）　当粮食出现严重紧缺或者可能出现严重紧缺时，经省人民政府批准，县级以上人民政府可以决定将生产其他经济作物的基本农田用于粮食生产，
可选决策程序
-/
def check_4955515a8833_12 : Rule := ⟨"当粮食出现严重紧缺或者可能出现严重紧缺时，经省人民政府批准，县级以上人民政府", some "经省人民政府批准", none, .decision, "决定", "将生产其他经济作物的基本农田用于粮食生产"⟩
theorem rule_4955515a8833_12 (e : Evidence) (c : Claim) :
    review check_4955515a8833_12 e c = .supported ↔ supported check_4955515a8833_12 e c :=
  supported_iff check_4955515a8833_12 e c
example : tests check_4955515a8833_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第二十条（节选）　政府储备粮因自然损耗、水分杂质减量以及应急动用或者不可抗力造成的损失，承储政府储备粮的企业可以申请同级人民政府粮食行政管理部门核销，
可选申请及提议
-/
def check_4955515a8833_20 : Rule := ⟨"政府储备粮因自然损耗、水分杂质减量以及应急动用或者不可抗力造成的损失，承储政府储备粮的企业", none, none, .request, "申请", "同级人民政府粮食行政管理部门核销"⟩
theorem rule_4955515a8833_20 (e : Evidence) (c : Claim) :
    review check_4955515a8833_20 e c = .supported ↔ supported check_4955515a8833_20 e c :=
  supported_iff check_4955515a8833_20 e c
example : tests check_4955515a8833_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二十六条（节选）　满足特困供养对象集中供养需求的农村敬老院，可以收取适当费用向农村留守老年人开放，
可选办理方式
-/
def check_cf0eaed83d48_26 : Rule := ⟨"满足特困供养对象集中供养需求的农村敬老院，", none, none, .method, "收取", "适当费用向农村留守老年人开放"⟩
theorem rule_cf0eaed83d48_26 (e : Evidence) (c : Claim) :
    review check_cf0eaed83d48_26 e c = .supported ↔ supported check_cf0eaed83d48_26 e c :=
  supported_iff check_cf0eaed83d48_26 e c
example : tests check_cf0eaed83d48_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第九条（节选）　街道人大工委举行会议时，根据工作需要，可以邀请街道办事处、有关国家机关派驻街道工作机构、县级人民代表大会专门委员会、常务委员会办事机构和工作机构等单位负责人和街道辖区内的人大代表列席。
可选委托、授权及邀请
-/
def check_50b3d0a9dc2a_9 : Rule := ⟨"街道人大工委举行会议时，根据工作需要，", some "根据工作需要", none, .entrust, "邀请", "街道办事处、有关国家机关派驻街道工作机构、县级人民代表大会专门委员会、常务委员会办事机构和工作机构等单位负责人和街道辖区内的人大代表列席"⟩
theorem rule_50b3d0a9dc2a_9 (e : Evidence) (c : Claim) :
    review check_50b3d0a9dc2a_9 e c = .supported ↔ supported check_50b3d0a9dc2a_9 e c :=
  supported_iff check_50b3d0a9dc2a_9 e c
example : tests check_50b3d0a9dc2a_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十四条（节选）　在暂住地初次申领机动车驾驶证，可以办理与常住人员相同准驾车型种类的机动车驾驶证。
可选组织及规划
-/
def check_38af5d638033_14 : Rule := ⟨"在暂住地初次申领机动车驾驶证，", none, none, .organization, "办理", "与常住人员相同准驾车型种类的机动车驾驶证"⟩
theorem rule_38af5d638033_14 (e : Evidence) (c : Claim) :
    review check_38af5d638033_14 e c = .supported ↔ supported check_38af5d638033_14 e c :=
  supported_iff check_38af5d638033_14 e c
example : tests check_38af5d638033_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十三条（节选）　邮政管理部门根据履行监督管理职责的需要，可以建立邮政企业和快递企业诚信记录档案，
可选组织及规划
-/
def check_9f258ebe6e1e_43 : Rule := ⟨"邮政管理部门根据履行监督管理职责的需要，", none, none, .organization, "建立", "邮政企业和快递企业诚信记录档案"⟩
theorem rule_9f258ebe6e1e_43 (e : Evidence) (c : Claim) :
    review check_9f258ebe6e1e_43 e c = .supported ↔ supported check_9f258ebe6e1e_43 e c :=
  supported_iff check_9f258ebe6e1e_43 e c
example : tests check_9f258ebe6e1e_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十六条（节选）　由省人民政府野生动物保护主管部门实施的涉及野生动物保护管理的行政许可事项，省人民政府野生动物保护主管部门可以依法委托市州人民政府野生动物保护主管部门实施，
可选委托、授权及邀请
-/
def check_e5c89c2fbe26_36 : Rule := ⟨"由省人民政府野生动物保护主管部门实施的涉及野生动物保护管理的行政许可事项，省人民政府野生动物保护主管部门", none, some "依法", .entrust, "委托", "市州人民政府野生动物保护主管部门实施"⟩
theorem rule_e5c89c2fbe26_36 (e : Evidence) (c : Claim) :
    review check_e5c89c2fbe26_36 e c = .supported ↔ supported check_e5c89c2fbe26_36 e c :=
  supported_iff check_e5c89c2fbe26_36 e c
example : tests check_e5c89c2fbe26_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第五条（节选）　其他县级人民政府根据开展防震减灾工作的需要可以建立防震减灾工作主管部门或者机构。
可选组织及规划
-/
def check_b1002372d816_5 : Rule := ⟨"其他县级人民政府根据开展防震减灾工作的需要", none, none, .organization, "建立", "防震减灾工作主管部门或者机构"⟩
theorem rule_b1002372d816_5 (e : Evidence) (c : Claim) :
    review check_b1002372d816_5 e c = .supported ↔ supported check_b1002372d816_5 e c :=
  supported_iff check_b1002372d816_5 e c
example : tests check_b1002372d816_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十九条（节选）　非物质文化遗产资源丰富、保存较完整、特色鲜明、历史文化积淀丰厚、存续状态良好，具有重要价值和广泛群众基础的特定区域，可以申请设立文化生态保护区，
可选申请及提议
-/
def check_7fb59c48724e_29 : Rule := ⟨"非物质文化遗产资源丰富、保存较完整、特色鲜明、历史文化积淀丰厚、存续状态良好，具有重要价值和广泛群众基础的特定区域，", none, none, .request, "申请", "设立文化生态保护区"⟩
theorem rule_7fb59c48724e_29 (e : Evidence) (c : Claim) :
    review check_7fb59c48724e_29 e c = .supported ↔ supported check_7fb59c48724e_29 e c :=
  supported_iff check_7fb59c48724e_29 e c
example : tests check_7fb59c48724e_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
