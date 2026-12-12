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

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十八条（节选）　原有用地面积低于规定标准的，应当依法提高。
条件义务
-/
def check_190ef75e96d2_18 : Clause := .duty "原有用地面积低于规定标准的" "" "依法提高"
theorem rule_190ef75e96d2_18 (f : Key → Fact) :
    evaluate check_190ef75e96d2_18 f = .opposed ↔ Opposed check_190ef75e96d2_18 f :=
  opposed_iff _ _
example : probes check_190ef75e96d2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十七条（节选）　中小学校、幼儿园门前和周边道路具备规划建设条件的，应当按照规定设置人行天桥和地下通道。
条件义务
-/
def check_190ef75e96d2_27 : Clause := .duty "中小学校、幼儿园门前和周边道路具备规划建设条件的" "" "按照规定设置人行天桥和地下通道"
theorem rule_190ef75e96d2_27 (f : Key → Fact) :
    evaluate check_190ef75e96d2_27 f = .opposed ↔ Opposed check_190ef75e96d2_27 f :=
  opposed_iff _ _
example : probes check_190ef75e96d2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十一条（节选）　对工业用地控制线进行调整的，应当做到规模总量占补平衡、土地使用效率提升。
条件义务
-/
def check_e2f170ec8502_11 : Clause := .duty "对工业用地控制线进行调整的" "" "做到规模总量占补平衡、土地使用效率提升"
theorem rule_e2f170ec8502_11 (f : Key → Fact) :
    evaluate check_e2f170ec8502_11 f = .opposed ↔ Opposed check_e2f170ec8502_11 f :=
  opposed_iff _ _
example : probes check_e2f170ec8502_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十条（节选）　新建、改建、扩建建筑物的，应当按照国家有关规定和本市确定的配建标准配建停车场。
条件义务
-/
def check_076b07001083_10 : Clause := .duty "新建、改建、扩建建筑物的" "" "按照国家有关规定和本市确定的配建标准配建停车场"
theorem rule_076b07001083_10 (f : Key → Fact) :
    evaluate check_076b07001083_10 f = .opposed ↔ Opposed check_076b07001083_10 f :=
  opposed_iff _ _
example : probes check_076b07001083_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十三条（节选）　对社会资本投资建设公共停车场的，市、区人民政府应当依法予以资金、政策支持。
条件义务
-/
def check_076b07001083_13 : Clause := .duty "对社会资本投资建设公共停车场的" "市、区人民政府" "依法予以资金、政策支持"
theorem rule_076b07001083_13 (f : Key → Fact) :
    evaluate check_076b07001083_13 f = .opposed ↔ Opposed check_076b07001083_13 f :=
  opposed_iff _ _
example : probes check_076b07001083_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第三十条（节选）　餐饮服务经营者和国家机关、企业事业单位食堂等餐厨垃圾产生单位应当建立餐厨垃圾处置管理制度，并按照规定收集和处置。
并列义务
-/
def check_3e99cd823179_30 : Clause := .both "餐饮服务经营者和国家机关、企业事业单位食堂等餐厨垃圾产生单位" "建立餐厨垃圾处置管理制度" "按照规定收集和处置"
theorem rule_3e99cd823179_30 (f : Key → Fact) :
    evaluate check_3e99cd823179_30 f = .opposed ↔ Opposed check_3e99cd823179_30 f :=
  opposed_iff _ _
example : probes check_3e99cd823179_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十四条（节选）　当事人提出的事实、理由或者证据成立的，城市管理综合执法部门应当采纳。
条件义务
-/
def check_510eb21a9bfa_24 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "城市管理综合执法部门" "采纳"
theorem rule_510eb21a9bfa_24 (f : Key → Fact) :
    evaluate check_510eb21a9bfa_24 f = .opposed ↔ Opposed check_510eb21a9bfa_24 f :=
  opposed_iff _ _
example : probes check_510eb21a9bfa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十五条（节选）　在受送达人住所地或者标的物所在地张贴公告送达的，应当采取拍照、摄像等方式记录张贴过程。
条件义务
-/
def check_510eb21a9bfa_25 : Clause := .duty "在受送达人住所地或者标的物所在地张贴公告送达的" "" "采取拍照、摄像等方式记录张贴过程"
theorem rule_510eb21a9bfa_25 (f : Key → Fact) :
    evaluate check_510eb21a9bfa_25 f = .opposed ↔ Opposed check_510eb21a9bfa_25 f :=
  opposed_iff _ _
