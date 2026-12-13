import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第三条（节选）　本条例所称义务植树，是指适龄公民为国土绿化无报酬地完成一定劳动量的整地、育苗、种树、管护及其他履行义务植树尽责形式的活动。
地方用语在完整释义下的个案归类
-/
def check_dee6175aa738_3 : Rule :=
  ⟨"义务植树", "适龄公民为国土绿化无报酬地完成一定劳动量的整地、育苗、种树、管护及其他履行义务植树尽责形式的活动"⟩
theorem rule_dee6175aa738_3 (e : Review) :
    assess check_dee6175aa738_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dee6175aa738_3.term = .yes ∧
      ((e.description check_dee6175aa738_3.meaning = .yes ∧ e.usage check_dee6175aa738_3.term = .no) ∨
       (e.description check_dee6175aa738_3.meaning = .no ∧ e.usage check_dee6175aa738_3.term = .yes)) :=
  conflict_iff check_dee6175aa738_3 e
example : tests check_dee6175aa738_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第二条（节选）　本条例所称客运出租汽车（以下简称出租汽车），是指依法取得经营许可，并且按照乘客或者用户需求提供客运服务或者包租服务的巡游出租汽车。
地方用语在完整释义下的个案归类
-/
def check_c8cff48f3701_2 : Rule :=
  ⟨"客运出租汽车（以下简称出租汽车）", "依法取得经营许可，并且按照乘客或者用户需求提供客运服务或者包租服务的巡游出租汽车"⟩
theorem rule_c8cff48f3701_2 (e : Review) :
    assess check_c8cff48f3701_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c8cff48f3701_2.term = .yes ∧
      ((e.description check_c8cff48f3701_2.meaning = .yes ∧ e.usage check_c8cff48f3701_2.term = .no) ∨
       (e.description check_c8cff48f3701_2.meaning = .no ∧ e.usage check_c8cff48f3701_2.term = .yes)) :=
  conflict_iff check_c8cff48f3701_2 e
example : tests check_c8cff48f3701_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二条（节选）　本条例所称生活垃圾，是指单位和个人在日常生活中或者在为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_2ca310dfe2c6_2 : Rule :=
  ⟨"生活垃圾", "单位和个人在日常生活中或者在为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_2ca310dfe2c6_2 (e : Review) :
    assess check_2ca310dfe2c6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2ca310dfe2c6_2.term = .yes ∧
      ((e.description check_2ca310dfe2c6_2.meaning = .yes ∧ e.usage check_2ca310dfe2c6_2.term = .no) ∨
       (e.description check_2ca310dfe2c6_2.meaning = .no ∧ e.usage check_2ca310dfe2c6_2.term = .yes)) :=
  conflict_iff check_2ca310dfe2c6_2 e
example : tests check_2ca310dfe2c6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二条（节选）　本条例所称急救网络医院，是指接受银川市紧急救援中心指令，承担院前医疗急救任务的市域内自治区、市、县（市、区）级各类医疗机构。
地方用语在完整释义下的个案归类
-/
def check_ce036b029e1f_2 : Rule :=
  ⟨"急救网络医院", "接受银川市紧急救援中心指令，承担院前医疗急救任务的市域内自治区、市、县（市、区）级各类医疗机构"⟩
theorem rule_ce036b029e1f_2 (e : Review) :
    assess check_ce036b029e1f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ce036b029e1f_2.term = .yes ∧
      ((e.description check_ce036b029e1f_2.meaning = .yes ∧ e.usage check_ce036b029e1f_2.term = .no) ∨
       (e.description check_ce036b029e1f_2.meaning = .no ∧ e.usage check_ce036b029e1f_2.term = .yes)) :=
  conflict_iff check_ce036b029e1f_2 e
example : tests check_ce036b029e1f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
