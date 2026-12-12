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

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十四条（节选）　不属于本街道职权范围内的，应当向常务委员会报告并按照有关规定办理。
分句条件义务
-/
def check_7fc7232fd51f_14 : Branch := ⟨.d, "不属于本街道职权范围内的", "", "向常务委员会报告并按照有关规定办理", ""⟩
theorem rule_7fc7232fd51f_14 (e) :
    evaluate check_7fc7232fd51f_14 e = .opposed ↔ Violated check_7fc7232fd51f_14 e :=
  conflict_iff _ _
example : tests check_7fc7232fd51f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第九条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见，并报省人民政府中医药主管部门备案。
条件下的两项义务
-/
def check_a5727a6fbf98_9 : Branch := ⟨.dd, "合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "", "征求上一级人民政府中医药主管部门的意见", "报省人民政府中医药主管部门备案"⟩
theorem rule_a5727a6fbf98_9 (e) :
    evaluate check_a5727a6fbf98_9 e = .opposed ↔ Violated check_a5727a6fbf98_9 e :=
  conflict_iff _ _
example : tests check_a5727a6fbf98_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十五条（节选）　乡镇人民代表大会会议审议各项报告和议案时，本级人民政府和相关机构负责人应当到会听取意见、回答询问；
分句条件义务
-/
def check_771f7932214d_15 : Branch := ⟨.d, "乡镇人民代表大会会议审议各项报告和议案时", "本级人民政府和相关机构负责人", "到会听取意见、回答询问", ""⟩
theorem rule_771f7932214d_15 (e) :
    evaluate check_771f7932214d_15 e = .opposed ↔ Violated check_771f7932214d_15 e :=
  conflict_iff _ _
example : tests check_771f7932214d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第六条（节选）　生产单位的质量检验机构及其质量检验人员或受企业委托代行出厂检验的质量检验机构及其质量检验人员应当对产品质量检验负责，不得为不合格产品签发合格证。
义务与禁止
-/
def check_8eac5d407c67_6 : Branch := ⟨.db, "", "生产单位的质量检验机构及其质量检验人员或受企业委托代行出厂检验的质量检验机构及其质量检验人员", "对产品质量检验负责", "为不合格产品签发合格证"⟩
theorem rule_8eac5d407c67_6 (e) :
    evaluate check_8eac5d407c67_6 e = .opposed ↔ Violated check_8eac5d407c67_6 e :=
  conflict_iff _ _
example : tests check_8eac5d407c67_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十三条（节选）　印制者承接印制注册商标标识、名优标志、认证标志或者含以上所列标识、标志的包装物和铭牌时，应当查验有关证明文件，并复印留存。
条件下的两项义务
-/
def check_8eac5d407c67_13 : Branch := ⟨.dd, "印制者承接印制注册商标标识、名优标志、认证标志或者含以上所列标识、标志的包装物和铭牌时", "", "查验有关证明文件", "复印留存"⟩
theorem rule_8eac5d407c67_13 (e) :
    evaluate check_8eac5d407c67_13 e = .opposed ↔ Violated check_8eac5d407c67_13 e :=
  conflict_iff _ _
example : tests check_8eac5d407c67_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十四条（节选）　因病或者其他特殊原因不能出席的，应当按照规定履行书面请假手续。
分句条件义务
-/
def check_b244498400a5_14 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "按照规定履行书面请假手续", ""⟩
theorem rule_b244498400a5_14 (e) :
    evaluate check_b244498400a5_14 e = .opposed ↔ Violated check_b244498400a5_14 e :=
  conflict_iff _ _
example : tests check_b244498400a5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十条（节选）　行政机关对企业进行行政监督检查时，不得索取或者收受企业财物，不得谋取非法利益。
条件下的两项禁止
-/
def check_ee848b5b04cf_20 : Branch := ⟨.bb, "行政机关对企业进行行政监督检查时", "", "索取或者收受企业财物", "谋取非法利益"⟩
theorem rule_ee848b5b04cf_20 (e) :
    evaluate check_ee848b5b04cf_20 e = .opposed ↔ Violated check_ee848b5b04cf_20 e :=
  conflict_iff _ _
example : tests check_ee848b5b04cf_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十一条（节选）　致使企业或者企业经营者合法权益受到损害的，应当依法承担法律责任。
分句条件义务
-/
def check_ee848b5b04cf_31 : Branch := ⟨.d, "致使企业或者企业经营者合法权益受到损害的", "", "依法承担法律责任", ""⟩
theorem rule_ee848b5b04cf_31 (e) :
    evaluate check_ee848b5b04cf_31 e = .opposed ↔ Violated check_ee848b5b04cf_31 e :=
  conflict_iff _ _
example : tests check_ee848b5b04cf_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十五条（节选）　因城乡建设确需拆迁公共体育设施的，应当按照国家有关规定；
分句条件义务
-/
def check_0000635c91b0_15 : Branch := ⟨.d, "因城乡建设确需拆迁公共体育设施的", "", "按照国家有关规定", ""⟩
theorem rule_0000635c91b0_15 (e) :
    evaluate check_0000635c91b0_15 e = .opposed ↔ Violated check_0000635c91b0_15 e :=
  conflict_iff _ _
example : tests check_0000635c91b0_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十六条（节选）　临时占用公共体育设施的，必须经体育行政部门和建设规划行政部门批准，并缴纳体育设施使用补偿费。
条件下的两项义务
-/
def check_0000635c91b0_16 : Branch := ⟨.dd, "临时占用公共体育设施的", "", "经体育行政部门和建设规划行政部门批准", "缴纳体育设施使用补偿费"⟩
theorem rule_0000635c91b0_16 (e) :
    evaluate check_0000635c91b0_16 e = .opposed ↔ Violated check_0000635c91b0_16 e :=
  conflict_iff _ _
example : tests check_0000635c91b0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十条（节选）　市政工程行政管理等有关部门建设城市地下综合管廊时，应当依据电网专项规划预留地下供电设施的位置和通道，并设置明显标志。
条件下的两项义务
-/
def check_ee428110763c_10 : Branch := ⟨.dd, "市政工程行政管理等有关部门建设城市地下综合管廊时", "", "依据电网专项规划预留地下供电设施的位置和通道", "设置明显标志"⟩
theorem rule_ee428110763c_10 (e) :
    evaluate check_ee428110763c_10 e = .opposed ↔ Violated check_ee428110763c_10 e :=
  conflict_iff _ _
example : tests check_ee428110763c_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十一条（节选）　确需变更的，应当依法进行；
分句条件义务
-/
def check_ee428110763c_11 : Branch := ⟨.d, "确需变更的", "", "依法进行", ""⟩
theorem rule_ee428110763c_11 (e) :
    evaluate check_ee428110763c_11 e = .opposed ↔ Violated check_ee428110763c_11 e :=
  conflict_iff _ _
example : tests check_ee428110763c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十五条（节选）　需要对用户停止供电的，供电企业应当依法实施，并按照国家有关规定通知用户。
条件下的两项义务
-/
def check_ee428110763c_35 : Branch := ⟨.dd, "需要对用户停止供电的", "供电企业", "依法实施", "按照国家有关规定通知用户"⟩
theorem rule_ee428110763c_35 (e) :
    evaluate check_ee428110763c_35 e = .opposed ↔ Violated check_ee428110763c_35 e :=
  conflict_iff _ _
example : tests check_ee428110763c_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十四条（节选）　行政机关对申请材料不齐全或者不符合法定形式的，应当当场或者在五日内一次告知申请人需要补正的全部内容，不得无故拒收中小企业提交的行政许可申请材料。
条件下的义务与禁止
-/
def check_319a5831a2b3_14 : Branch := ⟨.db, "行政机关对申请材料不齐全或者不符合法定形式的", "", "当场或者在五日内一次告知申请人需要补正的全部内容", "无故拒收中小企业提交的行政许可申请材料"⟩
theorem rule_319a5831a2b3_14 (e) :
    evaluate check_319a5831a2b3_14 e = .opposed ↔ Violated check_319a5831a2b3_14 e :=
  conflict_iff _ _
example : tests check_319a5831a2b3_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五十七条（节选）　各级人民政府及其有关部门应当履行与中小企业依法签订的合同，不得以政府换届、领导人员更替等理由违约。
义务与禁止
-/
def check_319a5831a2b3_57 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行与中小企业依法签订的合同", "以政府换届、领导人员更替等理由违约"⟩
theorem rule_319a5831a2b3_57 (e) :
    evaluate check_319a5831a2b3_57 e = .opposed ↔ Violated check_319a5831a2b3_57 e :=
  conflict_iff _ _
example : tests check_319a5831a2b3_57 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十一条（节选）　轨道交通工程竣工验收前，县级以上人民政府及其有关部门应当做好车站的接驳道路、停车场、雨污水管道等市政配套工程以及民用通信工程建设工作，并同步做好公共交通接驳、乘客进出站通道、站前广场等市政配套工程建设工作。
条件下的两项义务
-/
def check_aa3c24ee55fb_11 : Branch := ⟨.dd, "轨道交通工程竣工验收前", "县级以上人民政府及其有关部门", "做好车站的接驳道路、停车场、雨污水管道等市政配套工程以及民用通信工程建设工作", "同步做好公共交通接驳、乘客进出站通道、站前广场等市政配套工程建设工作"⟩
theorem rule_aa3c24ee55fb_11 (e) :
    evaluate check_aa3c24ee55fb_11 e = .opposed ↔ Violated check_aa3c24ee55fb_11 e :=
  conflict_iff _ _
example : tests check_aa3c24ee55fb_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十四条（节选）　参与海上搜救行动的港澳船舶、飞行器及救援人员、遇险人员需要办理出入境手续的，海事、海关、边检、空中交通管理、民用航空管理等有关单位应当提供便利；
分句条件义务
-/
def check_336f6937fc80_14 : Branch := ⟨.d, "参与海上搜救行动的港澳船舶、飞行器及救援人员、遇险人员需要办理出入境手续的", "海事、海关、边检、空中交通管理、民用航空管理等有关单位", "提供便利", ""⟩
theorem rule_336f6937fc80_14 (e) :
    evaluate check_336f6937fc80_14 e = .opposed ↔ Violated check_336f6937fc80_14 e :=
  conflict_iff _ _
