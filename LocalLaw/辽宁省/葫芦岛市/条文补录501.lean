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

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十三条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_5d22049e413e_43 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_5d22049e413e_43 (f : Key → Fact) :
    evaluate check_5d22049e413e_43 f = .opposed ↔ Opposed check_5d22049e413e_43 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_5d22049e413e_48 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_5d22049e413e_48 (f : Key → Fact) :
    evaluate check_5d22049e413e_48 f = .opposed ↔ Opposed check_5d22049e413e_48 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十五条（节选）　应急处置期间，公安、交通运输等有关部门应当予以配合。
阶段义务
-/
def check_f36863c622a0_15 : Clause := .duty "应急处置期间" "公安、交通运输等有关部门" "予以配合"
theorem rule_f36863c622a0_15 (f : Key → Fact) :
    evaluate check_f36863c622a0_15 f = .opposed ↔ Opposed check_f36863c622a0_15 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十二条（节选）　未经市、县（市）区人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_f36863c622a0_22 : Clause := .ban "未经市、县（市）区人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_f36863c622a0_22 (f : Key → Fact) :
    evaluate check_f36863c622a0_22 f = .opposed ↔ Opposed check_f36863c622a0_22 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十条（节选）　建设项目竣工后，建设单位应当依法组织勘察、设计、施工、监理单位对建设项目和海绵城市设施同步进行验收。
阶段义务
-/
def check_a7647e004743_20 : Clause := .duty "建设项目竣工后" "建设单位" "依法组织勘察、设计、施工、监理单位对建设项目和海绵城市设施同步进行验收"
theorem rule_a7647e004743_20 (f : Key → Fact) :
    evaluate check_a7647e004743_20 f = .opposed ↔ Opposed check_a7647e004743_20 f :=
  opposed_iff _ _
example : probes check_a7647e004743_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第十七条（节选）　渔业行政主管部门接到报告后，应当即时将海洋渔业船舶拟进出渔港时间、事由、作业海区范围和随船人员数量、姓名、公民身份号码等信息通报同级公安机关。
阶段义务
-/
def check_2a5e490a7b2b_17 : Clause := .duty "渔业行政主管部门接到报告后" "" "即时将海洋渔业船舶拟进出渔港时间、事由、作业海区范围和随船人员数量、姓名、公民身份号码等信息通报同级公安机关"
theorem rule_2a5e490a7b2b_17 (f : Key → Fact) :
    evaluate check_2a5e490a7b2b_17 f = .opposed ↔ Opposed check_2a5e490a7b2b_17 f :=
  opposed_iff _ _
example : probes check_2a5e490a7b2b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
