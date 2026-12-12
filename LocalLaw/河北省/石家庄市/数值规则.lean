import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文
第十一条　本市推行开办企业全流程“一网通办、一窗领取”。
申请人可以通过一体化政务服务平台，一次性申请办理营业执照、公章刻制、发票申领、参保用工登记等业务。申请材料齐全且符合法定形式的，有关部门应当当场办结；不能当场办结的，应当在一个工作日内办结。
企业可以在政务服务大厅综合窗口一次性领取营业执照、公章、发票。
推进住所（经营场所）登记申报承诺制改革、一照多址、一业一证、证照联办审批模式改革及其他改革事项，简化服务流程，创新服务方式。
期限余量 · 「一个工作日内」
-/
def left_ff8081818793d8520187b733ee955112 := remaining .workday 1
theorem rule_ff8081818793d8520187b733ee955112 (used : Nat) :
    (∃ r : Int, left_ff8081818793d8520187b733ee955112 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818793d8520187b733ee955112 .workday 0, left_ff8081818793d8520187b733ee955112 .workday 1, left_ff8081818793d8520187b733ee955112 .workday 2, left_ff8081818793d8520187b733ee955112 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文
第三十一条　市公安机关交通管理部门会同相关部门建立完善本市机动车停车综合管理服务平台，整合停车数据信息，向社会提供泊位查询、停车引导、泊位共享等服务。
提供经营服务的停车设施和面向社会免费开放的专用停车场，其经营者或者管理者应当及时将相关信息接入全市机动车停车综合管理服务平台，并实时上传停车数据信息。
已接入全市机动车停车综合管理服务平台的停车设施，其停车泊位数量、出入口位置等信息发生变化的，停车设施经营者或者管理者应当自发生变化之日起十五个工作日内上传变更信息。
鼓励其他停车设施的经营者或者管理者将相关信息上传并接入全市机动车停车综合管理服务平台。
期限余量 · 「自发生变化之日起十五个工作日内」
-/
def left_ff808181927f1276019612fd15b61209 := remaining .workday 15
theorem rule_ff808181927f1276019612fd15b61209 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019612fd15b61209 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f1276019612fd15b61209 .workday 14, left_ff808181927f1276019612fd15b61209 .workday 15, left_ff808181927f1276019612fd15b61209 .workday 16, left_ff808181927f1276019612fd15b61209 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文
第八条　违反第五条规定而吸烟的，应当予以制止，并处以10元罚款；违反第六条第（一）项规定的，给予批评教育；违反第六条第（二）、（三）项规定的，责令限期改正，逾期不改的，处以500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def fine_4028abcc612777930161287c2e313801 := inBand 50000 300000
theorem rule_4028abcc612777930161287c2e313801 (fen : Nat) :
    fine_4028abcc612777930161287c2e313801 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc612777930161287c2e313801 49999, fine_4028abcc612777930161287c2e313801 50000, fine_4028abcc612777930161287c2e313801 300000, fine_4028abcc612777930161287c2e313801 300001) =
    (false, true, true, false) := by decide

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文
第二十二条　违反本条例第十条第六项、第七项规定，由公安部门责令改正，并处以罚款：
（一）携带犬只（导盲犬、警用犬等特殊用途的除外）进入公共场所和乘坐公共交通工具、携犬出户不束犬链的，处以警告，并处以五十元罚款；
（二）在公共场所制造社会生活噪声，干扰他人正常生活的，处以警告；警告后不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_2c90e5ba64f38ff80164f3c5276a0034 := inBand 20000 50000
theorem rule_2c90e5ba64f38ff80164f3c5276a0034 (fen : Nat) :
    fine_2c90e5ba64f38ff80164f3c5276a0034 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5ba64f38ff80164f3c5276a0034 19999, fine_2c90e5ba64f38ff80164f3c5276a0034 20000, fine_2c90e5ba64f38ff80164f3c5276a0034 50000, fine_2c90e5ba64f38ff80164f3c5276a0034 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文