example : probes check_510eb21a9bfa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三十一条（节选）　相关部门需要城市管理综合执法部门协助的，城市管理综合执法部门应当在职责范围内依法协助。
条件义务
-/
def check_510eb21a9bfa_31 : Clause := .duty "相关部门需要城市管理综合执法部门协助的" "城市管理综合执法部门" "在职责范围内依法协助"
theorem rule_510eb21a9bfa_31 (f : Key → Fact) :
    evaluate check_510eb21a9bfa_31 f = .opposed ↔ Opposed check_510eb21a9bfa_31 f :=
  opposed_iff _ _
example : probes check_510eb21a9bfa_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十一条（节选）　因降低绿地率标准减少绿地面积的，建设单位应当按照所缺的绿地面积缴纳绿地补偿金。
条件义务
-/
def check_2aa627e0ad32_11 : Clause := .duty "因降低绿地率标准减少绿地面积的" "建设单位" "按照所缺的绿地面积缴纳绿地补偿金"
theorem rule_2aa627e0ad32_11 (f : Key → Fact) :
    evaluate check_2aa627e0ad32_11 f = .opposed ↔ Opposed check_2aa627e0ad32_11 f :=
  opposed_iff _ _
example : probes check_2aa627e0ad32_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十二条（节选）　绿地和树木养护管理责任人应当按照绿化养护技术规范进行养护管理，并制定防灾避险应急预案。
并列义务
-/
def check_2aa627e0ad32_22 : Clause := .both "绿地和树木养护管理责任人" "按照绿化养护技术规范进行养护管理" "制定防灾避险应急预案"
theorem rule_2aa627e0ad32_22 (f : Key → Fact) :
    evaluate check_2aa627e0ad32_22 f = .opposed ↔ Opposed check_2aa627e0ad32_22 f :=
  opposed_iff _ _
example : probes check_2aa627e0ad32_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十二条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_3c1549533e0f_22 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_3c1549533e0f_22 (f : Key → Fact) :
    evaluate check_3c1549533e0f_22 f = .opposed ↔ Opposed check_3c1549533e0f_22 f :=
  opposed_iff _ _
example : probes check_3c1549533e0f_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第十二条（节选）　市、县（市、区）人民政府应急管理部门应当将消防救援机构确定的消防安全重点单位报本级人民政府备案，并将消防救援机构在消防监督检查中发现的重大火灾隐患书面报告本级人民政府。
并列义务
-/
def check_70fb1203820c_12 : Clause := .both "市、县（市、区）人民政府应急管理部门" "将消防救援机构确定的消防安全重点单位报本级人民政府备案" "将消防救援机构在消防监督检查中发现的重大火灾隐患书面报告本级人民政府"
theorem rule_70fb1203820c_12 (f : Key → Fact) :
    evaluate check_70fb1203820c_12 f = .opposed ↔ Opposed check_70fb1203820c_12 f :=
  opposed_iff _ _
example : probes check_70fb1203820c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十九条（节选）　出租人或者承租人发现出租房屋存在火灾隐患的，应当及时消除。
条件义务
-/
def check_70fb1203820c_29 : Clause := .duty "出租人或者承租人发现出租房屋存在火灾隐患的" "" "及时消除"
theorem rule_70fb1203820c_29 (f : Key → Fact) :
    evaluate check_70fb1203820c_29 f = .opposed ↔ Opposed check_70fb1203820c_29 f :=
  opposed_iff _ _
example : probes check_70fb1203820c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十六条（节选）　负有消防安全管理职责的部门和机构在监督检查中发现火灾隐患、消防安全违法行为需要由其他部门和机构处理的，应当及时移送处理并记录备案。
条件义务
-/
def check_70fb1203820c_36 : Clause := .duty "负有消防安全管理职责的部门和机构在监督检查中发现火灾隐患、消防安全违法行为需要由其他部门和机构处理的" "" "及时移送处理并记录备案"
theorem rule_70fb1203820c_36 (f : Key → Fact) :
    evaluate check_70fb1203820c_36 f = .opposed ↔ Opposed check_70fb1203820c_36 f :=
  opposed_iff _ _
