import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第十一条（节选）　在考古调查与发掘过程中，新发现的具有重要历史文化价值的遗址、遗迹，应当及时纳入遗址保护规划，
及时办理
-/
def check_842378fc4b13_11 : Rule := ⟨.time, "在考古调查与发掘过程中，新发现的具有重要历史文化价值的遗址、遗迹，", "及时", "纳入遗址保护规划"⟩
theorem rule_842378fc4b13_11 (e : Evidence) :
    review check_842378fc4b13_11 e = .complete ↔ fulfilled check_842378fc4b13_11 e :=
  complete_iff check_842378fc4b13_11 e
example : tests check_842378fc4b13_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十六条（节选）　对符合条件、需要申请专利的发明创造，应当及时申请专利。
及时办理
-/
def check_9e9baa383560_16 : Rule := ⟨.time, "对符合条件、需要申请专利的发明创造，", "及时", "申请专利"⟩
theorem rule_9e9baa383560_16 (e : Evidence) :
    review check_9e9baa383560_16 e = .complete ↔ fulfilled check_9e9baa383560_16 e :=
  complete_iff check_9e9baa383560_16 e
example : tests check_9e9baa383560_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第十八条（节选）　中医药主管部门应当会同农业农村、林业、工业和信息化、自然资源和规划、市场监督管理、科技、商务等部门加强中药材种质资源保护和开发利用，
会同办理
-/
def check_43a6e3d02a74_18 : Rule := ⟨.joint, "中医药主管部门", "会同农业农村、林业、工业和信息化、自然资源和规划、市场监督管理、科技、商务等部门", "加强中药材种质资源保护和开发利用"⟩
theorem rule_43a6e3d02a74_18 (e : Evidence) :
    review check_43a6e3d02a74_18 e = .complete ↔ fulfilled check_43a6e3d02a74_18 e :=
  complete_iff check_43a6e3d02a74_18 e
example : tests check_43a6e3d02a74_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四十二条（节选）　中医药主管部门应当会同财政部门制定有利于医疗机构提供中医基本医疗服务和中医特色医疗服务等中医药服务的财政补助政策。
会同办理
-/
def check_43a6e3d02a74_42 : Rule := ⟨.joint, "中医药主管部门", "会同财政部门", "制定有利于医疗机构提供中医基本医疗服务和中医特色医疗服务等中医药服务的财政补助政策"⟩
theorem rule_43a6e3d02a74_42 (e : Evidence) :
    review check_43a6e3d02a74_42 e = .complete ↔ fulfilled check_43a6e3d02a74_42 e :=
  complete_iff check_43a6e3d02a74_42 e
example : tests check_43a6e3d02a74_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第三十一条（节选）　学生人身伤害事故发生后，学校应当及时调查事故原因，
及时办理
-/
def check_5aca8cfa0025_31 : Rule := ⟨.time, "学生人身伤害事故发生后，学校", "及时", "调查事故原因"⟩
theorem rule_5aca8cfa0025_31 (e : Evidence) :
    review check_5aca8cfa0025_31 e = .complete ↔ fulfilled check_5aca8cfa0025_31 e :=
  complete_iff check_5aca8cfa0025_31 e
example : tests check_5aca8cfa0025_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十二条（节选）　自然资源和规划行政主管部门应当按照有关规定对已建成的停车场进行规划核实。
依指定依据办理
-/
def check_35b11c7e1a24_12 : Rule := ⟨.basis, "自然资源和规划行政主管部门", "按照有关规定", "对已建成的停车场进行规划核实"⟩
theorem rule_35b11c7e1a24_12 (e : Evidence) :
    review check_35b11c7e1a24_12 e = .complete ↔ fulfilled check_35b11c7e1a24_12 e :=
  complete_iff check_35b11c7e1a24_12 e
example : tests check_35b11c7e1a24_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十四条（节选）　公共停车场、专用停车场应当按照有关规定建设新能源汽车充电设施或者预留安装条件。
依指定依据办理
-/
def check_35b11c7e1a24_14 : Rule := ⟨.basis, "公共停车场、专用停车场", "按照有关规定", "建设新能源汽车充电设施或者预留安装条件"⟩
theorem rule_35b11c7e1a24_14 (e : Evidence) :
    review check_35b11c7e1a24_14 e = .complete ↔ fulfilled check_35b11c7e1a24_14 e :=
  complete_iff check_35b11c7e1a24_14 e
