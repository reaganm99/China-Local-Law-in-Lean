import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十一条（节选）　市人民代表大会会议通过的决定、决议、选举结果或者表决结果，应当及时向社会公布。
及时办理
-/
def check_7867c84ff0fc_21 : Rule := ⟨.time, "市人民代表大会会议通过的决定、决议、选举结果或者表决结果，", "及时", "向社会公布"⟩
theorem rule_7867c84ff0fc_21 (e : Evidence) :
    review check_7867c84ff0fc_21 e = .complete ↔ fulfilled check_7867c84ff0fc_21 e :=
  complete_iff check_7867c84ff0fc_21 e
example : tests check_7867c84ff0fc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十一条（节选）　提名或者推荐候选人应当如实介绍候选人的基本情况，
如实提供
-/
def check_7867c84ff0fc_41 : Rule := ⟨.truthful, "提名或者推荐候选人", "如实", "介绍候选人的基本情况"⟩
theorem rule_7867c84ff0fc_41 (e : Evidence) :
    review check_7867c84ff0fc_41 e = .complete ↔ fulfilled check_7867c84ff0fc_41 e :=
  complete_iff check_7867c84ff0fc_41 e
example : tests check_7867c84ff0fc_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十条（节选）　市商务部门应当会同市场监督管理、城市管理等部门确定农贸市场名录并向社会公布，
会同办理
-/
def check_a2056ca709d1_10 : Rule := ⟨.joint, "市商务部门", "会同市场监督管理、城市管理等部门", "确定农贸市场名录并向社会公布"⟩
theorem rule_a2056ca709d1_10 (e : Evidence) :
    review check_a2056ca709d1_10 e = .complete ↔ fulfilled check_a2056ca709d1_10 e :=
  complete_iff check_a2056ca709d1_10 e
example : tests check_a2056ca709d1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会通过的地方性法规，其文本以及草案的说明、审议结果的报告等，应当及时在政府网站及《克拉玛依日报》上刊载。
及时办理
-/
def check_cfaec50ad22c_48 : Rule := ⟨.time, "市人民代表大会及其常务委员会通过的地方性法规，其文本以及草案的说明、审议结果的报告等，", "及时", "在政府网站及《克拉玛依日报》上刊载"⟩
theorem rule_cfaec50ad22c_48 (e : Evidence) :
    review check_cfaec50ad22c_48 e = .complete ↔ fulfilled check_cfaec50ad22c_48 e :=
  complete_iff check_cfaec50ad22c_48 e
example : tests check_cfaec50ad22c_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十八条（节选）　人大街道工委应当定期向区人大常委会报告工作。
周期办理
-/
def check_896356ca6346_18 : Rule := ⟨.period, "人大街道工委", "定期", "向区人大常委会报告工作"⟩
theorem rule_896356ca6346_18 (e : Evidence) :
    review check_896356ca6346_18 e = .complete ↔ fulfilled check_896356ca6346_18 e :=
  complete_iff check_896356ca6346_18 e
example : tests check_896356ca6346_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第八条（节选）　根据城市总体规划要求，独山子区、乌尔禾区人民政府应当会同市自然资源主管部门组织编制分区规划，
会同办理
-/
def check_19c1c03c1a7a_8 : Rule := ⟨.joint, "根据城市总体规划要求，独山子区、乌尔禾区人民政府", "会同市自然资源主管部门", "组织编制分区规划"⟩
theorem rule_19c1c03c1a7a_8 (e : Evidence) :
    review check_19c1c03c1a7a_8 e = .complete ↔ fulfilled check_19c1c03c1a7a_8 e :=
  complete_iff check_19c1c03c1a7a_8 e
example : tests check_19c1c03c1a7a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文节选
第三条（节选）　物业服务企业应当及时做好居民小区垃圾清运、绿化修剪、积水清理，
及时办理
-/
def check_b112665c6913_3 : Rule := ⟨.time, "物业服务企业", "及时", "做好居民小区垃圾清运、绿化修剪、积水清理"⟩
theorem rule_b112665c6913_3 (e : Evidence) :
    review check_b112665c6913_3 e = .complete ↔ fulfilled check_b112665c6913_3 e :=
  complete_iff check_b112665c6913_3 e