example : tests check_336f6937fc80_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十条（节选）　未经举报人同意，不得把举报材料直接作为刑事诉讼证据，不得在新闻报道中公开举报人身份。
条件下的两项禁止
-/
def check_faca61ffbb45_10 : Branch := ⟨.bb, "未经举报人同意", "", "把举报材料直接作为刑事诉讼证据", "在新闻报道中公开举报人身份"⟩
theorem rule_faca61ffbb45_10 (e) :
    evaluate check_faca61ffbb45_10 e = .opposed ↔ Violated check_faca61ffbb45_10 e :=
  conflict_iff _ _
example : tests check_faca61ffbb45_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十五条（节选）　任何组织或者个人不得擅自改变居民住宅区体育设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_38b348623363_25 : Branch := ⟨.bb, "", "任何组织或者个人", "擅自改变居民住宅区体育设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_38b348623363_25 (e) :
    evaluate check_38b348623363_25 e = .opposed ↔ Violated check_38b348623363_25 e :=
  conflict_iff _ _
example : tests check_38b348623363_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十六条（节选）　老城区、已建成居住区无体育设施或者未达到规划建设指标要求的，应当在保障安全、合法利用的前提下，利用现有建设用地和闲置的厂房、仓库、商业设施等改造建设体育设施。
分句条件义务
-/
def check_38b348623363_26 : Branch := ⟨.d, "老城区、已建成居住区无体育设施或者未达到规划建设指标要求的", "", "在保障安全、合法利用的前提下，利用现有建设用地和闲置的厂房、仓库、商业设施等改造建设体育设施", ""⟩
theorem rule_38b348623363_26 (e) :
    evaluate check_38b348623363_26 e = .opposed ↔ Violated check_38b348623363_26 e :=
  conflict_iff _ _
example : tests check_38b348623363_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第十七条（节选）　任何单位和个人不得破坏公共文化设施设备和物品，不得影响他人正常使用。
两项禁止
-/
def check_984b277318d8_17 : Branch := ⟨.bb, "", "任何单位和个人", "破坏公共文化设施设备和物品", "影响他人正常使用"⟩
theorem rule_984b277318d8_17 (e) :
    evaluate check_984b277318d8_17 e = .opposed ↔ Violated check_984b277318d8_17 e :=
  conflict_iff _ _
example : tests check_984b277318d8_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十六条（节选）　公路监督检查人员依法在公路、建筑控制区、车辆停放场所、车辆所属单位等进行监督检查时，被检查的单位和个人应当配合检查，并为其提供方便。
条件下的两项义务
-/
def check_98c9515980b5_16 : Branch := ⟨.dd, "公路监督检查人员依法在公路、建筑控制区、车辆停放场所、车辆所属单位等进行监督检查时", "被检查的单位和个人", "配合检查", "为其提供方便"⟩
theorem rule_98c9515980b5_16 (e) :
    evaluate check_98c9515980b5_16 e = .opposed ↔ Violated check_98c9515980b5_16 e :=
  conflict_iff _ _
example : tests check_98c9515980b5_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十八条（节选）　超过公路或者公路桥梁限载标准确需行驶的，应当经公路管理机构按照有关规定批准，并按要求采取有效的防护措施。
条件下的两项义务
-/
def check_98c9515980b5_18 : Branch := ⟨.dd, "超过公路或者公路桥梁限载标准确需行驶的", "", "经公路管理机构按照有关规定批准", "按要求采取有效的防护措施"⟩
theorem rule_98c9515980b5_18 (e) :
    evaluate check_98c9515980b5_18 e = .opposed ↔ Violated check_98c9515980b5_18 e :=
  conflict_iff _ _
example : tests check_98c9515980b5_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十六条（节选）　公路竣工验收前，建设单位或者项目法人应当办理公路和公路用地土地使用权的登记，并按照规定取得不动产权属证书。
条件下的两项义务
-/
def check_98c9515980b5_26 : Branch := ⟨.dd, "公路竣工验收前", "建设单位或者项目法人", "办理公路和公路用地土地使用权的登记", "按照规定取得不动产权属证书"⟩
theorem rule_98c9515980b5_26 (e) :
    evaluate check_98c9515980b5_26 e = .opposed ↔ Violated check_98c9515980b5_26 e :=
  conflict_iff _ _
example : tests check_98c9515980b5_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十八条（节选）　因恶劣天气、自然灾害、工程施工等原因需关闭公路的，公路管理机构和公安部门应当提前发布通告，并采取措施疏导交通。
条件下的两项义务
-/
def check_98c9515980b5_28 : Branch := ⟨.dd, "因恶劣天气、自然灾害、工程施工等原因需关闭公路的", "公路管理机构和公安部门", "提前发布通告", "采取措施疏导交通"⟩
theorem rule_98c9515980b5_28 (e) :
    evaluate check_98c9515980b5_28 e = .opposed ↔ Violated check_98c9515980b5_28 e :=
  conflict_iff _ _
example : tests check_98c9515980b5_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四十六条（节选）　因未开足通道而造成在用通道平均五台以上车辆堵塞的，应当采取快速放行措施并开足通道。
分句条件义务
-/
def check_98c9515980b5_46 : Branch := ⟨.d, "因未开足通道而造成在用通道平均五台以上车辆堵塞的", "", "采取快速放行措施并开足通道", ""⟩
theorem rule_98c9515980b5_46 (e) :
    evaluate check_98c9515980b5_46 e = .opposed ↔ Violated check_98c9515980b5_46 e :=
  conflict_iff _ _
example : tests check_98c9515980b5_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十一条（节选）　养老机构设立老年病医院、康复医院、护理院、中医医院、安宁疗护机构等医疗卫生机构的，应当依法申请设立许可；
分句条件义务
-/
def check_5097f06455cc_41 : Branch := ⟨.d, "养老机构设立老年病医院、康复医院、护理院、中医医院、安宁疗护机构等医疗卫生机构的", "", "依法申请设立许可", ""⟩
theorem rule_5097f06455cc_41 (e) :
    evaluate check_5097f06455cc_41 e = .opposed ↔ Violated check_5097f06455cc_41 e :=
  conflict_iff _ _
example : tests check_5097f06455cc_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第十三条（节选）　集中式供水工程建设完工后，建设单位应当及时组织工程完工验收；
分句条件义务
-/
def check_941dbcbe1aaf_13 : Branch := ⟨.d, "集中式供水工程建设完工后", "建设单位", "及时组织工程完工验收", ""⟩
theorem rule_941dbcbe1aaf_13 (e) :
    evaluate check_941dbcbe1aaf_13 e = .opposed ↔ Violated check_941dbcbe1aaf_13 e :=
  conflict_iff _ _
example : tests check_941dbcbe1aaf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二十三条（节选）　不具备自检条件的，应当委托具有相关资质的机构进行检测。
分句条件义务
-/
def check_941dbcbe1aaf_23 : Branch := ⟨.d, "不具备自检条件的", "", "委托具有相关资质的机构进行检测", ""⟩
theorem rule_941dbcbe1aaf_23 (e) :
    evaluate check_941dbcbe1aaf_23 e = .opposed ↔ Violated check_941dbcbe1aaf_23 e :=
  conflict_iff _ _
example : tests check_941dbcbe1aaf_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二十五条（节选）　未经供水单位同意，任何单位和个人不得在农村供水工程连接取水设施设备，不得转供水、改变供水用途或者未经计量用水。
条件下的两项禁止
-/
def check_941dbcbe1aaf_25 : Branch := ⟨.bb, "未经供水单位同意", "任何单位和个人", "在农村供水工程连接取水设施设备", "转供水、改变供水用途或者未经计量用水"⟩
theorem rule_941dbcbe1aaf_25 (e) :
    evaluate check_941dbcbe1aaf_25 e = .opposed ↔ Violated check_941dbcbe1aaf_25 e :=
  conflict_iff _ _
example : tests check_941dbcbe1aaf_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十七条（节选）　任何单位和个人不得擅自占用、挖掘、损坏农村公路，不得在农村公路建筑控制区内新建、扩建建筑物和构筑物。
两项禁止
-/
def check_03304b9e1c24_37 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用、挖掘、损坏农村公路", "在农村公路建筑控制区内新建、扩建建筑物和构筑物"⟩
theorem rule_03304b9e1c24_37 (e) :
    evaluate check_03304b9e1c24_37 e = .opposed ↔ Violated check_03304b9e1c24_37 e :=
  conflict_iff _ _
example : tests check_03304b9e1c24_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十六条（节选）　采取转让方式流转的，应当经发包方同意；
分句条件义务
-/
def check_4726bd58a5b3_26 : Branch := ⟨.d, "采取转让方式流转的", "", "经发包方同意", ""⟩
theorem rule_4726bd58a5b3_26 (e) :
    evaluate check_4726bd58a5b3_26 e = .opposed ↔ Violated check_4726bd58a5b3_26 e :=
  conflict_iff _ _
example : tests check_4726bd58a5b3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第三十条（节选）　不具备无害化处理能力的，应当委托有处理能力的单位处理。
分句条件义务
-/
def check_6697d04bee62_30 : Branch := ⟨.d, "不具备无害化处理能力的", "", "委托有处理能力的单位处理", ""⟩
theorem rule_6697d04bee62_30 (e) :
    evaluate check_6697d04bee62_30 e = .opposed ↔ Violated check_6697d04bee62_30 e :=
  conflict_iff _ _
example : tests check_6697d04bee62_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第六条（节选）　接到工会关于用人单位劳动保障违法行为的报告后，应当按照有关法律、法规的规定及时处理，并将处理结果告知工会。
条件下的两项义务
-/
def check_65bb8addd3c0_6 : Branch := ⟨.dd, "接到工会关于用人单位劳动保障违法行为的报告后", "", "按照有关法律、法规的规定及时处理", "将处理结果告知工会"⟩
theorem rule_65bb8addd3c0_6 (e) :
    evaluate check_65bb8addd3c0_6 e = .opposed ↔ Violated check_65bb8addd3c0_6 e :=
  conflict_iff _ _
