import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十一条（节选）　从事专利服务的中介机构及其工作人员应当遵守法律、法规的规定，
同一记录办理事项核对
-/
def check_2bfa62861a85_11 : Rule :=
  ⟨"从事专利服务的中介机构及其工作人员应当", false, .actObserve, "法律、法规的规定"⟩
theorem rule_2bfa62861a85_11 (e : Evidence) :
    review check_2bfa62861a85_11 e = .matched ↔ backed check_2bfa62861a85_11 e :=
  matched_iff check_2bfa62861a85_11 e
example : tests check_2bfa62861a85_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第五条（节选）　相关行政主管部门以及新闻媒体、学校、社区等应当开展中华鲟保护法律法规和科学知识的宣传教育，
同一记录办理事项核对
-/
def check_33c7f98e845e_5 : Rule :=
  ⟨"相关行政主管部门以及新闻媒体、学校、社区等应当", false, .actCarryOut, "中华鲟保护法律法规和科学知识的宣传教育"⟩
theorem rule_33c7f98e845e_5 (e : Evidence) :
    review check_33c7f98e845e_5 e = .matched ↔ backed check_33c7f98e845e_5 e :=
  matched_iff check_33c7f98e845e_5 e
example : tests check_33c7f98e845e_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十四条（节选）　需要两个以上主办单位研究办理的，交办或者分办时应当明确各单位办理的内容。
同一记录办理事项核对
-/
def check_51bcb0cf8e0a_14 : Rule :=
  ⟨"需要两个以上主办单位研究办理的，交办或者分办时应当", false, .actSpecify, "各单位办理的内容"⟩
theorem rule_51bcb0cf8e0a_14 (e : Evidence) :
    review check_51bcb0cf8e0a_14 e = .matched ↔ backed check_51bcb0cf8e0a_14 e :=
  matched_iff check_51bcb0cf8e0a_14 e
example : tests check_51bcb0cf8e0a_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十六条（节选）　市人民代表大会专门委员会应当召开专门委员会会议审议代表议案，
同一记录办理事项核对
-/
def check_8b14ba6289a5_16 : Rule :=
  ⟨"市人民代表大会专门委员会应当", false, .actConvene, "专门委员会会议审议代表议案"⟩
theorem rule_8b14ba6289a5_16 (e : Evidence) :
    review check_8b14ba6289a5_16 e = .matched ↔ backed check_8b14ba6289a5_16 e :=
  matched_iff check_8b14ba6289a5_16 e
example : tests check_8b14ba6289a5_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十九条（节选）　对所有撤销职务的议案，市人大常委会主任会议或者人事任免工作委员会应当听取被提出撤销职务人员的陈述。
同一记录办理事项核对
-/
def check_01c31fa0278a_29 : Rule :=
  ⟨"对所有撤销职务的议案，市人大常委会主任会议或者人事任免工作委员会应当", false, .actHear, "被提出撤销职务人员的陈述"⟩
theorem rule_01c31fa0278a_29 (e : Evidence) :
    review check_01c31fa0278a_29 e = .matched ↔ backed check_01c31fa0278a_29 e :=
  matched_iff check_01c31fa0278a_29 e
example : tests check_01c31fa0278a_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十一条（节选）　提议案的机关、有关的专门委员会和常务委员会有关工作机构，应当提供有关的书面资料。
同一记录办理事项核对
-/
def check_38835c5162f5_21 : Rule :=
  ⟨"提议案的机关、有关的专门委员会和常务委员会有关工作机构，应当", false, .actSupply, "有关的书面资料"⟩
theorem rule_38835c5162f5_21 (e : Evidence) :
    review check_38835c5162f5_21 e = .matched ↔ backed check_38835c5162f5_21 e :=
  matched_iff check_38835c5162f5_21 e
example : tests check_38835c5162f5_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十二条（节选）　在大会投票选举以前，根据代表的要求，主席团应当安排市人民代表大会常务委员会主任、副主任，
同一记录办理事项核对
-/
def check_7de648ef3620_52 : Rule :=
  ⟨"在大会投票选举以前，根据代表的要求，主席团应当", false, .actArrange, "市人民代表大会常务委员会主任、副主任"⟩
theorem rule_7de648ef3620_52 (e : Evidence) :
    review check_7de648ef3620_52 e = .matched ↔ backed check_7de648ef3620_52 e :=
  matched_iff check_7de648ef3620_52 e
example : tests check_7de648ef3620_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十三条（节选）　本市各级国家机关应当建立健全人民建议综合研判、转化机制，
同一记录办理事项核对
-/
def check_0235666387e4_13 : Rule :=
  ⟨"本市各级国家机关应当", false, .actBuildAndImprove, "人民建议综合研判、转化机制"⟩
