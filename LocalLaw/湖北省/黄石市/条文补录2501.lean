import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十三条（节选）　专门委员会、市人民政府及其有关部门、有关团体、组织应当认真组织实施立法规划和立法计划。
办理程度核对
-/
def check_f063caa8ad81_13 : Rule := ⟨"专门委员会、市人民政府及其有关部门、有关团体、组织", .quality, "认真", "组织实施立法规划和立法计划"⟩
theorem rule_f063caa8ad81_13 (e : Evidence) :
    review check_f063caa8ad81_13 e = .met ↔ fulfilled check_f063caa8ad81_13 e :=
  met_iff check_f063caa8ad81_13 e
example : tests check_f063caa8ad81_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十四条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_f063caa8ad81_14 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_f063caa8ad81_14 (e : Evidence) :
    review check_f063caa8ad81_14 e = .met ↔ fulfilled check_f063caa8ad81_14 e :=
  met_iff check_f063caa8ad81_14 e
example : tests check_f063caa8ad81_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十七条（节选）　土地储备和土地供应应当合理保障商业网点建设用地需求。
办理程度核对
-/
def check_0b16ab7dc0c1_17 : Rule := ⟨"土地储备和土地供应", .quality, "合理", "保障商业网点建设用地需求"⟩
theorem rule_0b16ab7dc0c1_17 (e : Evidence) :
    review check_0b16ab7dc0c1_17 e = .met ↔ fulfilled check_0b16ab7dc0c1_17 e :=
  met_iff check_0b16ab7dc0c1_17 e
example : tests check_0b16ab7dc0c1_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十五条（节选）　房屋安全责任人、使用人应当合理使用房屋，
办理程度核对
-/
def check_706422380809_15 : Rule := ⟨"房屋安全责任人、使用人", .quality, "合理", "使用房屋"⟩
theorem rule_706422380809_15 (e : Evidence) :
    review check_706422380809_15 e = .met ↔ fulfilled check_706422380809_15 e :=
  met_iff check_706422380809_15 e
example : tests check_706422380809_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十条（节选）　监理单位应当按照法律、法规和工程建设强制性标准实施监理。
行动与明示依据核对
-/
def check_5f2d3d3fe0f5_20 : Rule := ⟨"监理单位", .reference, "按照法律、法规和工程建设强制性标准", "实施监理"⟩
theorem rule_5f2d3d3fe0f5_20 (e : Evidence) :
    review check_5f2d3d3fe0f5_20 e = .met ↔ fulfilled check_5f2d3d3fe0f5_20 e :=
  met_iff check_5f2d3d3fe0f5_20 e
example : tests check_5f2d3d3fe0f5_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第十四条（节选）　城市新区、成片开发区域应当按照海绵城市建设要求进行连片建设和全过程管控，
行动与明示依据核对
-/
def check_1dc2b558c1ff_14 : Rule := ⟨"城市新区、成片开发区域", .reference, "按照海绵城市建设要求", "进行连片建设和全过程管控"⟩
theorem rule_1dc2b558c1ff_14 (e : Evidence) :
    review check_1dc2b558c1ff_14 e = .met ↔ fulfilled check_1dc2b558c1ff_14 e :=
  met_iff check_1dc2b558c1ff_14 e
example : tests check_1dc2b558c1ff_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第五条（节选）　乡镇人民政府、街道办事处等应当依法做好本辖区内饮用水水源地保护工作，
行动合法性核对
-/
def check_915e26d67ffc_5 : Rule := ⟨"乡镇人民政府、街道办事处等", .lawful, "依法", "做好本辖区内饮用水水源地保护工作"⟩
theorem rule_915e26d67ffc_5 (e : Evidence) :
    review check_915e26d67ffc_5 e = .met ↔ fulfilled check_915e26d67ffc_5 e :=
  met_iff check_915e26d67ffc_5 e
example : tests check_915e26d67ffc_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
