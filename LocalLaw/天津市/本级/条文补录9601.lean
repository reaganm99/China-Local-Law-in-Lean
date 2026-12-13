import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十一条（节选）　编制示范区发展规划应当尊重科学、尊重规律、着眼长远，实施建设用地总量和强度双控，合理规划生态生产生活建设空间。
核对同一事项的多项行动记录
-/
def check_3a3560ea55e1_11 : Rule :=
  ⟨"编制示范区发展规划应当", ["尊重科学、尊重规律、着眼长远", "实施建设用地总量和强度双控", "合理规划生态生产生活建设空间"]⟩
theorem rule_3a3560ea55e1_11 (e : Evidence) :
    (review check_3a3560ea55e1_11 e = .supported ↔
      check_3a3560ea55e1_11.actions ≠ [] ∧ e.scope check_3a3560ea55e1_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3a3560ea55e1_11.actions, e.action s = .yes) ∧
    (review check_3a3560ea55e1_11 e = .gap ↔
      check_3a3560ea55e1_11.actions ≠ [] ∧ e.scope check_3a3560ea55e1_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3a3560ea55e1_11.actions, e.action s = .no) :=
  outcomes check_3a3560ea55e1_11 e
example : tests check_3a3560ea55e1_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，应当坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，坚持围绕中心、服务大局，坚持从实际出发，坚持科学决策、民主决策、依法决策。
核对同一事项的多项行动记录
-/
def check_d4c2df3fc5cd_3 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，应当", ["坚持党的领导、人民当家作主、依法治国有机统一", "坚持民主集中制", "坚持围绕中心、服务大局", "坚持从实际出发", "坚持科学决策、民主决策、依法决策"]⟩
theorem rule_d4c2df3fc5cd_3 (e : Evidence) :
    (review check_d4c2df3fc5cd_3 e = .supported ↔
      check_d4c2df3fc5cd_3.actions ≠ [] ∧ e.scope check_d4c2df3fc5cd_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d4c2df3fc5cd_3.actions, e.action s = .yes) ∧
    (review check_d4c2df3fc5cd_3 e = .gap ↔
      check_d4c2df3fc5cd_3.actions ≠ [] ∧ e.scope check_d4c2df3fc5cd_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d4c2df3fc5cd_3.actions, e.action s = .no) :=
  outcomes check_d4c2df3fc5cd_3 e
example : tests check_d4c2df3fc5cd_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四十六条（节选）　各级政府及政务部门，公民、法人和其他组织应当树立数据安全意识，提高数据安全保护能力，维护数据安全。
核对同一事项的多项行动记录
-/
def check_2523c83fab3b_46 : Rule :=
  ⟨"各级政府及政务部门，公民、法人和其他组织应当", ["树立数据安全意识", "提高数据安全保护能力", "维护数据安全"]⟩
theorem rule_2523c83fab3b_46 (e : Evidence) :
    (review check_2523c83fab3b_46 e = .supported ↔
      check_2523c83fab3b_46.actions ≠ [] ∧ e.scope check_2523c83fab3b_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2523c83fab3b_46.actions, e.action s = .yes) ∧
    (review check_2523c83fab3b_46 e = .gap ↔
      check_2523c83fab3b_46.actions ≠ [] ∧ e.scope check_2523c83fab3b_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2523c83fab3b_46.actions, e.action s = .no) :=
  outcomes check_2523c83fab3b_46 e
example : tests check_2523c83fab3b_46 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三条（节选）　本市开展和促进精神文明建设应当坚持党的领导，坚持以人民为中心，坚持精神文明和物质文明协调发展，坚持法治与德治相结合，坚持改革创新、重在建设。
核对同一事项的多项行动记录
-/
def check_11b3d906f18f_3 : Rule :=
  ⟨"本市开展和促进精神文明建设应当", ["坚持党的领导", "坚持以人民为中心", "坚持精神文明和物质文明协调发展", "坚持法治与德治相结合", "坚持改革创新、重在建设"]⟩
