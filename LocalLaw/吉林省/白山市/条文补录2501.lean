import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三十九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_443cceb2e3e1_39 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_443cceb2e3e1_39 (e : Evidence) :
    review check_443cceb2e3e1_39 e = .met ↔ fulfilled check_443cceb2e3e1_39 e :=
  met_iff check_443cceb2e3e1_39 e
example : tests check_443cceb2e3e1_39 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十八条（节选）　县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处应当依法对私搭乱建、乱堆乱放的行为进行整治。
行动合法性核对
-/
def check_1b4b68a579c9_18 : Rule := ⟨"县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处", .lawful, "依法", "对私搭乱建、乱堆乱放的行为进行整治"⟩
theorem rule_1b4b68a579c9_18 (e : Evidence) :
    review check_1b4b68a579c9_18 e = .met ↔ fulfilled check_1b4b68a579c9_18 e :=
  met_iff check_1b4b68a579c9_18 e
example : tests check_1b4b68a579c9_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位以及其他社会组织应当积极开展文明祭祀宣传，
办理程度核对
-/
def check_4dbe3a627dbe_6 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他社会组织", .quality, "积极", "开展文明祭祀宣传"⟩
theorem rule_4dbe3a627dbe_6 (e : Evidence) :
    review check_4dbe3a627dbe_6 e = .met ↔ fulfilled check_4dbe3a627dbe_6 e :=
  met_iff check_4dbe3a627dbe_6 e
example : tests check_4dbe3a627dbe_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第二十三条（节选）　各级人民政府及其有关部门、企业事业单位和其他社会组织应当积极开展瞻仰、缅怀杨靖宇将军活动，
办理程度核对
-/
def check_a37af1cb31b6_23 : Rule := ⟨"各级人民政府及其有关部门、企业事业单位和其他社会组织", .quality, "积极", "开展瞻仰、缅怀杨靖宇将军活动"⟩
theorem rule_a37af1cb31b6_23 (e : Evidence) :
    review check_a37af1cb31b6_23 e = .met ↔ fulfilled check_a37af1cb31b6_23 e :=
  met_iff check_a37af1cb31b6_23 e
example : tests check_a37af1cb31b6_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十五条（节选）　市、区人民政府作出涉及浑江流域水环境的重大行政决策，应当依法履行相关程序。
行动合法性核对
-/
def check_d69535dbb2d1_15 : Rule := ⟨"市、区人民政府作出涉及浑江流域水环境的重大行政决策，", .lawful, "依法", "履行相关程序"⟩
theorem rule_d69535dbb2d1_15 (e : Evidence) :
    review check_d69535dbb2d1_15 e = .met ↔ fulfilled check_d69535dbb2d1_15 e :=
  met_iff check_d69535dbb2d1_15 e
example : tests check_d69535dbb2d1_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十一条（节选）　施工图设计文件审查机构应当依法对海绵城市设计内容进行审查，
行动合法性核对
-/
def check_521d6bdf6a3e_11 : Rule := ⟨"施工图设计文件审查机构", .lawful, "依法", "对海绵城市设计内容进行审查"⟩
theorem rule_521d6bdf6a3e_11 (e : Evidence) :
    review check_521d6bdf6a3e_11 e = .met ↔ fulfilled check_521d6bdf6a3e_11 e :=
  met_iff check_521d6bdf6a3e_11 e
example : tests check_521d6bdf6a3e_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十二条（节选）　新城区（包括城市新区、各类园区、成片开发区）应当全面落实海绵城市建设要求。
办理程度核对
-/
def check_521d6bdf6a3e_12 : Rule := ⟨"新城区（包括城市新区、各类园区、成片开发区）", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_521d6bdf6a3e_12 (e : Evidence) :
    review check_521d6bdf6a3e_12 e = .met ↔ fulfilled check_521d6bdf6a3e_12 e :=
  met_iff check_521d6bdf6a3e_12 e
example : tests check_521d6bdf6a3e_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十条（节选）　市、县（市、区）人民政府应当积极创造条件，
办理程度核对
-/
def check_5aec7c0eed10_10 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "创造条件"⟩
theorem rule_5aec7c0eed10_10 (e : Evidence) :
    review check_5aec7c0eed10_10 e = .met ↔ fulfilled check_5aec7c0eed10_10 e :=
  met_iff check_5aec7c0eed10_10 e
example : tests check_5aec7c0eed10_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十条（节选）　市、县（市、区）人民政府应当依法采取有效措施保护土壤环境，
行动合法性核对
-/
def check_5aec7c0eed10_20 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "采取有效措施保护土壤环境"⟩
theorem rule_5aec7c0eed10_20 (e : Evidence) :
    review check_5aec7c0eed10_20 e = .met ↔ fulfilled check_5aec7c0eed10_20 e :=
  met_iff check_5aec7c0eed10_20 e
example : tests check_5aec7c0eed10_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
