import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十六条（节选）　城市管理主管部门应当会同属地乡（镇）人民政府、街道办事处建立户外广告设施和招牌定期巡查制度，也可以委托具有法定资质的专业机构进行安全检测。
义务和选项分句分别核对
-/
def check_67704c2485db_36 : Rule :=
  ⟨⟨"城市管理主管部门", .duty, "会同属地乡（镇）人民政府、街道办事处建立户外广告设施和招牌定期巡查制度"⟩, ⟨"也", .option, "委托具有法定资质的专业机构进行安全检测"⟩⟩
theorem rule_67704c2485db_36 (a b : Evidence) :
    verified check_67704c2485db_36.first a (review check_67704c2485db_36 a b).1 ∧
    verified check_67704c2485db_36.second b (review check_67704c2485db_36 a b).2 :=
  verified_pair check_67704c2485db_36 a b
example : tests check_67704c2485db_36 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