example : tests check_65bb8addd3c0_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十四条（节选）　人力资源社会保障行政部门对违反劳动保障法律、法规或者规章的行为作出行政处罚或者行政处理决定前，应当听取用人单位的陈述、申辩；
分句条件义务
-/
def check_65bb8addd3c0_24 : Branch := ⟨.d, "人力资源社会保障行政部门对违反劳动保障法律、法规或者规章的行为作出行政处罚或者行政处理决定前", "", "听取用人单位的陈述、申辩", ""⟩
theorem rule_65bb8addd3c0_24 (e) :
    evaluate check_65bb8addd3c0_24 e = .opposed ↔ Violated check_65bb8addd3c0_24 e :=
  conflict_iff _ _
example : tests check_65bb8addd3c0_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十九条（节选）　县、乡镇、农村和个体医疗卫生机构应当按照就近的原则将医疗废物交由医疗废物集中处置单位处置，不得擅自进行处理。
义务与禁止
-/
def check_2ea226a6781a_29 : Branch := ⟨.db, "", "县、乡镇、农村和个体医疗卫生机构", "按照就近的原则将医疗废物交由医疗废物集中处置单位处置", "擅自进行处理"⟩
theorem rule_2ea226a6781a_29 (e) :
    evaluate check_2ea226a6781a_29 e = .opposed ↔ Violated check_2ea226a6781a_29 e :=
  conflict_iff _ _
example : tests check_2ea226a6781a_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第三条（节选）　任何单位和个人不得摊派或者变相摊派，不得以捐赠为名从事营利活动。
两项禁止
-/
def check_6653551a691d_3 : Branch := ⟨.bb, "", "任何单位和个人", "摊派或者变相摊派", "以捐赠为名从事营利活动"⟩
theorem rule_6653551a691d_3 (e) :
    evaluate check_6653551a691d_3 e = .opposed ↔ Violated check_6653551a691d_3 e :=
  conflict_iff _ _
example : tests check_6653551a691d_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十条（节选）　改变现有使用功能的，应当符合现行标准和规范。
分句条件义务
-/
def check_4d2c208bd80d_30 : Branch := ⟨.d, "改变现有使用功能的", "", "符合现行标准和规范", ""⟩
theorem rule_4d2c208bd80d_30 (e) :
    evaluate check_4d2c208bd80d_30 e = .opposed ↔ Violated check_4d2c208bd80d_30 e :=
  conflict_iff _ _
example : tests check_4d2c208bd80d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十三条（节选）　任何单位和个人不得违法建造、改装船舶，不得驾驶无船名船号、无船舶证书、无船籍港的船舶在内海、领海、界河以及内河通航水域航行、停泊。
两项禁止
-/
def check_88046a98248f_13 : Branch := ⟨.bb, "", "任何单位和个人", "违法建造、改装船舶", "驾驶无船名船号、无船舶证书、无船籍港的船舶在内海、领海、界河以及内河通航水域航行、停泊"⟩
theorem rule_88046a98248f_13 (e) :
    evaluate check_88046a98248f_13 e = .opposed ↔ Violated check_88046a98248f_13 e :=
  conflict_iff _ _
example : tests check_88046a98248f_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第二十八条（节选）　收到鉴定材料后，应当核对并记录鉴定材料的名称、种类、数量、性状、保存状况、收到时间等，并向委托人出具材料交接凭证。
条件下的两项义务
-/
def check_30a0141263f9_28 : Branch := ⟨.dd, "收到鉴定材料后", "", "核对并记录鉴定材料的名称、种类、数量、性状、保存状况、收到时间等", "向委托人出具材料交接凭证"⟩
theorem rule_30a0141263f9_28 (e) :
    evaluate check_30a0141263f9_28 e = .opposed ↔ Violated check_30a0141263f9_28 e :=
  conflict_iff _ _
example : tests check_30a0141263f9_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十七条（节选）　人民法院通知司法鉴定人出庭作证的，应当依法在开庭三日前将通知书送达司法鉴定机构，并给予司法鉴定人必要的在途时间。
条件下的两项义务
-/
def check_30a0141263f9_47 : Branch := ⟨.dd, "人民法院通知司法鉴定人出庭作证的", "", "依法在开庭三日前将通知书送达司法鉴定机构", "给予司法鉴定人必要的在途时间"⟩
theorem rule_30a0141263f9_47 (e) :
    evaluate check_30a0141263f9_47 e = .opposed ↔ Violated check_30a0141263f9_47 e :=
  conflict_iff _ _
example : tests check_30a0141263f9_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第十五条（节选）　属分别办理的，应当明确各承办单位办理的内容；
分句条件义务
-/
def check_80a74871a5b7_15 : Branch := ⟨.d, "属分别办理的", "", "明确各承办单位办理的内容", ""⟩
theorem rule_80a74871a5b7_15 (e) :
    evaluate check_80a74871a5b7_15 e = .opposed ↔ Violated check_80a74871a5b7_15 e :=
  conflict_iff _ _
example : tests check_80a74871a5b7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十九条（节选）　承办单位属人民政府有关部门的，应当同时报送本级人民政府办公厅（室）。
分句条件义务
-/
def check_80a74871a5b7_29 : Branch := ⟨.d, "承办单位属人民政府有关部门的", "", "同时报送本级人民政府办公厅（室）", ""⟩
theorem rule_80a74871a5b7_29 (e) :
    evaluate check_80a74871a5b7_29 e = .opposed ↔ Violated check_80a74871a5b7_29 e :=
  conflict_iff _ _
example : tests check_80a74871a5b7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十五条（节选）　对需要进一步跟踪落实的，应当继续跟踪督办。
分句条件义务
-/
def check_80a74871a5b7_35 : Branch := ⟨.d, "对需要进一步跟踪落实的", "", "继续跟踪督办", ""⟩
theorem rule_80a74871a5b7_35 (e) :
    evaluate check_80a74871a5b7_35 e = .opposed ↔ Violated check_80a74871a5b7_35 e :=
  conflict_iff _ _
example : tests check_80a74871a5b7_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十六条（节选）　人民政府、监察委员会、人民法院、人民检察院在向本级人民代表大会常务委员会或者乡镇人民代表大会主席团报告代表建议、批评和意见办理情况时，应当一并报告重点办理工作情况；
分句条件义务
-/
def check_80a74871a5b7_36 : Branch := ⟨.d, "人民政府、监察委员会、人民法院、人民检察院在向本级人民代表大会常务委员会或者乡镇人民代表大会主席团报告代表建议、批评和意见办理情况时", "", "一并报告重点办理工作情况", ""⟩
theorem rule_80a74871a5b7_36 (e) :
    evaluate check_80a74871a5b7_36 e = .opposed ↔ Violated check_80a74871a5b7_36 e :=
  conflict_iff _ _
example : tests check_80a74871a5b7_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十二条（节选）　已经列入代表候选人名单的，选举委员会应当将其从名单中除名。
分句条件义务
-/
def check_de57a38d7235_32 : Branch := ⟨.d, "已经列入代表候选人名单的", "选举委员会", "将其从名单中除名", ""⟩
theorem rule_de57a38d7235_32 (e) :
    evaluate check_de57a38d7235_32 e = .opposed ↔ Violated check_de57a38d7235_32 e :=
  conflict_iff _ _
example : tests check_de57a38d7235_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十七条（节选）　另行选举不足额的地方国家机关领导人员时，应当依照地方组织法和本实施细则的有关规定，实行差额选举。
分句条件义务
-/
def check_de57a38d7235_47 : Branch := ⟨.d, "另行选举不足额的地方国家机关领导人员时", "", "依照地方组织法和本实施细则的有关规定，实行差额选举", ""⟩
theorem rule_de57a38d7235_47 (e) :
    evaluate check_de57a38d7235_47 e = .opposed ↔ Violated check_de57a38d7235_47 e :=
  conflict_iff _ _
example : tests check_de57a38d7235_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十六条（节选）　在人民代表大会闭会期间，必须经常务委员会组成人员的过半数通过。
分句条件义务
-/
def check_de57a38d7235_56 : Branch := ⟨.d, "在人民代表大会闭会期间", "", "经常务委员会组成人员的过半数通过", ""⟩
theorem rule_de57a38d7235_56 (e) :
    evaluate check_de57a38d7235_56 e = .opposed ↔ Violated check_de57a38d7235_56 e :=
  conflict_iff _ _
example : tests check_de57a38d7235_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十三条（节选）　市场开办者、市场服务管理机构应当严格按照市场布局设计图设立档铺，不得随意摆摊设点。
义务与禁止
-/
def check_a240eddbb710_13 : Branch := ⟨.db, "", "市场开办者、市场服务管理机构", "严格按照市场布局设计图设立档铺", "随意摆摊设点"⟩
theorem rule_a240eddbb710_13 (e) :
    evaluate check_a240eddbb710_13 e = .opposed ↔ Violated check_a240eddbb710_13 e :=
  conflict_iff _ _
example : tests check_a240eddbb710_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十四条（节选）　发现不符合质量安全标准的，应当要求销售者立即停止销售，并向相关主管部门报告；
条件下的两项义务
-/
def check_a240eddbb710_14 : Branch := ⟨.dd, "发现不符合质量安全标准的", "", "要求销售者立即停止销售", "向相关主管部门报告"⟩
theorem rule_a240eddbb710_14 (e) :
    evaluate check_a240eddbb710_14 e = .opposed ↔ Violated check_a240eddbb710_14 e :=
  conflict_iff _ _
example : tests check_a240eddbb710_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十六条（节选）　所经营商品实行经营许可证制度的，应当同时悬挂相应的许可经营证明文件。
分句条件义务
-/
def check_a240eddbb710_16 : Branch := ⟨.d, "所经营商品实行经营许可证制度的", "", "同时悬挂相应的许可经营证明文件", ""⟩
theorem rule_a240eddbb710_16 (e) :
    evaluate check_a240eddbb710_16 e = .opposed ↔ Violated check_a240eddbb710_16 e :=
  conflict_iff _ _
