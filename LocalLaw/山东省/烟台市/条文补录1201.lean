import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十六条（节选）　错误、遗漏、超期公示行政许可和行政处罚信息、错误认定失信联合惩戒对象名单、错误采取失信联合惩戒措施损害市场主体合法权益的，有关单位应当及时更正或者撤销，
及时办理
-/
def check_8fb5e13079f6_16 : Rule := ⟨.time, "错误、遗漏、超期公示行政许可和行政处罚信息、错误认定失信联合惩戒对象名单、错误采取失信联合惩戒措施损害市场主体合法权益的，有关单位", "及时", "更正或者撤销"⟩
theorem rule_8fb5e13079f6_16 (e : Evidence) :
    review check_8fb5e13079f6_16 e = .complete ↔ fulfilled check_8fb5e13079f6_16 e :=
  complete_iff check_8fb5e13079f6_16 e
example : tests check_8fb5e13079f6_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十二条（节选）　市、县（市、区）人民政府承担全民阅读职责的主管部门应当定期向公众推荐优秀读物，
周期办理
-/
def check_0c6c2b6f14c4_22 : Rule := ⟨.period, "市、县（市、区）人民政府承担全民阅读职责的主管部门", "定期", "向公众推荐优秀读物"⟩
theorem rule_0c6c2b6f14c4_22 (e : Evidence) :
    review check_0c6c2b6f14c4_22 e = .complete ↔ fulfilled check_0c6c2b6f14c4_22 e :=
  complete_iff check_0c6c2b6f14c4_22 e
example : tests check_0c6c2b6f14c4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十三条（节选）　公共图书馆、农家书屋、社区书屋、职工书屋应当定期补充、更新阅读资源，
周期办理
-/
def check_0c6c2b6f14c4_23 : Rule := ⟨.period, "公共图书馆、农家书屋、社区书屋、职工书屋", "定期", "补充、更新阅读资源"⟩
theorem rule_0c6c2b6f14c4_23 (e : Evidence) :
    review check_0c6c2b6f14c4_23 e = .complete ↔ fulfilled check_0c6c2b6f14c4_23 e :=
  complete_iff check_0c6c2b6f14c4_23 e
example : tests check_0c6c2b6f14c4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第二十一条（节选）　对疑似患有狂犬病的犬只，养犬人、犬只经营机构、动物诊疗机构和犬只收容救助场所等应当立即采取隔离控制措施，
立即办理
-/
def check_65ac9a69cffc_21 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人、犬只经营机构、动物诊疗机构和犬只收容救助场所等", "立即", "采取隔离控制措施"⟩
theorem rule_65ac9a69cffc_21 (e : Evidence) :
    review check_65ac9a69cffc_21 e = .complete ↔ fulfilled check_65ac9a69cffc_21 e :=
  complete_iff check_65ac9a69cffc_21 e
example : tests check_65ac9a69cffc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三十条（节选）　以委托管理方式运营的，运营方应当定期向委托方报告机构资产、运营以及其他重大情况。
周期办理
-/
def check_bd1639866ec0_30 : Rule := ⟨.period, "以委托管理方式运营的，运营方", "定期", "向委托方报告机构资产、运营以及其他重大情况"⟩
theorem rule_bd1639866ec0_30 (e : Evidence) :
    review check_bd1639866ec0_30 e = .complete ↔ fulfilled check_bd1639866ec0_30 e :=
  complete_iff check_bd1639866ec0_30 e
example : tests check_bd1639866ec0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十条（节选）　饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，供水单位应当立即采取应急处理措施，
立即办理
-/
def check_331ac3496683_30 : Rule := ⟨.time, "饮用水水源发生水污染事故，或者发生其他可能影响饮用水安全的突发性事件，供水单位", "立即", "采取应急处理措施"⟩
theorem rule_331ac3496683_30 (e : Evidence) :
    review check_331ac3496683_30 e = .complete ↔ fulfilled check_331ac3496683_30 e :=
  complete_iff check_331ac3496683_30 e
example : tests check_331ac3496683_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十二条（节选）　市、县（市、区）人民政府自然资源和规划部门应当会同生态环境等相关部门编制山体保护规划。
会同办理
-/
def check_7fc810291c8b_12 : Rule := ⟨.joint, "市、县（市、区）人民政府自然资源和规划部门", "会同生态环境等相关部门", "编制山体保护规划"⟩
theorem rule_7fc810291c8b_12 (e : Evidence) :
    review check_7fc810291c8b_12 e = .complete ↔ fulfilled check_7fc810291c8b_12 e :=
  complete_iff check_7fc810291c8b_12 e
