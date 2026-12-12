import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十七条（节选）　在核心保护区内举办社会、文化、商业活动等，应当按照有关规定办理手续。
依指定依据办理
-/
def check_bc246a44de47_17 : Rule := ⟨.basis, "在核心保护区内举办社会、文化、商业活动等，", "按照有关规定", "办理手续"⟩
theorem rule_bc246a44de47_17 (e : Evidence) :
    review check_bc246a44de47_17 e = .complete ↔ fulfilled check_bc246a44de47_17 e :=
  complete_iff check_bc246a44de47_17 e
example : tests check_bc246a44de47_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十二条（节选）　对濒危的非物质文化遗产，肥西县、三河镇人民政府应当及时进行抢救性保护。
及时办理
-/
def check_bc246a44de47_22 : Rule := ⟨.time, "对濒危的非物质文化遗产，肥西县、三河镇人民政府", "及时", "进行抢救性保护"⟩
theorem rule_bc246a44de47_22 (e : Evidence) :
    review check_bc246a44de47_22 e = .complete ↔ fulfilled check_bc246a44de47_22 e :=
  complete_iff check_bc246a44de47_22 e
example : tests check_bc246a44de47_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十六条（节选）　对有特异体质、特定疾病或者其他异常心理状况的学生，其父母或者其他监护人应当及时书面告知学校，
及时办理
-/
def check_44043b58d5e1_16 : Rule := ⟨.time, "对有特异体质、特定疾病或者其他异常心理状况的学生，其父母或者其他监护人", "及时", "书面告知学校"⟩
theorem rule_44043b58d5e1_16 (e : Evidence) :
    review check_44043b58d5e1_16 e = .complete ↔ fulfilled check_44043b58d5e1_16 e :=
  complete_iff check_44043b58d5e1_16 e
example : tests check_44043b58d5e1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十八条（节选）　发生学生人身伤害事故，学校应当立即采取措施救助受伤害学生，
立即办理
-/
def check_44043b58d5e1_18 : Rule := ⟨.time, "发生学生人身伤害事故，学校", "立即", "采取措施救助受伤害学生"⟩
theorem rule_44043b58d5e1_18 (e : Evidence) :
    review check_44043b58d5e1_18 e = .complete ↔ fulfilled check_44043b58d5e1_18 e :=
  complete_iff check_44043b58d5e1_18 e
example : tests check_44043b58d5e1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十九条（节选）　属于重大伤害事故的，应当立即报告教育行政主管部门以及有关部门，
立即办理
-/
def check_44043b58d5e1_19 : Rule := ⟨.time, "属于重大伤害事故的，", "立即", "报告教育行政主管部门以及有关部门"⟩
theorem rule_44043b58d5e1_19 (e : Evidence) :
    review check_44043b58d5e1_19 e = .complete ↔ fulfilled check_44043b58d5e1_19 e :=
  complete_iff check_44043b58d5e1_19 e
example : tests check_44043b58d5e1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十七条（节选）　市、县（市）区人民政府及其有关部门应当定期对规章、规范性文件和有关政策规定进行清理，
周期办理
-/
def check_ff2f8f34ec24_17 : Rule := ⟨.period, "市、县（市）区人民政府及其有关部门", "定期", "对规章、规范性文件和有关政策规定进行清理"⟩
theorem rule_ff2f8f34ec24_17 (e : Evidence) :
    review check_ff2f8f34ec24_17 e = .complete ↔ fulfilled check_ff2f8f34ec24_17 e :=
  complete_iff check_ff2f8f34ec24_17 e
example : tests check_ff2f8f34ec24_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十二条（节选）　对于适用一般程序的行政处罚案件应当按照有关规定实行群众公议。
依指定依据办理
-/
def check_ff2f8f34ec24_32 : Rule := ⟨.basis, "对于适用一般程序的行政处罚案件", "按照有关规定", "实行群众公议"⟩
theorem rule_ff2f8f34ec24_32 (e : Evidence) :
    review check_ff2f8f34ec24_32 e = .complete ↔ fulfilled check_ff2f8f34ec24_32 e :=
  complete_iff check_ff2f8f34ec24_32 e
example : tests check_ff2f8f34ec24_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第四十条（节选）　市、县（市）区人民政府监察机关对媒体曝光的案件，应当及时依法处理，
及时办理
-/
def check_ff2f8f34ec24_40 : Rule := ⟨.time, "市、县（市）区人民政府监察机关对媒体曝光的案件，", "及时", "依法处理"⟩
theorem rule_ff2f8f34ec24_40 (e : Evidence) :
    review check_ff2f8f34ec24_40 e = .complete ↔ fulfilled check_ff2f8f34ec24_40 e :=
  complete_iff check_ff2f8f34ec24_40 e
example : tests check_ff2f8f34ec24_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十三条（节选）　供水、供电、供气、供热、通信等单位应当向社会公开依法确定的收费范围、收费标准、服务标准、服务流程和服务时限等内容，
社会公开
-/
def check_b99e924cb398_13 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、通信等单位", "向社会", "公开依法确定的收费范围、收费标准、服务标准、服务流程和服务时限等内容"⟩
theorem rule_b99e924cb398_13 (e : Evidence) :
    review check_b99e924cb398_13 e = .complete ↔ fulfilled check_b99e924cb398_13 e :=
  complete_iff check_b99e924cb398_13 e