example : tests check_35b11c7e1a24_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三十一条（节选）　城市道路路内停车泊位被撤销的，停车泊位施划部门应当及时清除其标识、标线、标牌，
及时办理
-/
def check_35b11c7e1a24_31 : Rule := ⟨.time, "城市道路路内停车泊位被撤销的，停车泊位施划部门", "及时", "清除其标识、标线、标牌"⟩
theorem rule_35b11c7e1a24_31 (e : Evidence) :
    review check_35b11c7e1a24_31 e = .complete ↔ fulfilled check_35b11c7e1a24_31 e :=
  complete_iff check_35b11c7e1a24_31 e
example : tests check_35b11c7e1a24_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三十六条（节选）　市城市管理行政主管部门应当会同有关部门建立互联网租赁自行车经营监管机制，
会同办理
-/
def check_35b11c7e1a24_36 : Rule := ⟨.joint, "市城市管理行政主管部门", "会同有关部门", "建立互联网租赁自行车经营监管机制"⟩
theorem rule_35b11c7e1a24_36 (e : Evidence) :
    review check_35b11c7e1a24_36 e = .complete ↔ fulfilled check_35b11c7e1a24_36 e :=
  complete_iff check_35b11c7e1a24_36 e
example : tests check_35b11c7e1a24_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第二十六条（节选）　市、区县（市）古树名木主管部门应当定期组织专业技术人员对古树名木及古树后备资源进行专业养护，
周期办理
-/
def check_c7ab1e3d7b23_26 : Rule := ⟨.period, "市、区县（市）古树名木主管部门", "定期", "组织专业技术人员对古树名木及古树后备资源进行专业养护"⟩
theorem rule_c7ab1e3d7b23_26 (e : Evidence) :
    review check_c7ab1e3d7b23_26 e = .complete ↔ fulfilled check_c7ab1e3d7b23_26 e :=
  complete_iff check_c7ab1e3d7b23_26 e
example : tests check_c7ab1e3d7b23_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十五条（节选）　古树名木死亡的，养护责任人应当及时向古树名木主管部门报告，
及时办理
-/
def check_c7ab1e3d7b23_35 : Rule := ⟨.time, "古树名木死亡的，养护责任人", "及时", "向古树名木主管部门报告"⟩
theorem rule_c7ab1e3d7b23_35 (e : Evidence) :
    review check_c7ab1e3d7b23_35 e = .complete ↔ fulfilled check_c7ab1e3d7b23_35 e :=
  complete_iff check_c7ab1e3d7b23_35 e
example : tests check_c7ab1e3d7b23_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当及时收集整理分组审议的意见和各方面提出的意见以及其他有关资料，
及时办理
-/
def check_c00845561029_42 : Rule := ⟨.time, "列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构", "及时", "收集整理分组审议的意见和各方面提出的意见以及其他有关资料"⟩
theorem rule_c00845561029_42 (e : Evidence) :
    review check_c00845561029_42 e = .complete ↔ fulfilled check_c00845561029_42 e :=
  complete_iff check_c00845561029_42 e
example : tests check_c00845561029_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六十三条（节选）　本市地方性法规、市人民政府规章应当依照法律、法规规定报有关机关备案。
依指定依据办理
-/
def check_c00845561029_63 : Rule := ⟨.basis, "本市地方性法规、市人民政府规章", "依照法律、法规规定", "报有关机关备案"⟩
theorem rule_c00845561029_63 (e : Evidence) :
    review check_c00845561029_63 e = .complete ↔ fulfilled check_c00845561029_63 e :=
  complete_iff check_c00845561029_63 e
example : tests check_c00845561029_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第七十条（节选）　城乡规划督察员发现城乡规划违法行为，应当及时向派驻地人民政府及城乡规划主管部门提出督察建议。
及时办理
-/
def check_61601bbe5521_70 : Rule := ⟨.time, "城乡规划督察员发现城乡规划违法行为，", "及时", "向派驻地人民政府及城乡规划主管部门提出督察建议"⟩
theorem rule_61601bbe5521_70 (e : Evidence) :
    review check_61601bbe5521_70 e = .complete ↔ fulfilled check_61601bbe5521_70 e :=
  complete_iff check_61601bbe5521_70 e
