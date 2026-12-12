import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第六条（节选）　本市各级人民政府应当依法组织编制和完善乡镇国土空间规划和村庄规划，
行动合法性核对
-/
def check_60a7b5b6846c_6 : Rule := ⟨"本市各级人民政府", .lawful, "依法", "组织编制和完善乡镇国土空间规划和村庄规划"⟩
theorem rule_60a7b5b6846c_6 (e : Evidence) :
    review check_60a7b5b6846c_6 e = .met ↔ fulfilled check_60a7b5b6846c_6 e :=
  met_iff check_60a7b5b6846c_6 e
example : tests check_60a7b5b6846c_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_bb2df585d2b3_9 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_bb2df585d2b3_9 (e : Evidence) :
    review check_bb2df585d2b3_9 e = .met ↔ fulfilled check_bb2df585d2b3_9 e :=
  met_iff check_bb2df585d2b3_9 e
example : tests check_bb2df585d2b3_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第八条（节选）　产生生活垃圾的单位和个人应当按规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_e5618af11904_8 : Rule := ⟨"产生生活垃圾的单位和个人", .reference, "按规定", "缴纳生活垃圾处理费"⟩
theorem rule_e5618af11904_8 (e : Evidence) :
    review check_e5618af11904_8 e = .met ↔ fulfilled check_e5618af11904_8 e :=
  met_iff check_e5618af11904_8 e
example : tests check_e5618af11904_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照有关标准建设生活垃圾终端处置设施、生活垃圾中转站，
行动与明示依据核对
-/
def check_e5618af11904_10 : Rule := ⟨"市、县（市、区）人民政府", .reference, "按照有关标准", "建设生活垃圾终端处置设施、生活垃圾中转站"⟩
theorem rule_e5618af11904_10 (e : Evidence) :
    review check_e5618af11904_10 e = .met ↔ fulfilled check_e5618af11904_10 e :=
  met_iff check_e5618af11904_10 e
example : tests check_e5618af11904_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第七条（节选）　城市建成区主要道路两侧应当合理设置电动自行车停放、充电场所。
办理程度核对
-/
def check_eac6d953b157_7 : Rule := ⟨"城市建成区主要道路两侧", .quality, "合理", "设置电动自行车停放、充电场所"⟩
theorem rule_eac6d953b157_7 (e : Evidence) :
    review check_eac6d953b157_7 e = .met ↔ fulfilled check_eac6d953b157_7 e :=
  met_iff check_eac6d953b157_7 e
example : tests check_eac6d953b157_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第十二条（节选）　对在网格化服务管理工作中做出突出贡献的网格员，市、县（市、区）应当按规定给予表彰奖励。
行动与明示依据核对
-/
def check_1fbc785466e6_12 : Rule := ⟨"对在网格化服务管理工作中做出突出贡献的网格员，市、县（市、区）", .reference, "按规定", "给予表彰奖励"⟩
theorem rule_1fbc785466e6_12 (e : Evidence) :
    review check_1fbc785466e6_12 e = .met ↔ fulfilled check_1fbc785466e6_12 e :=
  met_iff check_1fbc785466e6_12 e
example : tests check_1fbc785466e6_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
