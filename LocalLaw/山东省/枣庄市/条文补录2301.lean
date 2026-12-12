import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十八条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_1a1ff0c24bb8_58 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_1a1ff0c24bb8_58 (e : Evidence) :
    review check_1a1ff0c24bb8_58 e = .met ↔ fulfilled check_1a1ff0c24bb8_58 e :=
  met_iff check_1a1ff0c24bb8_58 e
example : tests check_1a1ff0c24bb8_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第九条（节选）　编制、调整环城绿道规划应当征求有关部门的意见，并采取适当方式征求专家和公众的意见。
并列行为核对
-/
def check_dfeeb3f234f6_9 : Rule := ⟨"编制、调整环城绿道规划", "征求有关部门的意见", .none, "采取适当方式征求专家和公众的意见"⟩
theorem rule_dfeeb3f234f6_9 (e : Evidence) :
    review check_dfeeb3f234f6_9 e = .met ↔ fulfilled check_dfeeb3f234f6_9 e :=
  met_iff check_dfeeb3f234f6_9 e
example : tests check_dfeeb3f234f6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十七条（节选）　有关部门、单位委托网格办理工作事项的，应当将相应的人员、经费配置到网格，并对网格员进行业务指导和技能培训，
并列行为核对
-/
def check_6cfade724379_17 : Rule := ⟨"有关部门、单位委托网格办理工作事项的，", "将相应的人员、经费配置到网格", .none, "对网格员进行业务指导和技能培训"⟩
theorem rule_6cfade724379_17 (e : Evidence) :
    review check_6cfade724379_17 e = .met ↔ fulfilled check_6cfade724379_17 e :=
  met_iff check_6cfade724379_17 e
example : tests check_6cfade724379_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十五条（节选）　地方金融监督管理、财政等部门应当积极支持并指导锂电企业上市，
并列行为核对
-/
def check_b0b9e1d36b95_35 : Rule := ⟨"地方金融监督管理、财政等部门", "积极支持", .none, "指导锂电企业上市"⟩
theorem rule_b0b9e1d36b95_35 (e : Evidence) :
    review check_b0b9e1d36b95_35 e = .met ↔ fulfilled check_b0b9e1d36b95_35 e :=
  met_iff check_b0b9e1d36b95_35 e
example : tests check_b0b9e1d36b95_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
