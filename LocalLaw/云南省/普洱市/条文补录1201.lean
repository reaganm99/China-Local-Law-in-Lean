import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十七条（节选）　起草单位应当及时向有关委员会通报起草工作进展情况。
及时办理
-/
def check_d7c735d0cee7_17 : Rule := ⟨.time, "起草单位", "及时", "向有关委员会通报起草工作进展情况"⟩
theorem rule_d7c735d0cee7_17 (e : Evidence) :
    review check_d7c735d0cee7_17 e = .complete ↔ fulfilled check_d7c735d0cee7_17 e :=
  complete_iff check_d7c735d0cee7_17 e
example : tests check_d7c735d0cee7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十五条（节选）　市、县（区）人力资源社会保障部门应当定期开展养老护理等培训，
周期办理
-/
def check_0e62bd00764a_15 : Rule := ⟨.period, "市、县（区）人力资源社会保障部门", "定期", "开展养老护理等培训"⟩
theorem rule_0e62bd00764a_15 (e : Evidence) :
    review check_0e62bd00764a_15 e = .complete ↔ fulfilled check_0e62bd00764a_15 e :=
  complete_iff check_0e62bd00764a_15 e
example : tests check_0e62bd00764a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十九条（节选）　市、县（区）民政部门应当定期对养老服务机构、组织的人员配备、环境设施设备、运营管理、服务质量、社会信誉等进行综合评估。
周期办理
-/
def check_0e62bd00764a_39 : Rule := ⟨.period, "市、县（区）民政部门", "定期", "对养老服务机构、组织的人员配备、环境设施设备、运营管理、服务质量、社会信誉等进行综合评估"⟩
theorem rule_0e62bd00764a_39 (e : Evidence) :
    review check_0e62bd00764a_39 e = .complete ↔ fulfilled check_0e62bd00764a_39 e :=
  complete_iff check_0e62bd00764a_39 e
example : tests check_0e62bd00764a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第九条（节选）　市、县（区）林业行政部门应当会同农业、茶业等部门编制本行政区域内古茶树资源保护专项规划，
会同办理
-/
def check_c20b556d0919_9 : Rule := ⟨.joint, "市、县（区）林业行政部门", "会同农业、茶业等部门", "编制本行政区域内古茶树资源保护专项规划"⟩
theorem rule_c20b556d0919_9 (e : Evidence) :
    review check_c20b556d0919_9 e = .complete ↔ fulfilled check_c20b556d0919_9 e :=
  complete_iff check_c20b556d0919_9 e
example : tests check_c20b556d0919_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十二条（节选）　市、县（区）市场监管行政部门应当会同林业、农业、茶业等部门建立古茶树原产地品牌保护和产品质量可追溯体系。
会同办理
-/
def check_c20b556d0919_22 : Rule := ⟨.joint, "市、县（区）市场监管行政部门", "会同林业、农业、茶业等部门", "建立古茶树原产地品牌保护和产品质量可追溯体系"⟩
theorem rule_c20b556d0919_22 (e : Evidence) :
    review check_c20b556d0919_22 e = .complete ↔ fulfilled check_c20b556d0919_22 e :=
  complete_iff check_c20b556d0919_22 e
example : tests check_c20b556d0919_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十三条（节选）　市、县（区）人民政府或者有关部门应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动。
周期办理
-/
def check_0e8aec98c0c4_23 : Rule := ⟨.period, "市、县（区）人民政府或者有关部门", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动"⟩
theorem rule_0e8aec98c0c4_23 (e : Evidence) :
    review check_0e8aec98c0c4_23 e = .complete ↔ fulfilled check_0e8aec98c0c4_23 e :=
  complete_iff check_0e8aec98c0c4_23 e
example : tests check_0e8aec98c0c4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十一条（节选）　市、县（区）人民政府或者有关部门应当定期对辖区内文明行为促进工作进行评估，
周期办理
-/
def check_0e8aec98c0c4_31 : Rule := ⟨.period, "市、县（区）人民政府或者有关部门", "定期", "对辖区内文明行为促进工作进行评估"⟩
theorem rule_0e8aec98c0c4_31 (e : Evidence) :
    review check_0e8aec98c0c4_31 e = .complete ↔ fulfilled check_0e8aec98c0c4_31 e :=
  complete_iff check_0e8aec98c0c4_31 e
example : tests check_0e8aec98c0c4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十六条（节选）　物业管理行业协会应当定期发布物业服务价格监测信息，
周期办理
-/
def check_445492ab2ce7_26 : Rule := ⟨.period, "物业管理行业协会", "定期", "发布物业服务价格监测信息"⟩
theorem rule_445492ab2ce7_26 (e : Evidence) :
    review check_445492ab2ce7_26 e = .complete ↔ fulfilled check_445492ab2ce7_26 e :=
  complete_iff check_445492ab2ce7_26 e
example : tests check_445492ab2ce7_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十九条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，责任人应当及时采取修缮或者其他消除危险的安全防范措施。
及时办理
-/
def check_445492ab2ce7_39 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，责任人", "及时", "采取修缮或者其他消除危险的安全防范措施"⟩
theorem rule_445492ab2ce7_39 (e : Evidence) :
    review check_445492ab2ce7_39 e = .complete ↔ fulfilled check_445492ab2ce7_39 e :=
  complete_iff check_445492ab2ce7_39 e
example : tests check_445492ab2ce7_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
