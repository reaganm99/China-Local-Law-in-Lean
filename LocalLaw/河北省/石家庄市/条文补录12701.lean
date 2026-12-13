import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第四十八条（节选）　本条例所称养犬人，是指饲养犬只的单位和个人。
本法规术语与完整定义的双向比对
-/
def check_f99258281e6d_48 : Rule :=
  ⟨"养犬人", "饲养犬只的单位和个人"⟩
theorem rule_f99258281e6d_48 (e : Review) :
    assess check_f99258281e6d_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f99258281e6d_48.term = .yes ∧
      ((e.description check_f99258281e6d_48.meaning = .yes ∧ e.usage check_f99258281e6d_48.term = .no) ∨
       (e.description check_f99258281e6d_48.meaning = .no ∧ e.usage check_f99258281e6d_48.term = .yes)) :=
  conflict_iff check_f99258281e6d_48 e
example : tests check_f99258281e6d_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八十五条（节选）　本条例所称非道路移动机械，是指装配有发动机的移动机械和可运输工业设备。
本法规术语与完整定义的双向比对
-/
def check_685506ab50f3_85 : Rule :=
  ⟨"非道路移动机械", "装配有发动机的移动机械和可运输工业设备"⟩
theorem rule_685506ab50f3_85 (e : Review) :
    assess check_685506ab50f3_85 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_685506ab50f3_85.term = .yes ∧
      ((e.description check_685506ab50f3_85.meaning = .yes ∧ e.usage check_685506ab50f3_85.term = .no) ∨
       (e.description check_685506ab50f3_85.meaning = .no ∧ e.usage check_685506ab50f3_85.term = .yes)) :=
  conflict_iff check_685506ab50f3_85 e
example : tests check_685506ab50f3_85 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十五条（节选）　本条例所称山区县是指赞皇县、灵寿县、元氏县、行唐县、井陉县和平山县。
本法规术语与完整定义的双向比对
-/
def check_cf6832bcf45d_35 : Rule :=
  ⟨"山区县", "赞皇县、灵寿县、元氏县、行唐县、井陉县和平山县"⟩
theorem rule_cf6832bcf45d_35 (e : Review) :
    assess check_cf6832bcf45d_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cf6832bcf45d_35.term = .yes ∧
      ((e.description check_cf6832bcf45d_35.meaning = .yes ∧ e.usage check_cf6832bcf45d_35.term = .no) ∨
       (e.description check_cf6832bcf45d_35.meaning = .no ∧ e.usage check_cf6832bcf45d_35.term = .yes)) :=
  conflict_iff check_cf6832bcf45d_35 e
example : tests check_cf6832bcf45d_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三条（节选）　本条例所称“正定古城”，是指《正定历史文化名城保护规划》确定的历史城区范围，包括古城护城河、城墙以内地区及城关地区（东关、西关、南关、北关）。
本法规术语与完整定义的双向比对
-/
def check_705e708effef_3 : Rule :=
  ⟨"“正定古城”", "《正定历史文化名城保护规划》确定的历史城区范围，包括古城护城河、城墙以内地区及城关地区（东关、西关、南关、北关）"⟩
theorem rule_705e708effef_3 (e : Review) :
    assess check_705e708effef_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_705e708effef_3.term = .yes ∧
      ((e.description check_705e708effef_3.meaning = .yes ∧ e.usage check_705e708effef_3.term = .no) ∨
       (e.description check_705e708effef_3.meaning = .no ∧ e.usage check_705e708effef_3.term = .yes)) :=
  conflict_iff check_705e708effef_3 e
example : tests check_705e708effef_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第五十条（节选）　本条例所称游乐船，是指用于水上游玩的非机动船(含帆船)、排筏、飘伞牵曳船、水上摩托、水上飞机、电瓶船、脚踏船等娱乐船舶、艇、筏。
本法规术语与完整定义的双向比对
-/
def check_63307f983d56_50 : Rule :=
  ⟨"游乐船", "用于水上游玩的非机动船(含帆船)、排筏、飘伞牵曳船、水上摩托、水上飞机、电瓶船、脚踏船等娱乐船舶、艇、筏"⟩
theorem rule_63307f983d56_50 (e : Review) :
    assess check_63307f983d56_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_63307f983d56_50.term = .yes ∧
      ((e.description check_63307f983d56_50.meaning = .yes ∧ e.usage check_63307f983d56_50.term = .no) ∨
       (e.description check_63307f983d56_50.meaning = .no ∧ e.usage check_63307f983d56_50.term = .yes)) :=
  conflict_iff check_63307f983d56_50 e
example : tests check_63307f983d56_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三条（节选）　本条例所称轨道交通，是指市域快轨、地铁、轻轨等城市轨道公共客运系统。
本法规术语与完整定义的双向比对
-/
def check_a4c2352d23d0_3 : Rule :=
  ⟨"轨道交通", "市域快轨、地铁、轻轨等城市轨道公共客运系统"⟩
theorem rule_a4c2352d23d0_3 (e : Review) :
    assess check_a4c2352d23d0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a4c2352d23d0_3.term = .yes ∧
      ((e.description check_a4c2352d23d0_3.meaning = .yes ∧ e.usage check_a4c2352d23d0_3.term = .no) ∨
       (e.description check_a4c2352d23d0_3.meaning = .no ∧ e.usage check_a4c2352d23d0_3.term = .yes)) :=
  conflict_iff check_a4c2352d23d0_3 e
example : tests check_a4c2352d23d0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