theorem rule_0235666387e4_13 (e : Evidence) :
    review check_0235666387e4_13 e = .matched ↔ backed check_0235666387e4_13 e :=
  matched_iff check_0235666387e4_13 e
example : tests check_0235666387e4_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十八条（节选）　职工物价监督组织、消费者组织以及其他社会团体，可以开展群众性的价格监督活动，
同一记录可选事项核对
-/
def check_af5ba4684db7_28 : Rule :=
  ⟨"职工物价监督组织、消费者组织以及其他社会团体，可以", true, .actCarryOut, "群众性的价格监督活动"⟩
theorem rule_af5ba4684db7_28 (e : Evidence) :
    review check_af5ba4684db7_28 e = .matched ↔ backed check_af5ba4684db7_28 e :=
  matched_iff check_af5ba4684db7_28 e
example : tests check_af5ba4684db7_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十一条（节选）　行业协会或者行业价格协调组织，可以接受价格监督检查机构的委托，
同一记录可选事项核对
-/
def check_af5ba4684db7_31 : Rule :=
  ⟨"行业协会或者行业价格协调组织，可以", true, .actUndergo, "价格监督检查机构的委托"⟩
theorem rule_af5ba4684db7_31 (e : Evidence) :
    review check_af5ba4684db7_31 e = .matched ↔ backed check_af5ba4684db7_31 e :=
  matched_iff check_af5ba4684db7_31 e
example : tests check_af5ba4684db7_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十八条（节选）　财政、税务行政管理部门应当落实国家扶持中小企业发展的财政、税收优惠政策，
同一记录办理事项核对
-/
def check_475433db1909_38 : Rule :=
  ⟨"财政、税务行政管理部门应当", false, .actImplement, "国家扶持中小企业发展的财政、税收优惠政策"⟩
theorem rule_475433db1909_38 (e : Evidence) :
    review check_475433db1909_38 e = .matched ↔ backed check_475433db1909_38 e :=
  matched_iff check_475433db1909_38 e
example : tests check_475433db1909_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十三条（节选）　造成电力设施损坏的单位或者个人，应当通知电力企业，
同一记录办理事项核对
-/
def check_6db54d7417f6_13 : Rule :=
  ⟨"造成电力设施损坏的单位或者个人，应当", false, .actNotify, "电力企业"⟩
theorem rule_6db54d7417f6_13 (e : Evidence) :
    review check_6db54d7417f6_13 e = .matched ↔ backed check_6db54d7417f6_13 e :=
  matched_iff check_6db54d7417f6_13 e
example : tests check_6db54d7417f6_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第十八条（节选）　公众在使用公共文化设施时，应当遵守公共秩序，
同一记录办理事项核对
-/
def check_59b5edb871ff_18 : Rule :=
  ⟨"公众在使用公共文化设施时，应当", false, .actObserve, "公共秩序"⟩
theorem rule_59b5edb871ff_18 (e : Evidence) :
    review check_59b5edb871ff_18 e = .matched ↔ backed check_59b5edb871ff_18 e :=
  matched_iff check_59b5edb871ff_18 e
example : tests check_59b5edb871ff_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第四十一条（节选）　符合条件的主要道口，应当设置公共汽车和电车优先通行的标志、信号装置；
同一记录办理事项核对
-/
def check_af824487afce_41 : Rule :=
  ⟨"符合条件的主要道口，应当", false, .actSetUp, "公共汽车和电车优先通行的标志、信号装置"⟩
theorem rule_af824487afce_41 (e : Evidence) :
    review check_af824487afce_41 e = .matched ↔ backed check_af824487afce_41 e :=
  matched_iff check_af824487afce_41 e
example : tests check_af824487afce_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第十一条（节选）　饲养犬龄满三个月的犬只，养犬人应当办理养犬登记。
同一记录办理事项核对
-/
def check_bd4abe27c286_11 : Rule :=
  ⟨"饲养犬龄满三个月的犬只，养犬人应当", false, .actProcess, "养犬登记"⟩
theorem rule_bd4abe27c286_11 (e : Evidence) :
    review check_bd4abe27c286_11 e = .matched ↔ backed check_bd4abe27c286_11 e :=
  matched_iff check_bd4abe27c286_11 e
example : tests check_bd4abe27c286_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十六条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_46784262d050_76 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_46784262d050_76 (e : Evidence) :
    review check_46784262d050_76 e = .matched ↔ backed check_46784262d050_76 e :=
  matched_iff check_46784262d050_76 e
