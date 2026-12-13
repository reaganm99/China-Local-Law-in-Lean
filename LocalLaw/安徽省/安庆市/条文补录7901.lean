import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十条（节选）　申报传统村落应具备下列条件：（一）村落历史文化积淀较为深厚，具有一定的历史、文化、科学、艺术、社会、经济价值，蕴含深厚的优秀传统文化、民族文化和人文精神等，能够集中反映本地区的地域特点；（二）村落空间结构延续传统格局和肌理，整体风貌协调，反映特定历史文化背景；（三）不可移动文物、历史建筑、传统建筑集中连片分布，或者总量超过村庄建筑总量的三分之一，较完整体现一定历史时期的传统风貌，体现特定地域和历史时期的建造技艺和建筑风格；（四）村落中拥有较为丰富的非物质文化遗产资源，或者较完整地保留了传统农业物种资源、农耕生产技艺、传统农业运作体系、农业自然生态景观等农业文化遗产；（五）国家和省规定的其他条件。
逐项履行和适用性核对
-/
def check_1e79e6de61e2_10 : Rule :=
  ⟨"申报传统村落应具备下列条件：", .joint, "村落历史文化积淀较为深厚，具有一定的历史、文化、科学、艺术、社会、经济价值，蕴含深厚的优秀传统文化、民族文化和人文精神等，能够集中反映本地区的地域特点", "村落空间结构延续传统格局和肌理，整体风貌协调，反映特定历史文化背景", ["不可移动文物、历史建筑、传统建筑集中连片分布，或者总量超过村庄建筑总量的三分之一，较完整体现一定历史时期的传统风貌，体现特定地域和历史时期的建造技艺和建筑风格",
   "村落中拥有较为丰富的非物质文化遗产资源，或者较完整地保留了传统农业物种资源、农耕生产技艺、传统农业运作体系、农业自然生态景观等农业文化遗产",
   "国家和省规定的其他条件"]⟩
theorem rule_1e79e6de61e2_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1e79e6de61e2_10 s xs = hit check_1e79e6de61e2_10.mode ↔
      s = .yes ∧ xs.length = count check_1e79e6de61e2_10 ∧ witness check_1e79e6de61e2_10.mode ∈ xs :=
  hit_iff check_1e79e6de61e2_10 s xs
example : tests check_1e79e6de61e2_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十条（节选）　个人养犬应当符合下列条件:（一）具有完全民事行为能力;（二）具有固定住所。
逐项履行和适用性核对
-/
def check_0c9fa7fb8606_10 : Rule :=
  ⟨"个人养犬应当符合下列条件:", .joint, "具有完全民事行为能力", "具有固定住所", []⟩
theorem rule_0c9fa7fb8606_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c9fa7fb8606_10 s xs = hit check_0c9fa7fb8606_10.mode ↔
      s = .yes ∧ xs.length = count check_0c9fa7fb8606_10 ∧ witness check_0c9fa7fb8606_10.mode ∈ xs :=
  hit_iff check_0c9fa7fb8606_10 s xs
example : tests check_0c9fa7fb8606_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十四条（节选）　携犬外出，应当遵守下列规定：（一）犬只必须佩戴犬牌；（二）遛犬时，犬只必须系犬绳。
逐项履行和适用性核对
-/
def check_0c9fa7fb8606_14 : Rule :=
  ⟨"携犬外出，应当遵守下列规定：", .joint, "犬只必须佩戴犬牌", "遛犬时，犬只必须系犬绳", []⟩
theorem rule_0c9fa7fb8606_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c9fa7fb8606_14 s xs = hit check_0c9fa7fb8606_14.mode ↔
      s = .yes ∧ xs.length = count check_0c9fa7fb8606_14 ∧ witness check_0c9fa7fb8606_14.mode ∈ xs :=
  hit_iff check_0c9fa7fb8606_14 s xs
example : tests check_0c9fa7fb8606_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十八条（节选）　从事犬只交易、培训等经营活动，除遵守城市管理、市场监管、农业农村等部门规定外，还应遵守下列规定：（一）禁止在住宅、写字楼内从事犬只经营活动，禁止占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动；（二）销售的犬只应当具有犬只免疫证明；（三）记载交易犬只的品种、数量、流向和购买人信息；（四）限养区内，禁止从事犬只经营性养殖活动。
逐项履行和适用性核对
-/
def check_0c9fa7fb8606_18 : Rule :=
  ⟨"从事犬只交易、培训等经营活动，除遵守城市管理、市场监管、农业农村等部门规定外，还应遵守下列规定：", .joint, "禁止在住宅、写字楼内从事犬只经营活动，禁止占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动", "销售的犬只应当具有犬只免疫证明", ["记载交易犬只的品种、数量、流向和购买人信息",
   "限养区内，禁止从事犬只经营性养殖活动"]⟩
theorem rule_0c9fa7fb8606_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c9fa7fb8606_18 s xs = hit check_0c9fa7fb8606_18.mode ↔
      s = .yes ∧ xs.length = count check_0c9fa7fb8606_18 ∧ witness check_0c9fa7fb8606_18.mode ∈ xs :=
  hit_iff check_0c9fa7fb8606_18 s xs
example : tests check_0c9fa7fb8606_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