example : tests check_b99e924cb398_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十八条（节选）　市、县（市）区人民政府及其有关部门应当按照有关规定编制监督管理事项目录清单，
依指定依据办理
-/
def check_b99e924cb398_38 : Rule := ⟨.basis, "市、县（市）区人民政府及其有关部门", "按照有关规定", "编制监督管理事项目录清单"⟩
theorem rule_b99e924cb398_38 (e : Evidence) :
    review check_b99e924cb398_38 e = .complete ↔ fulfilled check_b99e924cb398_38 e :=
  complete_iff check_b99e924cb398_38 e
example : tests check_b99e924cb398_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十九条（节选）　市、县（市）区人民政府及其有关部门应当按照国家规定加强监督管理标准化规范化建设，
依指定依据办理
-/
def check_b99e924cb398_39 : Rule := ⟨.basis, "市、县（市）区人民政府及其有关部门", "按照国家规定", "加强监督管理标准化规范化建设"⟩
theorem rule_b99e924cb398_39 (e : Evidence) :
    review check_b99e924cb398_39 e = .complete ↔ fulfilled check_b99e924cb398_39 e :=
  complete_iff check_b99e924cb398_39 e
example : tests check_b99e924cb398_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十八条（节选）　市、县（市）区人民政府有关部门应当按照国家规定建立市场主体信用记录档案，
依指定依据办理
-/
def check_b99e924cb398_48 : Rule := ⟨.basis, "市、县（市）区人民政府有关部门", "按照国家规定", "建立市场主体信用记录档案"⟩
theorem rule_b99e924cb398_48 (e : Evidence) :
    review check_b99e924cb398_48 e = .complete ↔ fulfilled check_b99e924cb398_48 e :=
  complete_iff check_b99e924cb398_48 e
example : tests check_b99e924cb398_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十六条（节选）　市、县（市）区、乡镇人民政府以及居民委员会、村民委员会应当按照有关规定建立物业管理矛盾纠纷调解机制，
依指定依据办理
-/
def check_acefd529c497_46 : Rule := ⟨.basis, "市、县（市）区、乡镇人民政府以及居民委员会、村民委员会", "按照有关规定", "建立物业管理矛盾纠纷调解机制"⟩
theorem rule_acefd529c497_46 (e : Evidence) :
    review check_acefd529c497_46 e = .complete ↔ fulfilled check_acefd529c497_46 e :=
  complete_iff check_acefd529c497_46 e
example : tests check_acefd529c497_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十五条（节选）　市、县（市）区人民政府应当及时发布国有企业、集体企业改制、农村合作金融机构改制、农村商业银行发起设立和增资扩股、设立村镇银行等信息，
及时办理
-/
def check_a9054735f30c_25 : Rule := ⟨.time, "市、县（市）区人民政府", "及时", "发布国有企业、集体企业改制、农村合作金融机构改制、农村商业银行发起设立和增资扩股、设立村镇银行等信息"⟩
theorem rule_a9054735f30c_25 (e : Evidence) :
    review check_a9054735f30c_25 e = .complete ↔ fulfilled check_a9054735f30c_25 e :=
  complete_iff check_a9054735f30c_25 e
example : tests check_a9054735f30c_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第八条（节选）　市、县（市）区体育行政主管部门应当定期对全民健身场地设施进行普查。
周期办理
-/
def check_f42f52b7c44c_8 : Rule := ⟨.period, "市、县（市）区体育行政主管部门", "定期", "对全民健身场地设施进行普查"⟩
theorem rule_f42f52b7c44c_8 (e : Evidence) :
    review check_f42f52b7c44c_8 e = .complete ↔ fulfilled check_f42f52b7c44c_8 e :=
  complete_iff check_f42f52b7c44c_8 e
example : tests check_f42f52b7c44c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十四条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗卫生机构进行治疗，
立即办理
-/
def check_0ed234e1bec3_24 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗卫生机构进行治疗"⟩
theorem rule_0ed234e1bec3_24 (e : Evidence) :
    review check_0ed234e1bec3_24 e = .complete ↔ fulfilled check_0ed234e1bec3_24 e :=
  complete_iff check_0ed234e1bec3_24 e
example : tests check_0ed234e1bec3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十三条（节选）　市、县（市）区民政部门应当会同有关部门加强社区居民委员会环境和物业管理委员会建设，
会同办理
-/
def check_c18dfeedc321_33 : Rule := ⟨.joint, "市、县（市）区民政部门", "会同有关部门", "加强社区居民委员会环境和物业管理委员会建设"⟩
theorem rule_c18dfeedc321_33 (e : Evidence) :
    review check_c18dfeedc321_33 e = .complete ↔ fulfilled check_c18dfeedc321_33 e :=
  complete_iff check_c18dfeedc321_33 e
