import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十三条（节选）　继续教育机构的设立、变更和终止，应当按照国家有关规定办理审核、批准、注册或者备案手续。
依指定依据办理
-/
def check_01d800fe30f9_13 : Rule := ⟨.basis, "继续教育机构的设立、变更和终止，", "按照国家有关规定", "办理审核、批准、注册或者备案手续"⟩
theorem rule_01d800fe30f9_13 (e : Evidence) :
    review check_01d800fe30f9_13 e = .complete ↔ fulfilled check_01d800fe30f9_13 e :=
  complete_iff check_01d800fe30f9_13 e
example : tests check_01d800fe30f9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十六条（节选）　县级以上人民政府人力资源和社会保障部门或者其委托的第三方评估机构应当定期对继续教育效果实施评估，
周期办理
-/
def check_01d800fe30f9_16 : Rule := ⟨.period, "县级以上人民政府人力资源和社会保障部门或者其委托的第三方评估机构", "定期", "对继续教育效果实施评估"⟩
theorem rule_01d800fe30f9_16 (e : Evidence) :
    review check_01d800fe30f9_16 e = .complete ↔ fulfilled check_01d800fe30f9_16 e :=
  complete_iff check_01d800fe30f9_16 e
example : tests check_01d800fe30f9_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第四十二条（节选）　对具有重要学术价值的中医药理论和技术方法，省人民政府中医药主管部门应当会同有关部门组织遴选中医药学术传承项目和传承人，
会同办理
-/
def check_67c369af68a3_42 : Rule := ⟨.joint, "对具有重要学术价值的中医药理论和技术方法，省人民政府中医药主管部门", "会同有关部门", "组织遴选中医药学术传承项目和传承人"⟩
theorem rule_67c369af68a3_42 (e : Evidence) :
    review check_67c369af68a3_42 e = .complete ↔ fulfilled check_67c369af68a3_42 e :=
  complete_iff check_67c369af68a3_42 e
example : tests check_67c369af68a3_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十二条（节选）　学校应当定期检查饮用水的卫生安全状况，
周期办理
-/
def check_a5c6ea98f137_22 : Rule := ⟨.period, "学校", "定期", "检查饮用水的卫生安全状况"⟩
theorem rule_a5c6ea98f137_22 (e : Evidence) :
    review check_a5c6ea98f137_22 e = .complete ↔ fulfilled check_a5c6ea98f137_22 e :=
  complete_iff check_a5c6ea98f137_22 e
example : tests check_a5c6ea98f137_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三十二条（节选）　学校以及教职工发现学生行为具有危险性的，应当及时告诫、制止，
及时办理
-/
def check_a5c6ea98f137_32 : Rule := ⟨.time, "学校以及教职工发现学生行为具有危险性的，", "及时", "告诫、制止"⟩
theorem rule_a5c6ea98f137_32 (e : Evidence) :
    review check_a5c6ea98f137_32 e = .complete ↔ fulfilled check_a5c6ea98f137_32 e :=
  complete_iff check_a5c6ea98f137_32 e
example : tests check_a5c6ea98f137_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三十三条（节选）　对患有精神性疾病、传染性疾病或者其他可能影响教育教学活动和学生身心健康疾病的教职工，学校应当及时采取心理疏导、离岗治疗、调整工作岗位等必要处置措施。
及时办理
-/
def check_a5c6ea98f137_33 : Rule := ⟨.time, "对患有精神性疾病、传染性疾病或者其他可能影响教育教学活动和学生身心健康疾病的教职工，学校", "及时", "采取心理疏导、离岗治疗、调整工作岗位等必要处置措施"⟩
theorem rule_a5c6ea98f137_33 (e : Evidence) :
    review check_a5c6ea98f137_33 e = .complete ↔ fulfilled check_a5c6ea98f137_33 e :=
  complete_iff check_a5c6ea98f137_33 e
example : tests check_a5c6ea98f137_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十三条（节选）　学校应当及时向乡（镇）人民政府或者街道办事处报告适龄儿童、少年辍学情况，
及时办理
-/
def check_94d3dd12bdde_13 : Rule := ⟨.time, "学校", "及时", "向乡（镇）人民政府或者街道办事处报告适龄儿童、少年辍学情况"⟩
theorem rule_94d3dd12bdde_13 (e : Evidence) :
    review check_94d3dd12bdde_13 e = .complete ↔ fulfilled check_94d3dd12bdde_13 e :=
  complete_iff check_94d3dd12bdde_13 e
example : tests check_94d3dd12bdde_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十条（节选）　销售者发现其销售的产品存在缺陷，可能危及人身、财产安全的，应当立即停止销售该产品，
立即办理
-/
def check_23e5babcda3f_10 : Rule := ⟨.time, "销售者发现其销售的产品存在缺陷，可能危及人身、财产安全的，", "立即", "停止销售该产品"⟩
theorem rule_23e5babcda3f_10 (e : Evidence) :
    review check_23e5babcda3f_10 e = .complete ↔ fulfilled check_23e5babcda3f_10 e :=
  complete_iff check_23e5babcda3f_10 e
example : tests check_23e5babcda3f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十五条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_98e040e8498d_15 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_98e040e8498d_15 (e : Evidence) :
    review check_98e040e8498d_15 e = .complete ↔ fulfilled check_98e040e8498d_15 e :=
  complete_iff check_98e040e8498d_15 e
example : tests check_98e040e8498d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况的报告。
及时办理
-/
def check_98e040e8498d_40 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况的报告"⟩
theorem rule_98e040e8498d_40 (e : Evidence) :
    review check_98e040e8498d_40 e = .complete ↔ fulfilled check_98e040e8498d_40 e :=
  complete_iff check_98e040e8498d_40 e
example : tests check_98e040e8498d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第五十三条（节选）　常务委员会会议通过的地方性法规及其解释、人事任免事项、决议、决定、发布的公告等，应当及时在常务委员会公报和甘肃人大网、《甘肃日报》等主要媒体上刊载，
及时办理
-/
def check_98e040e8498d_53 : Rule := ⟨.time, "常务委员会会议通过的地方性法规及其解释、人事任免事项、决议、决定、发布的公告等，", "及时", "在常务委员会公报和甘肃人大网、《甘肃日报》等主要媒体上刊载"⟩
theorem rule_98e040e8498d_53 (e : Evidence) :
    review check_98e040e8498d_53 e = .complete ↔ fulfilled check_98e040e8498d_53 e :=
  complete_iff check_98e040e8498d_53 e
example : tests check_98e040e8498d_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十六条（节选）　省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，应当及时在《甘肃日报》、甘肃人大网等媒体上公布，
及时办理
-/
def check_12b985e4e692_66 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，", "及时", "在《甘肃日报》、甘肃人大网等媒体上公布"⟩
theorem rule_12b985e4e692_66 (e : Evidence) :
    review check_12b985e4e692_66 e = .complete ↔ fulfilled check_12b985e4e692_66 e :=
  complete_iff check_12b985e4e692_66 e
example : tests check_12b985e4e692_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十四条（节选）　制定或者调整实行政府指导价、政府定价的商品和服务价格，应当依照国家和本省有关规定进行成本监审。
依指定依据办理
-/
def check_1773282985a8_14 : Rule := ⟨.basis, "制定或者调整实行政府指导价、政府定价的商品和服务价格，", "依照国家和本省有关规定", "进行成本监审"⟩
theorem rule_1773282985a8_14 (e : Evidence) :
    review check_1773282985a8_14 e = .complete ↔ fulfilled check_1773282985a8_14 e :=
  complete_iff check_1773282985a8_14 e
example : tests check_1773282985a8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十四条（节选）　国家机关、社会团体、国有企业事业单位任用会计人员，应当依照法律法规和国家的有关规定实行回避制度。
依指定依据办理
-/
def check_e3ba323f7c05_14 : Rule := ⟨.basis, "国家机关、社会团体、国有企业事业单位任用会计人员，", "依照法律法规和国家的有关规定", "实行回避制度"⟩
theorem rule_e3ba323f7c05_14 (e : Evidence) :
    review check_e3ba323f7c05_14 e = .complete ↔ fulfilled check_e3ba323f7c05_14 e :=
  complete_iff check_e3ba323f7c05_14 e
example : tests check_e3ba323f7c05_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十六条（节选）　各级人民政府采购主体和大型企业应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_8feb23118829_16 : Rule := ⟨.time, "各级人民政府采购主体和大型企业", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_8feb23118829_16 (e : Evidence) :
    review check_8feb23118829_16 e = .complete ↔ fulfilled check_8feb23118829_16 e :=
  complete_iff check_8feb23118829_16 e
example : tests check_8feb23118829_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十二条（节选）　发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，造成中小企业损失影响生存时，县级以上人民政府及其有关部门应当及时采取税费减免、房租减免补贴、就业保障、融资支持或者政府采购等措施予以扶持。
及时办理
-/
def check_8feb23118829_52 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，造成中小企业损失影响生存时，县级以上人民政府及其有关部门", "及时", "采取税费减免、房租减免补贴、就业保障、融资支持或者政府采购等措施予以扶持"⟩
theorem rule_8feb23118829_52 (e : Evidence) :
    review check_8feb23118829_52 e = .complete ↔ fulfilled check_8feb23118829_52 e :=
  complete_iff check_8feb23118829_52 e
example : tests check_8feb23118829_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十八条（节选）　政府设立的研究开发机构、高等院校，应当按照国家相关规定建立科技成果转化情况年度报告制度。
依指定依据办理
-/
def check_b231509666f4_18 : Rule := ⟨.basis, "政府设立的研究开发机构、高等院校，", "按照国家相关规定", "建立科技成果转化情况年度报告制度"⟩
theorem rule_b231509666f4_18 (e : Evidence) :
    review check_b231509666f4_18 e = .complete ↔ fulfilled check_b231509666f4_18 e :=
  complete_iff check_b231509666f4_18 e
