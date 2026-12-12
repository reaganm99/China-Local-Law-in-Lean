import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第十八条（节选）　学校收到反映有中小学生存在明显自杀倾向、自残行为的，以及言语、情绪或者行为明显异常的，应当及时了解情况，
及时办理
-/
def check_bdab1d75184a_18 : Rule := ⟨.time, "学校收到反映有中小学生存在明显自杀倾向、自残行为的，以及言语、情绪或者行为明显异常的，", "及时", "了解情况"⟩
theorem rule_bdab1d75184a_18 (e : Evidence) :
    review check_bdab1d75184a_18 e = .complete ↔ fulfilled check_bdab1d75184a_18 e :=
  complete_iff check_bdab1d75184a_18 e
example : tests check_bdab1d75184a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十二条（节选）　疑似有精神障碍的成年学生发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在学校、当地公安机关应当立即采取措施予以制止，
立即办理
-/
def check_bdab1d75184a_22 : Rule := ⟨.time, "疑似有精神障碍的成年学生发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，其近亲属、所在学校、当地公安机关", "立即", "采取措施予以制止"⟩
theorem rule_bdab1d75184a_22 (e : Evidence) :
    review check_bdab1d75184a_22 e = .complete ↔ fulfilled check_bdab1d75184a_22 e :=
  complete_iff check_bdab1d75184a_22 e
example : tests check_bdab1d75184a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十四条（节选）　市教育行政主管部门应当会同卫生健康部门制定精神或者心理健康问题学生复学办法。
会同办理
-/
def check_bdab1d75184a_24 : Rule := ⟨.joint, "市教育行政主管部门", "会同卫生健康部门", "制定精神或者心理健康问题学生复学办法"⟩
theorem rule_bdab1d75184a_24 (e : Evidence) :
    review check_bdab1d75184a_24 e = .complete ↔ fulfilled check_bdab1d75184a_24 e :=
  complete_iff check_bdab1d75184a_24 e
example : tests check_bdab1d75184a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十九条（节选）　管委会应当会同属地区人民政府制定公布临空经济区产业发展规划和重点产业指导目录。
会同办理
-/
def check_4c678874e1e1_19 : Rule := ⟨.joint, "管委会", "会同属地区人民政府", "制定公布临空经济区产业发展规划和重点产业指导目录"⟩
theorem rule_4c678874e1e1_19 (e : Evidence) :
    review check_4c678874e1e1_19 e = .complete ↔ fulfilled check_4c678874e1e1_19 e :=
  complete_iff check_4c678874e1e1_19 e
example : tests check_4c678874e1e1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第八条（节选）　政府投资的人民防空工程、设施应当按照《广州市政府投资管理条例》等有关规定进行投资建设。
依指定依据办理
-/
def check_12a0c7c9fe66_8 : Rule := ⟨.basis, "政府投资的人民防空工程、设施", "按照《广州市政府投资管理条例》等有关规定", "进行投资建设"⟩
theorem rule_12a0c7c9fe66_8 (e : Evidence) :
    review check_12a0c7c9fe66_8 e = .complete ↔ fulfilled check_12a0c7c9fe66_8 e :=
  complete_iff check_12a0c7c9fe66_8 e
example : tests check_12a0c7c9fe66_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十一条（节选）　市、区人民政府及其有关部门应当按照国家规定实行统一的市场准入负面清单制度。
依指定依据办理
-/
def check_0b518ae15e59_11 : Rule := ⟨.basis, "市、区人民政府及其有关部门", "按照国家规定", "实行统一的市场准入负面清单制度"⟩
theorem rule_0b518ae15e59_11 (e : Evidence) :
    review check_0b518ae15e59_11 e = .complete ↔ fulfilled check_0b518ae15e59_11 e :=
  complete_iff check_0b518ae15e59_11 e
example : tests check_0b518ae15e59_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十八条（节选）　市人民政府应当及时向社会公布清单并进行动态调整。
及时办理
-/
def check_0b518ae15e59_38 : Rule := ⟨.time, "市人民政府", "及时", "向社会公布清单并进行动态调整"⟩
theorem rule_0b518ae15e59_38 (e : Evidence) :
    review check_0b518ae15e59_38 e = .complete ↔ fulfilled check_0b518ae15e59_38 e :=
  complete_iff check_0b518ae15e59_38 e
example : tests check_0b518ae15e59_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十四条（节选）　气象条件不符合低空安全飞行气象标准的，市级低空飞行综合管理服务平台应当立即通知开展低空飞行活动的单位和个人暂停低空飞行活动，
立即办理
-/
def check_565ba11932a5_14 : Rule := ⟨.time, "气象条件不符合低空安全飞行气象标准的，市级低空飞行综合管理服务平台", "立即", "通知开展低空飞行活动的单位和个人暂停低空飞行活动"⟩
theorem rule_565ba11932a5_14 (e : Evidence) :
    review check_565ba11932a5_14 e = .complete ↔ fulfilled check_565ba11932a5_14 e :=
  complete_iff check_565ba11932a5_14 e
example : tests check_565ba11932a5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十四条（节选）　在发生或者可能发生国家安全数据以及个人隐私数据泄露、篡改、丢失和损毁的情况时，相关单位和个人应当立即采取补救措施，
立即办理
-/
def check_565ba11932a5_34 : Rule := ⟨.time, "在发生或者可能发生国家安全数据以及个人隐私数据泄露、篡改、丢失和损毁的情况时，相关单位和个人", "立即", "采取补救措施"⟩
theorem rule_565ba11932a5_34 (e : Evidence) :
    review check_565ba11932a5_34 e = .complete ↔ fulfilled check_565ba11932a5_34 e :=
  complete_iff check_565ba11932a5_34 e
example : tests check_565ba11932a5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第二十三条（节选）　由供水单位负责管理维护的供水设施发生水管爆裂、折断等事故的，供水单位应当立即组织抢修，
立即办理
-/
def check_4e2181b9fd90_23 : Rule := ⟨.time, "由供水单位负责管理维护的供水设施发生水管爆裂、折断等事故的，供水单位", "立即", "组织抢修"⟩
theorem rule_4e2181b9fd90_23 (e : Evidence) :
    review check_4e2181b9fd90_23 e = .complete ↔ fulfilled check_4e2181b9fd90_23 e :=
  complete_iff check_4e2181b9fd90_23 e
example : tests check_4e2181b9fd90_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二十九条（节选）　与会人员的意见和建议应当如实记录、完整存档，
如实提供
-/
def check_d6ee9170b8fc_29 : Rule := ⟨.truthful, "与会人员的意见和建议", "如实", "记录、完整存档"⟩
theorem rule_d6ee9170b8fc_29 (e : Evidence) :
    review check_d6ee9170b8fc_29 e = .complete ↔ fulfilled check_d6ee9170b8fc_29 e :=
  complete_iff check_d6ee9170b8fc_29 e
example : tests check_d6ee9170b8fc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十九条（节选）　国家、省级行政执法主体尚未制定行政执法自由裁量基准的行政执法事项，市级行政执法主体应当及时制定、发布行政执法自由裁量基准，
及时办理
-/
def check_d6ee9170b8fc_39 : Rule := ⟨.time, "国家、省级行政执法主体尚未制定行政执法自由裁量基准的行政执法事项，市级行政执法主体", "及时", "制定、发布行政执法自由裁量基准"⟩
theorem rule_d6ee9170b8fc_39 (e : Evidence) :
    review check_d6ee9170b8fc_39 e = .complete ↔ fulfilled check_d6ee9170b8fc_39 e :=
  complete_iff check_d6ee9170b8fc_39 e
example : tests check_d6ee9170b8fc_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十八条（节选）　市、区、镇人民政府应当每年向同级党委、同级人民代表大会常务委员会和上一级人民政府报告上一年度法治政府建设情况。
逐年办理
-/
def check_d6ee9170b8fc_48 : Rule := ⟨.period, "市、区、镇人民政府", "每年", "向同级党委、同级人民代表大会常务委员会和上一级人民政府报告上一年度法治政府建设情况"⟩
theorem rule_d6ee9170b8fc_48 (e : Evidence) :
    review check_d6ee9170b8fc_48 e = .complete ↔ fulfilled check_d6ee9170b8fc_48 e :=
  complete_iff check_d6ee9170b8fc_48 e
example : tests check_d6ee9170b8fc_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十一条（节选）　市、区人民政府应当按时向本级人民代表大会常务委员会提出有关重大事项的议案，
按时办理
-/
def check_d6ee9170b8fc_51 : Rule := ⟨.time, "市、区人民政府", "按时", "向本级人民代表大会常务委员会提出有关重大事项的议案"⟩
theorem rule_d6ee9170b8fc_51 (e : Evidence) :
    review check_d6ee9170b8fc_51 e = .complete ↔ fulfilled check_d6ee9170b8fc_51 e :=
  complete_iff check_d6ee9170b8fc_51 e
