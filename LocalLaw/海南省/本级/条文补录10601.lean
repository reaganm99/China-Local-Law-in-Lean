import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十八条（节选）　常务委员会全体会议听取报告后，由分组会议、联组会议或者全体会议进行审议。
所列节点之后的承办核对
-/
def check_03894ebd38e9_28 : Rule :=
  ⟨"常务委员会全体会议听取报告后", .later, "分组会议、联组会议或者全体会议进行审议"⟩
theorem rule_03894ebd38e9_28 (e : Evidence) :
    review check_03894ebd38e9_28 e = .recorded ↔ e.scope check_03894ebd38e9_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_03894ebd38e9_28 e = .yes ∧ e.office check_03894ebd38e9_28.handling = .yes ∧
      e.action check_03894ebd38e9_28.handling = .yes :=
  recorded_iff check_03894ebd38e9_28 e
example : tests check_03894ebd38e9_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十二条（节选）　一个代表团或者省人民代表大会代表十人以上联名提出的地方性法规案，经主席团决定列入大会议程的，由代表团团长或者联名的代表推荐一人向大会全体会议作说明。
明示前提的承办核对
-/
def check_f96c7ddec92d_22 : Rule :=
  ⟨"一个代表团或者省人民代表大会代表十人以上联名提出的地方性法规案，经主席团决定列入大会议程的", .ifCase, "代表团团长或者联名的代表推荐一人向大会全体会议作说明"⟩
theorem rule_f96c7ddec92d_22 (e : Evidence) :
    review check_f96c7ddec92d_22 e = .recorded ↔ e.scope check_f96c7ddec92d_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f96c7ddec92d_22 e = .yes ∧ e.office check_f96c7ddec92d_22.handling = .yes ∧
      e.action check_f96c7ddec92d_22.handling = .yes :=
  recorded_iff check_f96c7ddec92d_22 e
example : tests check_f96c7ddec92d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十条（节选）　选民登记结束后，由选举委员会在选举日的二十日以前公布选民名单，并发给选民证。
所列节点之后的承办核对
-/
def check_0c99e12c1a6d_30 : Rule :=
  ⟨"选民登记结束后", .later, "选举委员会在选举日的二十日以前公布选民名单，并发给选民证"⟩
theorem rule_0c99e12c1a6d_30 (e : Evidence) :
    review check_0c99e12c1a6d_30 e = .recorded ↔ e.scope check_0c99e12c1a6d_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0c99e12c1a6d_30 e = .yes ∧ e.office check_0c99e12c1a6d_30.handling = .yes ∧
      e.action check_0c99e12c1a6d_30.handling = .yes :=
  recorded_iff check_0c99e12c1a6d_30 e
example : tests check_0c99e12c1a6d_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十五条（节选）　开垦者拒不签订承包合同、缴纳承包费的，由集体经济组织收回其开垦的土地，依法发包给本集体经济组织成员。
明示前提的承办核对
-/
def check_12f4262db827_15 : Rule :=
  ⟨"开垦者拒不签订承包合同、缴纳承包费的", .ifCase, "集体经济组织收回其开垦的土地，依法发包给本集体经济组织成员"⟩
theorem rule_12f4262db827_15 (e : Evidence) :
    review check_12f4262db827_15 e = .recorded ↔ e.scope check_12f4262db827_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12f4262db827_15 e = .yes ∧ e.office check_12f4262db827_15.handling = .yes ∧
      e.action check_12f4262db827_15.handling = .yes :=
  recorded_iff check_12f4262db827_15 e
example : tests check_12f4262db827_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第十三条（节选）　村民代表变动的，由村民委员会向村民公告。
明示前提的承办核对
-/
def check_c0a2890281fb_13 : Rule :=
  ⟨"村民代表变动的", .ifCase, "村民委员会向村民公告"⟩
theorem rule_c0a2890281fb_13 (e : Evidence) :
    review check_c0a2890281fb_13 e = .recorded ↔ e.scope check_c0a2890281fb_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c0a2890281fb_13 e = .yes ∧ e.office check_c0a2890281fb_13.handling = .yes ∧
      e.action check_c0a2890281fb_13.handling = .yes :=
  recorded_iff check_c0a2890281fb_13 e
example : tests check_c0a2890281fb_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十二条（节选）　涉及省与市、县、自治县政府间的政府非税收入分成比例，由省人民政府或者其财政部门按照成本补偿、统筹调剂以及事权与收入相匹配的原则确定。
明列事项的承办核对
-/
def check_0c926f0b3f59_22 : Rule :=
  ⟨"涉及省与市、县、自治县政府间的政府非税收入分成比例", .matter, "省人民政府或者其财政部门按照成本补偿、统筹调剂以及事权与收入相匹配的原则确定"⟩
theorem rule_0c926f0b3f59_22 (e : Evidence) :
    review check_0c926f0b3f59_22 e = .recorded ↔ e.scope check_0c926f0b3f59_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0c926f0b3f59_22 e = .yes ∧ e.office check_0c926f0b3f59_22.handling = .yes ∧
      e.action check_0c926f0b3f59_22.handling = .yes :=
  recorded_iff check_0c926f0b3f59_22 e
example : tests check_0c926f0b3f59_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十五条（节选）　在村民委员会选举大会召开过程中，村民选举委员会不依法履行职责，致使选举大会不能按规定程序完成的，由乡镇人民政府选举工作指导机构负责主持完成选举大会。
明示前提的承办核对
-/
def check_95be9d924bec_15 : Rule :=
  ⟨"在村民委员会选举大会召开过程中，村民选举委员会不依法履行职责，致使选举大会不能按规定程序完成的", .ifCase, "乡镇人民政府选举工作指导机构负责主持完成选举大会"⟩
theorem rule_95be9d924bec_15 (e : Evidence) :
    review check_95be9d924bec_15 e = .recorded ↔ e.scope check_95be9d924bec_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_95be9d924bec_15 e = .yes ∧ e.office check_95be9d924bec_15.handling = .yes ∧
      e.action check_95be9d924bec_15.handling = .yes :=
  recorded_iff check_95be9d924bec_15 e
example : tests check_95be9d924bec_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十四条（节选）　对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施，由所在地市、县、自治县人民政府组织相关主管部门与有关单位确定管理维护主体，落实安全管理责任。
明列事项的承办核对
-/
def check_bdadb3aadfc6_14 : Rule :=
  ⟨"对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施", .matter, "所在地市、县、自治县人民政府组织相关主管部门与有关单位确定管理维护主体，落实安全管理责任"⟩
theorem rule_bdadb3aadfc6_14 (e : Evidence) :
    review check_bdadb3aadfc6_14 e = .recorded ↔ e.scope check_bdadb3aadfc6_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bdadb3aadfc6_14 e = .yes ∧ e.office check_bdadb3aadfc6_14.handling = .yes ∧
      e.action check_bdadb3aadfc6_14.handling = .yes :=
  recorded_iff check_bdadb3aadfc6_14 e
example : tests check_bdadb3aadfc6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