example : tests check_c18dfeedc321_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十四条（节选）　市、县（市）区生态环境主管部门应当会同公安机关根据保护和改善声环境质量的需要，
会同办理
-/
def check_c18dfeedc321_34 : Rule := ⟨.joint, "市、县（市）区生态环境主管部门", "会同公安机关", "根据保护和改善声环境质量的需要"⟩
theorem rule_c18dfeedc321_34 (e : Evidence) :
    review check_c18dfeedc321_34 e = .complete ↔ fulfilled check_c18dfeedc321_34 e :=
  complete_iff check_c18dfeedc321_34 e
example : tests check_c18dfeedc321_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十五条（节选）　机动船舶进入市区水域、码头，应当按照国家规定使用汽笛。
依指定依据办理
-/
def check_c18dfeedc321_35 : Rule := ⟨.basis, "机动船舶进入市区水域、码头，", "按照国家规定", "使用汽笛"⟩
theorem rule_c18dfeedc321_35 (e : Evidence) :
    review check_c18dfeedc321_35 e = .complete ↔ fulfilled check_c18dfeedc321_35 e :=
  complete_iff check_c18dfeedc321_35 e
example : tests check_c18dfeedc321_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十二条（节选）　逐步推进在城市道路统一建设用于铺设地下管线的地下管道、综合管廊等设施，并应当按照有关规定实行有偿使用制度。
依指定依据办理
-/
def check_7e4dea7042cf_12 : Rule := ⟨.basis, "逐步推进在城市道路统一建设用于铺设地下管线的地下管道、综合管廊等设施，并", "按照有关规定", "实行有偿使用制度"⟩
theorem rule_7e4dea7042cf_12 (e : Evidence) :
    review check_7e4dea7042cf_12 e = .complete ↔ fulfilled check_7e4dea7042cf_12 e :=
  complete_iff check_7e4dea7042cf_12 e
example : tests check_7e4dea7042cf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十条（节选）　网格化服务管理主管单位应当会同有关部门对党建、政法综治、民政、生态环境、城市管理、信访、市场监管、卫生健康、应急管理等各类网格进行统一整合。
会同办理
-/
def check_82f0cc302c97_10 : Rule := ⟨.joint, "网格化服务管理主管单位", "会同有关部门", "对党建、政法综治、民政、生态环境、城市管理、信访、市场监管、卫生健康、应急管理等各类网格进行统一整合"⟩
theorem rule_82f0cc302c97_10 (e : Evidence) :
    review check_82f0cc302c97_10 e = .complete ↔ fulfilled check_82f0cc302c97_10 e :=
  complete_iff check_82f0cc302c97_10 e
example : tests check_82f0cc302c97_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第六十一条（节选）　依法没收的建筑物、构筑物，城乡规划主管部门或者城市管理部门应当及时移交同级财政部门登记处理；
及时办理
-/
def check_17f0adbb0342_61 : Rule := ⟨.time, "依法没收的建筑物、构筑物，城乡规划主管部门或者城市管理部门", "及时", "移交同级财政部门登记处理"⟩
theorem rule_17f0adbb0342_61 (e : Evidence) :
    review check_17f0adbb0342_61 e = .complete ↔ fulfilled check_17f0adbb0342_61 e :=
  complete_iff check_17f0adbb0342_61 e
example : tests check_17f0adbb0342_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第二十条（节选）　市、县（市）人民政府城市供水行政主管部门应当会同有关部门根据城市建设发展需要和城市供水发展规划，
会同办理
-/
def check_26073ceee461_20 : Rule := ⟨.joint, "市、县（市）人民政府城市供水行政主管部门", "会同有关部门", "根据城市建设发展需要和城市供水发展规划"⟩
theorem rule_26073ceee461_20 (e : Evidence) :
    review check_26073ceee461_20 e = .complete ↔ fulfilled check_26073ceee461_20 e :=
  complete_iff check_26073ceee461_20 e
example : tests check_26073ceee461_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第二十五条（节选）　从事供水设施清洗消毒人员，应当定期进行卫生知识培训和健康检查。
周期办理
-/
def check_26073ceee461_25 : Rule := ⟨.period, "从事供水设施清洗消毒人员，", "定期", "进行卫生知识培训和健康检查"⟩
theorem rule_26073ceee461_25 (e : Evidence) :
    review check_26073ceee461_25 e = .complete ↔ fulfilled check_26073ceee461_25 e :=
  complete_iff check_26073ceee461_25 e
example : tests check_26073ceee461_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四十条（节选）　既有建筑改造应当按照国家规定进行抗震性能鉴定，
依指定依据办理
-/
def check_efbf6f3cbffc_40 : Rule := ⟨.basis, "既有建筑改造", "按照国家规定", "进行抗震性能鉴定"⟩
theorem rule_efbf6f3cbffc_40 (e : Evidence) :
    review check_efbf6f3cbffc_40 e = .complete ↔ fulfilled check_efbf6f3cbffc_40 e :=
  complete_iff check_efbf6f3cbffc_40 e
