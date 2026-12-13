import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十七条（节选）　业主大会或者业主委员会应当与物业服务人依法签订并备案物业服务合同，也可以对公共收益的使用管理，物业服务人使用机动车停车位等公共设施的要求等进行约定。
义务和选项分句分别核对
-/
def check_d79d5dd38fd4_37 : Rule :=
  ⟨⟨"业主大会或者业主委员会", .duty, "与物业服务人依法签订并备案物业服务合同"⟩, ⟨"也", .option, "对公共收益的使用管理，物业服务人使用机动车停车位等公共设施的要求等进行约定"⟩⟩
theorem rule_d79d5dd38fd4_37 (a b : Evidence) :
    verified check_d79d5dd38fd4_37.first a (review check_d79d5dd38fd4_37 a b).1 ∧
    verified check_d79d5dd38fd4_37.second b (review check_d79d5dd38fd4_37 a b).2 :=
  verified_pair check_d79d5dd38fd4_37 a b
example : tests check_d79d5dd38fd4_37 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十七条（节选）　市、区人民政府及其有关部门应当针对新技术、新产业、新业态、新模式的性质、特点，分类制定监管规则，建立政府、企业、协会以及资源提供者和消费者多方协同治理机制；制定的临时性、过渡性监管规则和措施，在确保质量和安全的基础上，可以适当降低抽查频次。
义务和选项分句分别核对
-/
def check_72e00d8bb50e_27 : Rule :=
  ⟨⟨"市、区人民政府及其有关部门", .duty, "针对新技术、新产业、新业态、新模式的性质、特点，分类制定监管规则，建立政府、企业、协会以及资源提供者和消费者多方协同治理机制"⟩, ⟨"制定的临时性、过渡性监管规则和措施，在确保质量和安全的基础上，", .option, "适当降低抽查频次"⟩⟩
theorem rule_72e00d8bb50e_27 (a b : Evidence) :
    verified check_72e00d8bb50e_27.first a (review check_72e00d8bb50e_27 a b).1 ∧
    verified check_72e00d8bb50e_27.second b (review check_72e00d8bb50e_27 a b).2 :=
  verified_pair check_72e00d8bb50e_27 a b
example : tests check_72e00d8bb50e_27 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
