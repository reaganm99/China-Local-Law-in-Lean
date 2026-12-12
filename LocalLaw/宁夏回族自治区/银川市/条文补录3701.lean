import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十条（节选）　实施旧城区改造造成中小学校、幼儿园生均用地面积达不到本条例规定标准的，市、县（市）人民政府应当按照本条例规定的标准统筹规划增加用地面积。
条件履责分支核对
-/
def check_913ff38b5243_20 : Rule := ⟨"实施旧城区改造造成中小学校、幼儿园生均用地面积达不到本条例规定标准的", .caseFact, "市、县（市）人民政府", .duty, "按照本条例规定的标准统筹规划增加用地面积"⟩
theorem rule_913ff38b5243_20 (e : Evidence) :
    favorable (review check_913ff38b5243_20 e) ↔ supported check_913ff38b5243_20 e :=
  review_iff check_913ff38b5243_20 e
example : tests check_913ff38b5243_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十三条（节选）　非公有制经济组织认为进口产品对其所从事的相关产业造成实质损害或者产生实质损害威胁，需要提出反倾销、反补贴调查或者申请采取保障措施的，各级人民政府及有关行政管理部门应当采取必要措施给予支持。
条件履责分支核对
-/
def check_00995239f6f3_23 : Rule := ⟨"非公有制经济组织认为进口产品对其所从事的相关产业造成实质损害或者产生实质损害威胁，需要提出反倾销、反补贴调查或者申请采取保障措施的", .caseFact, "各级人民政府及有关行政管理部门", .duty, "采取必要措施给予支持"⟩
theorem rule_00995239f6f3_23 (e : Evidence) :
    favorable (review check_00995239f6f3_23 e) ↔ supported check_00995239f6f3_23 e :=
  review_iff check_00995239f6f3_23 e
example : tests check_00995239f6f3_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十二条（节选）　老旧城区、社区全民健身设施未达到国家有关体育设施建设标准的，市、县（市）区人民政府应当在保障安全的前提下，利用旧厂房、仓库、老旧商业设施和空闲地等闲置资源，逐步补建全民健身设施。
条件履责分支核对
-/
def check_4e84499d2e10_22 : Rule := ⟨"老旧城区、社区全民健身设施未达到国家有关体育设施建设标准的", .caseFact, "市、县（市）区人民政府", .duty, "在保障安全的前提下，利用旧厂房、仓库、老旧商业设施和空闲地等闲置资源，逐步补建全民健身设施"⟩
theorem rule_4e84499d2e10_22 (e : Evidence) :
    favorable (review check_4e84499d2e10_22 e) ↔ supported check_4e84499d2e10_22 e :=
  review_iff check_4e84499d2e10_22 e
example : tests check_4e84499d2e10_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第四十条（节选）　在已竣工交付使用的居民住宅楼、商铺、办公楼等建筑物内进行室内装修的，应当至少提前三日由物业服务人在小区公告栏张贴公示或者通过其他方式提前告知可能会受到噪声污染影响的居民，并采取有效措施，防止、减轻噪声污染。
条件履责分支核对
-/
def check_7ce56fcc2d7c_40 : Rule := ⟨"在已竣工交付使用的居民住宅楼、商铺、办公楼等建筑物内进行室内装修的", .caseFact, "", .duty, "至少提前三日由物业服务人在小区公告栏张贴公示或者通过其他方式提前告知可能会受到噪声污染影响的居民，并采取有效措施，防止、减轻噪声污染"⟩
theorem rule_7ce56fcc2d7c_40 (e : Evidence) :
    favorable (review check_7ce56fcc2d7c_40 e) ↔ supported check_7ce56fcc2d7c_40 e :=
  review_iff check_7ce56fcc2d7c_40 e
example : tests check_7ce56fcc2d7c_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十条（节选）　对涉及文物保护、重要地块的建设工程以及地标性等重要建筑，自然资源主管部门在核发建设工程规划许可证之前，应当对建设项目的规划方案采取论证会、听证会等方式征求各方面意见。
事前履责分支核对
-/
def check_1b8f1ea5abd0_30 : Rule := ⟨"对涉及文物保护、重要地块的建设工程以及地标性等重要建筑，自然资源主管部门在核发建设工程规划许可证之前", .before, "", .duty, "对建设项目的规划方案采取论证会、听证会等方式征求各方面意见"⟩
theorem rule_1b8f1ea5abd0_30 (e : Evidence) :
    favorable (review check_1b8f1ea5abd0_30 e) ↔ supported check_1b8f1ea5abd0_30 e :=
  review_iff check_1b8f1ea5abd0_30 e