example : tests check_efbf6f3cbffc_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五十四条（节选）　城市管理行政主管部门应当及时将发现的问题派送所属辖区或者有关行政管理部门和单位处理，
及时办理
-/
def check_c30e87c6a164_54 : Rule := ⟨.time, "城市管理行政主管部门", "及时", "将发现的问题派送所属辖区或者有关行政管理部门和单位处理"⟩
theorem rule_c30e87c6a164_54 (e : Evidence) :
    review check_c30e87c6a164_54 e = .complete ↔ fulfilled check_c30e87c6a164_54 e :=
  complete_iff check_c30e87c6a164_54 e
example : tests check_c30e87c6a164_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五十六条（节选）　市城市管理行政主管部门应当会同市财政部门制定执法装备的配备标准，
会同办理
-/
def check_c30e87c6a164_56 : Rule := ⟨.joint, "市城市管理行政主管部门", "会同市财政部门", "制定执法装备的配备标准"⟩
theorem rule_c30e87c6a164_56 (e : Evidence) :
    review check_c30e87c6a164_56 e = .complete ↔ fulfilled check_c30e87c6a164_56 e :=
  complete_iff check_c30e87c6a164_56 e
example : tests check_c30e87c6a164_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十条（节选）　市、县（市）城乡规划部门应当会同绿化行政主管部门按照城市绿地系统规划划定城市绿地控制线，
会同办理
-/
def check_b01603cd0151_10 : Rule := ⟨.joint, "市、县（市）城乡规划部门", "会同绿化行政主管部门", "按照城市绿地系统规划划定城市绿地控制线"⟩
theorem rule_b01603cd0151_10 (e : Evidence) :
    review check_b01603cd0151_10 e = .complete ↔ fulfilled check_b01603cd0151_10 e :=
  complete_iff check_b01603cd0151_10 e
example : tests check_b01603cd0151_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十一条（节选）　城市绿化工程应当按照有关规定进行招标。
依指定依据办理
-/
def check_b01603cd0151_21 : Rule := ⟨.basis, "城市绿化工程", "按照有关规定", "进行招标"⟩
theorem rule_b01603cd0151_21 (e : Evidence) :
    review check_b01603cd0151_21 e = .complete ↔ fulfilled check_b01603cd0151_21 e :=
  complete_iff check_b01603cd0151_21 e
example : tests check_b01603cd0151_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二十条（节选）　城市供水企业和计划用水户应当定期养护和维修管理范围内的供水设施。
周期办理
-/
def check_218386b4a27e_20 : Rule := ⟨.period, "城市供水企业和计划用水户", "定期", "养护和维修管理范围内的供水设施"⟩
theorem rule_218386b4a27e_20 (e : Evidence) :
    review check_218386b4a27e_20 e = .complete ↔ fulfilled check_218386b4a27e_20 e :=
  complete_iff check_218386b4a27e_20 e
example : tests check_218386b4a27e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十八条（节选）　城市轨道交通工程，应当按照国家有关规定进行验收、不载客试运行、初期运营、正式运营。
依指定依据办理
-/
def check_e1d4b77b5a38_18 : Rule := ⟨.basis, "城市轨道交通工程，", "按照国家有关规定", "进行验收、不载客试运行、初期运营、正式运营"⟩
theorem rule_e1d4b77b5a38_18 (e : Evidence) :
    review check_e1d4b77b5a38_18 e = .complete ↔ fulfilled check_e1d4b77b5a38_18 e :=
  complete_iff check_e1d4b77b5a38_18 e
example : tests check_e1d4b77b5a38_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第三十四条（节选）　强行进站、乘车或者影响安全检查现场秩序的，城市轨道交通建设运营单位应当立即采取措施，
立即办理
-/
def check_e1d4b77b5a38_34 : Rule := ⟨.time, "强行进站、乘车或者影响安全检查现场秩序的，城市轨道交通建设运营单位", "立即", "采取措施"⟩
theorem rule_e1d4b77b5a38_34 (e : Evidence) :
    review check_e1d4b77b5a38_34 e = .complete ↔ fulfilled check_e1d4b77b5a38_34 e :=
  complete_iff check_e1d4b77b5a38_34 e
example : tests check_e1d4b77b5a38_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十三条（节选）　城市轨道交通建设和运营发生突发事件，城市轨道交通建设运营单位应当及时启动应急预案，
及时办理
-/
def check_e1d4b77b5a38_53 : Rule := ⟨.time, "城市轨道交通建设和运营发生突发事件，城市轨道交通建设运营单位", "及时", "启动应急预案"⟩
theorem rule_e1d4b77b5a38_53 (e : Evidence) :
    review check_e1d4b77b5a38_53 e = .complete ↔ fulfilled check_e1d4b77b5a38_53 e :=
  complete_iff check_e1d4b77b5a38_53 e
example : tests check_e1d4b77b5a38_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第二十四条（节选）　因供热企业或者供热设施管理单位原因导致室内温度达不到标准的，供热设施管理单位或者供热企业应当及时采取措施，
及时办理
-/
def check_ee7cbd50941c_24 : Rule := ⟨.time, "因供热企业或者供热设施管理单位原因导致室内温度达不到标准的，供热设施管理单位或者供热企业", "及时", "采取措施"⟩
theorem rule_ee7cbd50941c_24 (e : Evidence) :
    review check_ee7cbd50941c_24 e = .complete ↔ fulfilled check_ee7cbd50941c_24 e :=
  complete_iff check_ee7cbd50941c_24 e
