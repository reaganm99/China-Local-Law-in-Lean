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

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十五条（节选）　住宅区建设项目土地使用权出让前，市、县（市、区）人民政府自然资源主管部门应当明确列入规划的车位、车库等配套设施的配套标准、首次权属登记等事项，并将其作为住宅区建设项目国有土地使用权出让合同的约定内容。
条件下的两项义务
-/
def check_a7d2d527fada_15 : Branch := ⟨.dd, "住宅区建设项目土地使用权出让前", "市、县（市、区）人民政府自然资源主管部门", "明确列入规划的车位、车库等配套设施的配套标准、首次权属登记等事项", "将其作为住宅区建设项目国有土地使用权出让合同的约定内容"⟩
theorem rule_a7d2d527fada_15 (e) :
    evaluate check_a7d2d527fada_15 e = .opposed ↔ Violated check_a7d2d527fada_15 e :=
  conflict_iff _ _
example : tests check_a7d2d527fada_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第五十二条（节选）　利用物业共用部位场所、共用设施设备设置广告、开展经营等活动的，应当经业主大会、物业服务人以及有利害关系的业主同意，并按照规定办理有关手续。
条件下的两项义务
-/
def check_a7d2d527fada_52 : Branch := ⟨.dd, "利用物业共用部位场所、共用设施设备设置广告、开展经营等活动的", "", "经业主大会、物业服务人以及有利害关系的业主同意", "按照规定办理有关手续"⟩
theorem rule_a7d2d527fada_52 (e) :
    evaluate check_a7d2d527fada_52 e = .opposed ↔ Violated check_a7d2d527fada_52 e :=
  conflict_iff _ _
example : tests check_a7d2d527fada_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十八条（节选）　有关部门接到投诉、举报后，应当及时受理、处理，并将处理结果向投诉者、举报人反馈。
条件下的两项义务
-/
def check_b3ff1089132b_28 : Branch := ⟨.dd, "有关部门接到投诉、举报后", "", "及时受理、处理", "将处理结果向投诉者、举报人反馈"⟩
theorem rule_b3ff1089132b_28 (e) :
    evaluate check_b3ff1089132b_28 e = .opposed ↔ Violated check_b3ff1089132b_28 e :=
  conflict_iff _ _
example : tests check_b3ff1089132b_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十五条（节选）　任何单位和个人不得擅自占用城市绿化用地，不得损坏城市树木花草和绿化设施。
两项禁止
-/
def check_55eb2ab81a46_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用城市绿化用地", "损坏城市树木花草和绿化设施"⟩
theorem rule_55eb2ab81a46_15 (e) :
    evaluate check_55eb2ab81a46_15 e = .opposed ↔ Violated check_55eb2ab81a46_15 e :=
  conflict_iff _ _
example : tests check_55eb2ab81a46_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十六条（节选）　发现吸烟的，应当即时劝阻。
分句条件义务
-/
def check_1657d9fc1d42_16 : Branch := ⟨.d, "发现吸烟的", "", "即时劝阻", ""⟩
theorem rule_1657d9fc1d42_16 (e) :
    evaluate check_1657d9fc1d42_16 e = .opposed ↔ Violated check_1657d9fc1d42_16 e :=
  conflict_iff _ _
example : tests check_1657d9fc1d42_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十六条（节选）　任何单位和个人不得逃票或者组织逃票，不得冲闯门禁。
两项禁止
-/
def check_18a097ee3813_16 : Branch := ⟨.bb, "", "任何单位和个人", "逃票或者组织逃票", "冲闯门禁"⟩
theorem rule_18a097ee3813_16 (e) :
    evaluate check_18a097ee3813_16 e = .opposed ↔ Violated check_18a097ee3813_16 e :=
  conflict_iff _ _
example : tests check_18a097ee3813_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三十四条（节选）　市人民政府、宜春明月山管委会对外宣传本景区和推广特色旅游产品时，应当融入江西武功山品牌形象，且不得损害江西武功山其他区域的特色文化产品。
条件下的义务与禁止
-/
def check_18a097ee3813_34 : Branch := ⟨.db, "市人民政府、宜春明月山管委会对外宣传本景区和推广特色旅游产品时", "", "融入江西武功山品牌形象", "损害江西武功山其他区域的特色文化产品"⟩
theorem rule_18a097ee3813_34 (e) :
    evaluate check_18a097ee3813_34 e = .opposed ↔ Violated check_18a097ee3813_34 e :=
  conflict_iff _ _
example : tests check_18a097ee3813_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
