import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第三十三条（节选）　本条例所称养犬人，是指饲养犬只的个人或者单位。
本法规术语与完整定义的双向比对
-/
def check_c37eababe586_33 : Rule :=
  ⟨"养犬人", "饲养犬只的个人或者单位"⟩
theorem rule_c37eababe586_33 (e : Review) :
    assess check_c37eababe586_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c37eababe586_33.term = .yes ∧
      ((e.description check_c37eababe586_33.meaning = .yes ∧ e.usage check_c37eababe586_33.term = .no) ∨
       (e.description check_c37eababe586_33.meaning = .no ∧ e.usage check_c37eababe586_33.term = .yes)) :=
  conflict_iff check_c37eababe586_33 e
example : tests check_c37eababe586_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十三条（节选）　本条例所称志愿服务组织，是指依法登记，从事志愿服务活动的非营利性社会公益组织及其分支机构。
本法规术语与完整定义的双向比对
-/
def check_17ad3fe628fc_13 : Rule :=
  ⟨"志愿服务组织", "依法登记，从事志愿服务活动的非营利性社会公益组织及其分支机构"⟩
theorem rule_17ad3fe628fc_13 (e : Review) :
    assess check_17ad3fe628fc_13 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17ad3fe628fc_13.term = .yes ∧
      ((e.description check_17ad3fe628fc_13.meaning = .yes ∧ e.usage check_17ad3fe628fc_13.term = .no) ∨
       (e.description check_17ad3fe628fc_13.meaning = .no ∧ e.usage check_17ad3fe628fc_13.term = .yes)) :=
  conflict_iff check_17ad3fe628fc_13 e
example : tests check_17ad3fe628fc_13 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二条（节选）　本条例所称教育设施，是指用于举办幼儿园、小学、初级中学、普通高级中学、中等职业学校、特殊教育学校的场地、建筑物、构筑物及附属设施。
本法规术语与完整定义的双向比对
-/
def check_e347f538f52d_2 : Rule :=
  ⟨"教育设施", "用于举办幼儿园、小学、初级中学、普通高级中学、中等职业学校、特殊教育学校的场地、建筑物、构筑物及附属设施"⟩
theorem rule_e347f538f52d_2 (e : Review) :
    assess check_e347f538f52d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e347f538f52d_2.term = .yes ∧
      ((e.description check_e347f538f52d_2.meaning = .yes ∧ e.usage check_e347f538f52d_2.term = .no) ∨
       (e.description check_e347f538f52d_2.meaning = .no ∧ e.usage check_e347f538f52d_2.term = .yes)) :=
  conflict_iff check_e347f538f52d_2 e
example : tests check_e347f538f52d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
