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

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第十六条（节选）　建设单位交付该物业的，应当向业主书面告知业主大会决定的事项。
条件义务
-/
def check_1a4ffbbdf7ea_16 : Clause := .duty "建设单位交付该物业的" "" "向业主书面告知业主大会决定的事项"
theorem rule_1a4ffbbdf7ea_16 (f : Key → Fact) :
    evaluate check_1a4ffbbdf7ea_16 f = .opposed ↔ Opposed check_1a4ffbbdf7ea_16 f :=
  opposed_iff _ _
example : probes check_1a4ffbbdf7ea_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第二十二条（节选）　业主委员会未按期组织换届选举的，街道办事处（镇人民政府）、居（村）民委员会应当指导业主召开业主大会会议进行选举。
条件义务
-/
def check_1a4ffbbdf7ea_22 : Clause := .duty "业主委员会未按期组织换届选举的" "街道办事处（镇人民政府）、居（村）民委员会" "指导业主召开业主大会会议进行选举"
theorem rule_1a4ffbbdf7ea_22 (f : Key → Fact) :
    evaluate check_1a4ffbbdf7ea_22 f = .opposed ↔ Opposed check_1a4ffbbdf7ea_22 f :=
  opposed_iff _ _
example : probes check_1a4ffbbdf7ea_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第二十四条（节选）　建设单位通过招投标方式选聘物业服务人的，应当通知居（村）民委员会派员参加评标。
条件义务
-/
def check_1a4ffbbdf7ea_24 : Clause := .duty "建设单位通过招投标方式选聘物业服务人的" "" "通知居（村）民委员会派员参加评标"
theorem rule_1a4ffbbdf7ea_24 (f : Key → Fact) :
    evaluate check_1a4ffbbdf7ea_24 f = .opposed ↔ Opposed check_1a4ffbbdf7ea_24 f :=
  opposed_iff _ _
example : probes check_1a4ffbbdf7ea_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第八条（节选）　住房承租人租赁住房用作员工宿舍使用的，应当建立治安、消防安全管理制度并监督执行。
条件义务
-/
def check_9ec12d692b17_8 : Clause := .duty "住房承租人租赁住房用作员工宿舍使用的" "" "建立治安、消防安全管理制度并监督执行"
theorem rule_9ec12d692b17_8 (f : Key → Fact) :
    evaluate check_9ec12d692b17_8 f = .opposed ↔ Opposed check_9ec12d692b17_8 f :=
  opposed_iff _ _
example : probes check_9ec12d692b17_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第八条（节选）　因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当按照有关法律法规的规定执行。
条件义务
-/
def check_261dd8764af0_8 : Clause := .duty "因城乡建设确需拆除公共文化设施或者改变其功能、用途的" "" "按照有关法律法规的规定执行"
theorem rule_261dd8764af0_8 (f : Key → Fact) :
    evaluate check_261dd8764af0_8 f = .opposed ↔ Opposed check_261dd8764af0_8 f :=
  opposed_iff _ _
example : probes check_261dd8764af0_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第十三条（节选）　养犬人携带未在本市登记的犬只进入本市重点管理区超过一个月的，应当申请办理养犬准养登记。
条件义务
-/
def check_9afbb6882797_13 : Clause := .duty "养犬人携带未在本市登记的犬只进入本市重点管理区超过一个月的" "" "申请办理养犬准养登记"
theorem rule_9afbb6882797_13 (f : Key → Fact) :
    evaluate check_9afbb6882797_13 f = .opposed ↔ Opposed check_9afbb6882797_13 f :=
  opposed_iff _ _
example : probes check_9afbb6882797_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第十六条（节选）　犬只禁入区域的管理方对携带犬只进入的，应当及时劝阻。
条件义务
-/
def check_9afbb6882797_16 : Clause := .duty "犬只禁入区域的管理方对携带犬只进入的" "" "及时劝阻"
theorem rule_9afbb6882797_16 (f : Key → Fact) :
    evaluate check_9afbb6882797_16 f = .opposed ↔ Opposed check_9afbb6882797_16 f :=
  opposed_iff _ _
