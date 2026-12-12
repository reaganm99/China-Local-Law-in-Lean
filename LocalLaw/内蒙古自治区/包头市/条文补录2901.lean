import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第六条（节选）　承担继续教育任务的学校及其他教育机构，按照国家有关规定已办理审核、批准、注册手续的，应当向人事行政部门备案。
义务接收对象核对
-/
def check_5b2e5c24f544_6 : Rule := ⟨"承担继续教育任务的学校及其他教育机构，按照国家有关规定已办理审核、批准、注册手续的，", .obligation, none, "人事行政部门", "备案", ""⟩
theorem rule_5b2e5c24f544_6 (e : Evidence) (c : Claim) :
    review check_5b2e5c24f544_6 e c = .matched ↔ matchesRule check_5b2e5c24f544_6 e c :=
  matches_iff check_5b2e5c24f544_6 e c
example : tests check_5b2e5c24f544_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十二条（节选）　市人民代表大会举行会议时，主席团、市人民代表大会常务委员会、各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_d46332588422_32 : Rule := ⟨"市人民代表大会举行会议时，主席团、市人民代表大会常务委员会、各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_d46332588422_32 (e : Evidence) (c : Claim) :
    review check_d46332588422_32 e c = .matched ↔ matchesRule check_d46332588422_32 e c :=
  matches_iff check_d46332588422_32 e c
example : tests check_d46332588422_32 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十三条（节选）　列入会议议程的议案，提案人和有关机关应当向大会提供相关资料。
义务接收对象核对
-/
def check_d46332588422_33 : Rule := ⟨"列入会议议程的议案，提案人和有关机关", .obligation, none, "大会", "提供", "相关资料"⟩
theorem rule_d46332588422_33 (e : Evidence) (c : Claim) :
    review check_d46332588422_33 e c = .matched ↔ matchesRule check_d46332588422_33 e c :=
  matches_iff check_d46332588422_33 e c
example : tests check_d46332588422_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十九条（节选）　市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当分别向会议提出工作报告，
义务接收对象核对
-/
def check_d46332588422_39 : Rule := ⟨"市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", .obligation, some "分别", "会议", "提出", "工作报告"⟩
theorem rule_d46332588422_39 (e : Evidence) (c : Claim) :
    review check_d46332588422_39 e c = .matched ↔ matchesRule check_d46332588422_39 e c :=
  matches_iff check_d46332588422_39 e c
example : tests check_d46332588422_39 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十三条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于市上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_d46332588422_43 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", .obligation, none, "会议", "提出", "关于市上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_d46332588422_43 (e : Evidence) (c : Claim) :
    review check_d46332588422_43 e c = .matched ↔ matchesRule check_d46332588422_43 e c :=
  matches_iff check_d46332588422_43 e c
example : tests check_d46332588422_43 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十八条（节选）　残疾人的合法权益受到侵害的，可以向有关部门投诉，
可选程序对象核对
-/
def check_b020486b7c59_28 : Rule := ⟨"残疾人的合法权益受到侵害的，", .permission, none, "有关部门", "投诉", ""⟩
theorem rule_b020486b7c59_28 (e : Evidence) (c : Claim) :
    review check_b020486b7c59_28 e c = .matched ↔ matchesRule check_b020486b7c59_28 e c :=
  matches_iff check_b020486b7c59_28 e c
example : tests check_b020486b7c59_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第九条（节选）　旗县区人民政府自然资源、农牧部门应当向苏木乡镇人民政府、街道办事处提供公布永久基本农田相关信息资料。
义务接收对象核对
-/
def check_e86f86c458f6_9 : Rule := ⟨"旗县区人民政府自然资源、农牧部门", .obligation, none, "苏木乡镇人民政府、街道办事处", "提供", "公布永久基本农田相关信息资料"⟩
theorem rule_e86f86c458f6_9 (e : Evidence) (c : Claim) :
    review check_e86f86c458f6_9 e c = .matched ↔ matchesRule check_e86f86c458f6_9 e c :=
  matches_iff check_e86f86c458f6_9 e c
example : tests check_e86f86c458f6_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十六条（节选）　在开发区内兴办企业及其他经济组织，必须向开发区管委会经济管理部门提出申请，
义务接收对象核对
-/
def check_5fef78e1f209_16 : Rule := ⟨"在开发区内兴办企业及其他经济组织，", .obligation, none, "开发区管委会经济管理部门", "提出", "申请"⟩
theorem rule_5fef78e1f209_16 (e : Evidence) (c : Claim) :
    review check_5fef78e1f209_16 e c = .matched ↔ matchesRule check_5fef78e1f209_16 e c :=
  matches_iff check_5fef78e1f209_16 e c
example : tests check_5fef78e1f209_16 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
