import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十五条（节选）　城市副中心国土空间规划管理应当纳入全市国土空间规划实施监督信息系统，开展规划运行维护、实施管理、体检评估、监督检查等工作。
核对同一事项的多项行动记录
-/
def check_a6bfe7439702_15 : Rule :=
  ⟨"城市副中心国土空间规划管理应当", ["纳入全市国土空间规划实施监督信息系统", "开展规划运行维护、实施管理、体检评估、监督检查等工作"]⟩
theorem rule_a6bfe7439702_15 (e : Evidence) :
    (review check_a6bfe7439702_15 e = .supported ↔
      check_a6bfe7439702_15.actions ≠ [] ∧ e.scope check_a6bfe7439702_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a6bfe7439702_15.actions, e.action s = .yes) ∧
    (review check_a6bfe7439702_15 e = .gap ↔
      check_a6bfe7439702_15.actions ≠ [] ∧ e.scope check_a6bfe7439702_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a6bfe7439702_15.actions, e.action s = .no) :=
  outcomes check_a6bfe7439702_15 e
example : tests check_a6bfe7439702_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十一条（节选）　代表建议、批评和意见应当明确具体，注重反映实际情况和问题。
核对同一事项的多项行动记录
-/
def check_c744bcdb48a6_11 : Rule :=
  ⟨"代表建议、批评和意见应当", ["明确具体", "注重反映实际情况和问题"]⟩
theorem rule_c744bcdb48a6_11 (e : Evidence) :
    (review check_c744bcdb48a6_11 e = .supported ↔
      check_c744bcdb48a6_11.actions ≠ [] ∧ e.scope check_c744bcdb48a6_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c744bcdb48a6_11.actions, e.action s = .yes) ∧
    (review check_c744bcdb48a6_11 e = .gap ↔
      check_c744bcdb48a6_11.actions ≠ [] ∧ e.scope check_c744bcdb48a6_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c744bcdb48a6_11.actions, e.action s = .no) :=
  outcomes check_c744bcdb48a6_11 e
example : tests check_c744bcdb48a6_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第三条（节选）　体育设施的规划、建设和使用必须坚持为全民健身和竞技体育服务，坚持社会效益和经济效益相统一，促进首都物质文明和精神文明建设。
核对同一事项的多项行动记录
-/
def check_4ef847ad2add_3 : Rule :=
  ⟨"体育设施的规划、建设和使用必须", ["坚持为全民健身和竞技体育服务", "坚持社会效益和经济效益相统一", "促进首都物质文明和精神文明建设"]⟩
theorem rule_4ef847ad2add_3 (e : Evidence) :
    (review check_4ef847ad2add_3 e = .supported ↔
      check_4ef847ad2add_3.actions ≠ [] ∧ e.scope check_4ef847ad2add_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4ef847ad2add_3.actions, e.action s = .yes) ∧
    (review check_4ef847ad2add_3 e = .gap ↔
      check_4ef847ad2add_3.actions ≠ [] ∧ e.scope check_4ef847ad2add_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4ef847ad2add_3.actions, e.action s = .no) :=
  outcomes check_4ef847ad2add_3 e
example : tests check_4ef847ad2add_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三条（节选）　本市公共文化服务应当坚持党的领导，坚持社会主义先进文化前进方向，坚持以人民为中心的发展思想，弘扬社会主义核心价值观，传承中华优秀传统文化，坚持首善标准，突出北京特色。
核对同一事项的多项行动记录
-/
def check_70b7445c1a91_3 : Rule :=
  ⟨"本市公共文化服务应当", ["坚持党的领导", "坚持社会主义先进文化前进方向", "坚持以人民为中心的发展思想", "弘扬社会主义核心价值观", "传承中华优秀传统文化", "坚持首善标准", "突出北京特色"]⟩
theorem rule_70b7445c1a91_3 (e : Evidence) :
    (review check_70b7445c1a91_3 e = .supported ↔
      check_70b7445c1a91_3.actions ≠ [] ∧ e.scope check_70b7445c1a91_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_70b7445c1a91_3.actions, e.action s = .yes) ∧
    (review check_70b7445c1a91_3 e = .gap ↔
      check_70b7445c1a91_3.actions ≠ [] ∧ e.scope check_70b7445c1a91_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_70b7445c1a91_3.actions, e.action s = .no) :=
  outcomes check_70b7445c1a91_3 e
example : tests check_70b7445c1a91_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五条（节选）　制定地方性法规应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动首都高质量发展，保障以中国式现代化全面推进中华民族伟大复兴。
核对同一事项的多项行动记录
-/
def check_8d2ac0144783_5 : Rule :=
  ⟨"制定地方性法规应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动首都高质量发展", "保障以中国式现代化全面推进中华民族伟大复兴"]⟩
theorem rule_8d2ac0144783_5 (e : Evidence) :
    (review check_8d2ac0144783_5 e = .supported ↔
      check_8d2ac0144783_5.actions ≠ [] ∧ e.scope check_8d2ac0144783_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8d2ac0144783_5.actions, e.action s = .yes) ∧
    (review check_8d2ac0144783_5 e = .gap ↔
      check_8d2ac0144783_5.actions ≠ [] ∧ e.scope check_8d2ac0144783_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8d2ac0144783_5.actions, e.action s = .no) :=
  outcomes check_8d2ac0144783_5 e
example : tests check_8d2ac0144783_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、安全利用、污染担责、公众参与的原则，强化多污染物协同控制和区域协同治理。
核对同一事项的多项行动记录
-/
def check_d51425112e1d_3 : Rule :=
  ⟨"土壤污染防治应当", ["坚持预防为主、保护优先、分类管理、风险管控、安全利用、污染担责、公众参与的原则", "强化多污染物协同控制和区域协同治理"]⟩