example : tests check_46784262d050_76 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十七条（节选）　违约金数额应当遵循公平、合理的原则约定。
同一记录办理事项核对
-/
def check_0c5515efa38c_17 : Rule :=
  ⟨"违约金数额应当", false, .actFollow, "公平、合理的原则约定"⟩
theorem rule_0c5515efa38c_17 (e : Evidence) :
    review check_0c5515efa38c_17 e = .matched ↔ backed check_0c5515efa38c_17 e :=
  matched_iff check_0c5515efa38c_17 e
example : tests check_0c5515efa38c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第九条（节选）　人大街道工委应当配备必要的专职工作人员。
同一记录办理事项核对
-/
def check_6922a75821e5_9 : Rule :=
  ⟨"人大街道工委应当", false, .actEquip, "必要的专职工作人员"⟩
theorem rule_6922a75821e5_9 (e : Evidence) :
    review check_6922a75821e5_9 e = .matched ↔ backed check_6922a75821e5_9 e :=
  matched_iff check_6922a75821e5_9 e
example : tests check_6922a75821e5_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十条（节选）　华侨捐赠应当遵循自愿和尊重捐赠人捐赠意愿的原则。
同一记录办理事项核对
-/
def check_16b1c498444e_20 : Rule :=
  ⟨"华侨捐赠应当", false, .actFollow, "自愿和尊重捐赠人捐赠意愿的原则"⟩
theorem rule_16b1c498444e_20 (e : Evidence) :
    review check_16b1c498444e_20 e = .matched ↔ backed check_16b1c498444e_20 e :=
  matched_iff check_16b1c498444e_20 e
example : tests check_16b1c498444e_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第八条（节选）　本市发展规划应当落实国家发展规划，
同一记录办理事项核对
-/
def check_0cdb7b1f3301_8 : Rule :=
  ⟨"本市发展规划应当", false, .actImplement, "国家发展规划"⟩
theorem rule_0cdb7b1f3301_8 (e : Evidence) :
    review check_0cdb7b1f3301_8 e = .matched ↔ backed check_0cdb7b1f3301_8 e :=
  matched_iff check_0cdb7b1f3301_8 e
example : tests check_0cdb7b1f3301_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十六条（节选）　编制发展规划、专项规划和区域规划应当遵循自然规律、经济规律和社会发展规律，
同一记录办理事项核对
-/
def check_0cdb7b1f3301_16 : Rule :=
  ⟨"编制发展规划、专项规划和区域规划应当", false, .actFollow, "自然规律、经济规律和社会发展规律"⟩
theorem rule_0cdb7b1f3301_16 (e : Evidence) :
    review check_0cdb7b1f3301_16 e = .matched ↔ backed check_0cdb7b1f3301_16 e :=
  matched_iff check_0cdb7b1f3301_16 e
example : tests check_0cdb7b1f3301_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第五条（节选）　市场经营管理者、场内经营者应当遵循诚实信用的原则，
同一记录办理事项核对
-/
def check_4f1af66b8aff_5 : Rule :=
  ⟨"市场经营管理者、场内经营者应当", false, .actFollow, "诚实信用的原则"⟩
theorem rule_4f1af66b8aff_5 (e : Evidence) :
    review check_4f1af66b8aff_5 e = .matched ↔ backed check_4f1af66b8aff_5 e :=
  matched_iff check_4f1af66b8aff_5 e
example : tests check_4f1af66b8aff_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二十七条（节选）　实施规划许可，应当遵循便民的原则，
同一记录办理事项核对
-/
def check_f9563f9fdfd6_27 : Rule :=
  ⟨"实施规划许可，应当", false, .actFollow, "便民的原则"⟩
theorem rule_f9563f9fdfd6_27 (e : Evidence) :
    review check_f9563f9fdfd6_27 e = .matched ↔ backed check_f9563f9fdfd6_27 e :=
  matched_iff check_f9563f9fdfd6_27 e
example : tests check_f9563f9fdfd6_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十二条（节选）　编制规划实施方案，应当遵循统筹公共要素资源、确保公共利益等原则，
同一记录办理事项核对
-/
def check_6b4826a0ef79_22 : Rule :=
  ⟨"编制规划实施方案，应当", false, .actFollow, "统筹公共要素资源、确保公共利益等原则"⟩
theorem rule_6b4826a0ef79_22 (e : Evidence) :
    review check_6b4826a0ef79_22 e = .matched ↔ backed check_6b4826a0ef79_22 e :=
  matched_iff check_6b4826a0ef79_22 e
