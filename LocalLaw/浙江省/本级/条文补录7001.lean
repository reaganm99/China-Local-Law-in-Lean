import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十六条（节选）　省人民代表大会换届后，省长应当在两个月内提请省人大常委会任命新一届省人民政府秘书长、厅长（局长）、委员会（办公室）主任。
事项发生阶段核对
-/
def check_17a953c60732_16 : Rule :=
  ⟨"省人民代表大会换届", .after, "省长", .duty, "在两个月内提请省人大常委会任命新一届省人民政府秘书长、厅长（局长）、委员会（办公室）主任"⟩
theorem rule_17a953c60732_16 (e : Evidence) :
    (review check_17a953c60732_16 e = .missing ∨ review check_17a953c60732_16 e = .prohibited) ↔
    conflict check_17a953c60732_16 e := conflict_iff check_17a953c60732_16 e
example : tests check_17a953c60732_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十六条（节选）　主席团就议案和有关报告听取各代表团审议意见，进行讨论时，有关机关负责人应当到会，听取意见，回答询问。
事项发生阶段核对
-/
def check_c378060d1ceb_16 : Rule :=
  ⟨"主席团就议案和有关报告听取各代表团审议意见，进行讨论", .during, "有关机关负责人", .duty, "到会，听取意见，回答询问"⟩
theorem rule_c378060d1ceb_16 (e : Evidence) :
    (review check_c378060d1ceb_16 e = .missing ∨ review check_c378060d1ceb_16 e = .prohibited) ↔
    conflict check_c378060d1ceb_16 e := conflict_iff check_c378060d1ceb_16 e
example : tests check_c378060d1ceb_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十六条（节选）　财政经济委员会进行审查时，有关机关负责人应当到会，听取意见，回答询问。
事项发生阶段核对
-/
def check_c378060d1ceb_36 : Rule :=
  ⟨"财政经济委员会进行审查", .during, "有关机关负责人", .duty, "到会，听取意见，回答询问"⟩
theorem rule_c378060d1ceb_36 (e : Evidence) :
    (review check_c378060d1ceb_36 e = .missing ∨ review check_c378060d1ceb_36 e = .prohibited) ↔
    conflict check_c378060d1ceb_36 e := conflict_iff check_c378060d1ceb_36 e
example : tests check_c378060d1ceb_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第三十八条（节选）　政府设立的研究开发机构、高等院校对其持有的科技成果的转化，未与科技成果完成人签订实施协议，且在专利授权后或者其他科技成果登记备案后超过一年未组织实施、转让或者作价投资的，科技成果完成人可以自行实施或者与他人合作实施该项科技成果，所得收益归科技成果完成人所有。
条件与规范方向核对
-/
def check_5ba7229fe39b_38 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校对其持有的科技成果的转化，未与科技成果完成人签订实施协议，且在专利授权后或者其他科技成果登记备案后超过一年未组织实施、转让或者作价投资", .condition, "科技成果完成人", .option, "自行实施或者与他人合作实施该项科技成果，所得收益归科技成果完成人所有"⟩
theorem rule_5ba7229fe39b_38 (e : Evidence) :
    (review check_5ba7229fe39b_38 e = .missing ∨ review check_5ba7229fe39b_38 e = .prohibited) ↔
    conflict check_5ba7229fe39b_38 e := conflict_iff check_5ba7229fe39b_38 e
example : tests check_5ba7229fe39b_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二十八条（节选）　尚未进入诉讼程序的案件，当事人为解决举证中的专门性问题需要鉴定的，可以自行委托司法鉴定机构鉴定。
条件与规范方向核对
-/
def check_e4ea9ff0f7c0_28 : Rule :=
  ⟨"尚未进入诉讼程序的案件，当事人为解决举证中的专门性问题需要鉴定", .condition, "", .option, "自行委托司法鉴定机构鉴定"⟩
theorem rule_e4ea9ff0f7c0_28 (e : Evidence) :
    (review check_e4ea9ff0f7c0_28 e = .missing ∨ review check_e4ea9ff0f7c0_28 e = .prohibited) ↔
    conflict check_e4ea9ff0f7c0_28 e := conflict_iff check_e4ea9ff0f7c0_28 e
example : tests check_e4ea9ff0f7c0_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十九条（节选）　司法鉴定人在执业活动中，因故意或者重大过失给当事人造成损失的，其所在的司法鉴定机构应当承担法律责任。
条件与规范方向核对
-/
def check_e4ea9ff0f7c0_49 : Rule :=
  ⟨"司法鉴定人在执业活动中，因故意或者重大过失给当事人造成损失", .condition, "其所在的司法鉴定机构", .duty, "承担法律责任"⟩