example : tests check_ee7cbd50941c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第二十五条（节选）　市、县（区）农业行政主管部门应当会同同级环境保护行政主管部门对基本农田环境污染进行监测和评价，
会同办理
-/
def check_3f953737490f_25 : Rule := ⟨.joint, "市、县（区）农业行政主管部门", "会同同级环境保护行政主管部门", "对基本农田环境污染进行监测和评价"⟩
theorem rule_3f953737490f_25 (e : Evidence) :
    review check_3f953737490f_25 e = .complete ↔ fulfilled check_3f953737490f_25 e :=
  complete_iff check_3f953737490f_25 e
example : tests check_3f953737490f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第二十八条（节选）　因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染事故的，当事人必须立即采取措施处理，
立即办理
-/
def check_3f953737490f_28 : Rule := ⟨.time, "因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染事故的，当事人", "立即", "采取措施处理"⟩
theorem rule_3f953737490f_28 (e : Evidence) :
    review check_3f953737490f_28 e = .complete ↔ fulfilled check_3f953737490f_28 e :=
  complete_iff check_3f953737490f_28 e
example : tests check_3f953737490f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十三条（节选）　工程竣工应当及时拆除临时设施，
及时办理
-/
def check_de04d8fbddfd_23 : Rule := ⟨.time, "工程竣工", "及时", "拆除临时设施"⟩
theorem rule_de04d8fbddfd_23 (e : Evidence) :
    review check_de04d8fbddfd_23 e = .complete ↔ fulfilled check_de04d8fbddfd_23 e :=
  complete_iff check_de04d8fbddfd_23 e
example : tests check_de04d8fbddfd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十四条（节选）　在城市道路范围内和公共场所举办社会、文化、商业活动，应当按照有关规定办理相关审批手续。
依指定依据办理
-/
def check_de04d8fbddfd_24 : Rule := ⟨.basis, "在城市道路范围内和公共场所举办社会、文化、商业活动，", "按照有关规定", "办理相关审批手续"⟩
theorem rule_de04d8fbddfd_24 (e : Evidence) :
    review check_de04d8fbddfd_24 e = .complete ↔ fulfilled check_de04d8fbddfd_24 e :=
  complete_iff check_de04d8fbddfd_24 e
example : tests check_de04d8fbddfd_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十七条（节选）　产生城市生活垃圾的单位和个人，应当按照市人民政府确定的生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费。
依指定依据办理
-/
def check_de04d8fbddfd_37 : Rule := ⟨.basis, "产生城市生活垃圾的单位和个人，", "按照市人民政府确定的生活垃圾处理费收费标准和有关规定", "缴纳城市生活垃圾处理费"⟩
theorem rule_de04d8fbddfd_37 (e : Evidence) :
    review check_de04d8fbddfd_37 e = .complete ↔ fulfilled check_de04d8fbddfd_37 e :=
  complete_iff check_de04d8fbddfd_37 e
example : tests check_de04d8fbddfd_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十七条（节选）　占用单位和个人应当按时恢复市政设施原状。
按时办理
-/
def check_bf2c6b460b4e_27 : Rule := ⟨.time, "占用单位和个人", "按时", "恢复市政设施原状"⟩
theorem rule_bf2c6b460b4e_27 (e : Evidence) :
    review check_bf2c6b460b4e_27 e = .complete ↔ fulfilled check_bf2c6b460b4e_27 e :=
  complete_iff check_bf2c6b460b4e_27 e
example : tests check_bf2c6b460b4e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第九条（节选）　市、县（市）区科学技术主管部门应当会同有关部门制定措施，
会同办理
-/
def check_efe234ed0d7d_9 : Rule := ⟨.joint, "市、县（市）区科学技术主管部门", "会同有关部门", "制定措施"⟩
theorem rule_efe234ed0d7d_9 (e : Evidence) :
    review check_efe234ed0d7d_9 e = .complete ↔ fulfilled check_efe234ed0d7d_9 e :=
  complete_iff check_efe234ed0d7d_9 e
example : tests check_efe234ed0d7d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第二十条（节选）　市、县（市）区科学技术主管部门应当会同有关部门建立激励机制，
会同办理
-/
def check_efe234ed0d7d_20 : Rule := ⟨.joint, "市、县（市）区科学技术主管部门", "会同有关部门", "建立激励机制"⟩
theorem rule_efe234ed0d7d_20 (e : Evidence) :
    review check_efe234ed0d7d_20 e = .complete ↔ fulfilled check_efe234ed0d7d_20 e :=
  complete_iff check_efe234ed0d7d_20 e
example : tests check_efe234ed0d7d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十二条（节选）　学校应当及时做好学生变动情况记录，
及时办理
-/
def check_0ae5cfdd4786_12 : Rule := ⟨.time, "学校", "及时", "做好学生变动情况记录"⟩
theorem rule_0ae5cfdd4786_12 (e : Evidence) :
    review check_0ae5cfdd4786_12 e = .complete ↔ fulfilled check_0ae5cfdd4786_12 e :=
  complete_iff check_0ae5cfdd4786_12 e
