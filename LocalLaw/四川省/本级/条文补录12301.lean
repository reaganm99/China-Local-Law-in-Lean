import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五条（节选）　村级农村集体经济组织发包的，不得改变村内各组级农村集体经济组织农民集体所有的土地的所有权。
触发事实下的禁令记录
-/
def check_80fe59cdfa5f_5 : Rule :=
  ⟨"村级农村集体经济组织发包的", "", "改变村内各组级农村集体经济组织农民集体所有的土地的所有权", .condition, .ban⟩
theorem rule_80fe59cdfa5f_5 (e : Evidence) :
    review check_80fe59cdfa5f_5 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_80fe59cdfa5f_5.condition = .yes ∧
      e.sameSubject check_80fe59cdfa5f_5.subject = .yes ∧ stageFact check_80fe59cdfa5f_5 e = .yes ∧
      e.occurrence check_80fe59cdfa5f_5.action = .yes :=
  positive_iff check_80fe59cdfa5f_5 e
example : tests check_80fe59cdfa5f_5 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十二条（节选）　农民专业合作社成员依法以土地经营权、林权等出资的，出资年限不得超过耕地、林地和草地等承包期的剩余期限。
触发事实下的禁令记录
-/
def check_9c84d3cee64d_12 : Rule :=
  ⟨"农民专业合作社成员依法以土地经营权、林权等出资的", "出资年限", "超过耕地、林地和草地等承包期的剩余期限", .condition, .ban⟩
theorem rule_9c84d3cee64d_12 (e : Evidence) :
    review check_9c84d3cee64d_12 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_9c84d3cee64d_12.condition = .yes ∧
      e.sameSubject check_9c84d3cee64d_12.subject = .yes ∧ stageFact check_9c84d3cee64d_12 e = .yes ∧
      e.occurrence check_9c84d3cee64d_12.action = .yes :=
  positive_iff check_9c84d3cee64d_12 e
example : tests check_9c84d3cee64d_12 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十七条（节选）　土地征收经依法批准，并实施补偿、安置后，已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定履行腾退土地和房屋的义务，经催告后仍不履行的，市（州）、县（市、区）人民政府可以作出要求履行协议的书面决定。
触发事实下的可选路径记录
-/
def check_151546df6503_47 : Rule :=
  ⟨"土地征收经依法批准，并实施补偿、安置后，已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定履行腾退土地和房屋的义务，经催告后仍不履行的", "市（州）、县（市、区）人民政府", "作出要求履行协议的书面决定", .condition, .option⟩
theorem rule_151546df6503_47 (e : Evidence) :
    review check_151546df6503_47 e = .selected ↔ e.scope = .yes ∧ e.facts check_151546df6503_47.condition = .yes ∧
      e.sameSubject check_151546df6503_47.subject = .yes ∧ stageFact check_151546df6503_47 e = .yes ∧
      e.occurrence check_151546df6503_47.action = .yes :=
  positive_iff check_151546df6503_47 e
example : tests check_151546df6503_47 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十七条（节选）　夫妻共同租用的房屋，离婚后由女方继续租用，或者女方另行租房居住有经济困难的，男方应当给予适当的经济帮助。
触发事实下的义务记录
-/
def check_b7a8eaecd83d_37 : Rule :=
  ⟨"夫妻共同租用的房屋，离婚后由女方继续租用，或者女方另行租房居住有经济困难的", "男方", "给予适当的经济帮助", .condition, .duty⟩
theorem rule_b7a8eaecd83d_37 (e : Evidence) :
    review check_b7a8eaecd83d_37 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b7a8eaecd83d_37.condition = .yes ∧
      e.sameSubject check_b7a8eaecd83d_37.subject = .yes ∧ stageFact check_b7a8eaecd83d_37 e = .yes ∧
      e.occurrence check_b7a8eaecd83d_37.action = .yes :=
  positive_iff check_b7a8eaecd83d_37 e
