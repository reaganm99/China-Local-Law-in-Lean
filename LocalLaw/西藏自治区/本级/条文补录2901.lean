import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第八条（节选）　人大地区工作委员会对地区行政公署、地区中级人民法院、地区检察分院工作中的重大问题，应当向自治区人民代表大会常务委员会主任会议提出提请自治区人民代表大会常务委员会审议的建议。
义务接收对象核对
-/
def check_0e96f363da99_8 : Rule := ⟨"人大地区工作委员会对地区行政公署、地区中级人民法院、地区检察分院工作中的重大问题，", .obligation, none, "自治区人民代表大会常务委员会主任会议", "提出", "提请自治区人民代表大会常务委员会审议的建议"⟩
theorem rule_0e96f363da99_8 (e : Evidence) (c : Claim) :
    review check_0e96f363da99_8 e c = .matched ↔ matchesRule check_0e96f363da99_8 e c :=
  matches_iff check_0e96f363da99_8 e c
example : tests check_0e96f363da99_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第六条（节选）　自治区人民代表大会常务委员会主任会议、自治区人民代表大会各专门委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院，可以向自治区人民代表大会常务委员会提出有关重大事项的议案。
可选程序对象核对
-/
def check_b64dcdc4c1c4_6 : Rule := ⟨"自治区人民代表大会常务委员会主任会议、自治区人民代表大会各专门委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院，", .permission, none, "自治区人民代表大会常务委员会", "提出", "有关重大事项的议案"⟩
theorem rule_b64dcdc4c1c4_6 (e : Evidence) (c : Claim) :
    review check_b64dcdc4c1c4_6 e c = .matched ↔ matchesRule check_b64dcdc4c1c4_6 e c :=
  matches_iff check_b64dcdc4c1c4_6 e c
example : tests check_b64dcdc4c1c4_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十六条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_e0f536742ce6_26 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_e0f536742ce6_26 (e : Evidence) (c : Claim) :
    review check_e0f536742ce6_26 e c = .matched ↔ matchesRule check_e0f536742ce6_26 e c :=
  matches_iff check_e0f536742ce6_26 e c
example : tests check_e0f536742ce6_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十四条（节选）　大会闭会期间，可以向自治区人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_e0f536742ce6_44 : Rule := ⟨"大会闭会期间，", .permission, none, "自治区人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_e0f536742ce6_44 (e : Evidence) (c : Claim) :
    review check_e0f536742ce6_44 e c = .matched ↔ matchesRule check_e0f536742ce6_44 e c :=
  matches_iff check_e0f536742ce6_44 e c
example : tests check_e0f536742ce6_44 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十九条（节选）　当事人可以向人民调解组织申请调解，
可选程序对象核对
-/
def check_396b79cd5006_29 : Rule := ⟨"当事人", .permission, none, "人民调解组织", "申请", "调解"⟩
theorem rule_396b79cd5006_29 (e : Evidence) (c : Claim) :
    review check_396b79cd5006_29 e c = .matched ↔ matchesRule check_396b79cd5006_29 e c :=
  matches_iff check_396b79cd5006_29 e c
example : tests check_396b79cd5006_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十一条（节选）　人大常委会办事机构负责对报送的规范性文件进行审查，发现与宪法、法律、法规和人民代表大会及其常务委员会的决议、决定相抵触的内容，应当向常委会或主任会议报告，
义务接收对象核对
-/
def check_89497bbd3ef3_11 : Rule := ⟨"人大常委会办事机构负责对报送的规范性文件进行审查，发现与宪法、法律、法规和人民代表大会及其常务委员会的决议、决定相抵触的内容，", .obligation, none, "常委会或主任会议", "报告", ""⟩
theorem rule_89497bbd3ef3_11 (e : Evidence) (c : Claim) :
    review check_89497bbd3ef3_11 e c = .matched ↔ matchesRule check_89497bbd3ef3_11 e c :=
  matches_iff check_89497bbd3ef3_11 e c