example : tests check_b231509666f4_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第十一条（节选）　公共图书馆的设立、变更、终止应当按照国家有关规定办理登记手续。
依指定依据办理
-/
def check_096982c4a34c_11 : Rule := ⟨.basis, "公共图书馆的设立、变更、终止", "按照国家有关规定", "办理登记手续"⟩
theorem rule_096982c4a34c_11 (e : Evidence) :
    review check_096982c4a34c_11 e = .complete ↔ fulfilled check_096982c4a34c_11 e :=
  complete_iff check_096982c4a34c_11 e
example : tests check_096982c4a34c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十二条（节选）　公共图书馆应当定期对馆内公共服务设施、设备和纸质文献进行清洁消毒。
周期办理
-/
def check_096982c4a34c_32 : Rule := ⟨.period, "公共图书馆", "定期", "对馆内公共服务设施、设备和纸质文献进行清洁消毒"⟩
theorem rule_096982c4a34c_32 (e : Evidence) :
    review check_096982c4a34c_32 e = .complete ↔ fulfilled check_096982c4a34c_32 e :=
  complete_iff check_096982c4a34c_32 e
example : tests check_096982c4a34c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十六条（节选）　因公死亡的，对其符合条件的法定赡养、抚养、扶养的老年人、残疾人和未成年子女，应当及时纳入特困人员供养范围。
及时办理
-/
def check_0038ef84349d_26 : Rule := ⟨.time, "因公死亡的，对其符合条件的法定赡养、抚养、扶养的老年人、残疾人和未成年子女，", "及时", "纳入特困人员供养范围"⟩
theorem rule_0038ef84349d_26 (e : Evidence) :
    review check_0038ef84349d_26 e = .complete ↔ fulfilled check_0038ef84349d_26 e :=
  complete_iff check_0038ef84349d_26 e
example : tests check_0038ef84349d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十七条（节选）　公路部分路段原有公路功能或者在公路路网中的地位发生变化，应当按照现有功能和有关规定办理交接手续。
依指定依据办理
-/
def check_85b302223cfa_37 : Rule := ⟨.basis, "公路部分路段原有公路功能或者在公路路网中的地位发生变化，", "按照现有功能和有关规定", "办理交接手续"⟩
theorem rule_85b302223cfa_37 (e : Evidence) :
    review check_85b302223cfa_37 e = .complete ↔ fulfilled check_85b302223cfa_37 e :=
  complete_iff check_85b302223cfa_37 e
example : tests check_85b302223cfa_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六十一条（节选）　省、市（州）人民政府民政部门应当会同同级市场监管部门制定养老服务相关标准，
会同办理
-/
def check_cc23b9ca1c1b_61 : Rule := ⟨.joint, "省、市（州）人民政府民政部门", "会同同级市场监管部门", "制定养老服务相关标准"⟩
theorem rule_cc23b9ca1c1b_61 (e : Evidence) :
    review check_cc23b9ca1c1b_61 e = .complete ↔ fulfilled check_cc23b9ca1c1b_61 e :=
  complete_iff check_cc23b9ca1c1b_61 e
example : tests check_cc23b9ca1c1b_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十三条（节选）　恢复生产应当及时变更标示牌内容或者撤除标示牌。
及时办理
-/
def check_f553e5b81196_13 : Rule := ⟨.time, "恢复生产", "及时", "变更标示牌内容或者撤除标示牌"⟩
theorem rule_f553e5b81196_13 (e : Evidence) :
    review check_f553e5b81196_13 e = .complete ↔ fulfilled check_f553e5b81196_13 e :=
  complete_iff check_f553e5b81196_13 e
example : tests check_f553e5b81196_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十八条（节选）　因发生事故或者突发事件，造成或者可能造成农产品产地污染的，相关单位和个人应当及时采取控制措施，
及时办理
-/
def check_f553e5b81196_18 : Rule := ⟨.time, "因发生事故或者突发事件，造成或者可能造成农产品产地污染的，相关单位和个人", "及时", "采取控制措施"⟩
theorem rule_f553e5b81196_18 (e : Evidence) :
    review check_f553e5b81196_18 e = .complete ↔ fulfilled check_f553e5b81196_18 e :=
  complete_iff check_f553e5b81196_18 e
example : tests check_f553e5b81196_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十五条（节选）　农产品经营者应当如实记载农产品的名称、产地、生产者、生产日期、销售日期、保质期、产品质量安全证明等内容，
如实提供
-/
def check_f553e5b81196_35 : Rule := ⟨.truthful, "农产品经营者", "如实", "记载农产品的名称、产地、生产者、生产日期、销售日期、保质期、产品质量安全证明等内容"⟩
theorem rule_f553e5b81196_35 (e : Evidence) :
    review check_f553e5b81196_35 e = .complete ↔ fulfilled check_f553e5b81196_35 e :=
  complete_iff check_f553e5b81196_35 e
example : tests check_f553e5b81196_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十六条（节选）　农村生活垃圾管理责任人应当及时清扫责任区域内的生活垃圾，
及时办理
-/
def check_fb350007d8fa_16 : Rule := ⟨.time, "农村生活垃圾管理责任人", "及时", "清扫责任区域内的生活垃圾"⟩
theorem rule_fb350007d8fa_16 (e : Evidence) :
    review check_fb350007d8fa_16 e = .complete ↔ fulfilled check_fb350007d8fa_16 e :=
  complete_iff check_fb350007d8fa_16 e
example : tests check_fb350007d8fa_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十七条（节选）　生产、使用农村能源的单位和个人，应当如实向农村能源管理机构提供生产能力、产生量、利用量等数据和资料。
如实提供
-/
def check_81a17cc5c82d_27 : Rule := ⟨.truthful, "生产、使用农村能源的单位和个人，", "如实", "向农村能源管理机构提供生产能力、产生量、利用量等数据和资料"⟩
theorem rule_81a17cc5c82d_27 (e : Evidence) :
    review check_81a17cc5c82d_27 e = .complete ↔ fulfilled check_81a17cc5c82d_27 e :=
  complete_iff check_81a17cc5c82d_27 e
example : tests check_81a17cc5c82d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第十八条（节选）　评估后的资产应当及时进行账务处理。
及时办理
-/
def check_2af2d57af4c8_18 : Rule := ⟨.time, "评估后的资产", "及时", "进行账务处理"⟩
theorem rule_2af2d57af4c8_18 (e : Evidence) :
    review check_2af2d57af4c8_18 e = .complete ↔ fulfilled check_2af2d57af4c8_18 e :=
  complete_iff check_2af2d57af4c8_18 e
example : tests check_2af2d57af4c8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十一条（节选）　居民委员会、村民委员会、基层妇联组织等发现加害人违反告诫书再次实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_861fa29a8974_31 : Rule := ⟨.time, "居民委员会、村民委员会、基层妇联组织等发现加害人违反告诫书再次实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_861fa29a8974_31 (e : Evidence) :
    review check_861fa29a8974_31 e = .complete ↔ fulfilled check_861fa29a8974_31 e :=
  complete_iff check_861fa29a8974_31 e
example : tests check_861fa29a8974_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十条（节选）　县级以上精神文明建设指导委员会办事机构应当会同有关部门组织开展反餐饮浪费宣传教育活动，
会同办理
-/
def check_6576b4bf35c6_10 : Rule := ⟨.joint, "县级以上精神文明建设指导委员会办事机构", "会同有关部门", "组织开展反餐饮浪费宣传教育活动"⟩
theorem rule_6576b4bf35c6_10 (e : Evidence) :
    review check_6576b4bf35c6_10 e = .complete ↔ fulfilled check_6576b4bf35c6_10 e :=
  complete_iff check_6576b4bf35c6_10 e
example : tests check_6576b4bf35c6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十八条（节选）　加强用餐期间巡查，对餐饮浪费行为应当及时予以纠正和批评教育。
及时办理
-/
def check_6576b4bf35c6_18 : Rule := ⟨.time, "加强用餐期间巡查，对餐饮浪费行为", "及时", "予以纠正和批评教育"⟩
theorem rule_6576b4bf35c6_18 (e : Evidence) :
    review check_6576b4bf35c6_18 e = .complete ↔ fulfilled check_6576b4bf35c6_18 e :=
  complete_iff check_6576b4bf35c6_18 e
example : tests check_6576b4bf35c6_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十五条（节选）　接到投诉举报的部门和机关应当及时依法处理，
及时办理
-/
def check_6576b4bf35c6_25 : Rule := ⟨.time, "接到投诉举报的部门和机关", "及时", "依法处理"⟩
theorem rule_6576b4bf35c6_25 (e : Evidence) :
    review check_6576b4bf35c6_25 e = .complete ↔ fulfilled check_6576b4bf35c6_25 e :=
  complete_iff check_6576b4bf35c6_25 e
example : tests check_6576b4bf35c6_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第二十四条（节选）　对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，有关人民代表大会常务委员会应当及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
及时办理
-/
def check_d8449a05defa_24 : Rule := ⟨.time, "对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，有关人民代表大会常务委员会", "及时", "向全国人民代表大会常务委员会书面提出合宪性审查请求"⟩
theorem rule_d8449a05defa_24 (e : Evidence) :
    review check_d8449a05defa_24 e = .complete ↔ fulfilled check_d8449a05defa_24 e :=
  complete_iff check_d8449a05defa_24 e
example : tests check_d8449a05defa_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二十一条（节选）　生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，应当向社会公布噪声污染投诉、举报电话、电子邮箱等，
社会公开
-/
def check_cf53ef22d39b_21 : Rule := ⟨.publicNotice, "生态环境主管部门和其他负有噪声污染防治监督管理职责的部门，", "向社会", "公布噪声污染投诉、举报电话、电子邮箱等"⟩
theorem rule_cf53ef22d39b_21 (e : Evidence) :
    review check_cf53ef22d39b_21 e = .complete ↔ fulfilled check_cf53ef22d39b_21 e :=
  complete_iff check_cf53ef22d39b_21 e
