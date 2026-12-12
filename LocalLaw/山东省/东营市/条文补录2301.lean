import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当加大对国家机关、事业单位拖欠市场主体账款的清理力度，并通过预算管理、绩效考核、审计监督、责任追究、政务失信记录等措施，
并列行为核对
-/
def check_23826127f011_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加大对国家机关、事业单位拖欠市场主体账款的清理力度", .none, "通过预算管理、绩效考核、审计监督、责任追究、政务失信记录等措施"⟩
theorem rule_23826127f011_20 (e : Evidence) :
    review check_23826127f011_20 e = .met ↔ fulfilled check_23826127f011_20 e :=
  met_iff check_23826127f011_20 e
example : tests check_23826127f011_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第四条（节选）　市、县区人民政府和东营经济技术开发区管委会、东营港经济开发区管委会应当加强对养犬管理工作的领导，将养犬管理工作经费纳入财政预算，并建立养犬管理协调工作机制。
并列行为核对
-/
def check_9ef7b94ca5c5_4 : Rule := ⟨"市、县区人民政府和东营经济技术开发区管委会、东营港经济开发区管委会", "加强对养犬管理工作的领导，将养犬管理工作经费纳入财政预算", .none, "建立养犬管理协调工作机制"⟩
theorem rule_9ef7b94ca5c5_4 (e : Evidence) :
    review check_9ef7b94ca5c5_4 e = .met ↔ fulfilled check_9ef7b94ca5c5_4 e :=
  met_iff check_9ef7b94ca5c5_4 e
example : tests check_9ef7b94ca5c5_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三十一条（节选）　犬只收容救助留检场所对收容、救助的犬只应当采取必要的免疫、留检措施，并登记造册。
并列行为核对
-/
def check_9ef7b94ca5c5_31 : Rule := ⟨"犬只收容救助留检场所对收容、救助的犬只", "采取必要的免疫、留检措施", .none, "登记造册"⟩
theorem rule_9ef7b94ca5c5_31 (e : Evidence) :
    review check_9ef7b94ca5c5_31 e = .met ↔ fulfilled check_9ef7b94ca5c5_31 e :=
  met_iff check_9ef7b94ca5c5_31 e
example : tests check_9ef7b94ca5c5_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_797c8ad1598d_64 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_797c8ad1598d_64 (e : Evidence) :
    review check_797c8ad1598d_64 e = .met ↔ fulfilled check_797c8ad1598d_64 e :=
  met_iff check_797c8ad1598d_64 e
example : tests check_797c8ad1598d_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十七条（节选）　城市总体规划、县城总体规划、镇总体规划的组织编制机关，应当每两年组织规划编制单位、有关部门和专家，对规划实施情况进行评估，并采取论证会、听证会等方式征求意见，
并列行为核对
-/
def check_4a91a1a6dd0d_17 : Rule := ⟨"城市总体规划、县城总体规划、镇总体规划的组织编制机关，", "每两年组织规划编制单位、有关部门和专家，对规划实施情况进行评估", .none, "采取论证会、听证会等方式征求意见"⟩
theorem rule_4a91a1a6dd0d_17 (e : Evidence) :
    review check_4a91a1a6dd0d_17 e = .met ↔ fulfilled check_4a91a1a6dd0d_17 e :=
  met_iff check_4a91a1a6dd0d_17 e
example : tests check_4a91a1a6dd0d_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二十六条（节选）　以拍卖、招标等方式依法处置不动产的，负责处置的机构应当事先向城乡规划主管部门核实标的物所附着地块的相关规划要求，并在拍卖、招标等文件中予以明确。
并列行为核对
-/
def check_4a91a1a6dd0d_26 : Rule := ⟨"以拍卖、招标等方式依法处置不动产的，负责处置的机构", "事先向城乡规划主管部门核实标的物所附着地块的相关规划要求", .none, "在拍卖、招标等文件中予以明确"⟩
theorem rule_4a91a1a6dd0d_26 (e : Evidence) :
    review check_4a91a1a6dd0d_26 e = .met ↔ fulfilled check_4a91a1a6dd0d_26 e :=
  met_iff check_4a91a1a6dd0d_26 e
example : tests check_4a91a1a6dd0d_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十五条（节选）　码头、矿山、填埋场和消纳场应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_68710c08cc61_35 : Rule := ⟨"码头、矿山、填埋场和消纳场", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_68710c08cc61_35 (e : Evidence) :
    review check_68710c08cc61_35 e = .met ↔ fulfilled check_68710c08cc61_35 e :=
  met_iff check_68710c08cc61_35 e
example : tests check_68710c08cc61_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十七条（节选）　休闲船舶应当取得船舶检验机构核发的检验证书，并向海事管理机构申请船舶登记，
并列行为核对
-/
def check_2e3bed6c48d0_27 : Rule := ⟨"休闲船舶", "取得船舶检验机构核发的检验证书", .none, "向海事管理机构申请船舶登记"⟩
theorem rule_2e3bed6c48d0_27 (e : Evidence) :
    review check_2e3bed6c48d0_27 e = .met ↔ fulfilled check_2e3bed6c48d0_27 e :=
  met_iff check_2e3bed6c48d0_27 e
example : tests check_2e3bed6c48d0_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十八条（节选）　在休闲船舶上工作的船员，应当经过专业技术培训、考试和评估，取得海事管理机构签发的船员适任证书，并取得健康证明。
并列行为核对
-/
def check_2e3bed6c48d0_28 : Rule := ⟨"在休闲船舶上工作的船员，", "经过专业技术培训、考试和评估，取得海事管理机构签发的船员适任证书", .none, "取得健康证明"⟩
theorem rule_2e3bed6c48d0_28 (e : Evidence) :
    review check_2e3bed6c48d0_28 e = .met ↔ fulfilled check_2e3bed6c48d0_28 e :=
  met_iff check_2e3bed6c48d0_28 e
example : tests check_2e3bed6c48d0_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