example : tests check_d6ee9170b8fc_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第七条（节选）　市信息化主管部门应当会同公安、国家安全、保密等相关行政管理部门建立信息安全情况通报和应急处理协调机制。
会同办理
-/
def check_ee33a9bef93f_7 : Rule := ⟨.joint, "市信息化主管部门", "会同公安、国家安全、保密等相关行政管理部门", "建立信息安全情况通报和应急处理协调机制"⟩
theorem rule_ee33a9bef93f_7 (e : Evidence) :
    review check_ee33a9bef93f_7 e = .complete ↔ fulfilled check_ee33a9bef93f_7 e :=
  complete_iff check_ee33a9bef93f_7 e
example : tests check_ee33a9bef93f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十四条（节选）　市、区信息化主管部门应当及时向社会公布信息化发展规划及其执行情况，
及时办理
-/
def check_ee33a9bef93f_14 : Rule := ⟨.time, "市、区信息化主管部门", "及时", "向社会公布信息化发展规划及其执行情况"⟩
theorem rule_ee33a9bef93f_14 (e : Evidence) :
    review check_ee33a9bef93f_14 e = .complete ↔ fulfilled check_ee33a9bef93f_14 e :=
  complete_iff check_ee33a9bef93f_14 e
example : tests check_ee33a9bef93f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十条（节选）　市、区信息化主管部门应当会同同级人力资源和社会保障行政管理部门根据信息化发展的需要，
会同办理
-/
def check_ee33a9bef93f_30 : Rule := ⟨.joint, "市、区信息化主管部门", "会同同级人力资源和社会保障行政管理部门", "根据信息化发展的需要"⟩
theorem rule_ee33a9bef93f_30 (e : Evidence) :
    review check_ee33a9bef93f_30 e = .complete ↔ fulfilled check_ee33a9bef93f_30 e :=
  complete_iff check_ee33a9bef93f_30 e
example : tests check_ee33a9bef93f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十二条（节选）　市、区信息化主管部门应当定期组织开展信息技术交流、信息化成果展示及应用推广。
周期办理
-/
def check_ee33a9bef93f_42 : Rule := ⟨.period, "市、区信息化主管部门", "定期", "组织开展信息技术交流、信息化成果展示及应用推广"⟩
theorem rule_ee33a9bef93f_42 (e : Evidence) :
    review check_ee33a9bef93f_42 e = .complete ↔ fulfilled check_ee33a9bef93f_42 e :=
  complete_iff check_ee33a9bef93f_42 e
example : tests check_ee33a9bef93f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二十条（节选）　已经投入使用的停车场存在交通安全严重隐患的，公安机关交通管理部门应当及时向区人民政府提出防范交通事故、消除隐患的建议，
及时办理
-/
def check_bf1f06d0e7b9_20 : Rule := ⟨.time, "已经投入使用的停车场存在交通安全严重隐患的，公安机关交通管理部门", "及时", "向区人民政府提出防范交通事故、消除隐患的建议"⟩
theorem rule_bf1f06d0e7b9_20 (e : Evidence) :
    review check_bf1f06d0e7b9_20 e = .complete ↔ fulfilled check_bf1f06d0e7b9_20 e :=
  complete_iff check_bf1f06d0e7b9_20 e
example : tests check_bf1f06d0e7b9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二十五条（节选）　区交通运输行政主管部门应当每年将道路停车泊位使用费收取情况向社会公开。
逐年办理
-/
def check_bf1f06d0e7b9_25 : Rule := ⟨.period, "区交通运输行政主管部门", "每年", "将道路停车泊位使用费收取情况向社会公开"⟩
theorem rule_bf1f06d0e7b9_25 (e : Evidence) :
    review check_bf1f06d0e7b9_25 e = .complete ↔ fulfilled check_bf1f06d0e7b9_25 e :=
  complete_iff check_bf1f06d0e7b9_25 e
example : tests check_bf1f06d0e7b9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第十六条（节选）　举办大型全民健身活动和高危险性体育活动，应当按照国家和省的有关规定制定可行的安全保障措施以及突发事件应急预案。
依指定依据办理
-/
def check_f8e710213dd4_16 : Rule := ⟨.basis, "举办大型全民健身活动和高危险性体育活动，", "按照国家和省的有关规定", "制定可行的安全保障措施以及突发事件应急预案"⟩
theorem rule_f8e710213dd4_16 (e : Evidence) :
    review check_f8e710213dd4_16 e = .complete ↔ fulfilled check_f8e710213dd4_16 e :=
  complete_iff check_f8e710213dd4_16 e
example : tests check_f8e710213dd4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第六条（节选）　鼓励和支持国内外自然人、法人或者其他组织兴办公益性图书馆，与公共图书馆合作提供或者单独提供公益性阅读服务，各级人民政府应当依照有关法律、法规的规定给予支持。
依指定依据办理
-/
def check_c0555304d246_6 : Rule := ⟨.basis, "鼓励和支持国内外自然人、法人或者其他组织兴办公益性图书馆，与公共图书馆合作提供或者单独提供公益性阅读服务，各级人民政府", "依照有关法律、法规的规定", "给予支持"⟩
theorem rule_c0555304d246_6 (e : Evidence) :
    review check_c0555304d246_6 e = .complete ↔ fulfilled check_c0555304d246_6 e :=
  complete_iff check_c0555304d246_6 e
example : tests check_c0555304d246_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十七条（节选）　古籍和其他珍贵、易损文献信息资源，应当按照法律、法规的规定采取保护措施，
依指定依据办理
-/
def check_c0555304d246_47 : Rule := ⟨.basis, "古籍和其他珍贵、易损文献信息资源，", "按照法律、法规的规定", "采取保护措施"⟩
theorem rule_c0555304d246_47 (e : Evidence) :
    review check_c0555304d246_47 e = .complete ↔ fulfilled check_c0555304d246_47 e :=
  complete_iff check_c0555304d246_47 e
example : tests check_c0555304d246_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十三条（节选）　交通行政主管部门应当会同公安、城乡规划行政管理部门根据城市道路的实际状况，
会同办理
-/
def check_ac70a1a9a5c4_13 : Rule := ⟨.joint, "交通行政主管部门", "会同公安、城乡规划行政管理部门", "根据城市道路的实际状况"⟩
theorem rule_ac70a1a9a5c4_13 (e : Evidence) :
    review check_ac70a1a9a5c4_13 e = .complete ↔ fulfilled check_ac70a1a9a5c4_13 e :=
  complete_iff check_ac70a1a9a5c4_13 e
example : tests check_ac70a1a9a5c4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第三十九条（节选）　车辆在运营过程中发生故障不能正常行驶时，驾驶员应当及时安排乘客免费换乘同线路的公共汽车电车；
及时办理
-/
def check_ac70a1a9a5c4_39 : Rule := ⟨.time, "车辆在运营过程中发生故障不能正常行驶时，驾驶员", "及时", "安排乘客免费换乘同线路的公共汽车电车"⟩
theorem rule_ac70a1a9a5c4_39 (e : Evidence) :
    review check_ac70a1a9a5c4_39 e = .complete ↔ fulfilled check_ac70a1a9a5c4_39 e :=
  complete_iff check_ac70a1a9a5c4_39 e
example : tests check_ac70a1a9a5c4_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十九条（节选）　园林行政主管部门应当定期检查、监督公园管理机构的日常安全管理工作。
周期办理
-/
def check_7f49e8eb3eca_29 : Rule := ⟨.period, "园林行政主管部门", "定期", "检查、监督公园管理机构的日常安全管理工作"⟩
theorem rule_7f49e8eb3eca_29 (e : Evidence) :
    review check_7f49e8eb3eca_29 e = .complete ↔ fulfilled check_7f49e8eb3eca_29 e :=
  complete_iff check_7f49e8eb3eca_29 e
example : tests check_7f49e8eb3eca_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第三十九条（节选）　实行门票收费的公园，应当按照有关规定对儿童、老年人、学生、残疾人和现役军人等特定群体实行免费或者其他优惠，
依指定依据办理
-/
def check_7f49e8eb3eca_39 : Rule := ⟨.basis, "实行门票收费的公园，", "按照有关规定", "对儿童、老年人、学生、残疾人和现役军人等特定群体实行免费或者其他优惠"⟩
theorem rule_7f49e8eb3eca_39 (e : Evidence) :
    review check_7f49e8eb3eca_39 e = .complete ↔ fulfilled check_7f49e8eb3eca_39 e :=
  complete_iff check_7f49e8eb3eca_39 e
example : tests check_7f49e8eb3eca_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第七条（节选）　市卫生健康部门应当会同民政、医疗保障、残疾人联合会等部门制定全市统一的老年人照护需求综合评估管理办法。
会同办理
-/
def check_9082bdd79955_7 : Rule := ⟨.joint, "市卫生健康部门", "会同民政、医疗保障、残疾人联合会等部门", "制定全市统一的老年人照护需求综合评估管理办法"⟩
theorem rule_9082bdd79955_7 (e : Evidence) :
    review check_9082bdd79955_7 e = .complete ↔ fulfilled check_9082bdd79955_7 e :=
  complete_iff check_9082bdd79955_7 e