theorem rule_11b3d906f18f_3 (e : Evidence) :
    (review check_11b3d906f18f_3 e = .supported ↔
      check_11b3d906f18f_3.actions ≠ [] ∧ e.scope check_11b3d906f18f_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11b3d906f18f_3.actions, e.action s = .yes) ∧
    (review check_11b3d906f18f_3 e = .gap ↔
      check_11b3d906f18f_3.actions ≠ [] ∧ e.scope check_11b3d906f18f_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11b3d906f18f_3.actions, e.action s = .no) :=
  outcomes check_11b3d906f18f_3 e
example : tests check_11b3d906f18f_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第三条（节选）　人大街道工委应当坚持党的领导，坚持以人民为中心，践行全过程人民民主，依法开展工作。
核对同一事项的多项行动记录
-/
def check_ce5d489fbbe3_3 : Rule :=
  ⟨"人大街道工委应当", ["坚持党的领导", "坚持以人民为中心", "践行全过程人民民主", "依法开展工作"]⟩
theorem rule_ce5d489fbbe3_3 (e : Evidence) :
    (review check_ce5d489fbbe3_3 e = .supported ↔
      check_ce5d489fbbe3_3.actions ≠ [] ∧ e.scope check_ce5d489fbbe3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ce5d489fbbe3_3.actions, e.action s = .yes) ∧
    (review check_ce5d489fbbe3_3 e = .gap ↔
      check_ce5d489fbbe3_3.actions ≠ [] ∧ e.scope check_ce5d489fbbe3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ce5d489fbbe3_3.actions, e.action s = .no) :=
  outcomes check_ce5d489fbbe3_3 e
example : tests check_ce5d489fbbe3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第六条（节选）　本市应当加强与北京市、河北省的区域合作，充分发挥京津冀大运河文化保护传承利用协作机制作用，促进大运河沿线文化资源、水资源、旅游资源等方面的融合发展。
核对同一事项的多项行动记录
-/
def check_3456a7933764_6 : Rule :=
  ⟨"本市应当", ["加强与北京市、河北省的区域合作", "充分发挥京津冀大运河文化保护传承利用协作机制作用", "促进大运河沿线文化资源、水资源、旅游资源等方面的融合发展"]⟩
theorem rule_3456a7933764_6 (e : Evidence) :
    (review check_3456a7933764_6 e = .supported ↔
      check_3456a7933764_6.actions ≠ [] ∧ e.scope check_3456a7933764_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3456a7933764_6.actions, e.action s = .yes) ∧
    (review check_3456a7933764_6 e = .gap ↔
      check_3456a7933764_6.actions ≠ [] ∧ e.scope check_3456a7933764_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3456a7933764_6.actions, e.action s = .no) :=
  outcomes check_3456a7933764_6 e
example : tests check_3456a7933764_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十一条（节选）　一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
核对同一事项的多项行动记录
-/
def check_05ecc0f8c64e_51 : Rule :=
  ⟨"一切组织和个人都必须", ["尊重代表的权利", "支持代表执行代表职务"]⟩
theorem rule_05ecc0f8c64e_51 (e : Evidence) :
    (review check_05ecc0f8c64e_51 e = .supported ↔
      check_05ecc0f8c64e_51.actions ≠ [] ∧ e.scope check_05ecc0f8c64e_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_05ecc0f8c64e_51.actions, e.action s = .yes) ∧
    (review check_05ecc0f8c64e_51 e = .gap ↔
      check_05ecc0f8c64e_51.actions ≠ [] ∧ e.scope check_05ecc0f8c64e_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_05ecc0f8c64e_51.actions, e.action s = .no) :=
  outcomes check_05ecc0f8c64e_51 e