example : tests check_61601bbe5521_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第七十八条（节选）　供水、供电单位应当立即依照相关法规或者合同规定，
立即办理
-/
def check_61601bbe5521_78 : Rule := ⟨.time, "供水、供电单位", "立即", "依照相关法规或者合同规定"⟩
theorem rule_61601bbe5521_78 (e : Evidence) :
    review check_61601bbe5521_78 e = .complete ↔ fulfilled check_61601bbe5521_78 e :=
  complete_iff check_61601bbe5521_78 e
example : tests check_61601bbe5521_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十一条（节选）　建设单位在施工中造成城市公共供水设施损坏的，应当及时通知城市公共供水企业修复，
及时办理
-/
def check_9ce0e58db64b_21 : Rule := ⟨.time, "建设单位在施工中造成城市公共供水设施损坏的，", "及时", "通知城市公共供水企业修复"⟩
theorem rule_9ce0e58db64b_21 (e : Evidence) :
    review check_9ce0e58db64b_21 e = .complete ↔ fulfilled check_9ce0e58db64b_21 e :=
  complete_iff check_9ce0e58db64b_21 e
example : tests check_9ce0e58db64b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十七条（节选）　城市公共供水企业应当定期对注册水表进行检查维护，
周期办理
-/
def check_9ce0e58db64b_37 : Rule := ⟨.period, "城市公共供水企业", "定期", "对注册水表进行检查维护"⟩
theorem rule_9ce0e58db64b_37 (e : Evidence) :
    review check_9ce0e58db64b_37 e = .complete ↔ fulfilled check_9ce0e58db64b_37 e :=
  complete_iff check_9ce0e58db64b_37 e
example : tests check_9ce0e58db64b_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三十六条（节选）　公共汽车客运车辆运营中发生故障不能正常行驶时，驾驶员、乘务员应当及时向乘客说明原因，
及时办理
-/
def check_30f08d120002_36 : Rule := ⟨.time, "公共汽车客运车辆运营中发生故障不能正常行驶时，驾驶员、乘务员", "及时", "向乘客说明原因"⟩
theorem rule_30f08d120002_36 (e : Evidence) :
    review check_30f08d120002_36 e = .complete ↔ fulfilled check_30f08d120002_36 e :=
  complete_iff check_30f08d120002_36 e
example : tests check_30f08d120002_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十七条（节选）　新建公有住宅房屋和调配空出的公有住宅房屋应当及时投入使用。
及时办理
-/
def check_412aa4014a8c_37 : Rule := ⟨.time, "新建公有住宅房屋和调配空出的公有住宅房屋", "及时", "投入使用"⟩
theorem rule_412aa4014a8c_37 (e : Evidence) :
    review check_412aa4014a8c_37 e = .complete ↔ fulfilled check_412aa4014a8c_37 e :=
  complete_iff check_412aa4014a8c_37 e
example : tests check_412aa4014a8c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十条（节选）　出租的公有房屋及其设备出现损坏，承租人应当及时告知出租人。
及时办理
-/
def check_412aa4014a8c_40 : Rule := ⟨.time, "出租的公有房屋及其设备出现损坏，承租人", "及时", "告知出租人"⟩
theorem rule_412aa4014a8c_40 (e : Evidence) :
    review check_412aa4014a8c_40 e = .complete ↔ fulfilled check_412aa4014a8c_40 e :=
  complete_iff check_412aa4014a8c_40 e
example : tests check_412aa4014a8c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十六条（节选）　市、县（市）、上街区城市园林绿化行政主管部门应当按照国家、省、市等有关规定对城市园林绿化工程质量实施监督。
依指定依据办理
-/
def check_69f5f8104f3f_16 : Rule := ⟨.basis, "市、县（市）、上街区城市园林绿化行政主管部门", "按照国家、省、市等有关规定", "对城市园林绿化工程质量实施监督"⟩
theorem rule_69f5f8104f3f_16 (e : Evidence) :
    review check_69f5f8104f3f_16 e = .complete ↔ fulfilled check_69f5f8104f3f_16 e :=
  complete_iff check_69f5f8104f3f_16 e
