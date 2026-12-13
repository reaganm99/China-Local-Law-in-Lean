import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三条（节选）　茶产业发展应当坚持生态优先、绿色发展，政府引导、市场主导，科技创新、质量保障，品牌引领、融合发展的原则，实现经济效益、社会效益和生态效益的统一。
应为事项正反记录核对
-/
def check_11821b26a3c3_3 : Rule :=
  ⟨"茶产业发展", .duty, "坚持生态优先、绿色发展，政府引导、市场主导，科技创新、质量保障，品牌引领、融合发展的原则，实现经济效益、社会效益和生态效益的统一"⟩
theorem rule_11821b26a3c3_3 (e : Evidence) :
    (review check_11821b26a3c3_3 e = present check_11821b26a3c3_3.mode ↔ eligible check_11821b26a3c3_3 e ∧
      e.confirms check_11821b26a3c3_3.conduct = .yes ∧ e.refutes check_11821b26a3c3_3.conduct = .no) ∧
    (review check_11821b26a3c3_3 e = absent check_11821b26a3c3_3.mode ↔ eligible check_11821b26a3c3_3 e ∧
      e.confirms check_11821b26a3c3_3.conduct = .no ∧ e.refutes check_11821b26a3c3_3.conduct = .yes) ∧
    (review check_11821b26a3c3_3 e = .conflict ↔ eligible check_11821b26a3c3_3 e ∧
      e.confirms check_11821b26a3c3_3.conduct = .yes ∧ e.refutes check_11821b26a3c3_3.conduct = .yes) :=
  outcomes check_11821b26a3c3_3 e
example : tests check_11821b26a3c3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十九条（节选）　销售者应当对所销售的商品茶质量负责，采取措施，保持销售产品的质量。
应为事项正反记录核对
-/
def check_11821b26a3c3_29 : Rule :=
  ⟨"销售者", .duty, "对所销售的商品茶质量负责，采取措施，保持销售产品的质量"⟩
theorem rule_11821b26a3c3_29 (e : Evidence) :
    (review check_11821b26a3c3_29 e = present check_11821b26a3c3_29.mode ↔ eligible check_11821b26a3c3_29 e ∧
      e.confirms check_11821b26a3c3_29.conduct = .yes ∧ e.refutes check_11821b26a3c3_29.conduct = .no) ∧
    (review check_11821b26a3c3_29 e = absent check_11821b26a3c3_29.mode ↔ eligible check_11821b26a3c3_29 e ∧
      e.confirms check_11821b26a3c3_29.conduct = .no ∧ e.refutes check_11821b26a3c3_29.conduct = .yes) ∧
    (review check_11821b26a3c3_29 e = .conflict ↔ eligible check_11821b26a3c3_29 e ∧
      e.confirms check_11821b26a3c3_29.conduct = .yes ∧ e.refutes check_11821b26a3c3_29.conduct = .yes) :=
  outcomes check_11821b26a3c3_29 e
example : tests check_11821b26a3c3_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三条（节选）　文化旅游发展应当彰显潮州文化内涵，发挥国家历史文化名城、中国瓷都、世界美食之都、中国工艺美术之都、秀美之城等城市品牌效应，坚持全域旅游发展，体现潮州文化特色，形成政府引导、依法监管、市场运作、企业经营、社会参与、旅游者文明旅游的发展格局。
应为事项正反记录核对
-/
def check_2b4f352f131a_3 : Rule :=
  ⟨"文化旅游发展", .duty, "彰显潮州文化内涵，发挥国家历史文化名城、中国瓷都、世界美食之都、中国工艺美术之都、秀美之城等城市品牌效应，坚持全域旅游发展，体现潮州文化特色，形成政府引导、依法监管、市场运作、企业经营、社会参与、旅游者文明旅游的发展格局"⟩
theorem rule_2b4f352f131a_3 (e : Evidence) :
    (review check_2b4f352f131a_3 e = present check_2b4f352f131a_3.mode ↔ eligible check_2b4f352f131a_3 e ∧
      e.confirms check_2b4f352f131a_3.conduct = .yes ∧ e.refutes check_2b4f352f131a_3.conduct = .no) ∧
    (review check_2b4f352f131a_3 e = absent check_2b4f352f131a_3.mode ↔ eligible check_2b4f352f131a_3 e ∧
      e.confirms check_2b4f352f131a_3.conduct = .no ∧ e.refutes check_2b4f352f131a_3.conduct = .yes) ∧
    (review check_2b4f352f131a_3 e = .conflict ↔ eligible check_2b4f352f131a_3 e ∧
      e.confirms check_2b4f352f131a_3.conduct = .yes ∧ e.refutes check_2b4f352f131a_3.conduct = .yes) :=
  outcomes check_2b4f352f131a_3 e
example : tests check_2b4f352f131a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二十三条（节选）　市人民政府有关部门应当加强与外市有关部门之间的工作协作，通过区域协作会议、信息共享等方式，共同促进地方特色菜发展。
应为事项正反记录核对
-/
def check_1958b54b07d0_23 : Rule :=
  ⟨"市人民政府有关部门", .duty, "加强与外市有关部门之间的工作协作，通过区域协作会议、信息共享等方式，共同促进地方特色菜发展"⟩
theorem rule_1958b54b07d0_23 (e : Evidence) :
    (review check_1958b54b07d0_23 e = present check_1958b54b07d0_23.mode ↔ eligible check_1958b54b07d0_23 e ∧
      e.confirms check_1958b54b07d0_23.conduct = .yes ∧ e.refutes check_1958b54b07d0_23.conduct = .no) ∧
    (review check_1958b54b07d0_23 e = absent check_1958b54b07d0_23.mode ↔ eligible check_1958b54b07d0_23 e ∧
      e.confirms check_1958b54b07d0_23.conduct = .no ∧ e.refutes check_1958b54b07d0_23.conduct = .yes) ∧
    (review check_1958b54b07d0_23 e = .conflict ↔ eligible check_1958b54b07d0_23 e ∧
      e.confirms check_1958b54b07d0_23.conduct = .yes ∧ e.refutes check_1958b54b07d0_23.conduct = .yes) :=
  outcomes check_1958b54b07d0_23 e
example : tests check_1958b54b07d0_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