example : tests check_05ecc0f8c64e_51 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第五条（节选）　多民族居住地区的居民委员会，应当教育居民互相帮助、互相尊重，加强民族团结。
核对同一事项的多项行动记录
-/
def check_20c636b1e497_5 : Rule :=
  ⟨"多民族居住地区的居民委员会，应当", ["教育居民互相帮助、互相尊重", "加强民族团结"]⟩
theorem rule_20c636b1e497_5 (e : Evidence) :
    (review check_20c636b1e497_5 e = .supported ↔
      check_20c636b1e497_5.actions ≠ [] ∧ e.scope check_20c636b1e497_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_20c636b1e497_5.actions, e.action s = .yes) ∧
    (review check_20c636b1e497_5 e = .gap ↔
      check_20c636b1e497_5.actions ≠ [] ∧ e.scope check_20c636b1e497_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_20c636b1e497_5.actions, e.action s = .no) :=
  outcomes check_20c636b1e497_5 e
example : tests check_20c636b1e497_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三条（节选）　开发、利用、节约、保护、管理水资源，应当坚持节水优先、空间均衡、系统治理、两手发力的治水思路，遵循统筹规划、科学配置、总量控制、高效利用，落实水资源刚性约束制度，建立健全政府主导、部门协同、市场调节、公众参与的机制。
核对同一事项的多项行动记录
-/
def check_47bcc89184c6_3 : Rule :=
  ⟨"开发、利用、节约、保护、管理水资源，应当", ["坚持节水优先、空间均衡、系统治理、两手发力的治水思路", "遵循统筹规划、科学配置、总量控制、高效利用", "落实水资源刚性约束制度", "建立健全政府主导、部门协同、市场调节、公众参与的机制"]⟩
theorem rule_47bcc89184c6_3 (e : Evidence) :
    (review check_47bcc89184c6_3 e = .supported ↔
      check_47bcc89184c6_3.actions ≠ [] ∧ e.scope check_47bcc89184c6_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47bcc89184c6_3.actions, e.action s = .yes) ∧
    (review check_47bcc89184c6_3 e = .gap ↔
      check_47bcc89184c6_3.actions ≠ [] ∧ e.scope check_47bcc89184c6_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47bcc89184c6_3.actions, e.action s = .no) :=
  outcomes check_47bcc89184c6_3 e
example : tests check_47bcc89184c6_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十三条（节选）　学校和家庭应当教育、引导未成年人科学、文明、安全、合理使用网络，采取有效措施，增强未成年人对网络信息的分析判断能力，提升未成年人在网络上自我防范、自我保护的意识和能力，教育未成年人不看、不听、不传播不良信息。
核对同一事项的多项行动记录
-/
def check_e3984df81cb9_53 : Rule :=
  ⟨"学校和家庭应当", ["教育、引导未成年人科学、文明、安全、合理使用网络", "采取有效措施", "增强未成年人对网络信息的分析判断能力", "提升未成年人在网络上自我防范、自我保护的意识和能力", "教育未成年人不看、不听、不传播不良信息"]⟩
theorem rule_e3984df81cb9_53 (e : Evidence) :
    (review check_e3984df81cb9_53 e = .supported ↔
      check_e3984df81cb9_53.actions ≠ [] ∧ e.scope check_e3984df81cb9_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e3984df81cb9_53.actions, e.action s = .yes) ∧
    (review check_e3984df81cb9_53 e = .gap ↔
      check_e3984df81cb9_53.actions ≠ [] ∧ e.scope check_e3984df81cb9_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e3984df81cb9_53.actions, e.action s = .no) :=
  outcomes check_e3984df81cb9_53 e
