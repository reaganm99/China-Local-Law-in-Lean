import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第八条（节选）　政府性资金投资建设的城市环境卫生、市政工程、园林绿化等基础设施项目应当优先使用建筑垃圾综合利用产品。
行动优先性核对
-/
def check_7f7b2673f39b_8 : Rule := ⟨"政府性资金投资建设的城市环境卫生、市政工程、园林绿化等基础设施项目", .priority, "优先", "使用建筑垃圾综合利用产品"⟩
theorem rule_7f7b2673f39b_8 (e : Evidence) :
    review check_7f7b2673f39b_8 e = .met ↔ fulfilled check_7f7b2673f39b_8 e :=
  met_iff check_7f7b2673f39b_8 e
example : tests check_7f7b2673f39b_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_95b01c94bf01_13 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_95b01c94bf01_13 (e : Evidence) :
    review check_95b01c94bf01_13 e = .met ↔ fulfilled check_95b01c94bf01_13 e :=
  met_iff check_95b01c94bf01_13 e
example : tests check_95b01c94bf01_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十二条（节选）　龙峡山保护范围内的利用活动应当充分考虑龙峡山的生态环境承载能力，
办理程度核对
-/
def check_775a4520fdea_12 : Rule := ⟨"龙峡山保护范围内的利用活动", .quality, "充分", "考虑龙峡山的生态环境承载能力"⟩
theorem rule_775a4520fdea_12 (e : Evidence) :
    review check_775a4520fdea_12 e = .met ↔ fulfilled check_775a4520fdea_12 e :=
  met_iff check_775a4520fdea_12 e
example : tests check_775a4520fdea_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
