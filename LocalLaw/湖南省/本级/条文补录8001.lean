import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第八条（节选）　除法律、行政法规另有规定外，涉及经营主体的经营许可事项不得作为登记的前置条件；
另有规定例外核对
-/
def check_383ee5cc2574_8 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，涉及经营主体的经营许可事项不得作为登记的前置条件", .law, [.administrative], false⟩
theorem rule_383ee5cc2574_8 (e : Evidence) :
    review check_383ee5cc2574_8 e = branch check_383ee5cc2574_8 ↔ matched check_383ee5cc2574_8 e :=
  branch_iff check_383ee5cc2574_8 e
example : tests check_383ee5cc2574_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第十四条（节选）　除法律、行政法规另有规定外，行业协会商会不得强制市场主体入会或者阻碍其退会；
另有规定例外核对
-/
def check_383ee5cc2574_14 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，行业协会商会不得强制市场主体入会或者阻碍其退会", .law, [.administrative], false⟩
theorem rule_383ee5cc2574_14 (e : Evidence) :
    review check_383ee5cc2574_14 e = branch check_383ee5cc2574_14 ↔ matched check_383ee5cc2574_14 e :=
  branch_iff check_383ee5cc2574_14 e
example : tests check_383ee5cc2574_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十九条（节选）　除法律、法规另有规定外，各级人民政府和有关部门签发的电子证照应当向省一体化政务服务平台电子证照库实时归集。
另有规定例外核对
-/
def check_383ee5cc2574_29 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，各级人民政府和有关部门签发的电子证照应当向省一体化政务服务平台电子证照库实时归集", .law, [.regulation], false⟩
theorem rule_383ee5cc2574_29 (e : Evidence) :
    review check_383ee5cc2574_29 e = branch check_383ee5cc2574_29 ↔ matched check_383ee5cc2574_29 e :=
  branch_iff check_383ee5cc2574_29 e
example : tests check_383ee5cc2574_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十一条（节选）　除法律、行政法规另有规定的外，农民专业合作社自办理工商登记之日起三年内免缴行政事业性收费。
另有规定例外核对
-/
def check_f303f6afd141_21 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "的外，农民专业合作社自办理工商登记之日起三年内免缴行政事业性收费", .law, [.administrative], false⟩
theorem rule_f303f6afd141_21 (e : Evidence) :
    review check_f303f6afd141_21 e = branch check_f303f6afd141_21 ↔ matched check_f303f6afd141_21 e :=
  branch_iff check_f303f6afd141_21 e
example : tests check_f303f6afd141_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十条（节选）　当事人双方另有约定的，从其约定。
另有约定援引核对
-/
def check_043552042f00_40 : Rule :=
  ⟨"", "当事人双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_043552042f00_40 (e : Evidence) :
    review check_043552042f00_40 e = branch check_043552042f00_40 ↔ matched check_043552042f00_40 e :=
  branch_iff check_043552042f00_40 e
example : tests check_043552042f00_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第十二条（节选）　可以通过公共数据资源平台共享获取的数据，不得重复采集，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_466adab482f1_12 : Rule :=
  ⟨"可以通过公共数据资源平台共享获取的数据，不得重复采集，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_466adab482f1_12 (e : Evidence) :
    review check_466adab482f1_12 e = branch check_466adab482f1_12 ↔ matched check_466adab482f1_12 e :=
  branch_iff check_466adab482f1_12 e
example : tests check_466adab482f1_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十九条（节选）　除法律、法规另有规定的外，未经消费者本人同意，经营者不得以任何理由将其知悉的消费者个人信息透露给第三人。
另有规定例外核对
-/
def check_9719d3949c56_29 : Rule :=
  ⟨"除", "法律、法规另有规定", "的外，未经消费者本人同意，经营者不得以任何理由将其知悉的消费者个人信息透露给第三人", .law, [.regulation], false⟩
theorem rule_9719d3949c56_29 (e : Evidence) :
    review check_9719d3949c56_29 e = branch check_9719d3949c56_29 ↔ matched check_9719d3949c56_29 e :=
  branch_iff check_9719d3949c56_29 e
example : tests check_9719d3949c56_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十五条（节选）　查询期限届满的，社会信用信息共享平台不得提供查询服务，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_891491d45673_35 : Rule :=
  ⟨"查询期限届满的，社会信用信息共享平台不得提供查询服务，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_891491d45673_35 (e : Evidence) :
    review check_891491d45673_35 e = branch check_891491d45673_35 ↔ matched check_891491d45673_35 e :=
  branch_iff check_891491d45673_35 e
example : tests check_891491d45673_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十六条（节选）　执收单位不得当场收缴现款，但法律、法规、规章另有规定的除外；
另有规定例外核对
-/
def check_a3755dbfc8d0_16 : Rule :=
  ⟨"执收单位不得当场收缴现款，但", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_a3755dbfc8d0_16 (e : Evidence) :
    review check_a3755dbfc8d0_16 e = branch check_a3755dbfc8d0_16 ↔ matched check_a3755dbfc8d0_16 e :=
  branch_iff check_a3755dbfc8d0_16 e
example : tests check_a3755dbfc8d0_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
