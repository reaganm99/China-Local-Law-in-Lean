import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第五条（节选）　承担水利、湿地保护、环境保护、自然资源利用、建设、规划、农业、交通运输、城市管理执法、财政、发展改革、司法行政等职能的部门，应当按照各自职责做好城市湖泊保护的有关工作。
行动与明示依据核对
-/
def check_a29c84314523_5 : Rule := ⟨"承担水利、湿地保护、环境保护、自然资源利用、建设、规划、农业、交通运输、城市管理执法、财政、发展改革、司法行政等职能的部门，", .reference, "按照各自职责", "做好城市湖泊保护的有关工作"⟩
theorem rule_a29c84314523_5 (e : Evidence) :
    review check_a29c84314523_5 e = .met ↔ fulfilled check_a29c84314523_5 e :=
  met_iff check_a29c84314523_5 e
example : tests check_a29c84314523_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十一条（节选）　雨水、污水合流的地区应当限期进行雨水、污水分流改造。
行动时效性核对
-/
def check_a29c84314523_21 : Rule := ⟨"雨水、污水合流的地区", .timing, "限期", "进行雨水、污水分流改造"⟩
theorem rule_a29c84314523_21 (e : Evidence) :
    review check_a29c84314523_21 e = .met ↔ fulfilled check_a29c84314523_21 e :=
  met_iff check_a29c84314523_21 e
example : tests check_a29c84314523_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第七条（节选）　市人民代表大会常务委员会法制工作机构编制立法规划项目库和拟订年度立法计划，应当认真研究人大代表议案和建议，
办理程度核对
-/
def check_ea03e2b1a720_7 : Rule := ⟨"市人民代表大会常务委员会法制工作机构编制立法规划项目库和拟订年度立法计划，", .quality, "认真", "研究人大代表议案和建议"⟩
theorem rule_ea03e2b1a720_7 (e : Evidence) :
    review check_ea03e2b1a720_7 e = .met ↔ fulfilled check_ea03e2b1a720_7 e :=
  met_iff check_ea03e2b1a720_7 e
example : tests check_ea03e2b1a720_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
