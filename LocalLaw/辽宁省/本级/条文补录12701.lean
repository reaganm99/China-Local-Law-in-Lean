import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二条（节选）　本条例所称东水济辽工程，是指从本省水资源较丰沛的东部地区引水，通过干线工程及其附属设施与沿线大型水库既有水源连通联调，向水资源较少的受水地区输水、蓄水、配水的公益性水资源调配和保障工程。
本法规术语与完整定义的双向比对
-/
def check_16a55e2d1ea0_2 : Rule :=
  ⟨"东水济辽工程", "从本省水资源较丰沛的东部地区引水，通过干线工程及其附属设施与沿线大型水库既有水源连通联调，向水资源较少的受水地区输水、蓄水、配水的公益性水资源调配和保障工程"⟩
theorem rule_16a55e2d1ea0_2 (e : Review) :
    assess check_16a55e2d1ea0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16a55e2d1ea0_2.term = .yes ∧
      ((e.description check_16a55e2d1ea0_2.meaning = .yes ∧ e.usage check_16a55e2d1ea0_2.term = .no) ∨
       (e.description check_16a55e2d1ea0_2.meaning = .no ∧ e.usage check_16a55e2d1ea0_2.term = .yes)) :=
  conflict_iff check_16a55e2d1ea0_2 e
example : tests check_16a55e2d1ea0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第二条（节选）　本条例所称地下水资源，是指埋藏于地表以下的水资源（含地热水、矿泉水）。
本法规术语与完整定义的双向比对
-/
def check_696461d51eb4_2 : Rule :=
  ⟨"地下水资源", "埋藏于地表以下的水资源（含地热水、矿泉水）"⟩
theorem rule_696461d51eb4_2 (e : Review) :
    assess check_696461d51eb4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_696461d51eb4_2.term = .yes ∧
      ((e.description check_696461d51eb4_2.meaning = .yes ∧ e.usage check_696461d51eb4_2.term = .no) ∨
       (e.description check_696461d51eb4_2.meaning = .no ∧ e.usage check_696461d51eb4_2.term = .yes)) :=
  conflict_iff check_696461d51eb4_2 e
example : tests check_696461d51eb4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二条（节选）　本条例所称大伙房水库输水工程，是指从西江水库引水至沈阳、大连、鞍山、抚顺、营口、辽阳、盘锦等市受水地区的蓄水、输水、配水工程及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_f03923fd2e64_2 : Rule :=
  ⟨"大伙房水库输水工程", "从西江水库引水至沈阳、大连、鞍山、抚顺、营口、辽阳、盘锦等市受水地区的蓄水、输水、配水工程及其附属设施"⟩
theorem rule_f03923fd2e64_2 (e : Review) :
    assess check_f03923fd2e64_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f03923fd2e64_2.term = .yes ∧
      ((e.description check_f03923fd2e64_2.meaning = .yes ∧ e.usage check_f03923fd2e64_2.term = .no) ∨
       (e.description check_f03923fd2e64_2.meaning = .no ∧ e.usage check_f03923fd2e64_2.term = .yes)) :=
  conflict_iff check_f03923fd2e64_2 e
example : tests check_f03923fd2e64_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第二条（节选）　本规定所称严重失信行为是指损害国家机关公信力、破坏市场公平交易秩序，造成重大损失或者重大影响的政务失信行为、司法领域失信行为和市场主体失信行为。
本法规术语与完整定义的双向比对
-/
def check_57b5101e62f8_2 : Rule :=
  ⟨"严重失信行为", "损害国家机关公信力、破坏市场公平交易秩序，造成重大损失或者重大影响的政务失信行为、司法领域失信行为和市场主体失信行为"⟩
theorem rule_57b5101e62f8_2 (e : Review) :
    assess check_57b5101e62f8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_57b5101e62f8_2.term = .yes ∧
      ((e.description check_57b5101e62f8_2.meaning = .yes ∧ e.usage check_57b5101e62f8_2.term = .no) ∨
       (e.description check_57b5101e62f8_2.meaning = .no ∧ e.usage check_57b5101e62f8_2.term = .yes)) :=
  conflict_iff check_57b5101e62f8_2 e
example : tests check_57b5101e62f8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第三条（节选）　本条例所称河长湖长制，是指在各级行政区域设立总河长、总湖长（以下统称“总河长”），在河流、湖泊、水库、水电站设立河长、湖长、库长、站长（以下统称“河长”），由其领导、组织、协调本行政区域或者责任区的河湖管理、保护和治理工作的制度。
本法规术语与完整定义的双向比对
-/
def check_a4039624d036_3 : Rule :=
  ⟨"河长湖长制", "在各级行政区域设立总河长、总湖长（以下统称“总河长”），在河流、湖泊、水库、水电站设立河长、湖长、库长、站长（以下统称“河长”），由其领导、组织、协调本行政区域或者责任区的河湖管理、保护和治理工作的制度"⟩
theorem rule_a4039624d036_3 (e : Review) :
    assess check_a4039624d036_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a4039624d036_3.term = .yes ∧
      ((e.description check_a4039624d036_3.meaning = .yes ∧ e.usage check_a4039624d036_3.term = .no) ∨
       (e.description check_a4039624d036_3.meaning = .no ∧ e.usage check_a4039624d036_3.term = .yes)) :=
  conflict_iff check_a4039624d036_3 e
example : tests check_a4039624d036_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第二条（节选）　本条例所称渔业船舶，是指在我省管辖的海域、内陆水域从事渔业生产的船舶和为渔业生产提供服务的渔业辅助船舶及渔业休闲船舶。
本法规术语与完整定义的双向比对
-/
def check_31a9e93aeb2b_2 : Rule :=
  ⟨"渔业船舶", "在我省管辖的海域、内陆水域从事渔业生产的船舶和为渔业生产提供服务的渔业辅助船舶及渔业休闲船舶"⟩
theorem rule_31a9e93aeb2b_2 (e : Review) :
    assess check_31a9e93aeb2b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_31a9e93aeb2b_2.term = .yes ∧
      ((e.description check_31a9e93aeb2b_2.meaning = .yes ∧ e.usage check_31a9e93aeb2b_2.term = .no) ∨
       (e.description check_31a9e93aeb2b_2.meaning = .no ∧ e.usage check_31a9e93aeb2b_2.term = .yes)) :=
  conflict_iff check_31a9e93aeb2b_2 e
example : tests check_31a9e93aeb2b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三条（节选）　本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
本法规术语与完整定义的双向比对
-/
def check_250f920bf3a6_3 : Rule :=
  ⟨"知识产权", "权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利"⟩
theorem rule_250f920bf3a6_3 (e : Review) :
    assess check_250f920bf3a6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_250f920bf3a6_3.term = .yes ∧
      ((e.description check_250f920bf3a6_3.meaning = .yes ∧ e.usage check_250f920bf3a6_3.term = .no) ∨
       (e.description check_250f920bf3a6_3.meaning = .no ∧ e.usage check_250f920bf3a6_3.term = .yes)) :=
  conflict_iff check_250f920bf3a6_3 e
example : tests check_250f920bf3a6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
