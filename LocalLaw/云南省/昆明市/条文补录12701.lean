import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第五十一条（节选）　本条例所称公共汽车客运服务设施，是指为公共汽车客运服务的枢纽站、客运站、首末站、中途停靠站等场站设施，以及专用道、信息管理等配套设施。
本法规术语与完整定义的双向比对
-/
def check_d63762267307_51 : Rule :=
  ⟨"公共汽车客运服务设施", "为公共汽车客运服务的枢纽站、客运站、首末站、中途停靠站等场站设施，以及专用道、信息管理等配套设施"⟩
theorem rule_d63762267307_51 (e : Review) :
    assess check_d63762267307_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d63762267307_51.term = .yes ∧
      ((e.description check_d63762267307_51.meaning = .yes ∧ e.usage check_d63762267307_51.term = .no) ∨
       (e.description check_d63762267307_51.meaning = .no ∧ e.usage check_d63762267307_51.term = .yes)) :=
  conflict_iff check_d63762267307_51 e
example : tests check_d63762267307_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二条（节选）　本条例所称城市轨道交通，是指地铁、轻轨、有轨电车等城市轨道公共客运交通系统。
本法规术语与完整定义的双向比对
-/
def check_9fe057337e06_2 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨、有轨电车等城市轨道公共客运交通系统"⟩
theorem rule_9fe057337e06_2 (e : Review) :
    assess check_9fe057337e06_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9fe057337e06_2.term = .yes ∧
      ((e.description check_9fe057337e06_2.meaning = .yes ∧ e.usage check_9fe057337e06_2.term = .no) ∨
       (e.description check_9fe057337e06_2.meaning = .no ∧ e.usage check_9fe057337e06_2.term = .yes)) :=
  conflict_iff check_9fe057337e06_2 e
example : tests check_9fe057337e06_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二条（节选）　本条例所称城市道路，是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁、隧道及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_683f3652a228_2 : Rule :=
  ⟨"城市道路", "城市供车辆、行人通行的，具备一定技术条件的道路、桥梁、隧道及其附属设施"⟩
theorem rule_683f3652a228_2 (e : Review) :
    assess check_683f3652a228_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_683f3652a228_2.term = .yes ∧
      ((e.description check_683f3652a228_2.meaning = .yes ∧ e.usage check_683f3652a228_2.term = .no) ∨
       (e.description check_683f3652a228_2.meaning = .no ∧ e.usage check_683f3652a228_2.term = .yes)) :=
  conflict_iff check_683f3652a228_2 e
example : tests check_683f3652a228_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第二条（节选）　本条例所称的客运出租汽车，是指依法取得经营资质，为乘客提供客运服务，按照行驶里程和时间收费的七座以下乘用车。
本法规术语与完整定义的双向比对
-/
def check_b8e5cba23f30_2 : Rule :=
  ⟨"客运出租汽车", "依法取得经营资质，为乘客提供客运服务，按照行驶里程和时间收费的七座以下乘用车"⟩
theorem rule_b8e5cba23f30_2 (e : Review) :
    assess check_b8e5cba23f30_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b8e5cba23f30_2.term = .yes ∧
      ((e.description check_b8e5cba23f30_2.meaning = .yes ∧ e.usage check_b8e5cba23f30_2.term = .no) ∨
       (e.description check_b8e5cba23f30_2.meaning = .no ∧ e.usage check_b8e5cba23f30_2.term = .yes)) :=
  conflict_iff check_b8e5cba23f30_2 e
example : tests check_b8e5cba23f30_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第三十八条（节选）　本条例所称旅游业监察，是指市、县（市、区）旅游行政主管部门及其旅游监察机构，依法对旅游经营者和旅游从业人员的经营行为、旅游综合服务质量、旅游安全进行监督管理。
本法规术语与完整定义的双向比对
-/
def check_16951e37d460_38 : Rule :=
  ⟨"旅游业监察", "市、县（市、区）旅游行政主管部门及其旅游监察机构，依法对旅游经营者和旅游从业人员的经营行为、旅游综合服务质量、旅游安全进行监督管理"⟩
theorem rule_16951e37d460_38 (e : Review) :
    assess check_16951e37d460_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16951e37d460_38.term = .yes ∧
      ((e.description check_16951e37d460_38.meaning = .yes ∧ e.usage check_16951e37d460_38.term = .no) ∨
       (e.description check_16951e37d460_38.meaning = .no ∧ e.usage check_16951e37d460_38.term = .yes)) :=
  conflict_iff check_16951e37d460_38 e
example : tests check_16951e37d460_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二条（节选）　本条例所称的档案，是指国家机关、社会团体、企业事业单位和其他组织及个人从事各种活动直接形成的对国家和社会有保存价值的，以不同载体表现的文字、图表、声像等历史记录。
本法规术语与完整定义的双向比对
-/
def check_89fe06818301_2 : Rule :=
  ⟨"档案", "国家机关、社会团体、企业事业单位和其他组织及个人从事各种活动直接形成的对国家和社会有保存价值的，以不同载体表现的文字、图表、声像等历史记录"⟩
theorem rule_89fe06818301_2 (e : Review) :
    assess check_89fe06818301_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89fe06818301_2.term = .yes ∧
      ((e.description check_89fe06818301_2.meaning = .yes ∧ e.usage check_89fe06818301_2.term = .no) ∨
       (e.description check_89fe06818301_2.meaning = .no ∧ e.usage check_89fe06818301_2.term = .yes)) :=
  conflict_iff check_89fe06818301_2 e
example : tests check_89fe06818301_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三条（节选）　本条例所称知识产权，是指专利权、商标权、著作权、植物新品种权、集成电路布图设计权以及法律、法规规定的其他知识产权。
本法规术语与完整定义的双向比对
-/
def check_6932ab7639aa_3 : Rule :=
  ⟨"知识产权", "专利权、商标权、著作权、植物新品种权、集成电路布图设计权以及法律、法规规定的其他知识产权"⟩
theorem rule_6932ab7639aa_3 (e : Review) :
    assess check_6932ab7639aa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6932ab7639aa_3.term = .yes ∧
      ((e.description check_6932ab7639aa_3.meaning = .yes ∧ e.usage check_6932ab7639aa_3.term = .no) ∨
       (e.description check_6932ab7639aa_3.meaning = .no ∧ e.usage check_6932ab7639aa_3.term = .yes)) :=
  conflict_iff check_6932ab7639aa_3 e
example : tests check_6932ab7639aa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
