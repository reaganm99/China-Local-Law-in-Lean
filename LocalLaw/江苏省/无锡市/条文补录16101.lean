import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十八条（节选）　鼓励中小企业节能降耗，推广先进节能技术、工艺和产品，对符合条件的，按照规定给予奖励；
分句明示条件·完整前件与适用依据分支
-/
def check_f3e718aa6b43_28 : Rule :=
  ⟨"鼓励中小企业节能降耗，推广先进节能技术、工艺和产品，对符合条件的", "按照规定给予奖励", .referral⟩
theorem rule_f3e718aa6b43_28 (e : Evidence) :
    applyRule check_f3e718aa6b43_28 e = result check_f3e718aa6b43_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3e718aa6b43_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3e718aa6b43_28.response = .yes :=
  triggered_iff check_f3e718aa6b43_28 e
example : tests check_f3e718aa6b43_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第五十八条（节选）　违反本条例第二十八条第二款规定，乘客妨碍车辆行驶、停靠，影响行车和人员安全的，公共汽车驾驶员有权予以制止；
分句明示条件·完整前件与行权分支
-/
def check_2d1b19d5a5cd_58 : Rule :=
  ⟨"违反本条例第二十八条第二款规定，乘客妨碍车辆行驶、停靠，影响行车和人员安全的", "公共汽车驾驶员有权予以制止", .right⟩
theorem rule_2d1b19d5a5cd_58 (e : Evidence) :
    applyRule check_2d1b19d5a5cd_58 e = result check_2d1b19d5a5cd_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d1b19d5a5cd_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d1b19d5a5cd_58.response = .yes :=
  triggered_iff check_2d1b19d5a5cd_58 e
example : tests check_2d1b19d5a5cd_58 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第四十一条（节选）　养犬人因违反本条例规定，被公安部门收缴其犬只、吊销养犬登记证的，三年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_5109e43796b2_41 : Rule :=
  ⟨"养犬人因违反本条例规定，被公安部门收缴其犬只、吊销养犬登记证的", "三年内不予办理养犬登记", .exclusion⟩
theorem rule_5109e43796b2_41 (e : Evidence) :
    applyRule check_5109e43796b2_41 e = result check_5109e43796b2_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5109e43796b2_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5109e43796b2_41.response = .yes :=
  triggered_iff check_5109e43796b2_41 e
example : tests check_5109e43796b2_41 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十四条（节选）　违反本条例第三十一条第一款规定，进行烧烤、垂钓、使用高音广播喇叭、无人机飞行等活动不符合特定区域、时间段和活动秩序要求，或者未在指定的吸烟点吸烟的，由相关部门或者园区管理机构、镇人民政府（街道办事处）按照职责予以劝阻、制止；
分句明示条件·完整前件与指定办理分支
-/
def check_411d801f030f_44 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，进行烧烤、垂钓、使用高音广播喇叭、无人机飞行等活动不符合特定区域、时间段和活动秩序要求，或者未在指定的吸烟点吸烟的", "由相关部门或者园区管理机构、镇人民政府（街道办事处）按照职责予以劝阻、制止", .assignment⟩
theorem rule_411d801f030f_44 (e : Evidence) :
    applyRule check_411d801f030f_44 e = result check_411d801f030f_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411d801f030f_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411d801f030f_44.response = .yes :=
  triggered_iff check_411d801f030f_44 e
example : tests check_411d801f030f_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十一条（节选）　无加害人、责任人，加害人、责任人逃逸或者无力承担的，由社会保险经办机构按照有关规定支付相关费用；
分句明示条件·完整前件与指定办理分支
-/
def check_58f8394d5e5b_31 : Rule :=
  ⟨"无加害人、责任人，加害人、责任人逃逸或者无力承担的", "由社会保险经办机构按照有关规定支付相关费用", .assignment⟩
theorem rule_58f8394d5e5b_31 (e : Evidence) :
    applyRule check_58f8394d5e5b_31 e = result check_58f8394d5e5b_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58f8394d5e5b_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58f8394d5e5b_31.response = .yes :=
  triggered_iff check_58f8394d5e5b_31 e
example : tests check_58f8394d5e5b_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_3f1138a69e6d_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_3f1138a69e6d_2 (e : Evidence) :
    applyRule check_3f1138a69e6d_2 e = result check_3f1138a69e6d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f1138a69e6d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f1138a69e6d_2.response = .yes :=
  triggered_iff check_3f1138a69e6d_2 e
example : tests check_3f1138a69e6d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第二十九条（节选）　举办大型群众性活动需要设置临时性建筑物、构筑物及设施设备的，承办者应当依法履行主体责任，对其安全性能进行检测、检验，保障建筑物、构筑物及设施设备的安全，并报公安机关及相关部门备案。
分句明示条件·完整前件与应办分支
-/
def check_3f1138a69e6d_29 : Rule :=
  ⟨"举办大型群众性活动需要设置临时性建筑物、构筑物及设施设备的", "承办者应当依法履行主体责任，对其安全性能进行检测、检验，保障建筑物、构筑物及设施设备的安全，并报公安机关及相关部门备案", .duty⟩
theorem rule_3f1138a69e6d_29 (e : Evidence) :
    applyRule check_3f1138a69e6d_29 e = result check_3f1138a69e6d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f1138a69e6d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f1138a69e6d_29.response = .yes :=
  triggered_iff check_3f1138a69e6d_29 e
example : tests check_3f1138a69e6d_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十九条（节选）　住宅装修有本条例第十五条规定情形，或者有本条例第十六条第一款规定情形但无设计方案的，施工方不得施工。
分句明示条件·完整前件与禁止分支
-/
def check_f073d67d341c_19 : Rule :=
  ⟨"住宅装修有本条例第十五条规定情形，或者有本条例第十六条第一款规定情形但无设计方案的", "施工方不得施工", .ban⟩
theorem rule_f073d67d341c_19 (e : Evidence) :
    applyRule check_f073d67d341c_19 e = result check_f073d67d341c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f073d67d341c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f073d67d341c_19.response = .yes :=
  triggered_iff check_f073d67d341c_19 e
example : tests check_f073d67d341c_19 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十八条（节选）　法律另有规定的，按照规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_ae5cdf40cfd9_18 : Rule :=
  ⟨"法律另有规定的", "按照规定执行", .referral⟩
theorem rule_ae5cdf40cfd9_18 (e : Evidence) :
    applyRule check_ae5cdf40cfd9_18 e = result check_ae5cdf40cfd9_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ae5cdf40cfd9_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ae5cdf40cfd9_18.response = .yes :=
  triggered_iff check_ae5cdf40cfd9_18 e
example : tests check_ae5cdf40cfd9_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十二条（节选）　严重精神障碍患者出院时，经具有主治医师以上职称的精神科执业医师病情评估，认为有接受定期门诊治疗和社区随访必要的，患者监护人应当协助其接受定期门诊治疗和社区随访。
分句明示条件·完整前件与应办分支
-/
def check_e19c0cc1029a_32 : Rule :=
  ⟨"严重精神障碍患者出院时，经具有主治医师以上职称的精神科执业医师病情评估，认为有接受定期门诊治疗和社区随访必要的", "患者监护人应当协助其接受定期门诊治疗和社区随访", .duty⟩
theorem rule_e19c0cc1029a_32 (e : Evidence) :
    applyRule check_e19c0cc1029a_32 e = result check_e19c0cc1029a_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e19c0cc1029a_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e19c0cc1029a_32.response = .yes :=
  triggered_iff check_e19c0cc1029a_32 e
example : tests check_e19c0cc1029a_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
