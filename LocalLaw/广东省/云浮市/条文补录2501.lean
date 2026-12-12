import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第二十三条（节选）　夜景照明和路灯照明等照明设施应当按照有关标准规范设置，
行动与明示依据核对
-/
def check_00aef399f7f7_23 : Rule := ⟨"夜景照明和路灯照明等照明设施", .reference, "按照有关标准", "规范设置"⟩
theorem rule_00aef399f7f7_23 (e : Evidence) :
    review check_00aef399f7f7_23 e = .met ↔ fulfilled check_00aef399f7f7_23 e :=
  met_iff check_00aef399f7f7_23 e
example : tests check_00aef399f7f7_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十四条（节选）　县（市、区）人民政府应当逐步组织实施对国道、高速公路、高铁沿线、省际廊道、风景名胜区内村庄的建筑风貌和外立面色调等的改造。
办理程度核对
-/
def check_598401ebae92_24 : Rule := ⟨"县（市、区）人民政府", .quality, "逐步", "组织实施对国道、高速公路、高铁沿线、省际廊道、风景名胜区内村庄的建筑风貌和外立面色调等的改造"⟩
theorem rule_598401ebae92_24 (e : Evidence) :
    review check_598401ebae92_24 e = .met ↔ fulfilled check_598401ebae92_24 e :=
  met_iff check_598401ebae92_24 e
example : tests check_598401ebae92_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十二条（节选）　县（市、区）人民政府环境卫生主管部门和生活垃圾分类投放管理责任人应当科学合理设置厨余垃圾收集点。
办理程度核对
-/
def check_00da94801d25_32 : Rule := ⟨"县（市、区）人民政府环境卫生主管部门和生活垃圾分类投放管理责任人", .quality, "科学合理", "设置厨余垃圾收集点"⟩
theorem rule_00da94801d25_32 (e : Evidence) :
    review check_00da94801d25_32 e = .met ↔ fulfilled check_00da94801d25_32 e :=
  met_iff check_00da94801d25_32 e
example : tests check_00da94801d25_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十二条（节选）　石材生产加工建设项目应当依法进行生态环境影响评价，
行动合法性核对
-/
def check_4f588c050059_12 : Rule := ⟨"石材生产加工建设项目", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_4f588c050059_12 (e : Evidence) :
    review check_4f588c050059_12 e = .met ↔ fulfilled check_4f588c050059_12 e :=
  met_iff check_4f588c050059_12 e
example : tests check_4f588c050059_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十六条（节选）　使用公共财政资金的建设项目应当优先使用符合建设项目需要的石材废物综合利用产品。
行动优先性核对
-/
def check_4f588c050059_16 : Rule := ⟨"使用公共财政资金的建设项目", .priority, "优先", "使用符合建设项目需要的石材废物综合利用产品"⟩
theorem rule_4f588c050059_16 (e : Evidence) :
    review check_4f588c050059_16 e = .met ↔ fulfilled check_4f588c050059_16 e :=
  met_iff check_4f588c050059_16 e
example : tests check_4f588c050059_16 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十一条（节选）　对在磨刀山遗址保护、管理、利用工作中做出突出贡献的单位和个人，市、郁南县人民政府以及有关部门应当依法给予表彰、奖励。
行动合法性核对
-/
def check_ff5339fdfd24_11 : Rule := ⟨"对在磨刀山遗址保护、管理、利用工作中做出突出贡献的单位和个人，市、郁南县人民政府以及有关部门", .lawful, "依法", "给予表彰、奖励"⟩
theorem rule_ff5339fdfd24_11 (e : Evidence) :
    review check_ff5339fdfd24_11 e = .met ↔ fulfilled check_ff5339fdfd24_11 e :=
  met_iff check_ff5339fdfd24_11 e
example : tests check_ff5339fdfd24_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