example : tests check_9082bdd79955_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十一条（节选）　政府资金资助情况应当及时向社会公开，
及时办理
-/
def check_9082bdd79955_61 : Rule := ⟨.time, "政府资金资助情况", "及时", "向社会公开"⟩
theorem rule_9082bdd79955_61 (e : Evidence) :
    review check_9082bdd79955_61 e = .complete ↔ fulfilled check_9082bdd79955_61 e :=
  complete_iff check_9082bdd79955_61 e
example : tests check_9082bdd79955_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十四条（节选）　南沙新区管理机构应当每年将南沙新区国有土地使用权出让、租赁收益及其使用情况向社会公布。
逐年办理
-/
def check_2779f59e98d6_24 : Rule := ⟨.period, "南沙新区管理机构", "每年", "将南沙新区国有土地使用权出让、租赁收益及其使用情况向社会公布"⟩
theorem rule_2779f59e98d6_24 (e : Evidence) :
    review check_2779f59e98d6_24 e = .complete ↔ fulfilled check_2779f59e98d6_24 e :=
  complete_iff check_2779f59e98d6_24 e
example : tests check_2779f59e98d6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十七条（节选）　市文物行政主管部门应当定期公布本市博物馆的名录。
周期办理
-/
def check_a7d4bffbd845_17 : Rule := ⟨.period, "市文物行政主管部门", "定期", "公布本市博物馆的名录"⟩
theorem rule_a7d4bffbd845_17 (e : Evidence) :
    review check_a7d4bffbd845_17 e = .complete ↔ fulfilled check_a7d4bffbd845_17 e :=
  complete_iff check_a7d4bffbd845_17 e
example : tests check_a7d4bffbd845_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十九条（节选）　博物馆应当定期对保障藏品安全的设备和设施进行检查、维护，
周期办理
-/
def check_a7d4bffbd845_29 : Rule := ⟨.period, "博物馆", "定期", "对保障藏品安全的设备和设施进行检查、维护"⟩
theorem rule_a7d4bffbd845_29 (e : Evidence) :
    review check_a7d4bffbd845_29 e = .complete ↔ fulfilled check_a7d4bffbd845_29 e :=
  complete_iff check_a7d4bffbd845_29 e
example : tests check_a7d4bffbd845_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十七条（节选）　国有博物馆应当定期组织义务讲解，
周期办理
-/
def check_a7d4bffbd845_37 : Rule := ⟨.period, "国有博物馆", "定期", "组织义务讲解"⟩
theorem rule_a7d4bffbd845_37 (e : Evidence) :
    review check_a7d4bffbd845_37 e = .complete ↔ fulfilled check_a7d4bffbd845_37 e :=
  complete_iff check_a7d4bffbd845_37 e
example : tests check_a7d4bffbd845_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十条（节选）　市教育行政管理部门应当会同市文物行政主管部门制定规范性文件，
会同办理
-/
def check_a7d4bffbd845_40 : Rule := ⟨.joint, "市教育行政管理部门", "会同市文物行政主管部门", "制定规范性文件"⟩
theorem rule_a7d4bffbd845_40 (e : Evidence) :
    review check_a7d4bffbd845_40 e = .complete ↔ fulfilled check_a7d4bffbd845_40 e :=
  complete_iff check_a7d4bffbd845_40 e
example : tests check_a7d4bffbd845_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十二条（节选）　本市建立历史文化名城保护体检评估制度，市人民政府应当每年组织对保护利用状况进行体检，
逐年办理
-/
def check_f9130055c8cc_52 : Rule := ⟨.period, "本市建立历史文化名城保护体检评估制度，市人民政府", "每年", "组织对保护利用状况进行体检"⟩
theorem rule_f9130055c8cc_52 (e : Evidence) :
    review check_f9130055c8cc_52 e = .complete ↔ fulfilled check_f9130055c8cc_52 e :=
  complete_iff check_f9130055c8cc_52 e
example : tests check_f9130055c8cc_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十条（节选）　市、区人民政府应当每年向本级人民代表大会常务委员会报告上一年度国土空间规划的实施情况，
逐年办理
-/
def check_394abda6a156_60 : Rule := ⟨.period, "市、区人民政府", "每年", "向本级人民代表大会常务委员会报告上一年度国土空间规划的实施情况"⟩
theorem rule_394abda6a156_60 (e : Evidence) :
    review check_394abda6a156_60 e = .complete ↔ fulfilled check_394abda6a156_60 e :=
  complete_iff check_394abda6a156_60 e
example : tests check_394abda6a156_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十二条（节选）　市、区人民政府应当每年组织国土空间规划城市体检。
逐年办理
-/
def check_394abda6a156_62 : Rule := ⟨.period, "市、区人民政府", "每年", "组织国土空间规划城市体检"⟩
theorem rule_394abda6a156_62 (e : Evidence) :
    review check_394abda6a156_62 e = .complete ↔ fulfilled check_394abda6a156_62 e :=
  complete_iff check_394abda6a156_62 e
example : tests check_394abda6a156_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第九条（节选）　民政部门和有关专业主管部门应当及时向社会公布命名、更名和销名的地名信息，
及时办理
-/
def check_0bddd17f4d7f_9 : Rule := ⟨.time, "民政部门和有关专业主管部门", "及时", "向社会公布命名、更名和销名的地名信息"⟩
theorem rule_0bddd17f4d7f_9 (e : Evidence) :
    review check_0bddd17f4d7f_9 e = .complete ↔ fulfilled check_0bddd17f4d7f_9 e :=
  complete_iff check_0bddd17f4d7f_9 e
example : tests check_0bddd17f4d7f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十一条（节选）　民政部门、公安机关接到举报后，应当及时依法处理，
及时办理
-/
def check_0bddd17f4d7f_21 : Rule := ⟨.time, "民政部门、公安机关接到举报后，", "及时", "依法处理"⟩
theorem rule_0bddd17f4d7f_21 (e : Evidence) :
    review check_0bddd17f4d7f_21 e = .complete ↔ fulfilled check_0bddd17f4d7f_21 e :=
  complete_iff check_0bddd17f4d7f_21 e
example : tests check_0bddd17f4d7f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十六条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、常务委员会网站以及《广州日报》上刊载。
及时办理
-/
def check_c864b564e634_66 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报、常务委员会网站以及《广州日报》上刊载"⟩
theorem rule_c864b564e634_66 (e : Evidence) :
    review check_c864b564e634_66 e = .complete ↔ fulfilled check_c864b564e634_66 e :=
  complete_iff check_c864b564e634_66 e
example : tests check_c864b564e634_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第九条（节选）　市住房城乡建设行政主管部门应当会同财政、税务等行政管理部门编制城中村改造项目按规定享受的减免等优惠政策清单并及时公开。
会同办理
-/
def check_b0f3d1000090_9 : Rule := ⟨.joint, "市住房城乡建设行政主管部门", "会同财政、税务等行政管理部门", "编制城中村改造项目按规定享受的减免等优惠政策清单并及时公开"⟩
theorem rule_b0f3d1000090_9 (e : Evidence) :
    review check_b0f3d1000090_9 e = .complete ↔ fulfilled check_b0f3d1000090_9 e :=
  complete_iff check_b0f3d1000090_9 e
example : tests check_b0f3d1000090_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十条（节选）　市住房城乡建设行政主管部门应当会同市规划和自然资源部门制定城中村改造拆除新建、拆整结合和整治提升工作导则，
会同办理
-/
def check_b0f3d1000090_10 : Rule := ⟨.joint, "市住房城乡建设行政主管部门", "会同市规划和自然资源部门", "制定城中村改造拆除新建、拆整结合和整治提升工作导则"⟩
theorem rule_b0f3d1000090_10 (e : Evidence) :
    review check_b0f3d1000090_10 e = .complete ↔ fulfilled check_b0f3d1000090_10 e :=
  complete_iff check_b0f3d1000090_10 e
example : tests check_b0f3d1000090_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十五条（节选）　相关行政机关对城市管理综合执法机关移送的行政执法案件，应当及时登记、核实处理并书面反馈处理意见。
及时办理
-/
def check_cc21165aaf13_35 : Rule := ⟨.time, "相关行政机关对城市管理综合执法机关移送的行政执法案件，", "及时", "登记、核实处理并书面反馈处理意见"⟩
theorem rule_cc21165aaf13_35 (e : Evidence) :
    review check_cc21165aaf13_35 e = .complete ↔ fulfilled check_cc21165aaf13_35 e :=
  complete_iff check_cc21165aaf13_35 e
example : tests check_cc21165aaf13_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十八条（节选）　因节假日、大型群众活动等原因引起客流量上升的，城市轨道交通经营单位应当及时增加人力、运力，
及时办理
-/
def check_bd6d64d17615_28 : Rule := ⟨.time, "因节假日、大型群众活动等原因引起客流量上升的，城市轨道交通经营单位", "及时", "增加人力、运力"⟩
theorem rule_bd6d64d17615_28 (e : Evidence) :
    review check_bd6d64d17615_28 e = .complete ↔ fulfilled check_bd6d64d17615_28 e :=
  complete_iff check_bd6d64d17615_28 e
