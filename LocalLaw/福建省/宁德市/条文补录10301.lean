import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第二十六条（节选）　城市管理主管部门应当建立户外广告和招牌定期巡查制度，也可以委托具有法定资质的专业机构进行安全检测。
义务和选项分句分别核对
-/
def check_8469af3207e6_26 : Rule :=
  ⟨⟨"城市管理主管部门", .duty, "建立户外广告和招牌定期巡查制度"⟩, ⟨"也", .option, "委托具有法定资质的专业机构进行安全检测"⟩⟩
theorem rule_8469af3207e6_26 (a b : Evidence) :
    verified check_8469af3207e6_26.first a (review check_8469af3207e6_26 a b).1 ∧
    verified check_8469af3207e6_26.second b (review check_8469af3207e6_26 a b).2 :=
  verified_pair check_8469af3207e6_26 a b
example : tests check_8469af3207e6_26 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十三条（节选）　经行政机关或者调解组织调解达成的调解协议，当事人可以依法向人民法院申请司法确认，人民法院应当及时审查，依法确认其效力。
选项和义务分句分别核对
-/
def check_cc412dd96e5b_13 : Rule :=
  ⟨⟨"经行政机关或者调解组织调解达成的调解协议，当事人", .option, "依法向人民法院申请司法确认"⟩, ⟨"人民法院", .duty, "及时审查，依法确认其效力"⟩⟩
theorem rule_cc412dd96e5b_13 (a b : Evidence) :
    verified check_cc412dd96e5b_13.first a (review check_cc412dd96e5b_13 a b).1 ∧
    verified check_cc412dd96e5b_13.second b (review check_cc412dd96e5b_13 a b).2 :=
  verified_pair check_cc412dd96e5b_13 a b
example : tests check_cc412dd96e5b_13 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
