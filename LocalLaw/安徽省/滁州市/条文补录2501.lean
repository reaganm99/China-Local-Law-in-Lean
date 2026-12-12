import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十八条（节选）　工作结束后，应当按照规定提交考古发掘报告和出土文物清单，
行动与明示依据核对
-/
def check_71b5291fa827_18 : Rule := ⟨"工作结束后，", .reference, "按照规定", "提交考古发掘报告和出土文物清单"⟩
theorem rule_71b5291fa827_18 (e : Evidence) :
    review check_71b5291fa827_18 e = .met ↔ fulfilled check_71b5291fa827_18 e :=
  met_iff check_71b5291fa827_18 e
example : tests check_71b5291fa827_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十二条（节选）　制定涉及市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等市场主体经济活动的政策措施，应当依法进行合法性审查、公平竞争审查等专项审查。
行动合法性核对
-/
def check_3a4a2cfe2c46_42 : Rule := ⟨"制定涉及市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等市场主体经济活动的政策措施，", .lawful, "依法", "进行合法性审查、公平竞争审查等专项审查"⟩
theorem rule_3a4a2cfe2c46_42 (e : Evidence) :
    review check_3a4a2cfe2c46_42 e = .met ↔ fulfilled check_3a4a2cfe2c46_42 e :=
  met_iff check_3a4a2cfe2c46_42 e
example : tests check_3a4a2cfe2c46_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第八条（节选）　绿地系统规划应当充分利用原有的地形、地貌、山体、水体、植被和历史文化遗址等自然和人文条件，
办理程度核对
-/
def check_49cd2bc0ffd3_8 : Rule := ⟨"绿地系统规划", .quality, "充分", "利用原有的地形、地貌、山体、水体、植被和历史文化遗址等自然和人文条件"⟩
theorem rule_49cd2bc0ffd3_8 (e : Evidence) :
    review check_49cd2bc0ffd3_8 e = .met ↔ fulfilled check_49cd2bc0ffd3_8 e :=
  met_iff check_49cd2bc0ffd3_8 e
example : tests check_49cd2bc0ffd3_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十五条（节选）　城市绿化应当优先选用乡土适生树种，
行动优先性核对
-/
def check_49cd2bc0ffd3_15 : Rule := ⟨"城市绿化", .priority, "优先", "选用乡土适生树种"⟩
theorem rule_49cd2bc0ffd3_15 (e : Evidence) :
    review check_49cd2bc0ffd3_15 e = .met ↔ fulfilled check_49cd2bc0ffd3_15 e :=
  met_iff check_49cd2bc0ffd3_15 e
example : tests check_49cd2bc0ffd3_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十三条（节选）　市、县、区人民政府卫生部门应当依法加强饮用水水质卫生监测和卫生监督管理，
行动合法性核对
-/
def check_ce9b5e1b2b82_23 : Rule := ⟨"市、县、区人民政府卫生部门", .lawful, "依法", "加强饮用水水质卫生监测和卫生监督管理"⟩
theorem rule_ce9b5e1b2b82_23 (e : Evidence) :
    review check_ce9b5e1b2b82_23 e = .met ↔ fulfilled check_ce9b5e1b2b82_23 e :=
  met_iff check_ce9b5e1b2b82_23 e
example : tests check_ce9b5e1b2b82_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体以及其他组织和公民，应当积极参与文明行为促进工作，
办理程度核对
-/
def check_1b32cbeff3d9_7 : Rule := ⟨"国家机关、企业事业单位、社会团体以及其他组织和公民，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_1b32cbeff3d9_7 (e : Evidence) :
    review check_1b32cbeff3d9_7 e = .met ↔ fulfilled check_1b32cbeff3d9_7 e :=
  met_iff check_1b32cbeff3d9_7 e
example : tests check_1b32cbeff3d9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二十一条（节选）　风景名胜区管理机构应当依法建立健全风景名胜资源保护的各项管理制度；
行动合法性核对
-/
def check_a247c38206bb_21 : Rule := ⟨"风景名胜区管理机构", .lawful, "依法", "建立健全风景名胜资源保护的各项管理制度"⟩
theorem rule_a247c38206bb_21 (e : Evidence) :
    review check_a247c38206bb_21 e = .met ↔ fulfilled check_a247c38206bb_21 e :=
  met_iff check_a247c38206bb_21 e
example : tests check_a247c38206bb_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
