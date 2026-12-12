import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十条（节选）　通化人参类地理标志证明商标专用权人应当向社会公开商标使用管理规则，
社会公开
-/
def check_85df2b7f3237_20 : Rule := ⟨.publicNotice, "通化人参类地理标志证明商标专用权人", "向社会", "公开商标使用管理规则"⟩
theorem rule_85df2b7f3237_20 (e : Evidence) :
    review check_85df2b7f3237_20 e = .complete ↔ fulfilled check_85df2b7f3237_20 e :=
  complete_iff check_85df2b7f3237_20 e
example : tests check_85df2b7f3237_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十一条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_f389d2a4726d_11 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_f389d2a4726d_11 (e : Evidence) :
    review check_f389d2a4726d_11 e = .complete ↔ fulfilled check_f389d2a4726d_11 e :=
  complete_iff check_f389d2a4726d_11 e
example : tests check_f389d2a4726d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第九条（节选）　临时召集的市人民代表大会会议日期和建议会议讨论的主要事项应当及时通知代表。
及时办理
-/
def check_cad2e06e1f75_9 : Rule := ⟨.time, "临时召集的市人民代表大会会议日期和建议会议讨论的主要事项", "及时", "通知代表"⟩
theorem rule_cad2e06e1f75_9 (e : Evidence) :
    review check_cad2e06e1f75_9 e = .complete ↔ fulfilled check_cad2e06e1f75_9 e :=
  complete_iff check_cad2e06e1f75_9 e
example : tests check_cad2e06e1f75_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十八条（节选）　候选人的提名人应当如实向主席团介绍候选人的基本情况，
如实提供
-/
def check_cad2e06e1f75_38 : Rule := ⟨.truthful, "候选人的提名人", "如实", "向主席团介绍候选人的基本情况"⟩
theorem rule_cad2e06e1f75_38 (e : Evidence) :
    review check_cad2e06e1f75_38 e = .complete ↔ fulfilled check_cad2e06e1f75_38 e :=
  complete_iff check_cad2e06e1f75_38 e
example : tests check_cad2e06e1f75_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十八条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，专有部分业主应当及时采取修缮或者其他消除危险措施。
及时办理
-/
def check_60b93c32470a_58 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，专有部分业主", "及时", "采取修缮或者其他消除危险措施"⟩
theorem rule_60b93c32470a_58 (e : Evidence) :
    review check_60b93c32470a_58 e = .complete ↔ fulfilled check_60b93c32470a_58 e :=
  complete_iff check_60b93c32470a_58 e
example : tests check_60b93c32470a_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第七条（节选）　城市管理行政执法部门应当向社会公布举报、投诉渠道。
社会公开
-/
def check_d1a1f976935f_7 : Rule := ⟨.publicNotice, "城市管理行政执法部门", "向社会", "公布举报、投诉渠道"⟩
theorem rule_d1a1f976935f_7 (e : Evidence) :
    review check_d1a1f976935f_7 e = .complete ↔ fulfilled check_d1a1f976935f_7 e :=
  complete_iff check_d1a1f976935f_7 e
example : tests check_d1a1f976935f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十八条（节选）　病死、病害犬只应当按照国家有关规定进行无害化处理，
依指定依据办理
-/
def check_d1a1f976935f_28 : Rule := ⟨.basis, "病死、病害犬只", "按照国家有关规定", "进行无害化处理"⟩
theorem rule_d1a1f976935f_28 (e : Evidence) :
    review check_d1a1f976935f_28 e = .complete ↔ fulfilled check_d1a1f976935f_28 e :=
  complete_iff check_d1a1f976935f_28 e
