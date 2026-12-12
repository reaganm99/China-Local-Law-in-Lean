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

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第七条（节选）　未经教育部门及有关部门批准，任何单位和个人不得在规划教育用地内新建、改建、扩建和翻建非教育用的临时性或永久性设施。
批准或同意等前提
-/
def check_ee55bc2ed5d7_7 : Clause := .ban "未经教育部门及有关部门批准" "任何单位和个人" "在规划教育用地内新建、改建、扩建和翻建非教育用的临时性或永久性设施"
theorem rule_ee55bc2ed5d7_7 (f : Key → Fact) :
    evaluate check_ee55bc2ed5d7_7 f = .opposed ↔ Opposed check_ee55bc2ed5d7_7 f :=
  opposed_iff _ _
example : probes check_ee55bc2ed5d7_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十一条（节选）　主任委员因故不能出席会议时，应当委托副主任委员主持。
阶段义务
-/
def check_64dc60b689b6_21 : Clause := .duty "主任委员因故不能出席会议时" "" "委托副主任委员主持"
theorem rule_64dc60b689b6_21 (f : Key → Fact) :
    evaluate check_64dc60b689b6_21 f = .opposed ↔ Opposed check_64dc60b689b6_21 f :=
  opposed_iff _ _
example : probes check_64dc60b689b6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十一条（节选）　物业服务人代收代缴供水、供电、供燃气、通信、有线电视等费用时，不得向业主收取手续费等额外费用。
阶段禁止
-/
def check_8b1d0031dabf_31 : Clause := .ban "物业服务人代收代缴供水、供电、供燃气、通信、有线电视等费用时" "" "向业主收取手续费等额外费用"
theorem rule_8b1d0031dabf_31 (f : Key → Fact) :
    evaluate check_8b1d0031dabf_31 f = .opposed ↔ Opposed check_8b1d0031dabf_31 f :=
  opposed_iff _ _
example : probes check_8b1d0031dabf_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_e18200e5f990_31 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_e18200e5f990_31 (f : Key → Fact) :
    evaluate check_e18200e5f990_31 f = .opposed ↔ Opposed check_e18200e5f990_31 f :=
  opposed_iff _ _
example : probes check_e18200e5f990_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第八条（节选）　供热工程验收合格后，建设单位应当向市城市建设档案管理机构移交工程建设档案。
阶段义务
-/
def check_2e87e7ba3a0c_8 : Clause := .duty "供热工程验收合格后" "建设单位" "向市城市建设档案管理机构移交工程建设档案"
theorem rule_2e87e7ba3a0c_8 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_8 f = .opposed ↔ Opposed check_2e87e7ba3a0c_8 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第九条（节选）　规划和自然资源部门在审批建设项目用地时，应当保证热源厂、热力站和供热管线的建设用地。
阶段义务
-/
def check_2e87e7ba3a0c_9 : Clause := .duty "规划和自然资源部门在审批建设项目用地时" "" "保证热源厂、热力站和供热管线的建设用地"
theorem rule_2e87e7ba3a0c_9 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_9 f = .opposed ↔ Opposed check_2e87e7ba3a0c_9 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十四条（节选）　供热期内或者热用户的用热权益不能得到有效保障时，供热经营企业不得退出或者部分退出供热经营活动。
阶段禁止
-/
def check_2e87e7ba3a0c_24 : Clause := .ban "供热期内或者热用户的用热权益不能得到有效保障时" "供热经营企业" "退出或者部分退出供热经营活动"
theorem rule_2e87e7ba3a0c_24 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_24 f = .opposed ↔ Opposed check_2e87e7ba3a0c_24 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十五条（节选）　工程建设施工前，建设单位应当查明供热管网情况。
阶段义务
-/
def check_2e87e7ba3a0c_45 : Clause := .duty "工程建设施工前" "建设单位" "查明供热管网情况"
theorem rule_2e87e7ba3a0c_45 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_45 f = .opposed ↔ Opposed check_2e87e7ba3a0c_45 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十五条（节选）　市城市管理部门在接到饲养犬只影响市容和环境卫生的举报、投诉后，应当及时到达现场进行处理。
阶段义务
-/
def check_c3481f729050_15 : Clause := .duty "市城市管理部门在接到饲养犬只影响市容和环境卫生的举报、投诉后" "" "及时到达现场进行处理"
theorem rule_c3481f729050_15 (f : Key → Fact) :
    evaluate check_c3481f729050_15 f = .opposed ↔ Opposed check_c3481f729050_15 f :=
  opposed_iff _ _
example : probes check_c3481f729050_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十六条（节选）　未经有关部门审核批准，不得擅自改变客运出租汽车的车型、车体颜色和牌照号码或擅自拆除、改动出租汽车客运服务设施、标志。
批准或同意等前提
-/
def check_0c7313950453_26 : Clause := .ban "未经有关部门审核批准" "" "擅自改变客运出租汽车的车型、车体颜色和牌照号码或擅自拆除、改动出租汽车客运服务设施、标志"
theorem rule_0c7313950453_26 (f : Key → Fact) :
    evaluate check_0c7313950453_26 f = .opposed ↔ Opposed check_0c7313950453_26 f :=
  opposed_iff _ _
