import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十一条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_057c25c95265_31 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_057c25c95265_31 (e : Evidence) :
    review check_057c25c95265_31 e = .complete ↔ fulfilled check_057c25c95265_31 e :=
  complete_iff check_057c25c95265_31 e
example : tests check_057c25c95265_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十条（节选）　本市地方性法规和地方性法规解释，报请自治区人大常委会批准后，应当及时在哈密市人民政府网站和《哈密日报》上全文刊登。
及时办理
-/
def check_0e16491dc8bb_60 : Rule := ⟨.time, "本市地方性法规和地方性法规解释，报请自治区人大常委会批准后，", "及时", "在哈密市人民政府网站和《哈密日报》上全文刊登"⟩
theorem rule_0e16491dc8bb_60 (e : Evidence) :
    review check_0e16491dc8bb_60 e = .complete ↔ fulfilled check_0e16491dc8bb_60 e :=
  complete_iff check_0e16491dc8bb_60 e
example : tests check_0e16491dc8bb_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第九条（节选）　市、区（县）文旅行政部门应当定期组织开展文物专项调查，
周期办理
-/
def check_982e49a788dd_9 : Rule := ⟨.period, "市、区（县）文旅行政部门", "定期", "组织开展文物专项调查"⟩
theorem rule_982e49a788dd_9 (e : Evidence) :
    review check_982e49a788dd_9 e = .complete ↔ fulfilled check_982e49a788dd_9 e :=
  complete_iff check_982e49a788dd_9 e
example : tests check_982e49a788dd_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十四条（节选）　历史文化名城、名村经批准公布后，区（县）人民政府应当及时组织编制历史文化名城、名村保护规划，
及时办理
-/
def check_982e49a788dd_14 : Rule := ⟨.time, "历史文化名城、名村经批准公布后，区（县）人民政府", "及时", "组织编制历史文化名城、名村保护规划"⟩
theorem rule_982e49a788dd_14 (e : Evidence) :
    review check_982e49a788dd_14 e = .complete ↔ fulfilled check_982e49a788dd_14 e :=
  complete_iff check_982e49a788dd_14 e
example : tests check_982e49a788dd_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十八条（节选）　城镇建设过程中发现具有保护价值的建筑物及其附属物的，建设单位应当立即停止施工，
立即办理
-/
def check_982e49a788dd_18 : Rule := ⟨.time, "城镇建设过程中发现具有保护价值的建筑物及其附属物的，建设单位", "立即", "停止施工"⟩
theorem rule_982e49a788dd_18 (e : Evidence) :
    review check_982e49a788dd_18 e = .complete ↔ fulfilled check_982e49a788dd_18 e :=
  complete_iff check_982e49a788dd_18 e
example : tests check_982e49a788dd_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第三十五条（节选）　因供热设施故障或者突发事件导致停热，需停热8小时以上的，供热单位应当立即通知受影响区域的用户并组织抢修恢复供热，
立即办理
-/
def check_6b3f4aedbbce_35 : Rule := ⟨.time, "因供热设施故障或者突发事件导致停热，需停热8小时以上的，供热单位", "立即", "通知受影响区域的用户并组织抢修恢复供热"⟩
theorem rule_6b3f4aedbbce_35 (e : Evidence) :
    review check_6b3f4aedbbce_35 e = .complete ↔ fulfilled check_6b3f4aedbbce_35 e :=
  complete_iff check_6b3f4aedbbce_35 e
example : tests check_6b3f4aedbbce_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十八条（节选）　住房和城乡建设部门应当会同有关部门对项目实施方案进行指导。
会同办理
-/
def check_cf8fad24ff9a_18 : Rule := ⟨.joint, "住房和城乡建设部门", "会同有关部门", "对项目实施方案进行指导"⟩
theorem rule_cf8fad24ff9a_18 (e : Evidence) :
    review check_cf8fad24ff9a_18 e = .complete ↔ fulfilled check_cf8fad24ff9a_18 e :=
  complete_iff check_cf8fad24ff9a_18 e
example : tests check_cf8fad24ff9a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十六条（节选）　既有住宅需要加装或者更新改造电梯，应当按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决。
依指定依据办理
-/
def check_cf8fad24ff9a_26 : Rule := ⟨.basis, "既有住宅需要加装或者更新改造电梯，", "按照《中华人民共和国民法典》关于业主共同决定事项的规定", "进行表决"⟩
theorem rule_cf8fad24ff9a_26 (e : Evidence) :
    review check_cf8fad24ff9a_26 e = .complete ↔ fulfilled check_cf8fad24ff9a_26 e :=
  complete_iff check_cf8fad24ff9a_26 e
example : tests check_cf8fad24ff9a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十二条（节选）　市、区（县）民政部门应当会同自然资源、住房和城乡建设等部门根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老等状况，
会同办理
-/
def check_794d13e6434f_12 : Rule := ⟨.joint, "市、区（县）民政部门", "会同自然资源、住房和城乡建设等部门", "根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老等状况"⟩
theorem rule_794d13e6434f_12 (e : Evidence) :
    review check_794d13e6434f_12 e = .complete ↔ fulfilled check_794d13e6434f_12 e :=
  complete_iff check_794d13e6434f_12 e
example : tests check_794d13e6434f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十五条（节选）　农村公共养老服务设施应当免费向老年人开放，
免费办理
-/
def check_794d13e6434f_15 : Rule := ⟨.free, "农村公共养老服务设施", "免费", "向老年人开放"⟩
theorem rule_794d13e6434f_15 (e : Evidence) :
    review check_794d13e6434f_15 e = .complete ↔ fulfilled check_794d13e6434f_15 e :=
  complete_iff check_794d13e6434f_15 e
example : tests check_794d13e6434f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第八条（节选）　市、区（县）水行政部门应当会同发展和改革等相关部门编制本行政区域水资源综合规划，
会同办理
-/
def check_e74a124d20f1_8 : Rule := ⟨.joint, "市、区（县）水行政部门", "会同发展和改革等相关部门", "编制本行政区域水资源综合规划"⟩
theorem rule_e74a124d20f1_8 (e : Evidence) :
    review check_e74a124d20f1_8 e = .complete ↔ fulfilled check_e74a124d20f1_8 e :=
  complete_iff check_e74a124d20f1_8 e
example : tests check_e74a124d20f1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第十一条（节选）　市、区（县）政务服务管理机构应当会同政务服务部门根据政务服务事项清单编制办事指南。
会同办理
-/
def check_b0f68332bc60_11 : Rule := ⟨.joint, "市、区（县）政务服务管理机构", "会同政务服务部门", "根据政务服务事项清单编制办事指南"⟩
theorem rule_b0f68332bc60_11 (e : Evidence) :
    review check_b0f68332bc60_11 e = .complete ↔ fulfilled check_b0f68332bc60_11 e :=
  complete_iff check_b0f68332bc60_11 e
example : tests check_b0f68332bc60_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
