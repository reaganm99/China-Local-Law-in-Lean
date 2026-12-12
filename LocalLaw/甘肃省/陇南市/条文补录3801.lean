import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十二条（节选）　人口集中或者相对集中的村庄，因地制宜采取集中式或者相对集中式处理模式，处理后的水质应当符合国家和省市规定的排污标准；
符合要求核对
-/
def check_f6fb202c9c35_12 : Rule := ⟨"人口集中或者相对集中的村庄，因地制宜采取集中式或者相对集中式处理模式，处理后的水质", none, .matchRule, "国家和省市规定的排污标准",
    "国家和省市规定的排污标准", [], none⟩
theorem rule_f6fb202c9c35_12 (e : Evidence) :
    review check_f6fb202c9c35_12 e = .unmet ↔ gap check_f6fb202c9c35_12 e :=
  gap_iff check_f6fb202c9c35_12 e
example : tests check_f6fb202c9c35_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第四条（节选）　停车场的规划与建设、服务与管理应当坚持政府主导、统筹规划、建管并重、分类施策、各方参与、方便群众的原则。
原则适用核对
-/
def check_0eab1c420efe_4 : Rule := ⟨"停车场的规划与建设、服务与管理", none, .principle, "政府主导、统筹规划、建管并重、分类施策、各方参与、方便群众的原则",
    "政府主导、统筹规划、建管并重、分类施策、各方参与、方便群众的原则", [], none⟩
theorem rule_0eab1c420efe_4 (e : Evidence) :
    review check_0eab1c420efe_4 e = .unmet ↔ gap check_0eab1c420efe_4 e :=
  gap_iff check_0eab1c420efe_4 e
example : tests check_0eab1c420efe_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第三条（节选）　南北两山绿化应当遵循生态优先、科学规划、政府主导、社会参与、综合建设、建管并重的原则。
原则适用核对
-/
def check_2147d27e730c_3 : Rule := ⟨"南北两山绿化", none, .principle, "生态优先、科学规划、政府主导、社会参与、综合建设、建管并重的原则",
    "生态优先、科学规划、政府主导、社会参与、综合建设、建管并重的原则", [], none⟩
theorem rule_2147d27e730c_3 (e : Evidence) :
    review check_2147d27e730c_3 e = .unmet ↔ gap check_2147d27e730c_3 e :=
  gap_iff check_2147d27e730c_3 e
example : tests check_2147d27e730c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
