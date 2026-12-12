import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十七条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_8e9648ee3ad4_17 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_8e9648ee3ad4_17 (e : Evidence) (c : Claim) :
    review check_8e9648ee3ad4_17 e c = .matched ↔ matchesRule check_8e9648ee3ad4_17 e c :=
  matches_iff check_8e9648ee3ad4_17 e c
example : tests check_8e9648ee3ad4_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十九条（节选）　省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_98c09cfc92aa_29 : Rule := ⟨"省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府，", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_98c09cfc92aa_29 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_29 e c = .matched ↔ matchesRule check_98c09cfc92aa_29 e c :=
  matches_iff check_98c09cfc92aa_29 e c
example : tests check_98c09cfc92aa_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十二条（节选）　省人民代表大会每年第一季度举行会议期间，省人民政府应当向会议提出关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_98c09cfc92aa_42 : Rule := ⟨"省人民代表大会每年第一季度举行会议期间，省人民政府", .obligation, none, "会议", "提出", "关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_98c09cfc92aa_42 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_42 e c = .matched ↔ matchesRule check_98c09cfc92aa_42 e c :=
  matches_iff check_98c09cfc92aa_42 e c
example : tests check_98c09cfc92aa_42 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十四条（节选）　省人民代表大会财政经济委员会对关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案进行审查后，应当向主席团提出审查结果报告，
义务接收对象核对
-/
def check_98c09cfc92aa_44 : Rule := ⟨"省人民代表大会财政经济委员会对关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案进行审查后，", .obligation, none, "主席团", "提出", "审查结果报告"⟩
theorem rule_98c09cfc92aa_44 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_44 e c = .matched ↔ matchesRule check_98c09cfc92aa_44 e c :=
  matches_iff check_98c09cfc92aa_44 e c
example : tests check_98c09cfc92aa_44 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十六条（节选）　代表团对议案和有关报告进行审议的时候，代表可以向有关国家机关提出询问。
可选程序对象核对
-/
def check_98c09cfc92aa_56 : Rule := ⟨"代表团对议案和有关报告进行审议的时候，代表", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_98c09cfc92aa_56 (e : Evidence) (c : Claim) :
    review check_98c09cfc92aa_56 e c = .matched ↔ matchesRule check_98c09cfc92aa_56 e c :=
  matches_iff check_98c09cfc92aa_56 e c
example : tests check_98c09cfc92aa_56 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十七条（节选）　财政资金设立的研究开发机构、高等院校的职务科技成果完成人、参加人，在不变更职务科技成果权属的前提下，可以向本单位提出转化该职务科技成果的申请，
可选程序对象核对
-/
def check_cbe903034ad2_17 : Rule := ⟨"财政资金设立的研究开发机构、高等院校的职务科技成果完成人、参加人，在不变更职务科技成果权属的前提下，", .permission, none, "本单位", "提出", "转化该职务科技成果的申请"⟩
theorem rule_cbe903034ad2_17 (e : Evidence) (c : Claim) :
    review check_cbe903034ad2_17 e c = .matched ↔ matchesRule check_cbe903034ad2_17 e c :=
  matches_iff check_cbe903034ad2_17 e c
example : tests check_cbe903034ad2_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第三十四条（节选）　诉讼活动中，当事人对司法鉴定意见有异议的，可以向办案机关申请重新鉴定，
可选程序对象核对
-/
def check_7c4598d5db53_34 : Rule := ⟨"诉讼活动中，当事人对司法鉴定意见有异议的，", .permission, none, "办案机关", "申请", "重新鉴定"⟩
theorem rule_7c4598d5db53_34 (e : Evidence) (c : Claim) :
    review check_7c4598d5db53_34 e c = .matched ↔ matchesRule check_7c4598d5db53_34 e c :=
  matches_iff check_7c4598d5db53_34 e c
