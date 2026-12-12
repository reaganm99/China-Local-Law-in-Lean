import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_a4f0c10d137c_41 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_a4f0c10d137c_41 (e : Evidence) :
    review check_a4f0c10d137c_41 e = .met ↔ fulfilled check_a4f0c10d137c_41 e :=
  met_iff check_a4f0c10d137c_41 e
example : tests check_a4f0c10d137c_41 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第十二条（节选）　村民住房建设应当充分利用原有宅基地、空闲地、荒地和其他未利用地。
办理程度核对
-/
def check_52d8074c8eb8_12 : Rule := ⟨"村民住房建设", .quality, "充分", "利用原有宅基地、空闲地、荒地和其他未利用地"⟩
theorem rule_52d8074c8eb8_12 (e : Evidence) :
    review check_52d8074c8eb8_12 e = .met ↔ fulfilled check_52d8074c8eb8_12 e :=
  met_iff check_52d8074c8eb8_12 e
example : tests check_52d8074c8eb8_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十九条（节选）　历史文化名城人民政府和历史文化名镇、名村所在地县（市、区）人民政府应当按照保护规划要求建设和改善道路、水电、排污、消防等基础设施，
行动与明示依据核对
-/
def check_4b5aa0d8d87f_29 : Rule := ⟨"历史文化名城人民政府和历史文化名镇、名村所在地县（市、区）人民政府", .reference, "按照保护规划要求", "建设和改善道路、水电、排污、消防等基础设施"⟩
theorem rule_4b5aa0d8d87f_29 (e : Evidence) :
    review check_4b5aa0d8d87f_29 e = .met ↔ fulfilled check_4b5aa0d8d87f_29 e :=
  met_iff check_4b5aa0d8d87f_29 e
example : tests check_4b5aa0d8d87f_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第六条（节选）　国家机关、社会团体、企事业单位和其他组织应当按照职能职责履行文明行为促进义务，
行动与明示依据核对
-/
def check_d2315485ce1c_6 : Rule := ⟨"国家机关、社会团体、企事业单位和其他组织", .reference, "按照职能职责", "履行文明行为促进义务"⟩
theorem rule_d2315485ce1c_6 (e : Evidence) :
    review check_d2315485ce1c_6 e = .met ↔ fulfilled check_d2315485ce1c_6 e :=
  met_iff check_d2315485ce1c_6 e
example : tests check_d2315485ce1c_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十九条（节选）　利用苏仙岭―万华岩风景名胜区风景名胜资源从事经营活动的经营者，应当按规定缴纳风景名胜资源有偿使用费。
行动与明示依据核对
-/
def check_2e11101802d3_29 : Rule := ⟨"利用苏仙岭―万华岩风景名胜区风景名胜资源从事经营活动的经营者，", .reference, "按规定", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_2e11101802d3_29 (e : Evidence) :
    review check_2e11101802d3_29 e = .met ↔ fulfilled check_2e11101802d3_29 e :=
  met_iff check_2e11101802d3_29 e
example : tests check_2e11101802d3_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
