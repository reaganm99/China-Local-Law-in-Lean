import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十七条（节选）　主席团决定不列入会议议程的，应当由法制委员会向大会报告或者向提案人说明。
条件义务
-/
def check_51f6c3c38542_27 : Clause := .duty "主席团决定不列入会议议程的" "" "由法制委员会向大会报告或者向提案人说明"
theorem rule_51f6c3c38542_27 (f : Key → Fact) :
    evaluate check_51f6c3c38542_27 f = .opposed ↔ Opposed check_51f6c3c38542_27 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_51f6c3c38542_38 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_51f6c3c38542_38 (f : Key → Fact) :
    evaluate check_51f6c3c38542_38 f = .opposed ↔ Opposed check_51f6c3c38542_38 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十五条（节选）　对有关专门委员会的审议意见和工作机构的审查意见没有采纳的，应当向有关专门委员会和常务委员会工作机构反馈。
条件义务
-/
def check_51f6c3c38542_45 : Clause := .duty "对有关专门委员会的审议意见和工作机构的审查意见没有采纳的" "" "向有关专门委员会和常务委员会工作机构反馈"
theorem rule_51f6c3c38542_45 (f : Key → Fact) :
    evaluate check_51f6c3c38542_45 f = .opposed ↔ Opposed check_51f6c3c38542_45 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十六条（节选）　法制委员会与专门委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_51f6c3c38542_46 : Clause := .duty "法制委员会与专门委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_51f6c3c38542_46 (f : Key → Fact) :
    evaluate check_51f6c3c38542_46 f = .opposed ↔ Opposed check_51f6c3c38542_46 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十四条（节选）　市人民政府及有关部门对专门事项作出配套的具体规定的，应当同时报常务委员会备案。
条件义务
-/
def check_51f6c3c38542_64 : Clause := .duty "市人民政府及有关部门对专门事项作出配套的具体规定的" "" "同时报常务委员会备案"
theorem rule_51f6c3c38542_64 (f : Key → Fact) :
    evaluate check_51f6c3c38542_64 f = .opposed ↔ Opposed check_51f6c3c38542_64 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十五条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_51f6c3c38542_65 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_51f6c3c38542_65 (f : Key → Fact) :
    evaluate check_51f6c3c38542_65 f = .opposed ↔ Opposed check_51f6c3c38542_65 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第十五条（节选）　后期物业的业主入住后需增补业主委员会委员的，业主委员会应当及时组织召开业主大会会议补选业主委员会委员。
条件义务
-/
def check_a18a1f7e6601_15 : Clause := .duty "后期物业的业主入住后需增补业主委员会委员的" "业主委员会" "及时组织召开业主大会会议补选业主委员会委员"
theorem rule_a18a1f7e6601_15 (f : Key → Fact) :
    evaluate check_a18a1f7e6601_15 f = .opposed ↔ Opposed check_a18a1f7e6601_15 f :=
  opposed_iff _ _
example : probes check_a18a1f7e6601_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十三条（节选）　业主或物业使用人需要装饰装修房屋的，应当与物业服务企业就共用部位和共用设施设备损坏赔偿、装修垃圾清运处置、装修人员管理等有关事项进行约定。
条件义务
-/
def check_a18a1f7e6601_33 : Clause := .duty "业主或物业使用人需要装饰装修房屋的" "" "与物业服务企业就共用部位和共用设施设备损坏赔偿、装修垃圾清运处置、装修人员管理等有关事项进行约定"
theorem rule_a18a1f7e6601_33 (f : Key → Fact) :
    evaluate check_a18a1f7e6601_33 f = .opposed ↔ Opposed check_a18a1f7e6601_33 f :=
  opposed_iff _ _
example : probes check_a18a1f7e6601_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十六条（节选）　需要对物业共用部位、共用设施设备进行维修、更新和改造的，应当按照国家有关规定申请使用维修资金。
条件义务
-/
def check_a18a1f7e6601_36 : Clause := .duty "需要对物业共用部位、共用设施设备进行维修、更新和改造的" "" "按照国家有关规定申请使用维修资金"
theorem rule_a18a1f7e6601_36 (f : Key → Fact) :
    evaluate check_a18a1f7e6601_36 f = .opposed ↔ Opposed check_a18a1f7e6601_36 f :=
  opposed_iff _ _
example : probes check_a18a1f7e6601_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十七条（节选）　房屋保修期限届满后出现渗水影响相邻房屋的，责任人应当及时维修。
条件义务
-/
def check_a18a1f7e6601_37 : Clause := .duty "房屋保修期限届满后出现渗水影响相邻房屋的" "责任人" "及时维修"
theorem rule_a18a1f7e6601_37 (f : Key → Fact) :
    evaluate check_a18a1f7e6601_37 f = .opposed ↔ Opposed check_a18a1f7e6601_37 f :=
  opposed_iff _ _
example : probes check_a18a1f7e6601_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第三十条（节选）　市、县（区）人民政府及相关部门应当向社会公布举报、投诉的方式和途径，并对举报人、投诉人的个人信息予以保密。
并列义务
-/
def check_bfd708fa97c9_30 : Clause := .both "市、县（区）人民政府及相关部门" "向社会公布举报、投诉的方式和途径" "对举报人、投诉人的个人信息予以保密"
theorem rule_bfd708fa97c9_30 (f : Key → Fact) :
    evaluate check_bfd708fa97c9_30 f = .opposed ↔ Opposed check_bfd708fa97c9_30 f :=
  opposed_iff _ _
example : probes check_bfd708fa97c9_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第十四条（节选）　餐厨垃圾收集、运输、处置单位应当制定突发事件生活垃圾污染防范应急方案，并按规定报市、县市容环境卫生行政管理部门备案。
并列义务
-/
def check_0a4ac5aa7591_14 : Clause := .both "餐厨垃圾收集、运输、处置单位" "制定突发事件生活垃圾污染防范应急方案" "按规定报市、县市容环境卫生行政管理部门备案"
theorem rule_0a4ac5aa7591_14 (f : Key → Fact) :
    evaluate check_0a4ac5aa7591_14 f = .opposed ↔ Opposed check_0a4ac5aa7591_14 f :=
  opposed_iff _ _
example : probes check_0a4ac5aa7591_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