example : tests check_69f5f8104f3f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十七条（节选）　改变其他绿地性质和用途的，市、县（市）、上街区城乡规划行政主管部门应当会同城市园林绿化行政主管部门提出意见，
会同办理
-/
def check_69f5f8104f3f_27 : Rule := ⟨.joint, "改变其他绿地性质和用途的，市、县（市）、上街区城乡规划行政主管部门", "会同城市园林绿化行政主管部门", "提出意见"⟩
theorem rule_69f5f8104f3f_27 (e : Evidence) :
    review check_69f5f8104f3f_27 e = .complete ↔ fulfilled check_69f5f8104f3f_27 e :=
  complete_iff check_69f5f8104f3f_27 e
example : tests check_69f5f8104f3f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十八条（节选）　公民、法人和其他组织查询房地产抵押资料，房地产市场行政主管部门应当无偿提供查询服务。
无偿办理
-/
def check_1f60d6f30c91_28 : Rule := ⟨.free, "公民、法人和其他组织查询房地产抵押资料，房地产市场行政主管部门", "无偿", "提供查询服务"⟩
theorem rule_1f60d6f30c91_28 (e : Evidence) :
    review check_1f60d6f30c91_28 e = .complete ↔ fulfilled check_1f60d6f30c91_28 e :=
  complete_iff check_1f60d6f30c91_28 e
example : tests check_1f60d6f30c91_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十六条（节选）　市发展和改革部门应当会同有关部门制定清洁低碳能源利用发展规划，
会同办理
-/
def check_9879d3c21ec6_26 : Rule := ⟨.joint, "市发展和改革部门", "会同有关部门", "制定清洁低碳能源利用发展规划"⟩
theorem rule_9879d3c21ec6_26 (e : Evidence) :
    review check_9879d3c21ec6_26 e = .complete ↔ fulfilled check_9879d3c21ec6_26 e :=
  complete_iff check_9879d3c21ec6_26 e
example : tests check_9879d3c21ec6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十八条（节选）　广播、电视、报刊、互联网等新闻媒体应当定期宣传正确的家庭教育知识，
周期办理
-/
def check_b447e5185fd3_18 : Rule := ⟨.period, "广播、电视、报刊、互联网等新闻媒体", "定期", "宣传正确的家庭教育知识"⟩
theorem rule_b447e5185fd3_18 (e : Evidence) :
    review check_b447e5185fd3_18 e = .complete ↔ fulfilled check_b447e5185fd3_18 e :=
  complete_iff check_b447e5185fd3_18 e
example : tests check_b447e5185fd3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十四条（节选）　现有树木可能危及历史建筑安全的，经林业行政主管部门批准，文物保护管理机构或文物使用人应当及时移植或清除。
及时办理
-/
def check_77057484193a_14 : Rule := ⟨.time, "现有树木可能危及历史建筑安全的，经林业行政主管部门批准，文物保护管理机构或文物使用人", "及时", "移植或清除"⟩
theorem rule_77057484193a_14 (e : Evidence) :
    review check_77057484193a_14 e = .complete ↔ fulfilled check_77057484193a_14 e :=
  complete_iff check_77057484193a_14 e
example : tests check_77057484193a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十三条（节选）　因突发事件排放、泄露有毒有害污水的排水用户，应当立即采取有效措施，
立即办理
-/
def check_dacd27a390c5_33 : Rule := ⟨.time, "因突发事件排放、泄露有毒有害污水的排水用户，", "立即", "采取有效措施"⟩
theorem rule_dacd27a390c5_33 (e : Evidence) :
    review check_dacd27a390c5_33 e = .complete ↔ fulfilled check_dacd27a390c5_33 e :=
  complete_iff check_dacd27a390c5_33 e
example : tests check_dacd27a390c5_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十八条（节选）　因自然灾害或者其他事故造成路灯设施损坏的，市市政工程管理机构应当及时组织抢修，
及时办理
-/
def check_dacd27a390c5_48 : Rule := ⟨.time, "因自然灾害或者其他事故造成路灯设施损坏的，市市政工程管理机构", "及时", "组织抢修"⟩
theorem rule_dacd27a390c5_48 (e : Evidence) :
    review check_dacd27a390c5_48 e = .complete ↔ fulfilled check_dacd27a390c5_48 e :=
  complete_iff check_dacd27a390c5_48 e