example : tests check_89497bbd3ef3_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十五条（节选）　自治区各级人民代表大会常务委员会审议议案时，委员可以向有关国家机关提出询问，
可选程序对象核对
-/
def check_89497bbd3ef3_15 : Rule := ⟨"自治区各级人民代表大会常务委员会审议议案时，委员", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_89497bbd3ef3_15 (e : Evidence) (c : Claim) :
    review check_89497bbd3ef3_15 e c = .matched ↔ matchesRule check_89497bbd3ef3_15 e c :=
  matches_iff check_89497bbd3ef3_15 e c
example : tests check_89497bbd3ef3_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十二条（节选）　在国土空间规划确定的土地开垦区内，开发未确定使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向土地所在地的县（区、市）人民政府自然资源主管部门提出申请，
义务接收对象核对
-/
def check_b0e19c782bc7_22 : Rule := ⟨"在国土空间规划确定的土地开垦区内，开发未确定使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，", .obligation, none, "土地所在地的县（区、市）人民政府自然资源主管部门", "提出", "申请"⟩
theorem rule_b0e19c782bc7_22 (e : Evidence) (c : Claim) :
    review check_b0e19c782bc7_22 e c = .matched ↔ matchesRule check_b0e19c782bc7_22 e c :=
  matches_iff check_b0e19c782bc7_22 e c
example : tests check_b0e19c782bc7_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第九条（节选）　从事水产养殖生产的单位或个人，使用全民所有水域、滩涂的，应当向县级以上人民政府渔业行政主管部门提出申请，
义务接收对象核对
-/
def check_aa2f8c3a4e9c_9 : Rule := ⟨"从事水产养殖生产的单位或个人，使用全民所有水域、滩涂的，", .obligation, none, "县级以上人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_aa2f8c3a4e9c_9 (e : Evidence) (c : Claim) :
    review check_aa2f8c3a4e9c_9 e c = .matched ↔ matchesRule check_aa2f8c3a4e9c_9 e c :=
  matches_iff check_aa2f8c3a4e9c_9 e c
example : tests check_aa2f8c3a4e9c_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十九条（节选）　在草原上采挖冬虫夏草等名贵药用植物，对草原植被造成损害的，应当向当地人民政府缴纳草原植被恢复费。
义务接收对象核对
-/
def check_8d22e6f31869_39 : Rule := ⟨"在草原上采挖冬虫夏草等名贵药用植物，对草原植被造成损害的，", .obligation, none, "当地人民政府", "缴纳", "草原植被恢复费"⟩
theorem rule_8d22e6f31869_39 (e : Evidence) (c : Claim) :
    review check_8d22e6f31869_39 e c = .matched ↔ matchesRule check_8d22e6f31869_39 e c :=
  matches_iff check_8d22e6f31869_39 e c
example : tests check_8d22e6f31869_39 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十九条（节选）　自治区人民代表大会主席团可以向自治区人民代表大会提出法规案，
可选程序对象核对
-/
def check_53969ad9ee78_19 : Rule := ⟨"自治区人民代表大会主席团", .permission, none, "自治区人民代表大会", "提出", "法规案"⟩
theorem rule_53969ad9ee78_19 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_19 e c = .matched ↔ matchesRule check_53969ad9ee78_19 e c :=
  matches_iff check_53969ad9ee78_19 e c
example : tests check_53969ad9ee78_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十一条（节选）　自治区人民代表大会常务委员会主任会议可以向自治区人民代表大会常务委员会提出法规案，
可选程序对象核对
-/
def check_53969ad9ee78_31 : Rule := ⟨"自治区人民代表大会常务委员会主任会议", .permission, none, "自治区人民代表大会常务委员会", "提出", "法规案"⟩
theorem rule_53969ad9ee78_31 (e : Evidence) (c : Claim) :
    review check_53969ad9ee78_31 e c = .matched ↔ matchesRule check_53969ad9ee78_31 e c :=
  matches_iff check_53969ad9ee78_31 e c
example : tests check_53969ad9ee78_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
