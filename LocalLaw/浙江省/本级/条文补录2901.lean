import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十七条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明和有关材料。
义务接收对象核对
-/
def check_c378060d1ceb_27 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明和有关材料"⟩
theorem rule_c378060d1ceb_27 (e : Evidence) (c : Claim) :
    review check_c378060d1ceb_27 e c = .matched ↔ matchesRule check_c378060d1ceb_27 e c :=
  matches_iff check_c378060d1ceb_27 e c
example : tests check_c378060d1ceb_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十二条（节选）　省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院和省人民检察院应当分别向会议提出工作报告，
义务接收对象核对
-/
def check_c378060d1ceb_32 : Rule := ⟨"省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院和省人民检察院", .obligation, some "分别", "会议", "提出", "工作报告"⟩
theorem rule_c378060d1ceb_32 (e : Evidence) (c : Claim) :
    review check_c378060d1ceb_32 e c = .matched ↔ matchesRule check_c378060d1ceb_32 e c :=
  matches_iff check_c378060d1ceb_32 e c
example : tests check_c378060d1ceb_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十五条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_c378060d1ceb_35 : Rule := ⟨"省人民代表大会每年举行会议时，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_c378060d1ceb_35 (e : Evidence) (c : Claim) :
    review check_c378060d1ceb_35 e c = .matched ↔ matchesRule check_c378060d1ceb_35 e c :=
  matches_iff check_c378060d1ceb_35 e c
example : tests check_c378060d1ceb_35 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第八条（节选）　设立合作社，应当向县级以上工商行政管理部门申请登记，
义务接收对象核对
-/
def check_8f538e7242cf_8 : Rule := ⟨"设立合作社，", .obligation, none, "县级以上工商行政管理部门", "申请", "登记"⟩
theorem rule_8f538e7242cf_8 (e : Evidence) (c : Claim) :
    review check_8f538e7242cf_8 e c = .matched ↔ matchesRule check_8f538e7242cf_8 e c :=
  matches_iff check_8f538e7242cf_8 e c
example : tests check_8f538e7242cf_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第二十七条（节选）　人力资源社会保障主管部门实施劳动保障监察时，可以向用人单位及其有关人员发出劳动保障监察询问通知书，
可选程序对象核对
-/
def check_6dd90267e2bc_27 : Rule := ⟨"人力资源社会保障主管部门实施劳动保障监察时，", .permission, none, "用人单位及其有关人员", "发出", "劳动保障监察询问通知书"⟩
theorem rule_6dd90267e2bc_27 (e : Evidence) (c : Claim) :
    review check_6dd90267e2bc_27 e c = .matched ↔ matchesRule check_6dd90267e2bc_27 e c :=
  matches_iff check_6dd90267e2bc_27 e c
example : tests check_6dd90267e2bc_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十五条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_c36d7bfedabb_15 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_c36d7bfedabb_15 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_15 e c = .matched ↔ matchesRule check_c36d7bfedabb_15 e c :=
  matches_iff check_c36d7bfedabb_15 e c
example : tests check_c36d7bfedabb_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十八条（节选）　省人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_c36d7bfedabb_28 : Rule := ⟨"省人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_c36d7bfedabb_28 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_28 e c = .matched ↔ matchesRule check_c36d7bfedabb_28 e c :=
  matches_iff check_c36d7bfedabb_28 e c
example : tests check_c36d7bfedabb_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十八条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市人民代表大会常务委员会，可以向省人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_c36d7bfedabb_88 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市人民代表大会常务委员会，", .permission, none, "省人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_c36d7bfedabb_88 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_88 e c = .matched ↔ matchesRule check_c36d7bfedabb_88 e c :=
  matches_iff check_c36d7bfedabb_88 e c
example : tests check_c36d7bfedabb_88 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十一条（节选）　配置完成后一个月内，建设单位应当向自然资源主管部门报送公共环境艺术品配置情况及有关资料。
义务接收对象核对
-/
def check_13650b78b3d6_21 : Rule := ⟨"配置完成后一个月内，建设单位", .obligation, none, "自然资源主管部门", "报送", "公共环境艺术品配置情况及有关资料"⟩
theorem rule_13650b78b3d6_21 (e : Evidence) (c : Claim) :
    review check_13650b78b3d6_21 e c = .matched ↔ matchesRule check_13650b78b3d6_21 e c :=
  matches_iff check_13650b78b3d6_21 e c
example : tests check_13650b78b3d6_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十四条（节选）　行政机关委托监督检验，应当向受委托的检验机构出具委托检验任务书，
义务接收对象核对
-/
def check_07db8d648960_34 : Rule := ⟨"行政机关委托监督检验，", .obligation, none, "受委托的检验机构", "出具", "委托检验任务书"⟩
theorem rule_07db8d648960_34 (e : Evidence) (c : Claim) :
    review check_07db8d648960_34 e c = .matched ↔ matchesRule check_07db8d648960_34 e c :=
  matches_iff check_07db8d648960_34 e c
example : tests check_07db8d648960_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第八条（节选）　当事人为维护自己的合法权益需要法律服务，因经济困难无力支付法律服务费用的，可以向法律援助机构申请法律援助。
可选程序对象核对
-/
def check_8bd008931384_8 : Rule := ⟨"当事人为维护自己的合法权益需要法律服务，因经济困难无力支付法律服务费用的，", .permission, none, "法律援助机构", "申请", "法律援助"⟩
theorem rule_8bd008931384_8 (e : Evidence) (c : Claim) :
    review check_8bd008931384_8 e c = .matched ↔ matchesRule check_8bd008931384_8 e c :=
  matches_iff check_8bd008931384_8 e c
example : tests check_8bd008931384_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
