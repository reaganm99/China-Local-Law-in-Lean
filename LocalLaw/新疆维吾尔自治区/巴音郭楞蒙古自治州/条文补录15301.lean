import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第四条（节选）　乡（镇）人民政府应当做好农田防护林的保护和管理工作，村（居）民委员会协助做好相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7174ab8b42b3_4 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "", "做好农田防护林的保护和管理工作，村（居）民委员会协助做好相关工作", .duty⟩
theorem rule_7174ab8b42b3_4 (e : Evidence) :
    review check_7174ab8b42b3_4 e = outcome check_7174ab8b42b3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7174ab8b42b3_4.context = .yes ∧ e.party check_7174ab8b42b3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7174ab8b42b3_4.action = .yes ∧ qualification check_7174ab8b42b3_4 e = .yes :=
  review_iff check_7174ab8b42b3_4 e
example : tests check_7174ab8b42b3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第九条（节选）　各级人民政府应当加大农田防护林建设保护和更新改造资金投入，依法收取的森林植被恢复费优先用于农田防护林建设保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7174ab8b42b3_9 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加大农田防护林建设保护和更新改造资金投入，依法收取的森林植被恢复费优先用于农田防护林建设保护", .duty⟩
theorem rule_7174ab8b42b3_9 (e : Evidence) :
    review check_7174ab8b42b3_9 e = outcome check_7174ab8b42b3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7174ab8b42b3_9.context = .yes ∧ e.party check_7174ab8b42b3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7174ab8b42b3_9.action = .yes ∧ qualification check_7174ab8b42b3_9 e = .yes :=
  review_iff check_7174ab8b42b3_9 e
example : tests check_7174ab8b42b3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十一条（节选）　自治州、县（市）水利部门应当依据自治区农业用水定额，明确年度农田防护林用水配额，满足农田防护林用水需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7174ab8b42b3_11 : Rule :=
  ⟨"自治州、县（市）水利部门", "自治州、县（市）水利部门", "", "依据自治区农业用水定额，明确年度农田防护林用水配额，满足农田防护林用水需求", .duty⟩
theorem rule_7174ab8b42b3_11 (e : Evidence) :
    review check_7174ab8b42b3_11 e = outcome check_7174ab8b42b3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7174ab8b42b3_11.context = .yes ∧ e.party check_7174ab8b42b3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7174ab8b42b3_11.action = .yes ∧ qualification check_7174ab8b42b3_11 e = .yes :=
  review_iff check_7174ab8b42b3_11 e
example : tests check_7174ab8b42b3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十二条（节选）　县（市）人民政府应当加强农田防护林水利基础设施建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7174ab8b42b3_12 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "加强农田防护林水利基础设施建设", .duty⟩
theorem rule_7174ab8b42b3_12 (e : Evidence) :
    review check_7174ab8b42b3_12 e = outcome check_7174ab8b42b3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7174ab8b42b3_12.context = .yes ∧ e.party check_7174ab8b42b3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7174ab8b42b3_12.action = .yes ∧ qualification check_7174ab8b42b3_12 e = .yes :=
  review_iff check_7174ab8b42b3_12 e
example : tests check_7174ab8b42b3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十四条（节选）　采伐农田防护林应当按照有关规定在当年或者次年内完成更新造林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7174ab8b42b3_14 : Rule :=
  ⟨"采伐农田防护林", "本分句依上下文确定的适用主体", "", "按照有关规定在当年或者次年内完成更新造林", .duty⟩
theorem rule_7174ab8b42b3_14 (e : Evidence) :
    review check_7174ab8b42b3_14 e = outcome check_7174ab8b42b3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7174ab8b42b3_14.context = .yes ∧ e.party check_7174ab8b42b3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7174ab8b42b3_14.action = .yes ∧ qualification check_7174ab8b42b3_14 e = .yes :=
  review_iff check_7174ab8b42b3_14 e
example : tests check_7174ab8b42b3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第二条（节选）　物业服务人应当履行法律法规和物业服务合同规定的消防安全职责，及时劝阻和制止占用消防车通道、违法停放电动车、违规充电和其他妨碍居民住宅区消防安全的行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8c41892c174_2 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "履行法律法规和物业服务合同规定的消防安全职责，及时劝阻和制止占用消防车通道、违法停放电动车、违规充电和其他妨碍居民住宅区消防安全的行为", .duty⟩
theorem rule_e8c41892c174_2 (e : Evidence) :
    review check_e8c41892c174_2 e = outcome check_e8c41892c174_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8c41892c174_2.context = .yes ∧ e.party check_e8c41892c174_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8c41892c174_2.action = .yes ∧ qualification check_e8c41892c174_2 e = .yes :=
  review_iff check_e8c41892c174_2 e
