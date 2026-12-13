import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十四条（节选）　12345热线管理机构应当依托全国一体化政务大数据体系建立12345热线大数据信息共享机制，加强热线信息数据和个人信息安全保障，推进热线平台与各部门业务系统的互联互通和信息共享。
适用语境与履行义务
-/
def check_59eb8441898c_34 : Rule :=
  ⟨"12345热线管理机构", "12345热线管理机构", "", "依托全国一体化政务大数据体系建立12345热线大数据信息共享机制，加强热线信息数据和个人信息安全保障，推进热线平台与各部门业务系统的互联互通和信息共享", .duty⟩
theorem rule_59eb8441898c_34 (e : Evidence) :
    review check_59eb8441898c_34 e = outcome check_59eb8441898c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_59eb8441898c_34.context = .yes ∧ e.party check_59eb8441898c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59eb8441898c_34.action = .yes ∧ qualification check_59eb8441898c_34 e = .yes :=
  review_iff check_59eb8441898c_34 e
example : tests check_59eb8441898c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第四条（节选）　镇人民政府、街道办事处应当组织协调村民委员会、居民委员会参与养犬管理，做好本辖区内的流浪犬控制和处置等工作。
适用语境与履行义务
-/
def check_8bed1bcc9ebe_4 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "", "组织协调村民委员会、居民委员会参与养犬管理，做好本辖区内的流浪犬控制和处置等工作", .duty⟩
theorem rule_8bed1bcc9ebe_4 (e : Evidence) :
    review check_8bed1bcc9ebe_4 e = outcome check_8bed1bcc9ebe_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bed1bcc9ebe_4.context = .yes ∧ e.party check_8bed1bcc9ebe_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bed1bcc9ebe_4.action = .yes ∧ qualification check_8bed1bcc9ebe_4 e = .yes :=
  review_iff check_8bed1bcc9ebe_4 e
example : tests check_8bed1bcc9ebe_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第六条（节选）　本市各级人民政府、街道办事处、有关部门、新闻媒体应当通过多种形式开展依法养犬、文明养犬和狂犬病防治的宣传教育。
适用语境与履行义务
-/
def check_8bed1bcc9ebe_6 : Rule :=
  ⟨"本市各级人民政府、街道办事处、有关部门、新闻媒体", "本市各级人民政府、街道办事处、有关部门、新闻媒体", "", "通过多种形式开展依法养犬、文明养犬和狂犬病防治的宣传教育", .duty⟩
theorem rule_8bed1bcc9ebe_6 (e : Evidence) :
    review check_8bed1bcc9ebe_6 e = outcome check_8bed1bcc9ebe_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bed1bcc9ebe_6.context = .yes ∧ e.party check_8bed1bcc9ebe_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bed1bcc9ebe_6.action = .yes ∧ qualification check_8bed1bcc9ebe_6 e = .yes :=
  review_iff check_8bed1bcc9ebe_6 e
example : tests check_8bed1bcc9ebe_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十一条（节选）　全社会应当弘扬敬老、爱老、助老的中华传统美德，树立尊重、关心、帮助老年人的社会风尚，建设老年友好型社会。
适用语境与履行义务
-/
def check_7b9186209e1a_11 : Rule :=
  ⟨"全社会", "全社会", "", "弘扬敬老、爱老、助老的中华传统美德，树立尊重、关心、帮助老年人的社会风尚，建设老年友好型社会", .duty⟩
theorem rule_7b9186209e1a_11 (e : Evidence) :
    review check_7b9186209e1a_11 e = outcome check_7b9186209e1a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b9186209e1a_11.context = .yes ∧ e.party check_7b9186209e1a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b9186209e1a_11.action = .yes ∧ qualification check_7b9186209e1a_11 e = .yes :=
  review_iff check_7b9186209e1a_11 e
example : tests check_7b9186209e1a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第六条（节选）　户外广告设置规划和相关技术标准应当在政府门户网站和相关部门网站长期公布，方便设置人、利害关系人、社会公众查询和监督。
适用语境与履行义务
-/
def check_551502af1f56_6 : Rule :=
  ⟨"户外广告设置规划和相关技术标准", "户外广告设置规划和相关技术标准", "", "在政府门户网站和相关部门网站长期公布，方便设置人、利害关系人、社会公众查询和监督", .duty⟩