example : tests check_d1a1f976935f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十九条（节选）　生态环境主管部门或者其他依法行使环境监督管理职责的部门，对保护区和准保护区及周边区域排污单位的排污情况进行现场检查时，被检查单位必须如实反映情况，
如实提供
-/
def check_b376b9c9558a_29 : Rule := ⟨.truthful, "生态环境主管部门或者其他依法行使环境监督管理职责的部门，对保护区和准保护区及周边区域排污单位的排污情况进行现场检查时，被检查单位", "如实", "反映情况"⟩
theorem rule_b376b9c9558a_29 (e : Evidence) :
    review check_b376b9c9558a_29 e = .complete ↔ fulfilled check_b376b9c9558a_29 e :=
  complete_iff check_b376b9c9558a_29 e
example : tests check_b376b9c9558a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十一条（节选）　企业事业单位发生突发事件，造成或者可能造成水源污染事故的，应当立即启动本单位的应急预案，
立即办理
-/
def check_b376b9c9558a_31 : Rule := ⟨.time, "企业事业单位发生突发事件，造成或者可能造成水源污染事故的，", "立即", "启动本单位的应急预案"⟩
theorem rule_b376b9c9558a_31 (e : Evidence) :
    review check_b376b9c9558a_31 e = .complete ↔ fulfilled check_b376b9c9558a_31 e :=
  complete_iff check_b376b9c9558a_31 e
example : tests check_b376b9c9558a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十二条（节选）　获悉水源污染事件信息的公民、法人或者非法人组织，应当立即向人民政府、生态环境主管部门或者水源环境保护工作机构报告。
立即办理
-/
def check_b376b9c9558a_32 : Rule := ⟨.time, "获悉水源污染事件信息的公民、法人或者非法人组织，", "立即", "向人民政府、生态环境主管部门或者水源环境保护工作机构报告"⟩
theorem rule_b376b9c9558a_32 (e : Evidence) :
    review check_b376b9c9558a_32 e = .complete ↔ fulfilled check_b376b9c9558a_32 e :=
  complete_iff check_b376b9c9558a_32 e
example : tests check_b376b9c9558a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十条（节选）　接到举报的有关人民政府、房屋征收部门和其他有关部门对举报应当及时核实、处理。
及时办理
-/
def check_bd5c2bb2fe08_10 : Rule := ⟨.time, "接到举报的有关人民政府、房屋征收部门和其他有关部门对举报", "及时", "核实、处理"⟩
theorem rule_bd5c2bb2fe08_10 (e : Evidence) :
    review check_bd5c2bb2fe08_10 e = .complete ↔ fulfilled check_bd5c2bb2fe08_10 e :=
  complete_iff check_bd5c2bb2fe08_10 e
example : tests check_bd5c2bb2fe08_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第五条（节选）　城乡规划组织编制机关应当及时公布经依法批准的城乡规划。
及时办理
-/
def check_b6e1b55a61ba_5 : Rule := ⟨.time, "城乡规划组织编制机关", "及时", "公布经依法批准的城乡规划"⟩
theorem rule_b6e1b55a61ba_5 (e : Evidence) :
    review check_b6e1b55a61ba_5 e = .complete ↔ fulfilled check_b6e1b55a61ba_5 e :=
  complete_iff check_b6e1b55a61ba_5 e
example : tests check_b6e1b55a61ba_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十四条（节选）　热经营企业对其运营管理的供热设施，应当及时做好检查、养护、维修、更新改造，
及时办理
-/
def check_46eb281add11_34 : Rule := ⟨.time, "热经营企业对其运营管理的供热设施，", "及时", "做好检查、养护、维修、更新改造"⟩
theorem rule_46eb281add11_34 (e : Evidence) :
    review check_46eb281add11_34 e = .complete ↔ fulfilled check_46eb281add11_34 e :=
  complete_iff check_46eb281add11_34 e