example : tests check_b112665c6913_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第六条（节选）　单位和有劳动能力的公民，应当依照国家和自治区的有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_bf6d1108ee5d_6 : Rule := ⟨.basis, "单位和有劳动能力的公民，", "依照国家和自治区的有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_bf6d1108ee5d_6 (e : Evidence) :
    review check_bf6d1108ee5d_6 e = .complete ↔ fulfilled check_bf6d1108ee5d_6 e :=
  complete_iff check_bf6d1108ee5d_6 e
example : tests check_bf6d1108ee5d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十三条（节选）　绿化工程建成后，建设单位应当及时组织竣工验收，
及时办理
-/
def check_bf6d1108ee5d_13 : Rule := ⟨.time, "绿化工程建成后，建设单位", "及时", "组织竣工验收"⟩
theorem rule_bf6d1108ee5d_13 (e : Evidence) :
    review check_bf6d1108ee5d_13 e = .complete ↔ fulfilled check_bf6d1108ee5d_13 e :=
  complete_iff check_bf6d1108ee5d_13 e
example : tests check_bf6d1108ee5d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十九条（节选）　石油化工企业应当按照相关规定建立泄漏检测与修复制度体系，
依指定依据办理
-/
def check_d3d6930a6fa9_19 : Rule := ⟨.basis, "石油化工企业", "按照相关规定", "建立泄漏检测与修复制度体系"⟩
theorem rule_d3d6930a6fa9_19 (e : Evidence) :
    review check_d3d6930a6fa9_19 e = .complete ↔ fulfilled check_d3d6930a6fa9_19 e :=
  complete_iff check_d3d6930a6fa9_19 e
example : tests check_d3d6930a6fa9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十条（节选）　定期进行挥发性有机物泄漏检测，发现有机物泄漏的应当及时采取补救措施。
及时办理
-/
def check_d3d6930a6fa9_20 : Rule := ⟨.time, "定期进行挥发性有机物泄漏检测，发现有机物泄漏的", "及时", "采取补救措施"⟩
theorem rule_d3d6930a6fa9_20 (e : Evidence) :
    review check_d3d6930a6fa9_20 e = .complete ↔ fulfilled check_d3d6930a6fa9_20 e :=
  complete_iff check_d3d6930a6fa9_20 e
example : tests check_d3d6930a6fa9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第十条（节选）　市、区工业和信息化主管部门应当会同自然资源、文物部门组织编制本辖区石油工业遗产保护专项规划。
会同办理
-/
def check_14f25fe57614_10 : Rule := ⟨.joint, "市、区工业和信息化主管部门", "会同自然资源、文物部门", "组织编制本辖区石油工业遗产保护专项规划"⟩
theorem rule_14f25fe57614_10 (e : Evidence) :
    review check_14f25fe57614_10 e = .complete ↔ fulfilled check_14f25fe57614_10 e :=
  complete_iff check_14f25fe57614_10 e
example : tests check_14f25fe57614_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第十八条（节选）　石油工业遗产保护单位或保护区名单自公布之日起一年内，市工业和信息化主管部门应当会同市自然资源部门划定保护单位和保护区的保护范围，
会同办理
-/
def check_14f25fe57614_18 : Rule := ⟨.joint, "石油工业遗产保护单位或保护区名单自公布之日起一年内，市工业和信息化主管部门", "会同市自然资源部门", "划定保护单位和保护区的保护范围"⟩
theorem rule_14f25fe57614_18 (e : Evidence) :
    review check_14f25fe57614_18 e = .complete ↔ fulfilled check_14f25fe57614_18 e :=
  complete_iff check_14f25fe57614_18 e
example : tests check_14f25fe57614_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
