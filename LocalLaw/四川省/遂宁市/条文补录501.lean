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

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_2b25cd94db11_41 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_2b25cd94db11_41 (f : Key → Fact) :
    evaluate check_2b25cd94db11_41 f = .opposed ↔ Opposed check_2b25cd94db11_41 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十八条（节选）　地方性法规公布后，应当及时召开新闻发布会。
阶段义务
-/
def check_2b25cd94db11_68 : Clause := .duty "地方性法规公布后" "" "及时召开新闻发布会"
theorem rule_2b25cd94db11_68 (f : Key → Fact) :
    evaluate check_2b25cd94db11_68 f = .opposed ↔ Opposed check_2b25cd94db11_68 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十条（节选）　管理责任人履行职责时，有关单位、家庭和个人应当予以配合。
阶段义务
-/
def check_b6a3b6533ec8_20 : Clause := .duty "管理责任人履行职责时" "有关单位、家庭和个人" "予以配合"
theorem rule_b6a3b6533ec8_20 (f : Key → Fact) :
    evaluate check_b6a3b6533ec8_20 f = .opposed ↔ Opposed check_b6a3b6533ec8_20 f :=
  opposed_iff _ _
example : probes check_b6a3b6533ec8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六十条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等城市管理突发事件时，市、县（区）人民政府和市人民政府派出机构应当立即启动应急预案。
阶段义务
-/
def check_7a4e2b8569ae_60 : Clause := .duty "发生自然灾害、事故灾难、公共卫生事件、社会安全事件等城市管理突发事件时" "市、县（区）人民政府和市人民政府派出机构" "立即启动应急预案"
theorem rule_7a4e2b8569ae_60 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_60 f = .opposed ↔ Opposed check_7a4e2b8569ae_60 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六十六条（节选）　查处重大、复杂或者争议较大的违法行为时，相关部门应当协助做好现场检查及勘验等工作。
阶段义务
-/
def check_7a4e2b8569ae_66 : Clause := .duty "查处重大、复杂或者争议较大的违法行为时" "相关部门" "协助做好现场检查及勘验等工作"
theorem rule_7a4e2b8569ae_66 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_66 f = .opposed ↔ Opposed check_7a4e2b8569ae_66 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十四条（节选）　建设工程项目施工时，应当保护施工场地周围的水体、植被、地貌。
阶段义务
-/
def check_9e0923b58264_14 : Clause := .duty "建设工程项目施工时" "" "保护施工场地周围的水体、植被、地貌"
theorem rule_9e0923b58264_14 (f : Key → Fact) :
    evaluate check_9e0923b58264_14 f = .opposed ↔ Opposed check_9e0923b58264_14 f :=
  opposed_iff _ _
example : probes check_9e0923b58264_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十五条（节选）　水质超标时，应当及时依法处理。
阶段义务
-/
def check_9e0923b58264_15 : Clause := .duty "水质超标时" "" "及时依法处理"
theorem rule_9e0923b58264_15 (f : Key → Fact) :
    evaluate check_9e0923b58264_15 f = .opposed ↔ Opposed check_9e0923b58264_15 f :=
  opposed_iff _ _
example : probes check_9e0923b58264_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十七条（节选）　市、县（市、区）人民政府有关部门在实施相关行政许可时，不得违反集中式饮用水水源保护规定。
阶段禁止
-/
def check_8b097fe53623_17 : Clause := .ban "市、县（市、区）人民政府有关部门在实施相关行政许可时" "" "违反集中式饮用水水源保护规定"
theorem rule_8b097fe53623_17 (f : Key → Fact) :
    evaluate check_8b097fe53623_17 f = .opposed ↔ Opposed check_8b097fe53623_17 f :=
  opposed_iff _ _
example : probes check_8b097fe53623_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