example : tests check_6b4826a0ef79_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_60170d42a2fb_10 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_60170d42a2fb_10 (e : Evidence) :
    review check_60170d42a2fb_10 e = .matched ↔ backed check_60170d42a2fb_10 e :=
  matched_iff check_60170d42a2fb_10 e
example : tests check_60170d42a2fb_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十九条（节选）　地铁、公交、车站、机场、轮渡等人员聚集和流动的公共场所，应当建立对性骚扰的防范和干预机制，
同一记录办理事项核对
-/
def check_60170d42a2fb_29 : Rule :=
  ⟨"地铁、公交、车站、机场、轮渡等人员聚集和流动的公共场所，应当", false, .actBuild, "对性骚扰的防范和干预机制"⟩
theorem rule_60170d42a2fb_29 (e : Evidence) :
    review check_60170d42a2fb_29 e = .matched ↔ backed check_60170d42a2fb_29 e :=
  matched_iff check_60170d42a2fb_29 e
example : tests check_60170d42a2fb_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十六条（节选）　任何组织和个人进入宗教活动场所，应当遵守宗教活动场所的各项规定，
同一记录办理事项核对
-/
def check_d24e8c610dab_26 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所，应当", false, .actObserve, "宗教活动场所的各项规定"⟩
theorem rule_d24e8c610dab_26 (e : Evidence) :
    review check_d24e8c610dab_26 e = .matched ↔ backed check_d24e8c610dab_26 e :=
  matched_iff check_d24e8c610dab_26 e
example : tests check_d24e8c610dab_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_862463fa6200_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_862463fa6200_9 (e : Evidence) :
    review check_862463fa6200_9 e = .matched ↔ backed check_862463fa6200_9 e :=
  matched_iff check_862463fa6200_9 e
example : tests check_862463fa6200_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第三十九条（节选）　本市各级人民政府对村民委员会协助政府开展公共服务、公共管理、公共安全等工作，应当提供必要的工作条件和经费支持，
同一记录办理事项核对
-/
def check_0fb7a48fcc14_39 : Rule :=
  ⟨"本市各级人民政府对村民委员会协助政府开展公共服务、公共管理、公共安全等工作，应当", false, .actSupply, "必要的工作条件和经费支持"⟩
theorem rule_0fb7a48fcc14_39 (e : Evidence) :
    review check_0fb7a48fcc14_39 e = .matched ↔ backed check_0fb7a48fcc14_39 e :=
  matched_iff check_0fb7a48fcc14_39 e
example : tests check_0fb7a48fcc14_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十六条（节选）　民政部门在编制福利彩票公益金项目年度资金使用计划和预算时，应当安排一定经费用于残疾人社会福利事业支出，
同一记录办理事项核对
-/
def check_017a46b6a220_46 : Rule :=
  ⟨"民政部门在编制福利彩票公益金项目年度资金使用计划和预算时，应当", false, .actArrange, "一定经费用于残疾人社会福利事业支出"⟩
theorem rule_017a46b6a220_46 (e : Evidence) :
    review check_017a46b6a220_46 e = .matched ↔ backed check_017a46b6a220_46 e :=
  matched_iff check_017a46b6a220_46 e
example : tests check_017a46b6a220_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第二十九条（节选）　地震灾害紧急救援队伍应当配备相应的装备和器材，
同一记录办理事项核对
-/
def check_5883591698f6_29 : Rule :=
  ⟨"地震灾害紧急救援队伍应当", false, .actEquip, "相应的装备和器材"⟩
theorem rule_5883591698f6_29 (e : Evidence) :
    review check_5883591698f6_29 e = .matched ↔ backed check_5883591698f6_29 e :=
  matched_iff check_5883591698f6_29 e
example : tests check_5883591698f6_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_bfa4b7a34e12_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、平等、诚信、合法的原则"⟩
theorem rule_bfa4b7a34e12_4 (e : Evidence) :
    review check_bfa4b7a34e12_4 e = .matched ↔ backed check_bfa4b7a34e12_4 e :=
  matched_iff check_bfa4b7a34e12_4 e
example : tests check_bfa4b7a34e12_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第五条（节选）　从事技术交易，必须遵循自愿平等、有偿互利、诚实信用和协商一致的原则。
同一记录办理事项核对
-/
def check_2c0142faf49a_5 : Rule :=
  ⟨"从事技术交易，必须", false, .actFollow, "自愿平等、有偿互利、诚实信用和协商一致的原则"⟩
theorem rule_2c0142faf49a_5 (e : Evidence) :
    review check_2c0142faf49a_5 e = .matched ↔ backed check_2c0142faf49a_5 e :=
  matched_iff check_2c0142faf49a_5 e
