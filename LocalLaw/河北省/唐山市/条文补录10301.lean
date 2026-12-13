import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十六条（节选）　中止办理的情形消失后，可以根据诉求人、继承人、法定代理人、权利义务承受人的申请或者依职权恢复办理；对诉求人拒不配合导致无法办理的，经审核确认后可以终止办理。
选项和选项分句分别核对
-/
def check_1880feb9a82f_26 : Rule :=
  ⟨⟨"中止办理的情形消失后，", .option, "根据诉求人、继承人、法定代理人、权利义务承受人的申请或者依职权恢复办理"⟩, ⟨"对诉求人拒不配合导致无法办理的，经审核确认后", .option, "终止办理"⟩⟩
theorem rule_1880feb9a82f_26 (a b : Evidence) :
    verified check_1880feb9a82f_26.first a (review check_1880feb9a82f_26 a b).1 ∧
    verified check_1880feb9a82f_26.second b (review check_1880feb9a82f_26 a b).2 :=
  verified_pair check_1880feb9a82f_26 a b
example : tests check_1880feb9a82f_26 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第四条（节选）　全民健身活动应当坚持业余、自愿、小型多样，遵循因地制宜和科学文明的原则，严禁利用全民健身活动和公共健身设施从事封建迷信和邪教活动。
义务和禁令分句分别核对
-/
def check_3a09da08384f_4 : Rule :=
  ⟨⟨"全民健身活动", .duty, "坚持业余、自愿、小型多样，遵循因地制宜和科学文明的原则"⟩, ⟨"", .ban, "利用全民健身活动和公共健身设施从事封建迷信和邪教活动"⟩⟩
theorem rule_3a09da08384f_4 (a b : Evidence) :
    verified check_3a09da08384f_4.first a (review check_3a09da08384f_4 a b).1 ∧
    verified check_3a09da08384f_4.second b (review check_3a09da08384f_4 a b).2 :=
  verified_pair check_3a09da08384f_4 a b
example : tests check_3a09da08384f_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十条（节选）　农村公路建设、养护资金应当专款专用，禁止截留、挤占或者挪用，使用情况接受审计、财政等部门的监督检查。
义务和禁令分句分别核对
-/
def check_ac3e881e7463_30 : Rule :=
  ⟨⟨"农村公路建设、养护资金", .duty, "专款专用"⟩, ⟨"", .ban, "截留、挤占或者挪用，使用情况接受审计、财政等部门的监督检查"⟩⟩
theorem rule_ac3e881e7463_30 (a b : Evidence) :
    verified check_ac3e881e7463_30.first a (review check_ac3e881e7463_30 a b).1 ∧
    verified check_ac3e881e7463_30.second b (review check_ac3e881e7463_30 a b).2 :=
  verified_pair check_ac3e881e7463_30 a b
example : tests check_ac3e881e7463_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第七条（节选）　单位和个人应当遵守饮用水水源保护区的有关规定，禁止一切污染水源水质的活动。
义务和禁令分句分别核对
-/
def check_8f7c494d0a49_7 : Rule :=
  ⟨⟨"单位和个人", .duty, "遵守饮用水水源保护区的有关规定"⟩, ⟨"", .ban, "一切污染水源水质的活动"⟩⟩
theorem rule_8f7c494d0a49_7 (a b : Evidence) :
    verified check_8f7c494d0a49_7.first a (review check_8f7c494d0a49_7 a b).1 ∧
    verified check_8f7c494d0a49_7.second b (review check_8f7c494d0a49_7 a b).2 :=
  verified_pair check_8f7c494d0a49_7 a b
example : tests check_8f7c494d0a49_7 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十七条（节选）　买受人在购房时需要贷款的，可以在签订买卖合同前向商业银行或者住房公积金管理部门申请贷款资格和额度查询，商业银行和住房公积金管理部门应当提供相应服务。
选项和义务分句分别核对
-/
def check_988c0010ec3c_27 : Rule :=
  ⟨⟨"买受人在购房时需要贷款的，", .option, "在签订买卖合同前向商业银行或者住房公积金管理部门申请贷款资格和额度查询"⟩, ⟨"商业银行和住房公积金管理部门", .duty, "提供相应服务"⟩⟩
theorem rule_988c0010ec3c_27 (a b : Evidence) :
    verified check_988c0010ec3c_27.first a (review check_988c0010ec3c_27 a b).1 ∧
    verified check_988c0010ec3c_27.second b (review check_988c0010ec3c_27 a b).2 :=
  verified_pair check_988c0010ec3c_27 a b
example : tests check_988c0010ec3c_27 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十六条（节选）　保护区内的农业生产应当推广精准施肥技术，生产经营者应当科学、合理地施用化肥。
义务和义务分句分别核对
-/
def check_481b91635ff2_16 : Rule :=
  ⟨⟨"保护区内的农业生产", .duty, "推广精准施肥技术"⟩, ⟨"生产经营者", .duty, "科学、合理地施用化肥"⟩⟩
theorem rule_481b91635ff2_16 (a b : Evidence) :
    verified check_481b91635ff2_16.first a (review check_481b91635ff2_16 a b).1 ∧
    verified check_481b91635ff2_16.second b (review check_481b91635ff2_16 a b).2 :=
  verified_pair check_481b91635ff2_16 a b
example : tests check_481b91635ff2_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
