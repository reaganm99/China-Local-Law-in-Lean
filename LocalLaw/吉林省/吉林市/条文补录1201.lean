import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第七条（节选）　临时举行的市人民代表大会会议日期和建议会议审议的主要事项应当及时通知代表。
及时办理
-/
def check_f5f90def05f0_7 : Rule := ⟨.time, "临时举行的市人民代表大会会议日期和建议会议审议的主要事项", "及时", "通知代表"⟩
theorem rule_f5f90def05f0_7 (e : Evidence) :
    review check_f5f90def05f0_7 e = .complete ↔ fulfilled check_f5f90def05f0_7 e :=
  complete_iff check_f5f90def05f0_7 e
example : tests check_f5f90def05f0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第二十五条（节选）　物业专有部分存在安全隐患，危及公共利益及他人合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_8b1d0031dabf_25 : Rule := ⟨.time, "物业专有部分存在安全隐患，危及公共利益及他人合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_8b1d0031dabf_25 (e : Evidence) :
    review check_8b1d0031dabf_25 e = .complete ↔ fulfilled check_8b1d0031dabf_25 e :=
  complete_iff check_8b1d0031dabf_25 e
example : tests check_8b1d0031dabf_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第八条（节选）　管理中心每年应当定期向财政部门和住房公积金管理委员会报送财务报告，
周期办理
-/
def check_47b0e6591889_8 : Rule := ⟨.period, "管理中心每年", "定期", "向财政部门和住房公积金管理委员会报送财务报告"⟩
theorem rule_47b0e6591889_8 (e : Evidence) :
    review check_47b0e6591889_8 e = .complete ↔ fulfilled check_47b0e6591889_8 e :=
  complete_iff check_47b0e6591889_8 e
example : tests check_47b0e6591889_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十四条（节选）　热源生产企业、供热经营企业和房屋产权单位对各自管理的供热设施应当定期进行检查维修，
周期办理
-/
def check_2e87e7ba3a0c_44 : Rule := ⟨.period, "热源生产企业、供热经营企业和房屋产权单位对各自管理的供热设施", "定期", "进行检查维修"⟩
theorem rule_2e87e7ba3a0c_44 (e : Evidence) :
    review check_2e87e7ba3a0c_44 e = .complete ↔ fulfilled check_2e87e7ba3a0c_44 e :=
  complete_iff check_2e87e7ba3a0c_44 e
example : tests check_2e87e7ba3a0c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五十二条（节选）　投诉处理情况，应当及时反馈投诉人。
及时办理
-/
def check_2e87e7ba3a0c_52 : Rule := ⟨.time, "投诉处理情况，", "及时", "反馈投诉人"⟩
theorem rule_2e87e7ba3a0c_52 (e : Evidence) :
    review check_2e87e7ba3a0c_52 e = .complete ↔ fulfilled check_2e87e7ba3a0c_52 e :=
  complete_iff check_2e87e7ba3a0c_52 e
example : tests check_2e87e7ba3a0c_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十七条（节选）　因工程施工原因，导致毗连房屋结构出现安全隐患的，建设单位应当及时申请对毗连房屋进行结构安全性鉴定。
及时办理
-/
def check_2b4bde82e44b_27 : Rule := ⟨.time, "因工程施工原因，导致毗连房屋结构出现安全隐患的，建设单位", "及时", "申请对毗连房屋进行结构安全性鉴定"⟩
theorem rule_2b4bde82e44b_27 (e : Evidence) :
    review check_2b4bde82e44b_27 e = .complete ↔ fulfilled check_2b4bde82e44b_27 e :=
  complete_iff check_2b4bde82e44b_27 e
