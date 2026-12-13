import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十六条（节选）　招标投标和政府采购应当公开透明、公平公正，
正向行为及其限定核对
-/
def check_ee3cb8939a94_16 : Rule :=
  ⟨"招标投标和政府采购", .duty, none, "公开", "透明、公平公正"⟩
theorem rule_ee3cb8939a94_16 (e : Evidence) :
    review check_ee3cb8939a94_16 e = .fulfilled ∨ review check_ee3cb8939a94_16 e = .exercised ∨
      review check_ee3cb8939a94_16 e = .prohibited ↔ occurred check_ee3cb8939a94_16 e :=
  event_iff check_ee3cb8939a94_16 e
example : tests check_ee3cb8939a94_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十五条（节选）　农贸市场开办者应当依法办理市场主体登记，
正向行为及其限定核对
-/
def check_066b49700ce5_15 : Rule :=
  ⟨"农贸市场开办者", .duty, (some "依法"), "办理", "市场主体登记"⟩
theorem rule_066b49700ce5_15 (e : Evidence) :
    review check_066b49700ce5_15 e = .fulfilled ∨ review check_066b49700ce5_15 e = .exercised ∨
      review check_066b49700ce5_15 e = .prohibited ↔ occurred check_066b49700ce5_15 e :=
  event_iff check_066b49700ce5_15 e
example : tests check_066b49700ce5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_f3d48d5c2350_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_f3d48d5c2350_4 (e : Evidence) :
    review check_f3d48d5c2350_4 e = .fulfilled ∨ review check_f3d48d5c2350_4 e = .exercised ∨
      review check_f3d48d5c2350_4 e = .prohibited ↔ occurred check_f3d48d5c2350_4 e :=
  event_iff check_f3d48d5c2350_4 e
example : tests check_f3d48d5c2350_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_f3d48d5c2350_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_f3d48d5c2350_5 (e : Evidence) :
    review check_f3d48d5c2350_5 e = .fulfilled ∨ review check_f3d48d5c2350_5 e = .exercised ∨
      review check_f3d48d5c2350_5 e = .prohibited ↔ occurred check_f3d48d5c2350_5 e :=
  event_iff check_f3d48d5c2350_5 e
example : tests check_f3d48d5c2350_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_f3d48d5c2350_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_f3d48d5c2350_8 (e : Evidence) :
    review check_f3d48d5c2350_8 e = .fulfilled ∨ review check_f3d48d5c2350_8 e = .exercised ∨
      review check_f3d48d5c2350_8 e = .prohibited ↔ occurred check_f3d48d5c2350_8 e :=
  event_iff check_f3d48d5c2350_8 e
example : tests check_f3d48d5c2350_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_f3d48d5c2350_70 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_f3d48d5c2350_70 (e : Evidence) :
    review check_f3d48d5c2350_70 e = .fulfilled ∨ review check_f3d48d5c2350_70 e = .exercised ∨
      review check_f3d48d5c2350_70 e = .prohibited ↔ occurred check_f3d48d5c2350_70 e :=
  event_iff check_f3d48d5c2350_70 e
example : tests check_f3d48d5c2350_70 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第九条（节选）　任何单位和个人都应当尊重市容和环境卫生作业人员及其劳动成果，
正向行为及其限定核对
-/
def check_0159163edfa0_9 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "尊重", "市容和环境卫生作业人员及其劳动成果"⟩
theorem rule_0159163edfa0_9 (e : Evidence) :
    review check_0159163edfa0_9 e = .fulfilled ∨ review check_0159163edfa0_9 e = .exercised ∨
      review check_0159163edfa0_9 e = .prohibited ↔ occurred check_0159163edfa0_9 e :=
  event_iff check_0159163edfa0_9 e
example : tests check_0159163edfa0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十三条（节选）　责任人应当保持责任区地面干净、立面整洁、设施完好，
正向行为及其限定核对
-/
def check_0159163edfa0_13 : Rule :=
  ⟨"责任人", .duty, none, "保持", "责任区地面干净、立面整洁、设施完好"⟩
theorem rule_0159163edfa0_13 (e : Evidence) :
    review check_0159163edfa0_13 e = .fulfilled ∨ review check_0159163edfa0_13 e = .exercised ∨
      review check_0159163edfa0_13 e = .prohibited ↔ occurred check_0159163edfa0_13 e :=
  event_iff check_0159163edfa0_13 e
