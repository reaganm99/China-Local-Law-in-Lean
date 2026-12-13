import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十六条（节选）　重要农村公路建设项目应当按照国家有关规定进行初步设计和施工图设计。
按明文援引核对办理
-/
def check_0bdce701464a_16 : Rule :=
  ⟨"重要农村公路建设项目应当", "按照", "国家有关规定", "进行初步设计和施工图设计", .direct⟩
theorem rule_0bdce701464a_16 (e : Evidence) :
    review check_0bdce701464a_16 e = success check_0bdce701464a_16.mode ↔
    e.scope check_0bdce701464a_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0bdce701464a_16.authority = .yes ∧ e.version check_0bdce701464a_16.authority = .yes ∧
    route check_0bdce701464a_16 e = .yes ∧ e.performed check_0bdce701464a_16.act = .yes ∧
    e.conformity check_0bdce701464a_16.authority check_0bdce701464a_16.act = .yes :=
  success_iff check_0bdce701464a_16 e
example : tests check_0bdce701464a_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十四条（节选）　市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_293e5007a7be_34 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_293e5007a7be_34 (e : Evidence) :
    review check_293e5007a7be_34 e = success check_293e5007a7be_34.mode ↔
    e.scope check_293e5007a7be_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_293e5007a7be_34.authority = .yes ∧ e.version check_293e5007a7be_34.authority = .yes ∧
    route check_293e5007a7be_34 e = .yes ∧ e.performed check_293e5007a7be_34.act = .yes ∧
    e.conformity check_293e5007a7be_34.authority check_293e5007a7be_34.act = .yes :=
  success_iff check_293e5007a7be_34 e
example : tests check_293e5007a7be_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六十条（节选）　市人民代表大会及其常务委员会修改或者废止地方性法规的报请批准程序，依照本章的有关规定执行。
按明文援引核对办理
-/
def check_293e5007a7be_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改或者废止地方性法规的报请批准程序，", "依照", "本章的有关规定", "执行", .direct⟩
theorem rule_293e5007a7be_60 (e : Evidence) :
    review check_293e5007a7be_60 e = success check_293e5007a7be_60.mode ↔
    e.scope check_293e5007a7be_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_293e5007a7be_60.authority = .yes ∧ e.version check_293e5007a7be_60.authority = .yes ∧
    route check_293e5007a7be_60 e = .yes ∧ e.performed check_293e5007a7be_60.act = .yes ∧
    e.conformity check_293e5007a7be_60.authority check_293e5007a7be_60.act = .yes :=
  success_iff check_293e5007a7be_60 e
example : tests check_293e5007a7be_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十条（节选）　协同立法的方式和程序等要求，参照《江苏省制定和批准地方性法规条例》的规定执行。
按参照援引核对办理
-/
def check_293e5007a7be_70 : Rule :=
  ⟨"协同立法的方式和程序等要求，", "参照", "《江苏省制定和批准地方性法规条例》的规定", "执行", .analogous⟩
theorem rule_293e5007a7be_70 (e : Evidence) :
    review check_293e5007a7be_70 e = success check_293e5007a7be_70.mode ↔
    e.scope check_293e5007a7be_70.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_293e5007a7be_70.authority = .yes ∧ e.version check_293e5007a7be_70.authority = .yes ∧
    route check_293e5007a7be_70 e = .yes ∧ e.performed check_293e5007a7be_70.act = .yes ∧
    e.conformity check_293e5007a7be_70.authority check_293e5007a7be_70.act = .yes :=
  success_iff check_293e5007a7be_70 e
example : tests check_293e5007a7be_70 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第十五条（节选）　预拌混凝土及砂浆生产企业应当按照国家和省有关规定采取扬尘污染防治措施，具体办法由市人民政府制定。
按明文援引核对办理
-/
def check_b1c05b6a9296_15 : Rule :=
  ⟨"预拌混凝土及砂浆生产企业应当", "按照", "国家和省有关规定", "采取扬尘污染防治措施，具体办法由市人民政府制定", .direct⟩
theorem rule_b1c05b6a9296_15 (e : Evidence) :
    review check_b1c05b6a9296_15 e = success check_b1c05b6a9296_15.mode ↔
    e.scope check_b1c05b6a9296_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b1c05b6a9296_15.authority = .yes ∧ e.version check_b1c05b6a9296_15.authority = .yes ∧
    route check_b1c05b6a9296_15 e = .yes ∧ e.performed check_b1c05b6a9296_15.act = .yes ∧
    e.conformity check_b1c05b6a9296_15.authority check_b1c05b6a9296_15.act = .yes :=
  success_iff check_b1c05b6a9296_15 e
example : tests check_b1c05b6a9296_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十六条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织、人民团体超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息的，依照前款规定处理。
按明文援引核对办理
-/
def check_5079ded6f420_56 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织、人民团体超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息的，", "依照", "前款规定", "处理", .direct⟩
theorem rule_5079ded6f420_56 (e : Evidence) :
    review check_5079ded6f420_56 e = success check_5079ded6f420_56.mode ↔
    e.scope check_5079ded6f420_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5079ded6f420_56.authority = .yes ∧ e.version check_5079ded6f420_56.authority = .yes ∧
    route check_5079ded6f420_56 e = .yes ∧ e.performed check_5079ded6f420_56.act = .yes ∧
    e.conformity check_5079ded6f420_56.authority check_5079ded6f420_56.act = .yes :=
  success_iff check_5079ded6f420_56 e
example : tests check_5079ded6f420_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
