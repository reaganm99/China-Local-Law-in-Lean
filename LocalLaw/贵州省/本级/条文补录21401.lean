import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十一条（节选）　供销合作社对合法拥有的各种形式的资产，依法享有占有、使用、收益、处分的权利。
特定人享有权益或待遇的条件
-/
def check_8cb4a4378733_11 : Rule :=
  ⟨"供销合作社对合法拥有的各种形式的资产，依法", "本分句依上下文确定的适用主体", "", "占有、使用、收益、处分的权利", .right⟩
theorem rule_8cb4a4378733_11 (e : Evidence) :
    review check_8cb4a4378733_11 e = outcome check_8cb4a4378733_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cb4a4378733_11.context = .yes ∧ e.party check_8cb4a4378733_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cb4a4378733_11.action = .yes ∧ qualification check_8cb4a4378733_11 e = .yes :=
  review_iff check_8cb4a4378733_11 e
example : tests check_8cb4a4378733_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十二条（节选）　供销合作社理事会是本级供销合作社及所属单位社有资产所有权的代表和管理者，按照出资额依法享有所有者的资产收益、重大决策和选择管理者等权利。
特定人享有权益或待遇的条件
-/
def check_8cb4a4378733_12 : Rule :=
  ⟨"供销合作社理事会是本级供销合作社及所属单位社有资产所有权的代表和管理者，按照出资额依法", "本分句依上下文确定的适用主体", "", "所有者的资产收益、重大决策和选择管理者等权利", .right⟩
theorem rule_8cb4a4378733_12 (e : Evidence) :
    review check_8cb4a4378733_12 e = outcome check_8cb4a4378733_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cb4a4378733_12.context = .yes ∧ e.party check_8cb4a4378733_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cb4a4378733_12.action = .yes ∧ qualification check_8cb4a4378733_12 e = .yes :=
  review_iff check_8cb4a4378733_12 e
example : tests check_8cb4a4378733_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六十二条（节选）　养老服务组织聘用的医护人员，在职称评定、职业技能培训等方面与医疗机构同类专业技术人员享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_452161a4cf5b_62 : Rule :=
  ⟨"养老服务组织聘用的医护人员", "在职称评定、职业技能培训等方面与医疗机构同类专业技术人员", "", "同等待遇", .right⟩
theorem rule_452161a4cf5b_62 (e : Evidence) :
    review check_452161a4cf5b_62 e = outcome check_452161a4cf5b_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_452161a4cf5b_62.context = .yes ∧ e.party check_452161a4cf5b_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_452161a4cf5b_62.action = .yes ∧ qualification check_452161a4cf5b_62 e = .yes :=
  review_iff check_452161a4cf5b_62 e
example : tests check_452161a4cf5b_62 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十九条（节选）　在贫困县或者在非贫困县的乡、镇以下从事农业技术工作的在职各类农业技术人员，享受国家规定的有关优惠待遇。
特定人享有权益或待遇的条件
-/
def check_84fb2e1917f4_29 : Rule :=
  ⟨"在贫困县或者在非贫困县的乡、镇以下从事农业技术工作的在职各类农业技术人员，", "本分句依上下文确定的适用主体", "", "国家规定的有关优惠待遇", .right⟩
theorem rule_84fb2e1917f4_29 (e : Evidence) :
    review check_84fb2e1917f4_29 e = outcome check_84fb2e1917f4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_84fb2e1917f4_29.context = .yes ∧ e.party check_84fb2e1917f4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84fb2e1917f4_29.action = .yes ∧ qualification check_84fb2e1917f4_29 e = .yes :=
  review_iff check_84fb2e1917f4_29 e
example : tests check_84fb2e1917f4_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第五条（节选）　集体经济组织对其集体资产依法享有占有、使用、收益和处分的权利。
特定人享有权益或待遇的条件
-/
def check_32375b969118_5 : Rule :=
  ⟨"集体经济组织对其集体资产依法", "本分句依上下文确定的适用主体", "", "占有、使用、收益和处分的权利", .right⟩
theorem rule_32375b969118_5 (e : Evidence) :
    review check_32375b969118_5 e = outcome check_32375b969118_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_32375b969118_5.context = .yes ∧ e.party check_32375b969118_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32375b969118_5.action = .yes ∧ qualification check_32375b969118_5 e = .yes :=
  review_iff check_32375b969118_5 e
