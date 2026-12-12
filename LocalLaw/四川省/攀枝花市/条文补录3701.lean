import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十三条（节选）　居民住宅区安装电梯、水泵、变压器、通风、消防、排水、排污等共用设施设备的，建设单位应当合理设置，采取减振降噪措施，符合民用建筑隔声设计相关标准要求。
条件履责分支核对
-/
def check_c131f019448e_23 : Rule := ⟨"居民住宅区安装电梯、水泵、变压器、通风、消防、排水、排污等共用设施设备的", .caseFact, "建设单位", .duty, "合理设置，采取减振降噪措施，符合民用建筑隔声设计相关标准要求"⟩
theorem rule_c131f019448e_23 (e : Evidence) :
    favorable (review check_c131f019448e_23 e) ↔ supported check_c131f019448e_23 e :=
  review_iff check_c131f019448e_23 e
example : tests check_c131f019448e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关专门委员会或者常务委员会工作机构报送地方性法规草案文本及相关资料。
事前履责分支核对
-/
def check_9f0735402250_30 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前", .before, "起草单位", .duty, "向有关专门委员会或者常务委员会工作机构报送地方性法规草案文本及相关资料"⟩
theorem rule_9f0735402250_30 (e : Evidence) :
    favorable (review check_9f0735402250_30 e) ↔ supported check_9f0735402250_30 e :=
  review_iff check_9f0735402250_30 e
example : tests check_9f0735402250_30 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_9f0735402250_33 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_9f0735402250_33 (e : Evidence) :
    favorable (review check_9f0735402250_33 e) ↔ supported check_9f0735402250_33 e :=
  review_iff check_9f0735402250_33 e
example : tests check_9f0735402250_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_9f0735402250_42 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_9f0735402250_42 (e : Evidence) :
    favorable (review check_9f0735402250_42 e) ↔ supported check_9f0735402250_42 e :=
  review_iff check_9f0735402250_42 e
example : tests check_9f0735402250_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十条（节选）　不具备计划烧除条件的，应当开设防火隔离带或者采取人工割除等方法清除可燃物，消除火灾隐患。
条件履责分支核对
-/
def check_c23d817f35af_20 : Rule := ⟨"不具备计划烧除条件的", .caseFact, "", .duty, "开设防火隔离带或者采取人工割除等方法清除可燃物，消除火灾隐患"⟩
theorem rule_c23d817f35af_20 (e : Evidence) :
    favorable (review check_c23d817f35af_20 e) ↔ supported check_c23d817f35af_20 e :=
  review_iff check_c23d817f35af_20 e
example : tests check_c23d817f35af_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
