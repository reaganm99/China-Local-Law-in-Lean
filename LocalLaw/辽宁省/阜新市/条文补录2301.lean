import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十九条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_d7aad9c26b2b_39 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_d7aad9c26b2b_39 (e : Evidence) :
    review check_d7aad9c26b2b_39 e = .met ↔ fulfilled check_d7aad9c26b2b_39 e :=
  met_iff check_d7aad9c26b2b_39 e
example : tests check_d7aad9c26b2b_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十六条（节选）　市、县人民政府及其有关部门应当按照构建亲清新型政商关系的要求，充分运用政企沟通机制，采取多种方式及时听取市场主体的反映和诉求，并依法帮助解决市场主体生产经营中遇到的困难和问题。
并列依据核对
-/
def check_be9b4bb2d1ff_26 : Rule := ⟨"市、县人民政府及其有关部门", "按照构建亲清新型政商关系的要求，充分运用政企沟通机制，采取多种方式及时听取市场主体的反映和诉求", .legalBasis "依法", "帮助解决市场主体生产经营中遇到的困难和问题"⟩
theorem rule_be9b4bb2d1ff_26 (e : Evidence) :
    review check_be9b4bb2d1ff_26 e = .met ↔ fulfilled check_be9b4bb2d1ff_26 e :=
  met_iff check_be9b4bb2d1ff_26 e
example : tests check_be9b4bb2d1ff_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十一条（节选）　市、县、乡镇人民政府自然资源行政主管部门应当将农村垃圾处置体系规划中确定的农村垃圾治理基础设施、场所用地，纳入控制性详细规划，并依法向社会公布。
并列依据核对
-/
def check_d37c537ce573_11 : Rule := ⟨"市、县、乡镇人民政府自然资源行政主管部门", "将农村垃圾处置体系规划中确定的农村垃圾治理基础设施、场所用地，纳入控制性详细规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_d37c537ce573_11 (e : Evidence) :
    review check_d37c537ce573_11 e = .met ↔ fulfilled check_d37c537ce573_11 e :=
  met_iff check_d37c537ce573_11 e
example : tests check_d37c537ce573_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第二十条（节选）　市容环卫主管部门应当完善城市垃圾投放、收集、运输和处置等设施设备，并定期维护和更新，
并列时效核对
-/
def check_7e4537d1923e_20 : Rule := ⟨"市容环卫主管部门", "完善城市垃圾投放、收集、运输和处置等设施设备", .timing "定期", "维护和更新"⟩
theorem rule_7e4537d1923e_20 (e : Evidence) :
    review check_7e4537d1923e_20 e = .met ↔ fulfilled check_7e4537d1923e_20 e :=
  met_iff check_7e4537d1923e_20 e
example : tests check_7e4537d1923e_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十九条（节选）　按照有关规定实行政府定价的，市发展改革部门应当综合停车设施等级、服务条件、供求关系及社会承受能力等因素，区分不同区域、位置、时段、车型和占用时长等，制定差异化收费标准，并向社会公布。
并列公开核对
-/
def check_51a6279df315_19 : Rule := ⟨"按照有关规定实行政府定价的，市发展改革部门", "综合停车设施等级、服务条件、供求关系及社会承受能力等因素，区分不同区域、位置、时段、车型和占用时长等，制定差异化收费标准", .audience "向社会", "公布"⟩
theorem rule_51a6279df315_19 (e : Evidence) :
    review check_51a6279df315_19 e = .met ↔ fulfilled check_51a6279df315_19 e :=
  met_iff check_51a6279df315_19 e
example : tests check_51a6279df315_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
