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

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十五条（节选）　原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的，应当按照市、县（市、区）人民政府的统一要求逐步改装或者拆除。
分句条件义务
-/
def check_a084b2183d8e_15 : Branch := ⟨.d, "原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的", "", "按照市、县（市、区）人民政府的统一要求逐步改装或者拆除", ""⟩
theorem rule_a084b2183d8e_15 (e) :
    evaluate check_a084b2183d8e_15 e = .opposed ↔ Violated check_a084b2183d8e_15 e :=
  conflict_iff _ _
example : tests check_a084b2183d8e_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十七条（节选）　单位或者个人收集、运输生活垃圾的，应当按照市容环境卫生行政主管部门指定的地点倾倒，并按要求密闭运输。
条件下的两项义务
-/
def check_a084b2183d8e_27 : Branch := ⟨.dd, "单位或者个人收集、运输生活垃圾的", "", "按照市容环境卫生行政主管部门指定的地点倾倒", "按要求密闭运输"⟩
theorem rule_a084b2183d8e_27 (e) :
    evaluate check_a084b2183d8e_27 e = .opposed ↔ Violated check_a084b2183d8e_27 e :=
  conflict_iff _ _
example : tests check_a084b2183d8e_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十二条（节选）　业主要求承租尚未处置的配建停车设施的，建设单位应当公开租赁信息和条件，不得以只售不租为由拒绝出租。
条件下的义务与禁止
-/
def check_8f469c6285a3_12 : Branch := ⟨.db, "业主要求承租尚未处置的配建停车设施的", "建设单位", "公开租赁信息和条件", "以只售不租为由拒绝出租"⟩
theorem rule_8f469c6285a3_12 (e) :
    evaluate check_8f469c6285a3_12 e = .opposed ↔ Violated check_8f469c6285a3_12 e :=
  conflict_iff _ _
example : tests check_8f469c6285a3_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十五条（节选）　不听劝阻或者制止无效的，应当及时报告有关部门。
分句条件义务
-/
def check_13543cb89a2a_25 : Branch := ⟨.d, "不听劝阻或者制止无效的", "", "及时报告有关部门", ""⟩
theorem rule_13543cb89a2a_25 (e) :
    evaluate check_13543cb89a2a_25 e = .opposed ↔ Violated check_13543cb89a2a_25 e :=
  conflict_iff _ _
example : tests check_13543cb89a2a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十二条（节选）　建设单位在组织竣工验收时，应当通知专业经营单位参加；
分句条件义务
-/
def check_1e496df3e292_12 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "通知专业经营单位参加", ""⟩
theorem rule_1e496df3e292_12 (e) :
    evaluate check_1e496df3e292_12 e = .opposed ↔ Violated check_1e496df3e292_12 e :=
  conflict_iff _ _
example : tests check_1e496df3e292_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十六条（节选）　业主大会、业主委员会不履行法律、法规规定的职责或者实施超越业主大会赋予的职权、侵害业主合法权益的，街道办事处、乡（镇）人民政府应当责令限期改正；
分句条件义务
-/
def check_1e496df3e292_26 : Branch := ⟨.d, "业主大会、业主委员会不履行法律、法规规定的职责或者实施超越业主大会赋予的职权、侵害业主合法权益的", "街道办事处、乡（镇）人民政府", "责令限期改正", ""⟩
theorem rule_1e496df3e292_26 (e) :
    evaluate check_1e496df3e292_26 e = .opposed ↔ Violated check_1e496df3e292_26 e :=
  conflict_iff _ _
example : tests check_1e496df3e292_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十条（节选）　物业交付时，建设单位应当向物业买受人提供使用说明书和质量保证书，并按照国家规定的保修期限和保修范围承担物业保修责任。
条件下的两项义务
-/
def check_1e496df3e292_30 : Branch := ⟨.dd, "物业交付时", "建设单位", "向物业买受人提供使用说明书和质量保证书", "按照国家规定的保修期限和保修范围承担物业保修责任"⟩
theorem rule_1e496df3e292_30 (e) :
    evaluate check_1e496df3e292_30 e = .opposed ↔ Violated check_1e496df3e292_30 e :=
  conflict_iff _ _
example : tests check_1e496df3e292_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十七条（节选）　对擅自中断用户正常用水、用电、用气、用热、使用电梯、通信、有线电视信号的，相关行政主管部门应当及时处理。
分句条件义务
-/
def check_1e496df3e292_37 : Branch := ⟨.d, "对擅自中断用户正常用水、用电、用气、用热、使用电梯、通信、有线电视信号的", "相关行政主管部门", "及时处理", ""⟩
theorem rule_1e496df3e292_37 (e) :
    evaluate check_1e496df3e292_37 e = .opposed ↔ Violated check_1e496df3e292_37 e :=
  conflict_iff _ _
example : tests check_1e496df3e292_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五十一条（节选）　前期物业服务结束时，物业服务企业应当委托相关机构对经营性收益收支情况进行审计，并在物业管理区域内显著位置公示审计结果。
条件下的两项义务
-/
def check_1e496df3e292_51 : Branch := ⟨.dd, "前期物业服务结束时", "物业服务企业", "委托相关机构对经营性收益收支情况进行审计", "在物业管理区域内显著位置公示审计结果"⟩
theorem rule_1e496df3e292_51 (e) :
    evaluate check_1e496df3e292_51 e = .opposed ↔ Violated check_1e496df3e292_51 e :=
  conflict_iff _ _
example : tests check_1e496df3e292_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十八条（节选）　发生突发事件造成或者可能造成不可移动红色文化资源重大损失时，保护责任人应当立即采取救护措施，并及时向所在地人民政府报告。
条件下的两项义务
-/
def check_1215724c5a0a_18 : Branch := ⟨.dd, "发生突发事件造成或者可能造成不可移动红色文化资源重大损失时", "保护责任人", "立即采取救护措施", "及时向所在地人民政府报告"⟩
theorem rule_1215724c5a0a_18 (e) :
    evaluate check_1215724c5a0a_18 e = .opposed ↔ Violated check_1215724c5a0a_18 e :=
  conflict_iff _ _
example : tests check_1215724c5a0a_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
