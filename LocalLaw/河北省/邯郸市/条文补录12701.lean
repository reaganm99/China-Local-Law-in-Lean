import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十七条（节选）　本条例所称城市体检，是指通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作。
本法规术语与完整定义的双向比对
-/
def check_6e7ba13f4f1d_47 : Rule :=
  ⟨"城市体检", "通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作"⟩
theorem rule_6e7ba13f4f1d_47 (e : Review) :
    assess check_6e7ba13f4f1d_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6e7ba13f4f1d_47.term = .yes ∧
      ((e.description check_6e7ba13f4f1d_47.meaning = .yes ∧ e.usage check_6e7ba13f4f1d_47.term = .no) ∨
       (e.description check_6e7ba13f4f1d_47.meaning = .no ∧ e.usage check_6e7ba13f4f1d_47.term = .yes)) :=
  conflict_iff check_6e7ba13f4f1d_47 e
example : tests check_6e7ba13f4f1d_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三条（节选）　本条例所称市政设施是指城市道路、城市道路照明、城市桥涵等设施及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_5357dddde63f_3 : Rule :=
  ⟨"市政设施", "城市道路、城市道路照明、城市桥涵等设施及其附属设施"⟩
theorem rule_5357dddde63f_3 (e : Review) :
    assess check_5357dddde63f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5357dddde63f_3.term = .yes ∧
      ((e.description check_5357dddde63f_3.meaning = .yes ∧ e.usage check_5357dddde63f_3.term = .no) ∨
       (e.description check_5357dddde63f_3.meaning = .no ∧ e.usage check_5357dddde63f_3.term = .yes)) :=
  conflict_iff check_5357dddde63f_3 e
example : tests check_5357dddde63f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二条（节选）　本条例所称水网是指本市行政区域内具有输供水和调蓄调配水功能的骨干防洪排沥河渠、灌区工程、水土保持工程和与城市水系有关的水利工程及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_f6018a5a9fe2_2 : Rule :=
  ⟨"水网", "本市行政区域内具有输供水和调蓄调配水功能的骨干防洪排沥河渠、灌区工程、水土保持工程和与城市水系有关的水利工程及其附属设施"⟩
theorem rule_f6018a5a9fe2_2 (e : Review) :
    assess check_f6018a5a9fe2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f6018a5a9fe2_2.term = .yes ∧
      ((e.description check_f6018a5a9fe2_2.meaning = .yes ∧ e.usage check_f6018a5a9fe2_2.term = .no) ∨
       (e.description check_f6018a5a9fe2_2.meaning = .no ∧ e.usage check_f6018a5a9fe2_2.term = .yes)) :=
  conflict_iff check_f6018a5a9fe2_2 e
example : tests check_f6018a5a9fe2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第三条（节选）　本条例所称烈士纪念设施，是指在本市行政区域内为纪念、缅怀烈士，按照国家有关规定修建的烈士陵园、纪念堂馆、纪念碑亭、纪念塔祠、纪念雕像、烈士骨灰堂、烈士墓等设施。
本法规术语与完整定义的双向比对
-/
def check_25cd46befd3f_3 : Rule :=
  ⟨"烈士纪念设施", "在本市行政区域内为纪念、缅怀烈士，按照国家有关规定修建的烈士陵园、纪念堂馆、纪念碑亭、纪念塔祠、纪念雕像、烈士骨灰堂、烈士墓等设施"⟩
theorem rule_25cd46befd3f_3 (e : Review) :
    assess check_25cd46befd3f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_25cd46befd3f_3.term = .yes ∧
      ((e.description check_25cd46befd3f_3.meaning = .yes ∧ e.usage check_25cd46befd3f_3.term = .no) ∨
       (e.description check_25cd46befd3f_3.meaning = .no ∧ e.usage check_25cd46befd3f_3.term = .yes)) :=
  conflict_iff check_25cd46befd3f_3 e
example : tests check_25cd46befd3f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第三条（节选）　本条例所称磁州窑，是指创烧于北朝晚期延续至今，形成了影响广泛的磁州窑系，中心窑址位于邯郸市峰峰矿区的彭城镇和磁县的观台镇一带（古属磁州），具有独特的施用化妆土工艺，采用剔、刻、划以及将传统中国书画用于器皿表面等装饰技法，其红绿彩装饰技法开创中国古陶瓷单色釉上用彩釉装饰先河，烧制品装饰风格以“白地黑花”“黑地白花”等为主要代表的古代陶瓷文化遗址及其生产业态。
本法规术语与完整定义的双向比对
-/
def check_d3dc80683c58_3 : Rule :=
  ⟨"磁州窑", "创烧于北朝晚期延续至今，形成了影响广泛的磁州窑系，中心窑址位于邯郸市峰峰矿区的彭城镇和磁县的观台镇一带（古属磁州），具有独特的施用化妆土工艺，采用剔、刻、划以及将传统中国书画用于器皿表面等装饰技法，其红绿彩装饰技法开创中国古陶瓷单色釉上用彩釉装饰先河，烧制品装饰风格以“白地黑花”“黑地白花”等为主要代表的古代陶瓷文化遗址及其生产业态"⟩
theorem rule_d3dc80683c58_3 (e : Review) :
    assess check_d3dc80683c58_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d3dc80683c58_3.term = .yes ∧
      ((e.description check_d3dc80683c58_3.meaning = .yes ∧ e.usage check_d3dc80683c58_3.term = .no) ∨
       (e.description check_d3dc80683c58_3.meaning = .no ∧ e.usage check_d3dc80683c58_3.term = .yes)) :=
  conflict_iff check_d3dc80683c58_3 e
example : tests check_d3dc80683c58_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
