import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三条（节选）　乐陵金丝小枣保护与发展应当坚持保护优先、绿色发展、政府引导、社会参与、品牌带动、产业融合的原则，实现经济效益、生态效益和社会效益相统一。
应为事项正反记录核对
-/
def check_44f21b9e8bee_3 : Rule :=
  ⟨"乐陵金丝小枣保护与发展", .duty, "坚持保护优先、绿色发展、政府引导、社会参与、品牌带动、产业融合的原则，实现经济效益、生态效益和社会效益相统一"⟩
theorem rule_44f21b9e8bee_3 (e : Evidence) :
    (review check_44f21b9e8bee_3 e = present check_44f21b9e8bee_3.mode ↔ eligible check_44f21b9e8bee_3 e ∧
      e.confirms check_44f21b9e8bee_3.conduct = .yes ∧ e.refutes check_44f21b9e8bee_3.conduct = .no) ∧
    (review check_44f21b9e8bee_3 e = absent check_44f21b9e8bee_3.mode ↔ eligible check_44f21b9e8bee_3 e ∧
      e.confirms check_44f21b9e8bee_3.conduct = .no ∧ e.refutes check_44f21b9e8bee_3.conduct = .yes) ∧
    (review check_44f21b9e8bee_3 e = .conflict ↔ eligible check_44f21b9e8bee_3 e ∧
      e.confirms check_44f21b9e8bee_3.conduct = .yes ∧ e.refutes check_44f21b9e8bee_3.conduct = .yes) :=
  outcomes check_44f21b9e8bee_3 e
example : tests check_44f21b9e8bee_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第五条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、纳税、生态环境保护、耕地保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_8c5dca763ec2_5 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、纳税、生态环境保护、耕地保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_8c5dca763ec2_5 (e : Evidence) :
    (review check_8c5dca763ec2_5 e = present check_8c5dca763ec2_5.mode ↔ eligible check_8c5dca763ec2_5 e ∧
      e.confirms check_8c5dca763ec2_5.conduct = .yes ∧ e.refutes check_8c5dca763ec2_5.conduct = .no) ∧
    (review check_8c5dca763ec2_5 e = absent check_8c5dca763ec2_5.mode ↔ eligible check_8c5dca763ec2_5 e ∧
      e.confirms check_8c5dca763ec2_5.conduct = .no ∧ e.refutes check_8c5dca763ec2_5.conduct = .yes) ∧
    (review check_8c5dca763ec2_5 e = .conflict ↔ eligible check_8c5dca763ec2_5 e ∧
      e.confirms check_8c5dca763ec2_5.conduct = .yes ∧ e.refutes check_8c5dca763ec2_5.conduct = .yes) :=
  outcomes check_8c5dca763ec2_5 e
example : tests check_8c5dca763ec2_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十九条（节选）　社区居家养老服务应当以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则。
应为事项正反记录核对
-/
def check_ea2533851d58_19 : Rule :=
  ⟨"社区居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则"⟩
theorem rule_ea2533851d58_19 (e : Evidence) :
    (review check_ea2533851d58_19 e = present check_ea2533851d58_19.mode ↔ eligible check_ea2533851d58_19 e ∧
      e.confirms check_ea2533851d58_19.conduct = .yes ∧ e.refutes check_ea2533851d58_19.conduct = .no) ∧
    (review check_ea2533851d58_19 e = absent check_ea2533851d58_19.mode ↔ eligible check_ea2533851d58_19 e ∧
      e.confirms check_ea2533851d58_19.conduct = .no ∧ e.refutes check_ea2533851d58_19.conduct = .yes) ∧
    (review check_ea2533851d58_19 e = .conflict ↔ eligible check_ea2533851d58_19 e ∧
      e.confirms check_ea2533851d58_19.conduct = .yes ∧ e.refutes check_ea2533851d58_19.conduct = .yes) :=
  outcomes check_ea2533851d58_19 e
example : tests check_ea2533851d58_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十五条（节选）　地方性法规被修改的，经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_36473c9b213a_65 : Rule :=
  ⟨"地方性法规被修改的，经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_36473c9b213a_65 (e : Evidence) :
    (review check_36473c9b213a_65 e = present check_36473c9b213a_65.mode ↔ eligible check_36473c9b213a_65 e ∧
      e.confirms check_36473c9b213a_65.conduct = .yes ∧ e.refutes check_36473c9b213a_65.conduct = .no) ∧
    (review check_36473c9b213a_65 e = absent check_36473c9b213a_65.mode ↔ eligible check_36473c9b213a_65 e ∧
      e.confirms check_36473c9b213a_65.conduct = .no ∧ e.refutes check_36473c9b213a_65.conduct = .yes) ∧
    (review check_36473c9b213a_65 e = .conflict ↔ eligible check_36473c9b213a_65 e ∧
      e.confirms check_36473c9b213a_65.conduct = .yes ∧ e.refutes check_36473c9b213a_65.conduct = .yes) :=
  outcomes check_36473c9b213a_65 e