example : tests check_bd6d64d17615_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三十条（节选）　公安机关应当及时对现场进行勘查、检验，
及时办理
-/
def check_bd6d64d17615_30 : Rule := ⟨.time, "公安机关", "及时", "对现场进行勘查、检验"⟩
theorem rule_bd6d64d17615_30 (e : Evidence) :
    review check_bd6d64d17615_30 e = .complete ↔ fulfilled check_bd6d64d17615_30 e :=
  complete_iff check_bd6d64d17615_30 e
example : tests check_bd6d64d17615_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十四条（节选）　用人单位应当每年安排本单位女职工进行一次妇女病检查，
逐年办理
-/
def check_9b8b8c0ce158_14 : Rule := ⟨.period, "用人单位", "每年", "安排本单位女职工进行一次妇女病检查"⟩
theorem rule_9b8b8c0ce158_14 (e : Evidence) :
    review check_9b8b8c0ce158_14 e = .complete ↔ fulfilled check_9b8b8c0ce158_14 e :=
  complete_iff check_9b8b8c0ce158_14 e
example : tests check_9b8b8c0ce158_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十二条（节选）　对于经济确有困难申请司法救助的妇女，人民法院应当依照最高人民法院的规定提供司法救助，
依指定依据办理
-/
def check_9b8b8c0ce158_32 : Rule := ⟨.basis, "对于经济确有困难申请司法救助的妇女，人民法院", "依照最高人民法院的规定", "提供司法救助"⟩
theorem rule_9b8b8c0ce158_32 (e : Evidence) :
    review check_9b8b8c0ce158_32 e = .complete ↔ fulfilled check_9b8b8c0ce158_32 e :=
  complete_iff check_9b8b8c0ce158_32 e
example : tests check_9b8b8c0ce158_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十五条（节选）　学校组织大型集体外出活动，应当按照有关规定报告学校主管部门，
依指定依据办理
-/
def check_ae4730b3c2da_35 : Rule := ⟨.basis, "学校组织大型集体外出活动，", "按照有关规定", "报告学校主管部门"⟩
theorem rule_ae4730b3c2da_35 (e : Evidence) :
    review check_ae4730b3c2da_35 e = .complete ↔ fulfilled check_ae4730b3c2da_35 e :=
  complete_iff check_ae4730b3c2da_35 e
example : tests check_ae4730b3c2da_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第五十条（节选）　其他负有安全生产监督管理职责的部门应当及时反馈改进情况。
及时办理
-/
def check_bf01e52da037_50 : Rule := ⟨.time, "其他负有安全生产监督管理职责的部门", "及时", "反馈改进情况"⟩
theorem rule_bf01e52da037_50 (e : Evidence) :
    review check_bf01e52da037_50 e = .complete ↔ fulfilled check_bf01e52da037_50 e :=
  complete_iff check_bf01e52da037_50 e
example : tests check_bf01e52da037_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十三条（节选）　宗教活动场所发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件时，应当立即启动应急预案，
立即办理
-/
def check_e73e734fcea9_23 : Rule := ⟨.time, "宗教活动场所发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件时，", "立即", "启动应急预案"⟩
theorem rule_e73e734fcea9_23 (e : Evidence) :
    review check_e73e734fcea9_23 e = .complete ↔ fulfilled check_e73e734fcea9_23 e :=
  complete_iff check_e73e734fcea9_23 e
example : tests check_e73e734fcea9_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十六条（节选）　网络运营者、互联网宗教信息服务提供者对发现的违法和不良信息，应当立即停止传播，
立即办理
-/
def check_e73e734fcea9_26 : Rule := ⟨.time, "网络运营者、互联网宗教信息服务提供者对发现的违法和不良信息，", "立即", "停止传播"⟩
theorem rule_e73e734fcea9_26 (e : Evidence) :
    review check_e73e734fcea9_26 e = .complete ↔ fulfilled check_e73e734fcea9_26 e :=
  complete_iff check_e73e734fcea9_26 e
example : tests check_e73e734fcea9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第八条（节选）　市、区人民政府应当每年至少召开一次与同级工会的联席会议，
逐年办理
-/
def check_74b8b6e1b7e0_8 : Rule := ⟨.period, "市、区人民政府", "每年", "至少召开一次与同级工会的联席会议"⟩
theorem rule_74b8b6e1b7e0_8 (e : Evidence) :
    review check_74b8b6e1b7e0_8 e = .complete ↔ fulfilled check_74b8b6e1b7e0_8 e :=
  complete_iff check_74b8b6e1b7e0_8 e
example : tests check_74b8b6e1b7e0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十一条（节选）　主要道路和重点地区内的建筑物、构筑物和其他设施的外立面应当定期清洗、粉刷或者整饰。
周期办理
-/
def check_96bfb17d468d_21 : Rule := ⟨.period, "主要道路和重点地区内的建筑物、构筑物和其他设施的外立面", "定期", "清洗、粉刷或者整饰"⟩
theorem rule_96bfb17d468d_21 (e : Evidence) :
    review check_96bfb17d468d_21 e = .complete ↔ fulfilled check_96bfb17d468d_21 e :=
  complete_iff check_96bfb17d468d_21 e
example : tests check_96bfb17d468d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十五条（节选）　产权单位或者管理维护单位对倒塌或者损坏的树木及电线杆、交通护栏、路牌、站牌（亭）、果皮箱、消防栓、井盖等设施，应当及时清理、修复。
及时办理
-/
def check_96bfb17d468d_25 : Rule := ⟨.time, "产权单位或者管理维护单位对倒塌或者损坏的树木及电线杆、交通护栏、路牌、站牌（亭）、果皮箱、消防栓、井盖等设施，", "及时", "清理、修复"⟩
theorem rule_96bfb17d468d_25 (e : Evidence) :
    review check_96bfb17d468d_25 e = .complete ↔ fulfilled check_96bfb17d468d_25 e :=
  complete_iff check_96bfb17d468d_25 e
example : tests check_96bfb17d468d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十条（节选）　公安机关应当及时排查涉黑涉恶举报线索。
及时办理
-/
def check_139a36455d9b_20 : Rule := ⟨.time, "公安机关", "及时", "排查涉黑涉恶举报线索"⟩
theorem rule_139a36455d9b_20 (e : Evidence) :
    review check_139a36455d9b_20 e = .complete ↔ fulfilled check_139a36455d9b_20 e :=
  complete_iff check_139a36455d9b_20 e
example : tests check_139a36455d9b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第五十条（节选）　监察委员会、人民法院、人民检察院在依法行使职权时，发现相关单位履行平安建设职责存在薄弱环节和突出问题的，应当及时提出监察建议、司法建议、检察建议。
及时办理
-/
def check_139a36455d9b_50 : Rule := ⟨.time, "监察委员会、人民法院、人民检察院在依法行使职权时，发现相关单位履行平安建设职责存在薄弱环节和突出问题的，", "及时", "提出监察建议、司法建议、检察建议"⟩
theorem rule_139a36455d9b_50 (e : Evidence) :
    review check_139a36455d9b_50 e = .complete ↔ fulfilled check_139a36455d9b_50 e :=
  complete_iff check_139a36455d9b_50 e
example : tests check_139a36455d9b_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十二条（节选）　区教育行政部门应当向社会公布普惠性和非营利性民办幼儿园的名录、收费标准、政府扶持措施等相关情况。
社会公开
-/
def check_9d783a2744d0_22 : Rule := ⟨.publicNotice, "区教育行政部门", "向社会", "公布普惠性和非营利性民办幼儿园的名录、收费标准、政府扶持措施等相关情况"⟩
theorem rule_9d783a2744d0_22 (e : Evidence) :
    review check_9d783a2744d0_22 e = .complete ↔ fulfilled check_9d783a2744d0_22 e :=
  complete_iff check_9d783a2744d0_22 e
example : tests check_9d783a2744d0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十条（节选）　幼儿园应当每年至少组织一次面向家长的科学育儿知识培训。
逐年办理
-/
def check_9d783a2744d0_30 : Rule := ⟨.period, "幼儿园", "每年", "至少组织一次面向家长的科学育儿知识培训"⟩
theorem rule_9d783a2744d0_30 (e : Evidence) :
    review check_9d783a2744d0_30 e = .complete ↔ fulfilled check_9d783a2744d0_30 e :=
  complete_iff check_9d783a2744d0_30 e
example : tests check_9d783a2744d0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十六条（节选）　市发展改革部门应当定期对公办幼儿园办园成本进行核算并在定价、调价前对公办幼儿园办园成本进行监审，
周期办理
-/
def check_9d783a2744d0_46 : Rule := ⟨.period, "市发展改革部门", "定期", "对公办幼儿园办园成本进行核算并在定价、调价前对公办幼儿园办园成本进行监审"⟩
theorem rule_9d783a2744d0_46 (e : Evidence) :
    review check_9d783a2744d0_46 e = .complete ↔ fulfilled check_9d783a2744d0_46 e :=
  complete_iff check_9d783a2744d0_46 e
example : tests check_9d783a2744d0_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十八条（节选）　市城市管理综合执法部门应当会同市规划和自然资源、住房城乡建设、林业园林等行政管理部门编制建筑废弃物消纳场、综合利用项目建设规划，
会同办理
-/
def check_a50098e4f01b_28 : Rule := ⟨.joint, "市城市管理综合执法部门", "会同市规划和自然资源、住房城乡建设、林业园林等行政管理部门", "编制建筑废弃物消纳场、综合利用项目建设规划"⟩
theorem rule_a50098e4f01b_28 (e : Evidence) :
    review check_a50098e4f01b_28 e = .complete ↔ fulfilled check_a50098e4f01b_28 e :=
  complete_iff check_a50098e4f01b_28 e