example : tests check_e8c41892c174_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第三条（节选）　业主、物业使用人应当遵守消防法律法规，按照规划部门批准或者不动产权属证书载明的用途使用房屋，履行自用房屋、自用设备和场地的消防安全主体责任，安全用火用电用气；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8c41892c174_3 : Rule :=
  ⟨"业主、物业使用人", "本分句依上下文确定的适用主体", "", "遵守消防法律法规，按照规划部门批准或者不动产权属证书载明的用途使用房屋，履行自用房屋、自用设备和场地的消防安全主体责任，安全用火用电用气", .duty⟩
theorem rule_e8c41892c174_3 (e : Evidence) :
    review check_e8c41892c174_3 e = outcome check_e8c41892c174_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8c41892c174_3.context = .yes ∧ e.party check_e8c41892c174_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8c41892c174_3.action = .yes ∧ qualification check_e8c41892c174_3 e = .yes :=
  review_iff check_e8c41892c174_3 e
example : tests check_e8c41892c174_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十七条（节选）　销售的巴音布鲁克种羊应当符合种用标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07393a494025_17 : Rule :=
  ⟨"销售的巴音布鲁克种羊", "本分句依上下文确定的适用主体", "", "符合种用标准", .duty⟩
theorem rule_07393a494025_17 (e : Evidence) :
    review check_07393a494025_17 e = outcome check_07393a494025_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_07393a494025_17.context = .yes ∧ e.party check_07393a494025_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07393a494025_17.action = .yes ∧ qualification check_07393a494025_17 e = .yes :=
  review_iff check_07393a494025_17 e
example : tests check_07393a494025_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十七条（节选）　生产记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4649d597b744_17 : Rule :=
  ⟨"生产记录", "生产记录", "", "至少保存二年", .duty⟩
theorem rule_4649d597b744_17 (e : Evidence) :
    review check_4649d597b744_17 e = outcome check_4649d597b744_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4649d597b744_17.context = .yes ∧ e.party check_4649d597b744_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4649d597b744_17.action = .yes ∧ qualification check_4649d597b744_17 e = .yes :=
  review_iff check_4649d597b744_17 e
example : tests check_4649d597b744_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十八条（节选）　新建居民住宅使用管道燃气的，建设单位应当安装燃气泄漏报警切断装置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0fb7ef6d5ce_28 : Rule :=
  ⟨"新建居民住宅使用管道燃气的", "建设单位", "", "安装燃气泄漏报警切断装置", .duty⟩
theorem rule_c0fb7ef6d5ce_28 (e : Evidence) :
    review check_c0fb7ef6d5ce_28 e = outcome check_c0fb7ef6d5ce_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_28.context = .yes ∧ e.party check_c0fb7ef6d5ce_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_28.action = .yes ∧ qualification check_c0fb7ef6d5ce_28 e = .yes :=
  review_iff check_c0fb7ef6d5ce_28 e
example : tests check_c0fb7ef6d5ce_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十九条（节选）　燃气安全事故发生后，燃气经营者应当立即启动本单位燃气安全事故应急预案，组织抢险、抢修。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0fb7ef6d5ce_39 : Rule :=
  ⟨"燃气安全事故发生后", "燃气经营者", "立即", "启动本单位燃气安全事故应急预案，组织抢险、抢修", .duty⟩
theorem rule_c0fb7ef6d5ce_39 (e : Evidence) :
    review check_c0fb7ef6d5ce_39 e = outcome check_c0fb7ef6d5ce_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_39.context = .yes ∧ e.party check_c0fb7ef6d5ce_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_39.action = .yes ∧ qualification check_c0fb7ef6d5ce_39 e = .yes :=
  review_iff check_c0fb7ef6d5ce_39 e
example : tests check_c0fb7ef6d5ce_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十二条（节选）　物业管理区域内共用部位、共用设施设备存在安全隐患时，物业服务企业应当设置相应的警示标志，采取具体防范措施，并及时向业主委员会和有关行政主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7544b42e8e33_32 : Rule :=
  ⟨"物业管理区域内共用部位、共用设施设备存在安全隐患时", "物业服务企业", "", "设置相应的警示标志，采取具体防范措施，并及时向业主委员会和有关行政主管部门报告", .duty⟩
theorem rule_7544b42e8e33_32 (e : Evidence) :
    review check_7544b42e8e33_32 e = outcome check_7544b42e8e33_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7544b42e8e33_32.context = .yes ∧ e.party check_7544b42e8e33_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7544b42e8e33_32.action = .yes ∧ qualification check_7544b42e8e33_32 e = .yes :=
  review_iff check_7544b42e8e33_32 e
