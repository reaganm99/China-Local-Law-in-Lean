import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十四条（节选）　监察委员会、人民法院、人民检察院等有权机关依法查询、复制与调查处理事项有关的不动产登记资料的，应当提供本单位出具的协助查询材料、工作人员的工作证件等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_adf5ac18c003_64 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院等有权机关依法查询、复制与调查处理事项有关的不动产登记资料的，", "本分句依上下文确定的适用主体", "", "提供本单位出具的协助查询材料、工作人员的工作证件等", .duty⟩
theorem rule_adf5ac18c003_64 (e : Evidence) :
    review check_adf5ac18c003_64 e = outcome check_adf5ac18c003_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_64.context = .yes ∧ e.party check_adf5ac18c003_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_64.action = .yes ∧ qualification check_adf5ac18c003_64 e = .yes :=
  review_iff check_adf5ac18c003_64 e
example : tests check_adf5ac18c003_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十条（节选）　小型、微型企业等规模较小的生产经营单位可以针对本单位生产经营特点制定包括前款规定内容的综合性安全生产管理制度。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f1138a69e6d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "小型、微型企业等规模较小的生产经营单位", "", "针对本单位生产经营特点制定包括前款规定内容的综合性安全生产管理制度", .choice⟩
theorem rule_3f1138a69e6d_10 (e : Evidence) :
    review check_3f1138a69e6d_10 e = outcome check_3f1138a69e6d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_10.context = .yes ∧ e.party check_3f1138a69e6d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_10.action = .yes ∧ qualification check_3f1138a69e6d_10 e = .yes :=
  review_iff check_3f1138a69e6d_10 e
example : tests check_3f1138a69e6d_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十九条（节选）　举行集会、游行、示威应当按照主管机关许可的目的、方式、标语、口号、起止时间、行进路线及其他事项和平地进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5dd9a29fb18_19 : Rule :=
  ⟨"举行集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照主管机关许可的目的、方式、标语、口号、起止时间、行进路线及其他事项和平地进行", .duty⟩
theorem rule_f5dd9a29fb18_19 (e : Evidence) :
    review check_f5dd9a29fb18_19 e = outcome check_f5dd9a29fb18_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5dd9a29fb18_19.context = .yes ∧ e.party check_f5dd9a29fb18_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5dd9a29fb18_19.action = .yes ∧ qualification check_f5dd9a29fb18_19 e = .yes :=
  review_iff check_f5dd9a29fb18_19 e
example : tests check_f5dd9a29fb18_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十四条（节选）　工会对违反劳动法律、法规，侵犯劳动者合法权益的行为，可以通过新闻媒体进行披露和批评。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1537a836cdbf_14 : Rule :=
  ⟨"工会对违反劳动法律、法规，侵犯劳动者合法权益的行为，", "本分句依上下文确定的适用主体", "", "通过新闻媒体进行披露和批评", .choice⟩
theorem rule_1537a836cdbf_14 (e : Evidence) :
    review check_1537a836cdbf_14 e = outcome check_1537a836cdbf_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1537a836cdbf_14.context = .yes ∧ e.party check_1537a836cdbf_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1537a836cdbf_14.action = .yes ∧ qualification check_1537a836cdbf_14 e = .yes :=
  review_iff check_1537a836cdbf_14 e
example : tests check_1537a836cdbf_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第三十九条（节选）　施工作业人员依法享有劳动保护的权利，有权拒绝违章指挥和强令冒险作业，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ba9e1a2068c9_39 : Rule :=
  ⟨"施工作业人员依法享有劳动保护的权利，", "本分句依上下文确定的适用主体", "", "拒绝违章指挥和强令冒险作业", .right⟩
theorem rule_ba9e1a2068c9_39 (e : Evidence) :
    review check_ba9e1a2068c9_39 e = outcome check_ba9e1a2068c9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9e1a2068c9_39.context = .yes ∧ e.party check_ba9e1a2068c9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9e1a2068c9_39.action = .yes ∧ qualification check_ba9e1a2068c9_39 e = .yes :=
  review_iff check_ba9e1a2068c9_39 e
example : tests check_ba9e1a2068c9_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十五条（节选）　前款规定的场所确需动火作业的，应当按照单位的动火作业安全制度事先办理手续，将动火作业的区域与使用、营业区域进行防火分隔，严格在防火分隔区域内进行动火作业，并加强消防安全现场监管。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93335003cc38_35 : Rule :=
  ⟨"前款规定的场所确需动火作业的，", "本分句依上下文确定的适用主体", "", "按照单位的动火作业安全制度事先办理手续，将动火作业的区域与使用、营业区域进行防火分隔，严格在防火分隔区域内进行动火作业，并加强消防安全现场监管", .duty⟩
theorem rule_93335003cc38_35 (e : Evidence) :
    review check_93335003cc38_35 e = outcome check_93335003cc38_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_35.context = .yes ∧ e.party check_93335003cc38_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_35.action = .yes ∧ qualification check_93335003cc38_35 e = .yes :=
  review_iff check_93335003cc38_35 e
example : tests check_93335003cc38_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五十四条（节选）　单位和个人发现违反生活垃圾分类管理规定的行为，有权向环境卫生行政管理部门或者城市管理综合行政执法部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e42d22ba14c_54 : Rule :=
  ⟨"单位和个人发现违反生活垃圾分类管理规定的行为，", "本分句依上下文确定的适用主体", "", "向环境卫生行政管理部门或者城市管理综合行政执法部门举报", .right⟩
theorem rule_9e42d22ba14c_54 (e : Evidence) :
    review check_9e42d22ba14c_54 e = outcome check_9e42d22ba14c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e42d22ba14c_54.context = .yes ∧ e.party check_9e42d22ba14c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e42d22ba14c_54.action = .yes ∧ qualification check_9e42d22ba14c_54 e = .yes :=
  review_iff check_9e42d22ba14c_54 e
example : tests check_9e42d22ba14c_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十四条（节选）　社区戒毒康复人员可以自愿与戒毒康复场所签订协议，到戒毒康复场所参加康复治疗、就业培训等活动。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53e35a4c877b_24 : Rule :=
  ⟨"本条适用范围与共同条件", "社区戒毒康复人员", "自愿", "与戒毒康复场所签订协议，到戒毒康复场所参加康复治疗、就业培训等活动", .choice⟩
theorem rule_53e35a4c877b_24 (e : Evidence) :
    review check_53e35a4c877b_24 e = outcome check_53e35a4c877b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e35a4c877b_24.context = .yes ∧ e.party check_53e35a4c877b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e35a4c877b_24.action = .yes ∧ qualification check_53e35a4c877b_24 e = .yes :=
  review_iff check_53e35a4c877b_24 e
example : tests check_53e35a4c877b_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
