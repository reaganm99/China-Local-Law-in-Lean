import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_3fd52927ae36_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_3fd52927ae36_41 (e : Evidence) :
    favorable (review check_3fd52927ae36_41 e) ↔ supported check_3fd52927ae36_41 e :=
  review_iff check_3fd52927ae36_41 e
example : tests check_3fd52927ae36_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台的时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3fd52927ae36_55 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台的时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3fd52927ae36_55 (e : Evidence) :
    favorable (review check_3fd52927ae36_55 e) ↔ supported check_3fd52927ae36_55 e :=
  review_iff check_3fd52927ae36_55 e
example : tests check_3fd52927ae36_55 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第七条（节选）　本市在编制有关专项规划时，涉及与珠海市、中山市市际交界地区固体废物环境治理基础设施建设的，应当加强与珠海市、中山市的沟通和协商。
条件履责分支核对
-/
def check_f2f44e37ceb2_7 : Rule := ⟨"本市在编制有关专项规划时，涉及与珠海市、中山市市际交界地区固体废物环境治理基础设施建设的", .caseFact, "", .duty, "加强与珠海市、中山市的沟通和协商"⟩
theorem rule_f2f44e37ceb2_7 (e : Evidence) :
    favorable (review check_f2f44e37ceb2_7 e) ↔ supported check_f2f44e37ceb2_7 e :=
  review_iff check_f2f44e37ceb2_7 e
example : tests check_f2f44e37ceb2_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第二十条（节选）　因行政区划变更、城乡建设、自然变化等原因导致地名更名，公民、法人或者其他组织的户籍管理、产权登记、注册登记、税务登记、车辆登记等公共管理和公共服务事项需要相应变更地址登记信息的，相关行政管理部门和公用事业服务单位应当在各自职责范围内按规定免费办理。
条件履责分支核对
-/
def check_27c11633c76a_20 : Rule := ⟨"因行政区划变更、城乡建设、自然变化等原因导致地名更名，公民、法人或者其他组织的户籍管理、产权登记、注册登记、税务登记、车辆登记等公共管理和公共服务事项需要相应变更地址登记信息的", .caseFact, "相关行政管理部门和公用事业服务单位", .duty, "在各自职责范围内按规定免费办理"⟩
theorem rule_27c11633c76a_20 (e : Evidence) :
    favorable (review check_27c11633c76a_20 e) ↔ supported check_27c11633c76a_20 e :=
  review_iff check_27c11633c76a_20 e
example : tests check_27c11633c76a_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