example : tests check_32375b969118_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十七条（节选）　捐赠人捐赠财产用于公益事业，依法享受国家税收优惠。
特定人享有权益或待遇的条件
-/
def check_003ff34e21d9_17 : Rule :=
  ⟨"捐赠人捐赠财产用于公益事业，依法", "本分句依上下文确定的适用主体", "", "国家税收优惠", .right⟩
theorem rule_003ff34e21d9_17 (e : Evidence) :
    review check_003ff34e21d9_17 e = outcome check_003ff34e21d9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_003ff34e21d9_17.context = .yes ∧ e.party check_003ff34e21d9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003ff34e21d9_17.action = .yes ∧ qualification check_003ff34e21d9_17 e = .yes :=
  review_iff check_003ff34e21d9_17 e
example : tests check_003ff34e21d9_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十四条（节选）　在本省参加基本医疗保险及退休后出国定居的华侨回国期间就医，按照国家、省和参保所在地有关规定享受相应的医疗保险待遇。
特定人享有权益或待遇的条件
-/
def check_4e438a91b81e_14 : Rule :=
  ⟨"在本省参加基本医疗保险及退休后出国定居的华侨回国期间就医", "按照国家、省和参保所在地有关规定", "", "相应的医疗保险待遇", .right⟩
theorem rule_4e438a91b81e_14 (e : Evidence) :
    review check_4e438a91b81e_14 e = outcome check_4e438a91b81e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e438a91b81e_14.context = .yes ∧ e.party check_4e438a91b81e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e438a91b81e_14.action = .yes ∧ qualification check_4e438a91b81e_14 e = .yes :=
  review_iff check_4e438a91b81e_14 e
example : tests check_4e438a91b81e_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十条（节选）　工伤职工进行劳动能力再次鉴定，按照再次鉴定结论享受相应待遇，待遇的起始时间为作出原鉴定结论时间的次月。
特定人享有权益或待遇的条件
-/
def check_7494040a8b7c_20 : Rule :=
  ⟨"工伤职工进行劳动能力再次鉴定，按照再次鉴定结论", "本分句依上下文确定的适用主体", "", "相应待遇，待遇的起始时间为作出原鉴定结论时间的次月", .right⟩
theorem rule_7494040a8b7c_20 (e : Evidence) :
    review check_7494040a8b7c_20 e = outcome check_7494040a8b7c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7494040a8b7c_20.context = .yes ∧ e.party check_7494040a8b7c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7494040a8b7c_20.action = .yes ∧ qualification check_7494040a8b7c_20 e = .yes :=
  review_iff check_7494040a8b7c_20 e
example : tests check_7494040a8b7c_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十八条（节选）　业主对建筑物专有部分以外的共有部分，享有权利，承担义务；
特定人享有权益或待遇的条件
-/
def check_6294190bf7d2_18 : Rule :=
  ⟨"业主对建筑物专有部分以外的共有部分，", "本分句依上下文确定的适用主体", "", "权利", .right⟩
theorem rule_6294190bf7d2_18 (e : Evidence) :
    review check_6294190bf7d2_18 e = outcome check_6294190bf7d2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6294190bf7d2_18.context = .yes ∧ e.party check_6294190bf7d2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6294190bf7d2_18.action = .yes ∧ qualification check_6294190bf7d2_18 e = .yes :=
  review_iff check_6294190bf7d2_18 e
example : tests check_6294190bf7d2_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十四条（节选）　实施高新技术产业发展项目以及高新技术企业引进的人才，其子女在入托、就学、升学等方面与当地城镇居民享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_bb0aaecca007_24 : Rule :=
  ⟨"实施高新技术产业发展项目以及高新技术企业引进的人才", "其子女在入托、就学、升学等方面与当地城镇居民", "", "同等待遇", .right⟩
theorem rule_bb0aaecca007_24 (e : Evidence) :
    review check_bb0aaecca007_24 e = outcome check_bb0aaecca007_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb0aaecca007_24.context = .yes ∧ e.party check_bb0aaecca007_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb0aaecca007_24.action = .yes ∧ qualification check_bb0aaecca007_24 e = .yes :=
  review_iff check_bb0aaecca007_24 e
example : tests check_bb0aaecca007_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