example : tests check_2b4bde82e44b_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十条（节选）　鉴定机构在查勘中发现房屋有明显险情，需要即时采取措施的，应当立即报告县（市）区房屋安全行政主管部门。
立即办理
-/
def check_2b4bde82e44b_30 : Rule := ⟨.time, "鉴定机构在查勘中发现房屋有明显险情，需要即时采取措施的，", "立即", "报告县（市）区房屋安全行政主管部门"⟩
theorem rule_2b4bde82e44b_30 (e : Evidence) :
    review check_2b4bde82e44b_30 e = .complete ↔ fulfilled check_2b4bde82e44b_30 e :=
  complete_iff check_2b4bde82e44b_30 e
example : tests check_2b4bde82e44b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十二条（节选）　申请房屋安全鉴定应当按照有关规定支付房屋安全鉴定费。
依指定依据办理
-/
def check_2b4bde82e44b_32 : Rule := ⟨.basis, "申请房屋安全鉴定", "按照有关规定", "支付房屋安全鉴定费"⟩
theorem rule_2b4bde82e44b_32 (e : Evidence) :
    review check_2b4bde82e44b_32 e = .complete ↔ fulfilled check_2b4bde82e44b_32 e :=
  complete_iff check_2b4bde82e44b_32 e
example : tests check_2b4bde82e44b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十五条（节选）　经鉴定为危险房屋的，房屋安全鉴定机构应当立即向县（市）区房屋安全行政主管部门通报，
立即办理
-/
def check_2b4bde82e44b_35 : Rule := ⟨.time, "经鉴定为危险房屋的，房屋安全鉴定机构", "立即", "向县（市）区房屋安全行政主管部门通报"⟩
theorem rule_2b4bde82e44b_35 (e : Evidence) :
    review check_2b4bde82e44b_35 e = .complete ↔ fulfilled check_2b4bde82e44b_35 e :=
  complete_iff check_2b4bde82e44b_35 e
example : tests check_2b4bde82e44b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十六条（节选）　施工结束后，应当及时清理现场，
及时办理
-/
def check_0ecadfda04d0_16 : Rule := ⟨.time, "施工结束后，", "及时", "清理现场"⟩
theorem rule_0ecadfda04d0_16 (e : Evidence) :
    review check_0ecadfda04d0_16 e = .complete ↔ fulfilled check_0ecadfda04d0_16 e :=
  complete_iff check_0ecadfda04d0_16 e
example : tests check_0ecadfda04d0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十二条（节选）　规划道路红线或者现状道路边线与合法建筑物外缘之间的开放式场地，其产权单位应当按照相关的法律、法规规定的标准管理和维修养护，
依指定依据办理
-/
def check_0ecadfda04d0_22 : Rule := ⟨.basis, "规划道路红线或者现状道路边线与合法建筑物外缘之间的开放式场地，其产权单位", "按照相关的法律、法规规定的标准", "管理和维修养护"⟩
theorem rule_0ecadfda04d0_22 (e : Evidence) :
    review check_0ecadfda04d0_22 e = .complete ↔ fulfilled check_0ecadfda04d0_22 e :=
  complete_iff check_0ecadfda04d0_22 e
example : tests check_0ecadfda04d0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十一条（节选）　进水水质、水量发生重大变化，可能影响污水处理厂正常运行的，城市污水处理运营单位应当及时向市市政设施行政主管部门和生态环境主管部门报告。
及时办理
-/
def check_0ecadfda04d0_51 : Rule := ⟨.time, "进水水质、水量发生重大变化，可能影响污水处理厂正常运行的，城市污水处理运营单位", "及时", "向市市政设施行政主管部门和生态环境主管部门报告"⟩
theorem rule_0ecadfda04d0_51 (e : Evidence) :
    review check_0ecadfda04d0_51 e = .complete ↔ fulfilled check_0ecadfda04d0_51 e :=
  complete_iff check_0ecadfda04d0_51 e
