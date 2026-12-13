import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十条（节选）　华侨投资者本人及其具有华侨身份的配偶、子女和所聘华侨员工依法参加工作单位所在地的城镇职工社会保险或者居住地的城镇居民社会保险，参保缴费、转移接续、待遇享受等办法与当地参保人员相同；
特定人享有权益或待遇的条件
-/
def check_1787c6279cac_20 : Rule :=
  ⟨"华侨投资者本人及其具有华侨身份的配偶、子女和所聘华侨员工依法参加工作单位所在地的城镇职工社会保险或者居住地的城镇居民社会保险，参保缴费、转移接续、待遇", "本分句依上下文确定的适用主体", "", "等办法与当地参保人员相同", .right⟩
theorem rule_1787c6279cac_20 (e : Evidence) :
    review check_1787c6279cac_20 e = outcome check_1787c6279cac_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1787c6279cac_20.context = .yes ∧ e.party check_1787c6279cac_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1787c6279cac_20.action = .yes ∧ qualification check_1787c6279cac_20 e = .yes :=
  review_iff check_1787c6279cac_20 e
example : tests check_1787c6279cac_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十五条（节选）　台湾同胞投资企业或者个体工商户享受本省颁布的投资及与投资相关的各项扶持发展的政策和服务。
特定人享有权益或待遇的条件
-/
def check_0ceedc21338d_15 : Rule :=
  ⟨"台湾同胞投资企业或者个体工商户", "本分句依上下文确定的适用主体", "", "本省颁布的投资及与投资相关的各项扶持发展的政策和服务", .right⟩
theorem rule_0ceedc21338d_15 (e : Evidence) :
    review check_0ceedc21338d_15 e = outcome check_0ceedc21338d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ceedc21338d_15.context = .yes ∧ e.party check_0ceedc21338d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ceedc21338d_15.action = .yes ∧ qualification check_0ceedc21338d_15 e = .yes :=
  review_iff check_0ceedc21338d_15 e
example : tests check_0ceedc21338d_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十六条（节选）　港澳青年人才在本省创新创业，享受国家和省规定的各项人才政策，以及创业项目扶持、融资支持、生产经营场所使用等有关政策和服务。
特定人享有权益或待遇的条件
-/
def check_9387840c209b_26 : Rule :=
  ⟨"港澳青年人才在本省创新创业，", "本分句依上下文确定的适用主体", "", "国家和省规定的各项人才政策，以及创业项目扶持、融资支持、生产经营场所使用等有关政策和服务", .right⟩
theorem rule_9387840c209b_26 (e : Evidence) :
    review check_9387840c209b_26 e = outcome check_9387840c209b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9387840c209b_26.context = .yes ∧ e.party check_9387840c209b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9387840c209b_26.action = .yes ∧ qualification check_9387840c209b_26 e = .yes :=
  review_iff check_9387840c209b_26 e
example : tests check_9387840c209b_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十四条（节选）　农村集体经济组织享受国家和省规定的税费优惠。
特定人享有权益或待遇的条件
-/
def check_59d375b99fa9_54 : Rule :=
  ⟨"本条适用范围与共同条件", "农村集体经济组织", "", "国家和省规定的税费优惠", .right⟩
theorem rule_59d375b99fa9_54 (e : Evidence) :
    review check_59d375b99fa9_54 e = outcome check_59d375b99fa9_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_59d375b99fa9_54.context = .yes ∧ e.party check_59d375b99fa9_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59d375b99fa9_54.action = .yes ∧ qualification check_59d375b99fa9_54 e = .yes :=
  review_iff check_59d375b99fa9_54 e
example : tests check_59d375b99fa9_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第九条（节选）　对违反捐赠人意愿的行为，捐赠人有权向县级以上地方人民政府及其侨务部门和有关部门投诉，受理投诉的机关应当及时予以处理。
特定人享有权益或待遇的条件
-/
def check_920ea95cbe14_9 : Rule :=
  ⟨"对违反捐赠人意愿的行为，捐赠人", "本分句依上下文确定的适用主体", "", "向县级以上地方人民政府及其侨务部门和有关部门投诉", .right⟩
theorem rule_920ea95cbe14_9 (e : Evidence) :
    review check_920ea95cbe14_9 e = outcome check_920ea95cbe14_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_920ea95cbe14_9.context = .yes ∧ e.party check_920ea95cbe14_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_920ea95cbe14_9.action = .yes ∧ qualification check_920ea95cbe14_9 e = .yes :=
  review_iff check_920ea95cbe14_9 e
example : tests check_920ea95cbe14_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十六条（节选）　检验检测机构及其人员对在检验检测活动中知悉的国家秘密、工作秘密、商业秘密和个人隐私负有保密义务。
特定人义务与承担记录
-/
def check_b8e7e3acf88d_16 : Rule :=
  ⟨"检验检测机构及其人员对在检验检测活动中知悉的国家秘密、工作秘密、商业秘密和个人隐私", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_b8e7e3acf88d_16 (e : Evidence) :
    review check_b8e7e3acf88d_16 e = outcome check_b8e7e3acf88d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e7e3acf88d_16.context = .yes ∧ e.party check_b8e7e3acf88d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e7e3acf88d_16.action = .yes ∧ qualification check_b8e7e3acf88d_16 e = .yes :=
  review_iff check_b8e7e3acf88d_16 e
example : tests check_b8e7e3acf88d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第五十四条（节选）　物业服务企业享受国家和省有关现代服务业规定的税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_4ba1afce5484_54 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业", "", "国家和省有关现代服务业规定的税收优惠政策", .right⟩
theorem rule_4ba1afce5484_54 (e : Evidence) :
    review check_4ba1afce5484_54 e = outcome check_4ba1afce5484_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_54.context = .yes ∧ e.party check_4ba1afce5484_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_54.action = .yes ∧ qualification check_4ba1afce5484_54 e = .yes :=
  review_iff check_4ba1afce5484_54 e
example : tests check_4ba1afce5484_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四十三条（节选）　参保单位、参保人员、社会组织、新闻媒体等参与社会保险基金社会监督，依法享有社会监督权利，履行社会监督义务，承担社会监督责任。
特定人享有权益或待遇的条件
-/
def check_c4ffbea6240c_43 : Rule :=
  ⟨"参保单位、参保人员、社会组织、新闻媒体等参与社会保险基金社会监督，依法", "本分句依上下文确定的适用主体", "", "社会监督权利", .right⟩
theorem rule_c4ffbea6240c_43 (e : Evidence) :
    review check_c4ffbea6240c_43 e = outcome check_c4ffbea6240c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4ffbea6240c_43.context = .yes ∧ e.party check_c4ffbea6240c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4ffbea6240c_43.action = .yes ∧ qualification check_c4ffbea6240c_43 e = .yes :=
  review_iff check_c4ffbea6240c_43 e
example : tests check_c4ffbea6240c_43 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