example : tests check_cf53ef22d39b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十六条（节选）　立法建议项目应当向社会公开征集。
社会公开
-/
def check_32091514bb1a_16 : Rule := ⟨.publicNotice, "立法建议项目", "向社会", "公开征集"⟩
theorem rule_32091514bb1a_16 (e : Evidence) :
    review check_32091514bb1a_16 e = .complete ↔ fulfilled check_32091514bb1a_16 e :=
  complete_iff check_32091514bb1a_16 e
example : tests check_32091514bb1a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十九条（节选）　生产经营单位应当定期对从业人员进行安全生产教育和培训，
周期办理
-/
def check_2c9bd9d35166_19 : Rule := ⟨.period, "生产经营单位", "定期", "对从业人员进行安全生产教育和培训"⟩
theorem rule_2c9bd9d35166_19 (e : Evidence) :
    review check_2c9bd9d35166_19 e = .complete ↔ fulfilled check_2c9bd9d35166_19 e :=
  complete_iff check_2c9bd9d35166_19 e
example : tests check_2c9bd9d35166_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十六条（节选）　生产经营单位对工会组织提出的意见和建议，应当及时研究、答复，
及时办理
-/
def check_2c9bd9d35166_46 : Rule := ⟨.time, "生产经营单位对工会组织提出的意见和建议，", "及时", "研究、答复"⟩
theorem rule_2c9bd9d35166_46 (e : Evidence) :
    review check_2c9bd9d35166_46 e = .complete ↔ fulfilled check_2c9bd9d35166_46 e :=
  complete_iff check_2c9bd9d35166_46 e
example : tests check_2c9bd9d35166_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第九条（节选）　代表审议发言中提出的有关具体问题，能当场答复的，有关机关、组织应当当场予以答复；
当场办理
-/
def check_261e897a005c_9 : Rule := ⟨.time, "代表审议发言中提出的有关具体问题，能当场答复的，有关机关、组织", "当场", "予以答复"⟩
theorem rule_261e897a005c_9 (e : Evidence) :
    review check_261e897a005c_9 e = .complete ↔ fulfilled check_261e897a005c_9 e :=
  complete_iff check_261e897a005c_9 e
example : tests check_261e897a005c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十九条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_261e897a005c_29 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_261e897a005c_29 (e : Evidence) :
    review check_261e897a005c_29 e = .complete ↔ fulfilled check_261e897a005c_29 e :=
  complete_iff check_261e897a005c_29 e
example : tests check_261e897a005c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十一条（节选）　县级以上人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_261e897a005c_31 : Rule := ⟨.time, "县级以上人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_261e897a005c_31 (e : Evidence) :
    review check_261e897a005c_31 e = .complete ↔ fulfilled check_261e897a005c_31 e :=
  complete_iff check_261e897a005c_31 e
example : tests check_261e897a005c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第四十条（节选）　省、自治州、设区的市的人民代表大会代表迁出或者调离本行政区域，本人应当及时报告原选举单位，
及时办理
-/
def check_261e897a005c_40 : Rule := ⟨.time, "省、自治州、设区的市的人民代表大会代表迁出或者调离本行政区域，本人", "及时", "报告原选举单位"⟩
theorem rule_261e897a005c_40 (e : Evidence) :
    review check_261e897a005c_40 e = .complete ↔ fulfilled check_261e897a005c_40 e :=
  complete_iff check_261e897a005c_40 e
example : tests check_261e897a005c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十八条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_c41837ddbaee_58 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_c41837ddbaee_58 (e : Evidence) :
    review check_c41837ddbaee_58 e = .complete ↔ fulfilled check_c41837ddbaee_58 e :=
  complete_iff check_c41837ddbaee_58 e
example : tests check_c41837ddbaee_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十五条（节选）　检查情况应当书面报送全国人民代表大会常务委员会。
书面方式
-/
def check_e774851a4655_45 : Rule := ⟨.written, "检查情况", "书面", "报送全国人民代表大会常务委员会"⟩
theorem rule_e774851a4655_45 (e : Evidence) :
    review check_e774851a4655_45 e = .complete ↔ fulfilled check_e774851a4655_45 e :=
  complete_iff check_e774851a4655_45 e
example : tests check_e774851a4655_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十七条（节选）　法律、法规或者相关法律制度实施机关在接受常务委员会的检查时，应当如实汇报情况，
如实提供
-/
def check_e774851a4655_47 : Rule := ⟨.truthful, "法律、法规或者相关法律制度实施机关在接受常务委员会的检查时，", "如实", "汇报情况"⟩
theorem rule_e774851a4655_47 (e : Evidence) :
    review check_e774851a4655_47 e = .complete ↔ fulfilled check_e774851a4655_47 e :=
  complete_iff check_e774851a4655_47 e
example : tests check_e774851a4655_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十八条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_e774851a4655_48 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_e774851a4655_48 (e : Evidence) :
    review check_e774851a4655_48 e = .complete ↔ fulfilled check_e774851a4655_48 e :=
  complete_iff check_e774851a4655_48 e
example : tests check_e774851a4655_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第十七条（节选）　县（市、区）人民政府农业农村主管部门应当会同自然资源主管部门对耕地地力分等定级并建档立卡。
会同办理
-/
def check_b31370d62281_17 : Rule := ⟨.joint, "县（市、区）人民政府农业农村主管部门", "会同自然资源主管部门", "对耕地地力分等定级并建档立卡"⟩
theorem rule_b31370d62281_17 (e : Evidence) :
    review check_b31370d62281_17 e = .complete ↔ fulfilled check_b31370d62281_17 e :=
  complete_iff check_b31370d62281_17 e
example : tests check_b31370d62281_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十六条（节选）　在土地违法案件调查中，被调查人员应当如实提供有关资料、文件和证明材料，
如实提供
-/
def check_b31370d62281_46 : Rule := ⟨.truthful, "在土地违法案件调查中，被调查人员", "如实", "提供有关资料、文件和证明材料"⟩
theorem rule_b31370d62281_46 (e : Evidence) :
    review check_b31370d62281_46 e = .complete ↔ fulfilled check_b31370d62281_46 e :=
  complete_iff check_b31370d62281_46 e
example : tests check_b31370d62281_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十六条（节选）　企业、事业单位、社会组织发生伤亡事故和其他严重危害职工安全、健康问题时，应当立即报告有关部门和同级工会，
立即办理
-/
def check_78619d819541_26 : Rule := ⟨.time, "企业、事业单位、社会组织发生伤亡事故和其他严重危害职工安全、健康问题时，", "立即", "报告有关部门和同级工会"⟩
theorem rule_78619d819541_26 (e : Evidence) :
    review check_78619d819541_26 e = .complete ↔ fulfilled check_78619d819541_26 e :=
  complete_iff check_78619d819541_26 e
example : tests check_78619d819541_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_48f5db816f89_5 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_48f5db816f89_5 (e : Evidence) :
    review check_48f5db816f89_5 e = .complete ↔ fulfilled check_48f5db816f89_5 e :=
  complete_iff check_48f5db816f89_5 e
example : tests check_48f5db816f89_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关的保护措施。
及时办理
-/
def check_48f5db816f89_30 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关的保护措施"⟩
theorem rule_48f5db816f89_30 (e : Evidence) :
    review check_48f5db816f89_30 e = .complete ↔ fulfilled check_48f5db816f89_30 e :=
  complete_iff check_48f5db816f89_30 e
example : tests check_48f5db816f89_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十六条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，应当按照有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_48f5db816f89_36 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，", "按照有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_48f5db816f89_36 (e : Evidence) :
    review check_48f5db816f89_36 e = .complete ↔ fulfilled check_48f5db816f89_36 e :=
  complete_iff check_48f5db816f89_36 e
example : tests check_48f5db816f89_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十七条（节选）　城市公共交通以及公路、铁路、水路、航空客运等应当按照有关规定对未成年人实施免费或者优惠票价。
依指定依据办理
-/
def check_48f5db816f89_37 : Rule := ⟨.basis, "城市公共交通以及公路、铁路、水路、航空客运等", "按照有关规定", "对未成年人实施免费或者优惠票价"⟩
theorem rule_48f5db816f89_37 (e : Evidence) :
    review check_48f5db816f89_37 e = .complete ↔ fulfilled check_48f5db816f89_37 e :=
  complete_iff check_48f5db816f89_37 e
example : tests check_48f5db816f89_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十条（节选）　国家投资或者以国家投资为主的造林绿化项目，应当按照国家规定使用林木良种。
依指定依据办理
-/
def check_f705b04fed9c_30 : Rule := ⟨.basis, "国家投资或者以国家投资为主的造林绿化项目，", "按照国家规定", "使用林木良种"⟩
theorem rule_f705b04fed9c_30 (e : Evidence) :
    review check_f705b04fed9c_30 e = .complete ↔ fulfilled check_f705b04fed9c_30 e :=
  complete_iff check_f705b04fed9c_30 e
example : tests check_f705b04fed9c_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第十八条（节选）　民营经济组织信用修复按照规定程序完成后，有关部门应当及时解除惩戒措施，
及时办理
-/
def check_81029a0064d7_18 : Rule := ⟨.time, "民营经济组织信用修复按照规定程序完成后，有关部门", "及时", "解除惩戒措施"⟩
theorem rule_81029a0064d7_18 (e : Evidence) :
    review check_81029a0064d7_18 e = .complete ↔ fulfilled check_81029a0064d7_18 e :=
  complete_iff check_81029a0064d7_18 e