example : tests check_0ecadfda04d0_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第二十五条（节选）　对在动物疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品，县级以上人民政府应当按照国家规定给予补偿。
依指定依据办理
-/
def check_a3aea6a8be44_25 : Rule := ⟨.basis, "对在动物疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品，县级以上人民政府", "按照国家规定", "给予补偿"⟩
theorem rule_a3aea6a8be44_25 (e : Evidence) :
    review check_a3aea6a8be44_25 e = .complete ↔ fulfilled check_a3aea6a8be44_25 e :=
  complete_iff check_a3aea6a8be44_25 e
example : tests check_a3aea6a8be44_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三条（节选）　市、县（市）、区人民政府应当及时组织气象主管机构和其他有关部门开展灾情调查。
及时办理
-/
def check_bc61d3ffe012_3 : Rule := ⟨.time, "市、县（市）、区人民政府", "及时", "组织气象主管机构和其他有关部门开展灾情调查"⟩
theorem rule_bc61d3ffe012_3 (e : Evidence) :
    review check_bc61d3ffe012_3 e = .complete ↔ fulfilled check_bc61d3ffe012_3 e :=
  complete_iff check_bc61d3ffe012_3 e
example : tests check_bc61d3ffe012_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第五条（节选）　县（市）、区人民政府、开发区管委会应当定期组织气象灾害防御协理员、信息员培训，
周期办理
-/
def check_bc61d3ffe012_5 : Rule := ⟨.period, "县（市）、区人民政府、开发区管委会", "定期", "组织气象灾害防御协理员、信息员培训"⟩
theorem rule_bc61d3ffe012_5 (e : Evidence) :
    review check_bc61d3ffe012_5 e = .complete ↔ fulfilled check_bc61d3ffe012_5 e :=
  complete_iff check_bc61d3ffe012_5 e
example : tests check_bc61d3ffe012_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十四条（节选）　广播、电视、网络等新闻媒体和电信运营企业应当及时无偿向社会公众发布重大气象灾害预警信息。
及时办理
-/
def check_bc61d3ffe012_14 : Rule := ⟨.time, "广播、电视、网络等新闻媒体和电信运营企业", "及时", "无偿向社会公众发布重大气象灾害预警信息"⟩
theorem rule_bc61d3ffe012_14 (e : Evidence) :
    review check_bc61d3ffe012_14 e = .complete ↔ fulfilled check_bc61d3ffe012_14 e :=
  complete_iff check_bc61d3ffe012_14 e
example : tests check_bc61d3ffe012_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十七条（节选）　县（市）、区人民政府和开发区管理委员会应当定期通报河道管理情况，
周期办理
-/
def check_1730cf77969b_17 : Rule := ⟨.period, "县（市）、区人民政府和开发区管理委员会", "定期", "通报河道管理情况"⟩
theorem rule_1730cf77969b_17 (e : Evidence) :
    review check_1730cf77969b_17 e = .complete ↔ fulfilled check_1730cf77969b_17 e :=
  complete_iff check_1730cf77969b_17 e
example : tests check_1730cf77969b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十五条（节选）　山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，河道主管部门应当会同有关部门加强监测。
会同办理
-/
def check_1730cf77969b_25 : Rule := ⟨.joint, "山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，河道主管部门", "会同有关部门", "加强监测"⟩
theorem rule_1730cf77969b_25 (e : Evidence) :
    review check_1730cf77969b_25 e = .complete ↔ fulfilled check_1730cf77969b_25 e :=
  complete_iff check_1730cf77969b_25 e
example : tests check_1730cf77969b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十六条（节选）　市、县（市）区爱卫办应当定期向社会公布爱国卫生工作监督考核结果，
周期办理
-/
def check_331f7a43daa4_36 : Rule := ⟨.period, "市、县（市）区爱卫办", "定期", "向社会公布爱国卫生工作监督考核结果"⟩
theorem rule_331f7a43daa4_36 (e : Evidence) :
    review check_331f7a43daa4_36 e = .complete ↔ fulfilled check_331f7a43daa4_36 e :=
  complete_iff check_331f7a43daa4_36 e
