import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十六条（节选）　在企事业单位统一组织下，科技人员以集体形式在工作时间从事技术交易活动，经认定登记的技术合同，可以按不高于合同项目纯收入的40%提取酬金；在业余时间从事技术交易活动，经认定登记的技术合同，可以按不高于合同项目纯收入的80%提取酬金。
选项和选项分句分别核对
-/
def check_c890c1d4b3fe_16 : Rule :=
  ⟨⟨"在企事业单位统一组织下，科技人员以集体形式在工作时间从事技术交易活动，经认定登记的技术合同，", .option, "按不高于合同项目纯收入的40%提取酬金"⟩, ⟨"在业余时间从事技术交易活动，经认定登记的技术合同，", .option, "按不高于合同项目纯收入的80%提取酬金"⟩⟩
theorem rule_c890c1d4b3fe_16 (a b : Evidence) :
    verified check_c890c1d4b3fe_16.first a (review check_c890c1d4b3fe_16 a b).1 ∧
    verified check_c890c1d4b3fe_16.second b (review check_c890c1d4b3fe_16 a b).2 :=
  verified_pair check_c890c1d4b3fe_16 a b
example : tests check_c890c1d4b3fe_16 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第二十二条（节选）　执收单位征收非税收入，应当向缴款义务人开具省财政部门统一印制的非税收入票据；不开具省财政部门统一印制的非税收入票据，缴款义务人有权拒绝缴款。
义务和权利分句分别核对
-/
def check_4b58b5f2d0f0_22 : Rule :=
  ⟨⟨"执收单位征收非税收入，", .duty, "向缴款义务人开具省财政部门统一印制的非税收入票据"⟩, ⟨"不开具省财政部门统一印制的非税收入票据，缴款义务人", .right, "拒绝缴款"⟩⟩
theorem rule_4b58b5f2d0f0_22 (a b : Evidence) :
    verified check_4b58b5f2d0f0_22.first a (review check_4b58b5f2d0f0_22 a b).1 ∧
    verified check_4b58b5f2d0f0_22.second b (review check_4b58b5f2d0f0_22 a b).2 :=
  verified_pair check_4b58b5f2d0f0_22 a b
example : tests check_4b58b5f2d0f0_22 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
