import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三条（节选）　本条例所称规范性文件，是指各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关（以下简称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件。
地方文件明列术语与完整释义
-/
def check_3643bcdc3a72_3 : Rule :=
  ⟨"规范性文件", "各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等国家机关（以下简称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_3643bcdc3a72_3 (e : Review) :
    assess check_3643bcdc3a72_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3643bcdc3a72_3.term = .yes ∧
      ((e.description check_3643bcdc3a72_3.meaning = .yes ∧ e.usage check_3643bcdc3a72_3.term = .no) ∨
       (e.description check_3643bcdc3a72_3.meaning = .no ∧ e.usage check_3643bcdc3a72_3.term = .yes)) :=
  conflict_iff check_3643bcdc3a72_3 e
example : tests check_3643bcdc3a72_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第四十条（节选）　本条例所称城市绿化设施是指城市绿地的灌溉、防护、照明、装饰、指示标志及供游览休息等设施的统称。
地方文件明列术语与完整释义
-/
def check_b31bf001f97b_40 : Rule :=
  ⟨"城市绿化设施", "城市绿地的灌溉、防护、照明、装饰、指示标志及供游览休息等设施的统称"⟩
theorem rule_b31bf001f97b_40 (e : Review) :
    assess check_b31bf001f97b_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b31bf001f97b_40.term = .yes ∧
      ((e.description check_b31bf001f97b_40.meaning = .yes ∧ e.usage check_b31bf001f97b_40.term = .no) ∨
       (e.description check_b31bf001f97b_40.meaning = .no ∧ e.usage check_b31bf001f97b_40.term = .yes)) :=
  conflict_iff check_b31bf001f97b_40 e
example : tests check_b31bf001f97b_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十六条（节选）　本条例所称不良行为是指《中华人民共和国预防未成年人犯罪法》第十四条规定的行为；
地方文件明列术语与完整释义
-/
def check_73080d1649fa_46 : Rule :=
  ⟨"不良行为", "《中华人民共和国预防未成年人犯罪法》第十四条规定的行为"⟩
theorem rule_73080d1649fa_46 (e : Review) :
    assess check_73080d1649fa_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_73080d1649fa_46.term = .yes ∧
      ((e.description check_73080d1649fa_46.meaning = .yes ∧ e.usage check_73080d1649fa_46.term = .no) ∨
       (e.description check_73080d1649fa_46.meaning = .no ∧ e.usage check_73080d1649fa_46.term = .yes)) :=
  conflict_iff check_73080d1649fa_46 e
example : tests check_73080d1649fa_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
