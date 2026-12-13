import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十条（节选）　（八）旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地、现工作所在地或者出国前居住地的登记。
同一事项的主体范围与选择办理
-/
def check_2661f2031802_30 : Rule :=
  ⟨"（八）旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的", "依原条核实的行为主体或事项", "", "参加原籍地、现工作所在地或者出国前居住地的登记", .choice⟩
theorem rule_2661f2031802_30 (e : Evidence) :
    review check_2661f2031802_30 e = outcome check_2661f2031802_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_30.context = .yes ∧ e.party check_2661f2031802_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_30.action = .yes ∧ qualification check_2661f2031802_30 e = .yes :=
  review_iff check_2661f2031802_30 e
example : tests check_2661f2031802_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十四条（节选）　（三）受害人需要就医的，应当协助联系医疗机构组织救治、委托伤情鉴定；
同一事项的主体范围与履行义务
-/
def check_52977c5b15ff_14 : Rule :=
  ⟨"（三）受害人需要就医的", "依原条核实的行为主体或事项", "", "协助联系医疗机构组织救治、委托伤情鉴定", .duty⟩
theorem rule_52977c5b15ff_14 (e : Evidence) :
    review check_52977c5b15ff_14 e = outcome check_52977c5b15ff_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_14.context = .yes ∧ e.party check_52977c5b15ff_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_14.action = .yes ∧ qualification check_52977c5b15ff_14 e = .yes :=
  review_iff check_52977c5b15ff_14 e
example : tests check_52977c5b15ff_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十五条（节选）　居住三日以上的流动人口，应当自到达居住地之日起三日内，由户主或者本人向居住地公安派出所（警务室）或者受理机构申报居住登记，离开前申报注销。
同一事项的主体范围与履行义务
-/
def check_d4995dd07292_15 : Rule :=
  ⟨"居住三日以上的流动人口", "依原条核实的行为主体或事项", "", "自到达居住地之日起三日内，由户主或者本人向居住地公安派出所（警务室）或者受理机构申报居住登记，离开前申报注销", .duty⟩
theorem rule_d4995dd07292_15 (e : Evidence) :
    review check_d4995dd07292_15 e = outcome check_d4995dd07292_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_15.context = .yes ∧ e.party check_d4995dd07292_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_15.action = .yes ∧ qualification check_d4995dd07292_15 e = .yes :=
  review_iff check_d4995dd07292_15 e
example : tests check_d4995dd07292_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十四条（节选）　公共消防设施和消防装备应当根据城乡发展需要及时增建、改建、配置或者进行技术改造。
同一事项的主体范围与履行义务
-/
def check_a2e0db76f97d_24 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公共消防设施和消防装备", "", "根据城乡发展需要及时增建、改建、配置或者进行技术改造", .duty⟩
theorem rule_a2e0db76f97d_24 (e : Evidence) :
    review check_a2e0db76f97d_24 e = outcome check_a2e0db76f97d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_24.context = .yes ∧ e.party check_a2e0db76f97d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_24.action = .yes ∧ qualification check_a2e0db76f97d_24 e = .yes :=
  review_iff check_a2e0db76f97d_24 e
example : tests check_a2e0db76f97d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十一条（节选）　任何单位和个人不得因辅警依法履职的行为，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为。
同一事项的主体范围与禁止行为
-/
def check_9287342dd5f6_31 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "任何单位和个人", "", "因辅警依法履职的行为，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为", .ban⟩
theorem rule_9287342dd5f6_31 (e : Evidence) :
    review check_9287342dd5f6_31 e = outcome check_9287342dd5f6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_31.context = .yes ∧ e.party check_9287342dd5f6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_31.action = .yes ∧ qualification check_9287342dd5f6_31 e = .yes :=
  review_iff check_9287342dd5f6_31 e
example : tests check_9287342dd5f6_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十五条（节选）　县级以上人民政府公安机关应当按照自治区有关规定，对辅警进行岗前培训、层级晋升培训、专项培训、年度培训，开展思想政治、法律知识、业务技能、安全防护、心理素质、纪律作风、保密管理等教育训练。
同一事项的主体范围与履行义务
-/
def check_9287342dd5f6_35 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "县级以上人民政府公安机关", "", "按照自治区有关规定，对辅警进行岗前培训、层级晋升培训、专项培训、年度培训，开展思想政治、法律知识、业务技能、安全防护、心理素质、纪律作风、保密管理等教育训练", .duty⟩
theorem rule_9287342dd5f6_35 (e : Evidence) :
    review check_9287342dd5f6_35 e = outcome check_9287342dd5f6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_35.context = .yes ∧ e.party check_9287342dd5f6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_35.action = .yes ∧ qualification check_9287342dd5f6_35 e = .yes :=
  review_iff check_9287342dd5f6_35 e
example : tests check_9287342dd5f6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