example : tests check_0159163edfa0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十条（节选）　景观照明设施的设置单位或者管理单位应当加强设施的维护管理，
正向行为及其限定核对
-/
def check_0159163edfa0_30 : Rule :=
  ⟨"景观照明设施的设置单位或者管理单位", .duty, none, "加强", "设施的维护管理"⟩
theorem rule_0159163edfa0_30 (e : Evidence) :
    review check_0159163edfa0_30 e = .fulfilled ∨ review check_0159163edfa0_30 e = .exercised ∨
      review check_0159163edfa0_30 e = .prohibited ↔ occurred check_0159163edfa0_30 e :=
  event_iff check_0159163edfa0_30 e
example : tests check_0159163edfa0_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十三条（节选）　自然人、法人或者其他组织投资建设的海洋牧场项目，应当依法选择具有相应资质的设计和施工单位组织实施。
正向行为及其限定核对
-/
def check_a6b684cc7f61_13 : Rule :=
  ⟨"自然人、法人或者其他组织投资建设的海洋牧场项目，", .duty, (some "依法"), "选择", "具有相应资质的设计和施工单位组织实施"⟩
theorem rule_a6b684cc7f61_13 (e : Evidence) :
    review check_a6b684cc7f61_13 e = .fulfilled ∨ review check_a6b684cc7f61_13 e = .exercised ∨
      review check_a6b684cc7f61_13 e = .prohibited ↔ occurred check_a6b684cc7f61_13 e :=
  event_iff check_a6b684cc7f61_13 e
example : tests check_a6b684cc7f61_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十六条（节选）　海洋牧场增殖修复区内不得新建排污口，
禁止行为与对象同案核对
-/
def check_a6b684cc7f61_26 : Rule :=
  ⟨"海洋牧场增殖修复区内", .ban, none, "新建", "排污口"⟩
theorem rule_a6b684cc7f61_26 (e : Evidence) :
    review check_a6b684cc7f61_26 e = .fulfilled ∨ review check_a6b684cc7f61_26 e = .exercised ∨
      review check_a6b684cc7f61_26 e = .prohibited ↔ occurred check_a6b684cc7f61_26 e :=
  event_iff check_a6b684cc7f61_26 e
example : tests check_a6b684cc7f61_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十五条（节选）　从事生活垃圾经营性清扫、收集、运输和处理的企业，应当依法取得相应的服务许可证。
正向行为及其限定核对
-/
def check_27144837d422_25 : Rule :=
  ⟨"从事生活垃圾经营性清扫、收集、运输和处理的企业，", .duty, (some "依法"), "取得", "相应的服务许可证"⟩
theorem rule_27144837d422_25 (e : Evidence) :
    review check_27144837d422_25 e = .fulfilled ∨ review check_27144837d422_25 e = .exercised ∨
      review check_27144837d422_25 e = .prohibited ↔ occurred check_27144837d422_25 e :=
  event_iff check_27144837d422_25 e
example : tests check_27144837d422_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十三条（节选）　市、县（区）人民政府应当合理规划产业布局，
正向行为及其限定核对
-/
def check_52b7c05a78a8_33 : Rule :=
  ⟨"市、县（区）人民政府", .duty, (some "合理"), "规划", "产业布局"⟩
theorem rule_52b7c05a78a8_33 (e : Evidence) :
    review check_52b7c05a78a8_33 e = .fulfilled ∨ review check_52b7c05a78a8_33 e = .exercised ∨
      review check_52b7c05a78a8_33 e = .prohibited ↔ occurred check_52b7c05a78a8_33 e :=
  event_iff check_52b7c05a78a8_33 e
example : tests check_52b7c05a78a8_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十八条（节选）　石化产业基地应当优化生态环境空间布局，
正向行为及其限定核对
-/
def check_b1fcfe8310a3_28 : Rule :=
  ⟨"石化产业基地", .duty, none, "优化", "生态环境空间布局"⟩
theorem rule_b1fcfe8310a3_28 (e : Evidence) :
    review check_b1fcfe8310a3_28 e = .fulfilled ∨ review check_b1fcfe8310a3_28 e = .exercised ∨
      review check_b1fcfe8310a3_28 e = .prohibited ↔ occurred check_b1fcfe8310a3_28 e :=
  event_iff check_b1fcfe8310a3_28 e
example : tests check_b1fcfe8310a3_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
