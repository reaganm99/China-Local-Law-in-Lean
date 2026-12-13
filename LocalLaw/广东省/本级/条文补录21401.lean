import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第八条（节选）　企业和实行企业化管理的事业单位研究和开发新技术、新产品、新工艺的费用，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_507b1c70ffe5_8 : Rule :=
  ⟨"企业和实行企业化管理的事业单位研究和开发新技术、新产品、新工艺的费用，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_507b1c70ffe5_8 (e : Evidence) :
    review check_507b1c70ffe5_8 e = outcome check_507b1c70ffe5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_507b1c70ffe5_8.context = .yes ∧ e.party check_507b1c70ffe5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_507b1c70ffe5_8.action = .yes ∧ qualification check_507b1c70ffe5_8 e = .yes :=
  review_iff check_507b1c70ffe5_8 e
example : tests check_507b1c70ffe5_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第九条（节选）　单位和个人从事专利技术转让、技术开发业务和与之相关的技术咨询、技术服务业务取得的收入，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_507b1c70ffe5_9 : Rule :=
  ⟨"单位和个人从事专利技术转让、技术开发业务和与之相关的技术咨询、技术服务业务取得的收入，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_507b1c70ffe5_9 (e : Evidence) :
    review check_507b1c70ffe5_9 e = outcome check_507b1c70ffe5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_507b1c70ffe5_9.context = .yes ∧ e.party check_507b1c70ffe5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_507b1c70ffe5_9.action = .yes ∧ qualification check_507b1c70ffe5_9 e = .yes :=
  review_iff check_507b1c70ffe5_9 e
example : tests check_507b1c70ffe5_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第十六条（节选）　华侨捐赠兴办公益事业依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_6653551a691d_16 : Rule :=
  ⟨"华侨捐赠兴办公益事业依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_6653551a691d_16 (e : Evidence) :
    review check_6653551a691d_16 e = outcome check_6653551a691d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6653551a691d_16.context = .yes ∧ e.party check_6653551a691d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6653551a691d_16.action = .yes ∧ qualification check_6653551a691d_16 e = .yes :=
  review_iff check_6653551a691d_16 e
example : tests check_6653551a691d_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十一条（节选）　职工和职工代表对本企业公开的有关重大决策和生产经营管理的重大事项依法负有保守秘密的义务。
特定人义务与承担记录
-/
def check_49e727816ee5_11 : Rule :=
  ⟨"职工和职工代表对本企业公开的有关重大决策和生产经营管理的重大事项依法", "本分句依上下文确定的适用主体", "", "保守秘密的义务", .duty⟩
theorem rule_49e727816ee5_11 (e : Evidence) :
    review check_49e727816ee5_11 e = outcome check_49e727816ee5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e727816ee5_11.context = .yes ∧ e.party check_49e727816ee5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e727816ee5_11.action = .yes ∧ qualification check_49e727816ee5_11 e = .yes :=
  review_iff check_49e727816ee5_11 e
example : tests check_49e727816ee5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十三条（节选）　商事主体只能使用一个名称，经登记机关核准登记的名称在规定的范围内享有专用权。
特定人享有权益或待遇的条件
-/
def check_9722add26f57_13 : Rule :=
  ⟨"商事主体只能使用一个名称，经登记机关核准登记的名称在规定的范围内", "本分句依上下文确定的适用主体", "", "专用权", .right⟩
theorem rule_9722add26f57_13 (e : Evidence) :
    review check_9722add26f57_13 e = outcome check_9722add26f57_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_13.context = .yes ∧ e.party check_9722add26f57_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_13.action = .yes ∧ qualification check_9722add26f57_13 e = .yes :=
  review_iff check_9722add26f57_13 e
example : tests check_9722add26f57_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十八条（节选）　台湾同胞投资者及其随行眷属，以及受聘于台湾同胞投资企业的台湾同胞，在本省购房、购物、住宿、医疗、参观旅游点、安装使用通讯设备、乘坐省内车船和子女入托入学等方面，享受本省居民同等待遇。
特定人享有权益或待遇的条件
-/
def check_96c1fcec6903_18 : Rule :=
  ⟨"台湾同胞投资者及其随行眷属，以及受聘于台湾同胞投资企业的台湾同胞，在本省购房、购物、住宿、医疗、参观旅游点、安装使用通讯设备、乘坐省内车船和子女入托入学等方面，", "本分句依上下文确定的适用主体", "", "本省居民同等待遇", .right⟩
theorem rule_96c1fcec6903_18 (e : Evidence) :
    review check_96c1fcec6903_18 e = outcome check_96c1fcec6903_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_96c1fcec6903_18.context = .yes ∧ e.party check_96c1fcec6903_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96c1fcec6903_18.action = .yes ∧ qualification check_96c1fcec6903_18 e = .yes :=
  review_iff check_96c1fcec6903_18 e
example : tests check_96c1fcec6903_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十条（节选）　出资人要求取得合理回报的民办学校享受国家规定的税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_3af66db4b8d8_30 : Rule :=
  ⟨"本条适用范围与共同条件", "出资人要求取得合理回报的民办学校", "", "国家规定的税收优惠政策", .right⟩
