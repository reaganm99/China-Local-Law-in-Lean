import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十四条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_94b268257578_14 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_94b268257578_14 (e : Evidence) :
    review check_94b268257578_14 e = .met ↔ fulfilled check_94b268257578_14 e :=
  met_iff check_94b268257578_14 e
example : tests check_94b268257578_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十二条（节选）　建设单位应当按照停车场设计方案组织施工，
行动与明示依据核对
-/
def check_eda5b6702c72_12 : Rule := ⟨"建设单位", .reference, "按照停车场设计方案", "组织施工"⟩
theorem rule_eda5b6702c72_12 (e : Evidence) :
    review check_eda5b6702c72_12 e = .met ↔ fulfilled check_eda5b6702c72_12 e :=
  met_iff check_eda5b6702c72_12 e
example : tests check_eda5b6702c72_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十八条（节选）　从事车辆修理、洗车、材料加工等经营活动的，经营场所应当按照规定配备污水、污泥处理设施及垃圾收集容器，
行动与明示依据核对
-/
def check_43dd72750018_28 : Rule := ⟨"从事车辆修理、洗车、材料加工等经营活动的，经营场所", .reference, "按照规定", "配备污水、污泥处理设施及垃圾收集容器"⟩
theorem rule_43dd72750018_28 (e : Evidence) :
    review check_43dd72750018_28 e = .met ↔ fulfilled check_43dd72750018_28 e :=
  met_iff check_43dd72750018_28 e
example : tests check_43dd72750018_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十四条（节选）　市、县（市、区）人民政府水行政主管部门应当依法组织编制府澴河流域河道采砂规划，
行动合法性核对
-/
def check_8876d6ab3c17_14 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .lawful, "依法", "组织编制府澴河流域河道采砂规划"⟩
theorem rule_8876d6ab3c17_14 (e : Evidence) :
    review check_8876d6ab3c17_14 e = .met ↔ fulfilled check_8876d6ab3c17_14 e :=
  met_iff check_8876d6ab3c17_14 e
example : tests check_8876d6ab3c17_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十九条（节选）　市人民政府及其有关部门在编制涉及府澴河流域保护的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_8876d6ab3c17_39 : Rule := ⟨"市人民政府及其有关部门在编制涉及府澴河流域保护的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_8876d6ab3c17_39 (e : Evidence) :
    review check_8876d6ab3c17_39 e = .met ↔ fulfilled check_8876d6ab3c17_39 e :=
  met_iff check_8876d6ab3c17_39 e
example : tests check_8876d6ab3c17_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十二条（节选）　设计单位应当依照有关法律、法规以及工程建设强制性标准进行专项设计，
行动与明示依据核对
-/
def check_20238084f8b0_12 : Rule := ⟨"设计单位", .reference, "依照有关法律、法规以及工程建设强制性标准", "进行专项设计"⟩
theorem rule_20238084f8b0_12 (e : Evidence) :
    review check_20238084f8b0_12 e = .met ↔ fulfilled check_20238084f8b0_12 e :=
  met_iff check_20238084f8b0_12 e
example : tests check_20238084f8b0_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第十二条（节选）　城市新建区域应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_f565945dc484_12 : Rule := ⟨"城市新建区域", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_f565945dc484_12 (e : Evidence) :
    review check_f565945dc484_12 e = .met ↔ fulfilled check_f565945dc484_12 e :=
  met_iff check_f565945dc484_12 e
example : tests check_f565945dc484_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第七条（节选）　市、县（市、区）人民政府有关部门应当充分利用广播、电视、报刊、网络等媒体加强孝感麻糖米酒文化的宣传推广，
办理程度核对
-/
def check_7a7881f19f3e_7 : Rule := ⟨"市、县（市、区）人民政府有关部门", .quality, "充分", "利用广播、电视、报刊、网络等媒体加强孝感麻糖米酒文化的宣传推广"⟩
theorem rule_7a7881f19f3e_7 (e : Evidence) :
    review check_7a7881f19f3e_7 e = .met ↔ fulfilled check_7a7881f19f3e_7 e :=
  met_iff check_7a7881f19f3e_7 e
example : tests check_7a7881f19f3e_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