第四十三条　违反本条例第四十条规定，有下列行为的，由县级以上人民政府有关部门、乡镇人民政府、街道办事处根据职责分工，按照以下规定处理：
（一）甩鞭子、打陀螺、打弹弓，在非指定区域游泳、滑冰、垂钓、进行球类运动、轮滑、抖空竹、放风筝、释放飞行器、露营的，责令改正；拒不改正的，处二十元以上五十元以下的罚款；造成损失的，依法承担赔偿责任；
（二）恐吓、投打、伤害动物或者在非投喂区投喂动物的，责令改正，并可以处五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def fine_ff808181927f09310193afc466932a35 := inBand 2000 5000
theorem rule_ff808181927f09310193afc466932a35 (fen : Nat) :
    fine_ff808181927f09310193afc466932a35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff808181927f09310193afc466932a35 1999, fine_ff808181927f09310193afc466932a35 2000, fine_ff808181927f09310193afc466932a35 5000, fine_ff808181927f09310193afc466932a35 5001) =
    (false, true, true, false) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文
第十七条　养犬人应当将饲养的犬只按照下列时限送至有资质的动物诊疗机构接受犬狂犬病免疫接种，并取得犬只免疫证明：
（一）幼犬出生满三个月之日起十五日内；
（二）已经接种犬狂犬病免疫的，有效期届满前；
（三）其他犬只自养犬人取得犬只之日起十五日内。
期限余量 · 「自养犬人取得犬只之日起十五日内」
-/
def left_ff80818180641e1401806a4c2f630fee := remaining .day 15
theorem rule_ff80818180641e1401806a4c2f630fee (used : Nat) :
    (∃ r : Int, left_ff80818180641e1401806a4c2f630fee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818180641e1401806a4c2f630fee .day 14, left_ff80818180641e1401806a4c2f630fee .day 15, left_ff80818180641e1401806a4c2f630fee .day 16, left_ff80818180641e1401806a4c2f630fee .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第三十一条　违反本条例规定，未定期向再生资源回收管理部门上报回收的再生资源种类、数量、来源、去向等信息的，由再生资源回收管理部门责令限期改正；逾期不改正的，处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def fine_ff808181971b83ab019781e9abac0f29 := inBand 50000 200000
theorem rule_ff808181971b83ab019781e9abac0f29 (fen : Nat) :
    fine_ff808181971b83ab019781e9abac0f29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181971b83ab019781e9abac0f29 49999, fine_ff808181971b83ab019781e9abac0f29 50000, fine_ff808181971b83ab019781e9abac0f29 200000, fine_ff808181971b83ab019781e9abac0f29 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第四十四条　任何单位和个人对出租汽车客运经营管理中的违法行为都有权举报、投诉。
道路运输管理机构及相关部门应建立健全举报、投诉受理和奖励制度。对举报、投诉应当自受理之日起10日内调查处理完毕；情况复杂的，可延长10日；依法应由其他部门调查处理的，应及时移送其他部门；对举报、投诉无证出租营运车辆并经查实的，应给予奖励。
出租汽车经营者、驾驶员被投诉后，应携带相关证件，必要时带相关车辆到道路运输管理机构接受调查。
期限余量 · 「自受理之日起10日内」
-/
def left_ff808181927f0e7b0196186f439c671a := remaining .day 10
theorem rule_ff808181927f0e7b0196186f439c671a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196186f439c671a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b0196186f439c671a .day 9, left_ff808181927f0e7b0196186f439c671a .day 10, left_ff808181927f0e7b0196186f439c671a .day 11, left_ff808181927f0e7b0196186f439c671a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十八条　地方性法规规定的有关主管部门应当在制定、修改的地方性法规实施满两年之日起九十日内，向常务委员会书面报告地方性法规的实施情况。
期限余量 · 「九十日内」
-/
def left_ff808181927f0e7b0192adb037435fc5 := remaining .day 90
theorem rule_ff808181927f0e7b0192adb037435fc5 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192adb037435fc5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181927f0e7b0192adb037435fc5 .day 89, left_ff808181927f0e7b0192adb037435fc5 .day 90, left_ff808181927f0e7b0192adb037435fc5 .day 91, left_ff808181927f0e7b0192adb037435fc5 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文
第十条　县级以上人大常委会相关工作机构和备案审查工作机构，分别对收到的规范性文件进行审查，提出审查意见。人民代表大会相关专门委员会也可以对规范性文件进行审查。
在对规范性文件审查过程中，人民代表大会专门委员会或者常务委员会工作机构可以要求规范性文件制定机关补充相关材料，说明有关情况。对涉及人民群众切身利益、社会普遍关注重大问题等方面的规范性文件，可以通过听取专项报告、组织视察调研、听证会、论证会等方式，进行重点审查。
相关工作机构应当自收到规范性文件之日起三十日内将规范性文件及书面审查意见反馈备案审查工作机构。
期限余量 · 「自收到规范性文件之日起三十日内」
-/
def left_2c90e5ba6200715a0162506c4087351b := remaining .day 30
theorem rule_2c90e5ba6200715a0162506c4087351b (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0162506c4087351b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6200715a0162506c4087351b .day 29, left_2c90e5ba6200715a0162506c4087351b .day 30, left_2c90e5ba6200715a0162506c4087351b .day 31, left_2c90e5ba6200715a0162506c4087351b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第三十二条　城乡规划主管部门应当自作出规划许可决定之日起十个工作日内，向项目所在地人民政府通报，并通过网站等方式公布许可证件的内容、建设工程设计方案的总平面图。网站公布期限不少于二年。
建设单位应在工程开工前按城乡规划主管部门要求制做公示牌，将规划许可证件在工程施工现场全程公布；属于商品房项目的，还应在房屋预（销）售时，在房屋预（销）售场所公示。公示牌在工程建设期间应当保持完好。
期限余量 · 「自作出规划许可决定之日起十个工作日内」
-/
def left_4028abcc612777930161281b19ad5c2e := remaining .workday 10
theorem rule_4028abcc612777930161281b19ad5c2e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281b19ad5c2e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161281b19ad5c2e .workday 9, left_4028abcc612777930161281b19ad5c2e .workday 10, left_4028abcc612777930161281b19ad5c2e .workday 11, left_4028abcc612777930161281b19ad5c2e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第十九条　自建供水设施的供水管网系统需要与城市公共供水管网系统连接，建设单位或者设施所有权人应当向供水单位提出申请。
供水单位应当自收到申请之日起五个工作日内作出书面答复，除法律法规另有规定外，不得拒绝连接申请。
供水单位未按时答复或者申请人对答复有异议的，申请人可以向城市供水主管部门投诉，城市供水主管部门应当自收到投诉之日起五个工作日内作出处理。
期限余量 · 「自收到投诉之日起五个工作日内」
-/
def left_2c90e5ba6200715a0162506553bb3511 := remaining .workday 5
theorem rule_2c90e5ba6200715a0162506553bb3511 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0162506553bb3511 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5ba6200715a0162506553bb3511 .workday 4, left_2c90e5ba6200715a0162506553bb3511 .workday 5, left_2c90e5ba6200715a0162506553bb3511 .workday 6, left_2c90e5ba6200715a0162506553bb3511 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第五十九条　违反本条例规定，工程建设项目附属的园林绿化工程设计方案未经审查批准或者未按照批准的设计方案施工的，责令停止施工、限期改正或者采取其他补救措施。
违反本条例规定，擅自开发利用绿地地下空间的，责令限期改正；逾期不改正的，责令停止施工，并处二万元以上十万元以下罚款。
违反本条例规定，采伐、移植古树名木，由市、县级人民政府古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照国家有关规定处以罚款。
违反本条例规定，擅自改变绿化用地使用性质或者擅自占用城市绿地的，责令限期退还、恢复绿地原状，并处所占绿地价值三倍以上五倍以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例规定，擅自砍伐城市树木以及违反城市树木养护管理有关制度截除树木主干、去除树冠的，责令限期补植，并处树木基准价值五倍以上十倍以下的罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181989c86500198a11527982298 := inBand 2000000 10000000
theorem rule_ff808181989c86500198a11527982298 (fen : Nat) :
    fine_ff808181989c86500198a11527982298 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181989c86500198a11527982298 1999999, fine_ff808181989c86500198a11527982298 2000000, fine_ff808181989c86500198a11527982298 10000000, fine_ff808181989c86500198a11527982298 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文
第二十条　从事车辆清洗、维修经营活动，应当在室内进行，不得占用道路、绿地、公共场所等。
违反规定的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80808177e75f8801790715351e5cb8 := inBand 50000 200000
theorem rule_ff80808177e75f8801790715351e5cb8 (fen : Nat) :
    fine_ff80808177e75f8801790715351e5cb8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80808177e75f8801790715351e5cb8 49999, fine_ff80808177e75f8801790715351e5cb8 50000, fine_ff80808177e75f8801790715351e5cb8 200000, fine_ff80808177e75f8801790715351e5cb8 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第三十六条　违反本条例规定，施工单位在施工中发现原有地下管线埋设的位置不明或者不准确时，未及时报告的，由市政工程设施主管部门责令限期改正，并处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181927f127601961861cf5437bb := inBand 2000000 5000000
theorem rule_ff808181927f127601961861cf5437bb (fen : Nat) :
    fine_ff808181927f127601961861cf5437bb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181927f127601961861cf5437bb 1999999, fine_ff808181927f127601961861cf5437bb 2000000, fine_ff808181927f127601961861cf5437bb 5000000, fine_ff808181927f127601961861cf5437bb 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第十六条　城市排水设施建设竣工后，建设单位应当依法组织竣工验收，并通知排水管理部门参加。
建设单位应当自竣工验收合格之日起15日内，将竣工验收报告及相关资料报排水管理部门备案。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_4028abcc612777930161281b1d425c32 := remaining .day 15
theorem rule_4028abcc612777930161281b1d425c32 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281b1d425c32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161281b1d425c32 .day 14, left_4028abcc612777930161281b1d425c32 .day 15, left_4028abcc612777930161281b1d425c32 .day 16, left_4028abcc612777930161281b1d425c32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第十八条　城市管理综合行政执法部门查处违法行为需要查询有关资料的，相关行政主管部门应当自收到协助函件之日起七日内无偿提供。
属于相关行政主管部门职责范围的事项，需要提供专业认定意见的，相关行政主管部门应当自收到函件之日起十五日内出具专业认定意见并附相关依据；不能按时提供的，应当书面说明理由并明确答复期限。
对不属于自身行政管理职责范围内的事项，相关行政主管部门应当书面函告城市管理综合行政执法部门。
期限余量 · 「自收到函件之日起十五日内」
-/
def left_2c90e5bb6a291f86016bc12d47802ea2 := remaining .day 15
theorem rule_2c90e5bb6a291f86016bc12d47802ea2 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016bc12d47802ea2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb6a291f86016bc12d47802ea2 .day 14, left_2c90e5bb6a291f86016bc12d47802ea2 .day 15, left_2c90e5bb6a291f86016bc12d47802ea2 .day 16, left_2c90e5bb6a291f86016bc12d47802ea2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文
第七十九条　违反本条例规定，烘干、晾晒畜禽粪便的，由环境保护主管部门责令停止生产或关闭，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819c230ed9019c26852e5111e6 := inBand 500000 2000000
theorem rule_ff8081819c230ed9019c26852e5111e6 (fen : Nat) :
    fine_ff8081819c230ed9019c26852e5111e6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819c230ed9019c26852e5111e6 499999, fine_ff8081819c230ed9019c26852e5111e6 500000, fine_ff8081819c230ed9019c26852e5111e6 2000000, fine_ff8081819c230ed9019c26852e5111e6 2000001) =
    (false, true, true, false) := by decide

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文
第二十三条　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正。
工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，有关单位及其人员应当予以协助，如实提供情况和材料，不得以任何方式进行阻挠和刁难。
工会就有关职工权益方面所提出的意见或者要求认真处理、纠正的问题，用人单位应当在收到书面意见之日起十五日内予以答复，并将处理结果书面告知工会。
期限余量 · 「十五日内」
-/
def left_ff808181927f12760192adbb74480560 := remaining .day 15
theorem rule_ff808181927f12760192adbb74480560 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192adbb74480560 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760192adbb74480560 .day 14, left_ff808181927f12760192adbb74480560 .day 15, left_ff808181927f12760192adbb74480560 .day 16, left_ff808181927f12760192adbb74480560 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文
第二十六条　违反本条例第十六条第三项规定不立即采取应急措施的，由生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081818b287dfc018b45d799320c24 := inBand 2000000 10000000
theorem rule_ff8081818b287dfc018b45d799320c24 (fen : Nat) :
    fine_ff8081818b287dfc018b45d799320c24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818b287dfc018b45d799320c24 1999999, fine_ff8081818b287dfc018b45d799320c24 2000000, fine_ff8081818b287dfc018b45d799320c24 10000000, fine_ff8081818b287dfc018b45d799320c24 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文
第四十六条　违反本条例第二十九条规定，在文物、名胜古迹、历史建筑、传统民居上刻划、涂污或者擅自张贴悬挂的，由正定县人民政府相关部门责令其停止违法行为，采取补救措施恢复原状，处警告或者二百元以下的罚款；情节较重的，处二百元以上五百元以下的罚款；违反《中华人民共和国治安管理处罚法》的，依法进行处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8080816ecb2302016eda802a9261c5 := inBand 20000 50000
theorem rule_ff8080816ecb2302016eda802a9261c5 (fen : Nat) :
    fine_ff8080816ecb2302016eda802a9261c5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8080816ecb2302016eda802a9261c5 19999, fine_ff8080816ecb2302016eda802a9261c5 20000, fine_ff8080816ecb2302016eda802a9261c5 50000, fine_ff8080816ecb2302016eda802a9261c5 50001) =
    (false, true, true, false) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第九条　公民正常死亡的遗体应当自死亡之日起7日内实施火化。
