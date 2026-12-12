import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第四十二条（节选）　市、县（区）人民政府应当每年向同级人民代表大会常务委员会报告优化营商环境工作，
逐年办理
-/
def check_23826127f011_42 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_23826127f011_42 (e : Evidence) :
    review check_23826127f011_42 e = .complete ↔ fulfilled check_23826127f011_42 e :=
  complete_iff check_23826127f011_42 e
example : tests check_23826127f011_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十五条（节选）　市、县（区）人民政府应当每年组织举办全民健身运动会，
逐年办理
-/
def check_0bd4a23a317b_25 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "组织举办全民健身运动会"⟩
theorem rule_0bd4a23a317b_25 (e : Evidence) :
    review check_0bd4a23a317b_25 e = .complete ↔ fulfilled check_0bd4a23a317b_25 e :=
  complete_iff check_0bd4a23a317b_25 e
example : tests check_0bd4a23a317b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_9ef7b94ca5c5_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_9ef7b94ca5c5_20 (e : Evidence) :
    review check_9ef7b94ca5c5_20 e = .complete ↔ fulfilled check_9ef7b94ca5c5_20 e :=
  complete_iff check_9ef7b94ca5c5_20 e
example : tests check_9ef7b94ca5c5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十四条（节选）　对疑似患有狂犬病的犬只，养犬人应当立即采取隔离等控制措施，
立即办理
-/
def check_9ef7b94ca5c5_24 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人", "立即", "采取隔离等控制措施"⟩
theorem rule_9ef7b94ca5c5_24 (e : Evidence) :
    review check_9ef7b94ca5c5_24 e = .complete ↔ fulfilled check_9ef7b94ca5c5_24 e :=
  complete_iff check_9ef7b94ca5c5_24 e
example : tests check_9ef7b94ca5c5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十五条（节选）　犬只因病死亡或死因不明的，养犬人应当及时将犬尸委托病死畜禽专业无害化处理厂收集处理，
及时办理
-/
def check_9ef7b94ca5c5_25 : Rule := ⟨.time, "犬只因病死亡或死因不明的，养犬人", "及时", "将犬尸委托病死畜禽专业无害化处理厂收集处理"⟩
theorem rule_9ef7b94ca5c5_25 (e : Evidence) :
    review check_9ef7b94ca5c5_25 e = .complete ↔ fulfilled check_9ef7b94ca5c5_25 e :=
  complete_iff check_9ef7b94ca5c5_25 e
example : tests check_9ef7b94ca5c5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第二十三条（节选）　危险废物经营单位利用危险废物生产产品的，应当如实建立产品管理台账，
如实提供
-/
def check_5c5dc70739f4_23 : Rule := ⟨.truthful, "危险废物经营单位利用危险废物生产产品的，", "如实", "建立产品管理台账"⟩
theorem rule_5c5dc70739f4_23 (e : Evidence) :
    review check_5c5dc70739f4_23 e = .complete ↔ fulfilled check_5c5dc70739f4_23 e :=
  complete_iff check_5c5dc70739f4_23 e
example : tests check_5c5dc70739f4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十六条（节选）　市、县城乡规划主管部门应当会同住房城乡建设、国土资源等部门建立规划编制、测绘、勘察设计、施工图审查、开发建设等单位的信用档案，
会同办理
-/
def check_4a91a1a6dd0d_46 : Rule := ⟨.joint, "市、县城乡规划主管部门", "会同住房城乡建设、国土资源等部门", "建立规划编制、测绘、勘察设计、施工图审查、开发建设等单位的信用档案"⟩
theorem rule_4a91a1a6dd0d_46 (e : Evidence) :
    review check_4a91a1a6dd0d_46 e = .complete ↔ fulfilled check_4a91a1a6dd0d_46 e :=
  complete_iff check_4a91a1a6dd0d_46 e
example : tests check_4a91a1a6dd0d_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十七条（节选）　城市供水专业经营单位对其负责管理的城市供水设施，应当定期维修维护，
周期办理
-/
def check_b2664fadfd5f_17 : Rule := ⟨.period, "城市供水专业经营单位对其负责管理的城市供水设施，", "定期", "维修维护"⟩
theorem rule_b2664fadfd5f_17 (e : Evidence) :
    review check_b2664fadfd5f_17 e = .complete ↔ fulfilled check_b2664fadfd5f_17 e :=
  complete_iff check_b2664fadfd5f_17 e
example : tests check_b2664fadfd5f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十九条（节选）　在发生可能影响饮用水安全的突发事件时，城市供水专业经营单位应当立即采取应急处理措施，
立即办理
-/
def check_b2664fadfd5f_39 : Rule := ⟨.time, "在发生可能影响饮用水安全的突发事件时，城市供水专业经营单位", "立即", "采取应急处理措施"⟩
theorem rule_b2664fadfd5f_39 (e : Evidence) :
    review check_b2664fadfd5f_39 e = .complete ↔ fulfilled check_b2664fadfd5f_39 e :=
  complete_iff check_b2664fadfd5f_39 e
example : tests check_b2664fadfd5f_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十二条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当及时清除并分类处理。
及时办理
-/
def check_3d281de1720f_22 : Rule := ⟨.time, "栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者", "及时", "清除并分类处理"⟩
theorem rule_3d281de1720f_22 (e : Evidence) :
    review check_3d281de1720f_22 e = .complete ↔ fulfilled check_3d281de1720f_22 e :=
  complete_iff check_3d281de1720f_22 e
example : tests check_3d281de1720f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十七条（节选）　携带宠物出户，应当及时清除宠物粪便。
及时办理
-/
def check_3d281de1720f_37 : Rule := ⟨.time, "携带宠物出户，", "及时", "清除宠物粪便"⟩
theorem rule_3d281de1720f_37 (e : Evidence) :
    review check_3d281de1720f_37 e = .complete ↔ fulfilled check_3d281de1720f_37 e :=
  complete_iff check_3d281de1720f_37 e
example : tests check_3d281de1720f_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十条（节选）　报纸、广播、电视、网络等公共媒体应当定期刊播公益广告，
周期办理
-/
def check_e77ecc27275b_40 : Rule := ⟨.period, "报纸、广播、电视、网络等公共媒体", "定期", "刊播公益广告"⟩
theorem rule_e77ecc27275b_40 (e : Evidence) :
    review check_e77ecc27275b_40 e = .complete ↔ fulfilled check_e77ecc27275b_40 e :=
  complete_iff check_e77ecc27275b_40 e
example : tests check_e77ecc27275b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十四条（节选）　市、县（区）林业主管部门应当会同有关部门建立湿地执法协作机制，
会同办理
-/
def check_68bcc2768834_34 : Rule := ⟨.joint, "市、县（区）林业主管部门", "会同有关部门", "建立湿地执法协作机制"⟩
theorem rule_68bcc2768834_34 (e : Evidence) :
    review check_68bcc2768834_34 e = .complete ↔ fulfilled check_68bcc2768834_34 e :=
  complete_iff check_68bcc2768834_34 e
example : tests check_68bcc2768834_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十七条（节选）　市、县（区）人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府生态保护与修复工作等情况。
周期办理
-/
def check_5658314f30bb_57 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告本级人民政府生态保护与修复工作等情况"⟩
theorem rule_5658314f30bb_57 (e : Evidence) :
    review check_5658314f30bb_57 e = .complete ↔ fulfilled check_5658314f30bb_57 e :=
  complete_iff check_5658314f30bb_57 e
example : tests check_5658314f30bb_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