example : tests check_81029a0064d7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十一条（节选）　引进转基因水产苗种应当按照国家有关规定进行安全性评价。
依指定依据办理
-/
def check_390c586843c6_11 : Rule := ⟨.basis, "引进转基因水产苗种", "按照国家有关规定", "进行安全性评价"⟩
theorem rule_390c586843c6_11 (e : Evidence) :
    review check_390c586843c6_11 e = .complete ↔ fulfilled check_390c586843c6_11 e :=
  complete_iff check_390c586843c6_11 e
example : tests check_390c586843c6_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十九条（节选）　省人民政府林业草原主管部门应当会同有关部门做好泥炭沼泽湿地资源调查，
会同办理
-/
def check_33c0bf768101_19 : Rule := ⟨.joint, "省人民政府林业草原主管部门", "会同有关部门", "做好泥炭沼泽湿地资源调查"⟩
theorem rule_33c0bf768101_19 (e : Evidence) :
    review check_33c0bf768101_19 e = .complete ↔ fulfilled check_33c0bf768101_19 e :=
  complete_iff check_33c0bf768101_19 e
example : tests check_33c0bf768101_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十七条（节选）　矿山发生伤亡事故，事故现场有关人员必须立即直接或者逐级报告矿山企业负责人。
立即办理
-/
def check_921601252106_17 : Rule := ⟨.time, "矿山发生伤亡事故，事故现场有关人员", "立即", "直接或者逐级报告矿山企业负责人"⟩
theorem rule_921601252106_17 (e : Evidence) :
    review check_921601252106_17 e = .complete ↔ fulfilled check_921601252106_17 e :=
  complete_iff check_921601252106_17 e
example : tests check_921601252106_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十二条（节选）　有事实证明不可能发生突发事件或者危险已经解除的，发布警报的人民政府及人民政府授权的有关部门应当及时宣布解除警报，
及时办理
-/
def check_3d2631f4608e_32 : Rule := ⟨.time, "有事实证明不可能发生突发事件或者危险已经解除的，发布警报的人民政府及人民政府授权的有关部门", "及时", "宣布解除警报"⟩
theorem rule_3d2631f4608e_32 (e : Evidence) :
    review check_3d2631f4608e_32 e = .complete ↔ fulfilled check_3d2631f4608e_32 e :=
  complete_iff check_3d2631f4608e_32 e
example : tests check_3d2631f4608e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四十条（节选）　突发事件应急处置工作结束后，县级以上人民政府应当及时组织相关部门和专业技术力量，
及时办理
-/
def check_3d2631f4608e_40 : Rule := ⟨.time, "突发事件应急处置工作结束后，县级以上人民政府", "及时", "组织相关部门和专业技术力量"⟩
theorem rule_3d2631f4608e_40 (e : Evidence) :
    review check_3d2631f4608e_40 e = .complete ↔ fulfilled check_3d2631f4608e_40 e :=
  complete_iff check_3d2631f4608e_40 e
example : tests check_3d2631f4608e_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四十三条（节选）　负责组织处置突发事件的人民政府因应对突发事件，造成公民、法人和其他组织财产损失的，应当按照国家规定给予补偿。
依指定依据办理
-/
def check_3d2631f4608e_43 : Rule := ⟨.basis, "负责组织处置突发事件的人民政府因应对突发事件，造成公民、法人和其他组织财产损失的，", "按照国家规定", "给予补偿"⟩
theorem rule_3d2631f4608e_43 (e : Evidence) :
    review check_3d2631f4608e_43 e = .complete ↔ fulfilled check_3d2631f4608e_43 e :=
  complete_iff check_3d2631f4608e_43 e
example : tests check_3d2631f4608e_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十二条（节选）　在汛期，气象、水文部门必须及时向各级防汛指挥机构提供实时气象、水文信息；
及时办理
-/
def check_1f2c3ed51a00_32 : Rule := ⟨.time, "在汛期，气象、水文部门", "及时", "向各级防汛指挥机构提供实时气象、水文信息"⟩
theorem rule_1f2c3ed51a00_32 (e : Evidence) :
    review check_1f2c3ed51a00_32 e = .complete ↔ fulfilled check_1f2c3ed51a00_32 e :=
  complete_iff check_1f2c3ed51a00_32 e
example : tests check_1f2c3ed51a00_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第十一条（节选）　居民选举委员会名单应当及时向居民公布，
及时办理
-/
def check_844369fb9bf6_11 : Rule := ⟨.time, "居民选举委员会名单", "及时", "向居民公布"⟩
theorem rule_844369fb9bf6_11 (e : Evidence) :
    review check_844369fb9bf6_11 e = .complete ↔ fulfilled check_844369fb9bf6_11 e :=
  complete_iff check_844369fb9bf6_11 e
example : tests check_844369fb9bf6_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十四条（节选）　省级承担平安建设协调职责的机构应当定期对符合创建标准的平安建设示范市（州）、县（市、区）进行通报、命名、授牌并实行动态管理。
周期办理
-/
def check_977271dc10d2_64 : Rule := ⟨.period, "省级承担平安建设协调职责的机构", "定期", "对符合创建标准的平安建设示范市（州）、县（市、区）进行通报、命名、授牌并实行动态管理"⟩
theorem rule_977271dc10d2_64 (e : Evidence) :
    review check_977271dc10d2_64 e = .complete ↔ fulfilled check_977271dc10d2_64 e :=
  complete_iff check_977271dc10d2_64 e
example : tests check_977271dc10d2_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十六条（节选）　链接内容作出修改的，广告主应当及时将修改内容通知广告发布者、广告经营者，
及时办理
-/
def check_78669e779933_26 : Rule := ⟨.time, "链接内容作出修改的，广告主", "及时", "将修改内容通知广告发布者、广告经营者"⟩
theorem rule_78669e779933_26 (e : Evidence) :
    review check_78669e779933_26 e = .complete ↔ fulfilled check_78669e779933_26 e :=
  complete_iff check_78669e779933_26 e
example : tests check_78669e779933_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十三条（节选）　广播电台、电视台、广播电视传输覆盖网和监测、监控网应当按照国家规定使用获得有效入网认定证书的有关广播电视设备器材。
依指定依据办理
-/
def check_f2d1f22e0c42_23 : Rule := ⟨.basis, "广播电台、电视台、广播电视传输覆盖网和监测、监控网", "按照国家规定", "使用获得有效入网认定证书的有关广播电视设备器材"⟩
theorem rule_f2d1f22e0c42_23 (e : Evidence) :
    review check_f2d1f22e0c42_23 e = .complete ↔ fulfilled check_f2d1f22e0c42_23 e :=
  complete_iff check_f2d1f22e0c42_23 e
example : tests check_f2d1f22e0c42_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三十二条（节选）　建设行政主管部门应当会同有关部门加强监督检查，
会同办理
-/
def check_29f5b95a65f5_32 : Rule := ⟨.joint, "建设行政主管部门", "会同有关部门", "加强监督检查"⟩
theorem rule_29f5b95a65f5_32 (e : Evidence) :
    review check_29f5b95a65f5_32 e = .complete ↔ fulfilled check_29f5b95a65f5_32 e :=
  complete_iff check_29f5b95a65f5_32 e
example : tests check_29f5b95a65f5_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第五条（节选）　从事建设工程勘察、设计的单位，应当按照国家有关规定向人民政府住房城乡建设行政主管部门申领建设工程勘察、设计资质证书。
依指定依据办理
-/
def check_87475d177329_5 : Rule := ⟨.basis, "从事建设工程勘察、设计的单位，", "按照国家有关规定", "向人民政府住房城乡建设行政主管部门申领建设工程勘察、设计资质证书"⟩
theorem rule_87475d177329_5 (e : Evidence) :
    review check_87475d177329_5 e = .complete ↔ fulfilled check_87475d177329_5 e :=
  complete_iff check_87475d177329_5 e
example : tests check_87475d177329_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十一条（节选）　发现有违法、违规行为的，应当及时予以制止，
及时办理
-/
def check_40eb5e28222a_31 : Rule := ⟨.time, "发现有违法、违规行为的，", "及时", "予以制止"⟩
theorem rule_40eb5e28222a_31 (e : Evidence) :
    review check_40eb5e28222a_31 e = .complete ↔ fulfilled check_40eb5e28222a_31 e :=
  complete_iff check_40eb5e28222a_31 e
example : tests check_40eb5e28222a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十二条（节选）　省、市（州）人民政府统计部门应当会同发展改革、商务、科技、工信等部门加强开发区统计工作，
会同办理
-/
def check_a2f21c192f35_12 : Rule := ⟨.joint, "省、市（州）人民政府统计部门", "会同发展改革、商务、科技、工信等部门", "加强开发区统计工作"⟩
theorem rule_a2f21c192f35_12 (e : Evidence) :
    review check_a2f21c192f35_12 e = .complete ↔ fulfilled check_a2f21c192f35_12 e :=
  complete_iff check_a2f21c192f35_12 e
example : tests check_a2f21c192f35_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十三条（节选）　省人民政府发展改革部门应当会同有关部门对经济综合实力强、产业特色明显、发展质量高的开发区在项目资金等方面加大支持力度，
会同办理
-/
def check_a2f21c192f35_13 : Rule := ⟨.joint, "省人民政府发展改革部门", "会同有关部门", "对经济综合实力强、产业特色明显、发展质量高的开发区在项目资金等方面加大支持力度"⟩
theorem rule_a2f21c192f35_13 (e : Evidence) :
    review check_a2f21c192f35_13 e = .complete ↔ fulfilled check_a2f21c192f35_13 e :=
  complete_iff check_a2f21c192f35_13 e