example : tests check_7fc810291c8b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十三条（节选）　对遭到破坏的山体或者存在地质灾害隐患的山体，应当及时修复治理，
及时办理
-/
def check_7fc810291c8b_23 : Rule := ⟨.time, "对遭到破坏的山体或者存在地质灾害隐患的山体，", "及时", "修复治理"⟩
theorem rule_7fc810291c8b_23 (e : Evidence) :
    review check_7fc810291c8b_23 e = .complete ↔ fulfilled check_7fc810291c8b_23 e :=
  complete_iff check_7fc810291c8b_23 e
example : tests check_7fc810291c8b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十一条（节选）　物业服务企业应当按照物业服务合同约定以及物业管理相关规定承担房屋共有部分的管理、维护等责任，
依指定依据办理
-/
def check_07aa9b60418a_11 : Rule := ⟨.basis, "物业服务企业", "按照物业服务合同约定以及物业管理相关规定", "承担房屋共有部分的管理、维护等责任"⟩
theorem rule_07aa9b60418a_11 (e : Evidence) :
    review check_07aa9b60418a_11 e = .complete ↔ fulfilled check_07aa9b60418a_11 e :=
  complete_iff check_07aa9b60418a_11 e
example : tests check_07aa9b60418a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十六条（节选）　房屋使用安全责任人发现房屋出现险情，可能危及公共安全的，应当立即设置明显警示标识，
立即办理
-/
def check_07aa9b60418a_36 : Rule := ⟨.time, "房屋使用安全责任人发现房屋出现险情，可能危及公共安全的，", "立即", "设置明显警示标识"⟩
theorem rule_07aa9b60418a_36 (e : Evidence) :
    review check_07aa9b60418a_36 e = .complete ↔ fulfilled check_07aa9b60418a_36 e :=
  complete_iff check_07aa9b60418a_36 e
example : tests check_07aa9b60418a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十七条（节选）　区（市）住房城乡建设部门、乡镇人民政府、街道办事处等有关单位对在工作检查中发现房屋出现险情，可能危及公共安全的，应当立即采取设置警示标识等安全防范措施，
立即办理
-/
def check_07aa9b60418a_37 : Rule := ⟨.time, "区（市）住房城乡建设部门、乡镇人民政府、街道办事处等有关单位对在工作检查中发现房屋出现险情，可能危及公共安全的，", "立即", "采取设置警示标识等安全防范措施"⟩
theorem rule_07aa9b60418a_37 (e : Evidence) :
    review check_07aa9b60418a_37 e = .complete ↔ fulfilled check_07aa9b60418a_37 e :=
  complete_iff check_07aa9b60418a_37 e
example : tests check_07aa9b60418a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十六条（节选）　数据收集、持有、管理、使用等数据安全责任单位向境外提供国家规定的重要数据，应当按照国家有关规定实行数据出境安全评估和国家安全审查。
依指定依据办理
-/
def check_2e22afbcfe0a_46 : Rule := ⟨.basis, "数据收集、持有、管理、使用等数据安全责任单位向境外提供国家规定的重要数据，", "按照国家有关规定", "实行数据出境安全评估和国家安全审查"⟩
theorem rule_2e22afbcfe0a_46 (e : Evidence) :
    review check_2e22afbcfe0a_46 e = .complete ↔ fulfilled check_2e22afbcfe0a_46 e :=
  complete_iff check_2e22afbcfe0a_46 e
example : tests check_2e22afbcfe0a_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十一条（节选）　市、县（市、区）人民政府对参与科技创新体系和创新能力建设做出突出贡献的民营经济组织，应当按照有关规定予以奖励。
依指定依据办理
-/
def check_e5b0635233d0_11 : Rule := ⟨.basis, "市、县（市、区）人民政府对参与科技创新体系和创新能力建设做出突出贡献的民营经济组织，", "按照有关规定", "予以奖励"⟩
theorem rule_e5b0635233d0_11 (e : Evidence) :
    review check_e5b0635233d0_11 e = .complete ↔ fulfilled check_e5b0635233d0_11 e :=
  complete_iff check_e5b0635233d0_11 e
example : tests check_e5b0635233d0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十条（节选）　船舶航行、停泊、作业，应当及时接收气象海况信息，
及时办理
-/
def check_f8f28f0c95a6_10 : Rule := ⟨.time, "船舶航行、停泊、作业，", "及时", "接收气象海况信息"⟩
theorem rule_f8f28f0c95a6_10 (e : Evidence) :
    review check_f8f28f0c95a6_10 e = .complete ↔ fulfilled check_f8f28f0c95a6_10 e :=
  complete_iff check_f8f28f0c95a6_10 e
