import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三条（节选）　本条例所称城市绿化，是指在城市规划区城区内建设城市绿地以及种植和养护树木花草等活动。
本法规术语与完整定义的双向比对
-/
def check_367c357a3d58_3 : Rule :=
  ⟨"城市绿化", "在城市规划区城区内建设城市绿地以及种植和养护树木花草等活动"⟩
theorem rule_367c357a3d58_3 (e : Review) :
    assess check_367c357a3d58_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_367c357a3d58_3.term = .yes ∧
      ((e.description check_367c357a3d58_3.meaning = .yes ∧ e.usage check_367c357a3d58_3.term = .no) ∨
       (e.description check_367c357a3d58_3.meaning = .no ∧ e.usage check_367c357a3d58_3.term = .yes)) :=
  conflict_iff check_367c357a3d58_3 e
example : tests check_367c357a3d58_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第四十一条（节选）　本条例所称重点区域，是指火车站、汽车站、体育馆（场）、博物馆、展览馆、图书馆、影剧院、广场、公园、城市出入口、城市河道等公共场所及其周边区域。
本法规术语与完整定义的双向比对
-/
def check_1c37f3c31ecf_41 : Rule :=
  ⟨"重点区域", "火车站、汽车站、体育馆（场）、博物馆、展览馆、图书馆、影剧院、广场、公园、城市出入口、城市河道等公共场所及其周边区域"⟩
theorem rule_1c37f3c31ecf_41 (e : Review) :
    assess check_1c37f3c31ecf_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1c37f3c31ecf_41.term = .yes ∧
      ((e.description check_1c37f3c31ecf_41.meaning = .yes ∧ e.usage check_1c37f3c31ecf_41.term = .no) ∨
       (e.description check_1c37f3c31ecf_41.meaning = .no ∧ e.usage check_1c37f3c31ecf_41.term = .yes)) :=
  conflict_iff check_1c37f3c31ecf_41 e
example : tests check_1c37f3c31ecf_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第三条（节选）　本规定所称林木是指乔木、灌木和藤本植物。
本法规术语与完整定义的双向比对
-/
def check_bba5986f57b5_3 : Rule :=
  ⟨"林木", "乔木、灌木和藤本植物"⟩
theorem rule_bba5986f57b5_3 (e : Review) :
    assess check_bba5986f57b5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bba5986f57b5_3.term = .yes ∧
      ((e.description check_bba5986f57b5_3.meaning = .yes ∧ e.usage check_bba5986f57b5_3.term = .no) ∨
       (e.description check_bba5986f57b5_3.meaning = .no ∧ e.usage check_bba5986f57b5_3.term = .yes)) :=
  conflict_iff check_bba5986f57b5_3 e
example : tests check_bba5986f57b5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第三条（节选）　本办法所称烟草专卖品，是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_15b5ac0d291c_3 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_15b5ac0d291c_3 (e : Review) :
    assess check_15b5ac0d291c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_15b5ac0d291c_3.term = .yes ∧
      ((e.description check_15b5ac0d291c_3.meaning = .yes ∧ e.usage check_15b5ac0d291c_3.term = .no) ∨
       (e.description check_15b5ac0d291c_3.meaning = .no ∧ e.usage check_15b5ac0d291c_3.term = .yes)) :=
  conflict_iff check_15b5ac0d291c_3 e
example : tests check_15b5ac0d291c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
