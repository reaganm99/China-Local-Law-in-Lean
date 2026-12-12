import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四十条（节选）　新闻媒体报道学校安全事故，应当真实、客观、公正，并依法保护个人隐私和其他合法权益。
并列依据核对
-/
def check_f3cca04da104_40 : Rule := ⟨"新闻媒体报道学校安全事故，", "真实、客观、公正", .legalBasis "依法", "保护个人隐私和其他合法权益"⟩
theorem rule_f3cca04da104_40 (e : Evidence) :
    review check_f3cca04da104_40 e = .met ↔ fulfilled check_f3cca04da104_40 e :=
  met_iff check_f3cca04da104_40 e
example : tests check_f3cca04da104_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第六条（节选）　市、县（市）教育主管部门应当会同自然资源和规划、住房城乡建设等有关部门，组织编制中小学校、幼儿园专项规划，经本级人民政府批准后公布实施，并报同级人民代表大会常务委员会备案。
并列行为核对
-/
def check_ac034c418a84_6 : Rule := ⟨"市、县（市）教育主管部门", "会同自然资源和规划、住房城乡建设等有关部门，组织编制中小学校、幼儿园专项规划，经本级人民政府批准后公布实施", .none, "报同级人民代表大会常务委员会备案"⟩
theorem rule_ac034c418a84_6 (e : Evidence) :
    review check_ac034c418a84_6 e = .met ↔ fulfilled check_ac034c418a84_6 e :=
  met_iff check_ac034c418a84_6 e
example : tests check_ac034c418a84_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第九条（节选）　市、县（市）教育主管部门应当会同自然资源和规划等有关部门，至少每三年对中小学校、幼儿园专项规划实施情况评估一次，并提出评估报告。
并列行为核对
-/
def check_ac034c418a84_9 : Rule := ⟨"市、县（市）教育主管部门", "会同自然资源和规划等有关部门，至少每三年对中小学校、幼儿园专项规划实施情况评估一次", .none, "提出评估报告"⟩
theorem rule_ac034c418a84_9 (e : Evidence) :
    review check_ac034c418a84_9 e = .met ↔ fulfilled check_ac034c418a84_9 e :=
  met_iff check_ac034c418a84_9 e
example : tests check_ac034c418a84_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十五条（节选）　公园各类标识的文字、图形应当符合有关规范，并保持内容完整、清晰、准确。
并列行为核对
-/
def check_d5c8356ed507_25 : Rule := ⟨"公园各类标识的文字、图形", "符合有关规范", .none, "保持内容完整、清晰、准确"⟩
theorem rule_d5c8356ed507_25 (e : Evidence) :
    review check_d5c8356ed507_25 e = .met ↔ fulfilled check_d5c8356ed507_25 e :=
  met_iff check_d5c8356ed507_25 e
example : tests check_d5c8356ed507_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十一条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_2171a2ca3155_21 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_2171a2ca3155_21 (e : Evidence) :
    review check_2171a2ca3155_21 e = .met ↔ fulfilled check_2171a2ca3155_21 e :=
  met_iff check_2171a2ca3155_21 e
example : tests check_2171a2ca3155_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十九条（节选）　运输砂石、土方、水泥、混凝土、灰浆、煤炭、粪便等散装、流体物料和建筑垃圾的车辆，应当按照规定的路线行驶，并采取密闭、包扎、全覆盖等措施，
并列行为核对
-/
def check_207f9aafe634_39 : Rule := ⟨"运输砂石、土方、水泥、混凝土、灰浆、煤炭、粪便等散装、流体物料和建筑垃圾的车辆，", "按照规定的路线行驶", .none, "采取密闭、包扎、全覆盖等措施"⟩
theorem rule_207f9aafe634_39 (e : Evidence) :
    review check_207f9aafe634_39 e = .met ↔ fulfilled check_207f9aafe634_39 e :=
  met_iff check_207f9aafe634_39 e
example : tests check_207f9aafe634_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
