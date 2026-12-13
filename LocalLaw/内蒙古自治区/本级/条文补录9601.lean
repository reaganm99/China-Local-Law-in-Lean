import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第四十一条（节选）　人才评价应当发挥政府部门、用人单位、专业组织、行业协会等多元评价主体作用，健全组织评价、专家评价、市场评价、社会评价等相结合的有利于人才潜心研究和创新的评价体系。
核对同一事项的多项行动记录
-/
def check_1ae0a7d47f2d_41 : Rule :=
  ⟨"人才评价应当", ["发挥政府部门、用人单位、专业组织、行业协会等多元评价主体作用", "健全组织评价、专家评价、市场评价、社会评价等相结合的有利于人才潜心研究和创新的评价体系"]⟩
theorem rule_1ae0a7d47f2d_41 (e : Evidence) :
    (review check_1ae0a7d47f2d_41 e = .supported ↔
      check_1ae0a7d47f2d_41.actions ≠ [] ∧ e.scope check_1ae0a7d47f2d_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1ae0a7d47f2d_41.actions, e.action s = .yes) ∧
    (review check_1ae0a7d47f2d_41 e = .gap ↔
      check_1ae0a7d47f2d_41.actions ≠ [] ∧ e.scope check_1ae0a7d47f2d_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1ae0a7d47f2d_41.actions, e.action s = .no) :=
  outcomes check_1ae0a7d47f2d_41 e
example : tests check_1ae0a7d47f2d_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第四十二条（节选）　人才评价应当坚持分类评价，建立健全符合不同人才类型和岗位特点的人才评价机制。
核对同一事项的多项行动记录
-/
def check_1ae0a7d47f2d_42 : Rule :=
  ⟨"人才评价应当", ["坚持分类评价", "建立健全符合不同人才类型和岗位特点的人才评价机制"]⟩
theorem rule_1ae0a7d47f2d_42 (e : Evidence) :
    (review check_1ae0a7d47f2d_42 e = .supported ↔
      check_1ae0a7d47f2d_42.actions ≠ [] ∧ e.scope check_1ae0a7d47f2d_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1ae0a7d47f2d_42.actions, e.action s = .yes) ∧
    (review check_1ae0a7d47f2d_42 e = .gap ↔
      check_1ae0a7d47f2d_42.actions ≠ [] ∧ e.scope check_1ae0a7d47f2d_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1ae0a7d47f2d_42.actions, e.action s = .no) :=
  outcomes check_1ae0a7d47f2d_42 e
example : tests check_1ae0a7d47f2d_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第五条（节选）　有关机关、组织应当加强与代表的联系，健全联系代表的制度机制，充分听取代表意见，认真研究办理代表建议、批评和意见，加强和改进各方面工作。
核对同一事项的多项行动记录
-/
def check_9fc243516b90_5 : Rule :=
  ⟨"有关机关、组织应当", ["加强与代表的联系", "健全联系代表的制度机制", "充分听取代表意见", "认真研究办理代表建议、批评和意见", "加强和改进各方面工作"]⟩
theorem rule_9fc243516b90_5 (e : Evidence) :
    (review check_9fc243516b90_5 e = .supported ↔
      check_9fc243516b90_5.actions ≠ [] ∧ e.scope check_9fc243516b90_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9fc243516b90_5.actions, e.action s = .yes) ∧
    (review check_9fc243516b90_5 e = .gap ↔
      check_9fc243516b90_5.actions ≠ [] ∧ e.scope check_9fc243516b90_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9fc243516b90_5.actions, e.action s = .no) :=
  outcomes check_9fc243516b90_5 e
example : tests check_9fc243516b90_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十五条（节选）　供销合作社应当增强农畜产品流通服务能力，推进农畜产品市场建设和升级改造，推进农畜产品冷链物流体系建设，开展多种形式的产销对接。
核对同一事项的多项行动记录
-/
def check_a4a016223cd9_15 : Rule :=
  ⟨"供销合作社应当", ["增强农畜产品流通服务能力", "推进农畜产品市场建设和升级改造", "推进农畜产品冷链物流体系建设", "开展多种形式的产销对接"]⟩
theorem rule_a4a016223cd9_15 (e : Evidence) :
    (review check_a4a016223cd9_15 e = .supported ↔
      check_a4a016223cd9_15.actions ≠ [] ∧ e.scope check_a4a016223cd9_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a4a016223cd9_15.actions, e.action s = .yes) ∧
    (review check_a4a016223cd9_15 e = .gap ↔
      check_a4a016223cd9_15.actions ≠ [] ∧ e.scope check_a4a016223cd9_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a4a016223cd9_15.actions, e.action s = .no) :=
  outcomes check_a4a016223cd9_15 e
