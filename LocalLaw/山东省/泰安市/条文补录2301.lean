import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十六条（节选）　供热企业从事供热经营活动，应当依法取得供热经营许可证，并按照供热经营许可证的规定从事供热经营活动。
并列行为核对
-/
def check_baf467034e26_16 : Rule := ⟨"供热企业从事供热经营活动，", "依法取得供热经营许可证", .none, "按照供热经营许可证的规定从事供热经营活动"⟩
theorem rule_baf467034e26_16 (e : Evidence) :
    review check_baf467034e26_16 e = .met ↔ fulfilled check_baf467034e26_16 e :=
  met_iff check_baf467034e26_16 e
example : tests check_baf467034e26_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十九条（节选）　从外地携带犬只进入本市的，携犬人应当持有有效的犬只免疫证明，并遵守本市养犬管理规定；
并列行为核对
-/
def check_c99f1a381330_29 : Rule := ⟨"从外地携带犬只进入本市的，携犬人", "持有有效的犬只免疫证明", .none, "遵守本市养犬管理规定"⟩
theorem rule_c99f1a381330_29 (e : Evidence) :
    review check_c99f1a381330_29 e = .met ↔ fulfilled check_c99f1a381330_29 e :=
  met_iff check_c99f1a381330_29 e
example : tests check_c99f1a381330_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_deea71102baa_54 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_deea71102baa_54 (e : Evidence) :
    review check_deea71102baa_54 e = .met ↔ fulfilled check_deea71102baa_54 e :=
  met_iff check_deea71102baa_54 e
example : tests check_deea71102baa_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十七条（节选）　市、县（市、区）人民政府应当合理规划工业布局，引导工业企业入驻工业园区，并按照循环经济和清洁生产的要求，
并列行为核对
-/
def check_0e8a7e200f7a_17 : Rule := ⟨"市、县（市、区）人民政府", "合理规划工业布局，引导工业企业入驻工业园区", .none, "按照循环经济和清洁生产的要求"⟩
theorem rule_0e8a7e200f7a_17 (e : Evidence) :
    review check_0e8a7e200f7a_17 e = .met ↔ fulfilled check_0e8a7e200f7a_17 e :=
  met_iff check_0e8a7e200f7a_17 e
example : tests check_0e8a7e200f7a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十八条（节选）　计划开工和维修、检修、停工时，应当提前制定应急预案，按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制，并按照应急预案开展应急监测。
并列行为核对
-/
def check_0e8a7e200f7a_18 : Rule := ⟨"计划开工和维修、检修、停工时，", "提前制定应急预案，按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制", .none, "按照应急预案开展应急监测"⟩
theorem rule_0e8a7e200f7a_18 (e : Evidence) :
    review check_0e8a7e200f7a_18 e = .met ↔ fulfilled check_0e8a7e200f7a_18 e :=
  met_iff check_0e8a7e200f7a_18 e
example : tests check_0e8a7e200f7a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十八条（节选）　生产矿山的施工便道应当进行硬化并做到无明显积尘。
并列行为核对
-/
def check_0e8a7e200f7a_28 : Rule := ⟨"生产矿山的施工便道", "进行硬化", .none, "做到无明显积尘"⟩
theorem rule_0e8a7e200f7a_28 (e : Evidence) :
    review check_0e8a7e200f7a_28 e = .met ↔ fulfilled check_0e8a7e200f7a_28 e :=
  met_iff check_0e8a7e200f7a_28 e
example : tests check_0e8a7e200f7a_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十九条（节选）　大汶口文化遗址考古调查、勘探和发掘工作，应当依法履行报批手续，制定考古工作规划和保护预案，并按照田野考古规程实施。
并列行为核对
-/
def check_99aad82d84eb_19 : Rule := ⟨"大汶口文化遗址考古调查、勘探和发掘工作，", "依法履行报批手续，制定考古工作规划和保护预案", .none, "按照田野考古规程实施"⟩
theorem rule_99aad82d84eb_19 (e : Evidence) :
    review check_99aad82d84eb_19 e = .met ↔ fulfilled check_99aad82d84eb_19 e :=
  met_iff check_99aad82d84eb_19 e
example : tests check_99aad82d84eb_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十三条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关突发事件应急指挥机构应当加强志愿服务统筹协调，提供需求信息，引导志愿者和志愿服务组织及时有序开展应急志愿服务活动，并提供必要的条件和保障。
并列行为核对
-/
def check_bac16612ad55_23 : Rule := ⟨"发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关突发事件应急指挥机构", "加强志愿服务统筹协调，提供需求信息，引导志愿者和志愿服务组织及时有序开展应急志愿服务活动", .none, "提供必要的条件和保障"⟩
theorem rule_bac16612ad55_23 (e : Evidence) :
    review check_bac16612ad55_23 e = .met ↔ fulfilled check_bac16612ad55_23 e :=
  met_iff check_bac16612ad55_23 e
example : tests check_bac16612ad55_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十二条（节选）　旅游、住宿、餐饮、娱乐等行业应当按照国家有关规定推行不主动提供一次性餐具、生活用品等一次性用品，并在服务过程中提醒、鼓励消费者合理消费。
并列行为核对
-/
def check_0b36fc171dda_22 : Rule := ⟨"旅游、住宿、餐饮、娱乐等行业", "按照国家有关规定推行不主动提供一次性餐具、生活用品等一次性用品", .none, "在服务过程中提醒、鼓励消费者合理消费"⟩
theorem rule_0b36fc171dda_22 (e : Evidence) :
    review check_0b36fc171dda_22 e = .met ↔ fulfilled check_0b36fc171dda_22 e :=
  met_iff check_0b36fc171dda_22 e
example : tests check_0b36fc171dda_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十二条（节选）　泰山景区内的宗教活动场所应当依法保护生态环境，开展文明宗教活动，并接受泰山景区管委会的指导和监督。
并列行为核对
-/
def check_5d28ef99fd9b_32 : Rule := ⟨"泰山景区内的宗教活动场所", "依法保护生态环境，开展文明宗教活动", .none, "接受泰山景区管委会的指导和监督"⟩
theorem rule_5d28ef99fd9b_32 (e : Evidence) :
    review check_5d28ef99fd9b_32 e = .met ↔ fulfilled check_5d28ef99fd9b_32 e :=
  met_iff check_5d28ef99fd9b_32 e
example : tests check_5d28ef99fd9b_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