theorem rule_e4ea9ff0f7c0_49 (e : Evidence) :
    (review check_e4ea9ff0f7c0_49 e = .missing ∨ review check_e4ea9ff0f7c0_49 e = .prohibited) ↔
    conflict check_e4ea9ff0f7c0_49 e := conflict_iff check_e4ea9ff0f7c0_49 e
example : tests check_e4ea9ff0f7c0_49 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十九条（节选）　农村村民经批准易地建造住宅的，原宅基地应当交还农村集体经济组织；
条件与规范方向核对
-/
def check_e17812b3f9ad_59 : Rule :=
  ⟨"农村村民经批准易地建造住宅", .condition, "原宅基地", .duty, "交还农村集体经济组织"⟩
theorem rule_e17812b3f9ad_59 (e : Evidence) :
    (review check_e17812b3f9ad_59 e = .missing ∨ review check_e17812b3f9ad_59 e = .prohibited) ↔
    conflict check_e17812b3f9ad_59 e := conflict_iff check_e17812b3f9ad_59 e
example : tests check_e17812b3f9ad_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十八条（节选）　违反土地管理法律、法规规定，自然资源主管部门依法以土地复垦费为基数处以罚款的，土地复垦费的数额应当综合考虑损毁前的土地类型、实际损毁面积、损毁程度、复垦标准、复垦用途和完成复垦任务所需的工程量等因素确定。
条件与规范方向核对
-/
def check_e17812b3f9ad_68 : Rule :=
  ⟨"违反土地管理法律、法规规定，自然资源主管部门依法以土地复垦费为基数处以罚款", .condition, "土地复垦费的数额", .duty, "综合考虑损毁前的土地类型、实际损毁面积、损毁程度、复垦标准、复垦用途和完成复垦任务所需的工程量等因素确定"⟩
theorem rule_e17812b3f9ad_68 (e : Evidence) :
    (review check_e17812b3f9ad_68 e = .missing ∨ review check_e17812b3f9ad_68 e = .prohibited) ↔
    conflict check_e17812b3f9ad_68 e := conflict_iff check_e17812b3f9ad_68 e
example : tests check_e17812b3f9ad_68 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第六十三条（节选）　排污单位拒不履行县级以上人民政府及有关部门依法作出的责令停业、关闭、停产整治决定，继续违法生产的，县级以上人民政府可以作出停止或者限制向排污单位供水、供电、供气的决定。
条件与规范方向核对
-/
def check_54f0da2e9810_63 : Rule :=
  ⟨"排污单位拒不履行县级以上人民政府及有关部门依法作出的责令停业、关闭、停产整治决定，继续违法生产", .condition, "县级以上人民政府", .option, "作出停止或者限制向排污单位供水、供电、供气的决定"⟩
theorem rule_54f0da2e9810_63 (e : Evidence) :
    (review check_54f0da2e9810_63 e = .missing ∨ review check_54f0da2e9810_63 e = .prohibited) ↔
    conflict check_54f0da2e9810_63 e := conflict_iff check_54f0da2e9810_63 e
example : tests check_54f0da2e9810_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十五条（节选）　教练用的大型载货汽车在教练时，车厢安装栏栅和固定座位后可以核载一至六名学员。
事项发生阶段核对
-/
def check_8466f6c8c5a3_45 : Rule :=
  ⟨"教练用的大型载货汽车在教练", .during, "车厢安装栏栅和固定座位后", .option, "核载一至六名学员"⟩
theorem rule_8466f6c8c5a3_45 (e : Evidence) :
    (review check_8466f6c8c5a3_45 e = .missing ∨ review check_8466f6c8c5a3_45 e = .prohibited) ↔
    conflict check_8466f6c8c5a3_45 e := conflict_iff check_8466f6c8c5a3_45 e
example : tests check_8466f6c8c5a3_45 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十一条（节选）　业主提供的材料和设备不符合合同约定的，承包商有权拒绝接受。
条件与规范方向核对
-/
def check_f1f575bc8621_11 : Rule :=
  ⟨"业主提供的材料和设备不符合合同约定", .condition, "承包商", .right, "拒绝接受"⟩
theorem rule_f1f575bc8621_11 (e : Evidence) :
    (review check_f1f575bc8621_11 e = .missing ∨ review check_f1f575bc8621_11 e = .prohibited) ↔
    conflict check_f1f575bc8621_11 e := conflict_iff check_f1f575bc8621_11 e