公民因患烈性传染病死亡的，死者亲属或者死者所在单位及医疗机构应当即时向殡葬管理机构和卫生防疫部门报告，并在24小时内实施火化。
遗体火化时，丧主应按照国家有关规定出具死亡证明。
期限余量 · 「自死亡之日起7日内」
-/
def left_4028abcc612777930161287c36393805 := remaining .day 7
theorem rule_4028abcc612777930161287c36393805 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287c36393805 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161287c36393805 .day 6, left_4028abcc612777930161287c36393805 .day 7, left_4028abcc612777930161287c36393805 .day 8, left_4028abcc612777930161287c36393805 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文
第三十三条　审批机关受理取水申请后，应当对取水申请材料进行全面审查，并综合考虑取水可能对水资源的节约保护及国民经济和社会发展带来的影响，自受理申请之日起20个工作日内，决定是否批准取水申请。符合条件的，作出批准的决定，并签发取水申请批准文件；不符合条件的，作出不予批准的决定，并书面告知申请人不予批准的理由和依据。
期限余量 · 「自受理申请之日起20个工作日内」
-/
def left_ff808181927f0e7b0196185ca1b465bf := remaining .workday 20
theorem rule_ff808181927f0e7b0196185ca1b465bf (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196185ca1b465bf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f0e7b0196185ca1b465bf .workday 19, left_ff808181927f0e7b0196185ca1b465bf .workday 20, left_ff808181927f0e7b0196185ca1b465bf .workday 21, left_ff808181927f0e7b0196185ca1b465bf .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文
第四十三条　违反本条例第二十五条第（一）、（二）、（三）、（四）、（七）项规定的，由市、县级水行政主管部门责令停止违法行为、排除阻碍或者采取其他补救措施，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080817282cc93017291ac87460874 := inBand 1000000 5000000
theorem rule_ff8080817282cc93017291ac87460874 (fen : Nat) :
    fine_ff8080817282cc93017291ac87460874 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080817282cc93017291ac87460874 999999, fine_ff8080817282cc93017291ac87460874 1000000, fine_ff8080817282cc93017291ac87460874 5000000, fine_ff8080817282cc93017291ac87460874 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文
第四十八条　违反本条例第三十六条规定，擅自在滹沱河管理范围内举办游乐、演艺、灯光秀等文化、旅游、体育活动的，由市、沿河县（市、区）相关行政主管部门责令停止违法行为，恢复原状或者采取补救措施，没收违法所得，并可处警告或者一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181842c283a0184378718c432ee := inBand 1000000 5000000
theorem rule_ff808181842c283a0184378718c432ee (fen : Nat) :
    fine_ff808181842c283a0184378718c432ee fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181842c283a0184378718c432ee 999999, fine_ff808181842c283a0184378718c432ee 1000000, fine_ff808181842c283a0184378718c432ee 5000000, fine_ff808181842c283a0184378718c432ee 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文
第三十七条　违反本条例规定,未按规定参加消除病媒生物活动或者病媒生物密度超出国家规定标准的单位,由市或者县(市、区)人民政府卫生健康主管部门责令限期改正;逾期不改正的,给予警告,并可处以一百元以上二千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def fine_ff808181806420f3018068fc147e0ecf := inBand 10000 200000
theorem rule_ff808181806420f3018068fc147e0ecf (fen : Nat) :
    fine_ff808181806420f3018068fc147e0ecf fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_ff808181806420f3018068fc147e0ecf 9999, fine_ff808181806420f3018068fc147e0ecf 10000, fine_ff808181806420f3018068fc147e0ecf 200000, fine_ff808181806420f3018068fc147e0ecf 200001) =
    (false, true, true, false) := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文
