import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十六条（节选）　有关部门或单位不及时查处的，老龄委员会办公室可以向其上级主管部门提出意见，
可选程序对象核对
-/
def check_a7c6648bb08a_26 : Rule := ⟨"有关部门或单位不及时查处的，老龄委员会办公室", .permission, none, "其上级主管部门", "提出", "意见"⟩
theorem rule_a7c6648bb08a_26 (e : Evidence) (c : Claim) :
    review check_a7c6648bb08a_26 e c = .matched ↔ matchesRule check_a7c6648bb08a_26 e c :=
  matches_iff check_a7c6648bb08a_26 e c
example : tests check_a7c6648bb08a_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_c6e29f0666d5_14 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_c6e29f0666d5_14 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_14 e c = .matched ↔ matchesRule check_c6e29f0666d5_14 e c :=
  matches_iff check_c6e29f0666d5_14 e c
example : tests check_c6e29f0666d5_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十七条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_c6e29f0666d5_27 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_c6e29f0666d5_27 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_27 e c = .matched ↔ matchesRule check_c6e29f0666d5_27 e c :=
  matches_iff check_c6e29f0666d5_27 e c
example : tests check_c6e29f0666d5_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十六条（节选）　需要用热的单位和居民，应当向供热单位申请办理用热手续。
义务接收对象核对
-/
def check_85792f03d51e_26 : Rule := ⟨"需要用热的单位和居民，", .obligation, none, "供热单位", "申请", "办理用热手续"⟩
theorem rule_85792f03d51e_26 (e : Evidence) (c : Claim) :
    review check_85792f03d51e_26 e c = .matched ↔ matchesRule check_85792f03d51e_26 e c :=
  matches_iff check_85792f03d51e_26 e c
example : tests check_85792f03d51e_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十七条（节选）　在城市排水设施覆盖范围内，从事工业、建筑、餐饮、医疗等活动的企事业单位、个体工商户需要向城市排水设施排放污水的，应当向市政设施主管部门申请取得污水排入排水管网许可证。
义务接收对象核对
-/
def check_1d68ba7b3e30_57 : Rule := ⟨"在城市排水设施覆盖范围内，从事工业、建筑、餐饮、医疗等活动的企事业单位、个体工商户需要向城市排水设施排放污水的，", .obligation, none, "市政设施主管部门", "申请", "取得污水排入排水管网许可证"⟩
theorem rule_1d68ba7b3e30_57 (e : Evidence) (c : Claim) :
    review check_1d68ba7b3e30_57 e c = .matched ↔ matchesRule check_1d68ba7b3e30_57 e c :=
  matches_iff check_1d68ba7b3e30_57 e c
example : tests check_1d68ba7b3e30_57 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十四条（节选）　经考古勘探、发掘有重要发现，市文物行政主管部门认为需要原址保护的，应当向市规划行政主管部门提出书面意见，
义务接收对象核对
-/
def check_6c4074b13540_24 : Rule := ⟨"经考古勘探、发掘有重要发现，市文物行政主管部门认为需要原址保护的，", .obligation, none, "市规划行政主管部门", "提出", "书面意见"⟩
theorem rule_6c4074b13540_24 (e : Evidence) (c : Claim) :
    review check_6c4074b13540_24 e c = .matched ↔ matchesRule check_6c4074b13540_24 e c :=
  matches_iff check_6c4074b13540_24 e c
example : tests check_6c4074b13540_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
