import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第三条（节选）　本条例所称的大同土林，是指分布在云州区杜庄乡石板沟内，由第四纪泥河湾期古湖泊沉积物经水流侵蚀和淋滤形成的柱状、塔状、林状和丛状等形状土林的地质遗迹，包括承载土林地貌的地基、土林地貌和土林之上承载的生态系统。
本法规术语与完整定义的双向比对
-/
def check_441f4910760c_3 : Rule :=
  ⟨"大同土林", "分布在云州区杜庄乡石板沟内，由第四纪泥河湾期古湖泊沉积物经水流侵蚀和淋滤形成的柱状、塔状、林状和丛状等形状土林的地质遗迹，包括承载土林地貌的地基、土林地貌和土林之上承载的生态系统"⟩
theorem rule_441f4910760c_3 (e : Review) :
    assess check_441f4910760c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_441f4910760c_3.term = .yes ∧
      ((e.description check_441f4910760c_3.meaning = .yes ∧ e.usage check_441f4910760c_3.term = .no) ∨
       (e.description check_441f4910760c_3.meaning = .no ∧ e.usage check_441f4910760c_3.term = .yes)) :=
  conflict_iff check_441f4910760c_3 e
example : tests check_441f4910760c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三条（节选）　本条例所称城市供水，是指城市公共供水、自建设施供水和二次供水。
本法规术语与完整定义的双向比对
-/
def check_5134dad0058b_3 : Rule :=
  ⟨"城市供水", "城市公共供水、自建设施供水和二次供水"⟩
theorem rule_5134dad0058b_3 (e : Review) :
    assess check_5134dad0058b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5134dad0058b_3.term = .yes ∧
      ((e.description check_5134dad0058b_3.meaning = .yes ∧ e.usage check_5134dad0058b_3.term = .no) ∨
       (e.description check_5134dad0058b_3.meaning = .no ∧ e.usage check_5134dad0058b_3.term = .yes)) :=
  conflict_iff check_5134dad0058b_3 e
example : tests check_5134dad0058b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二条（节选）　本条例所称市政设施是指城市道路、排水防涝、城市公共停车场和城市照明及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_945a181b61ed_2 : Rule :=
  ⟨"市政设施", "城市道路、排水防涝、城市公共停车场和城市照明及其附属设施"⟩
theorem rule_945a181b61ed_2 (e : Review) :
    assess check_945a181b61ed_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_945a181b61ed_2.term = .yes ∧
      ((e.description check_945a181b61ed_2.meaning = .yes ∧ e.usage check_945a181b61ed_2.term = .no) ∨
       (e.description check_945a181b61ed_2.meaning = .no ∧ e.usage check_945a181b61ed_2.term = .yes)) :=
  conflict_iff check_945a181b61ed_2 e
example : tests check_945a181b61ed_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第三条（节选）　本条例所称村务公开，是指村民委员会依照规定的程序、时间和形式，向村民如实公布村务活动中事关村民根本利益、村民普遍关心的财务和政务事项。
本法规术语与完整定义的双向比对
-/
def check_6b9f14cb7402_3 : Rule :=
  ⟨"村务公开", "村民委员会依照规定的程序、时间和形式，向村民如实公布村务活动中事关村民根本利益、村民普遍关心的财务和政务事项"⟩
theorem rule_6b9f14cb7402_3 (e : Review) :
    assess check_6b9f14cb7402_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b9f14cb7402_3.term = .yes ∧
      ((e.description check_6b9f14cb7402_3.meaning = .yes ∧ e.usage check_6b9f14cb7402_3.term = .no) ∨
       (e.description check_6b9f14cb7402_3.meaning = .no ∧ e.usage check_6b9f14cb7402_3.term = .yes)) :=
  conflict_iff check_6b9f14cb7402_3 e
example : tests check_6b9f14cb7402_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第二条（节选）　本条例所称餐厨废弃物，是指从事食品加工、饮食服务、单位供餐、屠宰加工等单位和个人，在生产和经营活动中产生的食物残渣残液、过期食品、食品加工废料和废弃食用油脂等废弃物。
本法规术语与完整定义的双向比对
-/
def check_484ceb686cc5_2 : Rule :=
  ⟨"餐厨废弃物", "从事食品加工、饮食服务、单位供餐、屠宰加工等单位和个人，在生产和经营活动中产生的食物残渣残液、过期食品、食品加工废料和废弃食用油脂等废弃物"⟩
theorem rule_484ceb686cc5_2 (e : Review) :
    assess check_484ceb686cc5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_484ceb686cc5_2.term = .yes ∧
      ((e.description check_484ceb686cc5_2.meaning = .yes ∧ e.usage check_484ceb686cc5_2.term = .no) ∨
       (e.description check_484ceb686cc5_2.meaning = .no ∧ e.usage check_484ceb686cc5_2.term = .yes)) :=
  conflict_iff check_484ceb686cc5_2 e
example : tests check_484ceb686cc5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
