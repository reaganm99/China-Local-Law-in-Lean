import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十九条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会或者常务委员会工作机构报送法规草案文本以及相关资料。
事前履责分支核对
-/
def check_6a796ffe9ec2_39 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前", .before, "起草单位", .duty, "向有关的专门委员会或者常务委员会工作机构报送法规草案文本以及相关资料"⟩
theorem rule_6a796ffe9ec2_39 (e : Evidence) :
    favorable (review check_6a796ffe9ec2_39 e) ↔ supported check_6a796ffe9ec2_39 e :=
  review_iff check_6a796ffe9ec2_39 e
example : tests check_6a796ffe9ec2_39 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_6a796ffe9ec2_43 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_6a796ffe9ec2_43 (e : Evidence) :
    favorable (review check_6a796ffe9ec2_43 e) ↔ supported check_6a796ffe9ec2_43 e :=
  review_iff check_6a796ffe9ec2_43 e
example : tests check_6a796ffe9ec2_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_6a796ffe9ec2_52 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6a796ffe9ec2_52 (e : Evidence) :
    favorable (review check_6a796ffe9ec2_52 e) ↔ supported check_6a796ffe9ec2_52 e :=
  review_iff check_6a796ffe9ec2_52 e
example : tests check_6a796ffe9ec2_52 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第六条（节选）　市、县（区）人民政府在制定基地建设与保护相关规划时，应当与国土空间规划有效衔接，执行最严格的耕地保护制度。
当时履责分支核对
-/
def check_93b4615cd526_6 : Rule := ⟨"市、县（区）人民政府在制定基地建设与保护相关规划时", .atEvent, "", .duty, "与国土空间规划有效衔接，执行最严格的耕地保护制度"⟩
theorem rule_93b4615cd526_6 (e : Evidence) :
    favorable (review check_93b4615cd526_6 e) ↔ supported check_93b4615cd526_6 e :=
  review_iff check_93b4615cd526_6 e
example : tests check_93b4615cd526_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第八条（节选）　负责自然灾害危险区、隐患点监测的人员发现可能发生危及人身安全的自然灾害前兆时，应当立即预警，及时告知村（居）民委员会，并向乡（镇）人民政府、街道办事处以及县（区）人民政府主管部门报告。
当时履责分支核对
-/
def check_fadea460627b_8 : Rule := ⟨"负责自然灾害危险区、隐患点监测的人员发现可能发生危及人身安全的自然灾害前兆时", .atEvent, "", .duty, "立即预警，及时告知村（居）民委员会，并向乡（镇）人民政府、街道办事处以及县（区）人民政府主管部门报告"⟩
theorem rule_fadea460627b_8 (e : Evidence) :
    favorable (review check_fadea460627b_8 e) ↔ supported check_fadea460627b_8 e :=
  review_iff check_fadea460627b_8 e
example : tests check_fadea460627b_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
