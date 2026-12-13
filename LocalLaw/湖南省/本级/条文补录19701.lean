import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十四条（节选）　在南岳衡山风景名胜区内从事下列活动应当经依法批准。
分句前提与独立义务核查
-/
def check_2190882a59d1_14 : Rule :=
  ⟨"本条适用范围与共同条件", "在南岳衡山风景名胜区内从事下列活动", "", "经依法批准", .duty⟩
theorem rule_2190882a59d1_14 (e : Evidence) :
    review check_2190882a59d1_14 e = outcome check_2190882a59d1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2190882a59d1_14.context = .yes ∧ e.party check_2190882a59d1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2190882a59d1_14.action = .yes ∧ qualification check_2190882a59d1_14 e = .yes :=
  review_iff check_2190882a59d1_14 e
example : tests check_2190882a59d1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十八条（节选）　土地监察人员应当忠于职守，秉公办事，严格执法，在办案中不得接受当事人及其代理人的宴请和礼物，不得索取或者收受贿赂，不得损害国家利益和社会公共利益。
分句前提与独立义务核查
-/
def check_5139f0d95453_28 : Rule :=
  ⟨"本条适用范围与共同条件", "土地监察人员", "", "忠于职守", .duty⟩
theorem rule_5139f0d95453_28 (e : Evidence) :
    review check_5139f0d95453_28 e = outcome check_5139f0d95453_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5139f0d95453_28.context = .yes ∧ e.party check_5139f0d95453_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5139f0d95453_28.action = .yes ∧ qualification check_5139f0d95453_28 e = .yes :=
  review_iff check_5139f0d95453_28 e
example : tests check_5139f0d95453_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第三十二条（节选）　存在权属争议的农村土地，应当在依法解决土地权属争议后方可发包。
分句前提与独立义务核查
-/
def check_48c22238d545_32 : Rule :=
  ⟨"存在权属争议的农村土地，", "本分句依上下文确定的适用主体", "", "在依法解决土地权属争议后方可发包", .duty⟩
theorem rule_48c22238d545_32 (e : Evidence) :
    review check_48c22238d545_32 e = outcome check_48c22238d545_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c22238d545_32.context = .yes ∧ e.party check_48c22238d545_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c22238d545_32.action = .yes ∧ qualification check_48c22238d545_32 e = .yes :=
  review_iff check_48c22238d545_32 e
example : tests check_48c22238d545_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二十三条（节选）　县级以上人民政府应当采取禁止或者限制开采、捕猎、采集等措施，保护与非物质文化遗产密切相关的珍稀矿产、动物和植物等自然资源。
分句前提与独立义务核查
-/
def check_026da5afed9f_23 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "采取禁止或者限制开采、捕猎、采集等措施", .duty⟩
theorem rule_026da5afed9f_23 (e : Evidence) :
    review check_026da5afed9f_23 e = outcome check_026da5afed9f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_026da5afed9f_23.context = .yes ∧ e.party check_026da5afed9f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_026da5afed9f_23.action = .yes ∧ qualification check_026da5afed9f_23 e = .yes :=
  review_iff check_026da5afed9f_23 e
example : tests check_026da5afed9f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十八条（节选）　勘察设计单位提交的勘察文件和设计文件，应当加盖单位资质专用章，并由单位法定代表人、技术负责人和项目负责人以及在本项目执业的执业资格人员签字。
分句前提与独立义务核查
-/
def check_3a45e4edce13_28 : Rule :=
  ⟨"勘察设计单位提交的勘察文件和设计文件，", "本分句依上下文确定的适用主体", "", "加盖单位资质专用章", .duty⟩
theorem rule_3a45e4edce13_28 (e : Evidence) :
    review check_3a45e4edce13_28 e = outcome check_3a45e4edce13_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a45e4edce13_28.context = .yes ∧ e.party check_3a45e4edce13_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a45e4edce13_28.action = .yes ∧ qualification check_3a45e4edce13_28 e = .yes :=
  review_iff check_3a45e4edce13_28 e
example : tests check_3a45e4edce13_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二十六条（节选）　湘江流域县级人民政府根据水环境保护的需要，可以规定在饮用水水源保护区内，采取禁止或者限制使用含磷洗涤剂、化肥、农药以及限制种植养殖等措施。
分句前提与独立选择许可核查
-/
def check_e44140fc931c_26 : Rule :=
  ⟨"湘江流域县级人民政府根据水环境保护的需要，", "本分句依上下文确定的适用主体", "", "规定在饮用水水源保护区内", .choice⟩
theorem rule_e44140fc931c_26 (e : Evidence) :
    review check_e44140fc931c_26 e = outcome check_e44140fc931c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e44140fc931c_26.context = .yes ∧ e.party check_e44140fc931c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e44140fc931c_26.action = .yes ∧ qualification check_e44140fc931c_26 e = .yes :=
  review_iff check_e44140fc931c_26 e
example : tests check_e44140fc931c_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十九条（节选）　对快递企业，邮政管理部门可以责令停业整顿直至吊销其快递业务经营许可证。
分句前提与独立选择许可核查
-/
def check_02f218506635_49 : Rule :=
  ⟨"对快递企业", "邮政管理部门", "", "责令停业整顿直至吊销其快递业务经营许可证", .choice⟩
theorem rule_02f218506635_49 (e : Evidence) :
    review check_02f218506635_49 e = outcome check_02f218506635_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_02f218506635_49.context = .yes ∧ e.party check_02f218506635_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02f218506635_49.action = .yes ∧ qualification check_02f218506635_49 e = .yes :=
  review_iff check_02f218506635_49 e
example : tests check_02f218506635_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十五条（节选）　长株潭城市群核心区所在地市人民政府应当根据禁止开发区、限制开发区的管治要求制定管理规定，明确责任主体、控制要求和具体管理措施，并在核心生态保护区设立保护标志。
分句前提与独立义务核查
-/
def check_e14b7212c4f1_15 : Rule :=
  ⟨"本条适用范围与共同条件", "长株潭城市群核心区所在地市人民政府", "", "根据禁止开发区、限制开发区的管治要求制定管理规定", .duty⟩
theorem rule_e14b7212c4f1_15 (e : Evidence) :
    review check_e14b7212c4f1_15 e = outcome check_e14b7212c4f1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e14b7212c4f1_15.context = .yes ∧ e.party check_e14b7212c4f1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e14b7212c4f1_15.action = .yes ∧ qualification check_e14b7212c4f1_15 e = .yes :=
  review_iff check_e14b7212c4f1_15 e
example : tests check_e14b7212c4f1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