example : probes check_9afbb6882797_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第七条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_75f964af02f9_7 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_75f964af02f9_7 (f : Key → Fact) :
    evaluate check_75f964af02f9_7 f = .opposed ↔ Opposed check_75f964af02f9_7 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第八条（节选）　市有关部门和单位申报立法项目列入市人民代表大会常务委员会立法计划的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_75f964af02f9_8 : Clause := .duty "市有关部门和单位申报立法项目列入市人民代表大会常务委员会立法计划的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_75f964af02f9_8 (f : Key → Fact) :
    evaluate check_75f964af02f9_8 f = .opposed ↔ Opposed check_75f964af02f9_8 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第十二条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_75f964af02f9_12 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_75f964af02f9_12 (f : Key → Fact) :
    evaluate check_75f964af02f9_12 f = .opposed ↔ Opposed check_75f964af02f9_12 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二十七条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_75f964af02f9_27 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_75f964af02f9_27 (f : Key → Fact) :
    evaluate check_75f964af02f9_27 f = .opposed ↔ Opposed check_75f964af02f9_27 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十八条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_75f964af02f9_38 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_75f964af02f9_38 (f : Key → Fact) :
    evaluate check_75f964af02f9_38 f = .opposed ↔ Opposed check_75f964af02f9_38 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_75f964af02f9_55 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_75f964af02f9_55 (f : Key → Fact) :
    evaluate check_75f964af02f9_55 f = .opposed ↔ Opposed check_75f964af02f9_55 f :=
  opposed_iff _ _
example : probes check_75f964af02f9_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文节选
第五条（节选）　危险化学品单位的负责人应当履行《中华人民共和国安全生产法》《浙江省安全生产条例》等有关法律、法规和规章规定的安全生产工作职责，并加强本单位安全文化建设。
并列义务
-/
def check_7077e3a24dc4_5 : Clause := .both "危险化学品单位的负责人" "履行《中华人民共和国安全生产法》《浙江省安全生产条例》等有关法律、法规和规章规定的安全生产工作职责" "加强本单位安全文化建设"
theorem rule_7077e3a24dc4_5 (f : Key → Fact) :
    evaluate check_7077e3a24dc4_5 f = .opposed ↔ Opposed check_7077e3a24dc4_5 f :=
  opposed_iff _ _
example : probes check_7077e3a24dc4_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第九条（节选）　设置时段性停车泊位和临停快走区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围等内容。
条件义务
-/
def check_b6589fee1801_9 : Clause := .duty "设置时段性停车泊位和临停快走区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围等内容"
theorem rule_b6589fee1801_9 (f : Key → Fact) :
    evaluate check_b6589fee1801_9 f = .opposed ↔ Opposed check_b6589fee1801_9 f :=
  opposed_iff _ _
example : probes check_b6589fee1801_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第十六条（节选）　市人民政府农业经济主管部门应当制定秸秆还田技术规程，并监督执行。
并列义务
-/
def check_29dd184984ab_16 : Clause := .both "市人民政府农业经济主管部门" "制定秸秆还田技术规程" "监督执行"
theorem rule_29dd184984ab_16 (f : Key → Fact) :
    evaluate check_29dd184984ab_16 f = .opposed ↔ Opposed check_29dd184984ab_16 f :=
  opposed_iff _ _
example : probes check_29dd184984ab_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第七条（节选）　餐饮业经营者应当依法填报建设项目环境影响登记表，并向生态环境部门备案。
并列义务
-/
def check_b6c7f9a13011_7 : Clause := .both "餐饮业经营者" "依法填报建设项目环境影响登记表" "向生态环境部门备案"
theorem rule_b6c7f9a13011_7 (f : Key → Fact) :
    evaluate check_b6c7f9a13011_7 f = .opposed ↔ Opposed check_b6c7f9a13011_7 f :=
  opposed_iff _ _
example : probes check_b6c7f9a13011_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
