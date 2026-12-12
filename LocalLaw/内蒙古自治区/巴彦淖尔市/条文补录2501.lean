import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十二条（节选）　市、旗县区人民政府应当严格执行新建矿山准入标准，
办理程度核对
-/
def check_48e279dddc45_22 : Rule := ⟨"市、旗县区人民政府", .quality, "严格", "执行新建矿山准入标准"⟩
theorem rule_48e279dddc45_22 (e : Evidence) :
    review check_48e279dddc45_22 e = .met ↔ fulfilled check_48e279dddc45_22 e :=
  met_iff check_48e279dddc45_22 e
example : tests check_48e279dddc45_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第八条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_d40e41838301_8 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_d40e41838301_8 (e : Evidence) :
    review check_d40e41838301_8 e = .met ↔ fulfilled check_d40e41838301_8 e :=
  met_iff check_d40e41838301_8 e
example : tests check_d40e41838301_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十三条（节选）　常务委员会有关工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_d40e41838301_13 : Rule := ⟨"常务委员会有关工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_d40e41838301_13 (e : Evidence) :
    review check_d40e41838301_13 e = .met ↔ fulfilled check_d40e41838301_13 e :=
  met_iff check_d40e41838301_13 e
example : tests check_d40e41838301_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十条（节选）　市、旗县区人民政府应当合理确定灌溉发展规模及布局，
办理程度核对
-/
def check_9230279037de_10 : Rule := ⟨"市、旗县区人民政府", .quality, "合理", "确定灌溉发展规模及布局"⟩
theorem rule_9230279037de_10 (e : Evidence) :
    review check_9230279037de_10 e = .met ↔ fulfilled check_9230279037de_10 e :=
  met_iff check_9230279037de_10 e
example : tests check_9230279037de_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第十四条（节选）　公共汽电车客运线路站点应当按照统一标准设置线路站牌。
行动与明示依据核对
-/
def check_b15b544c0e05_14 : Rule := ⟨"公共汽电车客运线路站点", .reference, "按照统一标准", "设置线路站牌"⟩
theorem rule_b15b544c0e05_14 (e : Evidence) :
    review check_b15b544c0e05_14 e = .met ↔ fulfilled check_b15b544c0e05_14 e :=
  met_iff check_b15b544c0e05_14 e
example : tests check_b15b544c0e05_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第三十条（节选）　城市公共厕所应当按照公厕管理标准进行维护、保洁，
行动与明示依据核对
-/
def check_08783636acd4_30 : Rule := ⟨"城市公共厕所", .reference, "按照公厕管理标准", "进行维护、保洁"⟩
theorem rule_08783636acd4_30 (e : Evidence) :
    review check_08783636acd4_30 e = .met ↔ fulfilled check_08783636acd4_30 e :=
  met_iff check_08783636acd4_30 e
example : tests check_08783636acd4_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十一条（节选）　灌溉用水单位和个人应当按照规定缴纳水费。
行动与明示依据核对
-/
def check_846b11b91c01_11 : Rule := ⟨"灌溉用水单位和个人", .reference, "按照规定", "缴纳水费"⟩
theorem rule_846b11b91c01_11 (e : Evidence) :
    review check_846b11b91c01_11 e = .met ↔ fulfilled check_846b11b91c01_11 e :=
  met_iff check_846b11b91c01_11 e
example : tests check_846b11b91c01_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十七条（节选）　灌区水利工程管护推行管养分离，应当逐步实行专业化、物业化、社会化及自主管理等多种形式，
办理程度核对
-/
def check_846b11b91c01_17 : Rule := ⟨"灌区水利工程管护推行管养分离，", .quality, "逐步", "实行专业化、物业化、社会化及自主管理等多种形式"⟩
theorem rule_846b11b91c01_17 (e : Evidence) :
    review check_846b11b91c01_17 e = .met ↔ fulfilled check_846b11b91c01_17 e :=
  met_iff check_846b11b91c01_17 e
example : tests check_846b11b91c01_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十条（节选）　市、旗县区人民政府应当优先安排饮用水水源保护区环境综合整治项目，
行动优先性核对
-/
def check_53f7e8d3f7b3_20 : Rule := ⟨"市、旗县区人民政府", .priority, "优先", "安排饮用水水源保护区环境综合整治项目"⟩
theorem rule_53f7e8d3f7b3_20 (e : Evidence) :
    review check_53f7e8d3f7b3_20 e = .met ↔ fulfilled check_53f7e8d3f7b3_20 e :=
  met_iff check_53f7e8d3f7b3_20 e
example : tests check_53f7e8d3f7b3_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