example : tests check_a2f21c192f35_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十六条（节选）　对列入国家强制回收名录的产品和包装物，应当按照国家有关规定进行回收。
依指定依据办理
-/
def check_4a43c0af6082_46 : Rule := ⟨.basis, "对列入国家强制回收名录的产品和包装物，", "按照国家有关规定", "进行回收"⟩
theorem rule_4a43c0af6082_46 (e : Evidence) :
    review check_4a43c0af6082_46 e = .complete ↔ fulfilled check_4a43c0af6082_46 e :=
  complete_iff check_4a43c0af6082_46 e
example : tests check_4a43c0af6082_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十三条（节选）　省人民政府数据主管部门应当会同有关部门制定规范全省公共数据资源授权运营的相关管理办法，
会同办理
-/
def check_178da1c14f8d_23 : Rule := ⟨.joint, "省人民政府数据主管部门", "会同有关部门", "制定规范全省公共数据资源授权运营的相关管理办法"⟩
theorem rule_178da1c14f8d_23 (e : Evidence) :
    review check_178da1c14f8d_23 e = .complete ↔ fulfilled check_178da1c14f8d_23 e :=
  complete_iff check_178da1c14f8d_23 e
example : tests check_178da1c14f8d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第三十九条（节选）　省有关部门应当按照国家规定制定重要数据具体目录，
依指定依据办理
-/
def check_178da1c14f8d_39 : Rule := ⟨.basis, "省有关部门", "按照国家规定", "制定重要数据具体目录"⟩
theorem rule_178da1c14f8d_39 (e : Evidence) :
    review check_178da1c14f8d_39 e = .complete ↔ fulfilled check_178da1c14f8d_39 e :=
  complete_iff check_178da1c14f8d_39 e
example : tests check_178da1c14f8d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十一条（节选）　遇有重大考古发现、重要调查成果等特殊情况，应当及时报请公布为文物保护单位。
及时办理
-/
def check_a7cee6142817_11 : Rule := ⟨.time, "遇有重大考古发现、重要调查成果等特殊情况，", "及时", "报请公布为文物保护单位"⟩
theorem rule_a7cee6142817_11 (e : Evidence) :
    review check_a7cee6142817_11 e = .complete ↔ fulfilled check_a7cee6142817_11 e :=
  complete_iff check_a7cee6142817_11 e
example : tests check_a7cee6142817_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十九条（节选）　因自然原因发现文物或者疑似文物的，当地文物行政部门在接到发现人报告后应当立即保护现场，
立即办理
-/
def check_a7cee6142817_19 : Rule := ⟨.time, "因自然原因发现文物或者疑似文物的，当地文物行政部门在接到发现人报告后", "立即", "保护现场"⟩
theorem rule_a7cee6142817_19 (e : Evidence) :
    review check_a7cee6142817_19 e = .complete ↔ fulfilled check_a7cee6142817_19 e :=
  complete_iff check_a7cee6142817_19 e
example : tests check_a7cee6142817_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第十一条（节选）　村民选举委员会名单应当及时向村民公布，
及时办理
-/
def check_6171613955d9_11 : Rule := ⟨.time, "村民选举委员会名单", "及时", "向村民公布"⟩
theorem rule_6171613955d9_11 (e : Evidence) :
    review check_6171613955d9_11 e = .complete ↔ fulfilled check_6171613955d9_11 e :=
  complete_iff check_6171613955d9_11 e
example : tests check_6171613955d9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十八条（节选）　省人民政府建立种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，对储备的种子应当定期检验和更新。
周期办理
-/
def check_72699bfb0296_28 : Rule := ⟨.period, "省人民政府建立种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，对储备的种子", "定期", "检验和更新"⟩
theorem rule_72699bfb0296_28 (e : Evidence) :
    review check_72699bfb0296_28 e = .complete ↔ fulfilled check_72699bfb0296_28 e :=
  complete_iff check_72699bfb0296_28 e
example : tests check_72699bfb0296_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第十四条（节选）　从事气候资源探测的各类气象台站以及有关组织和个人，应当按照有关规定向省气象主管机构汇交气候资源探测资料。
依指定依据办理
-/
def check_b51748c5ba90_14 : Rule := ⟨.basis, "从事气候资源探测的各类气象台站以及有关组织和个人，", "按照有关规定", "向省气象主管机构汇交气候资源探测资料"⟩
theorem rule_b51748c5ba90_14 (e : Evidence) :
    review check_b51748c5ba90_14 e = .complete ↔ fulfilled check_b51748c5ba90_14 e :=
  complete_iff check_b51748c5ba90_14 e
example : tests check_b51748c5ba90_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第二十二条（节选）　各级人民政府和有关部门在气象灾害发生后，应当及时采取抢救措施，
及时办理
-/
def check_5b1655f14cd9_22 : Rule := ⟨.time, "各级人民政府和有关部门在气象灾害发生后，", "及时", "采取抢救措施"⟩
theorem rule_5b1655f14cd9_22 (e : Evidence) :
    review check_5b1655f14cd9_22 e = .complete ↔ fulfilled check_5b1655f14cd9_22 e :=
  complete_iff check_5b1655f14cd9_22 e
example : tests check_5b1655f14cd9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第十九条（节选）　广播、电视、报纸、通信和互联网等媒体或者信息服务单位，应当及时播发或者刊登当地气象主管机构所属的气象台站提供的适时气象灾害预警信息，
及时办理
-/
def check_fbe069d32dbf_19 : Rule := ⟨.time, "广播、电视、报纸、通信和互联网等媒体或者信息服务单位，", "及时", "播发或者刊登当地气象主管机构所属的气象台站提供的适时气象灾害预警信息"⟩
theorem rule_fbe069d32dbf_19 (e : Evidence) :
    review check_fbe069d32dbf_19 e = .complete ↔ fulfilled check_fbe069d32dbf_19 e :=
  complete_iff check_fbe069d32dbf_19 e
example : tests check_fbe069d32dbf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十条（节选）　气象灾害应急预案的启动和终止，应当及时向社会公布，
及时办理
-/
def check_fbe069d32dbf_30 : Rule := ⟨.time, "气象灾害应急预案的启动和终止，", "及时", "向社会公布"⟩
theorem rule_fbe069d32dbf_30 (e : Evidence) :
    review check_fbe069d32dbf_30 e = .complete ↔ fulfilled check_fbe069d32dbf_30 e :=
  complete_iff check_fbe069d32dbf_30 e
example : tests check_fbe069d32dbf_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十六条（节选）　当渡口发生交通事故时，渡口管理单位或者渡口运营人应当立即组织抢救。
立即办理
-/
def check_644bd831af48_26 : Rule := ⟨.time, "当渡口发生交通事故时，渡口管理单位或者渡口运营人", "立即", "组织抢救"⟩
theorem rule_644bd831af48_26 (e : Evidence) :
    review check_644bd831af48_26 e = .complete ↔ fulfilled check_644bd831af48_26 e :=
  complete_iff check_644bd831af48_26 e
example : tests check_644bd831af48_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十三条（节选）　在山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，水行政主管部门应当会同自然资源、交通运输等部门加强监测。
会同办理
-/
def check_e2029201b2bb_23 : Rule := ⟨.joint, "在山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，水行政主管部门", "会同自然资源、交通运输等部门", "加强监测"⟩
theorem rule_e2029201b2bb_23 (e : Evidence) :
    review check_e2029201b2bb_23 e = .complete ↔ fulfilled check_e2029201b2bb_23 e :=
  complete_iff check_e2029201b2bb_23 e
example : tests check_e2029201b2bb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第六条（节选）　外国的组织或者个人在本省行政区域内从事测绘活动，应当依照《中华人民共和国测绘法》规定的程序报经批准，
依指定依据办理
-/
def check_7426b1d4b6c0_6 : Rule := ⟨.basis, "外国的组织或者个人在本省行政区域内从事测绘活动，", "依照《中华人民共和国测绘法》规定的程序", "报经批准"⟩
theorem rule_7426b1d4b6c0_6 (e : Evidence) :
    review check_7426b1d4b6c0_6 e = .complete ↔ fulfilled check_7426b1d4b6c0_6 e :=
  complete_iff check_7426b1d4b6c0_6 e
example : tests check_7426b1d4b6c0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十七条（节选）　基础测绘成果应当按照国家规定定期更新，
依指定依据办理
-/
def check_7426b1d4b6c0_17 : Rule := ⟨.basis, "基础测绘成果", "按照国家规定", "定期更新"⟩
theorem rule_7426b1d4b6c0_17 (e : Evidence) :
    review check_7426b1d4b6c0_17 e = .complete ↔ fulfilled check_7426b1d4b6c0_17 e :=
  complete_iff check_7426b1d4b6c0_17 e
example : tests check_7426b1d4b6c0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十三条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即向有关行政部门报告和告知消费者，
立即办理
-/
def check_f0d85173c229_33 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "向有关行政部门报告和告知消费者"⟩
theorem rule_f0d85173c229_33 (e : Evidence) :
    review check_f0d85173c229_33 e = .complete ↔ fulfilled check_f0d85173c229_33 e :=
  complete_iff check_f0d85173c229_33 e
example : tests check_f0d85173c229_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第八条（节选）　各级人民政府对在火灾预防和扑救、消防宣传教育、消防科研等工作中做出显著成绩的单位和个人，应当按照国家有关规定给予表彰和奖励。
依指定依据办理
-/
def check_94c68ecf1065_8 : Rule := ⟨.basis, "各级人民政府对在火灾预防和扑救、消防宣传教育、消防科研等工作中做出显著成绩的单位和个人，", "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_94c68ecf1065_8 (e : Evidence) :
    review check_94c68ecf1065_8 e = .complete ↔ fulfilled check_94c68ecf1065_8 e :=
  complete_iff check_94c68ecf1065_8 e