example : tests check_a240eddbb710_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十条（节选）　对预售的商品房项目的结构型式、户型、使用功能、使用面积和合同约定的其他事项的设计进行变更时，应当征得相关的预购人同意；
分句条件义务
-/
def check_104061040fa4_10 : Branch := ⟨.d, "对预售的商品房项目的结构型式、户型、使用功能、使用面积和合同约定的其他事项的设计进行变更时", "", "征得相关的预购人同意", ""⟩
theorem rule_104061040fa4_10 (e) :
    evaluate check_104061040fa4_10 e = .opposed ↔ Violated check_104061040fa4_10 e :=
  conflict_iff _ _
example : tests check_104061040fa4_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十三条（节选）　预售人收取定金前，应当向预购人提供商品房预购销合同草案。
分句条件义务
-/
def check_104061040fa4_23 : Branch := ⟨.d, "预售人收取定金前", "", "向预购人提供商品房预购销合同草案", ""⟩
theorem rule_104061040fa4_23 (e) :
    evaluate check_104061040fa4_23 e = .opposed ↔ Violated check_104061040fa4_23 e :=
  conflict_iff _ _
example : tests check_104061040fa4_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十二条（节选）　不能自行利用或者处置的，应当交由符合环境保护要求的企业利用或者处置。
分句条件义务
-/
def check_1a1749b365d1_22 : Branch := ⟨.d, "不能自行利用或者处置的", "", "交由符合环境保护要求的企业利用或者处置", ""⟩
theorem rule_1a1749b365d1_22 (e) :
    evaluate check_1a1749b365d1_22 e = .opposed ↔ Violated check_1a1749b365d1_22 e :=
  conflict_iff _ _
example : tests check_1a1749b365d1_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十三条（节选）　不能自行利用或者处置的，应当委托具备相应能力的企业事业单位或者其他生产经营者进行利用或者处置。
分句条件义务
-/
def check_1a1749b365d1_23 : Branch := ⟨.d, "不能自行利用或者处置的", "", "委托具备相应能力的企业事业单位或者其他生产经营者进行利用或者处置", ""⟩
theorem rule_1a1749b365d1_23 (e) :
    evaluate check_1a1749b365d1_23 e = .opposed ↔ Violated check_1a1749b365d1_23 e :=
  conflict_iff _ _
example : tests check_1a1749b365d1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十八条（节选）　确需占用耕地的，应当采取措施防止破坏耕地耕作层；
分句条件义务
-/
def check_1495b88b4382_18 : Branch := ⟨.d, "确需占用耕地的", "", "采取措施防止破坏耕地耕作层", ""⟩
theorem rule_1495b88b4382_18 (e) :
    evaluate check_1495b88b4382_18 e = .opposed ↔ Violated check_1495b88b4382_18 e :=
  conflict_iff _ _
example : tests check_1495b88b4382_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十六条（节选）　使用国有土地的，应当与有关自然资源主管部门签订临时使用土地合同；
分句条件义务
-/
def check_1495b88b4382_46 : Branch := ⟨.d, "使用国有土地的", "", "与有关自然资源主管部门签订临时使用土地合同", ""⟩
theorem rule_1495b88b4382_46 (e) :
    evaluate check_1495b88b4382_46 e = .opposed ↔ Violated check_1495b88b4382_46 e :=
  conflict_iff _ _
example : tests check_1495b88b4382_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十九条（节选）　承担地方志工作任务的国家机关、社会团体、企业事业组织应当按照资料年报制度报送资料，不得无故拖延。
义务与禁止
-/
def check_86e00acbdc40_19 : Branch := ⟨.db, "", "承担地方志工作任务的国家机关、社会团体、企业事业组织", "按照资料年报制度报送资料", "无故拖延"⟩
theorem rule_86e00acbdc40_19 (e) :
    evaluate check_86e00acbdc40_19 e = .opposed ↔ Violated check_86e00acbdc40_19 e :=
  conflict_iff _ _
example : tests check_86e00acbdc40_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十八条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可；
分句条件义务
-/
def check_af315c3996bd_28 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划许可", ""⟩
theorem rule_af315c3996bd_28 (e) :
    evaluate check_af315c3996bd_28 e = .opposed ↔ Violated check_af315c3996bd_28 e :=
  conflict_iff _ _
example : tests check_af315c3996bd_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五十四条（节选）　保护名录报送核定前，城市、县人民政府城乡规划主管部门应当会同同级文物主管部门征求有关部门、公众、建筑物所有人和其他利害关系人的意见，并进行专家论证。
条件下的两项义务
-/
def check_af315c3996bd_54 : Branch := ⟨.dd, "保护名录报送核定前", "城市、县人民政府城乡规划主管部门", "会同同级文物主管部门征求有关部门、公众、建筑物所有人和其他利害关系人的意见", "进行专家论证"⟩
theorem rule_af315c3996bd_54 (e) :
    evaluate check_af315c3996bd_54 e = .opposed ↔ Violated check_af315c3996bd_54 e :=
  conflict_iff _ _
example : tests check_af315c3996bd_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第七十五条（节选）　属于本部门职责范围的，应当及时进行核实、处理，并答复已知举报人；
条件下的两项义务
-/
def check_af315c3996bd_75 : Branch := ⟨.dd, "属于本部门职责范围的", "", "及时进行核实、处理", "答复已知举报人"⟩
theorem rule_af315c3996bd_75 (e) :
    evaluate check_af315c3996bd_75 e = .opposed ↔ Violated check_af315c3996bd_75 e :=
  conflict_iff _ _
example : tests check_af315c3996bd_75 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十条（节选）　确需变更的，应当按照原审批程序报批并备案。
分句条件义务
-/
def check_1048d414593e_10 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批并备案", ""⟩
theorem rule_1048d414593e_10 (e) :
    evaluate check_1048d414593e_10 e = .opposed ↔ Violated check_1048d414593e_10 e :=
  conflict_iff _ _
example : tests check_1048d414593e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十七条（节选）　城市绿化工程竣工后，建设单位应当及时组织验收，并通知项目所在地城市绿化主管部门；
条件下的两项义务
-/
def check_1048d414593e_17 : Branch := ⟨.dd, "城市绿化工程竣工后", "建设单位", "及时组织验收", "通知项目所在地城市绿化主管部门"⟩
theorem rule_1048d414593e_17 (e) :
    evaluate check_1048d414593e_17 e = .opposed ↔ Violated check_1048d414593e_17 e :=
  conflict_iff _ _
example : tests check_1048d414593e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十五条（节选）　无法避免的，应当在立项或者规划许可阶段、初步设计阶段相关文件中编制树木保护专章。
分句条件义务
-/
def check_1048d414593e_25 : Branch := ⟨.d, "无法避免的", "", "在立项或者规划许可阶段、初步设计阶段相关文件中编制树木保护专章", ""⟩
theorem rule_1048d414593e_25 (e) :
    evaluate check_1048d414593e_25 e = .opposed ↔ Violated check_1048d414593e_25 e :=
  conflict_iff _ _
example : tests check_1048d414593e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十七条（节选）　属于改变城市绿地使用性质的，应当依法报城市绿化主管部门审批。
分句条件义务
-/
def check_1048d414593e_27 : Branch := ⟨.d, "属于改变城市绿地使用性质的", "", "依法报城市绿化主管部门审批", ""⟩
theorem rule_1048d414593e_27 (e) :
    evaluate check_1048d414593e_27 e = .opposed ↔ Violated check_1048d414593e_27 e :=
  conflict_iff _ _
example : tests check_1048d414593e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第八条（节选）　被征收人居住在境外的，应当自收到通知之日起六个月内，与房屋征收部门签订补偿安置协议。
分句条件义务
-/
def check_f3b68abb5c63_8 : Branch := ⟨.d, "被征收人居住在境外的", "", "自收到通知之日起六个月内，与房屋征收部门签订补偿安置协议", ""⟩
theorem rule_f3b68abb5c63_8 (e) :
    evaluate check_f3b68abb5c63_8 e = .opposed ↔ Violated check_f3b68abb5c63_8 e :=
  conflict_iff _ _
example : tests check_f3b68abb5c63_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十四条（节选）　违约的，应当支付违约金。
分句条件义务
-/
def check_82befb60cb79_14 : Branch := ⟨.d, "违约的", "", "支付违约金", ""⟩
theorem rule_82befb60cb79_14 (e) :
    evaluate check_82befb60cb79_14 e = .opposed ↔ Violated check_82befb60cb79_14 e :=
  conflict_iff _ _
example : tests check_82befb60cb79_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第五条（节选）　各级人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的一项内容，明确基本农田保护的数量指标、质量要求和布局安排。
分句条件义务
-/
def check_7d307a6cf9f1_5 : Branch := ⟨.d, "各级人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的一项内容，明确基本农田保护的数量指标、质量要求和布局安排", ""⟩
theorem rule_7d307a6cf9f1_5 (e) :
    evaluate check_7d307a6cf9f1_5 e = .opposed ↔ Violated check_7d307a6cf9f1_5 e :=
  conflict_iff _ _
example : tests check_7d307a6cf9f1_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十条（节选）　地级以上市、县级人民政府每年在向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_2365ca7868c5_10 : Branch := ⟨.dd, "地级以上市、县级人民政府每年在向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_2365ca7868c5_10 (e) :
    evaluate check_2365ca7868c5_10 e = .opposed ↔ Violated check_2365ca7868c5_10 e :=
  conflict_iff _ _
example : tests check_2365ca7868c5_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十九条（节选）　车载排放诊断系统报警的，机动车所有人或者使用人应当及时送检；
分句条件义务
-/
def check_2365ca7868c5_39 : Branch := ⟨.d, "车载排放诊断系统报警的", "机动车所有人或者使用人", "及时送检", ""⟩
theorem rule_2365ca7868c5_39 (e) :
    evaluate check_2365ca7868c5_39 e = .opposed ↔ Violated check_2365ca7868c5_39 e :=
  conflict_iff _ _