example : tests check_46eb281add11_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第五条（节选）　市、县两级人民政府应当按照国家有关规定实施生态保护补偿制度。
依指定依据办理
-/
def check_8f5c0d76b74b_5 : Rule := ⟨.basis, "市、县两级人民政府", "按照国家有关规定", "实施生态保护补偿制度"⟩
theorem rule_8f5c0d76b74b_5 (e : Evidence) :
    review check_8f5c0d76b74b_5 e = .complete ↔ fulfilled check_8f5c0d76b74b_5 e :=
  complete_iff check_8f5c0d76b74b_5 e
example : tests check_8f5c0d76b74b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十四条（节选）　从事畜禽规模养殖应当及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物，
及时办理
-/
def check_8f5c0d76b74b_24 : Rule := ⟨.time, "从事畜禽规模养殖", "及时", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物"⟩
theorem rule_8f5c0d76b74b_24 (e : Evidence) :
    review check_8f5c0d76b74b_24 e = .complete ↔ fulfilled check_8f5c0d76b74b_24 e :=
  complete_iff check_8f5c0d76b74b_24 e
example : tests check_8f5c0d76b74b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十五条（节选）　县（市、区）人民政府及其有关部门应当按照有关规定对社会组织承接社区服务事项、开展活动所需经费给予支持。
依指定依据办理
-/
def check_4c18786bd49a_35 : Rule := ⟨.basis, "县（市、区）人民政府及其有关部门", "按照有关规定", "对社会组织承接社区服务事项、开展活动所需经费给予支持"⟩
theorem rule_4c18786bd49a_35 (e : Evidence) :
    review check_4c18786bd49a_35 e = .complete ↔ fulfilled check_4c18786bd49a_35 e :=
  complete_iff check_4c18786bd49a_35 e
example : tests check_4c18786bd49a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十八条（节选）　街道办事处评议相关职能部门服务社区的事项，应当定期听取社区居民委员会、居民代表意见，
周期办理
-/
def check_4c18786bd49a_38 : Rule := ⟨.period, "街道办事处评议相关职能部门服务社区的事项，", "定期", "听取社区居民委员会、居民代表意见"⟩
theorem rule_4c18786bd49a_38 (e : Evidence) :
    review check_4c18786bd49a_38 e = .complete ↔ fulfilled check_4c18786bd49a_38 e :=
  complete_iff check_4c18786bd49a_38 e
example : tests check_4c18786bd49a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第八条（节选）　市、县两级人民政府文化和旅游主管部门应当会同有关部门对红色旅游资源进行普查、评估，
会同办理
-/
def check_910aefe264df_8 : Rule := ⟨.joint, "市、县两级人民政府文化和旅游主管部门", "会同有关部门", "对红色旅游资源进行普查、评估"⟩
theorem rule_910aefe264df_8 (e : Evidence) :
    review check_910aefe264df_8 e = .complete ↔ fulfilled check_910aefe264df_8 e :=
  complete_iff check_910aefe264df_8 e
example : tests check_910aefe264df_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十一条（节选）　市、县两级人民政府文化和旅游主管部门应当会同有关部门根据红色旅游发展专项规划，
会同办理
-/
def check_910aefe264df_11 : Rule := ⟨.joint, "市、县两级人民政府文化和旅游主管部门", "会同有关部门", "根据红色旅游发展专项规划"⟩
theorem rule_910aefe264df_11 (e : Evidence) :
    review check_910aefe264df_11 e = .complete ↔ fulfilled check_910aefe264df_11 e :=
  complete_iff check_910aefe264df_11 e
example : tests check_910aefe264df_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第三十一条（节选）　市、县两级人民政府文化和旅游主管部门和有关部门应当及时受理处置投诉举报。
及时办理
-/
def check_910aefe264df_31 : Rule := ⟨.time, "市、县两级人民政府文化和旅游主管部门和有关部门", "及时", "受理处置投诉举报"⟩
theorem rule_910aefe264df_31 (e : Evidence) :
    review check_910aefe264df_31 e = .complete ↔ fulfilled check_910aefe264df_31 e :=
  complete_iff check_910aefe264df_31 e
example : tests check_910aefe264df_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