example : tests check_2c0142faf49a_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十三条（节选）　实施教育督导可以采取全面、系统的综合督导，
同一记录可选事项核对
-/
def check_e1c0a8b502c2_13 : Rule :=
  ⟨"实施教育督导可以", true, .actTake, "全面、系统的综合督导"⟩
theorem rule_e1c0a8b502c2_13 (e : Evidence) :
    review check_e1c0a8b502c2_13 e = .matched ↔ backed check_e1c0a8b502c2_13 e :=
  matched_iff check_e1c0a8b502c2_13 e
example : tests check_e1c0a8b502c2_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十八条（节选）　市政府办公厅应当制定政策，
同一记录办理事项核对
-/
def check_73ae098bb7c2_48 : Rule :=
  ⟨"市政府办公厅应当", false, .actMake, "政策"⟩
theorem rule_73ae098bb7c2_48 (e : Evidence) :
    review check_73ae098bb7c2_48 e = .matched ↔ backed check_73ae098bb7c2_48 e :=
  matched_iff check_73ae098bb7c2_48 e
example : tests check_73ae098bb7c2_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十一条（节选）　旅游者应当遵守法律、法规、规章和社会公德；
同一记录办理事项核对
-/
def check_e522a675232f_41 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "法律、法规、规章和社会公德"⟩
theorem rule_e522a675232f_41 (e : Evidence) :
    review check_e522a675232f_41 e = .matched ↔ backed check_e522a675232f_41 e :=
  matched_iff check_e522a675232f_41 e
example : tests check_e522a675232f_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十一条（节选）　学校、幼儿园应当组织未成年人参加与其年龄、身心健康相适应的公益活动，
同一记录办理事项核对
-/
def check_c997d5bb5253_31 : Rule :=
  ⟨"学校、幼儿园应当", false, .actOrganize, "未成年人参加与其年龄、身心健康相适应的公益活动"⟩
theorem rule_c997d5bb5253_31 (e : Evidence) :
    review check_c997d5bb5253_31 e = .matched ↔ backed check_c997d5bb5253_31 e :=
  matched_iff check_c997d5bb5253_31 e
example : tests check_c997d5bb5253_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十七条（节选）　选举会场和投票站应当设立秘密写票处和公共代写处，
同一记录办理事项核对
-/
def check_c9dfe2428413_17 : Rule :=
  ⟨"选举会场和投票站应当", false, .actCreate, "秘密写票处和公共代写处"⟩
theorem rule_c9dfe2428413_17 (e : Evidence) :
    review check_c9dfe2428413_17 e = .matched ↔ backed check_c9dfe2428413_17 e :=
  matched_iff check_c9dfe2428413_17 e
example : tests check_c9dfe2428413_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十一条（节选）　托儿所、幼儿园应当设立保健室。
同一记录办理事项核对
-/
def check_014077948906_41 : Rule :=
  ⟨"托儿所、幼儿园应当", false, .actCreate, "保健室"⟩
theorem rule_014077948906_41 (e : Evidence) :
    review check_014077948906_41 e = .matched ↔ backed check_014077948906_41 e :=
  matched_iff check_014077948906_41 e
example : tests check_014077948906_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十二条（节选）　托儿所、幼儿园的保健员、保育员、营养员应当接受有关专业知识培训和技术等级考核，
同一记录办理事项核对
-/
def check_014077948906_42 : Rule :=
  ⟨"托儿所、幼儿园的保健员、保育员、营养员应当", false, .actUndergo, "有关专业知识培训和技术等级考核"⟩
theorem rule_014077948906_42 (e : Evidence) :
    review check_014077948906_42 e = .matched ↔ backed check_014077948906_42 e :=
  matched_iff check_014077948906_42 e
example : tests check_014077948906_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四条（节选）　水路运输的管理应当遵循保护合法经营、维护公平竞争、坚持协调发展的原则，
同一记录办理事项核对
-/
def check_8e8be50d9280_4 : Rule :=
  ⟨"水路运输的管理应当", false, .actFollow, "保护合法经营、维护公平竞争、坚持协调发展的原则"⟩
theorem rule_8e8be50d9280_4 (e : Evidence) :
    review check_8e8be50d9280_4 e = .matched ↔ backed check_8e8be50d9280_4 e :=
  matched_iff check_8e8be50d9280_4 e
example : tests check_8e8be50d9280_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十六条（节选）　本市从事水路运输经营的主要从业人员，应当接受有关水路运输法律、法规和业务技术知识的培训、考核，
同一记录办理事项核对
-/
def check_8e8be50d9280_16 : Rule :=
  ⟨"本市从事水路运输经营的主要从业人员，应当", false, .actUndergo, "有关水路运输法律、法规和业务技术知识的培训、考核"⟩