example : tests check_94c68ecf1065_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十一条（节选）　对物业服务区域内违反消防法律法规的行为，物业服务人员应当及时采取合理措施予以劝阻和制止，
及时办理
-/
def check_94c68ecf1065_21 : Rule := ⟨.time, "对物业服务区域内违反消防法律法规的行为，物业服务人员", "及时", "采取合理措施予以劝阻和制止"⟩
theorem rule_94c68ecf1065_21 (e : Evidence) :
    review check_94c68ecf1065_21 e = .complete ↔ fulfilled check_94c68ecf1065_21 e :=
  complete_iff check_94c68ecf1065_21 e
example : tests check_94c68ecf1065_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十九条（节选）　提供建设工程消防设计图纸技术审查、消防设施检测或者建设工程消防验收现场评定等服务的技术服务机构，应当按照建设工程法律法规、国家工程建设消防技术标准和国家有关规定提供服务，
依指定依据办理
-/
def check_94c68ecf1065_29 : Rule := ⟨.basis, "提供建设工程消防设计图纸技术审查、消防设施检测或者建设工程消防验收现场评定等服务的技术服务机构，", "按照建设工程法律法规、国家工程建设消防技术标准和国家有关规定", "提供服务"⟩
theorem rule_94c68ecf1065_29 (e : Evidence) :
    review check_94c68ecf1065_29 e = .complete ↔ fulfilled check_94c68ecf1065_29 e :=
  complete_iff check_94c68ecf1065_29 e
example : tests check_94c68ecf1065_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十一条（节选）　接到报告的人民政府应当及时核实情况，
及时办理
-/
def check_94c68ecf1065_51 : Rule := ⟨.time, "接到报告的人民政府", "及时", "核实情况"⟩
theorem rule_94c68ecf1065_51 (e : Evidence) :
    review check_94c68ecf1065_51 e = .complete ↔ fulfilled check_94c68ecf1065_51 e :=
  complete_iff check_94c68ecf1065_51 e
example : tests check_94c68ecf1065_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十三条（节选）　应急管理部门及消防救援机构接到危害消防安全行为的投诉、举报后，应当及时受理登记，
及时办理
-/
def check_94c68ecf1065_53 : Rule := ⟨.time, "应急管理部门及消防救援机构接到危害消防安全行为的投诉、举报后，", "及时", "受理登记"⟩
theorem rule_94c68ecf1065_53 (e : Evidence) :
    review check_94c68ecf1065_53 e = .complete ↔ fulfilled check_94c68ecf1065_53 e :=
  complete_iff check_94c68ecf1065_53 e
example : tests check_94c68ecf1065_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十三条（节选）　人员密集场所发生火灾，该场所现场工作人员应当立即组织、引导在场人员疏散。
立即办理
-/
def check_94c68ecf1065_63 : Rule := ⟨.time, "人员密集场所发生火灾，该场所现场工作人员", "立即", "组织、引导在场人员疏散"⟩
theorem rule_94c68ecf1065_63 (e : Evidence) :
    review check_94c68ecf1065_63 e = .complete ↔ fulfilled check_94c68ecf1065_63 e :=
  complete_iff check_94c68ecf1065_63 e
example : tests check_94c68ecf1065_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十四条（节选）　国家综合性消防救援队、专职消防队实行二十四小时执勤制度，接到火警后应当立即赶赴现场，
立即办理
-/
def check_94c68ecf1065_64 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队实行二十四小时执勤制度，接到火警后", "立即", "赶赴现场"⟩
theorem rule_94c68ecf1065_64 (e : Evidence) :
    review check_94c68ecf1065_64 e = .complete ↔ fulfilled check_94c68ecf1065_64 e :=
  complete_iff check_94c68ecf1065_64 e
example : tests check_94c68ecf1065_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第十条（节选）　不接受调查处理的，烟草专卖行政主管部门应当书面通知、发布通告或者公告，
书面方式
-/
def check_a0dd52356138_10 : Rule := ⟨.written, "不接受调查处理的，烟草专卖行政主管部门", "书面", "通知、发布通告或者公告"⟩
theorem rule_a0dd52356138_10 (e : Evidence) :
    review check_a0dd52356138_10 e = .complete ↔ fulfilled check_a0dd52356138_10 e :=
  complete_iff check_a0dd52356138_10 e
example : tests check_a0dd52356138_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第十二条（节选）　燃气设施建设工程应当按照国家有关规定进行安全评价和环境影响评价。
依指定依据办理
-/
def check_35cd305b4b5f_12 : Rule := ⟨.basis, "燃气设施建设工程", "按照国家有关规定", "进行安全评价和环境影响评价"⟩
theorem rule_35cd305b4b5f_12 (e : Evidence) :
    review check_35cd305b4b5f_12 e = .complete ↔ fulfilled check_35cd305b4b5f_12 e :=
  complete_iff check_35cd305b4b5f_12 e
example : tests check_35cd305b4b5f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第二十二条（节选）　管道燃气经营者应当定期向燃气用户提供免费入户安全检查服务，
周期办理
-/
def check_35cd305b4b5f_22 : Rule := ⟨.period, "管道燃气经营者", "定期", "向燃气用户提供免费入户安全检查服务"⟩
theorem rule_35cd305b4b5f_22 (e : Evidence) :
    review check_35cd305b4b5f_22 e = .complete ↔ fulfilled check_35cd305b4b5f_22 e :=
  complete_iff check_35cd305b4b5f_22 e
example : tests check_35cd305b4b5f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十一条（节选）　瓶装燃气经营者应当如实记录燃气用户基本信息、使用气瓶的数量、定期检验情况、报废期限和报废气瓶处理等情况，
如实提供
-/
def check_35cd305b4b5f_31 : Rule := ⟨.truthful, "瓶装燃气经营者", "如实", "记录燃气用户基本信息、使用气瓶的数量、定期检验情况、报废期限和报废气瓶处理等情况"⟩
theorem rule_35cd305b4b5f_31 (e : Evidence) :
    review check_35cd305b4b5f_31 e = .complete ↔ fulfilled check_35cd305b4b5f_31 e :=
  complete_iff check_35cd305b4b5f_31 e
example : tests check_35cd305b4b5f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第四十七条（节选）　燃气安全事故发生后，燃气经营者应当立即启动燃气安全事故应急预案，
立即办理
-/
def check_35cd305b4b5f_47 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营者", "立即", "启动燃气安全事故应急预案"⟩
theorem rule_35cd305b4b5f_47 (e : Evidence) :
    review check_35cd305b4b5f_47 e = .complete ↔ fulfilled check_35cd305b4b5f_47 e :=
  complete_iff check_35cd305b4b5f_47 e
example : tests check_35cd305b4b5f_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_35cd305b4b5f_50 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_35cd305b4b5f_50 (e : Evidence) :
    review check_35cd305b4b5f_50 e = .complete ↔ fulfilled check_35cd305b4b5f_50 e :=
  complete_iff check_35cd305b4b5f_50 e
example : tests check_35cd305b4b5f_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十四条（节选）　供水单位、现制现售饮用水生产经营者供应的生活饮用水在生产、供应过程中被污染的，供水单位、现制现售饮用水生产经营者应当立即采取应急处置措施，
立即办理
-/
def check_793aa82f8cb6_24 : Rule := ⟨.time, "供水单位、现制现售饮用水生产经营者供应的生活饮用水在生产、供应过程中被污染的，供水单位、现制现售饮用水生产经营者", "立即", "采取应急处置措施"⟩
theorem rule_793aa82f8cb6_24 (e : Evidence) :
    review check_793aa82f8cb6_24 e = .complete ↔ fulfilled check_793aa82f8cb6_24 e :=
  complete_iff check_793aa82f8cb6_24 e
example : tests check_793aa82f8cb6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十八条（节选）　涉水产品应当按照有关规定进行卫生安全性评价，
依指定依据办理
-/
def check_793aa82f8cb6_28 : Rule := ⟨.basis, "涉水产品", "按照有关规定", "进行卫生安全性评价"⟩
theorem rule_793aa82f8cb6_28 (e : Evidence) :
    review check_793aa82f8cb6_28 e = .complete ↔ fulfilled check_793aa82f8cb6_28 e :=
  complete_iff check_793aa82f8cb6_28 e
example : tests check_793aa82f8cb6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十九条（节选）　涉水产品存在卫生安全隐患，可能对生活饮用水水质造成影响的，涉水产品生产者应当及时向社会公布有关信息，
及时办理
-/
def check_793aa82f8cb6_29 : Rule := ⟨.time, "涉水产品存在卫生安全隐患，可能对生活饮用水水质造成影响的，涉水产品生产者", "及时", "向社会公布有关信息"⟩
theorem rule_793aa82f8cb6_29 (e : Evidence) :
    review check_793aa82f8cb6_29 e = .complete ↔ fulfilled check_793aa82f8cb6_29 e :=
  complete_iff check_793aa82f8cb6_29 e
example : tests check_793aa82f8cb6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十五条（节选）　造成电信设施损坏或者妨碍线路畅通的，有关组织或者个人应当及时恢复原状或者予以修复，
及时办理
-/
def check_2b94c47f8c63_25 : Rule := ⟨.time, "造成电信设施损坏或者妨碍线路畅通的，有关组织或者个人", "及时", "恢复原状或者予以修复"⟩
theorem rule_2b94c47f8c63_25 (e : Evidence) :
    review check_2b94c47f8c63_25 e = .complete ↔ fulfilled check_2b94c47f8c63_25 e :=
  complete_iff check_2b94c47f8c63_25 e
example : tests check_2b94c47f8c63_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十六条（节选）　维护抢修电力、给水、排水、热力、输油、燃气等管线设施，可能影响电信设施正常运行的，应当及时告知电信设施的产权人或者管理人，
及时办理
-/
def check_2b94c47f8c63_26 : Rule := ⟨.time, "维护抢修电力、给水、排水、热力、输油、燃气等管线设施，可能影响电信设施正常运行的，", "及时", "告知电信设施的产权人或者管理人"⟩
theorem rule_2b94c47f8c63_26 (e : Evidence) :
    review check_2b94c47f8c63_26 e = .complete ↔ fulfilled check_2b94c47f8c63_26 e :=
  complete_iff check_2b94c47f8c63_26 e
