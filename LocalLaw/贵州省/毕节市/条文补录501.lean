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

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十二条（节选）　采暖供热期内或者热用户的用热权益未得到有效保障时，供热单位不得退出或者部分退出供热经营活动。
阶段禁止
-/
def check_16409ff17925_12 : Clause := .ban "采暖供热期内或者热用户的用热权益未得到有效保障时" "供热单位" "退出或者部分退出供热经营活动"
theorem rule_16409ff17925_12 (f : Key → Fact) :
    evaluate check_16409ff17925_12 f = .opposed ↔ Opposed check_16409ff17925_12 f :=
  opposed_iff _ _
example : probes check_16409ff17925_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_637dda4ef60e_34 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_637dda4ef60e_34 (f : Key → Fact) :
    evaluate check_637dda4ef60e_34 f = .opposed ↔ Opposed check_637dda4ef60e_34 f :=
  opposed_iff _ _
example : probes check_637dda4ef60e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三十三条（节选）　修改城乡规划时，不得将山体、公园绿地、防护绿地、湿地、河道等公共性、公益性用地修改为经营性用地。
阶段禁止
-/
def check_2022ca70e534_33 : Clause := .ban "修改城乡规划时" "" "将山体、公园绿地、防护绿地、湿地、河道等公共性、公益性用地修改为经营性用地"
theorem rule_2022ca70e534_33 (f : Key → Fact) :
    evaluate check_2022ca70e534_33 f = .opposed ↔ Opposed check_2022ca70e534_33 f :=
  opposed_iff _ _
example : probes check_2022ca70e534_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十二条（节选）　临时用地期满后，建设单位应当严格落实临时用地恢复责任。
阶段义务
-/
def check_04dc8b47d38f_12 : Clause := .duty "临时用地期满后" "建设单位" "严格落实临时用地恢复责任"
theorem rule_04dc8b47d38f_12 (f : Key → Fact) :
    evaluate check_04dc8b47d38f_12 f = .opposed ↔ Opposed check_04dc8b47d38f_12 f :=
  opposed_iff _ _
example : probes check_04dc8b47d38f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第十一条（节选）　县级以上人民政府自然资源和规划主管部门在编制控制性详细规划时，应当会同城市园林绿化主管部门根据城市园林绿化专项规划划定并公布城市绿线。
阶段义务
-/
def check_5ffff0f50957_11 : Clause := .duty "县级以上人民政府自然资源和规划主管部门在编制控制性详细规划时" "" "会同城市园林绿化主管部门根据城市园林绿化专项规划划定并公布城市绿线"
theorem rule_5ffff0f50957_11 (f : Key → Fact) :
    evaluate check_5ffff0f50957_11 f = .opposed ↔ Opposed check_5ffff0f50957_11 f :=
  opposed_iff _ _
example : probes check_5ffff0f50957_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第二十条（节选）　新建、改建、扩建城市道路时，应当种植行道树。
阶段义务
-/
def check_5ffff0f50957_20 : Clause := .duty "新建、改建、扩建城市道路时" "" "种植行道树"
theorem rule_5ffff0f50957_20 (f : Key → Fact) :
    evaluate check_5ffff0f50957_20 f = .opposed ↔ Opposed check_5ffff0f50957_20 f :=
  opposed_iff _ _
example : probes check_5ffff0f50957_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第十七条（节选）　有关单位、组织收到当事人化解纠纷申请后，应当按照首接首问首办责任制及时予以处理。
阶段义务
-/
def check_8818c79ee13a_17 : Clause := .duty "有关单位、组织收到当事人化解纠纷申请后" "" "按照首接首问首办责任制及时予以处理"
theorem rule_8818c79ee13a_17 (f : Key → Fact) :
    evaluate check_8818c79ee13a_17 f = .opposed ↔ Opposed check_8818c79ee13a_17 f :=
  opposed_iff _ _
example : probes check_8818c79ee13a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第十四条（节选）　公民临床用血时，应当交付用于血液采集、储存、分离、检验等成本费用。
阶段义务
-/
def check_05b12bb88ba2_14 : Clause := .duty "公民临床用血时" "" "交付用于血液采集、储存、分离、检验等成本费用"
theorem rule_05b12bb88ba2_14 (f : Key → Fact) :
    evaluate check_05b12bb88ba2_14 f = .opposed ↔ Opposed check_05b12bb88ba2_14 f :=
  opposed_iff _ _
example : probes check_05b12bb88ba2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十四条（节选）　建设项目竣工或者临时建筑拆除后，建设单位应当及时清理场地、恢复生态环境。
阶段义务
-/
def check_8682d7e20e7c_14 : Clause := .duty "建设项目竣工或者临时建筑拆除后" "建设单位" "及时清理场地、恢复生态环境"
theorem rule_8682d7e20e7c_14 (f : Key → Fact) :
    evaluate check_8682d7e20e7c_14 f = .opposed ↔ Opposed check_8682d7e20e7c_14 f :=
  opposed_iff _ _
example : probes check_8682d7e20e7c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第十三条（节选）　急救网络医疗机构接到调度指令后，应当在3分钟内派出急救车辆和院前医疗急救人员执行急救任务。
阶段义务
-/
def check_e99eeb57e1a8_13 : Clause := .duty "急救网络医疗机构接到调度指令后" "" "在3分钟内派出急救车辆和院前医疗急救人员执行急救任务"
theorem rule_e99eeb57e1a8_13 (f : Key → Fact) :
    evaluate check_e99eeb57e1a8_13 f = .opposed ↔ Opposed check_e99eeb57e1a8_13 f :=
  opposed_iff _ _
example : probes check_e99eeb57e1a8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第十六条（节选）　急救网络医疗机构接到抢救患者相关信息后，应当立即做好救治准备。
阶段义务
-/
def check_e99eeb57e1a8_16 : Clause := .duty "急救网络医疗机构接到抢救患者相关信息后" "" "立即做好救治准备"
theorem rule_e99eeb57e1a8_16 (f : Key → Fact) :
    evaluate check_e99eeb57e1a8_16 f = .opposed ↔ Opposed check_e99eeb57e1a8_16 f :=
  opposed_iff _ _
example : probes check_e99eeb57e1a8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十六条（节选）　饮用水水源保护区划分方案经批准后，应当依法向社会公布。
阶段义务
-/
def check_c65d18a93cf7_16 : Clause := .duty "饮用水水源保护区划分方案经批准后" "" "依法向社会公布"
theorem rule_c65d18a93cf7_16 (f : Key → Fact) :
    evaluate check_c65d18a93cf7_16 f = .opposed ↔ Opposed check_c65d18a93cf7_16 f :=
  opposed_iff _ _
example : probes check_c65d18a93cf7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十条（节选）　排放总量不能保证保护区内水质符合规定标准时，必须削减排污负荷。
阶段义务
-/
def check_c65d18a93cf7_30 : Clause := .duty "排放总量不能保证保护区内水质符合规定标准时" "" "削减排污负荷"
theorem rule_c65d18a93cf7_30 (f : Key → Fact) :
    evaluate check_c65d18a93cf7_30 f = .opposed ↔ Opposed check_c65d18a93cf7_30 f :=
  opposed_iff _ _
example : probes check_c65d18a93cf7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