example : tests check_0ae5cfdd4786_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第七条（节选）　市、县（市）规划部门应当会同文物、城乡建设、国土资源等部门组织编制文物保护专项规划，
会同办理
-/
def check_c88ce677dfa7_7 : Rule := ⟨.joint, "市、县（市）规划部门", "会同文物、城乡建设、国土资源等部门", "组织编制文物保护专项规划"⟩
theorem rule_c88ce677dfa7_7 (e : Evidence) :
    review check_c88ce677dfa7_7 e = .complete ↔ fulfilled check_c88ce677dfa7_7 e :=
  complete_iff check_c88ce677dfa7_7 e
example : tests check_c88ce677dfa7_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十六条（节选）　从事文物收购、销售、拍卖等经营活动的经营者，应当按照国家有关规定履行审批手续，
依指定依据办理
-/
def check_c88ce677dfa7_26 : Rule := ⟨.basis, "从事文物收购、销售、拍卖等经营活动的经营者，", "按照国家有关规定", "履行审批手续"⟩
theorem rule_c88ce677dfa7_26 (e : Evidence) :
    review check_c88ce677dfa7_26 e = .complete ↔ fulfilled check_c88ce677dfa7_26 e :=
  complete_iff check_c88ce677dfa7_26 e
example : tests check_c88ce677dfa7_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十五条（节选）　确需变更的，应当及时向市工业和信息化主管部门提供有关安全性说明材料，
及时办理
-/
def check_58d4255729b2_15 : Rule := ⟨.time, "确需变更的，", "及时", "向市工业和信息化主管部门提供有关安全性说明材料"⟩
theorem rule_58d4255729b2_15 (e : Evidence) :
    review check_58d4255729b2_15 e = .complete ↔ fulfilled check_58d4255729b2_15 e :=
  complete_iff check_58d4255729b2_15 e
example : tests check_58d4255729b2_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十八条（节选）　发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况的，道路测试、示范应用主体应当立即采取补救措施，
立即办理
-/
def check_58d4255729b2_18 : Rule := ⟨.time, "发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况的，道路测试、示范应用主体", "立即", "采取补救措施"⟩
theorem rule_58d4255729b2_18 (e : Evidence) :
    review check_58d4255729b2_18 e = .complete ↔ fulfilled check_58d4255729b2_18 e :=
  complete_iff check_58d4255729b2_18 e
example : tests check_58d4255729b2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十九条（节选）　道路测试、示范应用主体应当定期对自动驾驶系统和其他涉及车辆安全的设施设备进行维护，
周期办理
-/
def check_58d4255729b2_19 : Rule := ⟨.period, "道路测试、示范应用主体", "定期", "对自动驾驶系统和其他涉及车辆安全的设施设备进行维护"⟩
theorem rule_58d4255729b2_19 (e : Evidence) :
    review check_58d4255729b2_19 e = .complete ↔ fulfilled check_58d4255729b2_19 e :=
  complete_iff check_58d4255729b2_19 e
example : tests check_58d4255729b2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十条（节选）　在本市使用的非道路移动机械，应当按照国家有关规定进行编码登记。
依指定依据办理
-/
def check_9fa3009e1518_10 : Rule := ⟨.basis, "在本市使用的非道路移动机械，", "按照国家有关规定", "进行编码登记"⟩
theorem rule_9fa3009e1518_10 (e : Evidence) :
    review check_9fa3009e1518_10 e = .complete ↔ fulfilled check_9fa3009e1518_10 e :=
  complete_iff check_9fa3009e1518_10 e
example : tests check_9fa3009e1518_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十七条（节选）　市、县（市）区生态环境主管部门在职责范围内，应当定期向社会公开环境质量状况、发生环境污染事故的企业名单、环境污染严重的企业名单等环境信息。
周期办理
-/
def check_9dc5c5065217_27 : Rule := ⟨.period, "市、县（市）区生态环境主管部门在职责范围内，", "定期", "向社会公开环境质量状况、发生环境污染事故的企业名单、环境污染严重的企业名单等环境信息"⟩
theorem rule_9dc5c5065217_27 (e : Evidence) :
    review check_9dc5c5065217_27 e = .complete ↔ fulfilled check_9dc5c5065217_27 e :=
  complete_iff check_9dc5c5065217_27 e
example : tests check_9dc5c5065217_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十二条（节选）　市、县（市）区水行政部门应当会同有关部门编制水生态保护与修复的专项规划，
会同办理
-/
def check_9dc5c5065217_42 : Rule := ⟨.joint, "市、县（市）区水行政部门", "会同有关部门", "编制水生态保护与修复的专项规划"⟩
theorem rule_9dc5c5065217_42 (e : Evidence) :
    review check_9dc5c5065217_42 e = .complete ↔ fulfilled check_9dc5c5065217_42 e :=
  complete_iff check_9dc5c5065217_42 e
