import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第五十八条（节选）　（二）厨余垃圾，是指农贸市场、农产品批发市场和居民家庭日常生活中产生的废弃蔬菜瓜果、腐肉、肉碎骨、蛋壳、畜禽动物内脏、水产品废弃物等食物残余。
地方文件明列术语与完整释义
-/
def check_1532cc55f251_58 : Rule :=
  ⟨"厨余垃圾", "农贸市场、农产品批发市场和居民家庭日常生活中产生的废弃蔬菜瓜果、腐肉、肉碎骨、蛋壳、畜禽动物内脏、水产品废弃物等食物残余"⟩
theorem rule_1532cc55f251_58 (e : Review) :
    assess check_1532cc55f251_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1532cc55f251_58.term = .yes ∧
      ((e.description check_1532cc55f251_58.meaning = .yes ∧ e.usage check_1532cc55f251_58.term = .no) ∨
       (e.description check_1532cc55f251_58.meaning = .no ∧ e.usage check_1532cc55f251_58.term = .yes)) :=
  conflict_iff check_1532cc55f251_58 e
example : tests check_1532cc55f251_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第二条（节选）　本条例所称遗体捐献，是指完全民事行为能力人生前自愿表示在死亡后，由其执行人将遗体的全部或者角膜捐献给医学科学事业，以及自然人生前未表示不同意捐献的,该自然人死亡后,其配偶、成年子女、父母共同决定将遗体的全部或者角膜捐献给医学科学事业的行为。
地方文件明列术语与完整释义
-/
def check_9b3b24247644_2 : Rule :=
  ⟨"遗体捐献", "完全民事行为能力人生前自愿表示在死亡后，由其执行人将遗体的全部或者角膜捐献给医学科学事业，以及自然人生前未表示不同意捐献的,该自然人死亡后,其配偶、成年子女、父母共同决定将遗体的全部或者角膜捐献给医学科学事业的行为"⟩
theorem rule_9b3b24247644_2 (e : Review) :
    assess check_9b3b24247644_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9b3b24247644_2.term = .yes ∧
      ((e.description check_9b3b24247644_2.meaning = .yes ∧ e.usage check_9b3b24247644_2.term = .no) ∨
       (e.description check_9b3b24247644_2.meaning = .no ∧ e.usage check_9b3b24247644_2.term = .yes)) :=
  conflict_iff check_9b3b24247644_2 e
example : tests check_9b3b24247644_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