example : tests check_2b94c47f8c63_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十八条（节选）　杆塔基础使用的土地，建设单位应当按照有关规定给予相关权利人一次性经济补偿。
依指定依据办理
-/
def check_24a561237054_18 : Rule := ⟨.basis, "杆塔基础使用的土地，建设单位", "按照有关规定", "给予相关权利人一次性经济补偿"⟩
theorem rule_24a561237054_18 (e : Evidence) :
    review check_24a561237054_18 e = .complete ↔ fulfilled check_24a561237054_18 e :=
  complete_iff check_24a561237054_18 e
example : tests check_24a561237054_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十六条（节选）　有关单位收到建议后应当及时处理并书面反馈。
及时办理
-/
def check_0a64da2d4846_46 : Rule := ⟨.time, "有关单位收到建议后", "及时", "处理并书面反馈"⟩
theorem rule_0a64da2d4846_46 (e : Evidence) :
    review check_0a64da2d4846_46 e = .complete ↔ fulfilled check_0a64da2d4846_46 e :=
  complete_iff check_0a64da2d4846_46 e
example : tests check_0a64da2d4846_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十八条（节选）　有关部门和单位应当依照法律、法规和国家有关规定对其法定代表人或者主要负责人、实际控制人和其他直接责任人进行失信惩戒，
依指定依据办理
-/
def check_8569de9331d4_38 : Rule := ⟨.basis, "有关部门和单位", "依照法律、法规和国家有关规定", "对其法定代表人或者主要负责人、实际控制人和其他直接责任人进行失信惩戒"⟩
theorem rule_8569de9331d4_38 (e : Evidence) :
    review check_8569de9331d4_38 e = .complete ↔ fulfilled check_8569de9331d4_38 e :=
  complete_iff check_8569de9331d4_38 e
example : tests check_8569de9331d4_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处收到通知后，应当立即对生活不能自理人员进行妥善安置，
立即办理
-/
def check_1856cfe5cbc9_40 : Rule := ⟨.time, "乡（镇）人民政府、街道办事处收到通知后，", "立即", "对生活不能自理人员进行妥善安置"⟩
theorem rule_1856cfe5cbc9_40 (e : Evidence) :
    review check_1856cfe5cbc9_40 e = .complete ↔ fulfilled check_1856cfe5cbc9_40 e :=
  complete_iff check_1856cfe5cbc9_40 e
example : tests check_1856cfe5cbc9_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十七条（节选）　政府投资建设的科技馆、博物馆、图书馆、科技文献馆、青少年宫等科普场馆，应当及时更新科普内容，
及时办理
-/
def check_2745e50a0608_27 : Rule := ⟨.time, "政府投资建设的科技馆、博物馆、图书馆、科技文献馆、青少年宫等科普场馆，", "及时", "更新科普内容"⟩
theorem rule_2745e50a0608_27 (e : Evidence) :
    review check_2745e50a0608_27 e = .complete ↔ fulfilled check_2745e50a0608_27 e :=
  complete_iff check_2745e50a0608_27 e
example : tests check_2745e50a0608_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十条（节选）　查找不到监护人或者单位的精神障碍患者，经救治病情稳定或者治愈的，公安机关、民政部门应当及时进行甄别和确认身份，
及时办理
-/
def check_306315bf40c7_20 : Rule := ⟨.time, "查找不到监护人或者单位的精神障碍患者，经救治病情稳定或者治愈的，公安机关、民政部门", "及时", "进行甄别和确认身份"⟩
theorem rule_306315bf40c7_20 (e : Evidence) :
    review check_306315bf40c7_20 e = .complete ↔ fulfilled check_306315bf40c7_20 e :=
  complete_iff check_306315bf40c7_20 e
example : tests check_306315bf40c7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十六条（节选）　接到报告的部门应当及时派员赶赴现场，
及时办理
-/
def check_746700117999_26 : Rule := ⟨.time, "接到报告的部门", "及时", "派员赶赴现场"⟩
theorem rule_746700117999_26 (e : Evidence) :
    review check_746700117999_26 e = .complete ↔ fulfilled check_746700117999_26 e :=
  complete_iff check_746700117999_26 e
example : tests check_746700117999_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十九条（节选）　县级以上人民政府统计机构履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_2072d20e77dd_29 : Rule := ⟨.truthful, "县级以上人民政府统计机构履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_2072d20e77dd_29 (e : Evidence) :
    review check_2072d20e77dd_29 e = .complete ↔ fulfilled check_2072d20e77dd_29 e :=
  complete_iff check_2072d20e77dd_29 e
example : tests check_2072d20e77dd_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十五条（节选）　公安、人社、卫生健康、民政、住建等有关部门应当根据国家有关规定制定具体办法，
依指定依据办理
-/
def check_7f384622ee36_35 : Rule := ⟨.basis, "公安、人社、卫生健康、民政、住建等有关部门", "根据国家有关规定", "制定具体办法"⟩
theorem rule_7f384622ee36_35 (e : Evidence) :
    review check_7f384622ee36_35 e = .complete ↔ fulfilled check_7f384622ee36_35 e :=
  complete_iff check_7f384622ee36_35 e
example : tests check_7f384622ee36_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第四十六条（节选）　养老机构、老年人活动场所等应当按照有关规定设置安全辅具。
依指定依据办理
-/
def check_7f384622ee36_46 : Rule := ⟨.basis, "养老机构、老年人活动场所等", "按照有关规定", "设置安全辅具"⟩
theorem rule_7f384622ee36_46 (e : Evidence) :
    review check_7f384622ee36_46 e = .complete ↔ fulfilled check_7f384622ee36_46 e :=
  complete_iff check_7f384622ee36_46 e
example : tests check_7f384622ee36_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十三条（节选）　与取用水相关的水利规划、水利工程项目以及需要开展水资源论证的相关规划和需要办理取水许可的非水利建设项目，应当按照国家有关规定开展节水评价。
依指定依据办理
-/
def check_6a8723e49c97_13 : Rule := ⟨.basis, "与取用水相关的水利规划、水利工程项目以及需要开展水资源论证的相关规划和需要办理取水许可的非水利建设项目，", "按照国家有关规定", "开展节水评价"⟩
theorem rule_6a8723e49c97_13 (e : Evidence) :
    review check_6a8723e49c97_13 e = .complete ↔ fulfilled check_6a8723e49c97_13 e :=
  complete_iff check_6a8723e49c97_13 e
example : tests check_6a8723e49c97_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第三十七条（节选）　对在用的国家明令淘汰的用水器具，应当及时更新为节水器具。
及时办理
-/
def check_6a8723e49c97_37 : Rule := ⟨.time, "对在用的国家明令淘汰的用水器具，", "及时", "更新为节水器具"⟩
theorem rule_6a8723e49c97_37 (e : Evidence) :
    review check_6a8723e49c97_37 e = .complete ↔ fulfilled check_6a8723e49c97_37 e :=
  complete_iff check_6a8723e49c97_37 e
example : tests check_6a8723e49c97_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十二条（节选）　行政执法机关对在职行政执法人员应当定期进行新颁布法律法规知识培训并考试，
周期办理
-/
def check_36cd3de60d74_12 : Rule := ⟨.period, "行政执法机关对在职行政执法人员", "定期", "进行新颁布法律法规知识培训并考试"⟩
theorem rule_36cd3de60d74_12 (e : Evidence) :
    review check_36cd3de60d74_12 e = .complete ↔ fulfilled check_36cd3de60d74_12 e :=
  complete_iff check_36cd3de60d74_12 e
example : tests check_36cd3de60d74_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十一条（节选）　新建、改建、扩建可能产生辐射污染的项目，应当依照法律法规的有关规定开展生态环境影响评价。
依指定依据办理
-/
def check_45366ff3a45e_21 : Rule := ⟨.basis, "新建、改建、扩建可能产生辐射污染的项目，", "依照法律法规的有关规定", "开展生态环境影响评价"⟩
theorem rule_45366ff3a45e_21 (e : Evidence) :
    review check_45366ff3a45e_21 e = .complete ↔ fulfilled check_45366ff3a45e_21 e :=
  complete_iff check_45366ff3a45e_21 e
example : tests check_45366ff3a45e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十九条（节选）　回收的报废机动车必须按照有关规定予以拆解；
依指定依据办理
-/
def check_00d78b626194_29 : Rule := ⟨.basis, "回收的报废机动车", "按照有关规定", "予以拆解"⟩
theorem rule_00d78b626194_29 (e : Evidence) :
    review check_00d78b626194_29 e = .complete ↔ fulfilled check_00d78b626194_29 e :=
  complete_iff check_00d78b626194_29 e
example : tests check_00d78b626194_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十三条（节选）　机动车驾驶培训机构应当按照国家有关规定进行驾驶培训，
依指定依据办理
-/
def check_00d78b626194_33 : Rule := ⟨.basis, "机动车驾驶培训机构", "按照国家有关规定", "进行驾驶培训"⟩
theorem rule_00d78b626194_33 (e : Evidence) :
    review check_00d78b626194_33 e = .complete ↔ fulfilled check_00d78b626194_33 e :=
  complete_iff check_00d78b626194_33 e
example : tests check_00d78b626194_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十八条（节选）　公安机关交通管理部门应当及时将道路交通安全违法行为告知当事人，
及时办理
-/
def check_00d78b626194_38 : Rule := ⟨.time, "公安机关交通管理部门", "及时", "将道路交通安全违法行为告知当事人"⟩
theorem rule_00d78b626194_38 (e : Evidence) :
    review check_00d78b626194_38 e = .complete ↔ fulfilled check_00d78b626194_38 e :=
  complete_iff check_00d78b626194_38 e
