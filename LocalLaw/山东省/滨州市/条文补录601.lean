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

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第十一条（节选）　已建成的中小学校不能满足学生集中就餐需求的，应当创造条件改建、扩建食堂；
分句条件义务
-/
def check_04e56690c44c_11 : Branch := ⟨.d, "已建成的中小学校不能满足学生集中就餐需求的", "", "创造条件改建、扩建食堂", ""⟩
theorem rule_04e56690c44c_11 (e) :
    evaluate check_04e56690c44c_11 e = .opposed ↔ Violated check_04e56690c44c_11 e :=
  conflict_iff _ _
example : tests check_04e56690c44c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十三条（节选）　供热工程竣工后，供热企业、房地产开发企业等建设单位应当组织竣工验收；
分句条件义务
-/
def check_5d7cb166ef77_13 : Branch := ⟨.d, "供热工程竣工后", "供热企业、房地产开发企业等建设单位", "组织竣工验收", ""⟩
theorem rule_5d7cb166ef77_13 (e) :
    evaluate check_5d7cb166ef77_13 e = .opposed ↔ Violated check_5d7cb166ef77_13 e :=
  conflict_iff _ _
example : tests check_5d7cb166ef77_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三十七条（节选）　在施工中造成供热设施损坏的，应当立即通知供热企业修复，并赔偿损失。
条件下的两项义务
-/
def check_5d7cb166ef77_37 : Branch := ⟨.dd, "在施工中造成供热设施损坏的", "", "立即通知供热企业修复", "赔偿损失"⟩
theorem rule_5d7cb166ef77_37 (e) :
    evaluate check_5d7cb166ef77_37 e = .opposed ↔ Violated check_5d7cb166ef77_37 e :=
  conflict_iff _ _
example : tests check_5d7cb166ef77_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第四十四条（节选）　供用热双方发生供热争议的，应当依据合同的约定进行协商；
分句条件义务
-/
def check_5d7cb166ef77_44 : Branch := ⟨.d, "供用热双方发生供热争议的", "", "依据合同的约定进行协商", ""⟩
theorem rule_5d7cb166ef77_44 (e) :
    evaluate check_5d7cb166ef77_44 e = .opposed ↔ Violated check_5d7cb166ef77_44 e :=
  conflict_iff _ _
example : tests check_5d7cb166ef77_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十六条（节选）　举行大型活动需要使用机关事业单位停车场的，相关单位应当向公众免费开放。
分句条件义务
-/
def check_7656ce213235_16 : Branch := ⟨.d, "举行大型活动需要使用机关事业单位停车场的", "相关单位", "向公众免费开放", ""⟩
theorem rule_7656ce213235_16 (e) :
    evaluate check_7656ce213235_16 e = .opposed ↔ Violated check_7656ce213235_16 e :=
  conflict_iff _ _
example : tests check_7656ce213235_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十五条（节选）　获准使用地理标志证明商标、地理标志专用标志的，应当按照有关标准种植、生产、加工、经营，并规范标注有关标志标识。
条件下的两项义务
-/
def check_e613b7ffa3e3_15 : Branch := ⟨.dd, "获准使用地理标志证明商标、地理标志专用标志的", "", "按照有关标准种植、生产、加工、经营", "规范标注有关标志标识"⟩
theorem rule_e613b7ffa3e3_15 (e) :
    evaluate check_e613b7ffa3e3_15 e = .opposed ↔ Violated check_e613b7ffa3e3_15 e :=
  conflict_iff _ _
example : tests check_e613b7ffa3e3_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十九条（节选）　不能按期完成起草工作的，应当向常务委员会主任会议说明情况。
分句条件义务
-/
def check_de3dc0281809_19 : Branch := ⟨.d, "不能按期完成起草工作的", "", "向常务委员会主任会议说明情况", ""⟩
theorem rule_de3dc0281809_19 (e) :
    evaluate check_de3dc0281809_19 e = .opposed ↔ Violated check_de3dc0281809_19 e :=
  conflict_iff _ _
example : tests check_de3dc0281809_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十一条（节选）　涉嫌违法用电的，供电企业应当依据法律、行政法规的规定，中止供电。
分句条件义务
-/
def check_0c9ba6bfcf7f_31 : Branch := ⟨.d, "涉嫌违法用电的", "供电企业", "依据法律、行政法规的规定，中止供电", ""⟩
theorem rule_0c9ba6bfcf7f_31 (e) :
    evaluate check_0c9ba6bfcf7f_31 e = .opposed ↔ Violated check_0c9ba6bfcf7f_31 e :=
  conflict_iff _ _