theorem rule_551502af1f56_6 (e : Evidence) :
    review check_551502af1f56_6 e = outcome check_551502af1f56_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_551502af1f56_6.context = .yes ∧ e.party check_551502af1f56_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_551502af1f56_6.action = .yes ∧ qualification check_551502af1f56_6 e = .yes :=
  review_iff check_551502af1f56_6 e
example : tests check_551502af1f56_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第九条（节选）　停车场专项规划应当区分不同区域的功能要求，明确停车场布局、规模和标准等内容，统筹地上地下空间，并将停车场与公交车站等城市交通枢纽衔接。
适用语境与履行义务
-/
def check_70263bde4585_9 : Rule :=
  ⟨"停车场专项规划", "停车场专项规划", "", "区分不同区域的功能要求，明确停车场布局、规模和标准等内容，统筹地上地下空间，并将停车场与公交车站等城市交通枢纽衔接", .duty⟩
theorem rule_70263bde4585_9 (e : Evidence) :
    review check_70263bde4585_9 e = outcome check_70263bde4585_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_70263bde4585_9.context = .yes ∧ e.party check_70263bde4585_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70263bde4585_9.action = .yes ∧ qualification check_70263bde4585_9 e = .yes :=
  review_iff check_70263bde4585_9 e
example : tests check_70263bde4585_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第十二条（节选）　销售者应当向购买者提供安全燃放的说明。
适用语境与履行义务
-/
def check_47d8b8d954ee_12 : Rule :=
  ⟨"销售者", "销售者", "", "向购买者提供安全燃放的说明", .duty⟩
theorem rule_47d8b8d954ee_12 (e : Evidence) :
    review check_47d8b8d954ee_12 e = outcome check_47d8b8d954ee_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_47d8b8d954ee_12.context = .yes ∧ e.party check_47d8b8d954ee_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47d8b8d954ee_12.action = .yes ∧ qualification check_47d8b8d954ee_12 e = .yes :=
  review_iff check_47d8b8d954ee_12 e
example : tests check_47d8b8d954ee_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十二条（节选）　各相关部门应当在各自职责范围内，对旅游市场开展日常检查抽查、专项检查、投诉举报处理等监督管理工作，依法受理查处旅游投诉纠纷和旅游违法行为。
适用语境与履行义务
-/
def check_4bfbf97d6eb8_32 : Rule :=
  ⟨"各相关部门", "各相关部门", "", "在各自职责范围内，对旅游市场开展日常检查抽查、专项检查、投诉举报处理等监督管理工作，依法受理查处旅游投诉纠纷和旅游违法行为", .duty⟩
theorem rule_4bfbf97d6eb8_32 (e : Evidence) :
    review check_4bfbf97d6eb8_32 e = outcome check_4bfbf97d6eb8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bfbf97d6eb8_32.context = .yes ∧ e.party check_4bfbf97d6eb8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bfbf97d6eb8_32.action = .yes ∧ qualification check_4bfbf97d6eb8_32 e = .yes :=
  review_iff check_4bfbf97d6eb8_32 e
example : tests check_4bfbf97d6eb8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第九条（节选）　任何单位和个人都有依法保护红色文化遗存的义务，有权对破坏、损毁红色文化遗存的行为进行劝阻、举报。
适用语境与行使权利
-/
def check_279066df337a_9 : Rule :=
  ⟨"任何单位和个人都有依法保护红色文化遗存的义务", "任何单位和个人都有依法保护红色文化遗存的义务", "", "对破坏、损毁红色文化遗存的行为进行劝阻、举报", .right⟩
theorem rule_279066df337a_9 (e : Evidence) :
    review check_279066df337a_9 e = outcome check_279066df337a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_279066df337a_9.context = .yes ∧ e.party check_279066df337a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_279066df337a_9.action = .yes ∧ qualification check_279066df337a_9 e = .yes :=
  review_iff check_279066df337a_9 e
example : tests check_279066df337a_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