example : tests check_2365ca7868c5_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十一条（节选）　对未按照扬尘污染防治措施施工的，应当要求施工单位立即改正，并及时报告建设单位。
条件下的两项义务
-/
def check_2365ca7868c5_51 : Branch := ⟨.dd, "对未按照扬尘污染防治措施施工的", "", "要求施工单位立即改正", "及时报告建设单位"⟩
theorem rule_2365ca7868c5_51 (e) :
    evaluate check_2365ca7868c5_51 e = .opposed ↔ Violated check_2365ca7868c5_51 e :=
  conflict_iff _ _
example : tests check_2365ca7868c5_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十八条（节选）　已设立餐饮场所的商住综合楼和用于餐饮服务的建筑物未配套设立专用烟道的，应当加装专用烟道；
分句条件义务
-/
def check_2365ca7868c5_58 : Branch := ⟨.d, "已设立餐饮场所的商住综合楼和用于餐饮服务的建筑物未配套设立专用烟道的", "", "加装专用烟道", ""⟩
theorem rule_2365ca7868c5_58 (e) :
    evaluate check_2365ca7868c5_58 e = .opposed ↔ Violated check_2365ca7868c5_58 e :=
  conflict_iff _ _
example : tests check_2365ca7868c5_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第三十八条（节选）　有条件的，公安机关交通管理部门应当会同教育、交通运输等部门设置临时接送学生车辆的停车点；
分句条件义务
-/
def check_1f6be3fb7d81_38 : Branch := ⟨.d, "有条件的", "公安机关交通管理部门", "会同教育、交通运输等部门设置临时接送学生车辆的停车点", ""⟩
theorem rule_1f6be3fb7d81_38 (e) :
    evaluate check_1f6be3fb7d81_38 e = .opposed ↔ Violated check_1f6be3fb7d81_38 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十三条（节选）　发现危及或者可能危及师生身心健康的，应当及时处理，并告知学校采取相应的防护措施。
条件下的两项义务
-/
def check_1f6be3fb7d81_43 : Branch := ⟨.dd, "发现危及或者可能危及师生身心健康的", "", "及时处理", "告知学校采取相应的防护措施"⟩
theorem rule_1f6be3fb7d81_43 (e) :
    evaluate check_1f6be3fb7d81_43 e = .opposed ↔ Violated check_1f6be3fb7d81_43 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十九条（节选）　学校和实习单位应当保障实习学生的合法权益，不得安排学生到影响其人身安全、身心健康的场所和岗位实习。
义务与禁止
-/
def check_1f6be3fb7d81_49 : Branch := ⟨.db, "", "学校和实习单位", "保障实习学生的合法权益", "安排学生到影响其人身安全、身心健康的场所和岗位实习"⟩
theorem rule_1f6be3fb7d81_49 (e) :
    evaluate check_1f6be3fb7d81_49 e = .opposed ↔ Violated check_1f6be3fb7d81_49 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十七条（节选）　情节严重的，应当给予纪律处分。
分句条件义务
-/
def check_1f6be3fb7d81_57 : Branch := ⟨.d, "情节严重的", "", "给予纪律处分", ""⟩
theorem rule_1f6be3fb7d81_57 (e) :
    evaluate check_1f6be3fb7d81_57 e = .opposed ↔ Violated check_1f6be3fb7d81_57 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十八条（节选）　涉嫌违法犯罪的，应当及时报告公安机关。
分句条件义务
-/
def check_1f6be3fb7d81_58 : Branch := ⟨.d, "涉嫌违法犯罪的", "", "及时报告公安机关", ""⟩
theorem rule_1f6be3fb7d81_58 (e) :
    evaluate check_1f6be3fb7d81_58 e = .opposed ↔ Violated check_1f6be3fb7d81_58 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十一条（节选）　灾害预警信号发布后，学校应当按照有关规定启动应急预案，做好应急工作。
分句条件义务
-/
def check_1f6be3fb7d81_61 : Branch := ⟨.d, "灾害预警信号发布后", "学校", "按照有关规定启动应急预案，做好应急工作", ""⟩
theorem rule_1f6be3fb7d81_61 (e) :
    evaluate check_1f6be3fb7d81_61 e = .opposed ↔ Violated check_1f6be3fb7d81_61 e :=
  conflict_iff _ _
example : tests check_1f6be3fb7d81_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_64a6d65d61f0_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_64a6d65d61f0_3 (e) :
    evaluate check_64a6d65d61f0_3 e = .opposed ↔ Violated check_64a6d65d61f0_3 e :=
  conflict_iff _ _
example : tests check_64a6d65d61f0_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十七条（节选）　任何组织或者个人不得邀请或者协助境外组织或者个人在本省举办宗教培训班，不得接受境外的宗教津贴和传教经费。
两项禁止
-/
def check_64a6d65d61f0_37 : Branch := ⟨.bb, "", "任何组织或者个人", "邀请或者协助境外组织或者个人在本省举办宗教培训班", "接受境外的宗教津贴和传教经费"⟩
theorem rule_64a6d65d61f0_37 (e) :
    evaluate check_64a6d65d61f0_37 e = .opposed ↔ Violated check_64a6d65d61f0_37 e :=
  conflict_iff _ _
example : tests check_64a6d65d61f0_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十条（节选）　当事人书面申请调解的，应当填写人民调解申请书；
分句条件义务
-/
def check_7bba3c8420ee_30 : Branch := ⟨.d, "当事人书面申请调解的", "", "填写人民调解申请书", ""⟩
theorem rule_7bba3c8420ee_30 (e) :
    evaluate check_7bba3c8420ee_30 e = .opposed ↔ Violated check_7bba3c8420ee_30 e :=
  conflict_iff _ _
example : tests check_7bba3c8420ee_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十三条（节选）　纠纷一方当事人人数为十人以上的，应当推选五名以下当事人作为代表人参加调解，并确定一名主要代表人。
条件下的两项义务
-/
def check_7bba3c8420ee_33 : Branch := ⟨.dd, "纠纷一方当事人人数为十人以上的", "", "推选五名以下当事人作为代表人参加调解", "确定一名主要代表人"⟩
theorem rule_7bba3c8420ee_33 (e) :
    evaluate check_7bba3c8420ee_33 e = .opposed ↔ Violated check_7bba3c8420ee_33 e :=
  conflict_iff _ _
example : tests check_7bba3c8420ee_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_50cc24033005_13 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_50cc24033005_13 (e) :
    evaluate check_50cc24033005_13 e = .opposed ↔ Violated check_50cc24033005_13 e :=
  conflict_iff _ _
example : tests check_50cc24033005_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十条（节选）　涉及面广、处理难度大的，应当自交办之日起六个月内向代表反馈。
分句条件义务
-/
def check_50cc24033005_20 : Branch := ⟨.d, "涉及面广、处理难度大的", "", "自交办之日起六个月内向代表反馈", ""⟩
theorem rule_50cc24033005_20 (e) :
    evaluate check_50cc24033005_20 e = .opposed ↔ Violated check_50cc24033005_20 e :=
  conflict_iff _ _
example : tests check_50cc24033005_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十二条（节选）　进行有奖销售的经营者应当向公众告知所设奖品的种类、中奖概率、奖金额以及兑奖时间、地点和方式等有关事项，不得对该事项作虚假的表示。
义务与禁止
-/
def check_1cd413525f61_12 : Branch := ⟨.db, "", "进行有奖销售的经营者", "向公众告知所设奖品的种类、中奖概率、奖金额以及兑奖时间、地点和方式等有关事项", "对该事项作虚假的表示"⟩
theorem rule_1cd413525f61_12 (e) :
    evaluate check_1cd413525f61_12 e = .opposed ↔ Violated check_1cd413525f61_12 e :=
  conflict_iff _ _
example : tests check_1cd413525f61_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十九条（节选）　监督检查人员在监督检查不正当竞争行为时，应当出示检查证件；
分句条件义务
-/
def check_1cd413525f61_19 : Branch := ⟨.d, "监督检查人员在监督检查不正当竞争行为时", "", "出示检查证件", ""⟩
theorem rule_1cd413525f61_19 (e) :
    evaluate check_1cd413525f61_19 e = .opposed ↔ Violated check_1cd413525f61_19 e :=
  conflict_iff _ _
example : tests check_1cd413525f61_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十四条（节选）　对属于刑事自诉案件的，应当告知受害人及其法定代理人、近亲属直接向人民法院起诉，并依法配合提供案件材料和有关证据。
条件下的两项义务
-/
def check_ba712d508c39_24 : Branch := ⟨.dd, "对属于刑事自诉案件的", "", "告知受害人及其法定代理人、近亲属直接向人民法院起诉", "依法配合提供案件材料和有关证据"⟩
theorem rule_ba712d508c39_24 (e) :
    evaluate check_ba712d508c39_24 e = .opposed ↔ Violated check_ba712d508c39_24 e :=
  conflict_iff _ _
example : tests check_ba712d508c39_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十三条（节选）　企业制定内部规章制度涉及女职工权益事项时，应当听取本单位工会女职工委员会、工会女职工委员或者女职工代表的意见。
分句条件义务
-/
def check_085a7ebd5578_13 : Branch := ⟨.d, "企业制定内部规章制度涉及女职工权益事项时", "", "听取本单位工会女职工委员会、工会女职工委员或者女职工代表的意见", ""⟩
theorem rule_085a7ebd5578_13 (e) :
    evaluate check_085a7ebd5578_13 e = .opposed ↔ Violated check_085a7ebd5578_13 e :=
  conflict_iff _ _
example : tests check_085a7ebd5578_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十九条（节选）　相关单位和人员应当对遭受性侵害、性骚扰的妇女的隐私和个人信息保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_085a7ebd5578_19 : Branch := ⟨.db, "", "相关单位和人员", "对遭受性侵害、性骚扰的妇女的隐私和个人信息保密", "泄露或者向他人非法提供"⟩
theorem rule_085a7ebd5578_19 (e) :
    evaluate check_085a7ebd5578_19 e = .opposed ↔ Violated check_085a7ebd5578_19 e :=
  conflict_iff _ _