example : tests check_a50098e4f01b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三十三条（节选）　市住房城乡建设行政管理部门应当会同市发展和改革、交通运输、市场监督管理、水务、林业园林、城市管理综合执法等行政管理部门制定推广使用建筑废弃物综合利用产品办法和综合利用产品目录，
会同办理
-/
def check_a50098e4f01b_33 : Rule := ⟨.joint, "市住房城乡建设行政管理部门", "会同市发展和改革、交通运输、市场监督管理、水务、林业园林、城市管理综合执法等行政管理部门", "制定推广使用建筑废弃物综合利用产品办法和综合利用产品目录"⟩
theorem rule_a50098e4f01b_33 (e : Evidence) :
    review check_a50098e4f01b_33 e = .complete ↔ fulfilled check_a50098e4f01b_33 e :=
  complete_iff check_a50098e4f01b_33 e
example : tests check_a50098e4f01b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第九条（节选）　设立慈善组织，应当依照《中华人民共和国慈善法》的规定向民政部门提出申请。
依指定依据办理
-/
def check_c057acaf272e_9 : Rule := ⟨.basis, "设立慈善组织，", "依照《中华人民共和国慈善法》的规定", "向民政部门提出申请"⟩
theorem rule_c057acaf272e_9 (e : Evidence) :
    review check_c057acaf272e_9 e = .complete ↔ fulfilled check_c057acaf272e_9 e :=
  complete_iff check_c057acaf272e_9 e
example : tests check_c057acaf272e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十五条（节选）　民政部门应当会同有关部门制定促进慈善信托发展的政策和措施。
会同办理
-/
def check_c057acaf272e_25 : Rule := ⟨.joint, "民政部门", "会同有关部门", "制定促进慈善信托发展的政策和措施"⟩
theorem rule_c057acaf272e_25 (e : Evidence) :
    review check_c057acaf272e_25 e = .complete ↔ fulfilled check_c057acaf272e_25 e :=
  complete_iff check_c057acaf272e_25 e
example : tests check_c057acaf272e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十条（节选）　从事房地产中介服务的人员，应当按照国家有关规定参加房地产中介服务职业资格考试，
依指定依据办理
-/
def check_b8ecd6139c28_10 : Rule := ⟨.basis, "从事房地产中介服务的人员，", "按照国家有关规定", "参加房地产中介服务职业资格考试"⟩
theorem rule_b8ecd6139c28_10 (e : Evidence) :
    review check_b8ecd6139c28_10 e = .complete ↔ fulfilled check_b8ecd6139c28_10 e :=
  complete_iff check_b8ecd6139c28_10 e
example : tests check_b8ecd6139c28_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十一条（节选）　房地产中介服务机构应当每年向市房地产行政主管部门报送业务统计报表。
逐年办理
-/
def check_b8ecd6139c28_21 : Rule := ⟨.period, "房地产中介服务机构", "每年", "向市房地产行政主管部门报送业务统计报表"⟩
theorem rule_b8ecd6139c28_21 (e : Evidence) :
    review check_b8ecd6139c28_21 e = .complete ↔ fulfilled check_b8ecd6139c28_21 e :=
  complete_iff check_b8ecd6139c28_21 e
example : tests check_b8ecd6139c28_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第九条（节选）　房屋专有部分存在安全隐患，危及公共利益以及他人合法权益的，房屋使用安全责任人应当及时排除安全隐患；
及时办理
-/
def check_f9097eda5949_9 : Rule := ⟨.time, "房屋专有部分存在安全隐患，危及公共利益以及他人合法权益的，房屋使用安全责任人", "及时", "排除安全隐患"⟩
theorem rule_f9097eda5949_9 (e : Evidence) :
    review check_f9097eda5949_9 e = .complete ↔ fulfilled check_f9097eda5949_9 e :=
  complete_iff check_f9097eda5949_9 e
example : tests check_f9097eda5949_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十四条（节选）　学校、养老院、场馆、医院、商场和车站等公共建筑的行政主管部门应当每年检查房屋使用安全状况，
逐年办理
-/
def check_f9097eda5949_14 : Rule := ⟨.period, "学校、养老院、场馆、医院、商场和车站等公共建筑的行政主管部门", "每年", "检查房屋使用安全状况"⟩
theorem rule_f9097eda5949_14 (e : Evidence) :
    review check_f9097eda5949_14 e = .complete ↔ fulfilled check_f9097eda5949_14 e :=
  complete_iff check_f9097eda5949_14 e
example : tests check_f9097eda5949_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十七条（节选）　房屋安全突发事件发生时，房屋使用安全责任人或者房屋使用人应当立即通知相关人员撤离、设置警示标志，
立即办理
-/
def check_f9097eda5949_37 : Rule := ⟨.time, "房屋安全突发事件发生时，房屋使用安全责任人或者房屋使用人", "立即", "通知相关人员撤离、设置警示标志"⟩
theorem rule_f9097eda5949_37 (e : Evidence) :
    review check_f9097eda5949_37 e = .complete ↔ fulfilled check_f9097eda5949_37 e :=
  complete_iff check_f9097eda5949_37 e
example : tests check_f9097eda5949_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第十五条（节选）　房屋租赁当事人提交的材料符合本规定第十四条规定的，房屋行政主管部门、街道办事处、镇人民政府应当当场办理房屋租赁登记备案，
当场办理
-/
def check_10f9a8bd0f4f_15 : Rule := ⟨.time, "房屋租赁当事人提交的材料符合本规定第十四条规定的，房屋行政主管部门、街道办事处、镇人民政府", "当场", "办理房屋租赁登记备案"⟩
theorem rule_10f9a8bd0f4f_15 (e : Evidence) :
    review check_10f9a8bd0f4f_15 e = .complete ↔ fulfilled check_10f9a8bd0f4f_15 e :=
  complete_iff check_10f9a8bd0f4f_15 e
example : tests check_10f9a8bd0f4f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十五条（节选）　市、区水务行政主管部门应当会同同级发展改革部门根据排水规划，
会同办理
-/
def check_a15888d3b283_15 : Rule := ⟨.joint, "市、区水务行政主管部门", "会同同级发展改革部门", "根据排水规划"⟩
theorem rule_a15888d3b283_15 (e : Evidence) :
    review check_a15888d3b283_15 e = .complete ↔ fulfilled check_a15888d3b283_15 e :=
  complete_iff check_a15888d3b283_15 e
example : tests check_a15888d3b283_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二十六条（节选）　水务行政主管部门应当及时回复意见。
及时办理
-/
def check_a15888d3b283_26 : Rule := ⟨.time, "水务行政主管部门", "及时", "回复意见"⟩
theorem rule_a15888d3b283_26 (e : Evidence) :
    review check_a15888d3b283_26 e = .complete ↔ fulfilled check_a15888d3b283_26 e :=
  complete_iff check_a15888d3b283_26 e
example : tests check_a15888d3b283_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十二条（节选）　发生安全事故或者突发事件后，公共排水与污水处理设施维护运营单位应当立即启动本单位应急预案，
立即办理
-/
def check_a15888d3b283_42 : Rule := ⟨.time, "发生安全事故或者突发事件后，公共排水与污水处理设施维护运营单位", "立即", "启动本单位应急预案"⟩
theorem rule_a15888d3b283_42 (e : Evidence) :
    review check_a15888d3b283_42 e = .complete ↔ fulfilled check_a15888d3b283_42 e :=
  complete_iff check_a15888d3b283_42 e
example : tests check_a15888d3b283_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第四条（节选）　市人民政府应当每年向市人民代表大会常务委员会报告民营经济发展情况。
逐年办理
-/
def check_74a02a9f1691_4 : Rule := ⟨.period, "市人民政府", "每年", "向市人民代表大会常务委员会报告民营经济发展情况"⟩
theorem rule_74a02a9f1691_4 (e : Evidence) :
    review check_74a02a9f1691_4 e = .complete ↔ fulfilled check_74a02a9f1691_4 e :=
  complete_iff check_74a02a9f1691_4 e
example : tests check_74a02a9f1691_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十五条（节选）　人力资源社会保障部门应当会同有关部门完善以市场评价为导向的人才职称评审标准，
会同办理
-/
def check_74a02a9f1691_15 : Rule := ⟨.joint, "人力资源社会保障部门", "会同有关部门", "完善以市场评价为导向的人才职称评审标准"⟩
theorem rule_74a02a9f1691_15 (e : Evidence) :
    review check_74a02a9f1691_15 e = .complete ↔ fulfilled check_74a02a9f1691_15 e :=
  complete_iff check_74a02a9f1691_15 e
