import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十六条（节选）　市城乡规划行政主管部门制定、实施和修改市中心城区规划，涉及三苏文化内容的，应当事先征求市文物行政主管部门意见。
条件履责分支核对
-/
def check_75ab04cb9e41_26 : Rule := ⟨"市城乡规划行政主管部门制定、实施和修改市中心城区规划，涉及三苏文化内容的", .caseFact, "", .duty, "事先征求市文物行政主管部门意见"⟩
theorem rule_75ab04cb9e41_26 (e : Evidence) :
    favorable (review check_75ab04cb9e41_26 e) ↔ supported check_75ab04cb9e41_26 e :=
  review_iff check_75ab04cb9e41_26 e
example : tests check_75ab04cb9e41_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_6fd0924362eb_35 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_6fd0924362eb_35 (e : Evidence) :
    favorable (review check_6fd0924362eb_35 e) ↔ supported check_6fd0924362eb_35 e :=
  review_iff check_6fd0924362eb_35 e
example : tests check_6fd0924362eb_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_6fd0924362eb_45 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6fd0924362eb_45 (e : Evidence) :
    favorable (review check_6fd0924362eb_45 e) ↔ supported check_6fd0924362eb_45 e :=
  review_iff check_6fd0924362eb_45 e
example : tests check_6fd0924362eb_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十六条（节选）　市、县人民政府城乡规划主管部门、镇人民政府组织编制城市、镇总体规划和控制性详细规划时，应当同步开展城市设计，纳入城市、镇规划管理。
当时履责分支核对
-/
def check_adfa622165bf_16 : Rule := ⟨"市、县人民政府城乡规划主管部门、镇人民政府组织编制城市、镇总体规划和控制性详细规划时", .atEvent, "", .duty, "同步开展城市设计，纳入城市、镇规划管理"⟩
theorem rule_adfa622165bf_16 (e : Evidence) :
    favorable (review check_adfa622165bf_16 e) ↔ supported check_adfa622165bf_16 e :=
  review_iff check_adfa622165bf_16 e
example : tests check_adfa622165bf_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十条（节选）　建成地下综合管廊的道路，已在管廊中预留管线位置的，不得再进行综合管廊以外的管线建设。
条件禁令分支核对
-/
def check_adfa622165bf_30 : Rule := ⟨"建成地下综合管廊的道路，已在管廊中预留管线位置的", .caseFact, "", .ban, "再进行综合管廊以外的管线建设"⟩
theorem rule_adfa622165bf_30 (e : Evidence) :
    favorable (review check_adfa622165bf_30 e) ↔ supported check_adfa622165bf_30 e :=
  review_iff check_adfa622165bf_30 e
example : tests check_adfa622165bf_30 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十三条（节选）　因公共利益或者城市建设需要，对临街建（构）筑物外立面进行统一整改的，应当保障建（构）筑物相关权利人的合法权益。
条件履责分支核对
-/
def check_97d3876da6a5_23 : Rule := ⟨"因公共利益或者城市建设需要，对临街建（构）筑物外立面进行统一整改的", .caseFact, "", .duty, "保障建（构）筑物相关权利人的合法权益"⟩
theorem rule_97d3876da6a5_23 (e : Evidence) :
    favorable (review check_97d3876da6a5_23 e) ↔ supported check_97d3876da6a5_23 e :=
  review_iff check_97d3876da6a5_23 e
example : tests check_97d3876da6a5_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十条（节选）　因城市建设需要迁移或者拆除环境卫生设施的，建设单位应当提出改建方案，报所在地城乡规划主管部门和市容环境卫生行政主管部门批准，并按照规定标准重新建设。
条件履责分支核对
-/
def check_97d3876da6a5_50 : Rule := ⟨"因城市建设需要迁移或者拆除环境卫生设施的", .caseFact, "建设单位", .duty, "提出改建方案，报所在地城乡规划主管部门和市容环境卫生行政主管部门批准，并按照规定标准重新建设"⟩
theorem rule_97d3876da6a5_50 (e : Evidence) :
    favorable (review check_97d3876da6a5_50 e) ↔ supported check_97d3876da6a5_50 e :=
  review_iff check_97d3876da6a5_50 e
example : tests check_97d3876da6a5_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十六条（节选）　市容环境卫生行政主管部门在执法过程中，需要其他部门提供行政相对人身份信息、档案资料、专业意见或者进行其他协助、配合的，其他部门应当予以协助、配合。
条件履责分支核对
-/
def check_97d3876da6a5_56 : Rule := ⟨"市容环境卫生行政主管部门在执法过程中，需要其他部门提供行政相对人身份信息、档案资料、专业意见或者进行其他协助、配合的", .caseFact, "其他部门", .duty, "予以协助、配合"⟩
theorem rule_97d3876da6a5_56 (e : Evidence) :
    favorable (review check_97d3876da6a5_56 e) ↔ supported check_97d3876da6a5_56 e :=
  review_iff check_97d3876da6a5_56 e
example : tests check_97d3876da6a5_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十四条（节选）　因划定或者调整集中式饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损害的，应当依法予以补偿。
条件履责分支核对
-/
def check_004236776583_14 : Rule := ⟨"因划定或者调整集中式饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损害的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_004236776583_14 (e : Evidence) :
    favorable (review check_004236776583_14 e) ↔ supported check_004236776583_14 e :=
  review_iff check_004236776583_14 e
example : tests check_004236776583_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