example : tests check_b7a8eaecd83d_37 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十九条（节选）　一方当事人不履行调解协议的，另一方当事人可以向有权机关请求处理或者向人民法院起诉。
触发事实下的可选路径记录
-/
def check_93e482a949c5_29 : Rule :=
  ⟨"一方当事人不履行调解协议的", "另一方当事人", "向有权机关请求处理或者向人民法院起诉", .condition, .option⟩
theorem rule_93e482a949c5_29 (e : Evidence) :
    review check_93e482a949c5_29 e = .selected ↔ e.scope = .yes ∧ e.facts check_93e482a949c5_29.condition = .yes ∧
      e.sameSubject check_93e482a949c5_29.subject = .yes ∧ stageFact check_93e482a949c5_29 e = .yes ∧
      e.occurrence check_93e482a949c5_29.action = .yes :=
  positive_iff check_93e482a949c5_29 e
example : tests check_93e482a949c5_29 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十条（节选）　启动房屋征收程序前，房屋征收部门应当组织征求房屋所有权人的意见，进行先行协商。
前置时点下的义务记录
-/
def check_22082081f069_10 : Rule :=
  ⟨"启动房屋征收程序前", "房屋征收部门", "组织征求房屋所有权人的意见，进行先行协商", .before, .duty⟩
theorem rule_22082081f069_10 (e : Evidence) :
    review check_22082081f069_10 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_22082081f069_10.condition = .yes ∧
      e.sameSubject check_22082081f069_10.subject = .yes ∧ stageFact check_22082081f069_10 e = .yes ∧
      e.occurrence check_22082081f069_10.action = .yes :=
  positive_iff check_22082081f069_10 e
example : tests check_22082081f069_10 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十九条（节选）　按照国家和省规定需要有关部门批准、核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发选址意见书。
前置时点下的义务记录
-/
def check_8797dac80494_39 : Rule :=
  ⟨"按照国家和省规定需要有关部门批准、核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关部门批准或者核准前", "", "向城乡规划主管部门申请核发选址意见书", .before, .duty⟩
theorem rule_8797dac80494_39 (e : Evidence) :
    review check_8797dac80494_39 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8797dac80494_39.condition = .yes ∧
      e.sameSubject check_8797dac80494_39.subject = .yes ∧ stageFact check_8797dac80494_39 e = .yes ∧
      e.occurrence check_8797dac80494_39.action = .yes :=
  positive_iff check_8797dac80494_39 e
example : tests check_8797dac80494_39 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十二条（节选）　未成年人住所地的居民委员会、村民委员会、妇联，未成年人的父母或者其他监护人所在单位，以及中小学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的，应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
触发事实下的义务记录
-/
def check_d190300b76ac_12 : Rule :=
  ⟨"未成年人住所地的居民委员会、村民委员会、妇联，未成年人的父母或者其他监护人所在单位，以及中小学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的", "", "予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .condition, .duty⟩
theorem rule_d190300b76ac_12 (e : Evidence) :
    review check_d190300b76ac_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d190300b76ac_12.condition = .yes ∧
      e.sameSubject check_d190300b76ac_12.subject = .yes ∧ stageFact check_d190300b76ac_12 e = .yes ∧
      e.occurrence check_d190300b76ac_12.action = .yes :=
  positive_iff check_d190300b76ac_12 e
example : tests check_d190300b76ac_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十九条（节选）　未成年人的父母离婚时，应当妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见。
办理场合下的义务记录
-/
def check_fc14fff78fca_19 : Rule :=
  ⟨"未成年人的父母离婚时", "", "妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见", .during, .duty⟩
theorem rule_fc14fff78fca_19 (e : Evidence) :
    review check_fc14fff78fca_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fc14fff78fca_19.condition = .yes ∧
      e.sameSubject check_fc14fff78fca_19.subject = .yes ∧ stageFact check_fc14fff78fca_19 e = .yes ∧
      e.occurrence check_fc14fff78fca_19.action = .yes :=
  positive_iff check_fc14fff78fca_19 e