example : tests check_9dc5c5065217_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十六条（节选）　市、县（市）区水行政主管部门应当会同有关部门对重要河道制定保护名录，
会同办理
-/
def check_537a7c9d3a5a_16 : Rule := ⟨.joint, "市、县（市）区水行政主管部门", "会同有关部门", "对重要河道制定保护名录"⟩
theorem rule_537a7c9d3a5a_16 (e : Evidence) :
    review check_537a7c9d3a5a_16 e = .complete ↔ fulfilled check_537a7c9d3a5a_16 e :=
  complete_iff check_537a7c9d3a5a_16 e
example : tests check_537a7c9d3a5a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十五条（节选）　市、县（市）区人民政府及其有关部门应当按照国家有关规定制定并落实对消防救援人员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策。
依指定依据办理
-/
def check_d236f17a97c9_45 : Rule := ⟨.basis, "市、县（市）区人民政府及其有关部门", "按照国家有关规定", "制定并落实对消防救援人员在教育、医疗、住房、就业安置、抚恤以及子女教育、配偶就业安置等方面的优待保障政策"⟩
theorem rule_d236f17a97c9_45 (e : Evidence) :
    review check_d236f17a97c9_45 e = .complete ↔ fulfilled check_d236f17a97c9_45 e :=
  complete_iff check_d236f17a97c9_45 e
example : tests check_d236f17a97c9_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十八条（节选）　人员密集场所发生火灾，现场工作人员应当立即组织、引导疏散。
立即办理
-/
def check_d236f17a97c9_48 : Rule := ⟨.time, "人员密集场所发生火灾，现场工作人员", "立即", "组织、引导疏散"⟩
theorem rule_d236f17a97c9_48 (e : Evidence) :
    review check_d236f17a97c9_48 e = .complete ↔ fulfilled check_d236f17a97c9_48 e :=
  complete_iff check_d236f17a97c9_48 e
example : tests check_d236f17a97c9_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第四条（节选）　乡镇人民政府、街道办事处、社区、村（居）民委员会应当每年动员和组织本辖区的适龄公民参加献血。
逐年办理
-/
def check_4563cd8632d4_4 : Rule := ⟨.period, "乡镇人民政府、街道办事处、社区、村（居）民委员会", "每年", "动员和组织本辖区的适龄公民参加献血"⟩
theorem rule_4563cd8632d4_4 (e : Evidence) :
    review check_4563cd8632d4_4 e = .complete ↔ fulfilled check_4563cd8632d4_4 e :=
  complete_iff check_4563cd8632d4_4 e
example : tests check_4563cd8632d4_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十三条（节选）　公共场所的广告设施和公共交通工具的广告刊播介质，应当定期免费刊播献血公益广告。
周期办理
-/
def check_4563cd8632d4_23 : Rule := ⟨.period, "公共场所的广告设施和公共交通工具的广告刊播介质，", "定期", "免费刊播献血公益广告"⟩
theorem rule_4563cd8632d4_23 (e : Evidence) :
    review check_4563cd8632d4_23 e = .complete ↔ fulfilled check_4563cd8632d4_23 e :=
  complete_iff check_4563cd8632d4_23 e
example : tests check_4563cd8632d4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十二条（节选）　市、县（市）区知识产权主管部门、有关部门应当按照国家规定加强知识产权领域信用体系建设，
依指定依据办理
-/
def check_f5d3abf38a96_12 : Rule := ⟨.basis, "市、县（市）区知识产权主管部门、有关部门", "按照国家规定", "加强知识产权领域信用体系建设"⟩
theorem rule_f5d3abf38a96_12 (e : Evidence) :
    review check_f5d3abf38a96_12 e = .complete ↔ fulfilled check_f5d3abf38a96_12 e :=
  complete_iff check_f5d3abf38a96_12 e
example : tests check_f5d3abf38a96_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十七条（节选）　市、县（市）区科学技术协会应当会同有关部门组织开展经常性的防震减灾、防范气象灾害、公共卫生、现场急救、道路交通安全、消防安全、电梯使用安全、用电用气用水安全、食品药品安全、人员密集场所疏散逃生等各类应急科普活动。
会同办理
-/
def check_b98b59b26b32_17 : Rule := ⟨.joint, "市、县（市）区科学技术协会", "会同有关部门", "组织开展经常性的防震减灾、防范气象灾害、公共卫生、现场急救、道路交通安全、消防安全、电梯使用安全、用电用气用水安全、食品药品安全、人员密集场所疏散逃生等各类应急科普活动"⟩
theorem rule_b98b59b26b32_17 (e : Evidence) :
    review check_b98b59b26b32_17 e = .complete ↔ fulfilled check_b98b59b26b32_17 e :=
  complete_iff check_b98b59b26b32_17 e
example : tests check_b98b59b26b32_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十六条（节选）　新建住宅工程应当按照分户验收管理规定实行验收。
依指定依据办理
-/
def check_70211215ceab_16 : Rule := ⟨.basis, "新建住宅工程", "按照分户验收管理规定", "实行验收"⟩
theorem rule_70211215ceab_16 (e : Evidence) :
    review check_70211215ceab_16 e = .complete ↔ fulfilled check_70211215ceab_16 e :=
  complete_iff check_70211215ceab_16 e
