import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十八条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供相关的论证、听证、评估报告、条文依据等必要的参阅材料。
并列行为核对
-/
def check_d463517bf8b4_28 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供相关的论证、听证、评估报告、条文依据等必要的参阅材料"⟩
theorem rule_d463517bf8b4_28 (e : Evidence) :
    review check_d463517bf8b4_28 e = .met ↔ fulfilled check_d463517bf8b4_28 e :=
  met_iff check_d463517bf8b4_28 e
example : tests check_d463517bf8b4_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立传统地方戏剧保护名录并向社会公布，
并列公开核对
-/
def check_4b4f180cab7f_10 : Rule := ⟨"市、县（市、区）人民政府", "建立传统地方戏剧保护名录", .audience "向社会", "公布"⟩
theorem rule_4b4f180cab7f_10 (e : Evidence) :
    review check_4b4f180cab7f_10 e = .met ↔ fulfilled check_4b4f180cab7f_10 e :=
  met_iff check_4b4f180cab7f_10 e
example : tests check_4b4f180cab7f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十五条（节选）　确需更名的，市人民政府民政部门应当组织专家进行论证，召开听证会听取社会公众意见，并按照规定程序报批。
并列行为核对
-/
def check_cff42ec3936d_55 : Rule := ⟨"确需更名的，市人民政府民政部门", "组织专家进行论证，召开听证会听取社会公众意见", .none, "按照规定程序报批"⟩
theorem rule_cff42ec3936d_55 (e : Evidence) :
    review check_cff42ec3936d_55 e = .met ↔ fulfilled check_cff42ec3936d_55 e :=
  met_iff check_cff42ec3936d_55 e
example : tests check_cff42ec3936d_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十八条（节选）　餐饮服务经营者和国家机关、企业事业单位食堂等应当将餐厨废弃物单独收集、存放，并按照规定交由具备相应资质条件的专业化单位进行无害化处理。
并列行为核对
-/
def check_421bb1e539e8_28 : Rule := ⟨"餐饮服务经营者和国家机关、企业事业单位食堂等", "将餐厨废弃物单独收集、存放", .none, "按照规定交由具备相应资质条件的专业化单位进行无害化处理"⟩
theorem rule_421bb1e539e8_28 (e : Evidence) :
    review check_421bb1e539e8_28 e = .met ↔ fulfilled check_421bb1e539e8_28 e :=
  met_iff check_421bb1e539e8_28 e
example : tests check_421bb1e539e8_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第九条（节选）　红色资源名录应当载明级别、名称、区位、产权归属、保护责任人、形成时间等内容，并向社会公布。
并列公开核对
-/
def check_fc50e20508c1_9 : Rule := ⟨"红色资源名录", "载明级别、名称、区位、产权归属、保护责任人、形成时间等内容", .audience "向社会", "公布"⟩
theorem rule_fc50e20508c1_9 (e : Evidence) :
    review check_fc50e20508c1_9 e = .met ↔ fulfilled check_fc50e20508c1_9 e :=
  met_iff check_fc50e20508c1_9 e
example : tests check_fc50e20508c1_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
