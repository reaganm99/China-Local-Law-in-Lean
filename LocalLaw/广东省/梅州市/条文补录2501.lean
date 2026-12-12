import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十九条（节选）　市、县、镇级人民政府及有关部门应当依法运用大数据等技术手段，
行动合法性核对
-/
def check_0d0b2a2cfba9_29 : Rule := ⟨"市、县、镇级人民政府及有关部门", .lawful, "依法", "运用大数据等技术手段"⟩
theorem rule_0d0b2a2cfba9_29 (e : Evidence) :
    review check_0d0b2a2cfba9_29 e = .met ↔ fulfilled check_0d0b2a2cfba9_29 e :=
  met_iff check_0d0b2a2cfba9_29 e
example : tests check_0d0b2a2cfba9_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十一条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构应当提前参与地方性法规草案的起草工作；
行动时效性核对
-/
def check_91a94061c1d1_21 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关工作机构", .timing, "提前", "参与地方性法规草案的起草工作"⟩
theorem rule_91a94061c1d1_21 (e : Evidence) :
    review check_91a94061c1d1_21 e = .met ↔ fulfilled check_91a94061c1d1_21 e :=
  met_iff check_91a94061c1d1_21 e
example : tests check_91a94061c1d1_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十四条（节选）　对无民事行为能力人和限制民事行为能力人负有监护责任的组织和个人，应当依法履行监护职责，
行动合法性核对
-/
def check_5a80f99b64eb_24 : Rule := ⟨"对无民事行为能力人和限制民事行为能力人负有监护责任的组织和个人，", .lawful, "依法", "履行监护职责"⟩
theorem rule_5a80f99b64eb_24 (e : Evidence) :
    review check_5a80f99b64eb_24 e = .met ↔ fulfilled check_5a80f99b64eb_24 e :=
  met_iff check_5a80f99b64eb_24 e
example : tests check_5a80f99b64eb_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十七条（节选）　在通航河道采砂的，还应当按规定设置临时施工助航标志。
行动与明示依据核对
-/
def check_bb723ed03acb_17 : Rule := ⟨"在通航河道采砂的，还", .reference, "按规定", "设置临时施工助航标志"⟩
theorem rule_bb723ed03acb_17 (e : Evidence) :
    review check_bb723ed03acb_17 e = .met ↔ fulfilled check_bb723ed03acb_17 e :=
  met_iff check_bb723ed03acb_17 e
example : tests check_bb723ed03acb_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