example : tests check_f1f575bc8621_11 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十四条（节选）　经依法批准，迁移文物保护单位、文物保护点的，其迁移方案必须报经相应的文物行政部门批准。
条件与规范方向核对
-/
def check_50e39c7537f2_24 : Rule :=
  ⟨"经依法批准，迁移文物保护单位、文物保护点", .condition, "其迁移方案", .duty, "报经相应的文物行政部门批准"⟩
theorem rule_50e39c7537f2_24 (e : Evidence) :
    (review check_50e39c7537f2_24 e = .missing ∨ review check_50e39c7537f2_24 e = .prohibited) ↔
    conflict check_50e39c7537f2_24 e := conflict_iff check_50e39c7537f2_24 e
example : tests check_50e39c7537f2_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十四条（节选）　城镇污水集中处理设施接纳工业废水的，其处理设施应当具备相应的处理能力。
条件与规范方向核对
-/
def check_f995474ca4e9_34 : Rule :=
  ⟨"城镇污水集中处理设施接纳工业废水", .condition, "其处理设施", .duty, "具备相应的处理能力"⟩
theorem rule_f995474ca4e9_34 (e : Evidence) :
    (review check_f995474ca4e9_34 e = .missing ∨ review check_f995474ca4e9_34 e = .prohibited) ↔
    conflict check_f995474ca4e9_34 e := conflict_iff check_f995474ca4e9_34 e
example : tests check_f995474ca4e9_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十一条（节选）　对符合本条例第九条第二款规定条件的，本级人民政府应当核发养殖证。
条件与规范方向核对
-/
def check_1ff1733f35b3_11 : Rule :=
  ⟨"对符合本条例第九条第二款规定条件", .condition, "本级人民政府", .duty, "核发养殖证"⟩
theorem rule_1ff1733f35b3_11 (e : Evidence) :
    (review check_1ff1733f35b3_11 e = .missing ∨ review check_1ff1733f35b3_11 e = .prohibited) ↔
    conflict check_1ff1733f35b3_11 e := conflict_iff check_1ff1733f35b3_11 e
example : tests check_1ff1733f35b3_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十八条（节选）　物业服务合同终止时，物业服务人应当将本条例第二十五条第一款规定的资料和物业服务用房等交还给业主委员会。
事项发生阶段核对
-/
def check_5c9164b4ade8_38 : Rule :=
  ⟨"物业服务合同终止", .during, "物业服务人", .duty, "将本条例第二十五条第一款规定的资料和物业服务用房等交还给业主委员会"⟩
theorem rule_5c9164b4ade8_38 (e : Evidence) :
    (review check_5c9164b4ade8_38 e = .missing ∨ review check_5c9164b4ade8_38 e = .prohibited) ↔
    conflict check_5c9164b4ade8_38 e := conflict_iff check_5c9164b4ade8_38 e
example : tests check_5c9164b4ade8_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十七条（节选）　投资主管部门核准电源项目、储能项目前，应当就电源项目、储能项目的电网接入方案征求供电企业的意见。
事项发生阶段核对
-/
def check_db3c70e51283_17 : Rule :=
  ⟨"投资主管部门核准电源项目、储能项目", .before, "", .duty, "就电源项目、储能项目的电网接入方案征求供电企业的意见"⟩
theorem rule_db3c70e51283_17 (e : Evidence) :
    (review check_db3c70e51283_17 e = .missing ∨ review check_db3c70e51283_17 e = .prohibited) ↔
    conflict check_db3c70e51283_17 e := conflict_iff check_db3c70e51283_17 e
example : tests check_db3c70e51283_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十八条（节选）　从事机动车维修经营的，其场地、设施设备、技术人员、管理制度以及环境保护措施应当符合机动车维修业经营的有关标准和要求。
条件与规范方向核对
-/
def check_d5b278273081_48 : Rule :=
  ⟨"从事机动车维修经营", .condition, "其场地、设施设备、技术人员、管理制度以及环境保护措施", .duty, "符合机动车维修业经营的有关标准和要求"⟩
theorem rule_d5b278273081_48 (e : Evidence) :
    (review check_d5b278273081_48 e = .missing ∨ review check_d5b278273081_48 e = .prohibited) ↔
    conflict check_d5b278273081_48 e := conflict_iff check_d5b278273081_48 e
example : tests check_d5b278273081_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