example : tests check_1b8f1ea5abd0_30 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第七条（节选）　工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，必须有城市绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_9a474c6cf8a8_7 : Rule := ⟨"工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市绿化行政主管部门参加审查"⟩
theorem rule_9a474c6cf8a8_7 (e : Evidence) :
    favorable (review check_9a474c6cf8a8_7 e) ↔ supported check_9a474c6cf8a8_7 e :=
  review_iff check_9a474c6cf8a8_7 e
example : tests check_9a474c6cf8a8_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十四条（节选）　因抢险救灾或者处理突发事件等紧急情况，需要立即砍伐、移植城市树木的，可以先行实施，在险情排除后四十八小时内向市、县（市、区）城市绿化行政主管部门报告。
条件授权分支核对
-/
def check_9a474c6cf8a8_14 : Rule := ⟨"因抢险救灾或者处理突发事件等紧急情况，需要立即砍伐、移植城市树木的", .caseFact, "", .permission, "先行实施，在险情排除后四十八小时内向市、县（市、区）城市绿化行政主管部门报告"⟩
theorem rule_9a474c6cf8a8_14 (e : Evidence) :
    favorable (review check_9a474c6cf8a8_14 e) ↔ supported check_9a474c6cf8a8_14 e :=
  review_iff check_9a474c6cf8a8_14 e
example : tests check_9a474c6cf8a8_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十五条（节选）　建设工程施工可能影响绿地使用功能和树木正常生长的，在设计和施工时，建设单位、施工单位应当在市、县（市、区）城市绿化行政主管部门的指导下采取避让、保护措施。
当时履责分支核对
-/
def check_9a474c6cf8a8_15 : Rule := ⟨"建设工程施工可能影响绿地使用功能和树木正常生长的，在设计和施工时", .atEvent, "建设单位、施工单位", .duty, "在市、县（市、区）城市绿化行政主管部门的指导下采取避让、保护措施"⟩
theorem rule_9a474c6cf8a8_15 (e : Evidence) :
    favorable (review check_9a474c6cf8a8_15 e) ↔ supported check_9a474c6cf8a8_15 e :=
  review_iff check_9a474c6cf8a8_15 e
example : tests check_9a474c6cf8a8_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第五十条（节选）　其他建设工程毗邻市政设施，在施工时损坏市政设施的，施工单位应当承担赔偿责任。
条件履责分支核对
-/
def check_bf4c1a855f11_50 : Rule := ⟨"其他建设工程毗邻市政设施，在施工时损坏市政设施的", .caseFact, "施工单位", .duty, "承担赔偿责任"⟩
theorem rule_bf4c1a855f11_50 (e : Evidence) :
    favorable (review check_bf4c1a855f11_50 e) ↔ supported check_bf4c1a855f11_50 e :=
  review_iff check_bf4c1a855f11_50 e
example : tests check_bf4c1a855f11_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十五条（节选）　既有建筑在改建、扩建或者进行围护结构装饰装修、用能系统更新时，应当同步实施建筑节能改造，达到建筑节能标准。
当时履责分支核对
-/
def check_7a9044e63150_25 : Rule := ⟨"既有建筑在改建、扩建或者进行围护结构装饰装修、用能系统更新时", .atEvent, "", .duty, "同步实施建筑节能改造，达到建筑节能标准"⟩
theorem rule_7a9044e63150_25 (e : Evidence) :
    favorable (review check_7a9044e63150_25 e) ↔ supported check_7a9044e63150_25 e :=
  review_iff check_7a9044e63150_25 e
example : tests check_7a9044e63150_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十九条（节选）　志愿者因提供志愿服务受伤、致残或者死亡，造成家庭生活困难的，市、县（市、区）人民政府及其有关部门应当依法给予救助。
条件履责分支核对
-/
def check_ce6b0e3ee5d8_19 : Rule := ⟨"志愿者因提供志愿服务受伤、致残或者死亡，造成家庭生活困难的", .caseFact, "市、县（市、区）人民政府及其有关部门", .duty, "依法给予救助"⟩
theorem rule_ce6b0e3ee5d8_19 (e : Evidence) :
    favorable (review check_ce6b0e3ee5d8_19 e) ↔ supported check_ce6b0e3ee5d8_19 e :=
  review_iff check_ce6b0e3ee5d8_19 e
