import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第二条（节选）　本条例所称的举报，是指公民对国家机关、团体、企事业单位、城乡群众自治组织及其工作人员贪污、贿赂、渎职，侵犯公民人身权利、民主权利和财产权利以及其他违纪、违法、犯罪行为进行控告和检举。
地方用语在完整释义下的个案归类
-/
def check_70956bc8fbc7_2 : Rule :=
  ⟨"举报", "公民对国家机关、团体、企事业单位、城乡群众自治组织及其工作人员贪污、贿赂、渎职，侵犯公民人身权利、民主权利和财产权利以及其他违纪、违法、犯罪行为进行控告和检举"⟩
theorem rule_70956bc8fbc7_2 (e : Review) :
    assess check_70956bc8fbc7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_70956bc8fbc7_2.term = .yes ∧
      ((e.description check_70956bc8fbc7_2.meaning = .yes ∧ e.usage check_70956bc8fbc7_2.term = .no) ∨
       (e.description check_70956bc8fbc7_2.meaning = .no ∧ e.usage check_70956bc8fbc7_2.term = .yes)) :=
  conflict_iff check_70956bc8fbc7_2 e
example : tests check_70956bc8fbc7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三条（节选）　本条例所称辅警，是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_1f63e24732fc_3 : Rule :=
  ⟨"辅警", "根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_1f63e24732fc_3 (e : Review) :
    assess check_1f63e24732fc_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f63e24732fc_3.term = .yes ∧
      ((e.description check_1f63e24732fc_3.meaning = .yes ∧ e.usage check_1f63e24732fc_3.term = .no) ∨
       (e.description check_1f63e24732fc_3.meaning = .no ∧ e.usage check_1f63e24732fc_3.term = .yes)) :=
  conflict_iff check_1f63e24732fc_3 e
example : tests check_1f63e24732fc_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第五十三条（节选）　本条例所称假种子，是指以非种子冒充种子，以此种品种种子冒充其他品种种子，种子种类、品种与标签标注的内容不符或者没有标签的种子。
地方用语在完整释义下的个案归类
-/
def check_b74b4ce88ee8_53 : Rule :=
  ⟨"假种子", "以非种子冒充种子，以此种品种种子冒充其他品种种子，种子种类、品种与标签标注的内容不符或者没有标签的种子"⟩
theorem rule_b74b4ce88ee8_53 (e : Review) :
    assess check_b74b4ce88ee8_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b74b4ce88ee8_53.term = .yes ∧
      ((e.description check_b74b4ce88ee8_53.meaning = .yes ∧ e.usage check_b74b4ce88ee8_53.term = .no) ∨
       (e.description check_b74b4ce88ee8_53.meaning = .no ∧ e.usage check_b74b4ce88ee8_53.term = .yes)) :=
  conflict_iff check_b74b4ce88ee8_53 e
example : tests check_b74b4ce88ee8_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第十六条（节选）　本规定所称船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置。
地方用语在完整释义下的个案归类
-/
def check_86af813c2d78_16 : Rule :=
  ⟨"船舶", "各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置"⟩
theorem rule_86af813c2d78_16 (e : Review) :
    assess check_86af813c2d78_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_86af813c2d78_16.term = .yes ∧
      ((e.description check_86af813c2d78_16.meaning = .yes ∧ e.usage check_86af813c2d78_16.term = .no) ∨
       (e.description check_86af813c2d78_16.meaning = .no ∧ e.usage check_86af813c2d78_16.term = .yes)) :=
  conflict_iff check_86af813c2d78_16 e
example : tests check_86af813c2d78_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二条（节选）　本条例所称自然保护区，是指对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体或者海域，依法划出一定面积予以特殊保护和管理的区域。
地方用语在完整释义下的个案归类
-/
def check_91fccf5c65b4_2 : Rule :=
  ⟨"自然保护区", "对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体或者海域，依法划出一定面积予以特殊保护和管理的区域"⟩
theorem rule_91fccf5c65b4_2 (e : Review) :
    assess check_91fccf5c65b4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_91fccf5c65b4_2.term = .yes ∧
      ((e.description check_91fccf5c65b4_2.meaning = .yes ∧ e.usage check_91fccf5c65b4_2.term = .no) ∨
       (e.description check_91fccf5c65b4_2.meaning = .no ∧ e.usage check_91fccf5c65b4_2.term = .yes)) :=
  conflict_iff check_91fccf5c65b4_2 e
example : tests check_91fccf5c65b4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
