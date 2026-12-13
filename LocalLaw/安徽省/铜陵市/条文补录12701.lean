import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第三条（节选）　本条例所称生活污水，是指机关、企事业单位、餐饮、居民等日常生活排出的污水，以及符合标准可以排入城市生活污水排放设施进行集中处理的其他污水。
本法规术语与完整定义的双向比对
-/
def check_0ab94f3eed60_3 : Rule :=
  ⟨"生活污水", "机关、企事业单位、餐饮、居民等日常生活排出的污水，以及符合标准可以排入城市生活污水排放设施进行集中处理的其他污水"⟩
theorem rule_0ab94f3eed60_3 (e : Review) :
    assess check_0ab94f3eed60_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ab94f3eed60_3.term = .yes ∧
      ((e.description check_0ab94f3eed60_3.meaning = .yes ∧ e.usage check_0ab94f3eed60_3.term = .no) ∨
       (e.description check_0ab94f3eed60_3.meaning = .no ∧ e.usage check_0ab94f3eed60_3.term = .yes)) :=
  conflict_iff check_0ab94f3eed60_3 e
example : tests check_0ab94f3eed60_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第三条（节选）　本办法所称扬尘污染，是指在房屋建筑施工、市政基础设施施工、建（构）筑物拆除、装饰装修、道路施工、河道整治、砂浆混凝土搅拌、物料贮存和运输、公共场所和道路保洁、绿化作业、矿产资源开采等活动以及因城市建成区内裸露地面产生的粉尘颗粒物对大气环境造成的污染。
本法规术语与完整定义的双向比对
-/
def check_94eb813a40e6_3 : Rule :=
  ⟨"扬尘污染", "在房屋建筑施工、市政基础设施施工、建（构）筑物拆除、装饰装修、道路施工、河道整治、砂浆混凝土搅拌、物料贮存和运输、公共场所和道路保洁、绿化作业、矿产资源开采等活动以及因城市建成区内裸露地面产生的粉尘颗粒物对大气环境造成的污染"⟩
theorem rule_94eb813a40e6_3 (e : Review) :
    assess check_94eb813a40e6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94eb813a40e6_3.term = .yes ∧
      ((e.description check_94eb813a40e6_3.meaning = .yes ∧ e.usage check_94eb813a40e6_3.term = .no) ∨
       (e.description check_94eb813a40e6_3.meaning = .no ∧ e.usage check_94eb813a40e6_3.term = .yes)) :=
  conflict_iff check_94eb813a40e6_3 e
example : tests check_94eb813a40e6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
