import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三条（节选）　专利工作遵循激励创造、有效运用、依法保护、科学管理的原则。
并列工作原则逐项记录
-/
def check_eed0a35e25bf_3 : Rule :=
  ⟨"专利工作遵循激励创造、有效运用、依法保护、科学管理的原则。", ["激励创造", "有效运用", "依法保护", "科学管理"], .plain⟩
theorem rule_eed0a35e25bf_3 (e : Evidence) :
    review check_eed0a35e25bf_3 e = .recorded ↔ e.scope check_eed0a35e25bf_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_eed0a35e25bf_3.items ≠ [] ∧ (∀ x ∈ check_eed0a35e25bf_3.items, e.item x = .yes) ∧
      relationFact check_eed0a35e25bf_3 e = .yes :=
  recorded_iff check_eed0a35e25bf_3 e
example : tests check_eed0a35e25bf_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四条（节选）　公路建设工程质量监督管理坚持依法管理、分级负责，遵循科学、客观、公开、公平、公正的原则，严格执行基本建设程序，保证工程质量。
并列工作原则逐项记录
-/
def check_296239ff5565_4 : Rule :=
  ⟨"公路建设工程质量监督管理坚持依法管理、分级负责，遵循科学、客观、公开、公平、公正的原则，严格执行基本建设程序，保证工程质量。", ["科学", "客观", "公开", "公平", "公正"], .plain⟩
theorem rule_296239ff5565_4 (e : Evidence) :
    review check_296239ff5565_4 e = .recorded ↔ e.scope check_296239ff5565_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_296239ff5565_4.items ≠ [] ∧ (∀ x ∈ check_296239ff5565_4.items, e.item x = .yes) ∧
      relationFact check_296239ff5565_4 e = .yes :=
  recorded_iff check_296239ff5565_4 e
example : tests check_296239ff5565_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三条（节选）　农村公路是社会公共基础设施，其发展应当遵循统筹规划、因地制宜、安全适用、生态环保和建养管运并重的原则，坚持政府主导、社会参与、分级负责、分类管理。
原则的逐项及关联记录
-/
def check_2cee74f49287_3 : Rule :=
  ⟨"农村公路是社会公共基础设施，其发展应当遵循统筹规划、因地制宜、安全适用、生态环保和建养管运并重的原则，坚持政府主导、社会参与、分级负责、分类管理。", ["统筹规划", "因地制宜", "安全适用", "生态环保和建养管运并重"], .link⟩
theorem rule_2cee74f49287_3 (e : Evidence) :
    review check_2cee74f49287_3 e = .recorded ↔ e.scope check_2cee74f49287_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_2cee74f49287_3.items ≠ [] ∧ (∀ x ∈ check_2cee74f49287_3.items, e.item x = .yes) ∧
      relationFact check_2cee74f49287_3 e = .yes :=
  recorded_iff check_2cee74f49287_3 e
example : tests check_2cee74f49287_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第四条（节选）　实行厂务公开，应当遵循依法、真实、及时、便民的原则。
并列工作原则逐项记录
-/
def check_fcf4b47e77f3_4 : Rule :=
  ⟨"实行厂务公开，应当遵循依法、真实、及时、便民的原则。", ["依法", "真实", "及时", "便民"], .plain⟩
theorem rule_fcf4b47e77f3_4 (e : Evidence) :
    review check_fcf4b47e77f3_4 e = .recorded ↔ e.scope check_fcf4b47e77f3_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_fcf4b47e77f3_4.items ≠ [] ∧ (∀ x ∈ check_fcf4b47e77f3_4.items, e.item x = .yes) ∧
      relationFact check_fcf4b47e77f3_4 e = .yes :=
  recorded_iff check_fcf4b47e77f3_4 e
example : tests check_fcf4b47e77f3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第四条（节选）　对历史文化名城、街区、历史建筑应当坚持有效保护、合理利用、科学管理的原则。
并列工作原则逐项记录
-/
def check_db524b3a98be_4 : Rule :=
  ⟨"对历史文化名城、街区、历史建筑应当坚持有效保护、合理利用、科学管理的原则。", ["有效保护", "合理利用", "科学管理"], .plain⟩
theorem rule_db524b3a98be_4 (e : Evidence) :
    review check_db524b3a98be_4 e = .recorded ↔ e.scope check_db524b3a98be_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_db524b3a98be_4.items ≠ [] ∧ (∀ x ∈ check_db524b3a98be_4.items, e.item x = .yes) ∧
      relationFact check_db524b3a98be_4 e = .yes :=
  recorded_iff check_db524b3a98be_4 e
