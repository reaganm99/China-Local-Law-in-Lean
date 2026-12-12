import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二条（节选）　在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位、个人，应当遵守本条例。
遵守执行核对
-/
def check_8899824e13c3_2 : Rule := ⟨"在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位、个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8899824e13c3_2 (e : Evidence) :
    review check_8899824e13c3_2 e = .unmet ↔ gap check_8899824e13c3_2 e :=
  gap_iff check_8899824e13c3_2 e
example : tests check_8899824e13c3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第三条（节选）　生活垃圾分类管理应当坚持政府主导、社会协同、全民参与、因地制宜、系统推进、简便易行的原则。
原则适用核对
-/
def check_1b2583f55ed4_3 : Rule := ⟨"生活垃圾分类管理", none, .principle, "政府主导、社会协同、全民参与、因地制宜、系统推进、简便易行的原则",
    "政府主导、社会协同、全民参与、因地制宜、系统推进、简便易行的原则", [], none⟩
theorem rule_1b2583f55ed4_3 (e : Evidence) :
    review check_1b2583f55ed4_3 e = .unmet ↔ gap check_1b2583f55ed4_3 e :=
  gap_iff check_1b2583f55ed4_3 e
example : tests check_1b2583f55ed4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十一条（节选）　新建、改建或者扩建的住宅小区、公共建筑、公共场所等建设项目，以及车站、公园、商场、体育场馆等公共设施建设项目，应当按照国家有关规定配套建设生活垃圾分类收集设施。
依规办理核对
-/
def check_1b2583f55ed4_11 : Rule := ⟨"新建、改建或者扩建的住宅小区、公共建筑、公共场所等建设项目，以及车站、公园、商场、体育场馆等公共设施建设项目，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "配套建设生活垃圾分类收集设施"⟩
theorem rule_1b2583f55ed4_11 (e : Evidence) :
    review check_1b2583f55ed4_11 e = .unmet ↔ gap check_1b2583f55ed4_11 e :=
  gap_iff check_1b2583f55ed4_11 e
example : tests check_1b2583f55ed4_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第三条（节选）　城市绿化应当遵循政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则。
原则适用核对
-/
def check_d5bbabc1c327_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则",
    "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则", [], none⟩
theorem rule_d5bbabc1c327_3 (e : Evidence) :
    review check_d5bbabc1c327_3 e = .unmet ↔ gap check_d5bbabc1c327_3 e :=
  gap_iff check_d5bbabc1c327_3 e
example : tests check_d5bbabc1c327_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十一条（节选）　各类新建、扩建、改建的建设工程项目附属配套绿化工程用地面积应当符合相关规范和标准的规定。
符合要求核对
-/
def check_d5bbabc1c327_11 : Rule := ⟨"各类新建、扩建、改建的建设工程项目附属配套绿化工程用地面积", none, .matchRule, "相关规范和标准的规定",
    "相关规范和标准的规定", [], none⟩
theorem rule_d5bbabc1c327_11 (e : Evidence) :
    review check_d5bbabc1c327_11 e = .unmet ↔ gap check_d5bbabc1c327_11 e :=
  gap_iff check_d5bbabc1c327_11 e
example : tests check_d5bbabc1c327_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第三条（节选）　室外公共体育设施管理应当坚持科学规划、服务群众、建管并举、保障安全的原则。
原则适用核对
-/
def check_bb748823ec89_3 : Rule := ⟨"室外公共体育设施管理", none, .principle, "科学规划、服务群众、建管并举、保障安全的原则",
    "科学规划、服务群众、建管并举、保障安全的原则", [], none⟩
theorem rule_bb748823ec89_3 (e : Evidence) :
    review check_bb748823ec89_3 e = .unmet ↔ gap check_bb748823ec89_3 e :=
  gap_iff check_bb748823ec89_3 e
example : tests check_bb748823ec89_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第五条（节选）　室外公共体育设施应当按照全民健身实施计划进行建设。
依规办理核对
-/
def check_bb748823ec89_5 : Rule := ⟨"室外公共体育设施", none, .applyRule, "全民健身实施计划",
    "全民健身实施计划", [], some "进行建设"⟩
theorem rule_bb748823ec89_5 (e : Evidence) :
    review check_bb748823ec89_5 e = .unmet ↔ gap check_bb748823ec89_5 e :=
  gap_iff check_bb748823ec89_5 e
example : tests check_bb748823ec89_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