example : tests check_7c4598d5db53_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十一条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向土地所在地的县级人民政府自然资源主管部门提出申请，
义务接收对象核对
-/
def check_8fb18be3bb51_21 : Rule := ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，", .obligation, none, "土地所在地的县级人民政府自然资源主管部门", "提出", "申请"⟩
theorem rule_8fb18be3bb51_21 (e : Evidence) (c : Claim) :
    review check_8fb18be3bb51_21 e c = .matched ↔ matchesRule check_8fb18be3bb51_21 e c :=
  matches_iff check_8fb18be3bb51_21 e c
example : tests check_8fb18be3bb51_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六条（节选）　省人民代表大会主席团（以下简称主席团）可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_3f94a88eb82f_6 : Rule := ⟨"省人民代表大会主席团（以下简称主席团）", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_3f94a88eb82f_6 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_6 e c = .matched ↔ matchesRule check_3f94a88eb82f_6 e c :=
  matches_iff check_3f94a88eb82f_6 e c
example : tests check_3f94a88eb82f_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十八条（节选）　省人民代表大会常务委员会主任会议（以下简称主任会议）可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_3f94a88eb82f_18 : Rule := ⟨"省人民代表大会常务委员会主任会议（以下简称主任会议）", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_3f94a88eb82f_18 (e : Evidence) (c : Claim) :
    review check_3f94a88eb82f_18 e c = .matched ↔ matchesRule check_3f94a88eb82f_18 e c :=
  matches_iff check_3f94a88eb82f_18 e c
example : tests check_3f94a88eb82f_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十四条（节选）　在乡、村寨规划区内进行农村村民住宅建设的，应当向村民委员会提出建房申请，
义务接收对象核对
-/
def check_92bb440979f4_34 : Rule := ⟨"在乡、村寨规划区内进行农村村民住宅建设的，", .obligation, none, "村民委员会", "提出", "建房申请"⟩
theorem rule_92bb440979f4_34 (e : Evidence) (c : Claim) :
    review check_92bb440979f4_34 e c = .matched ↔ matchesRule check_92bb440979f4_34 e c :=
  matches_iff check_92bb440979f4_34 e c
example : tests check_92bb440979f4_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第八条（节选）　具有重大历史、艺术、科学价值的不可移动文物，应当向国务院文物行政主管部门推荐为全国重点文物保护单位。
义务接收对象核对
-/
def check_75e862d2e613_8 : Rule := ⟨"具有重大历史、艺术、科学价值的不可移动文物，", .obligation, none, "国务院文物行政主管部门", "推荐", "为全国重点文物保护单位"⟩
theorem rule_75e862d2e613_8 (e : Evidence) (c : Claim) :
    review check_75e862d2e613_8 e c = .matched ↔ matchesRule check_75e862d2e613_8 e c :=
  matches_iff check_75e862d2e613_8 e c
example : tests check_75e862d2e613_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十七条（节选）　民营经济组织及其经营者对生产经营活动是否违法，以及国家机关实施的强制措施存在异议的，可以依法向有关机关反映情况、申诉，
可选程序对象核对
-/
def check_8717252db81a_57 : Rule := ⟨"民营经济组织及其经营者对生产经营活动是否违法，以及国家机关实施的强制措施存在异议的，", .permission, some "依法", "有关机关", "反映", "情况、申诉"⟩
theorem rule_8717252db81a_57 (e : Evidence) (c : Claim) :
    review check_8717252db81a_57 e c = .matched ↔ matchesRule check_8717252db81a_57 e c :=
  matches_iff check_8717252db81a_57 e c
example : tests check_8717252db81a_57 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十七条（节选）　科协对侵害科技工作者合法权益的行为，应当向有关部门和单位反映。
义务接收对象核对
-/
def check_bd5939e331e1_17 : Rule := ⟨"科协对侵害科技工作者合法权益的行为，", .obligation, none, "有关部门和单位", "反映", ""⟩
theorem rule_bd5939e331e1_17 (e : Evidence) (c : Claim) :
    review check_bd5939e331e1_17 e c = .matched ↔ matchesRule check_bd5939e331e1_17 e c :=
  matches_iff check_bd5939e331e1_17 e c
example : tests check_bd5939e331e1_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
