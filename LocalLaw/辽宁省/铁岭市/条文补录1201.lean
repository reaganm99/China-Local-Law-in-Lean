import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十三条（节选）　农村生活垃圾分类及资源化利用工作责任人，应当及时组织清扫并按规定投放责任区域内的生活垃圾，
及时办理
-/
def check_50c6c4896d6c_13 : Rule := ⟨.time, "农村生活垃圾分类及资源化利用工作责任人，", "及时", "组织清扫并按规定投放责任区域内的生活垃圾"⟩
theorem rule_50c6c4896d6c_13 (e : Evidence) :
    review check_50c6c4896d6c_13 e = .complete ↔ fulfilled check_50c6c4896d6c_13 e :=
  complete_iff check_50c6c4896d6c_13 e
example : tests check_50c6c4896d6c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十三条（节选）　产生城市生活垃圾的单位和个人，应当按照市、县（市、区）人民政府确定的城市垃圾处理费收费标准和有关规定缴纳垃圾处理费。
依指定依据办理
-/
def check_833ce8ac83b0_33 : Rule := ⟨.basis, "产生城市生活垃圾的单位和个人，", "按照市、县（市、区）人民政府确定的城市垃圾处理费收费标准和有关规定", "缴纳垃圾处理费"⟩
theorem rule_833ce8ac83b0_33 (e : Evidence) :
    review check_833ce8ac83b0_33 e = .complete ↔ fulfilled check_833ce8ac83b0_33 e :=
  complete_iff check_833ce8ac83b0_33 e
example : tests check_833ce8ac83b0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十五条（节选）　县（市、区）人民政府应当及时组织冬季城市除雪工作，
及时办理
-/
def check_833ce8ac83b0_35 : Rule := ⟨.time, "县（市、区）人民政府", "及时", "组织冬季城市除雪工作"⟩
theorem rule_833ce8ac83b0_35 (e : Evidence) :
    review check_833ce8ac83b0_35 e = .complete ↔ fulfilled check_833ce8ac83b0_35 e :=
  complete_iff check_833ce8ac83b0_35 e
example : tests check_833ce8ac83b0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十三条（节选）　市、县（市、区）精神文明建设办事机构应当定期会同市、县（市、区）人民政府组织相关单位对重点不文明行为进行治理，
周期办理
-/
def check_e609d94b809c_23 : Rule := ⟨.period, "市、县（市、区）精神文明建设办事机构", "定期", "会同市、县（市、区）人民政府组织相关单位对重点不文明行为进行治理"⟩
theorem rule_e609d94b809c_23 (e : Evidence) :
    review check_e609d94b809c_23 e = .complete ↔ fulfilled check_e609d94b809c_23 e :=
  complete_iff check_e609d94b809c_23 e
example : tests check_e609d94b809c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第九条（节选）　市、县（市、区）发展改革部门应当定期对新能源发展相关规划的实施情况组织开展评估。
周期办理
-/
def check_4799a4c8793f_9 : Rule := ⟨.period, "市、县（市、区）发展改革部门", "定期", "对新能源发展相关规划的实施情况组织开展评估"⟩
theorem rule_4799a4c8793f_9 (e : Evidence) :
    review check_4799a4c8793f_9 e = .complete ↔ fulfilled check_4799a4c8793f_9 e :=
  complete_iff check_4799a4c8793f_9 e
example : tests check_4799a4c8793f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十二条（节选）　气象主管机构应当会同有关部门对气象灾害防御重点区域和重点单位的防御准备工作进行指导和监督检查。
会同办理
-/
def check_fb081004fcea_12 : Rule := ⟨.joint, "气象主管机构", "会同有关部门", "对气象灾害防御重点区域和重点单位的防御准备工作进行指导和监督检查"⟩
theorem rule_fb081004fcea_12 (e : Evidence) :
    review check_fb081004fcea_12 e = .complete ↔ fulfilled check_fb081004fcea_12 e :=
  complete_iff check_fb081004fcea_12 e
example : tests check_fb081004fcea_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十六条（节选）　广播、电视、报纸、电信、互联网等媒体应当及时向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号；
及时办理
-/
def check_fb081004fcea_16 : Rule := ⟨.time, "广播、电视、报纸、电信、互联网等媒体", "及时", "向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号"⟩
theorem rule_fb081004fcea_16 (e : Evidence) :
    review check_fb081004fcea_16 e = .complete ↔ fulfilled check_fb081004fcea_16 e :=
  complete_iff check_fb081004fcea_16 e
example : tests check_fb081004fcea_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第二十七条（节选）　建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有人、管理人或者使用人，应当定期开展防风避险巡查，
周期办理
-/
def check_fb081004fcea_27 : Rule := ⟨.period, "建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有人、管理人或者使用人，", "定期", "开展防风避险巡查"⟩
theorem rule_fb081004fcea_27 (e : Evidence) :
    review check_fb081004fcea_27 e = .complete ↔ fulfilled check_fb081004fcea_27 e :=
  complete_iff check_fb081004fcea_27 e
example : tests check_fb081004fcea_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十条（节选）　县（市、区）人民政府有关部门，应当定期开展住宅区电器安全、消防安全、防雷设施安全以及充电相关设备设施的检查，
周期办理
-/
def check_834934156f6d_70 : Rule := ⟨.period, "县（市、区）人民政府有关部门，", "定期", "开展住宅区电器安全、消防安全、防雷设施安全以及充电相关设备设施的检查"⟩
theorem rule_834934156f6d_70 (e : Evidence) :
    review check_834934156f6d_70 e = .complete ↔ fulfilled check_834934156f6d_70 e :=
  complete_iff check_834934156f6d_70 e
example : tests check_834934156f6d_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十一条（节选）　乡（镇）人民政府、有关街道办事处应当定期调查核实辖区内畜禽养殖场所的畜禽养殖和污染防治相关信息，
周期办理
-/
def check_94e0c61a0ba0_11 : Rule := ⟨.period, "乡（镇）人民政府、有关街道办事处", "定期", "调查核实辖区内畜禽养殖场所的畜禽养殖和污染防治相关信息"⟩
theorem rule_94e0c61a0ba0_11 (e : Evidence) :
    review check_94e0c61a0ba0_11 e = .complete ↔ fulfilled check_94e0c61a0ba0_11 e :=
  complete_iff check_94e0c61a0ba0_11 e
example : tests check_94e0c61a0ba0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十二条（节选）　县（市、区）、乡（镇）人民政府和有关街道办事处，应当及时组织对畜禽散养密集区的畜禽粪便、污水进行分户收集、集中处理利用。
及时办理
-/
def check_94e0c61a0ba0_12 : Rule := ⟨.time, "县（市、区）、乡（镇）人民政府和有关街道办事处，", "及时", "组织对畜禽散养密集区的畜禽粪便、污水进行分户收集、集中处理利用"⟩
theorem rule_94e0c61a0ba0_12 (e : Evidence) :
    review check_94e0c61a0ba0_12 e = .complete ↔ fulfilled check_94e0c61a0ba0_12 e :=
  complete_iff check_94e0c61a0ba0_12 e
example : tests check_94e0c61a0ba0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十一条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_09a088c37066_11 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_09a088c37066_11 (e : Evidence) :
    review check_09a088c37066_11 e = .complete ↔ fulfilled check_09a088c37066_11 e :=
  complete_iff check_09a088c37066_11 e
example : tests check_09a088c37066_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