example : tests check_00d78b626194_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二十九条（节选）　由于交通管制、城市建设、重大公共活动、公共突发事件等影响公共汽（电）车线路正常运营的，所在地县级以上人民政府交通运输主管部门和运营企业应当及时向社会公告相关线路运营的变更、暂停情况，
及时办理
-/
def check_1e792596ecdc_29 : Rule := ⟨.time, "由于交通管制、城市建设、重大公共活动、公共突发事件等影响公共汽（电）车线路正常运营的，所在地县级以上人民政府交通运输主管部门和运营企业", "及时", "向社会公告相关线路运营的变更、暂停情况"⟩
theorem rule_1e792596ecdc_29 (e : Evidence) :
    review check_1e792596ecdc_29 e = .complete ↔ fulfilled check_1e792596ecdc_29 e :=
  complete_iff check_1e792596ecdc_29 e
example : tests check_1e792596ecdc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十七条（节选）　邮政企业、快递企业应当按照邮政管理部门的规定保存和报送有关数据。
依指定依据办理
-/
def check_8bdce6e75612_47 : Rule := ⟨.basis, "邮政企业、快递企业", "按照邮政管理部门的规定", "保存和报送有关数据"⟩
theorem rule_8bdce6e75612_47 (e : Evidence) :
    review check_8bdce6e75612_47 e = .complete ↔ fulfilled check_8bdce6e75612_47 e :=
  complete_iff check_8bdce6e75612_47 e
example : tests check_8bdce6e75612_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十八条（节选）　发生或者可能发生用户信息泄露的，邮政企业、快递企业应当立即采取补救措施，
立即办理
-/
def check_8bdce6e75612_48 : Rule := ⟨.time, "发生或者可能发生用户信息泄露的，邮政企业、快递企业", "立即", "采取补救措施"⟩
theorem rule_8bdce6e75612_48 (e : Evidence) :
    review check_8bdce6e75612_48 e = .complete ↔ fulfilled check_8bdce6e75612_48 e :=
  complete_iff check_8bdce6e75612_48 e
example : tests check_8bdce6e75612_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第五十条（节选）　发生重大通信事故、重大服务阻断、重大公共卫生事件等突发事件的，邮政企业、快递企业应当及时启动应急机制并妥善处置，
及时办理
-/
def check_8bdce6e75612_50 : Rule := ⟨.time, "发生重大通信事故、重大服务阻断、重大公共卫生事件等突发事件的，邮政企业、快递企业", "及时", "启动应急机制并妥善处置"⟩
theorem rule_8bdce6e75612_50 (e : Evidence) :
    review check_8bdce6e75612_50 e = .complete ↔ fulfilled check_8bdce6e75612_50 e :=
  complete_iff check_8bdce6e75612_50 e
example : tests check_8bdce6e75612_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十一条（节选）　学校应当每年组织学生开展地震紧急疏散演练活动，
逐年办理
-/
def check_6f8d478bc6cb_41 : Rule := ⟨.period, "学校", "每年", "组织学生开展地震紧急疏散演练活动"⟩
theorem rule_6f8d478bc6cb_41 (e : Evidence) :
    review check_6f8d478bc6cb_41 e = .complete ↔ fulfilled check_6f8d478bc6cb_41 e :=
  complete_iff check_6f8d478bc6cb_41 e
example : tests check_6f8d478bc6cb_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十八条（节选）　地震灾害发生后，地震发生地的县级以上人民政府应当立即启动地震应急预案，
立即办理
-/
def check_6f8d478bc6cb_48 : Rule := ⟨.time, "地震灾害发生后，地震发生地的县级以上人民政府", "立即", "启动地震应急预案"⟩
theorem rule_6f8d478bc6cb_48 (e : Evidence) :
    review check_6f8d478bc6cb_48 e = .complete ↔ fulfilled check_6f8d478bc6cb_48 e :=
  complete_iff check_6f8d478bc6cb_48 e
example : tests check_6f8d478bc6cb_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二十九条（节选）　用人单位法定代表人应当定期向职工代表大会或者职工大会报告集体合同履行情况。
周期办理
-/
def check_b260650b176f_29 : Rule := ⟨.period, "用人单位法定代表人", "定期", "向职工代表大会或者职工大会报告集体合同履行情况"⟩
theorem rule_b260650b176f_29 (e : Evidence) :
    review check_b260650b176f_29 e = .complete ↔ fulfilled check_b260650b176f_29 e :=
  complete_iff check_b260650b176f_29 e
example : tests check_b260650b176f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第八条（节选）　经本级人民代表大会或者本级人大常委会批准的预算、预算调整、决算、预算执行情况的报告及报表和经本级人民政府财政部门批复的部门预算、决算及报表以及政府采购情况，应当依照有关法律法规的规定向社会公开，
依指定依据办理
-/
def check_82d8b8c1f167_8 : Rule := ⟨.basis, "经本级人民代表大会或者本级人大常委会批准的预算、预算调整、决算、预算执行情况的报告及报表和经本级人民政府财政部门批复的部门预算、决算及报表以及政府采购情况，", "依照有关法律法规的规定", "向社会公开"⟩
theorem rule_82d8b8c1f167_8 (e : Evidence) :
    review check_82d8b8c1f167_8 e = .complete ↔ fulfilled check_82d8b8c1f167_8 e :=
  complete_iff check_82d8b8c1f167_8 e
example : tests check_82d8b8c1f167_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第六十条（节选）　县级以上人民政府审计部门对日常审计中发现的有关预算执行中的重要情况和重大问题，应当及时向本级人大财政经济委员会通报。
及时办理
-/
def check_82d8b8c1f167_60 : Rule := ⟨.time, "县级以上人民政府审计部门对日常审计中发现的有关预算执行中的重要情况和重大问题，", "及时", "向本级人大财政经济委员会通报"⟩
theorem rule_82d8b8c1f167_60 (e : Evidence) :
    review check_82d8b8c1f167_60 e = .complete ↔ fulfilled check_82d8b8c1f167_60 e :=
  complete_iff check_82d8b8c1f167_60 e
example : tests check_82d8b8c1f167_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十二条（节选）　工程结束后应当及时清理场地，
及时办理
-/
def check_32153ea0e1b6_32 : Rule := ⟨.time, "工程结束后", "及时", "清理场地"⟩
theorem rule_32153ea0e1b6_32 (e : Evidence) :
    review check_32153ea0e1b6_32 e = .complete ↔ fulfilled check_32153ea0e1b6_32 e :=
  complete_iff check_32153ea0e1b6_32 e
example : tests check_32153ea0e1b6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十一条（节选）　食品小作坊、小经营店和小摊点从业人员应当每年进行健康检查，
逐年办理
-/
def check_7331dedaea1a_11 : Rule := ⟨.period, "食品小作坊、小经营店和小摊点从业人员", "每年", "进行健康检查"⟩
theorem rule_7331dedaea1a_11 (e : Evidence) :
    review check_7331dedaea1a_11 e = .complete ↔ fulfilled check_7331dedaea1a_11 e :=
  complete_iff check_7331dedaea1a_11 e
example : tests check_7331dedaea1a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十九条（节选）　食品小作坊在登记证有效期内应当定期对其生产的产品进行检验。
周期办理
-/
def check_7331dedaea1a_19 : Rule := ⟨.period, "食品小作坊在登记证有效期内", "定期", "对其生产的产品进行检验"⟩
theorem rule_7331dedaea1a_19 (e : Evidence) :
    review check_7331dedaea1a_19 e = .complete ↔ fulfilled check_7331dedaea1a_19 e :=
  complete_iff check_7331dedaea1a_19 e
example : tests check_7331dedaea1a_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第十二条（节选）　黄河流域县级以上人民政府应当按照国家有关规定对在黄河流域生态保护和高质量发展工作中成绩显著的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_480693c61ae8_12 : Rule := ⟨.basis, "黄河流域县级以上人民政府", "按照国家有关规定", "对在黄河流域生态保护和高质量发展工作中成绩显著的单位和个人给予表彰和奖励"⟩
theorem rule_480693c61ae8_12 (e : Evidence) :
    review check_480693c61ae8_12 e = .complete ↔ fulfilled check_480693c61ae8_12 e :=
  complete_iff check_480693c61ae8_12 e
example : tests check_480693c61ae8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十八条（节选）　与邻省接壤的黄河流域县级以上人民政府及其相关部门在执法中发现有跨省（区）重大安全隐患、重大违法案件的，应当及时上报主管部门，
及时办理
-/
def check_480693c61ae8_88 : Rule := ⟨.time, "与邻省接壤的黄河流域县级以上人民政府及其相关部门在执法中发现有跨省（区）重大安全隐患、重大违法案件的，", "及时", "上报主管部门"⟩
theorem rule_480693c61ae8_88 (e : Evidence) :
    review check_480693c61ae8_88 e = .complete ↔ fulfilled check_480693c61ae8_88 e :=
  complete_iff check_480693c61ae8_88 e
example : tests check_480693c61ae8_88 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第九十条（节选）　黄河流域县级以上人民政府应当定期向本级人民代表大会或者人民代表大会常务委员会报告本级人民政府黄河流域生态保护和高质量发展工作情况，
周期办理
-/
def check_480693c61ae8_90 : Rule := ⟨.period, "黄河流域县级以上人民政府", "定期", "向本级人民代表大会或者人民代表大会常务委员会报告本级人民政府黄河流域生态保护和高质量发展工作情况"⟩
theorem rule_480693c61ae8_90 (e : Evidence) :
    review check_480693c61ae8_90 e = .complete ↔ fulfilled check_480693c61ae8_90 e :=
  complete_iff check_480693c61ae8_90 e
example : tests check_480693c61ae8_90 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
