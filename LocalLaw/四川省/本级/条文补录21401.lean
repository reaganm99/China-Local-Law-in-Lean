import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第七条（节选）　农户内家庭成员依法平等享有承包土地的各项权益。
特定人享有权益或待遇的条件
-/
def check_80fe59cdfa5f_7 : Rule :=
  ⟨"农户内家庭成员依法平等", "本分句依上下文确定的适用主体", "", "承包土地的各项权益", .right⟩
theorem rule_80fe59cdfa5f_7 (e : Evidence) :
    review check_80fe59cdfa5f_7 e = outcome check_80fe59cdfa5f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_80fe59cdfa5f_7.context = .yes ∧ e.party check_80fe59cdfa5f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80fe59cdfa5f_7.action = .yes ∧ qualification check_80fe59cdfa5f_7 e = .yes :=
  review_iff check_80fe59cdfa5f_7 e
example : tests check_80fe59cdfa5f_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十八条（节选）　生产者、销售者等有关人员有责任协助产品质量监督管理的国家工作人员依法执行职务。
特定人义务与承担记录
-/
def check_cbb4cd943c9c_28 : Rule :=
  ⟨"本条适用范围与共同条件", "生产者、销售者等有关人员", "", "协助产品质量监督管理的国家工作人员依法执行职务", .duty⟩
theorem rule_cbb4cd943c9c_28 (e : Evidence) :
    review check_cbb4cd943c9c_28 e = outcome check_cbb4cd943c9c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb4cd943c9c_28.context = .yes ∧ e.party check_cbb4cd943c9c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb4cd943c9c_28.action = .yes ∧ qualification check_cbb4cd943c9c_28 e = .yes :=
  review_iff check_cbb4cd943c9c_28 e
example : tests check_cbb4cd943c9c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第五条（节选）　企业作为技术创新的主体，在技术创新决策、经费投入、研究开发、科技人力资源开发、风险承担和利益分配等方面依法享有自主权。
特定人享有权益或待遇的条件
-/
def check_6672fb9fa0a5_5 : Rule :=
  ⟨"企业作为技术创新的主体，在技术创新决策、经费投入、研究开发、科技人力资源开发、风险承担和利益分配等方面依法", "本分句依上下文确定的适用主体", "", "自主权", .right⟩
theorem rule_6672fb9fa0a5_5 (e : Evidence) :
    review check_6672fb9fa0a5_5 e = outcome check_6672fb9fa0a5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6672fb9fa0a5_5.context = .yes ∧ e.party check_6672fb9fa0a5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6672fb9fa0a5_5.action = .yes ∧ qualification check_6672fb9fa0a5_5 e = .yes :=
  review_iff check_6672fb9fa0a5_5 e
example : tests check_6672fb9fa0a5_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十二条（节选）　企业对违反本条例规定要求其提供人力、物力和财力的行为，有权向各级人民政府主管机关或财政、物价等有关部门检举、控告，由有关部门依法查处。
特定人享有权益或待遇的条件
-/
def check_7cfa0f38d60f_12 : Rule :=
  ⟨"企业对违反本条例规定要求其提供人力、物力和财力的行为，", "本分句依上下文确定的适用主体", "", "向各级人民政府主管机关或财政、物价等有关部门检举、控告", .right⟩
theorem rule_7cfa0f38d60f_12 (e : Evidence) :
    review check_7cfa0f38d60f_12 e = outcome check_7cfa0f38d60f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfa0f38d60f_12.context = .yes ∧ e.party check_7cfa0f38d60f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfa0f38d60f_12.action = .yes ∧ qualification check_7cfa0f38d60f_12 e = .yes :=
  review_iff check_7cfa0f38d60f_12 e
example : tests check_7cfa0f38d60f_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十五条（节选）　集体经济组织和个人投资建设的农村机电提灌站，享有法定的权益。
特定人享有权益或待遇的条件
-/
def check_b6471b7a2ca4_15 : Rule :=
  ⟨"集体经济组织和个人投资建设的农村机电提灌站，", "本分句依上下文确定的适用主体", "", "法定的权益", .right⟩
theorem rule_b6471b7a2ca4_15 (e : Evidence) :
    review check_b6471b7a2ca4_15 e = outcome check_b6471b7a2ca4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6471b7a2ca4_15.context = .yes ∧ e.party check_b6471b7a2ca4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6471b7a2ca4_15.action = .yes ∧ qualification check_b6471b7a2ca4_15 e = .yes :=
  review_iff check_b6471b7a2ca4_15 e
example : tests check_b6471b7a2ca4_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十八条（节选）　华侨在四川投资的企业，捐赠其合法利润或者其生产的产品用于公益事业，依法享受国家税收优惠。
特定人享有权益或待遇的条件
-/
def check_98f9dab39c31_18 : Rule :=
  ⟨"华侨在四川投资的企业，捐赠其合法利润或者其生产的产品用于公益事业，依法", "本分句依上下文确定的适用主体", "", "国家税收优惠", .right⟩
theorem rule_98f9dab39c31_18 (e : Evidence) :
    review check_98f9dab39c31_18 e = outcome check_98f9dab39c31_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_98f9dab39c31_18.context = .yes ∧ e.party check_98f9dab39c31_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98f9dab39c31_18.action = .yes ∧ qualification check_98f9dab39c31_18 e = .yes :=
  review_iff check_98f9dab39c31_18 e
example : tests check_98f9dab39c31_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十二条（节选）　参加基本医疗保险的华侨，按照国家、本省及参保所在地有关规定享受医疗保险待遇。
特定人享有权益或待遇的条件
-/
def check_3b792411e3e0_22 : Rule :=
  ⟨"参加基本医疗保险的华侨", "按照国家、本省及参保所在地有关规定", "", "医疗保险待遇", .right⟩
theorem rule_3b792411e3e0_22 (e : Evidence) :
    review check_3b792411e3e0_22 e = outcome check_3b792411e3e0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b792411e3e0_22.context = .yes ∧ e.party check_3b792411e3e0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b792411e3e0_22.action = .yes ∧ qualification check_3b792411e3e0_22 e = .yes :=
  review_iff check_3b792411e3e0_22 e
example : tests check_3b792411e3e0_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十四条（节选）　对不适航船舶或发生水路交通事故未按规定向事故处理机关提交担保手续的船舶，航务管理机构有权禁止其离港、令其停航或驶向指定地点。
特定人享有权益或待遇的条件
-/
def check_5395ba9b949f_44 : Rule :=
  ⟨"对不适航船舶或发生水路交通事故未按规定向事故处理机关提交担保手续的船舶", "航务管理机构", "", "禁止其离港、令其停航或驶向指定地点", .right⟩
theorem rule_5395ba9b949f_44 (e : Evidence) :
    review check_5395ba9b949f_44 e = outcome check_5395ba9b949f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5395ba9b949f_44.context = .yes ∧ e.party check_5395ba9b949f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5395ba9b949f_44.action = .yes ∧ qualification check_5395ba9b949f_44 e = .yes :=
  review_iff check_5395ba9b949f_44 e
example : tests check_5395ba9b949f_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