example : tests check_74a02a9f1691_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十六条（节选）　地方金融管理部门应当会同有关部门完善应急转贷机制，
会同办理
-/
def check_74a02a9f1691_26 : Rule := ⟨.joint, "地方金融管理部门", "会同有关部门", "完善应急转贷机制"⟩
theorem rule_74a02a9f1691_26 (e : Evidence) :
    review check_74a02a9f1691_26 e = .complete ↔ fulfilled check_74a02a9f1691_26 e :=
  complete_iff check_74a02a9f1691_26 e
example : tests check_74a02a9f1691_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十八条（节选）　市、区教育行政部门每年应当定期向同级人民政府报告教育费附加和地方教育附加的收支情况。
周期办理
-/
def check_82e2f0530a7e_18 : Rule := ⟨.period, "市、区教育行政部门每年", "定期", "向同级人民政府报告教育费附加和地方教育附加的收支情况"⟩
theorem rule_82e2f0530a7e_18 (e : Evidence) :
    review check_82e2f0530a7e_18 e = .complete ↔ fulfilled check_82e2f0530a7e_18 e :=
  complete_iff check_82e2f0530a7e_18 e
example : tests check_82e2f0530a7e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十四条（节选）　商务部门应当会同发展改革、工业和信息化、交通运输、地方金融监管等部门统筹推动专业市场数字化转型，
会同办理
-/
def check_7fd2a85a6232_34 : Rule := ⟨.joint, "商务部门", "会同发展改革、工业和信息化、交通运输、地方金融监管等部门", "统筹推动专业市场数字化转型"⟩
theorem rule_7fd2a85a6232_34 (e : Evidence) :
    review check_7fd2a85a6232_34 e = .complete ↔ fulfilled check_7fd2a85a6232_34 e :=
  complete_iff check_7fd2a85a6232_34 e
example : tests check_7fd2a85a6232_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十六条（节选）　商务部门应当会同交通运输、地方金融监管、港务、空港委等部门统筹推动跨境电商发展，
会同办理
-/
def check_7fd2a85a6232_36 : Rule := ⟨.joint, "商务部门", "会同交通运输、地方金融监管、港务、空港委等部门", "统筹推动跨境电商发展"⟩
theorem rule_7fd2a85a6232_36 (e : Evidence) :
    review check_7fd2a85a6232_36 e = .complete ↔ fulfilled check_7fd2a85a6232_36 e :=
  complete_iff check_7fd2a85a6232_36 e
example : tests check_7fd2a85a6232_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十条（节选）　地下市政基础设施建设单位应当及时将地下市政基础设施信息录入地下市政基础设施综合管理信息系统，
及时办理
-/
def check_7fd2a85a6232_60 : Rule := ⟨.time, "地下市政基础设施建设单位", "及时", "将地下市政基础设施信息录入地下市政基础设施综合管理信息系统"⟩
theorem rule_7fd2a85a6232_60 (e : Evidence) :
    review check_7fd2a85a6232_60 e = .complete ↔ fulfilled check_7fd2a85a6232_60 e :=
  complete_iff check_7fd2a85a6232_60 e
example : tests check_7fd2a85a6232_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第九条（节选）　市文物行政主管部门应当会同市财政部门制定文物保护专项资金管理办法，
会同办理
-/
def check_e055e87aa3da_9 : Rule := ⟨.joint, "市文物行政主管部门", "会同市财政部门", "制定文物保护专项资金管理办法"⟩
theorem rule_e055e87aa3da_9 (e : Evidence) :
    review check_e055e87aa3da_9 e = .complete ↔ fulfilled check_e055e87aa3da_9 e :=
  complete_iff check_e055e87aa3da_9 e
example : tests check_e055e87aa3da_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第十五条（节选）　市旅游行政主管部门应当定期向社会公布旅游经营者受行政处罚及有效投诉等相关信用信息。
周期办理
-/
def check_f7b9a5611aae_15 : Rule := ⟨.period, "市旅游行政主管部门", "定期", "向社会公布旅游经营者受行政处罚及有效投诉等相关信用信息"⟩
theorem rule_f7b9a5611aae_15 (e : Evidence) :
    review check_f7b9a5611aae_15 e = .complete ↔ fulfilled check_f7b9a5611aae_15 e :=
  complete_iff check_f7b9a5611aae_15 e
example : tests check_f7b9a5611aae_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二十一条（节选）　开展示范运营、商业运营的智能网联汽车，应当按照国家有关规定办理机动车注册登记。
依指定依据办理
-/
def check_892ede9c75cb_21 : Rule := ⟨.basis, "开展示范运营、商业运营的智能网联汽车，", "按照国家有关规定", "办理机动车注册登记"⟩
theorem rule_892ede9c75cb_21 (e : Evidence) :
    review check_892ede9c75cb_21 e = .complete ↔ fulfilled check_892ede9c75cb_21 e :=
  complete_iff check_892ede9c75cb_21 e
example : tests check_892ede9c75cb_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十条（节选）　在发生或者可能发生涉及国家安全、用户个人信息等数据泄露、损毁、丢失等情况时，智能网联汽车相关企业应当立即采取补救措施，
立即办理
-/
def check_892ede9c75cb_30 : Rule := ⟨.time, "在发生或者可能发生涉及国家安全、用户个人信息等数据泄露、损毁、丢失等情况时，智能网联汽车相关企业", "立即", "采取补救措施"⟩
theorem rule_892ede9c75cb_30 (e : Evidence) :
    review check_892ede9c75cb_30 e = .complete ↔ fulfilled check_892ede9c75cb_30 e :=
  complete_iff check_892ede9c75cb_30 e
example : tests check_892ede9c75cb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十五条（节选）　学校、幼儿园、托儿所应当每年定期组织教职员工进行身体检查和心理健康测评，
逐年办理
-/
def check_d166b0c88325_25 : Rule := ⟨.period, "学校、幼儿园、托儿所", "每年", "定期组织教职员工进行身体检查和心理健康测评"⟩
theorem rule_d166b0c88325_25 (e : Evidence) :
    review check_d166b0c88325_25 e = .complete ↔ fulfilled check_d166b0c88325_25 e :=
  complete_iff check_d166b0c88325_25 e
example : tests check_d166b0c88325_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十六条（节选）　父母或者其他监护人发现未成年人身体或者心理出现异常时，应当及时送医治疗或者进行心理辅导，
及时办理
-/
def check_d166b0c88325_46 : Rule := ⟨.time, "父母或者其他监护人发现未成年人身体或者心理出现异常时，", "及时", "送医治疗或者进行心理辅导"⟩
theorem rule_d166b0c88325_46 (e : Evidence) :
    review check_d166b0c88325_46 e = .complete ↔ fulfilled check_d166b0c88325_46 e :=
  complete_iff check_d166b0c88325_46 e
example : tests check_d166b0c88325_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十二条（节选）　公安机关应当会同环境保护行政主管部门对在道路上行驶的机动车进行排气污染抽检。
会同办理
-/
def check_a1515c96c81a_22 : Rule := ⟨.joint, "公安机关", "会同环境保护行政主管部门", "对在道路上行驶的机动车进行排气污染抽检"⟩
theorem rule_a1515c96c81a_22 (e : Evidence) :
    review check_a1515c96c81a_22 e = .complete ↔ fulfilled check_a1515c96c81a_22 e :=
  complete_iff check_a1515c96c81a_22 e
example : tests check_a1515c96c81a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第七条（节选）　市残疾人联合会应当会同发展改革、规划、卫生、教育、劳动保障、民政、财政等部门编制为残疾人服务的康复、教育、劳动就业等建设项目的规划，
会同办理
-/
def check_44d37c6babfb_7 : Rule := ⟨.joint, "市残疾人联合会", "会同发展改革、规划、卫生、教育、劳动保障、民政、财政等部门", "编制为残疾人服务的康复、教育、劳动就业等建设项目的规划"⟩
theorem rule_44d37c6babfb_7 (e : Evidence) :
    review check_44d37c6babfb_7 e = .complete ↔ fulfilled check_44d37c6babfb_7 e :=
  complete_iff check_44d37c6babfb_7 e
example : tests check_44d37c6babfb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十二条（节选）　该项资金提取、使用和管理的情况应当每年定期向社会公布。
逐年办理
-/
def check_44d37c6babfb_32 : Rule := ⟨.period, "该项资金提取、使用和管理的情况", "每年", "定期向社会公布"⟩
theorem rule_44d37c6babfb_32 (e : Evidence) :
    review check_44d37c6babfb_32 e = .complete ↔ fulfilled check_44d37c6babfb_32 e :=
  complete_iff check_44d37c6babfb_32 e
example : tests check_44d37c6babfb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四十五条（节选）　市水务行政主管部门接到暴雨预警后，应当及时对易涝区域的排水设施和中心城区的主要公共排水设施进行检查，
及时办理
-/
def check_ec3525720597_45 : Rule := ⟨.time, "市水务行政主管部门接到暴雨预警后，", "及时", "对易涝区域的排水设施和中心城区的主要公共排水设施进行检查"⟩
theorem rule_ec3525720597_45 (e : Evidence) :
    review check_ec3525720597_45 e = .complete ↔ fulfilled check_ec3525720597_45 e :=
  complete_iff check_ec3525720597_45 e
