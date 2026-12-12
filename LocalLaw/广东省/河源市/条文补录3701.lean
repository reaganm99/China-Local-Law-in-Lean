import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十九条（节选）　有关的专门委员会审议或者常务委员会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_e7f25b64f67b_39 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_e7f25b64f67b_39 (e : Evidence) :
    favorable (review check_e7f25b64f67b_39 e) ↔ supported check_e7f25b64f67b_39 e :=
  review_iff check_e7f25b64f67b_39 e
example : tests check_e7f25b64f67b_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_e7f25b64f67b_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_e7f25b64f67b_42 (e : Evidence) :
    favorable (review check_e7f25b64f67b_42 e) ↔ supported check_e7f25b64f67b_42 e :=
  review_iff check_e7f25b64f67b_42 e
example : tests check_e7f25b64f67b_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e7f25b64f67b_56 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e7f25b64f67b_56 (e : Evidence) :
    favorable (review check_e7f25b64f67b_56 e) ↔ supported check_e7f25b64f67b_56 e :=
  review_iff check_e7f25b64f67b_56 e
example : tests check_e7f25b64f67b_56 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十条（节选）　在可能发生直接威胁人身安全的洪水、内涝和山体滑坡、泥石流等灾害，或者采取分洪、泄洪、蓄洪措施等紧急情况，需要组织人员转移避险的，有关区域的人民政府应当发布决定、命令，告知转移人员具体的转移地点和转移方式，并妥善安排被转移人员的基本生活；
条件履责分支核对
-/
def check_6d983bd94006_20 : Rule := ⟨"在可能发生直接威胁人身安全的洪水、内涝和山体滑坡、泥石流等灾害，或者采取分洪、泄洪、蓄洪措施等紧急情况，需要组织人员转移避险的", .caseFact, "有关区域的人民政府", .duty, "发布决定、命令，告知转移人员具体的转移地点和转移方式，并妥善安排被转移人员的基本生活"⟩
theorem rule_6d983bd94006_20 (e : Evidence) :
    favorable (review check_6d983bd94006_20 e) ↔ supported check_6d983bd94006_20 e :=
  review_iff check_6d983bd94006_20 e
example : tests check_6d983bd94006_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十四条（节选）　电力线路因建设需要使用他人土地，不涉及征收土地或者房屋的，电力建设单位应当与有关土地权属人协商后签订协议，按照国家和省有关规定给予一次性经济补偿。
条件履责分支核对
-/
def check_b7c49c099cb0_14 : Rule := ⟨"电力线路因建设需要使用他人土地，不涉及征收土地或者房屋的", .caseFact, "电力建设单位", .duty, "与有关土地权属人协商后签订协议，按照国家和省有关规定给予一次性经济补偿"⟩
theorem rule_b7c49c099cb0_14 (e : Evidence) :
    favorable (review check_b7c49c099cb0_14 e) ↔ supported check_b7c49c099cb0_14 e :=
  review_iff check_b7c49c099cb0_14 e
example : tests check_b7c49c099cb0_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