example : tests check_085a7ebd5578_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十条（节选）　发现违法犯罪行为的，应当及时向公安机关报告，并配合公安机关查处。
条件下的两项义务
-/
def check_085a7ebd5578_20 : Branch := ⟨.dd, "发现违法犯罪行为的", "", "及时向公安机关报告", "配合公安机关查处"⟩
theorem rule_085a7ebd5578_20 (e) :
    evaluate check_085a7ebd5578_20 e = .opposed ↔ Violated check_085a7ebd5578_20 e :=
  conflict_iff _ _
example : tests check_085a7ebd5578_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十七条（节选）　各级人民政府在规划和建设基础设施、开展城市更新、推进新城等重点区域建设时，应当按照相关标准设计和配置育婴室、女性厕位等公共设施，推动在人流集中的场所设计、配置女性厕位与男性厕位比例不小于2∶1。
分句条件义务
-/
def check_085a7ebd5578_27 : Branch := ⟨.d, "各级人民政府在规划和建设基础设施、开展城市更新、推进新城等重点区域建设时", "", "按照相关标准设计和配置育婴室、女性厕位等公共设施，推动在人流集中的场所设计、配置女性厕位与男性厕位比例不小于2∶1", ""⟩
theorem rule_085a7ebd5578_27 (e) :
    evaluate check_085a7ebd5578_27 e = .opposed ↔ Violated check_085a7ebd5578_27 e :=
  conflict_iff _ _
example : tests check_085a7ebd5578_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第三十二条（节选）　劳动者申请办理失业登记时，应当如实填写失业登记申请表，并提供本人身份证件和证明原身份的有关证明；
条件下的两项义务
-/
def check_2445601d2c54_32 : Branch := ⟨.dd, "劳动者申请办理失业登记时", "", "如实填写失业登记申请表", "提供本人身份证件和证明原身份的有关证明"⟩
theorem rule_2445601d2c54_32 (e) :
    evaluate check_2445601d2c54_32 e = .opposed ↔ Violated check_2445601d2c54_32 e :=
  conflict_iff _ _
example : tests check_2445601d2c54_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二条（节选）　任何单位和个人不得以职工户籍、就业期限、就业形式等为理由，也不得以变更或者解除劳动合同、降低工资、不缴纳社会保险费等手段阻挠、限制职工依法参加和组织工会。
两项禁止
-/
def check_9aa041a76dfb_2 : Branch := ⟨.bb, "", "任何单位和个人", "以职工户籍、就业期限、就业形式等为理由", "以变更或者解除劳动合同、降低工资、不缴纳社会保险费等手段阻挠、限制职工依法参加和组织工会"⟩
theorem rule_9aa041a76dfb_2 (e) :
    evaluate check_9aa041a76dfb_2 e = .opposed ↔ Violated check_9aa041a76dfb_2 e :=
  conflict_iff _ _
example : tests check_9aa041a76dfb_2 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十条（节选）　研究涉及女职工保护事项时，应当有女职工代表参加。
分句条件义务
-/
def check_9aa041a76dfb_30 : Branch := ⟨.d, "研究涉及女职工保护事项时", "", "有女职工代表参加", ""⟩
theorem rule_9aa041a76dfb_30 (e) :
    evaluate check_9aa041a76dfb_30 e = .opposed ↔ Violated check_9aa041a76dfb_30 e :=
  conflict_iff _ _
example : tests check_9aa041a76dfb_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十七条（节选）　任何组织和个人不得侵占、挪用工会所属企业、事业单位的财产，不得干涉其合法的生产经营活动。
两项禁止
-/
def check_9aa041a76dfb_37 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、挪用工会所属企业、事业单位的财产", "干涉其合法的生产经营活动"⟩
theorem rule_9aa041a76dfb_37 (e) :
    evaluate check_9aa041a76dfb_37 e = .opposed ↔ Violated check_9aa041a76dfb_37 e :=
  conflict_iff _ _
example : tests check_9aa041a76dfb_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十二条（节选）　会见时，办案机关不得派员在场，不得通过任何方式监听。
条件下的两项禁止
-/
def check_3f7309f9e04f_22 : Branch := ⟨.bb, "会见时", "办案机关", "派员在场", "通过任何方式监听"⟩
theorem rule_3f7309f9e04f_22 (e) :
    evaluate check_3f7309f9e04f_22 e = .opposed ↔ Violated check_3f7309f9e04f_22 e :=
  conflict_iff _ _
example : tests check_3f7309f9e04f_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十五条（节选）　需要变更委托事项、权限的，应当征得委托人的同意和授权。
分句条件义务
-/
def check_3f7309f9e04f_45 : Branch := ⟨.d, "需要变更委托事项、权限的", "", "征得委托人的同意和授权", ""⟩
theorem rule_3f7309f9e04f_45 (e) :
    evaluate check_3f7309f9e04f_45 e = .opposed ↔ Violated check_3f7309f9e04f_45 e :=
  conflict_iff _ _
example : tests check_3f7309f9e04f_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第六条（节选）　任何单位和个人不得以任何方式指定招标投标交易平台，不得因招标投标交易平台建设主体、所处行业、地区、所有制的不同而对其限制、歧视。
两项禁止
-/
def check_5a53884468f0_6 : Branch := ⟨.bb, "", "任何单位和个人", "以任何方式指定招标投标交易平台", "因招标投标交易平台建设主体、所处行业、地区、所有制的不同而对其限制、歧视"⟩
theorem rule_5a53884468f0_6 (e) :
    evaluate check_5a53884468f0_6 e = .opposed ↔ Violated check_5a53884468f0_6 e :=
  conflict_iff _ _
example : tests check_5a53884468f0_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十五条（节选）　招标项目属于施工、监理的，投标人拟派出的项目负责人、技术负责人应当在投标文件中签字确认；
分句条件义务
-/
def check_5a53884468f0_15 : Branch := ⟨.d, "招标项目属于施工、监理的", "投标人拟派出的项目负责人、技术负责人", "在投标文件中签字确认", ""⟩
theorem rule_5a53884468f0_15 (e) :
    evaluate check_5a53884468f0_15 e = .opposed ↔ Violated check_5a53884468f0_15 e :=
  conflict_iff _ _
example : tests check_5a53884468f0_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十一条（节选）　采用经评审的最低投标价法的，应当提出必要的评标价格调整方法，不得以投标报价作为单一决定因素。
条件下的义务与禁止
-/
def check_5a53884468f0_21 : Branch := ⟨.db, "采用经评审的最低投标价法的", "", "提出必要的评标价格调整方法", "以投标报价作为单一决定因素"⟩
theorem rule_5a53884468f0_21 (e) :
    evaluate check_5a53884468f0_21 e = .opposed ↔ Violated check_5a53884468f0_21 e :=
  conflict_iff _ _
example : tests check_5a53884468f0_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第二十九条（节选）　普通高中、中等职业学校、普通高校、继续教育机构应当加强对残疾学生的支持保障服务，不得因残疾而拒绝招收符合国家规定的录取标准的残疾考生入学。
义务与禁止
-/
def check_effc2d126e0f_29 : Branch := ⟨.db, "", "普通高中、中等职业学校、普通高校、继续教育机构", "加强对残疾学生的支持保障服务", "因残疾而拒绝招收符合国家规定的录取标准的残疾考生入学"⟩
theorem rule_effc2d126e0f_29 (e) :
    evaluate check_effc2d126e0f_29 e = .opposed ↔ Violated check_effc2d126e0f_29 e :=
  conflict_iff _ _
example : tests check_effc2d126e0f_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第六十二条（节选）　已建成但不符合无障碍设施工程建设标准的，县级以上人民政府应当制定改造计划并组织实施。
分句条件义务
-/
def check_effc2d126e0f_62 : Branch := ⟨.d, "已建成但不符合无障碍设施工程建设标准的", "县级以上人民政府", "制定改造计划并组织实施", ""⟩
theorem rule_effc2d126e0f_62 (e) :
    evaluate check_effc2d126e0f_62 e = .opposed ↔ Violated check_effc2d126e0f_62 e :=
  conflict_iff _ _
example : tests check_effc2d126e0f_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十条（节选）　以知识产权等无形资产出资参与合作办学的，应当委托具有资产评估资质的评估机构依法评估；
分句条件义务
-/
def check_3af66db4b8d8_20 : Branch := ⟨.d, "以知识产权等无形资产出资参与合作办学的", "", "委托具有资产评估资质的评估机构依法评估", ""⟩
theorem rule_3af66db4b8d8_20 (e) :
    evaluate check_3af66db4b8d8_20 e = .opposed ↔ Violated check_3af66db4b8d8_20 e :=
  conflict_iff _ _
example : tests check_3af66db4b8d8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十三条（节选）　县级以上人民政府水行政主管部门在审查工程建设方案时，应当征求利害关系人意见；
分句条件义务
-/
def check_f60d1610963a_43 : Branch := ⟨.d, "县级以上人民政府水行政主管部门在审查工程建设方案时", "", "征求利害关系人意见", ""⟩
theorem rule_f60d1610963a_43 (e) :
    evaluate check_f60d1610963a_43 e = .opposed ↔ Violated check_f60d1610963a_43 e :=
  conflict_iff _ _
example : tests check_f60d1610963a_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第七条（节选）　经营者在提供商品或服务时，应当提供必要的技术指导、使用演示或说明书、保修凭证、购货发票或服务单据、商品检验合格证明等，还应当明示服务项目、标明收费价格。
条件下的两项义务
-/
def check_4b7ae1f89117_7 : Branch := ⟨.dd, "经营者在提供商品或服务时", "", "提供必要的技术指导、使用演示或说明书、保修凭证、购货发票或服务单据、商品检验合格证明等", "明示服务项目、标明收费价格"⟩
theorem rule_4b7ae1f89117_7 (e) :
    evaluate check_4b7ae1f89117_7 e = .opposed ↔ Violated check_4b7ae1f89117_7 e :=
  conflict_iff _ _