example : tests check_ce6b0e3ee5d8_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十六条（节选）　工商行政管理部门在办理工商营业执照时，对经营场所属租赁房屋的，应当要求当事人提供房屋租赁登记备案证明。
条件履责分支核对
-/
def check_a5bef903a226_16 : Rule := ⟨"工商行政管理部门在办理工商营业执照时，对经营场所属租赁房屋的", .caseFact, "", .duty, "要求当事人提供房屋租赁登记备案证明"⟩
theorem rule_a5bef903a226_16 (e : Evidence) :
    favorable (review check_a5bef903a226_16 e) ↔ supported check_a5bef903a226_16 e :=
  review_iff check_a5bef903a226_16 e
example : tests check_a5bef903a226_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十六条（节选）　经维修或者采用污染控制技术后，大气污染物排放仍不符合国家在用机动车排放标准的，应当强制报废。
条件履责分支核对
-/
def check_ea280a278b33_16 : Rule := ⟨"经维修或者采用污染控制技术后，大气污染物排放仍不符合国家在用机动车排放标准的", .caseFact, "", .duty, "强制报废"⟩
theorem rule_ea280a278b33_16 (e : Evidence) :
    favorable (review check_ea280a278b33_16 e) ↔ supported check_ea280a278b33_16 e :=
  review_iff check_ea280a278b33_16 e
example : tests check_ea280a278b33_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五十九条（节选）　业主、物业使用人装饰装修房屋的，应当遵守国家和本市的规定以及临时管理规约、管理规约，事先告知物业服务企业。
条件履责分支核对
-/
def check_c722dd296872_59 : Rule := ⟨"业主、物业使用人装饰装修房屋的", .caseFact, "", .duty, "遵守国家和本市的规定以及临时管理规约、管理规约，事先告知物业服务企业"⟩
theorem rule_c722dd296872_59 (e : Evidence) :
    favorable (review check_c722dd296872_59 e) ↔ supported check_c722dd296872_59 e :=
  review_iff check_c722dd296872_59 e
example : tests check_c722dd296872_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十五条（节选）　占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的，应当确保消防通道和道路畅通，征得相关业主、业主大会的同意，并缴纳场地使用费。
条件履责分支核对
-/
def check_c722dd296872_65 : Rule := ⟨"占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的", .caseFact, "", .duty, "确保消防通道和道路畅通，征得相关业主、业主大会的同意，并缴纳场地使用费"⟩
theorem rule_c722dd296872_65 (e : Evidence) :
    favorable (review check_c722dd296872_65 e) ↔ supported check_c722dd296872_65 e :=
  review_iff check_c722dd296872_65 e
example : tests check_c722dd296872_65 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二十二条（节选）　市场监督管理部门对发生电梯事故、存在严重事故隐患未及时消除或者存在其他安全管理问题的，应当约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件履责分支核对
-/
def check_5d1210f9f77a_22 : Rule := ⟨"市场监督管理部门对发生电梯事故、存在严重事故隐患未及时消除或者存在其他安全管理问题的", .caseFact, "", .duty, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_5d1210f9f77a_22 (e : Evidence) :
    favorable (review check_5d1210f9f77a_22 e) ↔ supported check_5d1210f9f77a_22 e :=
  review_iff check_5d1210f9f77a_22 e
example : tests check_5d1210f9f77a_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第十三条（节选）　新开办食品加工企业、餐饮企业、单位食堂等餐厨垃圾产生单位的，应当与符合本条例要求的经营性餐厨垃圾收集、运输服务企业签订餐厨垃圾收运协议。
条件履责分支核对
-/
def check_9ae426393193_13 : Rule := ⟨"新开办食品加工企业、餐饮企业、单位食堂等餐厨垃圾产生单位的", .caseFact, "", .duty, "与符合本条例要求的经营性餐厨垃圾收集、运输服务企业签订餐厨垃圾收运协议"⟩
theorem rule_9ae426393193_13 (e : Evidence) :
    favorable (review check_9ae426393193_13 e) ↔ supported check_9ae426393193_13 e :=
  review_iff check_9ae426393193_13 e
example : tests check_9ae426393193_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
