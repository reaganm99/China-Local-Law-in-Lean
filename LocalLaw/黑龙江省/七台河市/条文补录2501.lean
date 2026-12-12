import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十六条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当认真研究市人民代表大会代表提出的立法议案和意见、建议，
办理程度核对
-/
def check_d623301e6458_26 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .quality, "认真", "研究市人民代表大会代表提出的立法议案和意见、建议"⟩
theorem rule_d623301e6458_26 (e : Evidence) :
    review check_d623301e6458_26 e = .met ↔ fulfilled check_d623301e6458_26 e :=
  met_iff check_d623301e6458_26 e
example : tests check_d623301e6458_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十七条（节选）　市、县（区）人民政府应当根据污染减排和水质改善的需要开展工业污染防治、畜禽养殖污染防治、农业面源污染治理、生活污染防治、河道河岸综合治理等工作。
行动与明示依据核对
-/
def check_4f04aee2ba23_17 : Rule := ⟨"市、县（区）人民政府", .reference, "根据污染减排和水质改善的需要", "开展工业污染防治、畜禽养殖污染防治、农业面源污染治理、生活污染防治、河道河岸综合治理等工作"⟩
theorem rule_4f04aee2ba23_17 (e : Evidence) :
    review check_4f04aee2ba23_17 e = .met ↔ fulfilled check_4f04aee2ba23_17 e :=
  met_iff check_4f04aee2ba23_17 e
example : tests check_4f04aee2ba23_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十五条（节选）　限养区应当严格控制畜禽养殖总量，
办理程度核对
-/
def check_4f04aee2ba23_25 : Rule := ⟨"限养区", .quality, "严格", "控制畜禽养殖总量"⟩
theorem rule_4f04aee2ba23_25 (e : Evidence) :
    review check_4f04aee2ba23_25 e = .met ↔ fulfilled check_4f04aee2ba23_25 e :=
  met_iff check_4f04aee2ba23_25 e
example : tests check_4f04aee2ba23_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文节选
第九条（节选）　再生资源回收利用企业应当按照国家相关标准对上述废物进行回收利用，
行动与明示依据核对
-/
def check_a2e226b1d298_9 : Rule := ⟨"再生资源回收利用企业", .reference, "按照国家相关标准", "对上述废物进行回收利用"⟩
theorem rule_a2e226b1d298_9 (e : Evidence) :
    review check_a2e226b1d298_9 e = .met ↔ fulfilled check_a2e226b1d298_9 e :=
  met_iff check_a2e226b1d298_9 e
example : tests check_a2e226b1d298_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第九条（节选）　公园内新建、改建、扩建各类建（构）筑物应当依法办理相关手续，
行动合法性核对
-/
def check_8541475737e4_9 : Rule := ⟨"公园内新建、改建、扩建各类建（构）筑物", .lawful, "依法", "办理相关手续"⟩
theorem rule_8541475737e4_9 (e : Evidence) :
    review check_8541475737e4_9 e = .met ↔ fulfilled check_8541475737e4_9 e :=
  met_iff check_8541475737e4_9 e
example : tests check_8541475737e4_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十五条（节选）　建设单位应当按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_3394170469fc_15 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_3394170469fc_15 (e : Evidence) :
    review check_3394170469fc_15 e = .met ↔ fulfilled check_3394170469fc_15 e :=
  met_iff check_3394170469fc_15 e
example : tests check_3394170469fc_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