example : tests check_dacd27a390c5_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十三条（节选）　对检举、揭发的违法行为，城市管理行政执法机关或者有关部门应当及时依法查处。
及时办理
-/
def check_dacd27a390c5_53 : Rule := ⟨.time, "对检举、揭发的违法行为，城市管理行政执法机关或者有关部门", "及时", "依法查处"⟩
theorem rule_dacd27a390c5_53 (e : Evidence) :
    review check_dacd27a390c5_53 e = .complete ↔ fulfilled check_dacd27a390c5_53 e :=
  complete_iff check_dacd27a390c5_53 e
example : tests check_dacd27a390c5_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十条（节选）　对违反劳动用工管理或者劳务管理规定的行为，应当当场纠正或者责令限期改正。
当场办理
-/
def check_3cff60a6dfe5_30 : Rule := ⟨.time, "对违反劳动用工管理或者劳务管理规定的行为，", "当场", "纠正或者责令限期改正"⟩
theorem rule_3cff60a6dfe5_30 (e : Evidence) :
    review check_3cff60a6dfe5_30 e = .complete ↔ fulfilled check_3cff60a6dfe5_30 e :=
  complete_iff check_3cff60a6dfe5_30 e
example : tests check_3cff60a6dfe5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第十六条（节选）　检测单位检测检验建筑起重机械、整体提升脚手架、模板等自升式架设设施，发现重大安全隐患的，应当及时书面告知施工企业和其他机械设备使用单位，
及时办理
-/
def check_679eae8673c3_16 : Rule := ⟨.time, "检测单位检测检验建筑起重机械、整体提升脚手架、模板等自升式架设设施，发现重大安全隐患的，", "及时", "书面告知施工企业和其他机械设备使用单位"⟩
theorem rule_679eae8673c3_16 (e : Evidence) :
    review check_679eae8673c3_16 e = .complete ↔ fulfilled check_679eae8673c3_16 e :=
  complete_iff check_679eae8673c3_16 e
example : tests check_679eae8673c3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十四条（节选）　市、县（市、区）城乡建设行政主管部门应当及时掌握本辖区内从事建设工程施工活动的施工企业基本信息和动态，
及时办理
-/
def check_679eae8673c3_34 : Rule := ⟨.time, "市、县（市、区）城乡建设行政主管部门", "及时", "掌握本辖区内从事建设工程施工活动的施工企业基本信息和动态"⟩
theorem rule_679eae8673c3_34 (e : Evidence) :
    review check_679eae8673c3_34 e = .complete ↔ fulfilled check_679eae8673c3_34 e :=
  complete_iff check_679eae8673c3_34 e
example : tests check_679eae8673c3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第四十二条（节选）　教育、卫生健康、文化广电和旅游、体育等部门应当定期对学校、医院、影剧院、体育场馆等公共建筑开展安全检查，
周期办理
-/
def check_46296775661d_42 : Rule := ⟨.period, "教育、卫生健康、文化广电和旅游、体育等部门", "定期", "对学校、医院、影剧院、体育场馆等公共建筑开展安全检查"⟩
theorem rule_46296775661d_42 (e : Evidence) :
    review check_46296775661d_42 e = .complete ↔ fulfilled check_46296775661d_42 e :=
  complete_iff check_46296775661d_42 e
example : tests check_46296775661d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第六条（节选）　市、县（市）、上街区交通行政主管部门应当会同有关部门编制当地的机动车维修行业发展规划，
会同办理
-/
def check_cb80a7714523_6 : Rule := ⟨.joint, "市、县（市）、上街区交通行政主管部门", "会同有关部门", "编制当地的机动车维修行业发展规划"⟩
theorem rule_cb80a7714523_6 (e : Evidence) :
    review check_cb80a7714523_6 e = .complete ↔ fulfilled check_cb80a7714523_6 e :=
  complete_iff check_cb80a7714523_6 e
example : tests check_cb80a7714523_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十九条（节选）　乡镇人民政府、街道办事处以及村（居）民委员会应当及时在本辖区内广泛传播预警信号。
及时办理
-/
def check_9eb365395497_19 : Rule := ⟨.time, "乡镇人民政府、街道办事处以及村（居）民委员会", "及时", "在本辖区内广泛传播预警信号"⟩
theorem rule_9eb365395497_19 (e : Evidence) :
    review check_9eb365395497_19 e = .complete ↔ fulfilled check_9eb365395497_19 e :=
  complete_iff check_9eb365395497_19 e