theorem rule_8e8be50d9280_16 (e : Evidence) :
    review check_8e8be50d9280_16 e = .matched ↔ backed check_8e8be50d9280_16 e :=
  matched_iff check_8e8be50d9280_16 e
example : tests check_8e8be50d9280_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十六条（节选）　从事船舶代理的水路运输服务经营者，可以接受承运人的委托，
同一记录可选事项核对
-/
def check_8e8be50d9280_36 : Rule :=
  ⟨"从事船舶代理的水路运输服务经营者，可以", true, .actUndergo, "承运人的委托"⟩
theorem rule_8e8be50d9280_36 (e : Evidence) :
    review check_8e8be50d9280_36 e = .matched ↔ backed check_8e8be50d9280_36 e :=
  matched_iff check_8e8be50d9280_36 e
example : tests check_8e8be50d9280_36 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十八条（节选）　跨汛期的工程施工，建设单位应当落实汛期安全措施。
同一记录办理事项核对
-/
def check_b15b03ef2e8b_28 : Rule :=
  ⟨"跨汛期的工程施工，建设单位应当", false, .actImplement, "汛期安全措施"⟩
theorem rule_b15b03ef2e8b_28 (e : Evidence) :
    review check_b15b03ef2e8b_28 e = .matched ↔ backed check_b15b03ef2e8b_28 e :=
  matched_iff check_b15b03ef2e8b_28 e
example : tests check_b15b03ef2e8b_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第七十七条（节选）　有固定生产经营场所且场所面积达到一定标准的个体工商户应当履行本条例规定的单位消防安全职责，
同一记录办理事项核对
-/
def check_7fa2c991aff9_77 : Rule :=
  ⟨"有固定生产经营场所且场所面积达到一定标准的个体工商户应当", false, .actFulfill, "本条例规定的单位消防安全职责"⟩
theorem rule_7fa2c991aff9_77 (e : Evidence) :
    review check_7fa2c991aff9_77 e = .matched ↔ backed check_7fa2c991aff9_77 e :=
  matched_iff check_7fa2c991aff9_77 e
example : tests check_7fa2c991aff9_77 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十三条（节选）　知识产权相关管理部门在查处知识产权违法行为过程中，发现不属于其管辖的案件线索，应当移交有管辖权的部门。
同一记录办理事项核对
-/
def check_e20ebd3c05f8_23 : Rule :=
  ⟨"知识产权相关管理部门在查处知识产权违法行为过程中，发现不属于其管辖的案件线索，应当", false, .actTransfer, "有管辖权的部门"⟩
theorem rule_e20ebd3c05f8_23 (e : Evidence) :
    review check_e20ebd3c05f8_23 e = .matched ↔ backed check_e20ebd3c05f8_23 e :=
  matched_iff check_e20ebd3c05f8_23 e
example : tests check_e20ebd3c05f8_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十一条（节选）　人民法院、人民检察院应当完善法律适用统一机制建设。
同一记录办理事项核对
-/
def check_e20ebd3c05f8_31 : Rule :=
  ⟨"人民法院、人民检察院应当", false, .actImprove, "法律适用统一机制建设"⟩
theorem rule_e20ebd3c05f8_31 (e : Evidence) :
    review check_e20ebd3c05f8_31 e = .matched ↔ backed check_e20ebd3c05f8_31 e :=
  matched_iff check_e20ebd3c05f8_31 e
example : tests check_e20ebd3c05f8_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第七条（节选）　本市应当配合国家有关部门做好信用信息互联互通和信息共享工作;建立区域信用合作机制，
同一记录办理事项核对
-/
def check_a75a1106ebe2_7 : Rule :=
  ⟨"本市应当", false, .actAssist, "国家有关部门做好信用信息互联互通和信息共享工作;建立区域信用合作机制"⟩
theorem rule_a75a1106ebe2_7 (e : Evidence) :
    review check_a75a1106ebe2_7 e = .matched ↔ backed check_a75a1106ebe2_7 e :=
  matched_iff check_a75a1106ebe2_7 e
example : tests check_a75a1106ebe2_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十一条（节选）　各级人民政府在作有关社会和经济发展的重大决策时，应当开展社会稳定风险分析与评估，
同一记录办理事项核对
-/
def check_b665fd80fd95_21 : Rule :=
  ⟨"各级人民政府在作有关社会和经济发展的重大决策时，应当", false, .actCarryOut, "社会稳定风险分析与评估"⟩
