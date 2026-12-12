import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十四条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_d308f6e77b95_14 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_d308f6e77b95_14 (e : Evidence) :
    review check_d308f6e77b95_14 e = .met ↔ fulfilled check_d308f6e77b95_14 e :=
  met_iff check_d308f6e77b95_14 e
example : tests check_d308f6e77b95_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十条（节选）　公园和广场地下空间的公益性开发利用应当合理利用土地资源，
办理程度核对
-/
def check_eabaa9c45c24_10 : Rule := ⟨"公园和广场地下空间的公益性开发利用", .quality, "合理", "利用土地资源"⟩
theorem rule_eabaa9c45c24_10 (e : Evidence) :
    review check_eabaa9c45c24_10 e = .met ↔ fulfilled check_eabaa9c45c24_10 e :=
  met_iff check_eabaa9c45c24_10 e
example : tests check_eabaa9c45c24_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十四条（节选）　市、县（市、区）人民政府应当积极推进煤改气、煤改电工作，
办理程度核对
-/
def check_ccb20c851112_14 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "推进煤改气、煤改电工作"⟩
theorem rule_ccb20c851112_14 (e : Evidence) :
    review check_ccb20c851112_14 e = .met ↔ fulfilled check_ccb20c851112_14 e :=
  met_iff check_ccb20c851112_14 e
example : tests check_ccb20c851112_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第六条（节选）　单位和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_6158e2e1cca6_6 : Rule := ⟨"单位和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_6158e2e1cca6_6 (e : Evidence) :
    review check_6158e2e1cca6_6 e = .met ↔ fulfilled check_6158e2e1cca6_6 e :=
  met_iff check_6158e2e1cca6_6 e
example : tests check_6158e2e1cca6_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十一条（节选）　市、县（市、区）人民政府环境保护、国土资源、水利、住房城乡建设、公用事业、规划、卫生计生、交通运输、农业、林业等部门应当按照各自职责对集中式饮用水水源保护区进行巡查，
行动与明示依据核对
-/
def check_b01c60b5529a_31 : Rule := ⟨"市、县（市、区）人民政府环境保护、国土资源、水利、住房城乡建设、公用事业、规划、卫生计生、交通运输、农业、林业等部门", .reference, "按照各自职责", "对集中式饮用水水源保护区进行巡查"⟩
theorem rule_b01c60b5529a_31 (e : Evidence) :
    review check_b01c60b5529a_31 e = .met ↔ fulfilled check_b01c60b5529a_31 e :=
  met_iff check_b01c60b5529a_31 e
example : tests check_b01c60b5529a_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