example : tests check_9eb365395497_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十九条（节选）　极端天气影响趋于减轻时，气象主管机构所属的气象台站应当及时变更或者解除预警信号，
及时办理
-/
def check_9eb365395497_29 : Rule := ⟨.time, "极端天气影响趋于减轻时，气象主管机构所属的气象台站", "及时", "变更或者解除预警信号"⟩
theorem rule_9eb365395497_29 (e : Evidence) :
    review check_9eb365395497_29 e = .complete ↔ fulfilled check_9eb365395497_29 e :=
  complete_iff check_9eb365395497_29 e
example : tests check_9eb365395497_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第三十条（节选）　灾害发生地人民政府应当及时修复基础设施，
及时办理
-/
def check_9eb365395497_30 : Rule := ⟨.time, "灾害发生地人民政府", "及时", "修复基础设施"⟩
theorem rule_9eb365395497_30 (e : Evidence) :
    review check_9eb365395497_30 e = .complete ↔ fulfilled check_9eb365395497_30 e :=
  complete_iff check_9eb365395497_30 e
example : tests check_9eb365395497_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十一条（节选）　在医院死亡的人，医院应当及时通知殡仪馆。
及时办理
-/
def check_4793a41b5594_11 : Rule := ⟨.time, "在医院死亡的人，医院", "及时", "通知殡仪馆"⟩
theorem rule_4793a41b5594_11 (e : Evidence) :
    review check_4793a41b5594_11 e = .complete ↔ fulfilled check_4793a41b5594_11 e :=
  complete_iff check_4793a41b5594_11 e
example : tests check_4793a41b5594_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十三条（节选）　机关、团体、企业、事业等单位应当按照国家有关规定制定本单位灭火和应急疏散预案，
依指定依据办理
-/
def check_7c90de807578_23 : Rule := ⟨.basis, "机关、团体、企业、事业等单位", "按照国家有关规定", "制定本单位灭火和应急疏散预案"⟩
theorem rule_7c90de807578_23 (e : Evidence) :
    review check_7c90de807578_23 e = .complete ↔ fulfilled check_7c90de807578_23 e :=
  complete_iff check_7c90de807578_23 e
example : tests check_7c90de807578_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十七条（节选）　政府投资的生态林工程项目的设计、施工和监理，应当按照有关规定实行招标、投标。
依指定依据办理
-/
def check_ffd240a1b87f_17 : Rule := ⟨.basis, "政府投资的生态林工程项目的设计、施工和监理，", "按照有关规定", "实行招标、投标"⟩
theorem rule_ffd240a1b87f_17 (e : Evidence) :
    review check_ffd240a1b87f_17 e = .complete ↔ fulfilled check_ffd240a1b87f_17 e :=
  complete_iff check_ffd240a1b87f_17 e
example : tests check_ffd240a1b87f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十四条（节选）　发现火情，应当及时组织扑救，
及时办理
-/
def check_ffd240a1b87f_24 : Rule := ⟨.time, "发现火情，", "及时", "组织扑救"⟩
theorem rule_ffd240a1b87f_24 (e : Evidence) :
    review check_ffd240a1b87f_24 e = .complete ↔ fulfilled check_ffd240a1b87f_24 e :=
  complete_iff check_ffd240a1b87f_24 e
example : tests check_ffd240a1b87f_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十二条（节选）　采矿权人转让、抵押采矿权，采取租赁经营方式、承包经营方式开采矿产资源，应当按照有关法律、法规规定履行审批手续。
依指定依据办理
-/
def check_6360480652f7_32 : Rule := ⟨.basis, "采矿权人转让、抵押采矿权，采取租赁经营方式、承包经营方式开采矿产资源，", "按照有关法律、法规规定", "履行审批手续"⟩
theorem rule_6360480652f7_32 (e : Evidence) :
    review check_6360480652f7_32 e = .complete ↔ fulfilled check_6360480652f7_32 e :=
  complete_iff check_6360480652f7_32 e
example : tests check_6360480652f7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十条（节选）　单位和个人申报科技项目，应当按照有关规定如实申报，
依指定依据办理
-/
def check_f1bcee1d83e9_30 : Rule := ⟨.basis, "单位和个人申报科技项目，", "按照有关规定", "如实申报"⟩
theorem rule_f1bcee1d83e9_30 (e : Evidence) :
    review check_f1bcee1d83e9_30 e = .complete ↔ fulfilled check_f1bcee1d83e9_30 e :=
  complete_iff check_f1bcee1d83e9_30 e