example : tests check_db524b3a98be_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第五条（节选）　商品交易活动，应当遵守法律、法规，遵循平等自愿、公平竞争、诚实信用的原则。
并列工作原则逐项记录
-/
def check_d1a373923578_5 : Rule :=
  ⟨"商品交易活动，应当遵守法律、法规，遵循平等自愿、公平竞争、诚实信用的原则。", ["平等自愿", "公平竞争", "诚实信用"], .plain⟩
theorem rule_d1a373923578_5 (e : Evidence) :
    review check_d1a373923578_5 e = .recorded ↔ e.scope check_d1a373923578_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_d1a373923578_5.items ≠ [] ∧ (∀ x ∈ check_d1a373923578_5.items, e.item x = .yes) ∧
      relationFact check_d1a373923578_5 e = .yes :=
  recorded_iff check_d1a373923578_5 e
example : tests check_d1a373923578_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第六条（节选）　商品交易市场建设实行谁投资、谁所有、谁受益的原则。
并列工作原则逐项记录
-/
def check_d1a373923578_6 : Rule :=
  ⟨"商品交易市场建设实行谁投资、谁所有、谁受益的原则。", ["谁投资", "谁所有", "谁受益"], .plain⟩
theorem rule_d1a373923578_6 (e : Evidence) :
    review check_d1a373923578_6 e = .recorded ↔ e.scope check_d1a373923578_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_d1a373923578_6.items ≠ [] ∧ (∀ x ∈ check_d1a373923578_6.items, e.item x = .yes) ∧
      relationFact check_d1a373923578_6 e = .yes :=
  recorded_iff check_d1a373923578_6 e
example : tests check_d1a373923578_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第四条（节选）　坎儿井保护、传承和利用工作坚持中国共产党的领导，围绕铸牢中华民族共同体意识、推进中华民族共同体建设，遵循有效保护、科学管理、统筹协调、合理利用的原则，保障坎儿井在用功能的延续，维护坎儿井文化遗产的真实性、完整性和延续性。
并列工作原则逐项记录
-/
def check_b4af8d981ad3_4 : Rule :=
  ⟨"坎儿井保护、传承和利用工作坚持中国共产党的领导，围绕铸牢中华民族共同体意识、推进中华民族共同体建设，遵循有效保护、科学管理、统筹协调、合理利用的原则，保障坎儿井在用功能的延续，维护坎儿井文化遗产的真实性、完整性和延续性。", ["有效保护", "科学管理", "统筹协调", "合理利用"], .plain⟩
theorem rule_b4af8d981ad3_4 (e : Evidence) :
    review check_b4af8d981ad3_4 e = .recorded ↔ e.scope check_b4af8d981ad3_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_b4af8d981ad3_4.items ≠ [] ∧ (∀ x ∈ check_b4af8d981ad3_4.items, e.item x = .yes) ∧
      relationFact check_b4af8d981ad3_4 e = .yes :=
  recorded_iff check_b4af8d981ad3_4 e
example : tests check_b4af8d981ad3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第四条（节选）　天山自然遗产地保护与管理，应当遵循科学规划、统一管理、严格保护、永续利用的原则，妥善处理与自然遗产地经济建设、当地居民生产和生活的关系。
并列工作原则逐项记录
-/
def check_9ad033b7f82c_4 : Rule :=
  ⟨"天山自然遗产地保护与管理，应当遵循科学规划、统一管理、严格保护、永续利用的原则，妥善处理与自然遗产地经济建设、当地居民生产和生活的关系。", ["科学规划", "统一管理", "严格保护", "永续利用"], .plain⟩
theorem rule_9ad033b7f82c_4 (e : Evidence) :
    review check_9ad033b7f82c_4 e = .recorded ↔ e.scope check_9ad033b7f82c_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_9ad033b7f82c_4.items ≠ [] ∧ (∀ x ∈ check_9ad033b7f82c_4.items, e.item x = .yes) ∧
      relationFact check_9ad033b7f82c_4 e = .yes :=
  recorded_iff check_9ad033b7f82c_4 e
example : tests check_9ad033b7f82c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。
并列工作原则逐项记录
-/
def check_8e3612cdba1d_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。", ["预防为主", "保护优先", "全面规划", "综合治理", "因地制宜", "突出重点", "科学管理", "注重效益"], .plain⟩
theorem rule_8e3612cdba1d_3 (e : Evidence) :
    review check_8e3612cdba1d_3 e = .recorded ↔ e.scope check_8e3612cdba1d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_8e3612cdba1d_3.items ≠ [] ∧ (∀ x ∈ check_8e3612cdba1d_3.items, e.item x = .yes) ∧
      relationFact check_8e3612cdba1d_3 e = .yes :=
  recorded_iff check_8e3612cdba1d_3 e