theorem rule_3af66db4b8d8_30 (e : Evidence) :
    review check_3af66db4b8d8_30 e = outcome check_3af66db4b8d8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3af66db4b8d8_30.context = .yes ∧ e.party check_3af66db4b8d8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3af66db4b8d8_30.action = .yes ∧ qualification check_3af66db4b8d8_30 e = .yes :=
  review_iff check_3af66db4b8d8_30 e
example : tests check_3af66db4b8d8_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十七条（节选）　集体所有制企业、事业单位的归侨、侨眷职工的出境探亲待遇，按照国家机关和国有企业、事业单位归侨、侨眷职工的出境探亲待遇办理，并享受所在单位同等条件人员同等待遇。
特定人享有权益或待遇的条件
-/
def check_a17c065ff8c9_17 : Rule :=
  ⟨"集体所有制企业、事业单位的归侨、侨眷职工的出境探亲待遇，按照国家机关和国有企业、事业单位归侨、侨眷职工的出境探亲待遇办理，并", "本分句依上下文确定的适用主体", "", "所在单位同等条件人员同等待遇", .right⟩
theorem rule_a17c065ff8c9_17 (e : Evidence) :
    review check_a17c065ff8c9_17 e = outcome check_a17c065ff8c9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17c065ff8c9_17.context = .yes ∧ e.party check_a17c065ff8c9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17c065ff8c9_17.action = .yes ∧ qualification check_a17c065ff8c9_17 e = .yes :=
  review_iff check_a17c065ff8c9_17 e
example : tests check_a17c065ff8c9_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十三条（节选）　从事标准化相关工作的单位和个人，对工作中获悉的商业秘密负有保密义务。
特定人义务与承担记录
-/
def check_847b7b9ab5dc_43 : Rule :=
  ⟨"从事标准化相关工作的单位和个人，对工作中获悉的商业秘密", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_847b7b9ab5dc_43 (e : Evidence) :
    review check_847b7b9ab5dc_43 e = outcome check_847b7b9ab5dc_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_847b7b9ab5dc_43.context = .yes ∧ e.party check_847b7b9ab5dc_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847b7b9ab5dc_43.action = .yes ∧ qualification check_847b7b9ab5dc_43 e = .yes :=
  review_iff check_847b7b9ab5dc_43 e
example : tests check_847b7b9ab5dc_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第九条（节选）　由社会资金依法投资建设的渔港，投资人按照投资协议，享有权益，承担义务。
特定人享有权益或待遇的条件
-/
def check_1f04223f90c3_9 : Rule :=
  ⟨"由社会资金依法投资建设的渔港，投资人按照投资协议，", "本分句依上下文确定的适用主体", "", "权益", .right⟩
theorem rule_1f04223f90c3_9 (e : Evidence) :
    review check_1f04223f90c3_9 e = outcome check_1f04223f90c3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f04223f90c3_9.context = .yes ∧ e.party check_1f04223f90c3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f04223f90c3_9.action = .yes ∧ qualification check_1f04223f90c3_9 e = .yes :=
  review_iff check_1f04223f90c3_9 e
example : tests check_1f04223f90c3_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十五条（节选）　自然人、法人以及其他组织向红十字会捐赠财产，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_fc2036c8f60a_35 : Rule :=
  ⟨"自然人、法人以及其他组织向红十字会捐赠财产，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_fc2036c8f60a_35 (e : Evidence) :
    review check_fc2036c8f60a_35 e = outcome check_fc2036c8f60a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc2036c8f60a_35.context = .yes ∧ e.party check_fc2036c8f60a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc2036c8f60a_35.action = .yes ∧ qualification check_fc2036c8f60a_35 e = .yes :=
  review_iff check_fc2036c8f60a_35 e
example : tests check_fc2036c8f60a_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十七条（节选）　科研机构、大专院校和节能技术服务机构以及其他企业、事业单位为用能单位提供节能咨询和节能新技术、新工艺、新材料、新设备（产品）等技术服务，所取得的技术性服务收入享受国家和省的有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_50409fafc431_47 : Rule :=
  ⟨"科研机构、大专院校和节能技术服务机构以及其他企业、事业单位为用能单位提供节能咨询和节能新技术、新工艺、新材料、新设备（产品）等技术服务，所取得的技术性服务收入", "本分句依上下文确定的适用主体", "", "国家和省的有关优惠政策", .right⟩
theorem rule_50409fafc431_47 (e : Evidence) :
    review check_50409fafc431_47 e = outcome check_50409fafc431_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_50409fafc431_47.context = .yes ∧ e.party check_50409fafc431_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50409fafc431_47.action = .yes ∧ qualification check_50409fafc431_47 e = .yes :=
  review_iff check_50409fafc431_47 e
example : tests check_50409fafc431_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十三条（节选）　参加工伤保险的见义勇为人员，依法享受工伤保险待遇。
特定人享有权益或待遇的条件
-/
def check_7bee37c14c0c_23 : Rule :=
  ⟨"参加工伤保险的见义勇为人员，依法", "本分句依上下文确定的适用主体", "", "工伤保险待遇", .right⟩
theorem rule_7bee37c14c0c_23 (e : Evidence) :
    review check_7bee37c14c0c_23 e = outcome check_7bee37c14c0c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bee37c14c0c_23.context = .yes ∧ e.party check_7bee37c14c0c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bee37c14c0c_23.action = .yes ∧ qualification check_7bee37c14c0c_23 e = .yes :=
  review_iff check_7bee37c14c0c_23 e
example : tests check_7bee37c14c0c_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
