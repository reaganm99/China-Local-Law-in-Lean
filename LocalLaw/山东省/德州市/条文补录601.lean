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

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十二条（节选）　使用地理标志专用标志的，应当向市场监管部门提出申请；
分句条件义务
-/
def check_44f21b9e8bee_22 : Branch := ⟨.d, "使用地理标志专用标志的", "", "向市场监管部门提出申请", ""⟩
theorem rule_44f21b9e8bee_22 (e) :
    evaluate check_44f21b9e8bee_22 e = .opposed ↔ Violated check_44f21b9e8bee_22 e :=
  conflict_iff _ _
example : tests check_44f21b9e8bee_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十五条（节选）　当事人提供虚假材料申请登记的，应当依法承担责任；
分句条件义务
-/
def check_8c5dca763ec2_25 : Branch := ⟨.d, "当事人提供虚假材料申请登记的", "", "依法承担责任", ""⟩
theorem rule_8c5dca763ec2_25 (e) :
    evaluate check_8c5dca763ec2_25 e = .opposed ↔ Violated check_8c5dca763ec2_25 e :=
  conflict_iff _ _
example : tests check_8c5dca763ec2_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十九条（节选）　行政许可与事中事后监管由不同部门实施的，行政许可实施部门应当将有关许可信息及时告知负责事中事后监管的部门，配合做好事中事后监管；
分句条件义务
-/
def check_8c5dca763ec2_29 : Branch := ⟨.d, "行政许可与事中事后监管由不同部门实施的", "行政许可实施部门", "将有关许可信息及时告知负责事中事后监管的部门，配合做好事中事后监管", ""⟩
theorem rule_8c5dca763ec2_29 (e) :
    evaluate check_8c5dca763ec2_29 e = .opposed ↔ Violated check_8c5dca763ec2_29 e :=
  conflict_iff _ _
example : tests check_8c5dca763ec2_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十七条（节选）　依法需要采取限制人身自由强制措施的，应当严格依照法定条件和法定程序进行。
分句条件义务
-/
def check_8c5dca763ec2_37 : Branch := ⟨.d, "依法需要采取限制人身自由强制措施的", "", "严格依照法定条件和法定程序进行", ""⟩
theorem rule_8c5dca763ec2_37 (e) :
    evaluate check_8c5dca763ec2_37 e = .opposed ↔ Violated check_8c5dca763ec2_37 e :=
  conflict_iff _ _
example : tests check_8c5dca763ec2_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第八条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_43aa2e61ea56_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_43aa2e61ea56_8 (e) :
    evaluate check_43aa2e61ea56_8 e = .opposed ↔ Violated check_43aa2e61ea56_8 e :=
  conflict_iff _ _
example : tests check_43aa2e61ea56_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十二条（节选）　有关单位应当为热用户交纳热费提供便利，不得设定附加条件。
义务与禁止
-/
def check_43aa2e61ea56_22 : Branch := ⟨.db, "", "有关单位", "为热用户交纳热费提供便利", "设定附加条件"⟩
theorem rule_43aa2e61ea56_22 (e) :
    evaluate check_43aa2e61ea56_22 e = .opposed ↔ Violated check_43aa2e61ea56_22 e :=
  conflict_iff _ _
example : tests check_43aa2e61ea56_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十条（节选）　携带未在本市登记的非禁养犬只进入本市重点管理区的，应当持有犬只狂犬病免疫证明；
分句条件义务
-/
def check_8d0b85326c95_20 : Branch := ⟨.d, "携带未在本市登记的非禁养犬只进入本市重点管理区的", "", "持有犬只狂犬病免疫证明", ""⟩
theorem rule_8d0b85326c95_20 (e) :
    evaluate check_8d0b85326c95_20 e = .opposed ↔ Violated check_8d0b85326c95_20 e :=
  conflict_iff _ _
example : tests check_8d0b85326c95_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十八条（节选）　从事犬只诊疗、经营活动的，应当依法办理相应许可、登记、证明等手续，并接受农业农村、市场监管等相关部门的监督。
条件下的两项义务
-/
def check_8d0b85326c95_28 : Branch := ⟨.dd, "从事犬只诊疗、经营活动的", "", "依法办理相应许可、登记、证明等手续", "接受农业农村、市场监管等相关部门的监督"⟩
theorem rule_8d0b85326c95_28 (e) :
    evaluate check_8d0b85326c95_28 e = .opposed ↔ Violated check_8d0b85326c95_28 e :=
  conflict_iff _ _
example : tests check_8d0b85326c95_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十四条（节选）　调整属于国有资产的公共服务设施或者城乡社区公共资源用途时，应当优先用于养老服务；
分句条件义务
-/
def check_ea2533851d58_14 : Branch := ⟨.d, "调整属于国有资产的公共服务设施或者城乡社区公共资源用途时", "", "优先用于养老服务", ""⟩
theorem rule_ea2533851d58_14 (e) :
    evaluate check_ea2533851d58_14 e = .opposed ↔ Violated check_ea2533851d58_14 e :=
  conflict_iff _ _
example : tests check_ea2533851d58_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十二条（节选）　教育机构选择委托经营或者校外供餐单位的，应当将反餐饮浪费作为重要评价指标，建立健全引进和退出机制。
分句条件义务
-/
def check_7762918f51a3_12 : Branch := ⟨.d, "教育机构选择委托经营或者校外供餐单位的", "", "将反餐饮浪费作为重要评价指标，建立健全引进和退出机制", ""⟩
theorem rule_7762918f51a3_12 (e) :
    evaluate check_7762918f51a3_12 e = .opposed ↔ Violated check_7762918f51a3_12 e :=
  conflict_iff _ _