example : tests check_e3984df81cb9_53 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三条（节选）　法治宣传教育应当坚持党的领导，坚持以人民为中心，坚持服务大局，坚持与法治实践深度融合，坚持守正创新，实行经常教育与集中教育相结合、普及教育与重点教育相结合、法治教育与道德教育相结合，增强法治宣传教育的时代性、针对性、实效性。
核对同一事项的多项行动记录
-/
def check_aac27703cae1_3 : Rule :=
  ⟨"法治宣传教育应当", ["坚持党的领导", "坚持以人民为中心", "坚持服务大局", "坚持与法治实践深度融合", "坚持守正创新", "实行经常教育与集中教育相结合、普及教育与重点教育相结合、法治教育与道德教育相结合", "增强法治宣传教育的时代性、针对性、实效性"]⟩
theorem rule_aac27703cae1_3 (e : Evidence) :
    (review check_aac27703cae1_3 e = .supported ↔
      check_aac27703cae1_3.actions ≠ [] ∧ e.scope check_aac27703cae1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aac27703cae1_3.actions, e.action s = .yes) ∧
    (review check_aac27703cae1_3 e = .gap ↔
      check_aac27703cae1_3.actions ≠ [] ∧ e.scope check_aac27703cae1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aac27703cae1_3.actions, e.action s = .no) :=
  outcomes check_aac27703cae1_3 e
example : tests check_aac27703cae1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第三条（节选）　开展生态文明教育应当坚持党的领导、政府主导、多方参与、统筹推进、改革创新、注重实效的原则，落实将生态文明纳入社会主义核心价值体系的要求，坚持经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合。
核对同一事项的多项行动记录
-/
def check_23eba352c589_3 : Rule :=
  ⟨"开展生态文明教育应当", ["坚持党的领导、政府主导、多方参与、统筹推进、改革创新、注重实效的原则", "落实将生态文明纳入社会主义核心价值体系的要求", "坚持经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合"]⟩
theorem rule_23eba352c589_3 (e : Evidence) :
    (review check_23eba352c589_3 e = .supported ↔
      check_23eba352c589_3.actions ≠ [] ∧ e.scope check_23eba352c589_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_23eba352c589_3.actions, e.action s = .yes) ∧
    (review check_23eba352c589_3 e = .gap ↔
      check_23eba352c589_3.actions ≠ [] ∧ e.scope check_23eba352c589_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_23eba352c589_3.actions, e.action s = .no) :=
  outcomes check_23eba352c589_3 e
example : tests check_23eba352c589_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第七十条（节选）　本市应当加强与北京市、河北省及周边地区的污染防治科研合作，组织开展环境污染成因、溯源和污染防治政策、标准、措施等重大问题的联合科研，开展区域性、流域性生态环境问题研究，推进节能减排、污染排放、产业准入和退出等方面环境标准的统一。
核对同一事项的多项行动记录
-/
def check_bff3b40f8659_70 : Rule :=
  ⟨"本市应当", ["加强与北京市、河北省及周边地区的污染防治科研合作", "组织开展环境污染成因、溯源和污染防治政策、标准、措施等重大问题的联合科研", "开展区域性、流域性生态环境问题研究", "推进节能减排、污染排放、产业准入和退出等方面环境标准的统一"]⟩
theorem rule_bff3b40f8659_70 (e : Evidence) :
    (review check_bff3b40f8659_70 e = .supported ↔
      check_bff3b40f8659_70.actions ≠ [] ∧ e.scope check_bff3b40f8659_70.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bff3b40f8659_70.actions, e.action s = .yes) ∧
    (review check_bff3b40f8659_70 e = .gap ↔
      check_bff3b40f8659_70.actions ≠ [] ∧ e.scope check_bff3b40f8659_70.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bff3b40f8659_70.actions, e.action s = .no) :=
  outcomes check_bff3b40f8659_70 e
example : tests check_bff3b40f8659_70 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十一条（节选）　企业事业单位、社会组织和科学技术人员应当增强知识产权意识，增强自主创新能力，提高创造、运用、保护、管理和服务知识产权的能力，提高知识产权质量。
核对同一事项的多项行动记录
-/
def check_31d3ab42cd18_61 : Rule :=
  ⟨"企业事业单位、社会组织和科学技术人员应当", ["增强知识产权意识", "增强自主创新能力", "提高创造、运用、保护、管理和服务知识产权的能力", "提高知识产权质量"]⟩