example : probes check_0c7313950453_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十一条（节选）　新建房屋交付使用时，建设单位应当将房屋的主体结构、承重结构、抗震结构、消防设计和设计使用年限等事项书面告知购房人。
阶段义务
-/
def check_2b4bde82e44b_11 : Clause := .duty "新建房屋交付使用时" "建设单位" "将房屋的主体结构、承重结构、抗震结构、消防设计和设计使用年限等事项书面告知购房人"
theorem rule_2b4bde82e44b_11 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_11 f = .opposed ↔ Opposed check_2b4bde82e44b_11 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十三条（节选）　县（市）区房屋安全行政主管部门接到有关危险房屋或者房屋安全隐患的报告时，应当立即通报相关部门。
阶段义务
-/
def check_2b4bde82e44b_23 : Clause := .duty "县（市）区房屋安全行政主管部门接到有关危险房屋或者房屋安全隐患的报告时" "" "立即通报相关部门"
theorem rule_2b4bde82e44b_23 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_23 f = .opposed ↔ Opposed check_2b4bde82e44b_23 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十一条（节选）　房屋安全鉴定机构和房屋安全鉴定人员从事房屋安全鉴定时，必须按照有关专业技术标准、规范、规程进行。
阶段义务
-/
def check_2b4bde82e44b_31 : Clause := .duty "房屋安全鉴定机构和房屋安全鉴定人员从事房屋安全鉴定时" "" "按照有关专业技术标准、规范、规程进行"
theorem rule_2b4bde82e44b_31 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_31 f = .opposed ↔ Opposed check_2b4bde82e44b_31 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十九条（节选）　在市政设施范围内新建、改建、扩建及维修各种地下管线后，其产权单位必须将工程竣工图纸和相关技术资料存入城建档案管理机构备查。
阶段义务
-/
def check_0ecadfda04d0_19 : Clause := .duty "在市政设施范围内新建、改建、扩建及维修各种地下管线后" "其产权单位" "将工程竣工图纸和相关技术资料存入城建档案管理机构备查"
theorem rule_0ecadfda04d0_19 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_19 f = .opposed ↔ Opposed check_0ecadfda04d0_19 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十条（节选）　公安交通管理部门在处理相关事故时，应当及时通知市政设施、城市管理行政主管部门或者其他产权人（管理人）。
阶段义务
-/
def check_0ecadfda04d0_20 : Clause := .duty "公安交通管理部门在处理相关事故时" "" "及时通知市政设施、城市管理行政主管部门或者其他产权人（管理人）"
theorem rule_0ecadfda04d0_20 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_20 f = .opposed ↔ Opposed check_0ecadfda04d0_20 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十三条（节选）　产权单位维修养护作业时，应当在市政设施管理机构的监管下进行。
阶段义务
-/
def check_0ecadfda04d0_33 : Clause := .duty "产权单位维修养护作业时" "" "在市政设施管理机构的监管下进行"
theorem rule_0ecadfda04d0_33 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_33 f = .opposed ↔ Opposed check_0ecadfda04d0_33 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十条（节选）　违法行为人委托有资质的单位对损害的市政设施修复后，应当经市政设施管理机构验收合格。
阶段义务
-/
def check_0ecadfda04d0_60 : Clause := .duty "违法行为人委托有资质的单位对损害的市政设施修复后" "" "经市政设施管理机构验收合格"
theorem rule_0ecadfda04d0_60 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_60 f = .opposed ↔ Opposed check_0ecadfda04d0_60 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十四条（节选）　开展志愿服务活动时，有关部门和单位应当提供必要的便利和保障。
阶段义务
-/
def check_043e2d3e4340_14 : Clause := .duty "开展志愿服务活动时" "有关部门和单位" "提供必要的便利和保障"
theorem rule_043e2d3e4340_14 (f : Key → Fact) :
    evaluate check_043e2d3e4340_14 f = .opposed ↔ Opposed check_043e2d3e4340_14 f :=
  opposed_iff _ _
example : probes check_043e2d3e4340_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十三条（节选）　旅游景区、景点进行较大幅度修缮仍向旅游者开放时，应当在售票处作出情况公告。
阶段义务
-/
def check_ef06595ad1cd_43 : Clause := .duty "旅游景区、景点进行较大幅度修缮仍向旅游者开放时" "" "在售票处作出情况公告"
theorem rule_ef06595ad1cd_43 (f : Key → Fact) :
    evaluate check_ef06595ad1cd_43 f = .opposed ↔ Opposed check_ef06595ad1cd_43 f :=
  opposed_iff _ _
example : probes check_ef06595ad1cd_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第七条（节选）　未经批准，任何单位和个人不得擅自举办、合并民办学校或者改变民办学校名称、层次和类别。
批准或同意等前提
-/
def check_a3f4c0a03ef0_7 : Clause := .ban "未经批准" "任何单位和个人" "擅自举办、合并民办学校或者改变民办学校名称、层次和类别"
theorem rule_a3f4c0a03ef0_7 (f : Key → Fact) :
    evaluate check_a3f4c0a03ef0_7 f = .opposed ↔ Opposed check_a3f4c0a03ef0_7 f :=
  opposed_iff _ _
