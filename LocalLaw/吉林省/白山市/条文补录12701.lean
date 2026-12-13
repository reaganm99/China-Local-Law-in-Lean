import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第二十一条（节选）　本条例所称居民住宅区，是指提供家庭居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区等。
本法规术语与完整定义的双向比对
-/
def check_2fd8bc6eea64_21 : Rule :=
  ⟨"居民住宅区", "提供家庭居住使用的建筑及配套的设施、设备和相关场地，包括城镇居民住宅区、农村居民集中居住区等"⟩
theorem rule_2fd8bc6eea64_21 (e : Review) :
    assess check_2fd8bc6eea64_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2fd8bc6eea64_21.term = .yes ∧
      ((e.description check_2fd8bc6eea64_21.meaning = .yes ∧ e.usage check_2fd8bc6eea64_21.term = .no) ∨
       (e.description check_2fd8bc6eea64_21.meaning = .no ∧ e.usage check_2fd8bc6eea64_21.term = .yes)) :=
  conflict_iff check_2fd8bc6eea64_21 e
example : tests check_2fd8bc6eea64_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三条（节选）　本条例所称市政设施，是指具有承载城市基础功能的设施及其附属物。
本法规术语与完整定义的双向比对
-/
def check_d42ab9f75bbe_3 : Rule :=
  ⟨"市政设施", "具有承载城市基础功能的设施及其附属物"⟩
theorem rule_d42ab9f75bbe_3 (e : Review) :
    assess check_d42ab9f75bbe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d42ab9f75bbe_3.term = .yes ∧
      ((e.description check_d42ab9f75bbe_3.meaning = .yes ∧ e.usage check_d42ab9f75bbe_3.term = .no) ∨
       (e.description check_d42ab9f75bbe_3.meaning = .no ∧ e.usage check_d42ab9f75bbe_3.term = .yes)) :=
  conflict_iff check_d42ab9f75bbe_3 e
example : tests check_d42ab9f75bbe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第三条（节选）　本条例所称祭祀，是指对逝者进行追悼、安葬和葬后追思、悼念等活动。
本法规术语与完整定义的双向比对
-/
def check_4dbe3a627dbe_3 : Rule :=
  ⟨"祭祀", "对逝者进行追悼、安葬和葬后追思、悼念等活动"⟩
theorem rule_4dbe3a627dbe_3 (e : Review) :
    assess check_4dbe3a627dbe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4dbe3a627dbe_3.term = .yes ∧
      ((e.description check_4dbe3a627dbe_3.meaning = .yes ∧ e.usage check_4dbe3a627dbe_3.term = .no) ∨
       (e.description check_4dbe3a627dbe_3.meaning = .no ∧ e.usage check_4dbe3a627dbe_3.term = .yes)) :=
  conflict_iff check_4dbe3a627dbe_3 e
example : tests check_4dbe3a627dbe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第三条（节选）　本条例所称的餐厨垃圾，是指从事食品加工、饮食服务、单位供餐等活动的单位和其他生产经营者，在生产经营活动中产生的食品加工废料、食物残渣和废弃食用油脂等。
本法规术语与完整定义的双向比对
-/
def check_807655db570e_3 : Rule :=
  ⟨"餐厨垃圾", "从事食品加工、饮食服务、单位供餐等活动的单位和其他生产经营者，在生产经营活动中产生的食品加工废料、食物残渣和废弃食用油脂等"⟩
theorem rule_807655db570e_3 (e : Review) :
    assess check_807655db570e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_807655db570e_3.term = .yes ∧
      ((e.description check_807655db570e_3.meaning = .yes ∧ e.usage check_807655db570e_3.term = .no) ∨
       (e.description check_807655db570e_3.meaning = .no ∧ e.usage check_807655db570e_3.term = .yes)) :=
  conflict_iff check_807655db570e_3 e
example : tests check_807655db570e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