example : tests check_0c9ba6bfcf7f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十一条（节选）　新建、改建、扩建城区道路及长途汽车站、火车站、大型居住中心、大型购物中心、大型文化娱乐场所、旅游景点和体育场馆等项目时，应当按照规划建设交通接驳站（点），并预留公共自行车服务网点设施建设用地和水、电、光纤接口。
条件下的两项义务
-/
def check_ab4a4b09ee0a_11 : Branch := ⟨.dd, "新建、改建、扩建城区道路及长途汽车站、火车站、大型居住中心、大型购物中心、大型文化娱乐场所、旅游景点和体育场馆等项目时", "", "按照规划建设交通接驳站（点）", "预留公共自行车服务网点设施建设用地和水、电、光纤接口"⟩
theorem rule_ab4a4b09ee0a_11 (e) :
    evaluate check_ab4a4b09ee0a_11 e = .opposed ↔ Violated check_ab4a4b09ee0a_11 e :=
  conflict_iff _ _
example : tests check_ab4a4b09ee0a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十八条（节选）　影响通行的，公安机关交通管理部门应当提前向市民公告并提供绕行建议方案。
分句条件义务
-/
def check_ab4a4b09ee0a_18 : Branch := ⟨.d, "影响通行的", "公安机关交通管理部门", "提前向市民公告并提供绕行建议方案", ""⟩
theorem rule_ab4a4b09ee0a_18 (e) :
    evaluate check_ab4a4b09ee0a_18 e = .opposed ↔ Violated check_ab4a4b09ee0a_18 e :=
  conflict_iff _ _
example : tests check_ab4a4b09ee0a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第九条（节选）　牵头部门线下受理或者容缺受理后，应当将申请材料及时上传审批管理系统，实行网上审批。
分句条件义务
-/
def check_69cd73b828e4_9 : Branch := ⟨.d, "牵头部门线下受理或者容缺受理后", "", "将申请材料及时上传审批管理系统，实行网上审批", ""⟩
theorem rule_69cd73b828e4_9 (e) :
    evaluate check_69cd73b828e4_9 e = .opposed ↔ Violated check_69cd73b828e4_9 e :=
  conflict_iff _ _
example : tests check_69cd73b828e4_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十二条（节选）　通过告知承诺制提出申请的，申请人应当以书面形式承诺，并承担相应法律后果。
条件下的两项义务
-/
def check_69cd73b828e4_12 : Branch := ⟨.dd, "通过告知承诺制提出申请的", "申请人", "以书面形式承诺", "承担相应法律后果"⟩
theorem rule_69cd73b828e4_12 (e) :
    evaluate check_69cd73b828e4_12 e = .opposed ↔ Violated check_69cd73b828e4_12 e :=
  conflict_iff _ _
example : tests check_69cd73b828e4_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第二十一条（节选）　没有依据的，不得作为办理行政审批的条件。
分句条件禁止
-/
def check_69cd73b828e4_21 : Branch := ⟨.b, "没有依据的", "", "作为办理行政审批的条件", ""⟩
theorem rule_69cd73b828e4_21 (e) :
    evaluate check_69cd73b828e4_21 e = .opposed ↔ Violated check_69cd73b828e4_21 e :=
  conflict_iff _ _
example : tests check_69cd73b828e4_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十三条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持；
分句条件义务
-/
def check_381d90849260_23 : Branch := ⟨.d, "志愿者参加志愿服务活动的", "所在单位", "给予支持", ""⟩
theorem rule_381d90849260_23 (e) :
    evaluate check_381d90849260_23 e = .opposed ↔ Violated check_381d90849260_23 e :=
  conflict_iff _ _
example : tests check_381d90849260_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十六条（节选）　对不属于本部门职责的，应当及时通知并移交有关部门处理。
分句条件义务
-/
def check_f21cdff5701b_36 : Branch := ⟨.d, "对不属于本部门职责的", "", "及时通知并移交有关部门处理", ""⟩
theorem rule_f21cdff5701b_36 (e) :
    evaluate check_f21cdff5701b_36 e = .opposed ↔ Violated check_f21cdff5701b_36 e :=
  conflict_iff _ _
example : tests check_f21cdff5701b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第二十一条（节选）　不属于本部门职责的，应当及时移交相关职能部门处理。
分句条件义务
-/
def check_32e6baa2528e_21 : Branch := ⟨.d, "不属于本部门职责的", "", "及时移交相关职能部门处理", ""⟩
theorem rule_32e6baa2528e_21 (e) :
    evaluate check_32e6baa2528e_21 e = .opposed ↔ Violated check_32e6baa2528e_21 e :=
  conflict_iff _ _
example : tests check_32e6baa2528e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第九条（节选）　配备餐饮区或者集中休息区的，应当增设厨余垃圾收集容器；
分句条件义务
-/
def check_d22a4a909097_9 : Branch := ⟨.d, "配备餐饮区或者集中休息区的", "", "增设厨余垃圾收集容器", ""⟩
theorem rule_d22a4a909097_9 (e) :
    evaluate check_d22a4a909097_9 e = .opposed ↔ Violated check_d22a4a909097_9 e :=
  conflict_iff _ _
example : tests check_d22a4a909097_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