theorem rule_31d3ab42cd18_61 (e : Evidence) :
    (review check_31d3ab42cd18_61 e = .supported ↔
      check_31d3ab42cd18_61.actions ≠ [] ∧ e.scope check_31d3ab42cd18_61.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_31d3ab42cd18_61.actions, e.action s = .yes) ∧
    (review check_31d3ab42cd18_61 e = .gap ↔
      check_31d3ab42cd18_61.actions ≠ [] ∧ e.scope check_31d3ab42cd18_61.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_31d3ab42cd18_61.actions, e.action s = .no) :=
  outcomes check_31d3ab42cd18_61 e
example : tests check_31d3ab42cd18_61 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十三条（节选）　市和相关区人民政府应当落实耕地和永久基本农田保护任务，确保本行政区域内耕地和永久基本农田总量不减少、质量有提高。
核对同一事项的多项行动记录
-/
def check_23a30bbbffe6_13 : Rule :=
  ⟨"市和相关区人民政府应当", ["落实耕地和永久基本农田保护任务", "确保本行政区域内耕地和永久基本农田总量不减少、质量有提高"]⟩
theorem rule_23a30bbbffe6_13 (e : Evidence) :
    (review check_23a30bbbffe6_13 e = .supported ↔
      check_23a30bbbffe6_13.actions ≠ [] ∧ e.scope check_23a30bbbffe6_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_23a30bbbffe6_13.actions, e.action s = .yes) ∧
    (review check_23a30bbbffe6_13 e = .gap ↔
      check_23a30bbbffe6_13.actions ≠ [] ∧ e.scope check_23a30bbbffe6_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_23a30bbbffe6_13.actions, e.action s = .no) :=
  outcomes check_23a30bbbffe6_13 e
example : tests check_23a30bbbffe6_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十一条（节选）　绿色生态屏障三级管控区应当坚持绿色发展方向，加快产业结构调整，促进产业转型升级，完善园林绿化和生活服务等配套设施，有序推动区域有机更新，营造融生产、生活和生态于一体的空间环境。
核对同一事项的多项行动记录
-/
def check_61ba3e15cbbf_11 : Rule :=
  ⟨"绿色生态屏障三级管控区应当", ["坚持绿色发展方向", "加快产业结构调整", "促进产业转型升级", "完善园林绿化和生活服务等配套设施", "有序推动区域有机更新", "营造融生产、生活和生态于一体的空间环境"]⟩
theorem rule_61ba3e15cbbf_11 (e : Evidence) :
    (review check_61ba3e15cbbf_11 e = .supported ↔
      check_61ba3e15cbbf_11.actions ≠ [] ∧ e.scope check_61ba3e15cbbf_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61ba3e15cbbf_11.actions, e.action s = .yes) ∧
    (review check_61ba3e15cbbf_11 e = .gap ↔
      check_61ba3e15cbbf_11.actions ≠ [] ∧ e.scope check_61ba3e15cbbf_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61ba3e15cbbf_11.actions, e.action s = .no) :=
  outcomes check_61ba3e15cbbf_11 e
example : tests check_61ba3e15cbbf_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第十条（节选）　老年人学校和其他形式的老年人教育活动应当遵守法律、法规，执行国家方针政策，依法接受监督。
核对同一事项的多项行动记录
-/
def check_6c21e014ad3a_10 : Rule :=
  ⟨"老年人学校和其他形式的老年人教育活动应当", ["遵守法律、法规", "执行国家方针政策", "依法接受监督"]⟩
