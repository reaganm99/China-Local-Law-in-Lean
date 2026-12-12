import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当严格执行全国统一的市场准入负面清单制度，
办理程度核对
-/
def check_04431e27f7f3_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "严格", "执行全国统一的市场准入负面清单制度"⟩
theorem rule_04431e27f7f3_8 (e : Evidence) :
    review check_04431e27f7f3_8 e = .met ↔ fulfilled check_04431e27f7f3_8 e :=
  met_iff check_04431e27f7f3_8 e
example : tests check_04431e27f7f3_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十四条（节选）　市、县（市、区）人民政府应当严格落实节约集约用地制度，
办理程度核对
-/
def check_04431e27f7f3_14 : Rule := ⟨"市、县（市、区）人民政府", .quality, "严格", "落实节约集约用地制度"⟩
theorem rule_04431e27f7f3_14 (e : Evidence) :
    review check_04431e27f7f3_14 e = .met ↔ fulfilled check_04431e27f7f3_14 e :=
  met_iff check_04431e27f7f3_14 e
example : tests check_04431e27f7f3_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十九条（节选）　有关的市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_39c4f781ddd1_19 : Rule := ⟨"有关的市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_39c4f781ddd1_19 (e : Evidence) :
    review check_39c4f781ddd1_19 e = .met ↔ fulfilled check_39c4f781ddd1_19 e :=
  met_iff check_39c4f781ddd1_19 e
example : tests check_39c4f781ddd1_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第三十二条（节选）　广播、电视、报刊、网络等公共媒体应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_f9df0532b0de_32 : Rule := ⟨"广播、电视、报刊、网络等公共媒体", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_f9df0532b0de_32 (e : Evidence) :
    review check_f9df0532b0de_32 e = .met ↔ fulfilled check_f9df0532b0de_32 e :=
  met_iff check_f9df0532b0de_32 e
example : tests check_f9df0532b0de_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第九条（节选）　阳春砂生产者应当合理安排阳春砂生产，
办理程度核对
-/
def check_d2e7cee29fa4_9 : Rule := ⟨"阳春砂生产者", .quality, "合理", "安排阳春砂生产"⟩
theorem rule_d2e7cee29fa4_9 (e : Evidence) :
    review check_d2e7cee29fa4_9 e = .met ↔ fulfilled check_d2e7cee29fa4_9 e :=
  met_iff check_d2e7cee29fa4_9 e
example : tests check_d2e7cee29fa4_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第四条（节选）　石望铸钱遗址所在地的镇人民政府应当依法履行石望铸钱遗址保护职责。
行动合法性核对
-/
def check_e518e128b07e_4 : Rule := ⟨"石望铸钱遗址所在地的镇人民政府", .lawful, "依法", "履行石望铸钱遗址保护职责"⟩
theorem rule_e518e128b07e_4 (e : Evidence) :
    review check_e518e128b07e_4 e = .met ↔ fulfilled check_e518e128b07e_4 e :=
  met_iff check_e518e128b07e_4 e
example : tests check_e518e128b07e_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