example : tests check_8e3612cdba1d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十三条（节选）　水工程建设和管理实行谁投资、谁受益的原则，并依法保护投资人的合法权益。
并列工作原则逐项记录
-/
def check_c4b4ccb13a8e_13 : Rule :=
  ⟨"水工程建设和管理实行谁投资、谁受益的原则，并依法保护投资人的合法权益。", ["谁投资", "谁受益"], .plain⟩
theorem rule_c4b4ccb13a8e_13 (e : Evidence) :
    review check_c4b4ccb13a8e_13 e = .recorded ↔ e.scope check_c4b4ccb13a8e_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_c4b4ccb13a8e_13.items ≠ [] ∧ (∀ x ∈ check_c4b4ccb13a8e_13.items, e.item x = .yes) ∧
      relationFact check_c4b4ccb13a8e_13 e = .yes :=
  recorded_iff check_c4b4ccb13a8e_13 e
example : tests check_c4b4ccb13a8e_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第三条（节选）　煤炭资源开发坚持统一规划、合理布局、开发利用与保护并重的原则。
原则的逐项及关联记录
-/
def check_c204dc3959b8_3 : Rule :=
  ⟨"煤炭资源开发坚持统一规划、合理布局、开发利用与保护并重的原则。", ["统一规划", "合理布局", "开发利用与保护并重"], .link⟩
theorem rule_c204dc3959b8_3 (e : Evidence) :
    review check_c204dc3959b8_3 e = .recorded ↔ e.scope check_c204dc3959b8_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_c204dc3959b8_3.items ≠ [] ∧ (∀ x ∈ check_c204dc3959b8_3.items, e.item x = .yes) ∧
      relationFact check_c204dc3959b8_3 e = .yes :=
  recorded_iff check_c204dc3959b8_3 e
example : tests check_c204dc3959b8_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五条（节选）　平安建设坚持党的领导，坚持以人民为中心，坚持共建共治共享，坚持系统治理、依法治理、综合治理、源头治理和专项治理，坚持属地管理和谁主管谁负责、谁经营谁负责的原则。
并列工作原则逐项记录
-/
def check_3daff42bd4b6_5 : Rule :=
  ⟨"平安建设坚持党的领导，坚持以人民为中心，坚持共建共治共享，坚持系统治理、依法治理、综合治理、源头治理和专项治理，坚持属地管理和谁主管谁负责、谁经营谁负责的原则。", ["属地管理和谁主管谁负责", "谁经营谁负责"], .plain⟩
theorem rule_3daff42bd4b6_5 (e : Evidence) :
    review check_3daff42bd4b6_5 e = .recorded ↔ e.scope check_3daff42bd4b6_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_3daff42bd4b6_5.items ≠ [] ∧ (∀ x ∈ check_3daff42bd4b6_5.items, e.item x = .yes) ∧
      relationFact check_3daff42bd4b6_5 e = .yes :=
  recorded_iff check_3daff42bd4b6_5 e
example : tests check_3daff42bd4b6_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三条（节选）　爱国卫生工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以人民健康为中心，坚持预防为主、群防群控、科学治理的原则，完善政府主导、部门协作、全民参与的工作机制。
并列工作原则逐项记录
-/
def check_a50b22545b23_3 : Rule :=
  ⟨"爱国卫生工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以人民健康为中心，坚持预防为主、群防群控、科学治理的原则，完善政府主导、部门协作、全民参与的工作机制。", ["预防为主", "群防群控", "科学治理"], .plain⟩
theorem rule_a50b22545b23_3 (e : Evidence) :
    review check_a50b22545b23_3 e = .recorded ↔ e.scope check_a50b22545b23_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a50b22545b23_3.items ≠ [] ∧ (∀ x ∈ check_a50b22545b23_3.items, e.item x = .yes) ∧
      relationFact check_a50b22545b23_3 e = .yes :=
  recorded_iff check_a50b22545b23_3 e
example : tests check_a50b22545b23_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四条（节选）　矿产资源的勘查、开发实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针。
并列工作原则逐项记录
-/
def check_262cd64c1084_4 : Rule :=
  ⟨"矿产资源的勘查、开发实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针。", ["统一规划", "合理布局", "综合勘查", "合理开采和综合利用"], .plain⟩
