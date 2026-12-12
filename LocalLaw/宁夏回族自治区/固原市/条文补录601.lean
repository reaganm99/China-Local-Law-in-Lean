import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第十一条（节选）　调整立法规划和年度立法计划的，应当在报送常务委员会主任会议前，向自治区人民代表大会法制委员会和常务委员会法制工作委员会征求意见。
分句条件义务
-/
def check_c1a3abfdb4f8_11 : Branch := ⟨.d, "调整立法规划和年度立法计划的", "", "在报送常务委员会主任会议前，向自治区人民代表大会法制委员会和常务委员会法制工作委员会征求意见", ""⟩
theorem rule_c1a3abfdb4f8_11 (e) :
    evaluate check_c1a3abfdb4f8_11 e = .opposed ↔ Violated check_c1a3abfdb4f8_11 e :=
  conflict_iff _ _
example : tests check_c1a3abfdb4f8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十九条（节选）　所在地的文物行政主管部门接到报告后，应当依法采取保护措施，并及时向自治区人民政府文物行政主管部门报告。
条件下的两项义务
-/
def check_0562b9d3673a_19 : Branch := ⟨.dd, "所在地的文物行政主管部门接到报告后", "", "依法采取保护措施", "及时向自治区人民政府文物行政主管部门报告"⟩
theorem rule_0562b9d3673a_19 (e) :
    evaluate check_0562b9d3673a_19 e = .opposed ↔ Violated check_0562b9d3673a_19 e :=
  conflict_iff _ _
example : tests check_0562b9d3673a_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十八条（节选）　城市道路积水和降雪、结冰影响通行安全的，市、县（区）人民政府、城市市容管理部门、街道办事处、居民委员会应当及时组织清除。
分句条件义务
-/
def check_dca5e18cc380_18 : Branch := ⟨.d, "城市道路积水和降雪、结冰影响通行安全的", "市、县（区）人民政府、城市市容管理部门、街道办事处、居民委员会", "及时组织清除", ""⟩
theorem rule_dca5e18cc380_18 (e) :
    evaluate check_dca5e18cc380_18 e = .opposed ↔ Violated check_dca5e18cc380_18 e :=
  conflict_iff _ _
example : tests check_dca5e18cc380_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第八条（节选）　在城市道路或者其他公共设施场所设置的井盖、沟盖、篦子等设施发生缺失、破损、移位的，责任单位应当设立警示标志，并及时修复。
条件下的两项义务
-/
def check_e7fe43f9acce_8 : Branch := ⟨.dd, "在城市道路或者其他公共设施场所设置的井盖、沟盖、篦子等设施发生缺失、破损、移位的", "责任单位", "设立警示标志", "及时修复"⟩
theorem rule_e7fe43f9acce_8 (e) :
    evaluate check_e7fe43f9acce_8 e = .opposed ↔ Violated check_e7fe43f9acce_8 e :=
  conflict_iff _ _
example : tests check_e7fe43f9acce_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