theorem rule_6c21e014ad3a_10 (e : Evidence) :
    (review check_6c21e014ad3a_10 e = .supported ↔
      check_6c21e014ad3a_10.actions ≠ [] ∧ e.scope check_6c21e014ad3a_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6c21e014ad3a_10.actions, e.action s = .yes) ∧
    (review check_6c21e014ad3a_10 e = .gap ↔
      check_6c21e014ad3a_10.actions ≠ [] ∧ e.scope check_6c21e014ad3a_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6c21e014ad3a_10.actions, e.action s = .no) :=
  outcomes check_6c21e014ad3a_10 e
example : tests check_6c21e014ad3a_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四条（节选）　职业教育应当坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_8b2b9d4ca953_4 : Rule :=
  ⟨"职业教育应当", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_8b2b9d4ca953_4 (e : Evidence) :
    (review check_8b2b9d4ca953_4 e = .supported ↔
      check_8b2b9d4ca953_4.actions ≠ [] ∧ e.scope check_8b2b9d4ca953_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b2b9d4ca953_4.actions, e.action s = .yes) ∧
    (review check_8b2b9d4ca953_4 e = .gap ↔
      check_8b2b9d4ca953_4.actions ≠ [] ∧ e.scope check_8b2b9d4ca953_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b2b9d4ca953_4.actions, e.action s = .no) :=
  outcomes check_8b2b9d4ca953_4 e
example : tests check_8b2b9d4ca953_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十二条（节选）　滨海新区应当持续提升城市品质和服务功能，健全现代化城市治理体系，提升规划建设、环境保护、公共服务水平，促进职住平衡，推进社会事业优质均衡发展，提高居民生活品质。
核对同一事项的多项行动记录
-/
def check_3cc4e70e5bb8_42 : Rule :=
  ⟨"滨海新区应当", ["持续提升城市品质和服务功能", "健全现代化城市治理体系", "提升规划建设、环境保护、公共服务水平", "促进职住平衡", "推进社会事业优质均衡发展", "提高居民生活品质"]⟩
theorem rule_3cc4e70e5bb8_42 (e : Evidence) :
    (review check_3cc4e70e5bb8_42 e = .supported ↔
      check_3cc4e70e5bb8_42.actions ≠ [] ∧ e.scope check_3cc4e70e5bb8_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3cc4e70e5bb8_42.actions, e.action s = .yes) ∧
    (review check_3cc4e70e5bb8_42 e = .gap ↔
      check_3cc4e70e5bb8_42.actions ≠ [] ∧ e.scope check_3cc4e70e5bb8_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3cc4e70e5bb8_42.actions, e.action s = .no) :=
  outcomes check_3cc4e70e5bb8_42 e
example : tests check_3cc4e70e5bb8_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第五十条（节选）　滨海新区应当构建绿色交通体系，推行公共交通优先政策，积极发展绿色环保、方便快捷的公共交通，推动交通运输结构优化，鼓励使用新能源和清洁能源的交通工具。
核对同一事项的多项行动记录
-/
def check_3cc4e70e5bb8_50 : Rule :=
  ⟨"滨海新区应当", ["构建绿色交通体系", "推行公共交通优先政策", "积极发展绿色环保、方便快捷的公共交通", "推动交通运输结构优化", "鼓励使用新能源和清洁能源的交通工具"]⟩
theorem rule_3cc4e70e5bb8_50 (e : Evidence) :
    (review check_3cc4e70e5bb8_50 e = .supported ↔
      check_3cc4e70e5bb8_50.actions ≠ [] ∧ e.scope check_3cc4e70e5bb8_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3cc4e70e5bb8_50.actions, e.action s = .yes) ∧
    (review check_3cc4e70e5bb8_50 e = .gap ↔
      check_3cc4e70e5bb8_50.actions ≠ [] ∧ e.scope check_3cc4e70e5bb8_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3cc4e70e5bb8_50.actions, e.action s = .no) :=
  outcomes check_3cc4e70e5bb8_50 e
example : tests check_3cc4e70e5bb8_50 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
