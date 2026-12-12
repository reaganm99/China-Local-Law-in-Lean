import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十三条（节选）　市自然资源和城乡建设、住房和城市更新、数据（行政审批）主管部门在对襄阳古城保护范围内的建设项目作出规划、建设许可前，应当征求襄阳古城管理委员会的意见；
分句条件义务
-/
def check_afa446c5bbe6_23 : Branch := ⟨.d, "市自然资源和城乡建设、住房和城市更新、数据（行政审批）主管部门在对襄阳古城保护范围内的建设项目作出规划、建设许可前", "", "征求襄阳古城管理委员会的意见", ""⟩
theorem rule_afa446c5bbe6_23 (e) :
    evaluate check_afa446c5bbe6_23 e = .opposed ↔ Violated check_afa446c5bbe6_23 e :=
  conflict_iff _ _
example : tests check_afa446c5bbe6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第十二条（节选）　影响城墙保护的，应当依法限期拆除。
分句条件义务
-/
def check_7613adcc27f1_12 : Branch := ⟨.d, "影响城墙保护的", "", "依法限期拆除", ""⟩
theorem rule_7613adcc27f1_12 (e) :
    evaluate check_7613adcc27f1_12 e = .opposed ↔ Violated check_7613adcc27f1_12 e :=
  conflict_iff _ _
example : tests check_7613adcc27f1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_4fa823215d34_24 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_4fa823215d34_24 (e) :
    evaluate check_4fa823215d34_24 e = .opposed ↔ Violated check_4fa823215d34_24 e :=
  conflict_iff _ _
example : tests check_4fa823215d34_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第二十九条（节选）　有关专门委员会或者常务委员会工作机构审议或者研究法规案时，应当召开全体会议；
分句条件义务
-/
def check_4fa823215d34_29 : Branch := ⟨.d, "有关专门委员会或者常务委员会工作机构审议或者研究法规案时", "", "召开全体会议", ""⟩
theorem rule_4fa823215d34_29 (e) :
    evaluate check_4fa823215d34_29 e = .opposed ↔ Violated check_4fa823215d34_29 e :=
  conflict_iff _ _
example : tests check_4fa823215d34_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十九条（节选）　跨区域处理农村生活垃圾的，输出生活垃圾的县（市、区）人民政府应当根据跨区域处理的农村生活垃圾量向输入地县（市、区）人民政府，支付生活垃圾处理生态补偿费用。
分句条件义务
-/
def check_3b262f58a21a_19 : Branch := ⟨.d, "跨区域处理农村生活垃圾的", "输出生活垃圾的县（市、区）人民政府", "根据跨区域处理的农村生活垃圾量向输入地县（市、区）人民政府，支付生活垃圾处理生态补偿费用", ""⟩
theorem rule_3b262f58a21a_19 (e) :
    evaluate check_3b262f58a21a_19 e = .opposed ↔ Violated check_3b262f58a21a_19 e :=
  conflict_iff _ _
example : tests check_3b262f58a21a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十四条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾，不得将建筑垃圾混入生活垃圾、工业垃圾等其他固体废物投放。
两项禁止
-/
def check_98cb4917326c_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", "将建筑垃圾混入生活垃圾、工业垃圾等其他固体废物投放"⟩
theorem rule_98cb4917326c_14 (e) :
    evaluate check_98cb4917326c_14 e = .opposed ↔ Violated check_98cb4917326c_14 e :=
  conflict_iff _ _
example : tests check_98cb4917326c_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十八条（节选）　属于危险废物的，应当委托有资质的单位处置。
分句条件义务
-/
def check_2abe3c5e78cf_18 : Branch := ⟨.d, "属于危险废物的", "", "委托有资质的单位处置", ""⟩
theorem rule_2abe3c5e78cf_18 (e) :
    evaluate check_2abe3c5e78cf_18 e = .opposed ↔ Violated check_2abe3c5e78cf_18 e :=
  conflict_iff _ _
example : tests check_2abe3c5e78cf_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十三条（节选）　出现地面沉降、塌陷等地质环境灾害时，水行政主管部门、国土资源主管部门应当按照职责，要求有关单位停止开采地下水并采取有效补救措施。
分句条件义务
-/
def check_2abe3c5e78cf_33 : Branch := ⟨.d, "出现地面沉降、塌陷等地质环境灾害时", "水行政主管部门、国土资源主管部门", "按照职责，要求有关单位停止开采地下水并采取有效补救措施", ""⟩
theorem rule_2abe3c5e78cf_33 (e) :
    evaluate check_2abe3c5e78cf_33 e = .opposed ↔ Violated check_2abe3c5e78cf_33 e :=
  conflict_iff _ _
example : tests check_2abe3c5e78cf_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十四条（节选）　对造成水环境质量严重恶化或者水生态环境严重破坏的，应当终身追责。
分句条件义务
-/
def check_2abe3c5e78cf_34 : Branch := ⟨.d, "对造成水环境质量严重恶化或者水生态环境严重破坏的", "", "终身追责", ""⟩
theorem rule_2abe3c5e78cf_34 (e) :
    evaluate check_2abe3c5e78cf_34 e = .opposed ↔ Violated check_2abe3c5e78cf_34 e :=
  conflict_iff _ _
example : tests check_2abe3c5e78cf_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三十二条（节选）　市政管网未覆盖的，应当采取水污染防治措施，不得将未经处理或者处理后不达标的污水直接排入水体。
条件下的义务与禁止
-/
def check_44290cc1c61a_32 : Branch := ⟨.db, "市政管网未覆盖的", "", "采取水污染防治措施", "将未经处理或者处理后不达标的污水直接排入水体"⟩
theorem rule_44290cc1c61a_32 (e) :
    evaluate check_44290cc1c61a_32 e = .opposed ↔ Violated check_44290cc1c61a_32 e :=
  conflict_iff _ _
example : tests check_44290cc1c61a_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第四十五条（节选）　发生洪水、暴雨等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
分句条件义务
-/
def check_44290cc1c61a_45 : Branch := ⟨.d, "发生洪水、暴雨等自然灾害和水污染事件等突发情况时", "", "协同采取应急预防和处置措施", ""⟩
theorem rule_44290cc1c61a_45 (e) :
    evaluate check_44290cc1c61a_45 e = .opposed ↔ Violated check_44290cc1c61a_45 e :=
  conflict_iff _ _
example : tests check_44290cc1c61a_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