example : tests check_36473c9b213a_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十八条（节选）　市政、通讯、电力、交通等公共设施建设影响城市绿化的，建设单位应当会同城市绿化行政主管部门和养护责任单位，根据有关养护管理标准制定绿化保护方案，减少对城市绿化的影响，确保植物正常生长和绿化用地使用功能。
应为事项正反记录核对
-/
def check_fc2b1d646032_18 : Rule :=
  ⟨"市政、通讯、电力、交通等公共设施建设影响城市绿化的，建设单位", .duty, "会同城市绿化行政主管部门和养护责任单位，根据有关养护管理标准制定绿化保护方案，减少对城市绿化的影响，确保植物正常生长和绿化用地使用功能"⟩
theorem rule_fc2b1d646032_18 (e : Evidence) :
    (review check_fc2b1d646032_18 e = present check_fc2b1d646032_18.mode ↔ eligible check_fc2b1d646032_18 e ∧
      e.confirms check_fc2b1d646032_18.conduct = .yes ∧ e.refutes check_fc2b1d646032_18.conduct = .no) ∧
    (review check_fc2b1d646032_18 e = absent check_fc2b1d646032_18.mode ↔ eligible check_fc2b1d646032_18 e ∧
      e.confirms check_fc2b1d646032_18.conduct = .no ∧ e.refutes check_fc2b1d646032_18.conduct = .yes) ∧
    (review check_fc2b1d646032_18 e = .conflict ↔ eligible check_fc2b1d646032_18 e ∧
      e.confirms check_fc2b1d646032_18.conduct = .yes ∧ e.refutes check_fc2b1d646032_18.conduct = .yes) :=
  outcomes check_fc2b1d646032_18 e
example : tests check_fc2b1d646032_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第七条（节选）　村民委员会、居民委员会应当协助开展扬尘污染防治工作，及时发现、劝阻、报告扬尘污染违法行为，并配合有关部门依法处理。
应为事项正反记录核对
-/
def check_0470e0d492b7_7 : Rule :=
  ⟨"村民委员会、居民委员会", .duty, "协助开展扬尘污染防治工作，及时发现、劝阻、报告扬尘污染违法行为，并配合有关部门依法处理"⟩
theorem rule_0470e0d492b7_7 (e : Evidence) :
    (review check_0470e0d492b7_7 e = present check_0470e0d492b7_7.mode ↔ eligible check_0470e0d492b7_7 e ∧
      e.confirms check_0470e0d492b7_7.conduct = .yes ∧ e.refutes check_0470e0d492b7_7.conduct = .no) ∧
    (review check_0470e0d492b7_7 e = absent check_0470e0d492b7_7.mode ↔ eligible check_0470e0d492b7_7 e ∧
      e.confirms check_0470e0d492b7_7.conduct = .no ∧ e.refutes check_0470e0d492b7_7.conduct = .yes) ∧
    (review check_0470e0d492b7_7 e = .conflict ↔ eligible check_0470e0d492b7_7 e ∧
      e.confirms check_0470e0d492b7_7.conduct = .yes ∧ e.refutes check_0470e0d492b7_7.conduct = .yes) :=
  outcomes check_0470e0d492b7_7 e
example : tests check_0470e0d492b7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府主导、各方协同、社会参与，遵循法治与德治、教育与治理、奖励与惩戒相结合的原则，形成文明建设长效机制，构建共建共治共享的社会治理新格局。
应为事项正反记录核对
-/
def check_ca88c5c4a100_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委领导、政府主导、各方协同、社会参与，遵循法治与德治、教育与治理、奖励与惩戒相结合的原则，形成文明建设长效机制，构建共建共治共享的社会治理新格局"⟩
theorem rule_ca88c5c4a100_3 (e : Evidence) :
    (review check_ca88c5c4a100_3 e = present check_ca88c5c4a100_3.mode ↔ eligible check_ca88c5c4a100_3 e ∧
      e.confirms check_ca88c5c4a100_3.conduct = .yes ∧ e.refutes check_ca88c5c4a100_3.conduct = .no) ∧
    (review check_ca88c5c4a100_3 e = absent check_ca88c5c4a100_3.mode ↔ eligible check_ca88c5c4a100_3 e ∧
      e.confirms check_ca88c5c4a100_3.conduct = .no ∧ e.refutes check_ca88c5c4a100_3.conduct = .yes) ∧
    (review check_ca88c5c4a100_3 e = .conflict ↔ eligible check_ca88c5c4a100_3 e ∧
      e.confirms check_ca88c5c4a100_3.conduct = .yes ∧ e.refutes check_ca88c5c4a100_3.conduct = .yes) :=
  outcomes check_ca88c5c4a100_3 e
example : tests check_ca88c5c4a100_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
