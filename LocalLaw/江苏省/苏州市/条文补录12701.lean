import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二条（节选）　本条例所称苏州园林，是指历代建造具有典范性的、以写意山水艺术为特征，由古典建筑、人工山水、花草树木为要素组成的宅第园林、寺庙园林、衙署园林、会馆园林、书院园林等。
本法规术语与完整定义的双向比对
-/
def check_86ca08137400_2 : Rule :=
  ⟨"苏州园林", "历代建造具有典范性的、以写意山水艺术为特征，由古典建筑、人工山水、花草树木为要素组成的宅第园林、寺庙园林、衙署园林、会馆园林、书院园林等"⟩
theorem rule_86ca08137400_2 (e : Review) :
    assess check_86ca08137400_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_86ca08137400_2.term = .yes ∧
      ((e.description check_86ca08137400_2.meaning = .yes ∧ e.usage check_86ca08137400_2.term = .no) ∨
       (e.description check_86ca08137400_2.meaning = .no ∧ e.usage check_86ca08137400_2.term = .yes)) :=
  conflict_iff check_86ca08137400_2 e
example : tests check_86ca08137400_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第四十一条（节选）　本条例所称城镇开发边界，是指在国土空间规划中划定的，一定时期内因城镇发展需要，可以集中进行城镇开发建设，完善城镇功能、提升空间品质的区域边界，涉及城市、建制镇以及各类开发区等。
本法规术语与完整定义的双向比对
-/
def check_9df9532956e3_41 : Rule :=
  ⟨"城镇开发边界", "在国土空间规划中划定的，一定时期内因城镇发展需要，可以集中进行城镇开发建设，完善城镇功能、提升空间品质的区域边界，涉及城市、建制镇以及各类开发区等"⟩
theorem rule_9df9532956e3_41 (e : Review) :
    assess check_9df9532956e3_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9df9532956e3_41.term = .yes ∧
      ((e.description check_9df9532956e3_41.meaning = .yes ∧ e.usage check_9df9532956e3_41.term = .no) ∨
       (e.description check_9df9532956e3_41.meaning = .no ∧ e.usage check_9df9532956e3_41.term = .yes)) :=
  conflict_iff check_9df9532956e3_41 e
example : tests check_9df9532956e3_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指在本地世代相传并被公认为文化遗产组成部分的各种传统文化表现形式，以及与之相关的实物和场所。
本法规术语与完整定义的双向比对
-/
def check_188240b1d970_3 : Rule :=
  ⟨"非物质文化遗产", "在本地世代相传并被公认为文化遗产组成部分的各种传统文化表现形式，以及与之相关的实物和场所"⟩
theorem rule_188240b1d970_3 (e : Review) :
    assess check_188240b1d970_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_188240b1d970_3.term = .yes ∧
      ((e.description check_188240b1d970_3.meaning = .yes ∧ e.usage check_188240b1d970_3.term = .no) ∨
       (e.description check_188240b1d970_3.meaning = .no ∧ e.usage check_188240b1d970_3.term = .yes)) :=
  conflict_iff check_188240b1d970_3 e
example : tests check_188240b1d970_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
