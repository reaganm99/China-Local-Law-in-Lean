import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十四条（节选）　提出地方性法规案，应当同时提出草案文本及起草说明，并提供相关的论证、听证报告、条文依据等参阅材料。
并列行为核对
-/
def check_a86f31bf00d7_24 : Rule := ⟨"提出地方性法规案，", "同时提出草案文本及起草说明", .none, "提供相关的论证、听证报告、条文依据等参阅材料"⟩
theorem rule_a86f31bf00d7_24 (e : Evidence) :
    review check_a86f31bf00d7_24 e = .met ↔ fulfilled check_a86f31bf00d7_24 e :=
  met_iff check_a86f31bf00d7_24 e
example : tests check_a86f31bf00d7_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案在交付表决前，提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，
并列行为核对
-/
def check_a86f31bf00d7_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案在交付表决前，提案人要求撤回的，", "说明理由，经大会主席团同意", .none, "向大会报告"⟩
theorem rule_a86f31bf00d7_32 (e : Evidence) :
    review check_a86f31bf00d7_32 e = .met ↔ fulfilled check_a86f31bf00d7_32 e :=
  met_iff check_a86f31bf00d7_32 e
example : tests check_a86f31bf00d7_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第八条（节选）　市、县（市、区）人民政府污水处理主管部门应当会同发展改革、自然资源规划、水务、农业农村、经济信息化、卫生健康、城市管理、应急管理等有关部门编制城乡污水处理规划，经本级人民政府批准后组织实施，并报上一级人民政府污水处理主管部门备案。
并列行为核对
-/
def check_7a56283a42de_8 : Rule := ⟨"市、县（市、区）人民政府污水处理主管部门", "会同发展改革、自然资源规划、水务、农业农村、经济信息化、卫生健康、城市管理、应急管理等有关部门编制城乡污水处理规划，经本级人民政府批准后组织实施", .none, "报上一级人民政府污水处理主管部门备案"⟩
theorem rule_7a56283a42de_8 (e : Evidence) :
    review check_7a56283a42de_8 e = .met ↔ fulfilled check_7a56283a42de_8 e :=
  met_iff check_7a56283a42de_8 e
example : tests check_7a56283a42de_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第二十二条（节选）　政府投资建设的污水集中处理设施竣工验收合格后，应当通过招标投标、委托等方式确定符合法律法规规定条件的设施运营维护单位负责管理，并签订运营维护合同，
并列行为核对
-/
def check_7a56283a42de_22 : Rule := ⟨"政府投资建设的污水集中处理设施竣工验收合格后，", "通过招标投标、委托等方式确定符合法律法规规定条件的设施运营维护单位负责管理", .none, "签订运营维护合同"⟩
theorem rule_7a56283a42de_22 (e : Evidence) :
    review check_7a56283a42de_22 e = .met ↔ fulfilled check_7a56283a42de_22 e :=
  met_iff check_7a56283a42de_22 e
example : tests check_7a56283a42de_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十八条（节选）　建筑工地、闲置土地、待建用地的建设单位、土地使用权人应当规范设置围墙、围挡，并在围墙、围挡上按要求设置宣传社会主义核心价值观、地方人文特色等公益广告。
并列行为核对
-/
def check_74345f4028a3_28 : Rule := ⟨"建筑工地、闲置土地、待建用地的建设单位、土地使用权人", "规范设置围墙、围挡", .none, "在围墙、围挡上按要求设置宣传社会主义核心价值观、地方人文特色等公益广告"⟩
theorem rule_74345f4028a3_28 (e : Evidence) :
    review check_74345f4028a3_28 e = .met ↔ fulfilled check_74345f4028a3_28 e :=
  met_iff check_74345f4028a3_28 e
example : tests check_74345f4028a3_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十二条（节选）　市、县级人民政府应当确定和保护本辖区集中式饮用水备用水源，并建设完备的取水、输水系统，
并列行为核对
-/
def check_6d672fd32cbf_12 : Rule := ⟨"市、县级人民政府", "确定和保护本辖区集中式饮用水备用水源", .none, "建设完备的取水、输水系统"⟩
theorem rule_6d672fd32cbf_12 (e : Evidence) :
    review check_6d672fd32cbf_12 e = .met ↔ fulfilled check_6d672fd32cbf_12 e :=
  met_iff check_6d672fd32cbf_12 e
example : tests check_6d672fd32cbf_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十七条（节选）　市、县级人民政府应当对列入保护名录的文物、遗址、纪念地进行监测、检查、评估，发现问题及时整改，并将检查、整改情况向本级人民代表大会常务委员会报告。
并列行为核对
-/
def check_23d23624f703_27 : Rule := ⟨"市、县级人民政府", "对列入保护名录的文物、遗址、纪念地进行监测、检查、评估，发现问题及时整改", .none, "将检查、整改情况向本级人民代表大会常务委员会报告"⟩
theorem rule_23d23624f703_27 (e : Evidence) :
    review check_23d23624f703_27 e = .met ↔ fulfilled check_23d23624f703_27 e :=
  met_iff check_23d23624f703_27 e
example : tests check_23d23624f703_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