example : tests check_f8f28f0c95a6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十二条（节选）　货运车辆还应当如实提供其装载货物的信息。
如实提供
-/
def check_f8f28f0c95a6_32 : Rule := ⟨.truthful, "货运车辆还", "如实", "提供其装载货物的信息"⟩
theorem rule_f8f28f0c95a6_32 (e : Evidence) :
    review check_f8f28f0c95a6_32 e = .complete ↔ fulfilled check_f8f28f0c95a6_32 e :=
  complete_iff check_f8f28f0c95a6_32 e
example : tests check_f8f28f0c95a6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十六条（节选）　市、区（市）人民政府财政、科学技术行政部门应当会同有关部门完善财政科研经费管理，
会同办理
-/
def check_fe5095ff7cc8_56 : Rule := ⟨.joint, "市、区（市）人民政府财政、科学技术行政部门", "会同有关部门", "完善财政科研经费管理"⟩
theorem rule_fe5095ff7cc8_56 (e : Evidence) :
    review check_fe5095ff7cc8_56 e = .complete ↔ fulfilled check_fe5095ff7cc8_56 e :=
  complete_iff check_fe5095ff7cc8_56 e
example : tests check_fe5095ff7cc8_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十二条（节选）　统计部门应当会同科学技术行政等部门加强科技创新统计制度贯彻落实，
会同办理
-/
def check_fe5095ff7cc8_62 : Rule := ⟨.joint, "统计部门", "会同科学技术行政等部门", "加强科技创新统计制度贯彻落实"⟩
theorem rule_fe5095ff7cc8_62 (e : Evidence) :
    review check_fe5095ff7cc8_62 e = .complete ↔ fulfilled check_fe5095ff7cc8_62 e :=
  complete_iff check_fe5095ff7cc8_62 e
example : tests check_fe5095ff7cc8_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十一条（节选）　非居民用水单位应当按照有关规定缴纳超计划、超定额累进加价水费。
依指定依据办理
-/
def check_6401d47f0ce9_11 : Rule := ⟨.basis, "非居民用水单位", "按照有关规定", "缴纳超计划、超定额累进加价水费"⟩
theorem rule_6401d47f0ce9_11 (e : Evidence) :
    review check_6401d47f0ce9_11 e = .complete ↔ fulfilled check_6401d47f0ce9_11 e :=
  complete_iff check_6401d47f0ce9_11 e
example : tests check_6401d47f0ce9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十六条（节选）　建立健全供水统计制度，公共供水单位应当定期向城市节约用水主管部门报送取水、供水统计报表和非居民用水单位的实际用水量。
周期办理
-/
def check_6401d47f0ce9_26 : Rule := ⟨.period, "建立健全供水统计制度，公共供水单位", "定期", "向城市节约用水主管部门报送取水、供水统计报表和非居民用水单位的实际用水量"⟩
theorem rule_6401d47f0ce9_26 (e : Evidence) :
    review check_6401d47f0ce9_26 e = .complete ↔ fulfilled check_6401d47f0ce9_26 e :=
  complete_iff check_6401d47f0ce9_26 e
example : tests check_6401d47f0ce9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十七条（节选）　饮用水供水单位应当按照有关规定制定饮用水安全突发事件的应急预案，
依指定依据办理
-/
def check_d9ce413369ea_17 : Rule := ⟨.basis, "饮用水供水单位", "按照有关规定", "制定饮用水安全突发事件的应急预案"⟩
theorem rule_d9ce413369ea_17 (e : Evidence) :
    review check_d9ce413369ea_17 e = .complete ↔ fulfilled check_d9ce413369ea_17 e :=
  complete_iff check_d9ce413369ea_17 e
example : tests check_d9ce413369ea_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第八条（节选）　市商务部门应当会同有关部门制定酿酒葡萄苗木繁育、酿酒葡萄栽培等技术规程，
会同办理
-/
def check_20a4169b798d_8 : Rule := ⟨.joint, "市商务部门", "会同有关部门", "制定酿酒葡萄苗木繁育、酿酒葡萄栽培等技术规程"⟩
theorem rule_20a4169b798d_8 (e : Evidence) :
    review check_20a4169b798d_8 e = .complete ↔ fulfilled check_20a4169b798d_8 e :=
  complete_iff check_20a4169b798d_8 e
example : tests check_20a4169b798d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