example : tests check_a4a016223cd9_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十一条（节选）　促进民族团结进步，应当实行党委统一领导、人大依法监督、政府全面负责、各部门密切配合、社会各界积极协同、各族群众共同参与的工作机制，科学规划、统筹实施、全面推进。
核对同一事项的多项行动记录
-/
def check_097263a8fa0a_11 : Rule :=
  ⟨"促进民族团结进步，应当", ["实行党委统一领导、人大依法监督、政府全面负责、各部门密切配合、社会各界积极协同、各族群众共同参与的工作机制", "科学规划、统筹实施、全面推进"]⟩
theorem rule_097263a8fa0a_11 (e : Evidence) :
    (review check_097263a8fa0a_11 e = .supported ↔
      check_097263a8fa0a_11.actions ≠ [] ∧ e.scope check_097263a8fa0a_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_097263a8fa0a_11.actions, e.action s = .yes) ∧
    (review check_097263a8fa0a_11 e = .gap ↔
      check_097263a8fa0a_11.actions ≠ [] ∧ e.scope check_097263a8fa0a_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_097263a8fa0a_11.actions, e.action s = .no) :=
  outcomes check_097263a8fa0a_11 e
example : tests check_097263a8fa0a_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第七条（节选）　新闻媒体应当开展保障农民工工资支付法律、法规、政策的公益宣传和先进典型的报道，依法加强对拖欠农民工工资违法行为的舆论监督，引导用人单位增强依法用工、按时足额支付工资的法律意识，引导农民工依法维权。
核对同一事项的多项行动记录
-/
def check_fc13c1e6f29c_7 : Rule :=
  ⟨"新闻媒体应当", ["开展保障农民工工资支付法律、法规、政策的公益宣传和先进典型的报道", "依法加强对拖欠农民工工资违法行为的舆论监督", "引导用人单位增强依法用工、按时足额支付工资的法律意识", "引导农民工依法维权"]⟩
theorem rule_fc13c1e6f29c_7 (e : Evidence) :
    (review check_fc13c1e6f29c_7 e = .supported ↔
      check_fc13c1e6f29c_7.actions ≠ [] ∧ e.scope check_fc13c1e6f29c_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fc13c1e6f29c_7.actions, e.action s = .yes) ∧
    (review check_fc13c1e6f29c_7 e = .gap ↔
      check_fc13c1e6f29c_7.actions ≠ [] ∧ e.scope check_fc13c1e6f29c_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fc13c1e6f29c_7.actions, e.action s = .no) :=
  outcomes check_fc13c1e6f29c_7 e
example : tests check_fc13c1e6f29c_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第五条（节选）　备案审查工作应当坚持和发展全过程人民民主，坚持备案审查工作与代表工作相结合，发挥基层立法联系点民意直通车作用，引导社会各方面有序参与备案审查工作，保障人民群众对规范性文件制定和备案审查工作的知情权、参与权、表达权、监督权。
核对同一事项的多项行动记录
-/
def check_db7642a8880c_5 : Rule :=
  ⟨"备案审查工作应当", ["坚持和发展全过程人民民主", "坚持备案审查工作与代表工作相结合", "发挥基层立法联系点民意直通车作用", "引导社会各方面有序参与备案审查工作", "保障人民群众对规范性文件制定和备案审查工作的知情权、参与权、表达权、监督权"]⟩
theorem rule_db7642a8880c_5 (e : Evidence) :
    (review check_db7642a8880c_5 e = .supported ↔
      check_db7642a8880c_5.actions ≠ [] ∧ e.scope check_db7642a8880c_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_db7642a8880c_5.actions, e.action s = .yes) ∧
    (review check_db7642a8880c_5 e = .gap ↔
      check_db7642a8880c_5.actions ≠ [] ∧ e.scope check_db7642a8880c_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_db7642a8880c_5.actions, e.action s = .no) :=
  outcomes check_db7642a8880c_5 e
example : tests check_db7642a8880c_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第六条（节选）　地方金融组织依法建立的行业组织，应当制定、实施行业规范和职业道德准则，完善行业自律管理约束机制，依法维护会员的合法权益。
核对同一事项的多项行动记录
-/
def check_a9879d8c88d0_6 : Rule :=
  ⟨"地方金融组织依法建立的行业组织，应当", ["制定、实施行业规范和职业道德准则", "完善行业自律管理约束机制", "依法维护会员的合法权益"]⟩
theorem rule_a9879d8c88d0_6 (e : Evidence) :
    (review check_a9879d8c88d0_6 e = .supported ↔
      check_a9879d8c88d0_6.actions ≠ [] ∧ e.scope check_a9879d8c88d0_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9879d8c88d0_6.actions, e.action s = .yes) ∧
    (review check_a9879d8c88d0_6 e = .gap ↔
      check_a9879d8c88d0_6.actions ≠ [] ∧ e.scope check_a9879d8c88d0_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9879d8c88d0_6.actions, e.action s = .no) :=
  outcomes check_a9879d8c88d0_6 e