theorem rule_262cd64c1084_4 (e : Evidence) :
    review check_262cd64c1084_4 e = .recorded ↔ e.scope check_262cd64c1084_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_262cd64c1084_4.items ≠ [] ∧ (∀ x ∈ check_262cd64c1084_4.items, e.item x = .yes) ∧
      relationFact check_262cd64c1084_4 e = .yes :=
  recorded_iff check_262cd64c1084_4 e
example : tests check_262cd64c1084_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四条（节选）　发展老龄事业遵循系统谋划、综合施策、整合资源、协调发展、突出重点、夯实基层的原则。
并列工作原则逐项记录
-/
def check_5483536fd485_4 : Rule :=
  ⟨"发展老龄事业遵循系统谋划、综合施策、整合资源、协调发展、突出重点、夯实基层的原则。", ["系统谋划", "综合施策", "整合资源", "协调发展", "突出重点", "夯实基层"], .plain⟩
theorem rule_5483536fd485_4 (e : Evidence) :
    review check_5483536fd485_4 e = .recorded ↔ e.scope check_5483536fd485_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_5483536fd485_4.items ≠ [] ∧ (∀ x ∈ check_5483536fd485_4.items, e.item x = .yes) ∧
      relationFact check_5483536fd485_4 e = .yes :=
  recorded_iff check_5483536fd485_4 e
example : tests check_5483536fd485_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三条（节选）　质量促进坚持质量第一、效益优先、利民惠民、安全可靠的原则，树立绿色发展导向，构建党委领导、政府主导、部门协同、企业主体、行业自律、社会参与的工作机制。
并列工作原则逐项记录
-/
def check_a65e1a4bdf0d_3 : Rule :=
  ⟨"质量促进坚持质量第一、效益优先、利民惠民、安全可靠的原则，树立绿色发展导向，构建党委领导、政府主导、部门协同、企业主体、行业自律、社会参与的工作机制。", ["质量第一", "效益优先", "利民惠民", "安全可靠"], .plain⟩
theorem rule_a65e1a4bdf0d_3 (e : Evidence) :
    review check_a65e1a4bdf0d_3 e = .recorded ↔ e.scope check_a65e1a4bdf0d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a65e1a4bdf0d_3.items ≠ [] ∧ (∀ x ∈ check_a65e1a4bdf0d_3.items, e.item x = .yes) ∧
      relationFact check_a65e1a4bdf0d_3 e = .yes :=
  recorded_iff check_a65e1a4bdf0d_3 e
example : tests check_a65e1a4bdf0d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第四条（节选）　对野生植物资源坚持以保护恢复为主、积极发展和合理利用的方针。
并列工作原则逐项记录
-/
def check_e2f21b789202_4 : Rule :=
  ⟨"对野生植物资源坚持以保护恢复为主、积极发展和合理利用的方针。", ["以保护恢复为主", "积极发展和合理利用"], .plain⟩
theorem rule_e2f21b789202_4 (e : Evidence) :
    review check_e2f21b789202_4 e = .recorded ↔ e.scope check_e2f21b789202_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_e2f21b789202_4.items ≠ [] ∧ (∀ x ∈ check_e2f21b789202_4.items, e.item x = .yes) ∧
      relationFact check_e2f21b789202_4 e = .yes :=
  recorded_iff check_e2f21b789202_4 e
example : tests check_e2f21b789202_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第三条（节选）　开发区的建设、发展和管理，应当遵循统一规划、市场主导、产业聚集、内引外联、产城融合的原则，有效利用区位优势，优化产业结构，提升综合竞争实力，重点发展农副产品精深加工和纺织服装产业集聚区。
并列工作原则逐项记录
-/
def check_5e04ada246c0_3 : Rule :=
  ⟨"开发区的建设、发展和管理，应当遵循统一规划、市场主导、产业聚集、内引外联、产城融合的原则，有效利用区位优势，优化产业结构，提升综合竞争实力，重点发展农副产品精深加工和纺织服装产业集聚区。", ["统一规划", "市场主导", "产业聚集", "内引外联", "产城融合"], .plain⟩
theorem rule_5e04ada246c0_3 (e : Evidence) :
    review check_5e04ada246c0_3 e = .recorded ↔ e.scope check_5e04ada246c0_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_5e04ada246c0_3.items ≠ [] ∧ (∀ x ∈ check_5e04ada246c0_3.items, e.item x = .yes) ∧
      relationFact check_5e04ada246c0_3 e = .yes :=
  recorded_iff check_5e04ada246c0_3 e
example : tests check_5e04ada246c0_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