example : tests check_fc14fff78fca_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十条（节选）　利用取水工程（设施）直接从江河、湖泊、水库或者地下取用水资源的，或者直接取用其他取水单位或者个人的退水或者排水的，应当依法办理取水许可证。
触发事实下的义务记录
-/
def check_f870708159c4_40 : Rule :=
  ⟨"利用取水工程（设施）直接从江河、湖泊、水库或者地下取用水资源的，或者直接取用其他取水单位或者个人的退水或者排水的", "", "依法办理取水许可证", .condition, .duty⟩
theorem rule_f870708159c4_40 (e : Evidence) :
    review check_f870708159c4_40 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f870708159c4_40.condition = .yes ∧
      e.sameSubject check_f870708159c4_40.subject = .yes ∧ stageFact check_f870708159c4_40 e = .yes ∧
      e.occurrence check_f870708159c4_40.action = .yes :=
  positive_iff check_f870708159c4_40 e
example : tests check_f870708159c4_40 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十七条（节选）　组织铁路、公路、桥梁、隧道、城市轨道交通、城市道路以及其他大型基础设施项目的可行性研究论证、审查建设方案时，有关部门或者单位应当通知省电信管理机构或者市（州）通信发展协调机构参加，并根据城乡规划、相关专业规划和国家通信工程建设强制性标准，预留电信管线和其他电信设施的建设空间和安全距离。
办理场合下的义务记录
-/
def check_6a83c535926b_17 : Rule :=
  ⟨"组织铁路、公路、桥梁、隧道、城市轨道交通、城市道路以及其他大型基础设施项目的可行性研究论证、审查建设方案时", "有关部门或者单位", "通知省电信管理机构或者市（州）通信发展协调机构参加，并根据城乡规划、相关专业规划和国家通信工程建设强制性标准，预留电信管线和其他电信设施的建设空间和安全距离", .during, .duty⟩
theorem rule_6a83c535926b_17 (e : Evidence) :
    review check_6a83c535926b_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6a83c535926b_17.condition = .yes ∧
      e.sameSubject check_6a83c535926b_17.subject = .yes ∧ stageFact check_6a83c535926b_17 e = .yes ∧
      e.occurrence check_6a83c535926b_17.action = .yes :=
  positive_iff check_6a83c535926b_17 e
example : tests check_6a83c535926b_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十条（节选）　拆除铁路线路安全保护区内的建筑物、构筑物、管道或者设备等，给他人造成损失的，应当依法给予补偿或者采取必要的补救措施。
触发事实下的义务记录
-/
def check_48c372b2187b_20 : Rule :=
  ⟨"拆除铁路线路安全保护区内的建筑物、构筑物、管道或者设备等，给他人造成损失的", "", "依法给予补偿或者采取必要的补救措施", .condition, .duty⟩
theorem rule_48c372b2187b_20 (e : Evidence) :
    review check_48c372b2187b_20 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_48c372b2187b_20.condition = .yes ∧
      e.sameSubject check_48c372b2187b_20.subject = .yes ∧ stageFact check_48c372b2187b_20 e = .yes ∧
      e.occurrence check_48c372b2187b_20.action = .yes :=
  positive_iff check_48c372b2187b_20 e
example : tests check_48c372b2187b_20 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十四条（节选）　高速公路服务区对外承包、租赁经营的，其承包、租赁经营期不得超过高速公路收费期。
触发事实下的禁令记录
-/
def check_e5669cdbddaf_34 : Rule :=
  ⟨"高速公路服务区对外承包、租赁经营的", "其承包、租赁经营期", "超过高速公路收费期", .condition, .ban⟩
theorem rule_e5669cdbddaf_34 (e : Evidence) :
    review check_e5669cdbddaf_34 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_e5669cdbddaf_34.condition = .yes ∧
      e.sameSubject check_e5669cdbddaf_34.subject = .yes ∧ stageFact check_e5669cdbddaf_34 e = .yes ∧
      e.occurrence check_e5669cdbddaf_34.action = .yes :=
  positive_iff check_e5669cdbddaf_34 e
example : tests check_e5669cdbddaf_34 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

end LocalLaw.Supplement
