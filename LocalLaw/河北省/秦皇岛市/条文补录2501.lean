import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第七条（节选）　立法规划、年度立法计划应当合理安排立法项目，
办理程度核对
-/
def check_cc8a510eee99_7 : Rule := ⟨"立法规划、年度立法计划", .quality, "合理", "安排立法项目"⟩
theorem rule_cc8a510eee99_7 (e : Evidence) :
    review check_cc8a510eee99_7 e = .met ↔ fulfilled check_cc8a510eee99_7 e :=
  met_iff check_cc8a510eee99_7 e
example : tests check_cc8a510eee99_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_cc8a510eee99_15 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_cc8a510eee99_15 (e : Evidence) :
    review check_cc8a510eee99_15 e = .met ↔ fulfilled check_cc8a510eee99_15 e :=
  met_iff check_cc8a510eee99_15 e
example : tests check_cc8a510eee99_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十二条（节选）　市、县级人民政府应当积极推进收集、处理初期雨水，
办理程度核对
-/
def check_fad214dbd945_12 : Rule := ⟨"市、县级人民政府", .quality, "积极", "推进收集、处理初期雨水"⟩
theorem rule_fad214dbd945_12 (e : Evidence) :
    review check_fad214dbd945_12 e = .met ↔ fulfilled check_fad214dbd945_12 e :=
  met_iff check_fad214dbd945_12 e
example : tests check_fad214dbd945_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第三条（节选）　古城保护应当严格遵守《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律法规规定。
办理程度核对
-/
def check_0dc296fb761a_3 : Rule := ⟨"古城保护", .quality, "严格", "遵守《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律法规规定"⟩
theorem rule_0dc296fb761a_3 (e : Evidence) :
    review check_0dc296fb761a_3 e = .met ↔ fulfilled check_0dc296fb761a_3 e :=
  met_iff check_0dc296fb761a_3 e
example : tests check_0dc296fb761a_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十一条（节选）　城市雕塑和街景小品应当规范设置、内容健康，
办理程度核对
-/
def check_8187ee855d7d_11 : Rule := ⟨"城市雕塑和街景小品", .quality, "规范", "设置、内容健康"⟩
theorem rule_8187ee855d7d_11 (e : Evidence) :
    review check_8187ee855d7d_11 e = .met ↔ fulfilled check_8187ee855d7d_11 e :=
  met_iff check_8187ee855d7d_11 e
example : tests check_8187ee855d7d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十九条（节选）　市、县（区）人民政府以及有关部门应当妥善处理电力设施建设和保护与其他设施建设和保护之间的关系，
办理程度核对
-/
def check_c52397c7c526_19 : Rule := ⟨"市、县（区）人民政府以及有关部门", .quality, "妥善", "处理电力设施建设和保护与其他设施建设和保护之间的关系"⟩
theorem rule_c52397c7c526_19 (e : Evidence) :
    review check_c52397c7c526_19 e = .met ↔ fulfilled check_c52397c7c526_19 e :=
  met_iff check_c52397c7c526_19 e
example : tests check_c52397c7c526_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十二条（节选）　在饮用水水源保护区和准保护区内，应当严格落实水污染防治法律、法规关于水体污染防治的有关规定。
办理程度核对
-/
def check_52659eff2075_22 : Rule := ⟨"在饮用水水源保护区和准保护区内，", .quality, "严格", "落实水污染防治法律、法规关于水体污染防治的有关规定"⟩
theorem rule_52659eff2075_22 (e : Evidence) :
    review check_52659eff2075_22 e = .met ↔ fulfilled check_52659eff2075_22 e :=
  met_iff check_52659eff2075_22 e
example : tests check_52659eff2075_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
