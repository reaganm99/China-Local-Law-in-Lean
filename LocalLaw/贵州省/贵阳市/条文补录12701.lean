import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四十五条（节选）　本条例所称的建设工程，是指建筑工程、市政交通工程和市政管线工程。
本法规术语与完整定义的双向比对
-/
def check_134f0ac6503e_45 : Rule :=
  ⟨"建设工程", "建筑工程、市政交通工程和市政管线工程"⟩
theorem rule_134f0ac6503e_45 (e : Review) :
    assess check_134f0ac6503e_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_134f0ac6503e_45.term = .yes ∧
      ((e.description check_134f0ac6503e_45.meaning = .yes ∧ e.usage check_134f0ac6503e_45.term = .no) ∨
       (e.description check_134f0ac6503e_45.meaning = .no ∧ e.usage check_134f0ac6503e_45.term = .yes)) :=
  conflict_iff check_134f0ac6503e_45 e
example : tests check_134f0ac6503e_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十九条（节选）　本条例所称“中水”，是指部分生活污水经处理净化后，达到一定水质标准，在一定范围内重复使用的非饮用水。
本法规术语与完整定义的双向比对
-/
def check_09ed195d39de_29 : Rule :=
  ⟨"“中水”", "部分生活污水经处理净化后，达到一定水质标准，在一定范围内重复使用的非饮用水"⟩
theorem rule_09ed195d39de_29 (e : Review) :
    assess check_09ed195d39de_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_09ed195d39de_29.term = .yes ∧
      ((e.description check_09ed195d39de_29.meaning = .yes ∧ e.usage check_09ed195d39de_29.term = .no) ∨
       (e.description check_09ed195d39de_29.meaning = .no ∧ e.usage check_09ed195d39de_29.term = .yes)) :=
  conflict_iff check_09ed195d39de_29 e
example : tests check_09ed195d39de_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三条（节选）　本条例所称养犬人，是指犬只的饲养人或者管理人，包括个人和单位。
本法规术语与完整定义的双向比对
-/
def check_36189ff49cb2_3 : Rule :=
  ⟨"养犬人", "犬只的饲养人或者管理人，包括个人和单位"⟩
theorem rule_36189ff49cb2_3 (e : Review) :
    assess check_36189ff49cb2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36189ff49cb2_3.term = .yes ∧
      ((e.description check_36189ff49cb2_3.meaning = .yes ∧ e.usage check_36189ff49cb2_3.term = .no) ∨
       (e.description check_36189ff49cb2_3.meaning = .no ∧ e.usage check_36189ff49cb2_3.term = .yes)) :=
  conflict_iff check_36189ff49cb2_3 e
example : tests check_36189ff49cb2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第三十一条（节选）　本条例所称算力，是指集信息计算力、网络运载力、数据存储力于一体的新型生产力，主要通过算力基础设施向社会提供服务。
本法规术语与完整定义的双向比对
-/
def check_3df7a14eb5b1_31 : Rule :=
  ⟨"算力", "集信息计算力、网络运载力、数据存储力于一体的新型生产力，主要通过算力基础设施向社会提供服务"⟩
theorem rule_3df7a14eb5b1_31 (e : Review) :
    assess check_3df7a14eb5b1_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3df7a14eb5b1_31.term = .yes ∧
      ((e.description check_3df7a14eb5b1_31.meaning = .yes ∧ e.usage check_3df7a14eb5b1_31.term = .no) ∨
       (e.description check_3df7a14eb5b1_31.meaning = .no ∧ e.usage check_3df7a14eb5b1_31.term = .yes)) :=
  conflict_iff check_3df7a14eb5b1_31 e
example : tests check_3df7a14eb5b1_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
