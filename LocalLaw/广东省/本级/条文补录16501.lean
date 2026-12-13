import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十六条（节选）　司法鉴定机构接收其他单位或者个人提供的生物检材，鉴定意见书应当注明检材来源、接收方式和时间，鉴定意见只能体现生物检材的关系，不得直接体现人的身份和身份关系。
并列分句核对义务与禁止
-/
def check_30a0141263f9_36 : Rule :=
  ⟨⟨"司法鉴定机构接收其他单位或者个人提供的生物检材，鉴定意见书", .duty, "注明检材来源、接收方式和时间，鉴定意见只能体现生物检材的关系"⟩, ⟨"", .ban, "直接体现人的身份和身份关系"⟩⟩
theorem rule_30a0141263f9_36 (a b : Evidence) :
    review check_30a0141263f9_36 a b =
      (interpret check_30a0141263f9_36.first.mode .yes, interpret check_30a0141263f9_36.second.mode .yes) ↔
      (a.applies check_30a0141263f9_36.first = .yes ∧ a.occurrence check_30a0141263f9_36.first = .yes) ∧
      (b.applies check_30a0141263f9_36.second = .yes ∧ b.occurrence check_30a0141263f9_36.second = .yes) :=
  review_iff check_30a0141263f9_36 a b
example : tests check_30a0141263f9_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十七条（节选）　从事生活美容的经营者不得从事医疗美容服务，从事医疗美容的经营者应当确保消费者的身体健康和生命安全。
并列分句核对禁止与义务
-/
def check_4b7ae1f89117_17 : Rule :=
  ⟨⟨"从事生活美容的经营者", .ban, "从事医疗美容服务"⟩, ⟨"从事医疗美容的经营者", .duty, "确保消费者的身体健康和生命安全"⟩⟩
theorem rule_4b7ae1f89117_17 (a b : Evidence) :
    review check_4b7ae1f89117_17 a b =
      (interpret check_4b7ae1f89117_17.first.mode .yes, interpret check_4b7ae1f89117_17.second.mode .yes) ↔
      (a.applies check_4b7ae1f89117_17.first = .yes ∧ a.occurrence check_4b7ae1f89117_17.first = .yes) ∧
      (b.applies check_4b7ae1f89117_17.second = .yes ∧ b.occurrence check_4b7ae1f89117_17.second = .yes) :=
  review_iff check_4b7ae1f89117_17 a b
example : tests check_4b7ae1f89117_17 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十五条（节选）　工会劳动法律监督员履行监督职责时，应当为举报者保密，保守用人单位商业秘密，不得滥用职权、徇私舞弊。
并列分句核对义务与禁止
-/
def check_b96782351f07_15 : Rule :=
  ⟨⟨"工会劳动法律监督员履行监督职责时，", .duty, "为举报者保密，保守用人单位商业秘密"⟩, ⟨"", .ban, "滥用职权、徇私舞弊"⟩⟩
theorem rule_b96782351f07_15 (a b : Evidence) :
    review check_b96782351f07_15 a b =
      (interpret check_b96782351f07_15.first.mode .yes, interpret check_b96782351f07_15.second.mode .yes) ↔
      (a.applies check_b96782351f07_15.first = .yes ∧ a.occurrence check_b96782351f07_15.first = .yes) ∧
      (b.applies check_b96782351f07_15.second = .yes ∧ b.occurrence check_b96782351f07_15.second = .yes) :=
  review_iff check_b96782351f07_15 a b
example : tests check_b96782351f07_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十三条（节选）　快递经营企业分拣、运输、投递快件，应当按照有关规定规范操作，不得以抛扔、踩踏或者其他危险方法处理快件，防止快件丢失、损毁或者内件短少。
并列分句核对义务与禁止
-/
def check_cddbaa8c4725_23 : Rule :=
  ⟨⟨"快递经营企业分拣、运输、投递快件，", .duty, "按照有关规定规范操作"⟩, ⟨"", .ban, "以抛扔、踩踏或者其他危险方法处理快件，防止快件丢失、损毁或者内件短少"⟩⟩
theorem rule_cddbaa8c4725_23 (a b : Evidence) :
    review check_cddbaa8c4725_23 a b =
      (interpret check_cddbaa8c4725_23.first.mode .yes, interpret check_cddbaa8c4725_23.second.mode .yes) ↔
      (a.applies check_cddbaa8c4725_23.first = .yes ∧ a.occurrence check_cddbaa8c4725_23.first = .yes) ∧
      (b.applies check_cddbaa8c4725_23.second = .yes ∧ b.occurrence check_cddbaa8c4725_23.second = .yes) :=
  review_iff check_cddbaa8c4725_23 a b
example : tests check_cddbaa8c4725_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十三条（节选）　设列严重失信主体名单的领域，应当以法律、法规或者国家规定为依据，不得擅自增加或者扩展。
并列分句核对义务与禁止
-/
def check_f33edbcd2fa9_33 : Rule :=
  ⟨⟨"设列严重失信主体名单的领域，", .duty, "以法律、法规或者国家规定为依据"⟩, ⟨"", .ban, "擅自增加或者扩展"⟩⟩
theorem rule_f33edbcd2fa9_33 (a b : Evidence) :
    review check_f33edbcd2fa9_33 a b =
      (interpret check_f33edbcd2fa9_33.first.mode .yes, interpret check_f33edbcd2fa9_33.second.mode .yes) ↔
      (a.applies check_f33edbcd2fa9_33.first = .yes ∧ a.occurrence check_f33edbcd2fa9_33.first = .yes) ∧
      (b.applies check_f33edbcd2fa9_33.second = .yes ∧ b.occurrence check_f33edbcd2fa9_33.second = .yes) :=
  review_iff check_f33edbcd2fa9_33 a b
example : tests check_f33edbcd2fa9_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十三条（节选）　任何组织和个人将野生动物放生至野外环境，应当遵守野生动物保护主管部门的指引，选择适合放生地野外生存的当地物种，不得随意放生野生动物，避免造成他人人身、财产损害或者生态系统危害。
并列分句核对义务与禁止
-/
def check_325032f06bc0_13 : Rule :=
  ⟨⟨"任何组织和个人将野生动物放生至野外环境，", .duty, "遵守野生动物保护主管部门的指引，选择适合放生地野外生存的当地物种"⟩, ⟨"", .ban, "随意放生野生动物，避免造成他人人身、财产损害或者生态系统危害"⟩⟩
theorem rule_325032f06bc0_13 (a b : Evidence) :
    review check_325032f06bc0_13 a b =
      (interpret check_325032f06bc0_13.first.mode .yes, interpret check_325032f06bc0_13.second.mode .yes) ↔
      (a.applies check_325032f06bc0_13.first = .yes ∧ a.occurrence check_325032f06bc0_13.first = .yes) ∧
      (b.applies check_325032f06bc0_13.second = .yes ∧ b.occurrence check_325032f06bc0_13.second = .yes) :=
  review_iff check_325032f06bc0_13 a b
example : tests check_325032f06bc0_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
