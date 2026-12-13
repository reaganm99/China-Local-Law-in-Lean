import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第八条（节选）　登记机构通过信息共享可以获取的材料，不得要求申请人重复提供。
选项和禁令分句分别核对
-/
def check_adf5ac18c003_8 : Rule :=
  ⟨⟨"登记机构通过信息共享", .option, "获取的材料"⟩, ⟨"", .ban, "要求申请人重复提供"⟩⟩
theorem rule_adf5ac18c003_8 (a b : Evidence) :
    verified check_adf5ac18c003_8.first a (review check_adf5ac18c003_8 a b).1 ∧
    verified check_adf5ac18c003_8.second b (review check_adf5ac18c003_8 a b).2 :=
  verified_pair check_adf5ac18c003_8 a b
example : tests check_adf5ac18c003_8 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十九条（节选）　国家工作人员在职务活动中形成的文字、照片、影像等档案资料归国家所有，档案形成者应当收集齐全，按照规定定期向本单位档案机构或者档案工作人员移交，集中统一管理，任何单位和个人不得拒绝归档或者据为己有。
义务和禁令分句分别核对
-/
def check_494774c1e335_19 : Rule :=
  ⟨⟨"国家工作人员在职务活动中形成的文字、照片、影像等档案资料归国家所有，档案形成者", .duty, "收集齐全，按照规定定期向本单位档案机构或者档案工作人员移交，集中统一管理"⟩, ⟨"任何单位和个人", .ban, "拒绝归档或者据为己有"⟩⟩
theorem rule_494774c1e335_19 (a b : Evidence) :
    verified check_494774c1e335_19.first a (review check_494774c1e335_19 a b).1 ∧
    verified check_494774c1e335_19.second b (review check_494774c1e335_19 a b).2 :=
  verified_pair check_494774c1e335_19 a b
example : tests check_494774c1e335_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十一条（节选）　生活垃圾应当分类处理，禁止将已经分类运输的生活垃圾混合处理。
义务和禁令分句分别核对
-/
def check_9e42d22ba14c_31 : Rule :=
  ⟨⟨"生活垃圾", .duty, "分类处理"⟩, ⟨"", .ban, "将已经分类运输的生活垃圾混合处理"⟩⟩
theorem rule_9e42d22ba14c_31 (a b : Evidence) :
    verified check_9e42d22ba14c_31.first a (review check_9e42d22ba14c_31 a b).1 ∧
    verified check_9e42d22ba14c_31.second b (review check_9e42d22ba14c_31 a b).2 :=
  verified_pair check_9e42d22ba14c_31 a b
example : tests check_9e42d22ba14c_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