example : probes check_70fb1203820c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十五条（节选）　经依法批准迁移或者拆除不可移动文物的，建设单位应当在所在地文物行政主管部门的监督指导下做好测绘、摄像和文字记录等资料收集工作。
条件义务
-/
def check_c1b4f83ac9bc_15 : Clause := .duty "经依法批准迁移或者拆除不可移动文物的" "建设单位" "在所在地文物行政主管部门的监督指导下做好测绘、摄像和文字记录等资料收集工作"
theorem rule_c1b4f83ac9bc_15 (f : Key → Fact) :
    evaluate check_c1b4f83ac9bc_15 f = .opposed ↔ Opposed check_c1b4f83ac9bc_15 f :=
  opposed_iff _ _
example : probes check_c1b4f83ac9bc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十六条（节选）　因自然灾害等原因造成一般不可移动文物本体不存或者损毁殆尽无法修复的，有关单位或者个人应当申请撤销文物登记。
条件义务
-/
def check_c1b4f83ac9bc_16 : Clause := .duty "因自然灾害等原因造成一般不可移动文物本体不存或者损毁殆尽无法修复的" "有关单位或者个人" "申请撤销文物登记"
theorem rule_c1b4f83ac9bc_16 (f : Key → Fact) :
    evaluate check_c1b4f83ac9bc_16 f = .opposed ↔ Opposed check_c1b4f83ac9bc_16 f :=
  opposed_iff _ _
example : probes check_c1b4f83ac9bc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第二十条（节选）　发现具有重大保护研究价值的文化遗存的，应当实施原址保护。
条件义务
-/
def check_c1b4f83ac9bc_20 : Clause := .duty "发现具有重大保护研究价值的文化遗存的" "" "实施原址保护"
theorem rule_c1b4f83ac9bc_20 (f : Key → Fact) :
    evaluate check_c1b4f83ac9bc_20 f = .opposed ↔ Opposed check_c1b4f83ac9bc_20 f :=
  opposed_iff _ _
example : probes check_c1b4f83ac9bc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十八条（节选）　对河湖沿岸水工程设施造成损害或者造成河湖淤积等不利影响的，建设单位应当负责修复、清淤或者承担维修费用。
条件义务
-/
def check_3ecf2e2ebba4_28 : Clause := .duty "对河湖沿岸水工程设施造成损害或者造成河湖淤积等不利影响的" "建设单位" "负责修复、清淤或者承担维修费用"
theorem rule_3ecf2e2ebba4_28 (f : Key → Fact) :
    evaluate check_3ecf2e2ebba4_28 f = .opposed ↔ Opposed check_3ecf2e2ebba4_28 f :=
  opposed_iff _ _
example : probes check_3ecf2e2ebba4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十二条（节选）　原制造单位已经注销、不再具有相应资质或者没有能力进行改造、修理的，电梯产权单位应当委托具有相应资质的生产单位实施改造、修理。
条件义务
-/
def check_21708708c562_12 : Clause := .duty "原制造单位已经注销、不再具有相应资质或者没有能力进行改造、修理的" "电梯产权单位" "委托具有相应资质的生产单位实施改造、修理"
theorem rule_21708708c562_12 (f : Key → Fact) :
    evaluate check_21708708c562_12 f = .opposed ↔ Opposed check_21708708c562_12 f :=
  opposed_iff _ _
example : probes check_21708708c562_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第十三条（节选）　县（市）、区人民政府应当在本辖区水功能区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源保护区设置必要的隔离防护设施。
并列义务
-/
def check_041fa2996583_13 : Clause := .both "县（市）、区人民政府" "在本辖区水功能区的边界设立明确的地理界标和明显的警示标志" "在饮用水水源保护区设置必要的隔离防护设施"
theorem rule_041fa2996583_13 (f : Key → Fact) :
    evaluate check_041fa2996583_13 f = .opposed ↔ Opposed check_041fa2996583_13 f :=
  opposed_iff _ _
example : probes check_041fa2996583_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