example : tests check_4b7ae1f89117_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第九条（节选）　经营者在六十日内未能修复或者在包修期内两次修理仍不能正常使用的，应当根据消费者的要求，负责退货或者更换。
分句条件义务
-/
def check_4b7ae1f89117_9 : Branch := ⟨.d, "经营者在六十日内未能修复或者在包修期内两次修理仍不能正常使用的", "", "根据消费者的要求，负责退货或者更换", ""⟩
theorem rule_4b7ae1f89117_9 (e) :
    evaluate check_4b7ae1f89117_9 e = .opposed ↔ Violated check_4b7ae1f89117_9 e :=
  conflict_iff _ _
example : tests check_4b7ae1f89117_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十九条（节选）　造成消费者损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_4b7ae1f89117_19 : Branch := ⟨.d, "造成消费者损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_4b7ae1f89117_19 (e) :
    evaluate check_4b7ae1f89117_19 e = .opposed ↔ Violated check_4b7ae1f89117_19 e :=
  conflict_iff _ _
example : tests check_4b7ae1f89117_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第五条（节选）　每年十一月九日消防日和每年十一月消防宣传月期间，各级人民政府及有关部门应当依法组织开展消防安全常识普及、消防安全培训、消防演练等活动，增强自防自救能力。
分句条件义务
-/
def check_376e2d9f083a_5 : Branch := ⟨.d, "每年十一月九日消防日和每年十一月消防宣传月期间", "各级人民政府及有关部门", "依法组织开展消防安全常识普及、消防安全培训、消防演练等活动，增强自防自救能力", ""⟩
theorem rule_376e2d9f083a_5 (e) :
    evaluate check_376e2d9f083a_5 e = .opposed ↔ Violated check_376e2d9f083a_5 e :=
  conflict_iff _ _
example : tests check_376e2d9f083a_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十二条（节选）　物业服务人发生变更的，原物业服务人应当配合新物业服务人做好交接工作，并如实告知消防设施、设备的建设、使用和管理状况。
条件下的两项义务
-/
def check_376e2d9f083a_12 : Branch := ⟨.dd, "物业服务人发生变更的", "原物业服务人", "配合新物业服务人做好交接工作", "如实告知消防设施、设备的建设、使用和管理状况"⟩
theorem rule_376e2d9f083a_12 (e) :
    evaluate check_376e2d9f083a_12 e = .opposed ↔ Violated check_376e2d9f083a_12 e :=
  conflict_iff _ _
example : tests check_376e2d9f083a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十五条（节选）　无法设置或者改造的，应当加强对管理区域内电动自行车、电动摩托车停放、充电行为的消防安全管理。
分句条件义务
-/
def check_376e2d9f083a_25 : Branch := ⟨.d, "无法设置或者改造的", "", "加强对管理区域内电动自行车、电动摩托车停放、充电行为的消防安全管理", ""⟩
theorem rule_376e2d9f083a_25 (e) :
    evaluate check_376e2d9f083a_25 e = .opposed ↔ Violated check_376e2d9f083a_25 e :=
  conflict_iff _ _
example : tests check_376e2d9f083a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十三条（节选）　未经委托人同意，不得转委托承接的计量校准业务。
分句条件禁止
-/
def check_ee598fe0c04e_23 : Branch := ⟨.b, "未经委托人同意", "", "转委托承接的计量校准业务", ""⟩
theorem rule_ee598fe0c04e_23 (e) :
    evaluate check_ee598fe0c04e_23 e = .opposed ↔ Violated check_ee598fe0c04e_23 e :=
  conflict_iff _ _
example : tests check_ee598fe0c04e_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十八条（节选）　对方有异议时，应当重新操作并明示计量器具指示的量值。
分句条件义务
-/
def check_ee598fe0c04e_28 : Branch := ⟨.d, "对方有异议时", "", "重新操作并明示计量器具指示的量值", ""⟩
theorem rule_ee598fe0c04e_28 (e) :
    evaluate check_ee598fe0c04e_28 e = .opposed ↔ Violated check_ee598fe0c04e_28 e :=
  conflict_iff _ _
example : tests check_ee598fe0c04e_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四十六条（节选）　确需增加使用范围的，应当依法另行申请。
分句条件义务
-/
def check_9a527fc6e3f4_46 : Branch := ⟨.d, "确需增加使用范围的", "", "依法另行申请", ""⟩
theorem rule_9a527fc6e3f4_46 (e) :
    evaluate check_9a527fc6e3f4_46 e = .opposed ↔ Violated check_9a527fc6e3f4_46 e :=
  conflict_iff _ _
example : tests check_9a527fc6e3f4_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十一条（节选）　政府有关行政管理部门接到工会关于用人单位违反劳动法律、法规问题的报告后，应当按有关法律、法规规定及时处理，并将处理结果告知工会。
条件下的两项义务
-/
def check_b96782351f07_11 : Branch := ⟨.dd, "政府有关行政管理部门接到工会关于用人单位违反劳动法律、法规问题的报告后", "", "按有关法律、法规规定及时处理", "将处理结果告知工会"⟩
theorem rule_b96782351f07_11 (e) :
    evaluate check_b96782351f07_11 e = .opposed ↔ Violated check_b96782351f07_11 e :=
  conflict_iff _ _
example : tests check_b96782351f07_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十九条（节选）　用人单位分立、合并、转让的，承继单位应当承担原用人单位的工伤保险责任；
分句条件义务
-/
def check_bc79c915c2e6_39 : Branch := ⟨.d, "用人单位分立、合并、转让的", "承继单位", "承担原用人单位的工伤保险责任", ""⟩
theorem rule_bc79c915c2e6_39 (e) :
    evaluate check_bc79c915c2e6_39 e = .opposed ↔ Violated check_bc79c915c2e6_39 e :=
  conflict_iff _ _
example : tests check_bc79c915c2e6_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十条（节选）　用人单位应当以货币形式按照确定的工资支付周期足额支付工资，不得拖欠或者克扣。
义务与禁止
-/
def check_f9550d03b971_10 : Branch := ⟨.db, "", "用人单位", "以货币形式按照确定的工资支付周期足额支付工资", "拖欠或者克扣"⟩
theorem rule_f9550d03b971_10 (e) :
    evaluate check_f9550d03b971_10 e = .opposed ↔ Violated check_f9550d03b971_10 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十一条（节选）　实行计件工资的，用人单位应当科学合理确定劳动定额和计件单价，并予以公布。
条件下的两项义务
-/
def check_f9550d03b971_21 : Branch := ⟨.dd, "实行计件工资的", "用人单位", "科学合理确定劳动定额和计件单价", "予以公布"⟩
theorem rule_f9550d03b971_21 (e) :
    evaluate check_f9550d03b971_21 e = .opposed ↔ Violated check_f9550d03b971_21 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十九条（节选）　劳动者已领取失业保险金的，应当全部退回社会保险经办机构。
分句条件义务
-/
def check_f9550d03b971_29 : Branch := ⟨.d, "劳动者已领取失业保险金的", "", "全部退回社会保险经办机构", ""⟩
theorem rule_f9550d03b971_29 (e) :
    evaluate check_f9550d03b971_29 e = .opposed ↔ Violated check_f9550d03b971_29 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十条（节选）　合伙企业拖欠劳动者工资的，应当先以其全部财产进行清偿；
分句条件义务
-/
def check_f9550d03b971_30 : Branch := ⟨.d, "合伙企业拖欠劳动者工资的", "", "先以其全部财产进行清偿", ""⟩
theorem rule_f9550d03b971_30 (e) :
    evaluate check_f9550d03b971_30 e = .opposed ↔ Violated check_f9550d03b971_30 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十八条（节选）　用人单位合并或者分立前拖欠劳动者工资的，应当在合并或者分立时清偿拖欠的工资；
分句条件义务
-/
def check_f9550d03b971_38 : Branch := ⟨.d, "用人单位合并或者分立前拖欠劳动者工资的", "", "在合并或者分立时清偿拖欠的工资", ""⟩
theorem rule_f9550d03b971_38 (e) :
    evaluate check_f9550d03b971_38 e = .opposed ↔ Violated check_f9550d03b971_38 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十九条（节选）　用人单位没有安排劳动者工作的，应当按照不低于当地最低工资标准的百分之八十支付劳动者生活费，生活费发放至企业复工、复产或者解除劳动关系。
分句条件义务
-/
def check_f9550d03b971_39 : Branch := ⟨.d, "用人单位没有安排劳动者工作的", "", "按照不低于当地最低工资标准的百分之八十支付劳动者生活费，生活费发放至企业复工、复产或者解除劳动关系", ""⟩
theorem rule_f9550d03b971_39 (e) :
    evaluate check_f9550d03b971_39 e = .opposed ↔ Violated check_f9550d03b971_39 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四十一条（节选）　已向社会公布的，应当在原公布范围内公示解除重点监察。
分句条件义务
-/
def check_f9550d03b971_41 : Branch := ⟨.d, "已向社会公布的", "", "在原公布范围内公示解除重点监察", ""⟩
theorem rule_f9550d03b971_41 (e) :
    evaluate check_f9550d03b971_41 e = .opposed ↔ Violated check_f9550d03b971_41 e :=
  conflict_iff _ _
example : tests check_f9550d03b971_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第四条（节选）　各级人民政府及其监管部门应当依照法定权限和程序实施市场监管，不得违法增加本部门的权力或者减少本部门的法定职责。
义务与禁止
-/
def check_4dc9ee201108_4 : Branch := ⟨.db, "", "各级人民政府及其监管部门", "依照法定权限和程序实施市场监管", "违法增加本部门的权力或者减少本部门的法定职责"⟩
theorem rule_4dc9ee201108_4 (e) :
    evaluate check_4dc9ee201108_4 e = .opposed ↔ Violated check_4dc9ee201108_4 e :=
  conflict_iff _ _
