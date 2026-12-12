import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请常务委员会审议的时间。
并列行为核对
-/
def check_b6c931c2d55c_10 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请常务委员会审议的时间"⟩
theorem rule_b6c931c2d55c_10 (e : Evidence) :
    review check_b6c931c2d55c_10 e = .met ↔ fulfilled check_b6c931c2d55c_10 e :=
  met_iff check_b6c931c2d55c_10 e
example : tests check_b6c931c2d55c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十四条（节选）　立法规划应当具有指导性和可操作性，并保持其相对稳定。
并列行为核对
-/
def check_b6c931c2d55c_14 : Rule := ⟨"立法规划", "具有指导性和可操作性", .none, "保持其相对稳定"⟩
theorem rule_b6c931c2d55c_14 (e : Evidence) :
    review check_b6c931c2d55c_14 e = .met ↔ fulfilled check_b6c931c2d55c_14 e :=
  met_iff check_b6c931c2d55c_14 e
example : tests check_b6c931c2d55c_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十九条（节选）　起草地方性法规草案应当广泛听取有关机关、组织、市人大代表、政协委员等各方面意见，并按照有关规定，
并列行为核对
-/
def check_b6c931c2d55c_19 : Rule := ⟨"起草地方性法规草案", "广泛听取有关机关、组织、市人大代表、政协委员等各方面意见", .none, "按照有关规定"⟩
theorem rule_b6c931c2d55c_19 (e : Evidence) :
    review check_b6c931c2d55c_19 e = .met ↔ fulfilled check_b6c931c2d55c_19 e :=
  met_iff check_b6c931c2d55c_19 e
example : tests check_b6c931c2d55c_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十三条（节选）　向市人民代表大会提出地方性法规案，应当同时提交地方性法规草案文本及其说明，并提交必要的参阅资料。
并列行为核对
-/
def check_b6c931c2d55c_23 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提交地方性法规草案文本及其说明", .none, "提交必要的参阅资料"⟩
theorem rule_b6c931c2d55c_23 (e : Evidence) :
    review check_b6c931c2d55c_23 e = .met ↔ fulfilled check_b6c931c2d55c_23 e :=
  met_iff check_b6c931c2d55c_23 e
example : tests check_b6c931c2d55c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第五条（节选）　市、县（区）市容环境卫生主管部门应当对责任人进行业务指导并对其履行市容和环境卫生责任情况进行监督检查。
并列行为核对
-/
def check_76ff025e8a28_5 : Rule := ⟨"市、县（区）市容环境卫生主管部门", "对责任人进行业务指导", .none, "对其履行市容和环境卫生责任情况进行监督检查"⟩
theorem rule_76ff025e8a28_5 (e : Evidence) :
    review check_76ff025e8a28_5 e = .met ↔ fulfilled check_76ff025e8a28_5 e :=
  met_iff check_76ff025e8a28_5 e
example : tests check_76ff025e8a28_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十八条（节选）　单位、物业小区（物业服务企业）应当按照要求设置生活垃圾分类投放设施，并做到标识清楚、干净整洁、布局合理。
并列行为核对
-/
def check_76ff025e8a28_38 : Rule := ⟨"单位、物业小区（物业服务企业）", "按照要求设置生活垃圾分类投放设施", .none, "做到标识清楚、干净整洁、布局合理"⟩
theorem rule_76ff025e8a28_38 (e : Evidence) :
    review check_76ff025e8a28_38 e = .met ↔ fulfilled check_76ff025e8a28_38 e :=
  met_iff check_76ff025e8a28_38 e
example : tests check_76ff025e8a28_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第六条（节选）　新闻媒体应当开展文物保护法律法规和文物保护知识的宣传报道，并依法对危害文物安全、破坏文物的行为进行舆论监督。
并列依据核对
-/
def check_c754e6bd564d_6 : Rule := ⟨"新闻媒体", "开展文物保护法律法规和文物保护知识的宣传报道", .legalBasis "依法", "对危害文物安全、破坏文物的行为进行舆论监督"⟩
theorem rule_c754e6bd564d_6 (e : Evidence) :
    review check_c754e6bd564d_6 e = .met ↔ fulfilled check_c754e6bd564d_6 e :=
  met_iff check_c754e6bd564d_6 e
example : tests check_c754e6bd564d_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
