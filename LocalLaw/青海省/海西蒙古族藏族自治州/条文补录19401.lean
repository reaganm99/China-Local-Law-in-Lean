import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第三条（节选）　本条例所称餐厨垃圾，是指除居民日常生活以外从事食品加工、餐饮服务、集体供餐、畜禽屠宰及加工等活动的单位和个人（以下简称餐厨垃圾产生者）在生产经营活动过程中产生的食物残余、加工废料、过期食品、废弃食用油脂和包装材料等。
条内完整释义与用语一致性
-/
def check_bbb4d94bbf9f_3 : Rule :=
  ⟨"餐厨垃圾", "除居民日常生活以外从事食品加工、餐饮服务、集体供餐、畜禽屠宰及加工等活动的单位和个人（以下简称餐厨垃圾产生者）在生产经营活动过程中产生的食物残余、加工废料、过期食品、废弃食用油脂和包装材料等"⟩
theorem rule_bbb4d94bbf9f_3 (e : Review) :
    assess check_bbb4d94bbf9f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bbb4d94bbf9f_3.term = .yes ∧
      ((e.description check_bbb4d94bbf9f_3.meaning = .yes ∧ e.usage check_bbb4d94bbf9f_3.term = .no) ∨
       (e.description check_bbb4d94bbf9f_3.meaning = .no ∧ e.usage check_bbb4d94bbf9f_3.term = .yes)) :=
  conflict_iff check_bbb4d94bbf9f_3 e
example : tests check_bbb4d94bbf9f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