example : probes check_a3f4c0a03ef0_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十四条（节选）　民办学校终止时，应当依法进行财务清算。
阶段义务
-/
def check_a3f4c0a03ef0_34 : Clause := .duty "民办学校终止时" "" "依法进行财务清算"
theorem rule_a3f4c0a03ef0_34 (f : Key → Fact) :
    evaluate check_a3f4c0a03ef0_34 f = .opposed ↔ Opposed check_a3f4c0a03ef0_34 f :=
  opposed_iff _ _
example : probes check_a3f4c0a03ef0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十三条（节选）　各级气象台站监测到灾害性天气和气象灾害可能发生或者已经发生时，应当立即报告本级气象主管机构。
阶段义务
-/
def check_bc61d3ffe012_13 : Clause := .duty "各级气象台站监测到灾害性天气和气象灾害可能发生或者已经发生时" "" "立即报告本级气象主管机构"
theorem rule_bc61d3ffe012_13 (f : Key → Fact) :
    evaluate check_bc61d3ffe012_13 f = .opposed ↔ Opposed check_bc61d3ffe012_13 f :=
  opposed_iff _ _
example : probes check_bc61d3ffe012_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十五条（节选）　水土保持监督管理人员在依法执行公务时，必须佩戴明显标志和持有县级以上人民政府颁发的水土保持监督检查证件。
阶段义务
-/
def check_68580fe61262_25 : Clause := .duty "水土保持监督管理人员在依法执行公务时" "" "佩戴明显标志和持有县级以上人民政府颁发的水土保持监督检查证件"
theorem rule_68580fe61262_25 (f : Key → Fact) :
    evaluate check_68580fe61262_25 f = .opposed ↔ Opposed check_68580fe61262_25 f :=
  opposed_iff _ _
example : probes check_68580fe61262_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十五条（节选）　经批准建设的各类跨河、临河、穿河等工程竣工验收前，必须按河道主管部门的要求清除施工残渣、引道、围堰、平整河床。
阶段义务
-/
def check_1730cf77969b_35 : Clause := .duty "经批准建设的各类跨河、临河、穿河等工程竣工验收前" "" "按河道主管部门的要求清除施工残渣、引道、围堰、平整河床"
theorem rule_1730cf77969b_35 (f : Key → Fact) :
    evaluate check_1730cf77969b_35 f = .opposed ↔ Opposed check_1730cf77969b_35 f :=
  opposed_iff _ _
example : probes check_1730cf77969b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五条（节选）　教育、劳动和社会保障、卫生、药品监督、文化、公安等行政主管部门审批物业管理区域内的经营场所时，应当查验相邻业主同意改变住宅、车库用途的书面意见及有关部门的批准文件。
阶段义务
-/
def check_eb7a7c354e0f_5 : Clause := .duty "教育、劳动和社会保障、卫生、药品监督、文化、公安等行政主管部门审批物业管理区域内的经营场所时" "" "查验相邻业主同意改变住宅、车库用途的书面意见及有关部门的批准文件"
theorem rule_eb7a7c354e0f_5 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_5 f = .opposed ↔ Opposed check_eb7a7c354e0f_5 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十三条（节选）　街道办事处（乡镇人民政府）组织召开首次业主大会会议前，应当成立首次业主大会会议筹备组。
阶段义务
-/
def check_eb7a7c354e0f_13 : Clause := .duty "街道办事处（乡镇人民政府）组织召开首次业主大会会议前" "" "成立首次业主大会会议筹备组"
theorem rule_eb7a7c354e0f_13 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_13 f = .opposed ↔ Opposed check_eb7a7c354e0f_13 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十四条（节选）　未经占建筑物总面积2/3以上且占总人数2/3以上的业主同意，不得改变物业服务用房的用途。
批准或同意等前提
-/
def check_eb7a7c354e0f_34 : Clause := .ban "未经占建筑物总面积2/3以上且占总人数2/3以上的业主同意" "" "改变物业服务用房的用途"
theorem rule_eb7a7c354e0f_34 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_34 f = .opposed ↔ Opposed check_eb7a7c354e0f_34 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十二条（节选）　前期物业管理期间，任何单位和个人不得利用共用部位、共用设施设备进行经营。
阶段禁止
-/
def check_eb7a7c354e0f_62 : Clause := .ban "前期物业管理期间" "任何单位和个人" "利用共用部位、共用设施设备进行经营"
theorem rule_eb7a7c354e0f_62 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_62 f = .opposed ↔ Opposed check_eb7a7c354e0f_62 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_62 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十条（节选）　农村和城市绿化规划经批准后，不得随意改变。
阶段禁止
-/
def check_97a3e3e7b107_10 : Clause := .ban "农村和城市绿化规划经批准后" "" "随意改变"
theorem rule_97a3e3e7b107_10 (f : Key → Fact) :
    evaluate check_97a3e3e7b107_10 f = .opposed ↔ Opposed check_97a3e3e7b107_10 f :=
  opposed_iff _ _
example : probes check_97a3e3e7b107_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