theorem rule_b665fd80fd95_21 (e : Evidence) :
    review check_b665fd80fd95_21 e = .matched ↔ backed check_b665fd80fd95_21 e :=
  matched_iff check_b665fd80fd95_21 e
example : tests check_b665fd80fd95_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第七条（节选）　参与科普活动的单位和个人应当遵守科普活动的有关规定和要求，
同一记录办理事项核对
-/
def check_0001d21d3106_7 : Rule :=
  ⟨"参与科普活动的单位和个人应当", false, .actObserve, "科普活动的有关规定和要求"⟩
theorem rule_0001d21d3106_7 (e : Evidence) :
    review check_0001d21d3106_7 e = .matched ↔ backed check_0001d21d3106_7 e :=
  matched_iff check_0001d21d3106_7 e
example : tests check_0001d21d3106_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第七条（节选）　精神障碍患者的监护人应当履行监护职责，
同一记录办理事项核对
-/
def check_fa1fa3a5574d_7 : Rule :=
  ⟨"精神障碍患者的监护人应当", false, .actFulfill, "监护职责"⟩
theorem rule_fa1fa3a5574d_7 (e : Evidence) :
    review check_fa1fa3a5574d_7 e = .matched ↔ backed check_fa1fa3a5574d_7 e :=
  matched_iff check_fa1fa3a5574d_7 e
example : tests check_fa1fa3a5574d_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十四条（节选）　原始记录、凭证和统计台账应当保存二年以上。
同一记录办理事项核对
-/
def check_09241ef1afe9_24 : Rule :=
  ⟨"原始记录、凭证和统计台账应当", false, .actSave, "二年以上"⟩
theorem rule_09241ef1afe9_24 (e : Evidence) :
    review check_09241ef1afe9_24 e = .matched ↔ backed check_09241ef1afe9_24 e :=
  matched_iff check_09241ef1afe9_24 e
example : tests check_09241ef1afe9_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三条（节选）　本市绿色建筑发展应当遵循政府引导、市场主导、公众参与，
同一记录办理事项核对
-/
def check_83b95ecc25f1_3 : Rule :=
  ⟨"本市绿色建筑发展应当", false, .actFollow, "政府引导、市场主导、公众参与"⟩
theorem rule_83b95ecc25f1_3 (e : Evidence) :
    review check_83b95ecc25f1_3 e = .matched ↔ backed check_83b95ecc25f1_3 e :=
  matched_iff check_83b95ecc25f1_3 e
example : tests check_83b95ecc25f1_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十三条（节选）　教育、人力资源社会保障以及有关行业主管部门应当制定政策措施，
同一记录办理事项核对
-/
def check_e2b9ecad8a81_53 : Rule :=
  ⟨"教育、人力资源社会保障以及有关行业主管部门应当", false, .actMake, "政策措施"⟩
theorem rule_e2b9ecad8a81_53 (e : Evidence) :
    review check_e2b9ecad8a81_53 e = .matched ↔ backed check_e2b9ecad8a81_53 e :=
  matched_iff check_e2b9ecad8a81_53 e
example : tests check_e2b9ecad8a81_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第九条（节选）　船舶航行、停泊、作业，以及单位、个人从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动，应当遵守污染防治、饮用水水源保护等有关法律、法规，
同一记录办理事项核对
-/
def check_9a97b3fe4cc8_9 : Rule :=
  ⟨"船舶航行、停泊、作业，以及单位、个人从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动，应当", false, .actObserve, "污染防治、饮用水水源保护等有关法律、法规"⟩
theorem rule_9a97b3fe4cc8_9 (e : Evidence) :
    review check_9a97b3fe4cc8_9 e = .matched ↔ backed check_9a97b3fe4cc8_9 e :=
  matched_iff check_9a97b3fe4cc8_9 e
example : tests check_9a97b3fe4cc8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第九条（节选）　任何单位和个人都应当履行节能义务，
同一记录办理事项核对
-/
def check_0ed908e1adff_9 : Rule :=
  ⟨"任何单位和个人都应当", false, .actFulfill, "节能义务"⟩
theorem rule_0ed908e1adff_9 (e : Evidence) :
    review check_0ed908e1adff_9 e = .matched ↔ backed check_0ed908e1adff_9 e :=
  matched_iff check_0ed908e1adff_9 e
example : tests check_0ed908e1adff_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十六条（节选）　集市贸易市场等商业经营场所设置的复测商品量所用的工作计量器具，应当接受计量器具强制检定，
同一记录办理事项核对
-/
def check_65e3201e740e_16 : Rule :=
  ⟨"集市贸易市场等商业经营场所设置的复测商品量所用的工作计量器具，应当", false, .actUndergo, "计量器具强制检定"⟩
