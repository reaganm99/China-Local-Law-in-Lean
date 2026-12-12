import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十四条（节选）　向常务委员会提出的地方性法规案，应当同时提出法规草案文本及说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a4c7a87c16d3_34 : Rule := ⟨"向常务委员会提出的地方性法规案，", "同时提出法规草案文本及说明", .none, "提供必要的参阅资料"⟩
theorem rule_a4c7a87c16d3_34 (e : Evidence) :
    review check_a4c7a87c16d3_34 e = .met ↔ fulfilled check_a4c7a87c16d3_34 e :=
  met_iff check_a4c7a87c16d3_34 e
example : tests check_a4c7a87c16d3_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十三条（节选）　法制委员会、有关专门委员会审议地方性法规案时，应当召开全体会议审议并听取各方面的意见，
并列行为核对
-/
def check_a4c7a87c16d3_43 : Rule := ⟨"法制委员会、有关专门委员会审议地方性法规案时，", "召开全体会议审议", .none, "听取各方面的意见"⟩
theorem rule_a4c7a87c16d3_43 (e : Evidence) :
    review check_a4c7a87c16d3_43 e = .met ↔ fulfilled check_a4c7a87c16d3_43 e :=
  met_iff check_a4c7a87c16d3_43 e
example : tests check_a4c7a87c16d3_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第九条（节选）　房地产开发企业应当在项目开工前，到项目所在地住房和城乡建设行政主管部门领取《房地产开发项目手册》，并将建设项目实施阶段的主要事项和相关管理部门、机构对项目的审查、批准、处理、处罚意见等记录在《房地产开发项目手册》中，
并列行为核对
-/
def check_40da93d32d88_9 : Rule := ⟨"房地产开发企业", "在项目开工前，到项目所在地住房和城乡建设行政主管部门领取《房地产开发项目手册》", .none, "将建设项目实施阶段的主要事项和相关管理部门、机构对项目的审查、批准、处理、处罚意见等记录在《房地产开发项目手册》中"⟩
theorem rule_40da93d32d88_9 (e : Evidence) :
    review check_40da93d32d88_9 e = .met ↔ fulfilled check_40da93d32d88_9 e :=
  met_iff check_40da93d32d88_9 e
example : tests check_40da93d32d88_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第二十四条（节选）　从事生活垃圾经营性收集、运输、处理的单位，应当依法取得收集、运输、处理许可，并依法签订经营协议。
并列依据核对
-/
def check_56f412c2b1ac_24 : Rule := ⟨"从事生活垃圾经营性收集、运输、处理的单位，", "依法取得收集、运输、处理许可", .legalBasis "依法", "签订经营协议"⟩
theorem rule_56f412c2b1ac_24 (e : Evidence) :
    review check_56f412c2b1ac_24 e = .met ↔ fulfilled check_56f412c2b1ac_24 e :=
  met_iff check_56f412c2b1ac_24 e
example : tests check_56f412c2b1ac_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十三条（节选）　市、县人民政府自然资源主管部门应当运用信息技术手段，建立矿山生态修复监测网络，对矿山开发利用、保护管理、生态修复等活动实施动态监测，并将有关情况向社会公开。
并列行为核对
-/
def check_727bdd820ceb_23 : Rule := ⟨"市、县人民政府自然资源主管部门", "运用信息技术手段，建立矿山生态修复监测网络，对矿山开发利用、保护管理、生态修复等活动实施动态监测", .none, "将有关情况向社会公开"⟩
theorem rule_727bdd820ceb_23 (e : Evidence) :
    review check_727bdd820ceb_23 e = .met ↔ fulfilled check_727bdd820ceb_23 e :=
  met_iff check_727bdd820ceb_23 e
example : tests check_727bdd820ceb_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
