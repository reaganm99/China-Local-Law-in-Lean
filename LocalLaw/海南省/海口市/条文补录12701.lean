import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第六条（节选）　本规定所称传统建筑，是指传统村落中除不可移动文物、历史建筑之外，反映本地历史文化和民俗传统，具有时代特征、地域特色、民族特色，列入传统村落保护发展规划的建（构）筑物。
本法规术语与完整定义的双向比对
-/
def check_4ad65a9a9418_6 : Rule :=
  ⟨"传统建筑", "传统村落中除不可移动文物、历史建筑之外，反映本地历史文化和民俗传统，具有时代特征、地域特色、民族特色，列入传统村落保护发展规划的建（构）筑物"⟩
theorem rule_4ad65a9a9418_6 (e : Review) :
    assess check_4ad65a9a9418_6 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4ad65a9a9418_6.term = .yes ∧
      ((e.description check_4ad65a9a9418_6.meaning = .yes ∧ e.usage check_4ad65a9a9418_6.term = .no) ∨
       (e.description check_4ad65a9a9418_6.meaning = .no ∧ e.usage check_4ad65a9a9418_6.term = .yes)) :=
  conflict_iff check_4ad65a9a9418_6 e
example : tests check_4ad65a9a9418_6 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三条（节选）　本条例所称公园是指向公众开放的、具有良好的园林环境和相应的配套设施，同时兼有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和防灾避险等综合作用的公共场所，包括综合公园、社区公园、专类公园和游园等。
本法规术语与完整定义的双向比对
-/
def check_91a3e2e534f7_3 : Rule :=
  ⟨"公园", "向公众开放的、具有良好的园林环境和相应的配套设施，同时兼有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和防灾避险等综合作用的公共场所，包括综合公园、社区公园、专类公园和游园等"⟩
theorem rule_91a3e2e534f7_3 (e : Review) :
    assess check_91a3e2e534f7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_91a3e2e534f7_3.term = .yes ∧
      ((e.description check_91a3e2e534f7_3.meaning = .yes ∧ e.usage check_91a3e2e534f7_3.term = .no) ∨
       (e.description check_91a3e2e534f7_3.meaning = .no ∧ e.usage check_91a3e2e534f7_3.term = .yes)) :=
  conflict_iff check_91a3e2e534f7_3 e
example : tests check_91a3e2e534f7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第三条（节选）　本规定所称湾长制，是指在相应海湾分级设立湾长，负责组织、协调其责任范围内的海湾管理保护相关工作的体制和机制。
本法规术语与完整定义的双向比对
-/
def check_cf4085c03796_3 : Rule :=
  ⟨"湾长制", "在相应海湾分级设立湾长，负责组织、协调其责任范围内的海湾管理保护相关工作的体制和机制"⟩
theorem rule_cf4085c03796_3 (e : Review) :
    assess check_cf4085c03796_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cf4085c03796_3.term = .yes ∧
      ((e.description check_cf4085c03796_3.meaning = .yes ∧ e.usage check_cf4085c03796_3.term = .no) ∨
       (e.description check_cf4085c03796_3.meaning = .no ∧ e.usage check_cf4085c03796_3.term = .yes)) :=
  conflict_iff check_cf4085c03796_3 e
example : tests check_cf4085c03796_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十八条（节选）　本办法所称的来历凭证是指法院判决、仲裁裁决以及车辆销售、典当、拍卖、馈赠、奖励（包括抽奖）等证明材料。
本法规术语与完整定义的双向比对
-/
def check_c6156c519629_58 : Rule :=
  ⟨"来历凭证", "法院判决、仲裁裁决以及车辆销售、典当、拍卖、馈赠、奖励（包括抽奖）等证明材料"⟩
theorem rule_c6156c519629_58 (e : Review) :
    assess check_c6156c519629_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c6156c519629_58.term = .yes ∧
      ((e.description check_c6156c519629_58.meaning = .yes ∧ e.usage check_c6156c519629_58.term = .no) ∨
       (e.description check_c6156c519629_58.meaning = .no ∧ e.usage check_c6156c519629_58.term = .yes)) :=
  conflict_iff check_c6156c519629_58 e
example : tests check_c6156c519629_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第三条（节选）　本规定所称违法建筑，是指违反城乡规划管理未依法取得建设工程规划许可证、临时建设工程规划许可证和乡村建设规划许可证、临时乡村建设规划许可证，或者未按照规划许可内容建设的建筑物、构筑物及设施，包括城镇违法建筑和乡村违法建筑。
本法规术语与完整定义的双向比对
-/
def check_8ed4966f512e_3 : Rule :=
  ⟨"违法建筑", "违反城乡规划管理未依法取得建设工程规划许可证、临时建设工程规划许可证和乡村建设规划许可证、临时乡村建设规划许可证，或者未按照规划许可内容建设的建筑物、构筑物及设施，包括城镇违法建筑和乡村违法建筑"⟩
theorem rule_8ed4966f512e_3 (e : Review) :
    assess check_8ed4966f512e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8ed4966f512e_3.term = .yes ∧
      ((e.description check_8ed4966f512e_3.meaning = .yes ∧ e.usage check_8ed4966f512e_3.term = .no) ∨
       (e.description check_8ed4966f512e_3.meaning = .no ∧ e.usage check_8ed4966f512e_3.term = .yes)) :=
  conflict_iff check_8ed4966f512e_3 e
example : tests check_8ed4966f512e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