example : tests check_f1bcee1d83e9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十五条（节选）　统计部门应当定期将科学技术投入统计情况向社会公布。
周期办理
-/
def check_f1bcee1d83e9_35 : Rule := ⟨.period, "统计部门", "定期", "将科学技术投入统计情况向社会公布"⟩
theorem rule_f1bcee1d83e9_35 (e : Evidence) :
    review check_f1bcee1d83e9_35 e = .complete ↔ fulfilled check_f1bcee1d83e9_35 e :=
  complete_iff check_f1bcee1d83e9_35 e
example : tests check_f1bcee1d83e9_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十五条（节选）　在贾鲁河保护管理区域内，经依法批准的建设工程项目施工结束后，建设单位应当及时清理施工场地，
及时办理
-/
def check_630ed554cab9_25 : Rule := ⟨.time, "在贾鲁河保护管理区域内，经依法批准的建设工程项目施工结束后，建设单位", "及时", "清理施工场地"⟩
theorem rule_630ed554cab9_25 (e : Evidence) :
    review check_630ed554cab9_25 e = .complete ↔ fulfilled check_630ed554cab9_25 e :=
  complete_iff check_630ed554cab9_25 e
example : tests check_630ed554cab9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十二条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，其负责人或者有关人员应当立即报告主管机关，
立即办理
-/
def check_7acf1d803c0b_12 : Rule := ⟨.time, "确因突然发生的事件临时要求举行集会、游行、示威的，其负责人或者有关人员", "立即", "报告主管机关"⟩
theorem rule_7acf1d803c0b_12 (e : Evidence) :
    review check_7acf1d803c0b_12 e = .complete ↔ fulfilled check_7acf1d803c0b_12 e :=
  complete_iff check_7acf1d803c0b_12 e
example : tests check_7acf1d803c0b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十七条（节选）　接到主管机关许可的通知后，决定不举行集会、游行、示威的，应当及时告知主管机关，
及时办理
-/
def check_7acf1d803c0b_17 : Rule := ⟨.time, "接到主管机关许可的通知后，决定不举行集会、游行、示威的，", "及时", "告知主管机关"⟩
theorem rule_7acf1d803c0b_17 (e : Evidence) :
    review check_7acf1d803c0b_17 e = .complete ↔ fulfilled check_7acf1d803c0b_17 e :=
  complete_iff check_7acf1d803c0b_17 e
example : tests check_7acf1d803c0b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十二条（节选）　审计部门应当依照法律、法规规定对政府及其部门的财政收支、对国有企事业单位的财务收支进行审计监督；
依指定依据办理
-/
def check_16219c7d61df_12 : Rule := ⟨.basis, "审计部门", "依照法律、法规规定", "对政府及其部门的财政收支、对国有企事业单位的财务收支进行审计监督"⟩
theorem rule_16219c7d61df_12 (e : Evidence) :
    review check_16219c7d61df_12 e = .complete ↔ fulfilled check_16219c7d61df_12 e :=
  complete_iff check_16219c7d61df_12 e
example : tests check_16219c7d61df_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十五条（节选）　市社会治理综合协调机构应当会同有关部门制定网格服务管理事项清单，
会同办理
-/
def check_a143e5bd4fff_15 : Rule := ⟨.joint, "市社会治理综合协调机构", "会同有关部门", "制定网格服务管理事项清单"⟩
theorem rule_a143e5bd4fff_15 (e : Evidence) :
    review check_a143e5bd4fff_15 e = .complete ↔ fulfilled check_a143e5bd4fff_15 e :=
  complete_iff check_a143e5bd4fff_15 e
example : tests check_a143e5bd4fff_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十八条（节选）　不能解决的，应当立即上报网格化平台，
立即办理
-/
def check_a143e5bd4fff_18 : Rule := ⟨.time, "不能解决的，", "立即", "上报网格化平台"⟩
theorem rule_a143e5bd4fff_18 (e : Evidence) :
    review check_a143e5bd4fff_18 e = .complete ↔ fulfilled check_a143e5bd4fff_18 e :=
  complete_iff check_a143e5bd4fff_18 e
example : tests check_a143e5bd4fff_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
