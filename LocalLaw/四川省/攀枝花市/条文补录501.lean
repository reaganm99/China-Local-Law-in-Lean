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

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第十八条（节选）　发生暴发性、危险性等重大林业、草原有害生物灾害时，自然保护区所在地县级以上地方人民政府应当及时组织除治。
阶段义务
-/
def check_b63c04058019_18 : Clause := .duty "发生暴发性、危险性等重大林业、草原有害生物灾害时" "自然保护区所在地县级以上地方人民政府" "及时组织除治"
theorem rule_b63c04058019_18 (f : Key → Fact) :
    evaluate check_b63c04058019_18 f = .opposed ↔ Opposed check_b63c04058019_18 f :=
  opposed_iff _ _
example : probes check_b63c04058019_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十八条（节选）　专门委员会之间、专门委员会与常务委员会工作机构之间或者常务委员会工作机构之间对地方性法规案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_9f0735402250_38 : Clause := .duty "专门委员会之间、专门委员会与常务委员会工作机构之间或者常务委员会工作机构之间对地方性法规案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_9f0735402250_38 (f : Key → Fact) :
    evaluate check_9f0735402250_38 f = .opposed ↔ Opposed check_9f0735402250_38 f :=
  opposed_iff _ _
example : probes check_9f0735402250_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十七条（节选）　有关部门在审批利用河道岸线的建设项目时，应当事先征求水行政主管部门的意见。
阶段义务
-/
def check_bfeb50896226_17 : Clause := .duty "有关部门在审批利用河道岸线的建设项目时" "" "事先征求水行政主管部门的意见"
theorem rule_bfeb50896226_17 (f : Key → Fact) :
    evaluate check_bfeb50896226_17 f = .opposed ↔ Opposed check_bfeb50896226_17 f :=
  opposed_iff _ _
example : probes check_bfeb50896226_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十二条（节选）　市人民代表大会常务委员会、市人民政府制定涉及安宁河流域的地方性法规、政府规章时，应当加强与相邻同级人民代表大会常务委员会、人民政府在立项、起草、调研、论证和实施等各个环节的沟通与协作。
阶段义务
-/
def check_bfeb50896226_62 : Clause := .duty "市人民代表大会常务委员会、市人民政府制定涉及安宁河流域的地方性法规、政府规章时" "" "加强与相邻同级人民代表大会常务委员会、人民政府在立项、起草、调研、论证和实施等各个环节的沟通与协作"
theorem rule_bfeb50896226_62 (f : Key → Fact) :
    evaluate check_bfeb50896226_62 f = .opposed ↔ Opposed check_bfeb50896226_62 f :=
  opposed_iff _ _
example : probes check_bfeb50896226_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十八条（节选）　当森林草原火灾威胁到群众生命和重要设施安全时，应当采取措施及时疏散转移和保护。
阶段义务
-/
def check_c23d817f35af_38 : Clause := .duty "当森林草原火灾威胁到群众生命和重要设施安全时" "" "采取措施及时疏散转移和保护"
theorem rule_c23d817f35af_38 (f : Key → Fact) :
    evaluate check_c23d817f35af_38 f = .opposed ↔ Opposed check_c23d817f35af_38 f :=
  opposed_iff _ _
example : probes check_c23d817f35af_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