example : tests check_4dc9ee201108_4 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第四十一条（节选）　有举报人的，应当依法告知举报人，并为举报人保密。
条件下的两项义务
-/
def check_4dc9ee201108_41 : Branch := ⟨.dd, "有举报人的", "", "依法告知举报人", "为举报人保密"⟩
theorem rule_4dc9ee201108_41 (e) :
    evaluate check_4dc9ee201108_41 e = .opposed ↔ Violated check_4dc9ee201108_41 e :=
  conflict_iff _ _
example : tests check_4dc9ee201108_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十八条（节选）　确需对涉及公共安全、公共利益和工程建设强制性标准的内容作修改的，建设单位应当将修改后的施工图设计文件送原审查单位重新审查。
分句条件义务
-/
def check_7dc95508f848_18 : Branch := ⟨.d, "确需对涉及公共安全、公共利益和工程建设强制性标准的内容作修改的", "建设单位", "将修改后的施工图设计文件送原审查单位重新审查", ""⟩
theorem rule_7dc95508f848_18 (e) :
    evaluate check_7dc95508f848_18 e = .opposed ↔ Violated check_7dc95508f848_18 e :=
  conflict_iff _ _
example : tests check_7dc95508f848_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十一条（节选）　注册执业人员应当在所注册的单位执业，不得允许他人以自己的名义执业。
义务与禁止
-/
def check_fd2496bc8ea2_21 : Branch := ⟨.db, "", "注册执业人员", "在所注册的单位执业", "允许他人以自己的名义执业"⟩
theorem rule_fd2496bc8ea2_21 (e) :
    evaluate check_fd2496bc8ea2_21 e = .opposed ↔ Violated check_fd2496bc8ea2_21 e :=
  conflict_iff _ _
example : tests check_fd2496bc8ea2_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十六条（节选）　建设工程交付使用前，建设单位应当在工程明显部位设置永久性标牌，载明建设单位、勘察单位、设计单位、施工单位、监理单位等工程质量责任主体的名称和主要负责人姓名。
分句条件义务
-/
def check_fd2496bc8ea2_26 : Branch := ⟨.d, "建设工程交付使用前", "建设单位", "在工程明显部位设置永久性标牌，载明建设单位、勘察单位、设计单位、施工单位、监理单位等工程质量责任主体的名称和主要负责人姓名", ""⟩
theorem rule_fd2496bc8ea2_26 (e) :
    evaluate check_fd2496bc8ea2_26 e = .opposed ↔ Violated check_fd2496bc8ea2_26 e :=
  conflict_iff _ _
example : tests check_fd2496bc8ea2_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十四条（节选）　未经过培训或者考核不通过的，不得负责征兵体格检查工作。
分句条件禁止
-/
def check_6d95c28e5955_14 : Branch := ⟨.b, "未经过培训或者考核不通过的", "", "负责征兵体格检查工作", ""⟩
theorem rule_6d95c28e5955_14 (e) :
    evaluate check_6d95c28e5955_14 e = .opposed ↔ Violated check_6d95c28e5955_14 e :=
  conflict_iff _ _
example : tests check_6d95c28e5955_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十八条（节选）　需要专门知识、技能的，应当对志愿者开展相关培训。
分句条件义务
-/
def check_2965f1952397_18 : Branch := ⟨.d, "需要专门知识、技能的", "", "对志愿者开展相关培训", ""⟩
theorem rule_2965f1952397_18 (e) :
    evaluate check_2965f1952397_18 e = .opposed ↔ Violated check_2965f1952397_18 e :=
  conflict_iff _ _
example : tests check_2965f1952397_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十七条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_cddbaa8c4725_17 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_cddbaa8c4725_17 (e) :
    evaluate check_cddbaa8c4725_17 e = .opposed ↔ Violated check_cddbaa8c4725_17 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十八条（节选）　备案事项发生变化的，应当向原备案机关履行备案变更手续。
分句条件义务
-/
def check_cddbaa8c4725_18 : Branch := ⟨.d, "备案事项发生变化的", "", "向原备案机关履行备案变更手续", ""⟩
theorem rule_cddbaa8c4725_18 (e) :
    evaluate check_cddbaa8c4725_18 e = .opposed ↔ Violated check_cddbaa8c4725_18 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十一条（节选）　寄件人交寄贵重物品或者有特殊意义的物品的，应当就物品价值、包装及运输要求等事项作出事先声明；
分句条件义务
-/
def check_cddbaa8c4725_21 : Branch := ⟨.d, "寄件人交寄贵重物品或者有特殊意义的物品的", "", "就物品价值、包装及运输要求等事项作出事先声明", ""⟩
theorem rule_cddbaa8c4725_21 (e) :
    evaluate check_cddbaa8c4725_21 e = .opposed ↔ Violated check_cddbaa8c4725_21 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十五条（节选）　快递经营企业收寄网络购物、代收货款以及与用户有特殊约定的快件的，应当按照国家规定与寄件人在合同中明确投递验收的权利义务，并按照有关法律、法规、规章规定以及合同约定提供验收服务。
条件下的两项义务
-/
def check_cddbaa8c4725_25 : Branch := ⟨.dd, "快递经营企业收寄网络购物、代收货款以及与用户有特殊约定的快件的", "", "按照国家规定与寄件人在合同中明确投递验收的权利义务", "按照有关法律、法规、规章规定以及合同约定提供验收服务"⟩
theorem rule_cddbaa8c4725_25 (e) :
    evaluate check_cddbaa8c4725_25 e = .opposed ↔ Violated check_cddbaa8c4725_25 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十六条（节选）　电子商务经营者通过电子商务平台与快递经营企业达成快递服务合同的，电子商务平台经营者应当保障快递经营企业通过电子商务平台获取收件人依法提供的姓名（名称）、联系电话、地址等必要的信息，不得以任何方式妨碍快递经营企业获得收件人提供的完整信息。
条件下的义务与禁止
-/
def check_cddbaa8c4725_26 : Branch := ⟨.db, "电子商务经营者通过电子商务平台与快递经营企业达成快递服务合同的", "电子商务平台经营者", "保障快递经营企业通过电子商务平台获取收件人依法提供的姓名（名称）、联系电话、地址等必要的信息", "以任何方式妨碍快递经营企业获得收件人提供的完整信息"⟩
theorem rule_cddbaa8c4725_26 (e) :
    evaluate check_cddbaa8c4725_26 e = .opposed ↔ Violated check_cddbaa8c4725_26 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十条（节选）　使用不完全符合确立劳动关系情形人员的，应当按照国家和省的规定参加工伤保险。
分句条件义务
-/
def check_cddbaa8c4725_40 : Branch := ⟨.d, "使用不完全符合确立劳动关系情形人员的", "", "按照国家和省的规定参加工伤保险", ""⟩
theorem rule_cddbaa8c4725_40 (e) :
    evaluate check_cddbaa8c4725_40 e = .opposed ↔ Violated check_cddbaa8c4725_40 e :=
  conflict_iff _ _
example : tests check_cddbaa8c4725_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第二十条（节选）　设有自用加油装置的企业应当如实记录成品油来源、去向等信息，不得利用自用的加油装置对外提供加油服务。
义务与禁止
-/
def check_c1cb9277218b_20 : Branch := ⟨.db, "", "设有自用加油装置的企业", "如实记录成品油来源、去向等信息", "利用自用的加油装置对外提供加油服务"⟩
theorem rule_c1cb9277218b_20 (e) :
    evaluate check_c1cb9277218b_20 e = .opposed ↔ Violated check_c1cb9277218b_20 e :=
  conflict_iff _ _
example : tests check_c1cb9277218b_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十六条（节选）　开发经营企业预售房屋时，必须经县以上人民政府的住房城乡建设主管部门批准，并领取预售房屋许可证。
条件下的两项义务
-/
def check_b412aa7e86aa_16 : Branch := ⟨.dd, "开发经营企业预售房屋时", "", "经县以上人民政府的住房城乡建设主管部门批准", "领取预售房屋许可证"⟩
theorem rule_b412aa7e86aa_16 (e) :
    evaluate check_b412aa7e86aa_16 e = .opposed ↔ Violated check_b412aa7e86aa_16 e :=
  conflict_iff _ _
example : tests check_b412aa7e86aa_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十四条（节选）　任何单位或者个人不得擅自缩小公共文化设施的建设规模和降低用地指标，不得擅自占用公共文化设施或者改作他用。
两项禁止
-/
def check_296539ecca20_14 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自缩小公共文化设施的建设规模和降低用地指标", "擅自占用公共文化设施或者改作他用"⟩
theorem rule_296539ecca20_14 (e) :
    evaluate check_296539ecca20_14 e = .opposed ↔ Violated check_296539ecca20_14 e :=
  conflict_iff _ _
example : tests check_296539ecca20_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十四条（节选）　中外合资、合作兴建兴办经营性文化设施的，应当符合国家有关规定，并接受文化行政主管部门及其他有关行政部门的监督。
条件下的两项义务
-/
def check_296539ecca20_24 : Branch := ⟨.dd, "中外合资、合作兴建兴办经营性文化设施的", "", "符合国家有关规定", "接受文化行政主管部门及其他有关行政部门的监督"⟩
theorem rule_296539ecca20_24 (e) :
    evaluate check_296539ecca20_24 e = .opposed ↔ Violated check_296539ecca20_24 e :=
  conflict_iff _ _
example : tests check_296539ecca20_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三十四条（节选）　公民因实施见义勇为致使本人或者其近亲属人身、财产安全受到威胁的，公安机关应当采取有效措施予以保护；
分句条件义务
-/
def check_74e9b18dd9da_34 : Branch := ⟨.d, "公民因实施见义勇为致使本人或者其近亲属人身、财产安全受到威胁的", "公安机关", "采取有效措施予以保护", ""⟩
theorem rule_74e9b18dd9da_34 (e) :
    evaluate check_74e9b18dd9da_34 e = .opposed ↔ Violated check_74e9b18dd9da_34 e :=
  conflict_iff _ _
example : tests check_74e9b18dd9da_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