theorem rule_65e3201e740e_16 (e : Evidence) :
    review check_65e3201e740e_16 e = .matched ↔ backed check_65e3201e740e_16 e :=
  matched_iff check_65e3201e740e_16 e
example : tests check_65e3201e740e_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十七条（节选）　轨道交通应当设置安全保护区。
同一记录办理事项核对
-/
def check_a0188ff8101d_37 : Rule :=
  ⟨"轨道交通应当", false, .actSetUp, "安全保护区"⟩
theorem rule_a0188ff8101d_37 (e : Evidence) :
    review check_a0188ff8101d_37 e = .matched ↔ backed check_a0188ff8101d_37 e :=
  matched_iff check_a0188ff8101d_37 e
example : tests check_a0188ff8101d_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第六条（节选）　铁路建设单位、铁路运输企业应当履行安全生产主体责任，
同一记录办理事项核对
-/
def check_3e5067337c17_6 : Rule :=
  ⟨"铁路建设单位、铁路运输企业应当", false, .actFulfill, "安全生产主体责任"⟩
theorem rule_3e5067337c17_6 (e : Evidence) :
    review check_3e5067337c17_6 e = .matched ↔ backed check_3e5067337c17_6 e :=
  matched_iff check_3e5067337c17_6 e
example : tests check_3e5067337c17_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十一条（节选）　对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质物体，所有权人或者管理人应当采取加固防护措施，
同一记录办理事项核对
-/
def check_3e5067337c17_21 : Rule :=
  ⟨"对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质物体，所有权人或者管理人应当", false, .actTake, "加固防护措施"⟩
theorem rule_3e5067337c17_21 (e : Evidence) :
    review check_3e5067337c17_21 e = .matched ↔ backed check_3e5067337c17_21 e :=
  matched_iff check_3e5067337c17_21 e
example : tests check_3e5067337c17_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十九条（节选）　对濒临消失、活态传承较为困难的非物质文化遗产代表性项目，市和区、县文化行政管理部门应当采取将其内容、表现形式、技艺流程等予以记录、整理，
同一记录办理事项核对
-/
def check_866ab8169fa6_19 : Rule :=
  ⟨"对濒临消失、活态传承较为困难的非物质文化遗产代表性项目，市和区、县文化行政管理部门应当", false, .actTake, "将其内容、表现形式、技艺流程等予以记录、整理"⟩
theorem rule_866ab8169fa6_19 (e : Evidence) :
    review check_866ab8169fa6_19 e = .matched ↔ backed check_866ab8169fa6_19 e :=
  matched_iff check_866ab8169fa6_19 e
example : tests check_866ab8169fa6_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十四条（节选）　从事酒类、食用盐、粮食等生产经营活动，应当遵守法律、法规、规章和食品安全标准的要求，
同一记录办理事项核对
-/
def check_aabc3adf7d85_44 : Rule :=
  ⟨"从事酒类、食用盐、粮食等生产经营活动，应当", false, .actObserve, "法律、法规、规章和食品安全标准的要求"⟩
theorem rule_aabc3adf7d85_44 (e : Evidence) :
    review check_aabc3adf7d85_44 e = .matched ↔ backed check_aabc3adf7d85_44 e :=
  matched_iff check_aabc3adf7d85_44 e
example : tests check_aabc3adf7d85_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十五条（节选）　相关部门或者机构应当接受城市运行管理机构的派单调度，
同一记录办理事项核对
-/
def check_aabc3adf7d85_85 : Rule :=
  ⟨"相关部门或者机构应当", false, .actUndergo, "城市运行管理机构的派单调度"⟩
theorem rule_aabc3adf7d85_85 (e : Evidence) :
    review check_aabc3adf7d85_85 e = .matched ↔ backed check_aabc3adf7d85_85 e :=
  matched_iff check_aabc3adf7d85_85 e
example : tests check_aabc3adf7d85_85 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第七条（节选）　沿岸区人民政府应当建立统筹协调工作机制，
同一记录办理事项核对
-/
def check_4eb9d9312d05_7 : Rule :=
  ⟨"沿岸区人民政府应当", false, .actBuild, "统筹协调工作机制"⟩
theorem rule_4eb9d9312d05_7 (e : Evidence) :
    review check_4eb9d9312d05_7 e = .matched ↔ backed check_4eb9d9312d05_7 e :=
  matched_iff check_4eb9d9312d05_7 e
example : tests check_4eb9d9312d05_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