example : tests check_70211215ceab_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十四条（节选）　市、县（市）区人民政府城乡建设行政主管部门应当会同有关部门建立民用建筑能耗统计、能源审计、能效公示等制度，
会同办理
-/
def check_70211215ceab_24 : Rule := ⟨.joint, "市、县（市）区人民政府城乡建设行政主管部门", "会同有关部门", "建立民用建筑能耗统计、能源审计、能效公示等制度"⟩
theorem rule_70211215ceab_24 (e : Evidence) :
    review check_70211215ceab_24 e = .complete ↔ fulfilled check_70211215ceab_24 e :=
  complete_iff check_70211215ceab_24 e
example : tests check_70211215ceab_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十一条（节选）　遇有应急预案所规定的情形发生时，各有关部门应当立即启动应急预案，
立即办理
-/
def check_c8b59d605363_41 : Rule := ⟨.time, "遇有应急预案所规定的情形发生时，各有关部门", "立即", "启动应急预案"⟩
theorem rule_c8b59d605363_41 (e : Evidence) :
    review check_c8b59d605363_41 e = .complete ↔ fulfilled check_c8b59d605363_41 e :=
  complete_iff check_c8b59d605363_41 e
example : tests check_c8b59d605363_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十四条（节选）　地震工作主管部门应当会同有关部门确定地震监测设施项目和地震观测环境保护范围，
会同办理
-/
def check_4c977261ece8_14 : Rule := ⟨.joint, "地震工作主管部门", "会同有关部门", "确定地震监测设施项目和地震观测环境保护范围"⟩
theorem rule_4c977261ece8_14 (e : Evidence) :
    review check_4c977261ece8_14 e = .complete ↔ fulfilled check_4c977261ece8_14 e :=
  complete_iff check_4c977261ece8_14 e
example : tests check_4c977261ece8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十六条（节选）　单位或者个人观测到可能与地震有关的异常现象，应当及时向所在地人民政府地震工作主管部门报告，
及时办理
-/
def check_4c977261ece8_16 : Rule := ⟨.time, "单位或者个人观测到可能与地震有关的异常现象，", "及时", "向所在地人民政府地震工作主管部门报告"⟩
theorem rule_4c977261ece8_16 (e : Evidence) :
    review check_4c977261ece8_16 e = .complete ↔ fulfilled check_4c977261ece8_16 e :=
  complete_iff check_4c977261ece8_16 e
example : tests check_4c977261ece8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十条（节选）　学校、幼儿园等单位应当每年至少组织二次地震应急疏散、逃生自救、互救演练。
逐年办理
-/
def check_4c977261ece8_30 : Rule := ⟨.period, "学校、幼儿园等单位", "每年", "至少组织二次地震应急疏散、逃生自救、互救演练"⟩
theorem rule_4c977261ece8_30 (e : Evidence) :
    review check_4c977261ece8_30 e = .complete ↔ fulfilled check_4c977261ece8_30 e :=
  complete_iff check_4c977261ece8_30 e
example : tests check_4c977261ece8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第五条（节选）　市、县（区）人民政府应当按照《中华人民共和国预算法》和有关法律、法规的规定履行职责，
依指定依据办理
-/
def check_b0a200cd1d0b_5 : Rule := ⟨.basis, "市、县（区）人民政府", "按照《中华人民共和国预算法》和有关法律、法规的规定", "履行职责"⟩
theorem rule_b0a200cd1d0b_5 (e : Evidence) :
    review check_b0a200cd1d0b_5 e = .complete ↔ fulfilled check_b0a200cd1d0b_5 e :=
  complete_iff check_b0a200cd1d0b_5 e
example : tests check_b0a200cd1d0b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十七条（节选）　市、县（区）人民政府应当及时将下一级人民政府上报备案的预算汇总，
及时办理
-/
def check_b0a200cd1d0b_17 : Rule := ⟨.time, "市、县（区）人民政府", "及时", "将下一级人民政府上报备案的预算汇总"⟩
theorem rule_b0a200cd1d0b_17 (e : Evidence) :
    review check_b0a200cd1d0b_17 e = .complete ↔ fulfilled check_b0a200cd1d0b_17 e :=
  complete_iff check_b0a200cd1d0b_17 e
example : tests check_b0a200cd1d0b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十条（节选）　市、县（区）人民政府有关部门及相关单位应当及时向本级人大常委会财经(预算)工委提交有关经济、财政、国库、金融、审计、税务等综合性报告和统计报表及有关资料。
及时办理
-/
def check_b0a200cd1d0b_20 : Rule := ⟨.time, "市、县（区）人民政府有关部门及相关单位", "及时", "向本级人大常委会财经(预算)工委提交有关经济、财政、国库、金融、审计、税务等综合性报告和统计报表及有关资料"⟩
theorem rule_b0a200cd1d0b_20 (e : Evidence) :
    review check_b0a200cd1d0b_20 e = .complete ↔ fulfilled check_b0a200cd1d0b_20 e :=
  complete_iff check_b0a200cd1d0b_20 e
example : tests check_b0a200cd1d0b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