example : tests check_7762918f51a3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十三条（节选）　市、大运河沿线县（区）人民政府及其有关部门在制定变更保护规划、调整大运河文化遗产名录、审批文物保护方案、进行工程建设或者决定其他涉及大运河文化遗产的重大事项前，应当征求文物保护等相关专家意见，并建立专家意见档案。
条件下的两项义务
-/
def check_c277aa3a10cc_13 : Branch := ⟨.dd, "市、大运河沿线县（区）人民政府及其有关部门在制定变更保护规划、调整大运河文化遗产名录、审批文物保护方案、进行工程建设或者决定其他涉及大运河文化遗产的重大事项前", "", "征求文物保护等相关专家意见", "建立专家意见档案"⟩
theorem rule_c277aa3a10cc_13 (e) :
    evaluate check_c277aa3a10cc_13 e = .opposed ↔ Violated check_c277aa3a10cc_13 e :=
  conflict_iff _ _
example : tests check_c277aa3a10cc_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第十条（节选）　无法恢复的，应当依法予以补偿。
分句条件义务
-/
def check_84f50167c1c4_10 : Branch := ⟨.d, "无法恢复的", "", "依法予以补偿", ""⟩
theorem rule_84f50167c1c4_10 (e) :
    evaluate check_84f50167c1c4_10 e = .opposed ↔ Violated check_84f50167c1c4_10 e :=
  conflict_iff _ _
example : tests check_84f50167c1c4_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第十五条（节选）　引黄干渠管理范围和保护范围划定后，水行政主管部门应当设置界桩，并向社会公告。
条件下的两项义务
-/
def check_84f50167c1c4_15 : Branch := ⟨.dd, "引黄干渠管理范围和保护范围划定后", "水行政主管部门", "设置界桩", "向社会公告"⟩
theorem rule_84f50167c1c4_15 (e) :
    evaluate check_84f50167c1c4_15 e = .opposed ↔ Violated check_84f50167c1c4_15 e :=
  conflict_iff _ _
example : tests check_84f50167c1c4_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十九条（节选）　未经批准的，不得开工建设。
分句条件禁止
-/
def check_493a620375db_19 : Branch := ⟨.b, "未经批准的", "", "开工建设", ""⟩
theorem rule_493a620375db_19 (e) :
    evaluate check_493a620375db_19 e = .opposed ↔ Violated check_493a620375db_19 e :=
  conflict_iff _ _
example : tests check_493a620375db_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第十二条（节选）　公安、民政、自然资源、审批服务等有关部门在办理户籍登记、婚姻登记、殡葬服务、产权登记、市场主体登记等业务时，应当通过发放告知书、设立告知牌等形式，开展依法燃放烟花爆竹的宣传教育。
分句条件义务
-/
def check_12ed4f91317e_12 : Branch := ⟨.d, "公安、民政、自然资源、审批服务等有关部门在办理户籍登记、婚姻登记、殡葬服务、产权登记、市场主体登记等业务时", "", "通过发放告知书、设立告知牌等形式，开展依法燃放烟花爆竹的宣传教育", ""⟩
theorem rule_12ed4f91317e_12 (e) :
    evaluate check_12ed4f91317e_12 e = .opposed ↔ Violated check_12ed4f91317e_12 e :=
  conflict_iff _ _
example : tests check_12ed4f91317e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十三条（节选）　燃气管道遭遇重大自然灾害、腐蚀损坏严重或者发生较大以上事故的，燃气经营企业应当组织安全评估，并根据评估结果采取维护、更新和报废等措施。
条件下的两项义务
-/
def check_02cc5790fb53_13 : Branch := ⟨.dd, "燃气管道遭遇重大自然灾害、腐蚀损坏严重或者发生较大以上事故的", "燃气经营企业", "组织安全评估", "根据评估结果采取维护、更新和报废等措施"⟩
theorem rule_02cc5790fb53_13 (e) :
    evaluate check_02cc5790fb53_13 e = .opposed ↔ Violated check_02cc5790fb53_13 e :=
  conflict_iff _ _
example : tests check_02cc5790fb53_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第二十二条（节选）　餐饮场所使用燃气的，应当安装燃气泄漏报警装置；
分句条件义务
-/
def check_02cc5790fb53_22 : Branch := ⟨.d, "餐饮场所使用燃气的", "", "安装燃气泄漏报警装置", ""⟩
theorem rule_02cc5790fb53_22 (e) :
    evaluate check_02cc5790fb53_22 e = .opposed ↔ Violated check_02cc5790fb53_22 e :=
  conflict_iff _ _
example : tests check_02cc5790fb53_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第七条（节选）　配备餐饮区或者客流集中休息区的，应当增设餐厨垃圾收集容器；
分句条件义务
-/
def check_5258097beab7_7 : Branch := ⟨.d, "配备餐饮区或者客流集中休息区的", "", "增设餐厨垃圾收集容器", ""⟩
theorem rule_5258097beab7_7 (e) :
    evaluate check_5258097beab7_7 e = .opposed ↔ Violated check_5258097beab7_7 e :=
  conflict_iff _ _
example : tests check_5258097beab7_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第八条（节选）　任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾，不得将医疗垃圾、建筑垃圾、园林垃圾、工业固体废物、农业固体废物等与生活垃圾混合投放。
两项禁止
-/
def check_5258097beab7_8 : Branch := ⟨.bb, "", "任何单位和个人", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", "将医疗垃圾、建筑垃圾、园林垃圾、工业固体废物、农业固体废物等与生活垃圾混合投放"⟩
theorem rule_5258097beab7_8 (e) :
    evaluate check_5258097beab7_8 e = .opposed ↔ Violated check_5258097beab7_8 e :=
  conflict_iff _ _
example : tests check_5258097beab7_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
