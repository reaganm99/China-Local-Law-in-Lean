import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十七条（节选）　人大常委会对有关重大事项作出的决议、决定，本级人民政府、监察委员会、人民法院、人民检察院应当遵守和执行，并在规定的期限内向人大常委会报告执行情况。
适用语境与履行义务
-/
def check_08c489470381_17 : Rule :=
  ⟨"人大常委会对有关重大事项作出的决议、决定", "本级人民政府、监察委员会、人民法院、人民检察院", "", "遵守和执行，并在规定的期限内向人大常委会报告执行情况", .duty⟩
theorem rule_08c489470381_17 (e : Evidence) :
    review check_08c489470381_17 e = outcome check_08c489470381_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_08c489470381_17.context = .yes ∧ e.party check_08c489470381_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08c489470381_17.action = .yes ∧ qualification check_08c489470381_17 e = .yes :=
  review_iff check_08c489470381_17 e
example : tests check_08c489470381_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第九条（节选）　工会应当支持企业、事业单位、社会组织依法行使经营管理权。
适用语境与履行义务
-/
def check_e6a3cf3b0c02_9 : Rule :=
  ⟨"工会", "工会", "", "支持企业、事业单位、社会组织依法行使经营管理权", .duty⟩
theorem rule_e6a3cf3b0c02_9 (e : Evidence) :
    review check_e6a3cf3b0c02_9 e = outcome check_e6a3cf3b0c02_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6a3cf3b0c02_9.context = .yes ∧ e.party check_e6a3cf3b0c02_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6a3cf3b0c02_9.action = .yes ∧ qualification check_e6a3cf3b0c02_9 e = .yes :=
  review_iff check_e6a3cf3b0c02_9 e
example : tests check_e6a3cf3b0c02_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十二条（节选）　制定“三包”商品目录，应当听取消费者权益保护委员会和消费者代表的意见。
适用语境与履行义务
-/
def check_daa5c4dc28a9_42 : Rule :=
  ⟨"制定“三包”商品目录", "制定“三包”商品目录", "", "听取消费者权益保护委员会和消费者代表的意见", .duty⟩
theorem rule_daa5c4dc28a9_42 (e : Evidence) :
    review check_daa5c4dc28a9_42 e = outcome check_daa5c4dc28a9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_42.context = .yes ∧ e.party check_daa5c4dc28a9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_42.action = .yes ∧ qualification check_daa5c4dc28a9_42 e = .yes :=
  review_iff check_daa5c4dc28a9_42 e
example : tests check_daa5c4dc28a9_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十八条（节选）　投标人不得以他人名义投标或者违反规定允许他人以自己名义投标。
适用语境与禁止行为
-/
def check_e6718b0a6d5c_38 : Rule :=
  ⟨"投标人", "投标人", "", "以他人名义投标或者违反规定允许他人以自己名义投标", .ban⟩
theorem rule_e6718b0a6d5c_38 (e : Evidence) :
    review check_e6718b0a6d5c_38 e = outcome check_e6718b0a6d5c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_38.context = .yes ∧ e.party check_e6718b0a6d5c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_38.action = .yes ∧ qualification check_e6718b0a6d5c_38 e = .yes :=
  review_iff check_e6718b0a6d5c_38 e
example : tests check_e6718b0a6d5c_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第五条（节选）　建设和管理保护区，应当妥善处理与当地经济建设和居民生产、生活的关系。
适用语境与履行义务
-/
def check_8c2a5e439b99_5 : Rule :=
  ⟨"建设和管理保护区", "建设和管理保护区", "", "妥善处理与当地经济建设和居民生产、生活的关系", .duty⟩
theorem rule_8c2a5e439b99_5 (e : Evidence) :
    review check_8c2a5e439b99_5 e = outcome check_8c2a5e439b99_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2a5e439b99_5.context = .yes ∧ e.party check_8c2a5e439b99_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2a5e439b99_5.action = .yes ∧ qualification check_8c2a5e439b99_5 e = .yes :=
  review_iff check_8c2a5e439b99_5 e
example : tests check_8c2a5e439b99_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十三条（节选）　经省林业行政主管部门批准，在保护区出入口设置的检查哨卡，应当依法对出入保护区的车辆、人员进行检查。
适用语境与履行义务
-/
def check_8c2a5e439b99_23 : Rule :=
  ⟨"经省林业行政主管部门批准，在保护区出入口设置的检查哨卡", "经省林业行政主管部门批准，在保护区出入口设置的检查哨卡", "", "依法对出入保护区的车辆、人员进行检查", .duty⟩
theorem rule_8c2a5e439b99_23 (e : Evidence) :
    review check_8c2a5e439b99_23 e = outcome check_8c2a5e439b99_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2a5e439b99_23.context = .yes ∧ e.party check_8c2a5e439b99_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2a5e439b99_23.action = .yes ∧ qualification check_8c2a5e439b99_23 e = .yes :=
  review_iff check_8c2a5e439b99_23 e
example : tests check_8c2a5e439b99_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十条（节选）　集体的森林、林木和林地可以实行统一经营、承包经营、租赁经营或者股份合作、合资经营等方式。
适用语境与选择办理
-/
def check_16e65e9f344c_30 : Rule :=
  ⟨"集体的森林、林木和林地", "集体的森林、林木和林地", "", "实行统一经营、承包经营、租赁经营或者股份合作、合资经营等方式", .choice⟩
theorem rule_16e65e9f344c_30 (e : Evidence) :
    review check_16e65e9f344c_30 e = outcome check_16e65e9f344c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_30.context = .yes ∧ e.party check_16e65e9f344c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_30.action = .yes ∧ qualification check_16e65e9f344c_30 e = .yes :=
  review_iff check_16e65e9f344c_30 e
example : tests check_16e65e9f344c_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十五条（节选）　县级人民政府林业主管部门公布林农应当依法缴纳的林业规费。
限定方式与履行义务
-/
def check_16e65e9f344c_35 : Rule :=
  ⟨"县级人民政府林业主管部门公布林农", "县级人民政府林业主管部门公布林农", "依法", "缴纳的林业规费", .duty⟩
theorem rule_16e65e9f344c_35 (e : Evidence) :
    review check_16e65e9f344c_35 e = outcome check_16e65e9f344c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_35.context = .yes ∧ e.party check_16e65e9f344c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_35.action = .yes ∧ qualification check_16e65e9f344c_35 e = .yes :=
  review_iff check_16e65e9f344c_35 e
example : tests check_16e65e9f344c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
