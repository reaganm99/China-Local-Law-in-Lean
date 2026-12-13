import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十条（节选）　专利权人或者利害关系人认为参展项目侵犯其专利权的，可以向主办方、承办方或者管理专利工作的部门投诉，也可以向人民法院提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_f1f6318e690d_30 : Rule :=
  ⟨⟨"专利权人或者利害关系人认为参展项目侵犯其专利权的，", .option, "向主办方、承办方或者管理专利工作的部门投诉"⟩, ⟨"也", .option, "向人民法院提起诉讼"⟩⟩
theorem rule_f1f6318e690d_30 (a b : Evidence) :
    review check_f1f6318e690d_30 a b =
      (interpret check_f1f6318e690d_30.first.mode .yes, interpret check_f1f6318e690d_30.second.mode .yes) ↔
      (a.applies check_f1f6318e690d_30.first = .yes ∧ a.occurrence check_f1f6318e690d_30.first = .yes) ∧
      (b.applies check_f1f6318e690d_30.second = .yes ∧ b.occurrence check_f1f6318e690d_30.second = .yes) :=
  review_iff check_f1f6318e690d_30 a b
example : tests check_f1f6318e690d_30 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十二条（节选）　请求管理专利工作的部门调解专利纠纷案件，经调解双方当事人达成协议的，管理专利工作的部门应当制作调解协议书，双方当事人可以共同对调解协议书的效力申请司法确认。
同句分段核对义务与可选行为
-/
def check_f1f6318e690d_42 : Rule :=
  ⟨⟨"请求管理专利工作的部门调解专利纠纷案件，经调解双方当事人达成协议的，管理专利工作的部门", .duty, "制作调解协议书"⟩, ⟨"双方当事人", .option, "共同对调解协议书的效力申请司法确认"⟩⟩
theorem rule_f1f6318e690d_42 (a b : Evidence) :
    review check_f1f6318e690d_42 a b =
      (interpret check_f1f6318e690d_42.first.mode .yes, interpret check_f1f6318e690d_42.second.mode .yes) ↔
      (a.applies check_f1f6318e690d_42.first = .yes ∧ a.occurrence check_f1f6318e690d_42.first = .yes) ∧
      (b.applies check_f1f6318e690d_42.second = .yes ∧ b.occurrence check_f1f6318e690d_42.second = .yes) :=
  review_iff check_f1f6318e690d_42 a b
example : tests check_f1f6318e690d_42 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十条（节选）　任何单位和个人不得侵占、损坏公共体育设施，不得擅自改变公共体育设施的用途。
同句分段核对禁止与禁止
-/
def check_b9927828a38e_30 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "侵占、损坏公共体育设施"⟩, ⟨"", .ban, "擅自改变公共体育设施的用途"⟩⟩
theorem rule_b9927828a38e_30 (a b : Evidence) :
    review check_b9927828a38e_30 a b =
      (interpret check_b9927828a38e_30.first.mode .yes, interpret check_b9927828a38e_30.second.mode .yes) ↔
      (a.applies check_b9927828a38e_30.first = .yes ∧ a.occurrence check_b9927828a38e_30.first = .yes) ∧
      (b.applies check_b9927828a38e_30.second = .yes ∧ b.occurrence check_b9927828a38e_30.second = .yes) :=
  review_iff check_b9927828a38e_30 a b
example : tests check_b9927828a38e_30 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二十二条（节选）　被征收人对市、县级人民政府作出的房屋征收决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
同句分段核对可选行为与可选行为
-/
def check_22082081f069_22 : Rule :=
  ⟨⟨"被征收人对市、县级人民政府作出的房屋征收决定不服的，", .option, "依法申请行政复议"⟩, ⟨"也", .option, "依法提起行政诉讼"⟩⟩
theorem rule_22082081f069_22 (a b : Evidence) :
    review check_22082081f069_22 a b =
      (interpret check_22082081f069_22.first.mode .yes, interpret check_22082081f069_22.second.mode .yes) ↔
      (a.applies check_22082081f069_22.first = .yes ∧ a.occurrence check_22082081f069_22.first = .yes) ∧
      (b.applies check_22082081f069_22.second = .yes ∧ b.occurrence check_22082081f069_22.second = .yes) :=
  review_iff check_22082081f069_22 a b
