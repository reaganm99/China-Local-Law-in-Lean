import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十三条（节选）　代表在视察时，可以向被视察单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_fc288d91b5cd_23 : Rule := ⟨"代表在视察时", .atEvent, "", .permission, "向被视察单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_fc288d91b5cd_23 (e : Evidence) :
    favorable (review check_fc288d91b5cd_23 e) ↔ supported check_fc288d91b5cd_23 e :=
  review_iff check_fc288d91b5cd_23 e
example : tests check_fc288d91b5cd_23 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十一条（节选）　对闭会期间提出的符合议案基本要求的代表议案，属于法规案的，可以依照《拉萨市制定地方性法规条例》的规定先向市人大常务委员会提出；
条件授权分支核对
-/
def check_fc288d91b5cd_31 : Rule := ⟨"对闭会期间提出的符合议案基本要求的代表议案，属于法规案的", .caseFact, "", .permission, "依照《拉萨市制定地方性法规条例》的规定先向市人大常务委员会提出"⟩
theorem rule_fc288d91b5cd_31 (e : Evidence) :
    favorable (review check_fc288d91b5cd_31 e) ↔ supported check_fc288d91b5cd_31 e :=
  review_iff check_fc288d91b5cd_31 e
example : tests check_fc288d91b5cd_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十九条（节选）　分组会议审议时，有关部门应当指派熟悉情况的人员到会听取意见，回答询问。
当时履责分支核对
-/
def check_53f650789672_29 : Rule := ⟨"分组会议审议时", .atEvent, "有关部门", .duty, "指派熟悉情况的人员到会听取意见，回答询问"⟩
theorem rule_53f650789672_29 (e : Evidence) :
    favorable (review check_53f650789672_29 e) ↔ supported check_53f650789672_29 e :=
  review_iff check_53f650789672_29 e
example : tests check_53f650789672_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五条（节选）　市人民代表大会举行会议时，应当使用国家通用语言文字，同时使用藏语言文字。
当时履责分支核对
-/
def check_ebd26707a46a_5 : Rule := ⟨"市人民代表大会举行会议时", .atEvent, "", .duty, "使用国家通用语言文字，同时使用藏语言文字"⟩
theorem rule_ebd26707a46a_5 (e : Evidence) :
    favorable (review check_ebd26707a46a_5 e) ↔ supported check_ebd26707a46a_5 e :=
  review_iff check_ebd26707a46a_5 e
example : tests check_ebd26707a46a_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，在报请市人民代表大会常务委员会主任会议决定列入市人民代表大会常务委员会会议议程前，市人民代表大会有关专门委员会应当会同市人民代表大会常务委员会工作机构，对法规草案的主要规范内容及起草工作是否符合本条例规定进行审议。
事前履责分支核对
-/
def check_44fe35306cd6_20 : Rule := ⟨"提请市人民代表大会常务委员会审议的地方性法规案，在报请市人民代表大会常务委员会主任会议决定列入市人民代表大会常务委员会会议议程前", .before, "市人民代表大会有关专门委员会", .duty, "会同市人民代表大会常务委员会工作机构，对法规草案的主要规范内容及起草工作是否符合本条例规定进行审议"⟩
theorem rule_44fe35306cd6_20 (e : Evidence) :
    favorable (review check_44fe35306cd6_20 e) ↔ supported check_44fe35306cd6_20 e :=
  review_iff check_44fe35306cd6_20 e
example : tests check_44fe35306cd6_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十六条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次市人民代表大会常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_44fe35306cd6_36 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次市人民代表大会常务委员会会议审议后交付表决"⟩
theorem rule_44fe35306cd6_36 (e : Evidence) :
    favorable (review check_44fe35306cd6_36 e) ↔ supported check_44fe35306cd6_36 e :=
  review_iff check_44fe35306cd6_36 e
example : tests check_44fe35306cd6_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十六条（节选）　在古村落内进行翻建、改建、修缮房屋，装饰、装修建（构）筑物，设置标识、临街广告等活动的，应当与古村落传统风貌相协调，保持古村落传统风貌。
条件履责分支核对
-/
def check_726544264685_16 : Rule := ⟨"在古村落内进行翻建、改建、修缮房屋，装饰、装修建（构）筑物，设置标识、临街广告等活动的", .caseFact, "", .duty, "与古村落传统风貌相协调，保持古村落传统风貌"⟩
theorem rule_726544264685_16 (e : Evidence) :
    favorable (review check_726544264685_16 e) ↔ supported check_726544264685_16 e :=
  review_iff check_726544264685_16 e
example : tests check_726544264685_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十条（节选）　在水利工程管理范围内，水利工程管理单位需要改变工程设施、建筑物的用途及设施位置、工程结构的，必须报经水行政主管部门及规划部门批准。
条件履责分支核对
-/
def check_f6f1d07f3e52_20 : Rule := ⟨"在水利工程管理范围内，水利工程管理单位需要改变工程设施、建筑物的用途及设施位置、工程结构的", .caseFact, "", .duty, "报经水行政主管部门及规划部门批准"⟩
theorem rule_f6f1d07f3e52_20 (e : Evidence) :
    favorable (review check_f6f1d07f3e52_20 e) ↔ supported check_f6f1d07f3e52_20 e :=
  review_iff check_f6f1d07f3e52_20 e
example : tests check_f6f1d07f3e52_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第十七条（节选）　网格员对网格化服务管理中发现的问题或者群众反映的事项，能够当场解决的，应当及时解决；
条件履责分支核对
-/
def check_03d3aea62d63_17 : Rule := ⟨"网格员对网格化服务管理中发现的问题或者群众反映的事项，能够当场解决的", .caseFact, "", .duty, "及时解决"⟩
theorem rule_03d3aea62d63_17 (e : Evidence) :
    favorable (review check_03d3aea62d63_17 e) ↔ supported check_03d3aea62d63_17 e :=
  review_iff check_03d3aea62d63_17 e
example : tests check_03d3aea62d63_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