theorem rule_d51425112e1d_3 (e : Evidence) :
    (review check_d51425112e1d_3 e = .supported ↔
      check_d51425112e1d_3.actions ≠ [] ∧ e.scope check_d51425112e1d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d51425112e1d_3.actions, e.action s = .yes) ∧
    (review check_d51425112e1d_3 e = .gap ↔
      check_d51425112e1d_3.actions ≠ [] ∧ e.scope check_d51425112e1d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d51425112e1d_3.actions, e.action s = .no) :=
  outcomes check_d51425112e1d_3 e
example : tests check_d51425112e1d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第九条（节选）　农民专业合作社应当健全内部管理制度，履行章程的约定。
核对同一事项的多项行动记录
-/
def check_964a54902e2e_9 : Rule :=
  ⟨"农民专业合作社应当", ["健全内部管理制度", "履行章程的约定"]⟩
theorem rule_964a54902e2e_9 (e : Evidence) :
    (review check_964a54902e2e_9 e = .supported ↔
      check_964a54902e2e_9.actions ≠ [] ∧ e.scope check_964a54902e2e_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_964a54902e2e_9.actions, e.action s = .yes) ∧
    (review check_964a54902e2e_9 e = .gap ↔
      check_964a54902e2e_9.actions ≠ [] ∧ e.scope check_964a54902e2e_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_964a54902e2e_9.actions, e.action s = .no) :=
  outcomes check_964a54902e2e_9 e
example : tests check_964a54902e2e_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第三十条（节选）　气候资源的开发利用和保护应当坚持可持续发展的原则，合理开发、综合利用、因地制宜、趋利避害，防止破坏气候资源。
核对同一事项的多项行动记录
-/
def check_de0bb4aa3ade_30 : Rule :=
  ⟨"气候资源的开发利用和保护应当", ["坚持可持续发展的原则", "合理开发、综合利用、因地制宜、趋利避害", "防止破坏气候资源"]⟩
theorem rule_de0bb4aa3ade_30 (e : Evidence) :
    (review check_de0bb4aa3ade_30 e = .supported ↔
      check_de0bb4aa3ade_30.actions ≠ [] ∧ e.scope check_de0bb4aa3ade_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_de0bb4aa3ade_30.actions, e.action s = .yes) ∧
    (review check_de0bb4aa3ade_30 e = .gap ↔
      check_de0bb4aa3ade_30.actions ≠ [] ∧ e.scope check_de0bb4aa3ade_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_de0bb4aa3ade_30.actions, e.action s = .no) :=
  outcomes check_de0bb4aa3ade_30 e
example : tests check_de0bb4aa3ade_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四条（节选）　文明行为促进工作应当坚持以党建为引领，尊重人民群众主体地位，构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的共建共治共享工作格局。
核对同一事项的多项行动记录
-/
def check_f169fc7964b5_4 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持以党建为引领", "尊重人民群众主体地位", "构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的共建共治共享工作格局"]⟩
theorem rule_f169fc7964b5_4 (e : Evidence) :
    (review check_f169fc7964b5_4 e = .supported ↔
      check_f169fc7964b5_4.actions ≠ [] ∧ e.scope check_f169fc7964b5_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f169fc7964b5_4.actions, e.action s = .yes) ∧
    (review check_f169fc7964b5_4 e = .gap ↔
      check_f169fc7964b5_4.actions ≠ [] ∧ e.scope check_f169fc7964b5_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f169fc7964b5_4.actions, e.action s = .no) :=
  outcomes check_f169fc7964b5_4 e
example : tests check_f169fc7964b5_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十四条（节选）　学校、幼儿园应当健全并落实未成年人保护工作责任制，明确保护工作机构，建立、实施保护工作制度，维护未成年人合法权益，保障未成年人健康成长、全面发展。
核对同一事项的多项行动记录
-/
def check_1885527c062b_14 : Rule :=
  ⟨"学校、幼儿园应当", ["健全并落实未成年人保护工作责任制", "明确保护工作机构", "建立、实施保护工作制度", "维护未成年人合法权益", "保障未成年人健康成长、全面发展"]⟩
theorem rule_1885527c062b_14 (e : Evidence) :
    (review check_1885527c062b_14 e = .supported ↔
      check_1885527c062b_14.actions ≠ [] ∧ e.scope check_1885527c062b_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1885527c062b_14.actions, e.action s = .yes) ∧
    (review check_1885527c062b_14 e = .gap ↔
      check_1885527c062b_14.actions ≠ [] ∧ e.scope check_1885527c062b_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1885527c062b_14.actions, e.action s = .no) :=
  outcomes check_1885527c062b_14 e
example : tests check_1885527c062b_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三条（节选）　全社会应当共同构建和维护机动车停车秩序，遵循停车入位、停车付费、违停受罚的基本要求。
核对同一事项的多项行动记录
-/
def check_68a446d89fc1_3 : Rule :=
  ⟨"全社会应当", ["共同构建和维护机动车停车秩序", "遵循停车入位、停车付费、违停受罚的基本要求"]⟩
theorem rule_68a446d89fc1_3 (e : Evidence) :
    (review check_68a446d89fc1_3 e = .supported ↔
      check_68a446d89fc1_3.actions ≠ [] ∧ e.scope check_68a446d89fc1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68a446d89fc1_3.actions, e.action s = .yes) ∧
    (review check_68a446d89fc1_3 e = .gap ↔
      check_68a446d89fc1_3.actions ≠ [] ∧ e.scope check_68a446d89fc1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68a446d89fc1_3.actions, e.action s = .no) :=
  outcomes check_68a446d89fc1_3 e
example : tests check_68a446d89fc1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