example : tests check_22082081f069_22 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第七十七条（节选）　住房城乡建设主管部门不得为未取得建设工程规划许可证或者乡村建设规划许可证的建设项目核发建设项目施工许可证；不得为未取得规划许可和规划核实的建设工程予以工程竣工验收备案。
同句分段核对禁止与禁止
-/
def check_8797dac80494_77 : Rule :=
  ⟨⟨"住房城乡建设主管部门", .ban, "为未取得建设工程规划许可证或者乡村建设规划许可证的建设项目核发建设项目施工许可证"⟩, ⟨"", .ban, "为未取得规划许可和规划核实的建设工程予以工程竣工验收备案"⟩⟩
theorem rule_8797dac80494_77 (a b : Evidence) :
    review check_8797dac80494_77 a b =
      (interpret check_8797dac80494_77.first.mode .yes, interpret check_8797dac80494_77.second.mode .yes) ↔
      (a.applies check_8797dac80494_77.first = .yes ∧ a.occurrence check_8797dac80494_77.first = .yes) ∧
      (b.applies check_8797dac80494_77.second = .yes ∧ b.occurrence check_8797dac80494_77.second = .yes) :=
  review_iff check_8797dac80494_77 a b
example : tests check_8797dac80494_77 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十四条（节选）　政治考核不得擅自增加考核内容或者扩大考核范围，不得要求提供规定范围以外的证明材料。
同句分段核对禁止与禁止
-/
def check_426e0aff018a_24 : Rule :=
  ⟨⟨"政治考核", .ban, "擅自增加考核内容或者扩大考核范围"⟩, ⟨"", .ban, "要求提供规定范围以外的证明材料"⟩⟩
theorem rule_426e0aff018a_24 (a b : Evidence) :
    review check_426e0aff018a_24 a b =
      (interpret check_426e0aff018a_24.first.mode .yes, interpret check_426e0aff018a_24.second.mode .yes) ↔
      (a.applies check_426e0aff018a_24.first = .yes ∧ a.occurrence check_426e0aff018a_24.first = .yes) ∧
      (b.applies check_426e0aff018a_24.second = .yes ∧ b.occurrence check_426e0aff018a_24.second = .yes) :=
  review_iff check_426e0aff018a_24 a b
example : tests check_426e0aff018a_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十二条（节选）　未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院可以督促起诉，也可以通过提供法律咨询、向人民法院提交支持起诉意见书、协助调查取证等方式支持其提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_fc14fff78fca_82 : Rule :=
  ⟨⟨"未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院", .option, "督促起诉"⟩, ⟨"也", .option, "通过提供法律咨询、向人民法院提交支持起诉意见书、协助调查取证等方式支持其提起诉讼"⟩⟩
theorem rule_fc14fff78fca_82 (a b : Evidence) :
    review check_fc14fff78fca_82 a b =
      (interpret check_fc14fff78fca_82.first.mode .yes, interpret check_fc14fff78fca_82.second.mode .yes) ↔
      (a.applies check_fc14fff78fca_82.first = .yes ∧ a.occurrence check_fc14fff78fca_82.first = .yes) ∧
      (b.applies check_fc14fff78fca_82.second = .yes ∧ b.occurrence check_fc14fff78fca_82.second = .yes) :=
  review_iff check_fc14fff78fca_82 a b
example : tests check_fc14fff78fca_82 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十二条（节选）　建设单位或个人在取得村镇选址建设意见书、依法办理用地手续后，必须严格按照批准的位置、面积、层数等规定实施，不得擅自变更。
同句分段核对义务与禁止
-/
def check_2ae89507143a_22 : Rule :=
  ⟨⟨"建设单位或个人在取得村镇选址建设意见书、依法办理用地手续后，", .duty, "严格按照批准的位置、面积、层数等规定实施"⟩, ⟨"", .ban, "擅自变更"⟩⟩
theorem rule_2ae89507143a_22 (a b : Evidence) :
    review check_2ae89507143a_22 a b =
      (interpret check_2ae89507143a_22.first.mode .yes, interpret check_2ae89507143a_22.second.mode .yes) ↔
      (a.applies check_2ae89507143a_22.first = .yes ∧ a.occurrence check_2ae89507143a_22.first = .yes) ∧
      (b.applies check_2ae89507143a_22.second = .yes ∧ b.occurrence check_2ae89507143a_22.second = .yes) :=
  review_iff check_2ae89507143a_22 a b
example : tests check_2ae89507143a_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