example : tests check_ec3525720597_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第八条（节选）　各级消防救援机构应当定期开展消防装备建设评估，
周期办理
-/
def check_6ed59a425910_8 : Rule := ⟨.period, "各级消防救援机构", "定期", "开展消防装备建设评估"⟩
theorem rule_6ed59a425910_8 (e : Evidence) :
    review check_6ed59a425910_8 e = .complete ↔ fulfilled check_6ed59a425910_8 e :=
  complete_iff check_6ed59a425910_8 e
example : tests check_6ed59a425910_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十八条（节选）　林业、水务、海洋、农业、生态环境等行政主管部门应当会同湿地管护责任单位按照湿地保护规划，
会同办理
-/
def check_67d15eb20b3b_28 : Rule := ⟨.joint, "林业、水务、海洋、农业、生态环境等行政主管部门", "会同湿地管护责任单位", "按照湿地保护规划"⟩
theorem rule_67d15eb20b3b_28 (e : Evidence) :
    review check_67d15eb20b3b_28 e = .complete ↔ fulfilled check_67d15eb20b3b_28 e :=
  complete_iff check_67d15eb20b3b_28 e
example : tests check_67d15eb20b3b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十一条（节选）　林业、水务、海洋、农业等行政主管部门应当会同重要湿地管护责任单位建立湿地生态预警机制，
会同办理
-/
def check_67d15eb20b3b_31 : Rule := ⟨.joint, "林业、水务、海洋、农业等行政主管部门", "会同重要湿地管护责任单位", "建立湿地生态预警机制"⟩
theorem rule_67d15eb20b3b_31 (e : Evidence) :
    review check_67d15eb20b3b_31 e = .complete ↔ fulfilled check_67d15eb20b3b_31 e :=
  complete_iff check_67d15eb20b3b_31 e
example : tests check_67d15eb20b3b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十五条（节选）　对不可降解或者难以腐烂的废弃物，使用者应当及时清除或者回收。
及时办理
-/
def check_67d15eb20b3b_35 : Rule := ⟨.time, "对不可降解或者难以腐烂的废弃物，使用者", "及时", "清除或者回收"⟩
theorem rule_67d15eb20b3b_35 (e : Evidence) :
    review check_67d15eb20b3b_35 e = .complete ↔ fulfilled check_67d15eb20b3b_35 e :=
  complete_iff check_67d15eb20b3b_35 e
example : tests check_67d15eb20b3b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六十九条（节选）　物业服务费实行政府指导价的，价格行政管理部门应当会同房屋行政主管部门根据物业管理服务等级标准等因素，
会同办理
-/
def check_0297df22a88d_69 : Rule := ⟨.joint, "物业服务费实行政府指导价的，价格行政管理部门", "会同房屋行政主管部门", "根据物业管理服务等级标准等因素"⟩
theorem rule_0297df22a88d_69 (e : Evidence) :
    review check_0297df22a88d_69 e = .complete ↔ fulfilled check_0297df22a88d_69 e :=
  complete_iff check_0297df22a88d_69 e
example : tests check_0297df22a88d_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十八条（节选）　市林业行政主管部门应当向社会公布生态公益林管护单位及其地址、联系电话等相关信息。
社会公开
-/
def check_94541b94951b_18 : Rule := ⟨.publicNotice, "市林业行政主管部门", "向社会", "公布生态公益林管护单位及其地址、联系电话等相关信息"⟩
theorem rule_94541b94951b_18 (e : Evidence) :
    review check_94541b94951b_18 e = .complete ↔ fulfilled check_94541b94951b_18 e :=
  complete_iff check_94541b94951b_18 e
example : tests check_94541b94951b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十五条（节选）　本市实行生态公益林森林保险制度，市、区人民政府应当按照有关规定对保费予以财政补贴。
依指定依据办理
-/
def check_94541b94951b_25 : Rule := ⟨.basis, "本市实行生态公益林森林保险制度，市、区人民政府", "按照有关规定", "对保费予以财政补贴"⟩
theorem rule_94541b94951b_25 (e : Evidence) :
    review check_94541b94951b_25 e = .complete ↔ fulfilled check_94541b94951b_25 e :=
  complete_iff check_94541b94951b_25 e
example : tests check_94541b94951b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十八条（节选）　审计机关应当定期对生态公益林经济补偿资金的使用情况进行审计监督。
周期办理
-/
def check_94541b94951b_28 : Rule := ⟨.period, "审计机关", "定期", "对生态公益林经济补偿资金的使用情况进行审计监督"⟩
theorem rule_94541b94951b_28 (e : Evidence) :
    review check_94541b94951b_28 e = .complete ↔ fulfilled check_94541b94951b_28 e :=
  complete_iff check_94541b94951b_28 e
example : tests check_94541b94951b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十条（节选）　市城市管理行政主管部门应当会同市市场监督管理部门制定本市生活垃圾分类运输车辆的管理标准。
会同办理
-/
def check_b0306e9adc9d_30 : Rule := ⟨.joint, "市城市管理行政主管部门", "会同市市场监督管理部门", "制定本市生活垃圾分类运输车辆的管理标准"⟩
theorem rule_b0306e9adc9d_30 (e : Evidence) :
    review check_b0306e9adc9d_30 e = .complete ↔ fulfilled check_b0306e9adc9d_30 e :=
  complete_iff check_b0306e9adc9d_30 e
example : tests check_b0306e9adc9d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第五十条（节选）　市、区生态环境行政管理部门应当按照有关规定对餐厨垃圾无害化就近就地处置设施、生活垃圾集中转运和处置设施以及循环经济产业园的处置设施产生的废水、废气、废渣、噪声等污染物排放情况进行监测，
依指定依据办理
-/
def check_b0306e9adc9d_50 : Rule := ⟨.basis, "市、区生态环境行政管理部门", "按照有关规定", "对餐厨垃圾无害化就近就地处置设施、生活垃圾集中转运和处置设施以及循环经济产业园的处置设施产生的废水、废气、废渣、噪声等污染物排放情况进行监测"⟩
theorem rule_b0306e9adc9d_50 (e : Evidence) :
    review check_b0306e9adc9d_50 e = .complete ↔ fulfilled check_b0306e9adc9d_50 e :=
  complete_iff check_b0306e9adc9d_50 e
example : tests check_b0306e9adc9d_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四十三条（节选）　即时配送等民生服务企业应当定期对悬挂专用号牌的电动自行车进行安全检查，
周期办理
-/
def check_4d4de3aad202_43 : Rule := ⟨.period, "即时配送等民生服务企业", "定期", "对悬挂专用号牌的电动自行车进行安全检查"⟩
theorem rule_4d4de3aad202_43 (e : Evidence) :
    review check_4d4de3aad202_43 e = .complete ↔ fulfilled check_4d4de3aad202_43 e :=
  complete_iff check_4d4de3aad202_43 e
example : tests check_4d4de3aad202_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十一条（节选）　白云山风景名胜区保护范围内已损毁的古迹，有历史、艺术、科学价值需要恢复的，应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_3eb914793bf4_21 : Rule := ⟨.basis, "白云山风景名胜区保护范围内已损毁的古迹，有历史、艺术、科学价值需要恢复的，", "按照国家有关规定", "办理审批手续"⟩
theorem rule_3eb914793bf4_21 (e : Evidence) :
    review check_3eb914793bf4_21 e = .complete ↔ fulfilled check_3eb914793bf4_21 e :=
  complete_iff check_3eb914793bf4_21 e
example : tests check_3eb914793bf4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十七条（节选）　调解组织和调解员在调解纠纷过程中，发现纠纷有可能激化的，应当及时采取有针对性的预防措施；
及时办理
-/
def check_ebb6bed89426_27 : Rule := ⟨.time, "调解组织和调解员在调解纠纷过程中，发现纠纷有可能激化的，", "及时", "采取有针对性的预防措施"⟩
theorem rule_ebb6bed89426_27 (e : Evidence) :
    review check_ebb6bed89426_27 e = .complete ↔ fulfilled check_ebb6bed89426_27 e :=
  complete_iff check_ebb6bed89426_27 e
example : tests check_ebb6bed89426_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十八条（节选）　在行政裁决案件中，当事人不同意调解或者调解不成的，行政机关应当及时作出裁决。
及时办理
-/
def check_ebb6bed89426_28 : Rule := ⟨.time, "在行政裁决案件中，当事人不同意调解或者调解不成的，行政机关", "及时", "作出裁决"⟩
theorem rule_ebb6bed89426_28 (e : Evidence) :
    review check_ebb6bed89426_28 e = .complete ↔ fulfilled check_ebb6bed89426_28 e :=
  complete_iff check_ebb6bed89426_28 e
example : tests check_ebb6bed89426_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第三十五条（节选）　医疗机构和零售药店申请成为定点单位的，市社会保险经办机构应当按照国家、省和市有关规定对其进行条件评估，
依指定依据办理
-/
def check_c44b958f285e_35 : Rule := ⟨.basis, "医疗机构和零售药店申请成为定点单位的，市社会保险经办机构", "按照国家、省和市有关规定", "对其进行条件评估"⟩
theorem rule_c44b958f285e_35 (e : Evidence) :
    review check_c44b958f285e_35 e = .complete ↔ fulfilled check_c44b958f285e_35 e :=
  complete_iff check_c44b958f285e_35 e
