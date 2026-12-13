import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四十六条（节选）　本条例所称城市绿地，是指已建成和在建的绿地，以及城市规划确定的绿地，包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地。
地方文件明列术语与完整释义
-/
def check_51c709f4ad2e_46 : Rule :=
  ⟨"城市绿地", "已建成和在建的绿地，以及城市规划确定的绿地，包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地"⟩
theorem rule_51c709f4ad2e_46 (e : Review) :
    assess check_51c709f4ad2e_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51c709f4ad2e_46.term = .yes ∧
      ((e.description check_51c709f4ad2e_46.meaning = .yes ∧ e.usage check_51c709f4ad2e_46.term = .no) ∨
       (e.description check_51c709f4ad2e_46.meaning = .no ∧ e.usage check_51c709f4ad2e_46.term = .yes)) :=
  conflict_iff check_51c709f4ad2e_46 e
example : tests check_51c709f4ad2e_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四十七条（节选）　本条例所称的园林绿化工程，是指新建、改建、扩建公园绿地、防护绿地、广场用地、附属绿地、区域绿地，以及对城市生态和景观影响较大建设项目的配套绿化，主要包括园林绿化植物栽植、地形整理、园林设备安装以及建筑面积三百平方米以下单层配套建筑、小品、花坛、园路、水系、驳岸、喷泉、假山、雕塑、绿地广场、园林景观桥梁等施工。
地方文件明列术语与完整释义
-/
def check_51c709f4ad2e_47 : Rule :=
  ⟨"园林绿化工程", "新建、改建、扩建公园绿地、防护绿地、广场用地、附属绿地、区域绿地，以及对城市生态和景观影响较大建设项目的配套绿化，主要包括园林绿化植物栽植、地形整理、园林设备安装以及建筑面积三百平方米以下单层配套建筑、小品、花坛、园路、水系、驳岸、喷泉、假山、雕塑、绿地广场、园林景观桥梁等施工"⟩
theorem rule_51c709f4ad2e_47 (e : Review) :
    assess check_51c709f4ad2e_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51c709f4ad2e_47.term = .yes ∧
      ((e.description check_51c709f4ad2e_47.meaning = .yes ∧ e.usage check_51c709f4ad2e_47.term = .no) ∨
       (e.description check_51c709f4ad2e_47.meaning = .no ∧ e.usage check_51c709f4ad2e_47.term = .yes)) :=
  conflict_iff check_51c709f4ad2e_47 e
example : tests check_51c709f4ad2e_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
