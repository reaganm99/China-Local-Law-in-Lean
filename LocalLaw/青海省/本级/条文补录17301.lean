import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第三条（节选）　本条例所称公共信用信息，是指国家机关、法律法规授权的具有管理公共事务职能的组织等（以下简称信息提供主体），在依法履行职责、提供服务过程中产生和获取的反映具有完全民事行为能力的自然人、法人和非法人组织（以下简称信息主体）信用状况的信息。
地方用语在完整释义下的个案归类
-/
def check_5798ff94b3e4_3 : Rule :=
  ⟨"公共信用信息", "国家机关、法律法规授权的具有管理公共事务职能的组织等（以下简称信息提供主体），在依法履行职责、提供服务过程中产生和获取的反映具有完全民事行为能力的自然人、法人和非法人组织（以下简称信息主体）信用状况的信息"⟩
theorem rule_5798ff94b3e4_3 (e : Review) :
    assess check_5798ff94b3e4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5798ff94b3e4_3.term = .yes ∧
      ((e.description check_5798ff94b3e4_3.meaning = .yes ∧ e.usage check_5798ff94b3e4_3.term = .no) ∨
       (e.description check_5798ff94b3e4_3.meaning = .no ∧ e.usage check_5798ff94b3e4_3.term = .yes)) :=
  conflict_iff check_5798ff94b3e4_3 e
example : tests check_5798ff94b3e4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三条（节选）　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_8259e09b21f0_3 : Rule :=
  ⟨"公安机关警务辅助人员（以下简称辅警）", "根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_8259e09b21f0_3 (e : Review) :
    assess check_8259e09b21f0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8259e09b21f0_3.term = .yes ∧
      ((e.description check_8259e09b21f0_3.meaning = .yes ∧ e.usage check_8259e09b21f0_3.term = .no) ∨
       (e.description check_8259e09b21f0_3.meaning = .no ∧ e.usage check_8259e09b21f0_3.term = .yes)) :=
  conflict_iff check_8259e09b21f0_3 e
example : tests check_8259e09b21f0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十一条（节选）　本条例所称货运经营，是指具有商业性质的道路货物运输活动，包括普通货运、货物专用运输、大型物件运输和危险货物运输。
地方用语在完整释义下的个案归类
-/
def check_2b44766a6920_21 : Rule :=
  ⟨"货运经营", "具有商业性质的道路货物运输活动，包括普通货运、货物专用运输、大型物件运输和危险货物运输"⟩
theorem rule_2b44766a6920_21 (e : Review) :
    assess check_2b44766a6920_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2b44766a6920_21.term = .yes ∧
      ((e.description check_2b44766a6920_21.meaning = .yes ∧ e.usage check_2b44766a6920_21.term = .no) ∨
       (e.description check_2b44766a6920_21.meaning = .no ∧ e.usage check_2b44766a6920_21.term = .yes)) :=
  conflict_iff check_2b44766a6920_21 e
example : tests check_2b44766a6920_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