example : tests check_7544b42e8e33_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十七条（节选）　红枣种植应当按照国家有关规定使用农药、肥料等农业投入品，遵循科学、安全、高效的原则，防止影响红枣品质和污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81d2a4ff27d0_17 : Rule :=
  ⟨"红枣种植", "本分句依上下文确定的适用主体", "", "按照国家有关规定使用农药、肥料等农业投入品，遵循科学、安全、高效的原则，防止影响红枣品质和污染环境", .duty⟩
theorem rule_81d2a4ff27d0_17 (e : Evidence) :
    review check_81d2a4ff27d0_17 e = outcome check_81d2a4ff27d0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_17.context = .yes ∧ e.party check_81d2a4ff27d0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_17.action = .yes ∧ qualification check_81d2a4ff27d0_17 e = .yes :=
  review_iff check_81d2a4ff27d0_17 e
example : tests check_81d2a4ff27d0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十条（节选）　红枣生产记录保存期限不得少于二年。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81d2a4ff27d0_20 : Rule :=
  ⟨"红枣生产记录保存期限", "本分句依上下文确定的适用主体", "", "少于二年", .ban⟩
theorem rule_81d2a4ff27d0_20 (e : Evidence) :
    review check_81d2a4ff27d0_20 e = outcome check_81d2a4ff27d0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_20.context = .yes ∧ e.party check_81d2a4ff27d0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_20.action = .yes ∧ qualification check_81d2a4ff27d0_20 e = .yes :=
  review_iff check_81d2a4ff27d0_20 e
example : tests check_81d2a4ff27d0_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十九条（节选）　红枣产业有关部门应当对红枣及其产品定期抽样检验，并依据有关规定向社会公布检验结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81d2a4ff27d0_29 : Rule :=
  ⟨"红枣产业有关部门", "红枣产业有关部门", "", "对红枣及其产品定期抽样检验，并依据有关规定向社会公布检验结果", .duty⟩
theorem rule_81d2a4ff27d0_29 (e : Evidence) :
    review check_81d2a4ff27d0_29 e = outcome check_81d2a4ff27d0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d2a4ff27d0_29.context = .yes ∧ e.party check_81d2a4ff27d0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d2a4ff27d0_29.action = .yes ∧ qualification check_81d2a4ff27d0_29 e = .yes :=
  review_iff check_81d2a4ff27d0_29 e
example : tests check_81d2a4ff27d0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十条（节选）　市人民政府应当通过组织建设、购买服务或者其他方式，提供犬只收容、无害化处理场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abde26052107_30 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "通过组织建设、购买服务或者其他方式，提供犬只收容、无害化处理场所", .duty⟩
theorem rule_abde26052107_30 (e : Evidence) :
    review check_abde26052107_30 e = outcome check_abde26052107_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_abde26052107_30.context = .yes ∧ e.party check_abde26052107_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abde26052107_30.action = .yes ∧ qualification check_abde26052107_30 e = .yes :=
  review_iff check_abde26052107_30 e
example : tests check_abde26052107_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十条（节选）　流域内县级人民政府和兵团第二师各团镇应当在草原生态脆弱区、森林资源集中分布区、珍稀濒危野生动植物集中分布区，采取划区休牧轮牧、封山禁牧、天然林保护等重点工程治理措施，保护生物多样性，修复生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_573fad5025a7_20 : Rule :=
  ⟨"流域内县级人民政府和兵团第二师各团镇", "本分句依上下文确定的适用主体", "", "在草原生态脆弱区、森林资源集中分布区、珍稀濒危野生动植物集中分布区，采取划区休牧轮牧、封山禁牧、天然林保护等重点工程治理措施，保护生物多样性，修复生态系统", .duty⟩
theorem rule_573fad5025a7_20 (e : Evidence) :
    review check_573fad5025a7_20 e = outcome check_573fad5025a7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_20.context = .yes ∧ e.party check_573fad5025a7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_20.action = .yes ∧ qualification check_573fad5025a7_20 e = .yes :=
  review_iff check_573fad5025a7_20 e
example : tests check_573fad5025a7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十一条（节选）　流域内县级人民政府和兵团第二师各团镇应当依法加强珍贵、濒危野生动植物保护和管理，采取措施减少珍稀、濒危野生动植物主要生息繁衍场所的人为活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_573fad5025a7_21 : Rule :=
  ⟨"流域内县级人民政府和兵团第二师各团镇", "本分句依上下文确定的适用主体", "依法", "加强珍贵、濒危野生动植物保护和管理，采取措施减少珍稀、濒危野生动植物主要生息繁衍场所的人为活动", .duty⟩
theorem rule_573fad5025a7_21 (e : Evidence) :
    review check_573fad5025a7_21 e = outcome check_573fad5025a7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_21.context = .yes ∧ e.party check_573fad5025a7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_21.action = .yes ∧ qualification check_573fad5025a7_21 e = .yes :=
  review_iff check_573fad5025a7_21 e
example : tests check_573fad5025a7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
