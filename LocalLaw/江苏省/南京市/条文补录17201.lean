import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十二条（节选）　卫生健康和医疗保障等行政主管部门应当健全药品配送渠道，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病和多发病的用药需求。
明确要求的主语或事项与履行记录
-/
def check_bec7f38206cb_42 : Rule :=
  ⟨"卫生健康和医疗保障等行政主管部门", .subject, "应当健全药品配送渠道，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病和多发病的用药需求"⟩
theorem rule_bec7f38206cb_42 (e : Evidence) :
    review check_bec7f38206cb_42 e = .supports ↔ e.scope check_bec7f38206cb_42.lead = .yes ∧
      e.subject check_bec7f38206cb_42.lead = .yes ∧ frameMatches check_bec7f38206cb_42 e = .yes ∧ e.excepted = .no ∧
      found check_bec7f38206cb_42 e true = true ∧ found check_bec7f38206cb_42 e false = false :=
  support_iff check_bec7f38206cb_42 e
example : tests check_bec7f38206cb_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十五条（节选）　市、区人民政府和江北新区管理机构应当建立城乡一体的医疗废物收集转运体系，推进医疗废物集中处置设施建设，组织医疗废物协同处置单位开展应急处置设施改造；
明确要求的主语或事项与履行记录
-/
def check_121b064c85d5_55 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .subject, "应当建立城乡一体的医疗废物收集转运体系，推进医疗废物集中处置设施建设，组织医疗废物协同处置单位开展应急处置设施改造"⟩
theorem rule_121b064c85d5_55 (e : Evidence) :
    review check_121b064c85d5_55 e = .supports ↔ e.scope check_121b064c85d5_55.lead = .yes ∧
      e.subject check_121b064c85d5_55.lead = .yes ∧ frameMatches check_121b064c85d5_55 e = .yes ∧ e.excepted = .no ∧
      found check_121b064c85d5_55 e true = true ∧ found check_121b064c85d5_55 e false = false :=
  support_iff check_121b064c85d5_55 e
example : tests check_121b064c85d5_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第二十一条（节选）　机场、长途汽车客运站、火车站、码头、宾馆酒店、旅游景区等应当根据国家、省有关规定和标准建设母婴室、第三卫生间（家庭卫生间）和无障碍设施，配备必要的急救器械、设备和药品。
明确要求的主语或事项与履行记录
-/
def check_f4392cc579cb_21 : Rule :=
  ⟨"机场、长途汽车客运站、火车站、码头、宾馆酒店、旅游景区等", .subject, "应当根据国家、省有关规定和标准建设母婴室、第三卫生间（家庭卫生间）和无障碍设施，配备必要的急救器械、设备和药品"⟩
theorem rule_f4392cc579cb_21 (e : Evidence) :
    review check_f4392cc579cb_21 e = .supports ↔ e.scope check_f4392cc579cb_21.lead = .yes ∧
      e.subject check_f4392cc579cb_21.lead = .yes ∧ frameMatches check_f4392cc579cb_21 e = .yes ∧ e.excepted = .no ∧
      found check_f4392cc579cb_21 e true = true ∧ found check_f4392cc579cb_21 e false = false :=
  support_iff check_f4392cc579cb_21 e
example : tests check_f4392cc579cb_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十八条（节选）　在林地或者林地边缘设置的生产、储存和装卸易燃、易爆物品的工厂、仓库和车站，其周围应当开辟防火隔离带。
明确要求的主语或事项与履行记录
-/
def check_70f6535ed6b5_18 : Rule :=
  ⟨"在林地或者林地边缘设置的生产、储存和装卸易燃、易爆物品的工厂、仓库和车站，其周围", .subject, "应当开辟防火隔离带"⟩
theorem rule_70f6535ed6b5_18 (e : Evidence) :
    review check_70f6535ed6b5_18 e = .supports ↔ e.scope check_70f6535ed6b5_18.lead = .yes ∧
      e.subject check_70f6535ed6b5_18.lead = .yes ∧ frameMatches check_70f6535ed6b5_18 e = .yes ∧ e.excepted = .no ∧
      found check_70f6535ed6b5_18 e true = true ∧ found check_70f6535ed6b5_18 e false = false :=
  support_iff check_70f6535ed6b5_18 e
example : tests check_70f6535ed6b5_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十四条（节选）　突发事件应急指挥调度系统应当与110、119、120、122等城市公共服务平台建立联动机制，协同做好突发事件应急处置工作。
明确要求的主语或事项与履行记录
-/
def check_5567adcc145b_34 : Rule :=
  ⟨"突发事件应急指挥调度系统", .subject, "应当与110、119、120、122等城市公共服务平台建立联动机制，协同做好突发事件应急处置工作"⟩
theorem rule_5567adcc145b_34 (e : Evidence) :
    review check_5567adcc145b_34 e = .supports ↔ e.scope check_5567adcc145b_34.lead = .yes ∧
      e.subject check_5567adcc145b_34.lead = .yes ∧ frameMatches check_5567adcc145b_34 e = .yes ∧ e.excepted = .no ∧
      found check_5567adcc145b_34 e true = true ∧ found check_5567adcc145b_34 e false = false :=
  support_iff check_5567adcc145b_34 e
example : tests check_5567adcc145b_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二十二条（节选）　“110”、“119”、“122”、“12349”等紧急呼叫平台接到患者需要急救的求助信息时，应当予以协助并及时联系市急救中心。
明确要求的办理场合与履行记录
-/
def check_fffddb5d76b9_22 : Rule :=
  ⟨"“110”、“119”、“122”、“12349”等紧急呼叫平台接到患者需要急救的求助信息时，", .event, "应当予以协助并及时联系市急救中心"⟩
theorem rule_fffddb5d76b9_22 (e : Evidence) :
    review check_fffddb5d76b9_22 e = .supports ↔ e.scope check_fffddb5d76b9_22.lead = .yes ∧
      e.subject check_fffddb5d76b9_22.lead = .yes ∧ frameMatches check_fffddb5d76b9_22 e = .yes ∧ e.excepted = .no ∧
      found check_fffddb5d76b9_22 e true = true ∧ found check_fffddb5d76b9_22 e false = false :=
  support_iff check_fffddb5d76b9_22 e
example : tests check_fffddb5d76b9_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二十七条（节选）　急救人员应当接受急救知识和技能培训并考核合格。
明确要求的主语或事项与履行记录
-/
def check_fffddb5d76b9_27 : Rule :=
  ⟨"急救人员", .subject, "应当接受急救知识和技能培训并考核合格"⟩
theorem rule_fffddb5d76b9_27 (e : Evidence) :
    review check_fffddb5d76b9_27 e = .supports ↔ e.scope check_fffddb5d76b9_27.lead = .yes ∧
      e.subject check_fffddb5d76b9_27.lead = .yes ∧ frameMatches check_fffddb5d76b9_27 e = .yes ∧ e.excepted = .no ∧
      found check_fffddb5d76b9_27 e true = true ∧ found check_fffddb5d76b9_27 e false = false :=
  support_iff check_fffddb5d76b9_27 e
example : tests check_fffddb5d76b9_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
