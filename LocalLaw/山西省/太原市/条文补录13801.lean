import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十六条（节选）　市住房公积金管理中心可以记录、复制与缴存住房公积金有关的资料。
适用语境与选择办理
-/
def check_9910a0d76cfa_36 : Rule :=
  ⟨"市住房公积金管理中心", "市住房公积金管理中心", "", "记录、复制与缴存住房公积金有关的资料", .choice⟩
theorem rule_9910a0d76cfa_36 (e : Evidence) :
    review check_9910a0d76cfa_36 e = outcome check_9910a0d76cfa_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9910a0d76cfa_36.context = .yes ∧ e.party check_9910a0d76cfa_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9910a0d76cfa_36.action = .yes ∧ qualification check_9910a0d76cfa_36 e = .yes :=
  review_iff check_9910a0d76cfa_36 e
example : tests check_9910a0d76cfa_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第九条（节选）　任何单位和个人均有权对违法养犬行为进行劝阻、举报和投诉。
适用语境与行使权利
-/
def check_8d9d6755b5dc_9 : Rule :=
  ⟨"任何单位和个人均", "任何单位和个人均", "", "对违法养犬行为进行劝阻、举报和投诉", .right⟩
theorem rule_8d9d6755b5dc_9 (e : Evidence) :
    review check_8d9d6755b5dc_9 e = outcome check_8d9d6755b5dc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9d6755b5dc_9.context = .yes ∧ e.party check_8d9d6755b5dc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9d6755b5dc_9.action = .yes ∧ qualification check_8d9d6755b5dc_9 e = .yes :=
  review_iff check_8d9d6755b5dc_9 e
example : tests check_8d9d6755b5dc_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三十一条（节选）　单位、个人开办犬只养殖场应当依法批准。
限定方式与履行义务
-/
def check_8d9d6755b5dc_31 : Rule :=
  ⟨"单位、个人开办犬只养殖场", "单位、个人开办犬只养殖场", "依法", "批准", .duty⟩
theorem rule_8d9d6755b5dc_31 (e : Evidence) :
    review check_8d9d6755b5dc_31 e = outcome check_8d9d6755b5dc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9d6755b5dc_31.context = .yes ∧ e.party check_8d9d6755b5dc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9d6755b5dc_31.action = .yes ∧ qualification check_8d9d6755b5dc_31 e = .yes :=
  review_iff check_8d9d6755b5dc_31 e
example : tests check_8d9d6755b5dc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十四条（节选）　市、县（市、区）人民政府有关部门、街道办事处、乡（镇）人民政府、居（村）民委员会、驻社区单位以及物业服务企业等应当共建互补，加强城乡社区环境综合治理，做好社区环境绿化、垃圾分类、水资源再生利用等工作，美化社区人居环境。
适用语境与履行义务
-/
def check_d8e921adfebe_14 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门、街道办事处、乡（镇）人民政府、居（村）民委员会、驻社区单位以及物业服务企业等", "市、县（市、区）人民政府有关部门、街道办事处、乡（镇）人民政府、居（村）民委员会、驻社区单位以及物业服务企业等", "", "共建互补，加强城乡社区环境综合治理，做好社区环境绿化、垃圾分类、水资源再生利用等工作，美化社区人居环境", .duty⟩
theorem rule_d8e921adfebe_14 (e : Evidence) :
    review check_d8e921adfebe_14 e = outcome check_d8e921adfebe_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_14.context = .yes ∧ e.party check_d8e921adfebe_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_14.action = .yes ∧ qualification check_d8e921adfebe_14 e = .yes :=
  review_iff check_d8e921adfebe_14 e
example : tests check_d8e921adfebe_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十五条（节选）　县（市、区）人民政府应当在社区设立公共服务窗口，为居民提供服务。
适用语境与履行义务
-/
def check_d8e921adfebe_35 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "在社区设立公共服务窗口，为居民提供服务", .duty⟩
theorem rule_d8e921adfebe_35 (e : Evidence) :
    review check_d8e921adfebe_35 e = outcome check_d8e921adfebe_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_35.context = .yes ∧ e.party check_d8e921adfebe_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_35.action = .yes ∧ qualification check_d8e921adfebe_35 e = .yes :=
  review_iff check_d8e921adfebe_35 e
example : tests check_d8e921adfebe_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十八条（节选）　新建二次供水设施应当与建筑物主体工程同时设计、同时施工、同时验收。
适用语境与履行义务
-/
def check_ab59f7882512_18 : Rule :=
  ⟨"新建二次供水设施", "新建二次供水设施", "", "与建筑物主体工程同时设计、同时施工、同时验收", .duty⟩
theorem rule_ab59f7882512_18 (e : Evidence) :
    review check_ab59f7882512_18 e = outcome check_ab59f7882512_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab59f7882512_18.context = .yes ∧ e.party check_ab59f7882512_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab59f7882512_18.action = .yes ∧ qualification check_ab59f7882512_18 e = .yes :=
  review_iff check_ab59f7882512_18 e
example : tests check_ab59f7882512_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十七条（节选）　有灯光照明设施的广告牌、霓虹灯等，应当在规定时段内开启灯光照明设施。
适用语境与履行义务
-/
def check_ade98f2ce3fb_17 : Rule :=
  ⟨"有灯光照明设施的广告牌、霓虹灯等", "有灯光照明设施的广告牌、霓虹灯等", "", "在规定时段内开启灯光照明设施", .duty⟩
theorem rule_ade98f2ce3fb_17 (e : Evidence) :
    review check_ade98f2ce3fb_17 e = outcome check_ade98f2ce3fb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ade98f2ce3fb_17.context = .yes ∧ e.party check_ade98f2ce3fb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ade98f2ce3fb_17.action = .yes ∧ qualification check_ade98f2ce3fb_17 e = .yes :=
  review_iff check_ade98f2ce3fb_17 e
example : tests check_ade98f2ce3fb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