example : tests check_c44b958f285e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十七条（节选）　税务机关应当向社会公开税费优惠政策、办理减免税费的种类、条件、程序、期限等。
社会公开
-/
def check_ff3556877d73_37 : Rule := ⟨.publicNotice, "税务机关", "向社会", "公开税费优惠政策、办理减免税费的种类、条件、程序、期限等"⟩
theorem rule_ff3556877d73_37 (e : Evidence) :
    review check_ff3556877d73_37 e = .complete ↔ fulfilled check_ff3556877d73_37 e :=
  complete_iff check_ff3556877d73_37 e
example : tests check_ff3556877d73_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十一条（节选）　市知识产权管理部门应当会同相关行政管理部门制定展会知识产权保护标准，
会同办理
-/
def check_ff3556877d73_61 : Rule := ⟨.joint, "市知识产权管理部门", "会同相关行政管理部门", "制定展会知识产权保护标准"⟩
theorem rule_ff3556877d73_61 (e : Evidence) :
    review check_ff3556877d73_61 e = .complete ↔ fulfilled check_ff3556877d73_61 e :=
  complete_iff check_ff3556877d73_61 e
example : tests check_ff3556877d73_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十五条（节选）　市、区科技行政主管部门应当会同相关行政管理部门建立科研诚信管理工作机制，
会同办理
-/
def check_ff3556877d73_85 : Rule := ⟨.joint, "市、区科技行政主管部门", "会同相关行政管理部门", "建立科研诚信管理工作机制"⟩
theorem rule_ff3556877d73_85 (e : Evidence) :
    review check_ff3556877d73_85 e = .complete ↔ fulfilled check_ff3556877d73_85 e :=
  complete_iff check_ff3556877d73_85 e
example : tests check_ff3556877d73_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十七条（节选）　市、区科技行政主管部门应当会同同级统计机构建立健全科技创新统计制度，
会同办理
-/
def check_ff3556877d73_87 : Rule := ⟨.joint, "市、区科技行政主管部门", "会同同级统计机构", "建立健全科技创新统计制度"⟩
theorem rule_ff3556877d73_87 (e : Evidence) :
    review check_ff3556877d73_87 e = .complete ↔ fulfilled check_ff3556877d73_87 e :=
  complete_iff check_ff3556877d73_87 e
example : tests check_ff3556877d73_87 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第九条（节选）　市、区人民代表大会常务委员会和镇人民代表大会应当每年听取和审议一次同级人民政府关于绣花式城市治理工作情况的报告。
逐年办理
-/
def check_7daeeaac5c0a_9 : Rule := ⟨.period, "市、区人民代表大会常务委员会和镇人民代表大会", "每年", "听取和审议一次同级人民政府关于绣花式城市治理工作情况的报告"⟩
theorem rule_7daeeaac5c0a_9 (e : Evidence) :
    review check_7daeeaac5c0a_9 e = .complete ↔ fulfilled check_7daeeaac5c0a_9 e :=
  complete_iff check_7daeeaac5c0a_9 e
example : tests check_7daeeaac5c0a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第七条（节选）　市发展和改革行政管理部门应当会同市教育、人力资源和社会保障、科技、工业和信息化等行政管理部门制定具体办法，
会同办理
-/
def check_3b41dc34f9c9_7 : Rule := ⟨.joint, "市发展和改革行政管理部门", "会同市教育、人力资源和社会保障、科技、工业和信息化等行政管理部门", "制定具体办法"⟩
theorem rule_3b41dc34f9c9_7 (e : Evidence) :
    review check_3b41dc34f9c9_7 e = .complete ↔ fulfilled check_3b41dc34f9c9_7 e :=
  complete_iff check_3b41dc34f9c9_7 e
example : tests check_3b41dc34f9c9_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第八条（节选）　市教育行政主管部门、人力资源和社会保障行政管理部门应当会同市财政、国有资产监督管理等行政管理部门建立健全校企合作国有资产使用和处置管理制度。
会同办理
-/
def check_3b41dc34f9c9_8 : Rule := ⟨.joint, "市教育行政主管部门、人力资源和社会保障行政管理部门", "会同市财政、国有资产监督管理等行政管理部门", "建立健全校企合作国有资产使用和处置管理制度"⟩
theorem rule_3b41dc34f9c9_8 (e : Evidence) :
    review check_3b41dc34f9c9_8 e = .complete ↔ fulfilled check_3b41dc34f9c9_8 e :=
  complete_iff check_3b41dc34f9c9_8 e
example : tests check_3b41dc34f9c9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十八条（节选）　教育行政主管部门、人力资源和社会保障行政管理部门应当及时总结、宣传和展示职业教育的改革发展成果和技术技能人才成长成才的典型事迹，
及时办理
-/
def check_3b41dc34f9c9_18 : Rule := ⟨.time, "教育行政主管部门、人力资源和社会保障行政管理部门", "及时", "总结、宣传和展示职业教育的改革发展成果和技术技能人才成长成才的典型事迹"⟩
theorem rule_3b41dc34f9c9_18 (e : Evidence) :
    review check_3b41dc34f9c9_18 e = .complete ↔ fulfilled check_3b41dc34f9c9_18 e :=
  complete_iff check_3b41dc34f9c9_18 e
example : tests check_3b41dc34f9c9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十一条（节选）　查处机关巡查发现或者接到在建违法建设的投诉、举报、报告后，应当立即登记、受理，
立即办理
-/
def check_a4f4e0273283_11 : Rule := ⟨.time, "查处机关巡查发现或者接到在建违法建设的投诉、举报、报告后，", "立即", "登记、受理"⟩
theorem rule_a4f4e0273283_11 (e : Evidence) :
    review check_a4f4e0273283_11 e = .complete ↔ fulfilled check_a4f4e0273283_11 e :=
  complete_iff check_a4f4e0273283_11 e
example : tests check_a4f4e0273283_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十条（节选）　人民政府、检察机关和审判机关应当每年向同级人民代表大会及其常务委员会报告预防职务犯罪工作情况，
逐年办理
-/
def check_d5f65e098446_30 : Rule := ⟨.period, "人民政府、检察机关和审判机关", "每年", "向同级人民代表大会及其常务委员会报告预防职务犯罪工作情况"⟩
theorem rule_d5f65e098446_30 (e : Evidence) :
    review check_d5f65e098446_30 e = .complete ↔ fulfilled check_d5f65e098446_30 e :=
  complete_iff check_d5f65e098446_30 e
example : tests check_d5f65e098446_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十三条（节选）　发现承租人、承借人在不符合选址要求的场地经营产生油烟、异味、废气的餐饮服务项目的，出租人、出借人应当及时向市生态环境主管部门或者镇人民政府、街道办事处报告，
及时办理
-/
def check_daa0d0b27457_13 : Rule := ⟨.time, "发现承租人、承借人在不符合选址要求的场地经营产生油烟、异味、废气的餐饮服务项目的，出租人、出借人", "及时", "向市生态环境主管部门或者镇人民政府、街道办事处报告"⟩
theorem rule_daa0d0b27457_13 (e : Evidence) :
    review check_daa0d0b27457_13 e = .complete ↔ fulfilled check_daa0d0b27457_13 e :=
  complete_iff check_daa0d0b27457_13 e
example : tests check_daa0d0b27457_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十一条（节选）　生态环境主管部门接到供水企业报告后，应当及时采取有效措施防治污染或者进行应急处置，
及时办理
-/
def check_3f6dbab5c7fe_21 : Rule := ⟨.time, "生态环境主管部门接到供水企业报告后，", "及时", "采取有效措施防治污染或者进行应急处置"⟩
theorem rule_3f6dbab5c7fe_21 (e : Evidence) :
    review check_3f6dbab5c7fe_21 e = .complete ↔ fulfilled check_3f6dbab5c7fe_21 e :=
  complete_iff check_3f6dbab5c7fe_21 e
example : tests check_3f6dbab5c7fe_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十六条（节选）　饮用水水源污染事故发生后，市、区人民政府应当及时启动并组织实施应急预案，
及时办理
-/
def check_3f6dbab5c7fe_26 : Rule := ⟨.time, "饮用水水源污染事故发生后，市、区人民政府", "及时", "启动并组织实施应急预案"⟩
theorem rule_3f6dbab5c7fe_26 (e : Evidence) :
    review check_3f6dbab5c7fe_26 e = .complete ↔ fulfilled check_3f6dbab5c7fe_26 e :=
  complete_iff check_3f6dbab5c7fe_26 e
example : tests check_3f6dbab5c7fe_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第八条（节选）　管委会应当定期向有关主管部门报告行使委托职权的情况。
周期办理
-/
def check_fcb849798720_8 : Rule := ⟨.period, "管委会", "定期", "向有关主管部门报告行使委托职权的情况"⟩
theorem rule_fcb849798720_8 (e : Evidence) :
    review check_fcb849798720_8 e = .complete ↔ fulfilled check_fcb849798720_8 e :=
  complete_iff check_fcb849798720_8 e
example : tests check_fcb849798720_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
