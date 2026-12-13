import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第八条（节选）　农田地膜生产者、销售者、使用者负有回收废旧农田地膜的责任。
特定人义务与承担记录
-/
def check_dc94de050e7d_8 : Rule :=
  ⟨"本条适用范围与共同条件", "农田地膜生产者、销售者、使用者", "", "回收废旧农田地膜的责任", .duty⟩
theorem rule_dc94de050e7d_8 (e : Evidence) :
    review check_dc94de050e7d_8 e = outcome check_dc94de050e7d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc94de050e7d_8.context = .yes ∧ e.party check_dc94de050e7d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc94de050e7d_8.action = .yes ∧ qualification check_dc94de050e7d_8 e = .yes :=
  review_iff check_dc94de050e7d_8 e
example : tests check_dc94de050e7d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十九条（节选）　农民专业合作社享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠。
特定人享有权益或待遇的条件
-/
def check_1bb28c7ffae0_29 : Rule :=
  ⟨"农民专业合作社", "本分句依上下文确定的适用主体", "", "国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠", .right⟩
theorem rule_1bb28c7ffae0_29 (e : Evidence) :
    review check_1bb28c7ffae0_29 e = outcome check_1bb28c7ffae0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb28c7ffae0_29.context = .yes ∧ e.party check_1bb28c7ffae0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb28c7ffae0_29.action = .yes ∧ qualification check_1bb28c7ffae0_29 e = .yes :=
  review_iff check_1bb28c7ffae0_29 e
example : tests check_1bb28c7ffae0_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十五条（节选）　农民专业合作社及其成员运输鲜活农产品的车辆，享受鲜活农产品绿色通道政策。
特定人享有权益或待遇的条件
-/
def check_1bb28c7ffae0_35 : Rule :=
  ⟨"农民专业合作社及其成员运输鲜活农产品的车辆，", "本分句依上下文确定的适用主体", "", "鲜活农产品绿色通道政策", .right⟩
theorem rule_1bb28c7ffae0_35 (e : Evidence) :
    review check_1bb28c7ffae0_35 e = outcome check_1bb28c7ffae0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb28c7ffae0_35.context = .yes ∧ e.party check_1bb28c7ffae0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb28c7ffae0_35.action = .yes ∧ qualification check_1bb28c7ffae0_35 e = .yes :=
  review_iff check_1bb28c7ffae0_35 e
example : tests check_1bb28c7ffae0_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十条（节选）　从事特殊教育的教师享受国家和自治区规定的特殊教育岗位津贴和补贴。
特定人享有权益或待遇的条件
-/
def check_9ed8dc006024_20 : Rule :=
  ⟨"从事特殊教育的教师", "本分句依上下文确定的适用主体", "", "国家和自治区规定的特殊教育岗位津贴和补贴", .right⟩
theorem rule_9ed8dc006024_20 (e : Evidence) :
    review check_9ed8dc006024_20 e = outcome check_9ed8dc006024_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ed8dc006024_20.context = .yes ∧ e.party check_9ed8dc006024_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ed8dc006024_20.action = .yes ∧ qualification check_9ed8dc006024_20 e = .yes :=
  review_iff check_9ed8dc006024_20 e
example : tests check_9ed8dc006024_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第九条（节选）　流动人口依法享有政治、经济、文化、社会以及人身、财产等各项权利和居住地提供的基本公共服务。
特定人享有权益或待遇的条件
-/
def check_d4995dd07292_9 : Rule :=
  ⟨"流动人口依法", "本分句依上下文确定的适用主体", "", "政治、经济、文化、社会以及人身、财产等各项权利和居住地提供的基本公共服务", .right⟩
theorem rule_d4995dd07292_9 (e : Evidence) :
    review check_d4995dd07292_9 e = outcome check_d4995dd07292_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_9.context = .yes ∧ e.party check_d4995dd07292_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_9.action = .yes ∧ qualification check_d4995dd07292_9 e = .yes :=
  review_iff check_d4995dd07292_9 e
example : tests check_d4995dd07292_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十六条（节选）　开发区内的各类企业享受国家、自治区及本市对开发区企业规定的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_a07bc7351f03_26 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区内的各类企业", "", "国家、自治区及本市对开发区企业规定的优惠待遇", .right⟩
theorem rule_a07bc7351f03_26 (e : Evidence) :
    review check_a07bc7351f03_26 e = outcome check_a07bc7351f03_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a07bc7351f03_26.context = .yes ∧ e.party check_a07bc7351f03_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a07bc7351f03_26.action = .yes ∧ qualification check_a07bc7351f03_26 e = .yes :=
  review_iff check_a07bc7351f03_26 e
example : tests check_a07bc7351f03_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十八条（节选）　在开发区投资的客商，在落户、子女人学人托、就业、社会保险等方面与本市居民享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_a07bc7351f03_28 : Rule :=
  ⟨"在开发区投资的客商", "在落户、子女人学人托、就业、社会保险等方面与本市居民", "", "同等待遇", .right⟩
theorem rule_a07bc7351f03_28 (e : Evidence) :
    review check_a07bc7351f03_28 e = outcome check_a07bc7351f03_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a07bc7351f03_28.context = .yes ∧ e.party check_a07bc7351f03_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a07bc7351f03_28.action = .yes ∧ qualification check_a07bc7351f03_28 e = .yes :=
  review_iff check_a07bc7351f03_28 e
example : tests check_a07bc7351f03_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十九条（节选）　华侨和香港、澳门、台湾同胞在开发区投资兴办的企业享受外商投资企业的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_a07bc7351f03_29 : Rule :=
  ⟨"本条适用范围与共同条件", "华侨和香港、澳门、台湾同胞在开发区投资兴办的企业", "", "外商投资企业的优惠待遇", .right⟩
theorem rule_a07bc7351f03_29 (e : Evidence) :
    review check_a07bc7351f03_29 e = outcome check_a07bc7351f03_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a07bc7351f03_29.context = .yes ∧ e.party check_a07bc7351f03_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a07bc7351f03_29.action = .yes ∧ qualification check_a07bc7351f03_29 e = .yes :=
  review_iff check_a07bc7351f03_29 e
example : tests check_a07bc7351f03_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十三条（节选）　开发区内的各类企业享受国家、自治区、兵团及阿拉尔市规定的各项优惠待遇。
特定人享有权益或待遇的条件
-/
def check_5e04ada246c0_23 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区内的各类企业", "", "国家、自治区、兵团及阿拉尔市规定的各项优惠待遇", .right⟩
theorem rule_5e04ada246c0_23 (e : Evidence) :
    review check_5e04ada246c0_23 e = outcome check_5e04ada246c0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e04ada246c0_23.context = .yes ∧ e.party check_5e04ada246c0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e04ada246c0_23.action = .yes ∧ qualification check_5e04ada246c0_23 e = .yes :=
  review_iff check_5e04ada246c0_23 e
example : tests check_5e04ada246c0_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十五条（节选）　开发区从业人员在落户、子女入学入托、就业、社会保障等方面与阿拉尔市居民享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_5e04ada246c0_25 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区从业人员在落户、子女入学入托、就业、社会保障等方面与阿拉尔市居民", "", "同等待遇", .right⟩
theorem rule_5e04ada246c0_25 (e : Evidence) :
    review check_5e04ada246c0_25 e = outcome check_5e04ada246c0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e04ada246c0_25.context = .yes ∧ e.party check_5e04ada246c0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e04ada246c0_25.action = .yes ∧ qualification check_5e04ada246c0_25 e = .yes :=
  review_iff check_5e04ada246c0_25 e
example : tests check_5e04ada246c0_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