example : tests check_331f7a43daa4_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十二条（节选）　业主入住达到50%以上时，街道办事处（乡镇人民政府）应当及时组织召开首次业主大会会议。
及时办理
-/
def check_eb7a7c354e0f_12 : Rule := ⟨.time, "业主入住达到50%以上时，街道办事处（乡镇人民政府）", "及时", "组织召开首次业主大会会议"⟩
theorem rule_eb7a7c354e0f_12 (e : Evidence) :
    review check_eb7a7c354e0f_12 e = .complete ↔ fulfilled check_eb7a7c354e0f_12 e :=
  complete_iff check_eb7a7c354e0f_12 e
example : tests check_eb7a7c354e0f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十六条（节选）　市价格行政主管部门应当会同物业行政主管部门根据物业管理服务等级标准、物业服务成本等因素，
会同办理
-/
def check_eb7a7c354e0f_56 : Rule := ⟨.joint, "市价格行政主管部门", "会同物业行政主管部门", "根据物业管理服务等级标准、物业服务成本等因素"⟩
theorem rule_eb7a7c354e0f_56 (e : Evidence) :
    review check_eb7a7c354e0f_56 e = .complete ↔ fulfilled check_eb7a7c354e0f_56 e :=
  complete_iff check_eb7a7c354e0f_56 e
example : tests check_eb7a7c354e0f_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第二十条（节选）　电梯维护保养单位发现电梯存在严重事故隐患的，应当立即通知电梯使用单位暂停使用电梯，
立即办理
-/
def check_757531087719_20 : Rule := ⟨.time, "电梯维护保养单位发现电梯存在严重事故隐患的，", "立即", "通知电梯使用单位暂停使用电梯"⟩
theorem rule_757531087719_20 (e : Evidence) :
    review check_757531087719_20 e = .complete ↔ fulfilled check_757531087719_20 e :=
  complete_iff check_757531087719_20 e
example : tests check_757531087719_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第八条（节选）　有关行政主管部门应当依照有关规定对已颁布实施地方标准、行业标准、国家标准或者国际标准中起主导作用的企业，
依指定依据办理
-/
def check_86bf61c1e355_8 : Rule := ⟨.basis, "有关行政主管部门", "依照有关规定", "对已颁布实施地方标准、行业标准、国家标准或者国际标准中起主导作用的企业"⟩
theorem rule_86bf61c1e355_8 (e : Evidence) :
    review check_86bf61c1e355_8 e = .complete ↔ fulfilled check_86bf61c1e355_8 e :=
  complete_iff check_86bf61c1e355_8 e
example : tests check_86bf61c1e355_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第七条（节选）　有关部门接到投诉举报后，应当及时进行调查处理，
及时办理
-/
def check_dd1d8ebdf679_7 : Rule := ⟨.time, "有关部门接到投诉举报后，", "及时", "进行调查处理"⟩
theorem rule_dd1d8ebdf679_7 (e : Evidence) :
    review check_dd1d8ebdf679_7 e = .complete ↔ fulfilled check_dd1d8ebdf679_7 e :=
  complete_iff check_dd1d8ebdf679_7 e
example : tests check_dd1d8ebdf679_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第十七条（节选）　餐厨垃圾排放单位向收运企业以及收运企业向处置企业移交餐厨垃圾时，应当如实填写转运联单，
如实提供
-/
def check_dd1d8ebdf679_17 : Rule := ⟨.truthful, "餐厨垃圾排放单位向收运企业以及收运企业向处置企业移交餐厨垃圾时，", "如实", "填写转运联单"⟩
theorem rule_dd1d8ebdf679_17 (e : Evidence) :
    review check_dd1d8ebdf679_17 e = .complete ↔ fulfilled check_dd1d8ebdf679_17 e :=
  complete_iff check_dd1d8ebdf679_17 e
example : tests check_dd1d8ebdf679_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