example : tests check_a9879d8c88d0_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五十四条（节选）　治理沙化土地应当坚持政府、企业和个人共同参与原则，推进政府政策性支持、企业产业化投资、农牧民市场化参与、技术持续化创新的沙漠治理方式。
核对同一事项的多项行动记录
-/
def check_d4b55fb3a4a9_54 : Rule :=
  ⟨"治理沙化土地应当", ["坚持政府、企业和个人共同参与原则", "推进政府政策性支持、企业产业化投资、农牧民市场化参与、技术持续化创新的沙漠治理方式"]⟩
theorem rule_d4b55fb3a4a9_54 (e : Evidence) :
    (review check_d4b55fb3a4a9_54 e = .supported ↔
      check_d4b55fb3a4a9_54.actions ≠ [] ∧ e.scope check_d4b55fb3a4a9_54.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d4b55fb3a4a9_54.actions, e.action s = .yes) ∧
    (review check_d4b55fb3a4a9_54 e = .gap ↔
      check_d4b55fb3a4a9_54.actions ≠ [] ∧ e.scope check_d4b55fb3a4a9_54.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d4b55fb3a4a9_54.actions, e.action s = .no) :=
  outcomes check_d4b55fb3a4a9_54 e
example : tests check_d4b55fb3a4a9_54 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第四条（节选）　自治区奶业高质量发展促进工作应当坚持市场主导、政府支持、社会参与、多元发展、法治保障的原则，持续优化稳定、公平、透明、可预期的发展环境，维护奶业各相关主体的合法权益。
核对同一事项的多项行动记录
-/
def check_2c16d4a8301a_4 : Rule :=
  ⟨"自治区奶业高质量发展促进工作应当", ["坚持市场主导、政府支持、社会参与、多元发展、法治保障的原则", "持续优化稳定、公平、透明、可预期的发展环境", "维护奶业各相关主体的合法权益"]⟩
theorem rule_2c16d4a8301a_4 (e : Evidence) :
    (review check_2c16d4a8301a_4 e = .supported ↔
      check_2c16d4a8301a_4.actions ≠ [] ∧ e.scope check_2c16d4a8301a_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2c16d4a8301a_4.actions, e.action s = .yes) ∧
    (review check_2c16d4a8301a_4 e = .gap ↔
      check_2c16d4a8301a_4.actions ≠ [] ∧ e.scope check_2c16d4a8301a_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2c16d4a8301a_4.actions, e.action s = .no) :=
  outcomes check_2c16d4a8301a_4 e
example : tests check_2c16d4a8301a_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第十二条（节选）　在规划期内不具备治理条件的以及因保护生态的需要不宜开发利用的连片沙化土地，应当规划为沙化土地封禁保护区，实行封禁保护。
核对同一事项的多项行动记录
-/
def check_25760ed43daa_12 : Rule :=
  ⟨"在规划期内不具备治理条件的以及因保护生态的需要不宜开发利用的连片沙化土地，应当", ["规划为沙化土地封禁保护区", "实行封禁保护"]⟩
theorem rule_25760ed43daa_12 (e : Evidence) :
    (review check_25760ed43daa_12 e = .supported ↔
      check_25760ed43daa_12.actions ≠ [] ∧ e.scope check_25760ed43daa_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_25760ed43daa_12.actions, e.action s = .yes) ∧
    (review check_25760ed43daa_12 e = .gap ↔
      check_25760ed43daa_12.actions ≠ [] ∧ e.scope check_25760ed43daa_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_25760ed43daa_12.actions, e.action s = .no) :=
  outcomes check_25760ed43daa_12 e
example : tests check_25760ed43daa_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第四条（节选）　食品安全工作应当坚持中国共产党的领导，实行政府监管、生产经营者负责、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_0c1b0e5c5225_4 : Rule :=
  ⟨"食品安全工作应当", ["坚持中国共产党的领导", "实行政府监管、生产经营者负责、公众参与、社会监督的原则"]⟩
theorem rule_0c1b0e5c5225_4 (e : Evidence) :
    (review check_0c1b0e5c5225_4 e = .supported ↔
      check_0c1b0e5c5225_4.actions ≠ [] ∧ e.scope check_0c1b0e5c5225_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c1b0e5c5225_4.actions, e.action s = .yes) ∧
    (review check_0c1b0e5c5225_4 e = .gap ↔
      check_0c1b0e5c5225_4.actions ≠ [] ∧ e.scope check_0c1b0e5c5225_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c1b0e5c5225_4.actions, e.action s = .no) :=
  outcomes check_0c1b0e5c5225_4 e
example : tests check_0c1b0e5c5225_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
