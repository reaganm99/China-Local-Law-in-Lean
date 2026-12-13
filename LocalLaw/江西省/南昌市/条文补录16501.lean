import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十五条（节选）　生产经营单位应当根据本单位生产经营的特点，定期组织生产安全事故隐患排查，发现事故隐患，应当立即采取措施予以整改；
并列分句核对义务与义务
-/
def check_4731334622b0_25 : Rule :=
  ⟨⟨"生产经营单位", .duty, "根据本单位生产经营的特点，定期组织生产安全事故隐患排查，发现事故隐患"⟩, ⟨"", .duty, "立即采取措施予以整改"⟩⟩
theorem rule_4731334622b0_25 (a b : Evidence) :
    review check_4731334622b0_25 a b =
      (interpret check_4731334622b0_25.first.mode .yes, interpret check_4731334622b0_25.second.mode .yes) ↔
      (a.applies check_4731334622b0_25.first = .yes ∧ a.occurrence check_4731334622b0_25.first = .yes) ∧
      (b.applies check_4731334622b0_25.second = .yes ∧ b.occurrence check_4731334622b0_25.second = .yes) :=
  review_iff check_4731334622b0_25 a b
example : tests check_4731334622b0_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十六条（节选）　安全生产监督管理部门和其他负有安全生产监督管理职责的部门接到生产安全事故报告后，应当立即按照国家有关规定上报事故情况，不得隐瞒不报、谎报或者拖延不报。
并列分句核对义务与禁止
-/
def check_4731334622b0_36 : Rule :=
  ⟨⟨"安全生产监督管理部门和其他负有安全生产监督管理职责的部门接到生产安全事故报告后，", .duty, "立即按照国家有关规定上报事故情况"⟩, ⟨"", .ban, "隐瞒不报、谎报或者拖延不报"⟩⟩
theorem rule_4731334622b0_36 (a b : Evidence) :
    review check_4731334622b0_36 a b =
      (interpret check_4731334622b0_36.first.mode .yes, interpret check_4731334622b0_36.second.mode .yes) ↔
      (a.applies check_4731334622b0_36.first = .yes ∧ a.occurrence check_4731334622b0_36.first = .yes) ∧
      (b.applies check_4731334622b0_36.second = .yes ∧ b.occurrence check_4731334622b0_36.second = .yes) :=
  review_iff check_4731334622b0_36 a b
example : tests check_4731334622b0_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第十八条（节选）　公民应当文明就医，尊重医务人员，配合开展诊疗活动，不得影响医疗机构正常秩序。
并列分句核对义务与禁止
-/
def check_ba6bf778f9ca_18 : Rule :=
  ⟨⟨"公民", .duty, "文明就医，尊重医务人员，配合开展诊疗活动"⟩, ⟨"", .ban, "影响医疗机构正常秩序"⟩⟩
theorem rule_ba6bf778f9ca_18 (a b : Evidence) :
    review check_ba6bf778f9ca_18 a b =
      (interpret check_ba6bf778f9ca_18.first.mode .yes, interpret check_ba6bf778f9ca_18.second.mode .yes) ↔
      (a.applies check_ba6bf778f9ca_18.first = .yes ∧ a.occurrence check_ba6bf778f9ca_18.first = .yes) ∧
      (b.applies check_ba6bf778f9ca_18.second = .yes ∧ b.occurrence check_ba6bf778f9ca_18.second = .yes) :=
  review_iff check_ba6bf778f9ca_18 a b
example : tests check_ba6bf778f9ca_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十六条（节选）　凡有条件使用粉煤灰或者粉煤灰制品的建设工程项目，城乡规划主管部门在核发规划许可证前应当征求粉煤灰综合利用主管部门的意见，设计单位应当按照审查批复的初步设计将粉煤灰或者粉煤灰制品的利用纳入设计文件；
并列分句核对义务与义务
-/
def check_9c8449e245f8_16 : Rule :=
  ⟨⟨"凡有条件使用粉煤灰或者粉煤灰制品的建设工程项目，城乡规划主管部门在核发规划许可证前", .duty, "征求粉煤灰综合利用主管部门的意见"⟩, ⟨"设计单位", .duty, "按照审查批复的初步设计将粉煤灰或者粉煤灰制品的利用纳入设计文件"⟩⟩
theorem rule_9c8449e245f8_16 (a b : Evidence) :
    review check_9c8449e245f8_16 a b =
      (interpret check_9c8449e245f8_16.first.mode .yes, interpret check_9c8449e245f8_16.second.mode .yes) ↔
      (a.applies check_9c8449e245f8_16.first = .yes ∧ a.occurrence check_9c8449e245f8_16.first = .yes) ∧
      (b.applies check_9c8449e245f8_16.second = .yes ∧ b.occurrence check_9c8449e245f8_16.second = .yes) :=
  review_iff check_9c8449e245f8_16 a b
example : tests check_9c8449e245f8_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