第五十一条　违反本条例第二十一条规定，生产经营者未遵守限制商品过度包装的强制性标准的，由县级以上人民政府市场监督管理部门或者有关部门责令改正；拒不改正的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff80808177e75f880179070902c15c66 := inBand 2000000 10000000
theorem rule_ff80808177e75f880179070902c15c66 (fen : Nat) :
    fine_ff80808177e75f880179070902c15c66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880179070902c15c66 1999999, fine_ff80808177e75f880179070902c15c66 2000000, fine_ff80808177e75f880179070902c15c66 10000000, fine_ff80808177e75f880179070902c15c66 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文
第三十二条　违反本条例规定，建筑所有权人或者受托管理人损坏或者擅自拆改与建筑绿色性能相关设施设备的，由住房城乡建设主管部门责令限期改正；逾期不改正的，对单位处三万元以上五万元以下罚款，对个人处五千元以上一万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff8081819cf9f6cf019d906771c94abf := inBand 3000000 5000000
theorem rule_ff8081819cf9f6cf019d906771c94abf (fen : Nat) :
    fine_ff8081819cf9f6cf019d906771c94abf fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019d906771c94abf 2999999, fine_ff8081819cf9f6cf019d906771c94abf 3000000, fine_ff8081819cf9f6cf019d906771c94abf 5000000, fine_ff8081819cf9f6cf019d906771c94abf 5000001) =
    (false, true, true, false) := by decide

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文
第三十一条　违反本条例第二十四条第（一）项规定的，按照有关法律法规的规定予以处罚；
违反第（二）项规定的，责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款；
违反第（三）项规定的，责令恢复原状或者采取其他补救措施，处五十元的罚款。情节较重的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；
违反第（四）项规定的，责令支付修复费用，并处一千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80808177e75f880179071bd2de5cf0 := inBand 1000000 10000000
theorem rule_ff80808177e75f880179071bd2de5cf0 (fen : Nat) :
    fine_ff80808177e75f880179071bd2de5cf0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880179071bd2de5cf0 999999, fine_ff80808177e75f880179071bd2de5cf0 1000000, fine_ff80808177e75f880179071bd2de5cf0 10000000, fine_ff80808177e75f880179071bd2de5cf0 10000001) =
    (false, true, true, false) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第三十八条　轨道交通经营单位应当建立投诉处理机制并向社会公布。
轨道交通经营单位对乘客投诉应当自受理之日起七个工作日内作出答复。乘客对答复有异议的，可以向市轨道交通管理机构申诉，市轨道交通管理机构应当及时作出答复。乘客也可以直接就运营服务质量问题向市轨道交通管理机构投诉。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff8081819aedd494019b02394cdb1185 := remaining .workday 7
theorem rule_ff8081819aedd494019b02394cdb1185 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b02394cdb1185 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819aedd494019b02394cdb1185 .workday 6, left_ff8081819aedd494019b02394cdb1185 .workday 7, left_ff8081819aedd494019b02394cdb1185 .workday 8, left_ff8081819aedd494019b02394cdb1185 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
