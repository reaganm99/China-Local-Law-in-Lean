import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_9873515ea450_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_9873515ea450_13 (e : Evidence) :
    review check_9873515ea450_13 e = .complete ↔ fulfilled check_9873515ea450_13 e :=
  complete_iff check_9873515ea450_13 e
example : tests check_9873515ea450_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十八条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_9873515ea450_38 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_9873515ea450_38 (e : Evidence) :
    review check_9873515ea450_38 e = .complete ↔ fulfilled check_9873515ea450_38 e :=
  complete_iff check_9873515ea450_38 e
example : tests check_9873515ea450_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五十条（节选）　有关办理情况应当及时向常务委员会报告。
及时办理
-/
def check_9873515ea450_50 : Rule := ⟨.time, "有关办理情况", "及时", "向常务委员会报告"⟩
theorem rule_9873515ea450_50 (e : Evidence) :
    review check_9873515ea450_50 e = .complete ↔ fulfilled check_9873515ea450_50 e :=
  complete_iff check_9873515ea450_50 e
example : tests check_9873515ea450_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五十二条（节选）　常务委员会通过的地方性法规、决议、决定及其说明、修改情况的汇报、审议结果的报告，发布的公告等，应当及时在常务委员会公报和长春人大信息网上刊载。
及时办理
-/
def check_9873515ea450_52 : Rule := ⟨.time, "常务委员会通过的地方性法规、决议、决定及其说明、修改情况的汇报、审议结果的报告，发布的公告等，", "及时", "在常务委员会公报和长春人大信息网上刊载"⟩
theorem rule_9873515ea450_52 (e : Evidence) :
    review check_9873515ea450_52 e = .complete ↔ fulfilled check_9873515ea450_52 e :=
  complete_iff check_9873515ea450_52 e
example : tests check_9873515ea450_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十三条（节选）　大会秘书处应当及时了解旁听市民对会议议题及会议组织工作的意见建议，
及时办理
-/
def check_ba56b5dabdff_23 : Rule := ⟨.time, "大会秘书处", "及时", "了解旁听市民对会议议题及会议组织工作的意见建议"⟩
theorem rule_ba56b5dabdff_23 (e : Evidence) :
    review check_ba56b5dabdff_23 e = .complete ↔ fulfilled check_ba56b5dabdff_23 e :=
  complete_iff check_ba56b5dabdff_23 e
example : tests check_ba56b5dabdff_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十六条（节选）　被投诉、举报的单位或者个人，在接受主管企业负担监督管理工作的部门和有关部门调查时，应当如实提供有关资料，
如实提供
-/
def check_b9d7096a1780_16 : Rule := ⟨.truthful, "被投诉、举报的单位或者个人，在接受主管企业负担监督管理工作的部门和有关部门调查时，", "如实", "提供有关资料"⟩
theorem rule_b9d7096a1780_16 (e : Evidence) :
    review check_b9d7096a1780_16 e = .complete ↔ fulfilled check_b9d7096a1780_16 e :=
  complete_iff check_b9d7096a1780_16 e
example : tests check_b9d7096a1780_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第九条（节选）　市、县（市）区人民政府及其有关部门应当按照国家规定执行统一的市场准入负面清单制度。
依指定依据办理
-/
def check_45549668c7df_9 : Rule := ⟨.basis, "市、县（市）区人民政府及其有关部门", "按照国家规定", "执行统一的市场准入负面清单制度"⟩
theorem rule_45549668c7df_9 (e : Evidence) :
    review check_45549668c7df_9 e = .complete ↔ fulfilled check_45549668c7df_9 e :=
  complete_iff check_45549668c7df_9 e
example : tests check_45549668c7df_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十一条（节选）　申请人按要求补正材料后，有关部门应当及时出具办理结果意见，
及时办理
-/
def check_45549668c7df_31 : Rule := ⟨.time, "申请人按要求补正材料后，有关部门", "及时", "出具办理结果意见"⟩
theorem rule_45549668c7df_31 (e : Evidence) :
    review check_45549668c7df_31 e = .complete ↔ fulfilled check_45549668c7df_31 e :=
  complete_iff check_45549668c7df_31 e
example : tests check_45549668c7df_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十二条（节选）　依法建立企业破产案件财产处置联动机制，人民法院应当会同国有资产监督管理、人力资源和社会保障、医疗保障、税务、规划和自然资源、公安等有关部门建立破产企业土地、房产、车辆等处置工作规则，
会同办理
-/
def check_45549668c7df_72 : Rule := ⟨.joint, "依法建立企业破产案件财产处置联动机制，人民法院", "会同国有资产监督管理、人力资源和社会保障、医疗保障、税务、规划和自然资源、公安等有关部门", "建立破产企业土地、房产、车辆等处置工作规则"⟩
theorem rule_45549668c7df_72 (e : Evidence) :
    review check_45549668c7df_72 e = .complete ↔ fulfilled check_45549668c7df_72 e :=
  complete_iff check_45549668c7df_72 e
example : tests check_45549668c7df_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十八条（节选）　监察机关、司法机关应当及时将处理结果告知营商环境建设工作机构。
及时办理
-/
def check_45549668c7df_78 : Rule := ⟨.time, "监察机关、司法机关", "及时", "将处理结果告知营商环境建设工作机构"⟩
theorem rule_45549668c7df_78 (e : Evidence) :
    review check_45549668c7df_78 e = .complete ↔ fulfilled check_45549668c7df_78 e :=
  complete_iff check_45549668c7df_78 e
example : tests check_45549668c7df_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十九条（节选）　市、县（市）区城市供水企业对其管理的取水口、泵站、井群、输（配）水管网及附属设施、净水厂、贮水加压设施、水表等，应当按照有关规定定期检查维修，
依指定依据办理
-/
def check_7b8391d0e3f8_19 : Rule := ⟨.basis, "市、县（市）区城市供水企业对其管理的取水口、泵站、井群、输（配）水管网及附属设施、净水厂、贮水加压设施、水表等，", "按照有关规定", "定期检查维修"⟩
theorem rule_7b8391d0e3f8_19 (e : Evidence) :
    review check_7b8391d0e3f8_19 e = .complete ↔ fulfilled check_7b8391d0e3f8_19 e :=
  complete_iff check_7b8391d0e3f8_19 e
example : tests check_7b8391d0e3f8_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三十一条（节选）　市、县（市）区城市供水主管部门应当会同有关部门根据城市建设发展需要和城市供水专项规划，
会同办理
-/
def check_7b8391d0e3f8_31 : Rule := ⟨.joint, "市、县（市）区城市供水主管部门", "会同有关部门", "根据城市建设发展需要和城市供水专项规划"⟩
theorem rule_7b8391d0e3f8_31 (e : Evidence) :
    review check_7b8391d0e3f8_31 e = .complete ↔ fulfilled check_7b8391d0e3f8_31 e :=
  complete_iff check_7b8391d0e3f8_31 e
example : tests check_7b8391d0e3f8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十八条（节选）　市、县（市）区人民政府应当按照国家规定执行统一的市场准入负面清单制度。
依指定依据办理
-/
def check_4fb0b796d6ac_28 : Rule := ⟨.basis, "市、县（市）区人民政府", "按照国家规定", "执行统一的市场准入负面清单制度"⟩
theorem rule_4fb0b796d6ac_28 (e : Evidence) :
    review check_4fb0b796d6ac_28 e = .complete ↔ fulfilled check_4fb0b796d6ac_28 e :=
  complete_iff check_4fb0b796d6ac_28 e
example : tests check_4fb0b796d6ac_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十九条（节选）　对受自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件影响较大的中小企业，应当及时出台稳定就业、资金支持等方面的政策措施，
及时办理
-/
def check_4fb0b796d6ac_39 : Rule := ⟨.time, "对受自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件影响较大的中小企业，", "及时", "出台稳定就业、资金支持等方面的政策措施"⟩
theorem rule_4fb0b796d6ac_39 (e : Evidence) :
    review check_4fb0b796d6ac_39 e = .complete ↔ fulfilled check_4fb0b796d6ac_39 e :=
  complete_iff check_4fb0b796d6ac_39 e
example : tests check_4fb0b796d6ac_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十三条（节选）　具有应急避险功能的公园，应当按照公园建设与保护专项规划和有关规定设置应急避险设施。
依指定依据办理
-/
def check_5dd8178d2b35_13 : Rule := ⟨.basis, "具有应急避险功能的公园，", "按照公园建设与保护专项规划和有关规定", "设置应急避险设施"⟩
theorem rule_5dd8178d2b35_13 (e : Evidence) :
    review check_5dd8178d2b35_13 e = .complete ↔ fulfilled check_5dd8178d2b35_13 e :=
  complete_iff check_5dd8178d2b35_13 e
example : tests check_5dd8178d2b35_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十一条（节选）　县（市）区民政部门应当会同志愿服务工作有关部门建立为老志愿服务激励制度，
会同办理
-/
def check_1f7058b70cb9_31 : Rule := ⟨.joint, "县（市）区民政部门", "会同志愿服务工作有关部门", "建立为老志愿服务激励制度"⟩
theorem rule_1f7058b70cb9_31 (e : Evidence) :
    review check_1f7058b70cb9_31 e = .complete ↔ fulfilled check_1f7058b70cb9_31 e :=
  complete_iff check_1f7058b70cb9_31 e
example : tests check_1f7058b70cb9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十五条（节选）　县（市）区人民政府应当定期检查辖区内的养老服务设施规划和建设。
周期办理
-/
def check_1f7058b70cb9_75 : Rule := ⟨.period, "县（市）区人民政府", "定期", "检查辖区内的养老服务设施规划和建设"⟩
theorem rule_1f7058b70cb9_75 (e : Evidence) :
    review check_1f7058b70cb9_75 e = .complete ↔ fulfilled check_1f7058b70cb9_75 e :=
  complete_iff check_1f7058b70cb9_75 e
example : tests check_1f7058b70cb9_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十二条（节选）　工商、财政、税务、金融等部门应当按照国家和省、市有关规定给予支持和优惠。
依指定依据办理
-/
def check_f2cfa542b52f_22 : Rule := ⟨.basis, "工商、财政、税务、金融等部门", "按照国家和省、市有关规定", "给予支持和优惠"⟩
theorem rule_f2cfa542b52f_22 (e : Evidence) :
    review check_f2cfa542b52f_22 e = .complete ↔ fulfilled check_f2cfa542b52f_22 e :=
  complete_iff check_f2cfa542b52f_22 e
example : tests check_f2cfa542b52f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十条（节选）　市、县（市）区人民政府对在农村环境治理工作中表现突出、有显著成绩的单位和个人，应当按照有关规定给予奖励。
依指定依据办理
-/
def check_b66879de6dcf_10 : Rule := ⟨.basis, "市、县（市）区人民政府对在农村环境治理工作中表现突出、有显著成绩的单位和个人，", "按照有关规定", "给予奖励"⟩
theorem rule_b66879de6dcf_10 (e : Evidence) :
    review check_b66879de6dcf_10 e = .complete ↔ fulfilled check_b66879de6dcf_10 e :=
  complete_iff check_b66879de6dcf_10 e
example : tests check_b66879de6dcf_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十二条（节选）　市、县（市）区农业农村主管部门应当会同有关部门编制农村环境治理规划，
会同办理
-/
def check_b66879de6dcf_12 : Rule := ⟨.joint, "市、县（市）区农业农村主管部门", "会同有关部门", "编制农村环境治理规划"⟩
theorem rule_b66879de6dcf_12 (e : Evidence) :
    review check_b66879de6dcf_12 e = .complete ↔ fulfilled check_b66879de6dcf_12 e :=
  complete_iff check_b66879de6dcf_12 e
example : tests check_b66879de6dcf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十三条（节选）　法规公告公布后，常务委员会办公厅应当及时在常务委员会公报上刊登，
及时办理
-/
def check_3808b0159140_53 : Rule := ⟨.time, "法规公告公布后，常务委员会办公厅", "及时", "在常务委员会公报上刊登"⟩
theorem rule_3808b0159140_53 (e : Evidence) :
    review check_3808b0159140_53 e = .complete ↔ fulfilled check_3808b0159140_53 e :=
  complete_iff check_3808b0159140_53 e
example : tests check_3808b0159140_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第十五条（节选）　动物诊疗机构应当按照国家兽药管理的规定使用兽药，
依指定依据办理
-/
def check_05eda03d566b_15 : Rule := ⟨.basis, "动物诊疗机构", "按照国家兽药管理的规定", "使用兽药"⟩
theorem rule_05eda03d566b_15 (e : Evidence) :
    review check_05eda03d566b_15 e = .complete ↔ fulfilled check_05eda03d566b_15 e :=
  complete_iff check_05eda03d566b_15 e
example : tests check_05eda03d566b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十四条（节选）　危险废物收集、贮存、利用、处置单位因不可抗力无法正常收集危险废物的，应当及时告知产生危险废物的单位，
及时办理
-/
def check_2f418fe841d4_14 : Rule := ⟨.time, "危险废物收集、贮存、利用、处置单位因不可抗力无法正常收集危险废物的，", "及时", "告知产生危险废物的单位"⟩
theorem rule_2f418fe841d4_14 (e : Evidence) :
    review check_2f418fe841d4_14 e = .complete ↔ fulfilled check_2f418fe841d4_14 e :=
  complete_iff check_2f418fe841d4_14 e
example : tests check_2f418fe841d4_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十一条（节选）　保护规划的组织编制机关应当及时公布经依法批准的保护规划。
及时办理
-/
def check_f7ea3c4dc2b8_21 : Rule := ⟨.time, "保护规划的组织编制机关", "及时", "公布经依法批准的保护规划"⟩
theorem rule_f7ea3c4dc2b8_21 (e : Evidence) :
    review check_f7ea3c4dc2b8_21 e = .complete ↔ fulfilled check_f7ea3c4dc2b8_21 e :=
  complete_iff check_f7ea3c4dc2b8_21 e
example : tests check_f7ea3c4dc2b8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第九条（节选）　精神文明建设工作机构应当会同商务等有关部门组织开展反餐饮浪费的主题宣传活动，
会同办理
-/
def check_30883d445a01_9 : Rule := ⟨.joint, "精神文明建设工作机构", "会同商务等有关部门", "组织开展反餐饮浪费的主题宣传活动"⟩
theorem rule_30883d445a01_9 (e : Evidence) :
    review check_30883d445a01_9 e = .complete ↔ fulfilled check_30883d445a01_9 e :=
  complete_iff check_30883d445a01_9 e
example : tests check_30883d445a01_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十九条（节选）　接到投诉举报的部门，应当及时依法处理。
及时办理
-/
def check_30883d445a01_19 : Rule := ⟨.time, "接到投诉举报的部门，", "及时", "依法处理"⟩
theorem rule_30883d445a01_19 (e : Evidence) :
    review check_30883d445a01_19 e = .complete ↔ fulfilled check_30883d445a01_19 e :=
  complete_iff check_30883d445a01_19 e
example : tests check_30883d445a01_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十二条（节选）　特殊情况解除后，经营企业应当及时恢复原线路运营。
及时办理
-/
def check_73c706626289_22 : Rule := ⟨.time, "特殊情况解除后，经营企业", "及时", "恢复原线路运营"⟩
theorem rule_73c706626289_22 (e : Evidence) :
    review check_73c706626289_22 e = .complete ↔ fulfilled check_73c706626289_22 e :=
  complete_iff check_73c706626289_22 e
example : tests check_73c706626289_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第七条（节选）　对在城建档案管理工作中做出突出贡献的单位和个人，应当按照国家和省有关奖励规定给予表彰奖励。
依指定依据办理
-/
def check_36271675561a_7 : Rule := ⟨.basis, "对在城建档案管理工作中做出突出贡献的单位和个人，", "按照国家和省有关奖励规定", "给予表彰奖励"⟩
theorem rule_36271675561a_7 (e : Evidence) :
    review check_36271675561a_7 e = .complete ↔ fulfilled check_36271675561a_7 e :=
  complete_iff check_36271675561a_7 e
example : tests check_36271675561a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十五条（节选）　地下管线专业管理单位应当及时向城建档案管理机构报送更改、报废、漏测部分的管线现状图和资料。
及时办理
-/
def check_36271675561a_15 : Rule := ⟨.time, "地下管线专业管理单位", "及时", "向城建档案管理机构报送更改、报废、漏测部分的管线现状图和资料"⟩
theorem rule_36271675561a_15 (e : Evidence) :
    review check_36271675561a_15 e = .complete ↔ fulfilled check_36271675561a_15 e :=
  complete_iff check_36271675561a_15 e
example : tests check_36271675561a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十六条（节选）　项目转让人应当书面通知被拆迁人，
书面方式
-/
def check_f1305c0c50b3_26 : Rule := ⟨.written, "项目转让人", "书面", "通知被拆迁人"⟩
theorem rule_f1305c0c50b3_26 (e : Evidence) :
    review check_f1305c0c50b3_26 e = .complete ↔ fulfilled check_f1305c0c50b3_26 e :=
  complete_iff check_f1305c0c50b3_26 e
example : tests check_f1305c0c50b3_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十二条（节选）　有关行政执法部门或者乡（镇）人民政府应当及时将违法建设处置决定及其执行情况告知城市管理有关部门和供水、供电、供气、供热等单位，
及时办理
-/
def check_0b4d06f02c98_32 : Rule := ⟨.time, "有关行政执法部门或者乡（镇）人民政府", "及时", "将违法建设处置决定及其执行情况告知城市管理有关部门和供水、供电、供气、供热等单位"⟩
theorem rule_0b4d06f02c98_32 (e : Evidence) :
    review check_0b4d06f02c98_32 e = .complete ↔ fulfilled check_0b4d06f02c98_32 e :=
  complete_iff check_0b4d06f02c98_32 e
example : tests check_0b4d06f02c98_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十九条（节选）　幼儿园应当按照价格主管部门的有关规定收取保育教育费、住宿费、餐饮费、服务费和代收费。
依指定依据办理
-/
def check_d9106782bc39_19 : Rule := ⟨.basis, "幼儿园", "按照价格主管部门的有关规定", "收取保育教育费、住宿费、餐饮费、服务费和代收费"⟩
theorem rule_d9106782bc39_19 (e : Evidence) :
    review check_d9106782bc39_19 e = .complete ↔ fulfilled check_d9106782bc39_19 e :=
  complete_iff check_d9106782bc39_19 e
example : tests check_d9106782bc39_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十条（节选）　幼儿园应当按照国家和省有关规定设置班级人数。
依指定依据办理
-/
def check_d9106782bc39_20 : Rule := ⟨.basis, "幼儿园", "按照国家和省有关规定", "设置班级人数"⟩
theorem rule_d9106782bc39_20 (e : Evidence) :
    review check_d9106782bc39_20 e = .complete ↔ fulfilled check_d9106782bc39_20 e :=
  complete_iff check_d9106782bc39_20 e
example : tests check_d9106782bc39_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十七条（节选）　生产安全事故可能危及周边公众人身安全时，事故发生地人民政府应当立即组织疏散、撤离和安置相关人员，
立即办理
-/
def check_df78ac8642fc_57 : Rule := ⟨.time, "生产安全事故可能危及周边公众人身安全时，事故发生地人民政府", "立即", "组织疏散、撤离和安置相关人员"⟩
theorem rule_df78ac8642fc_57 (e : Evidence) :
    review check_df78ac8642fc_57 e = .complete ↔ fulfilled check_df78ac8642fc_57 e :=
  complete_iff check_df78ac8642fc_57 e
example : tests check_df78ac8642fc_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十七条（节选）　有关国家机关必须及时调查处理。
及时办理
-/
def check_0f14257b68c7_17 : Rule := ⟨.time, "有关国家机关", "及时", "调查处理"⟩
theorem rule_0f14257b68c7_17 (e : Evidence) :
    review check_0f14257b68c7_17 e = .complete ↔ fulfilled check_0f14257b68c7_17 e :=
  complete_iff check_0f14257b68c7_17 e
example : tests check_0f14257b68c7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十二条（节选）　登记机构发现房屋登记簿的记载错误，不涉及房屋权利归属和内容的，应当书面通知有关权利人在规定期限内办理更正登记；
书面方式
-/
def check_d00e61dcbfa1_62 : Rule := ⟨.written, "登记机构发现房屋登记簿的记载错误，不涉及房屋权利归属和内容的，", "书面", "通知有关权利人在规定期限内办理更正登记"⟩
theorem rule_d00e61dcbfa1_62 (e : Evidence) :
    review check_d00e61dcbfa1_62 e = .complete ↔ fulfilled check_d00e61dcbfa1_62 e :=
  complete_iff check_d00e61dcbfa1_62 e
example : tests check_d00e61dcbfa1_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第二十八条（节选）　对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，市、县（市）区人民政府应当按照国家有关规定给予补偿。
依指定依据办理
-/
def check_415d0b1a74dd_28 : Rule := ⟨.basis, "对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，市、县（市）区人民政府", "按照国家有关规定", "给予补偿"⟩
theorem rule_415d0b1a74dd_28 (e : Evidence) :
    review check_415d0b1a74dd_28 e = .complete ↔ fulfilled check_415d0b1a74dd_28 e :=
  complete_iff check_415d0b1a74dd_28 e
example : tests check_415d0b1a74dd_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十七条（节选）　档案安全保护设施应当定期维护、检修，
周期办理
-/
def check_9ee2f44c6a15_17 : Rule := ⟨.period, "档案安全保护设施", "定期", "维护、检修"⟩
theorem rule_9ee2f44c6a15_17 (e : Evidence) :
    review check_9ee2f44c6a15_17 e = .complete ↔ fulfilled check_9ee2f44c6a15_17 e :=
  complete_iff check_9ee2f44c6a15_17 e
example : tests check_9ee2f44c6a15_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十二条（节选）　接收档案，必须依照国家有关规定办理接收手续。
依指定依据办理
-/
def check_9ee2f44c6a15_32 : Rule := ⟨.basis, "接收档案，", "依照国家有关规定", "办理接收手续"⟩
theorem rule_9ee2f44c6a15_32 (e : Evidence) :
    review check_9ee2f44c6a15_32 e = .complete ↔ fulfilled check_9ee2f44c6a15_32 e :=
  complete_iff check_9ee2f44c6a15_32 e
example : tests check_9ee2f44c6a15_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十八条（节选）　大型群众性活动的承办者应当及时主动获取天气预报和气象灾害预警信息，
及时办理
-/
def check_496f77c7568f_18 : Rule := ⟨.time, "大型群众性活动的承办者", "及时", "主动获取天气预报和气象灾害预警信息"⟩
theorem rule_496f77c7568f_18 (e : Evidence) :
    review check_496f77c7568f_18 e = .complete ↔ fulfilled check_496f77c7568f_18 e :=
  complete_iff check_496f77c7568f_18 e
example : tests check_496f77c7568f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第五条（节选）　市、县（市）、双阳区、九台区人民政府水土保持主管部门应当会同有关部门编制本辖区水土保持规划，
会同办理
-/
def check_1bdda1a1df97_5 : Rule := ⟨.joint, "市、县（市）、双阳区、九台区人民政府水土保持主管部门", "会同有关部门", "编制本辖区水土保持规划"⟩
theorem rule_1bdda1a1df97_5 (e : Evidence) :
    review check_1bdda1a1df97_5 e = .complete ↔ fulfilled check_1bdda1a1df97_5 e :=
  complete_iff check_1bdda1a1df97_5 e
example : tests check_1bdda1a1df97_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十条（节选）　因发生事故或者其它突发事件，造成或者可能造成永久基本农田环境污染事故的，当事人必须立即采取措施处理，
立即办理
-/
def check_ed6aa9107147_30 : Rule := ⟨.time, "因发生事故或者其它突发事件，造成或者可能造成永久基本农田环境污染事故的，当事人", "立即", "采取措施处理"⟩
theorem rule_ed6aa9107147_30 (e : Evidence) :
    review check_ed6aa9107147_30 e = .complete ↔ fulfilled check_ed6aa9107147_30 e :=
  complete_iff check_ed6aa9107147_30 e
example : tests check_ed6aa9107147_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十二条（节选）　燃气供应严重短缺、供应中断等突发事件发生后，市和双阳区、九台区人民政府应当及时采取动用储备、紧急调度等应急措施，
及时办理
-/
def check_efdbfeede6b7_12 : Rule := ⟨.time, "燃气供应严重短缺、供应中断等突发事件发生后，市和双阳区、九台区人民政府", "及时", "采取动用储备、紧急调度等应急措施"⟩
theorem rule_efdbfeede6b7_12 (e : Evidence) :
    review check_efdbfeede6b7_12 e = .complete ↔ fulfilled check_efdbfeede6b7_12 e :=
  complete_iff check_efdbfeede6b7_12 e
example : tests check_efdbfeede6b7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十六条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患应当立即告知燃气经营企业，
立即办理
-/
def check_efdbfeede6b7_56 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患", "立即", "告知燃气经营企业"⟩
theorem rule_efdbfeede6b7_56 (e : Evidence) :
    review check_efdbfeede6b7_56 e = .complete ↔ fulfilled check_efdbfeede6b7_56 e :=
  complete_iff check_efdbfeede6b7_56 e
example : tests check_efdbfeede6b7_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十九条（节选）　市、县（市）区城市管理主管部门应当会同有关部门建立生活垃圾分类激励机制。
会同办理
-/
def check_37a5d2476fb6_39 : Rule := ⟨.joint, "市、县（市）区城市管理主管部门", "会同有关部门", "建立生活垃圾分类激励机制"⟩
theorem rule_37a5d2476fb6_39 (e : Evidence) :
    review check_37a5d2476fb6_39 e = .complete ↔ fulfilled check_37a5d2476fb6_39 e :=
  complete_iff check_37a5d2476fb6_39 e
example : tests check_37a5d2476fb6_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十八条（节选）　市、县（市）区城市管理主管部门应当向社会公布举报和投诉电话、信箱和电子邮件地址，
社会公开
-/
def check_37a5d2476fb6_48 : Rule := ⟨.publicNotice, "市、县（市）区城市管理主管部门", "向社会", "公布举报和投诉电话、信箱和电子邮件地址"⟩
theorem rule_37a5d2476fb6_48 (e : Evidence) :
    review check_37a5d2476fb6_48 e = .complete ↔ fulfilled check_37a5d2476fb6_48 e :=
  complete_iff check_37a5d2476fb6_48 e
example : tests check_37a5d2476fb6_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十八条（节选）　急救车辆及其急救设备应当定期检验、维护，
周期办理
-/
def check_ce4d30c74586_18 : Rule := ⟨.period, "急救车辆及其急救设备", "定期", "检验、维护"⟩
theorem rule_ce4d30c74586_18 (e : Evidence) :
    review check_ce4d30c74586_18 e = .complete ↔ fulfilled check_ce4d30c74586_18 e :=
  complete_iff check_ce4d30c74586_18 e
example : tests check_ce4d30c74586_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十七条（节选）　市、县（市）区人民政府科技主管部门应当会同有关部门建立科技创新诚信管理制度，
会同办理
-/
def check_61cff7ee9619_77 : Rule := ⟨.joint, "市、县（市）区人民政府科技主管部门", "会同有关部门", "建立科技创新诚信管理制度"⟩
theorem rule_61cff7ee9619_77 (e : Evidence) :
    review check_61cff7ee9619_77 e = .complete ↔ fulfilled check_61cff7ee9619_77 e :=
  complete_iff check_61cff7ee9619_77 e
example : tests check_61cff7ee9619_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十一条（节选）　发生自然灾害、意外伤害、公共安全等可能影响学生心理健康的事件，学校应当及时组织专业人员对学生进行心理援助。
及时办理
-/
def check_8107e6000256_11 : Rule := ⟨.time, "发生自然灾害、意外伤害、公共安全等可能影响学生心理健康的事件，学校", "及时", "组织专业人员对学生进行心理援助"⟩
theorem rule_8107e6000256_11 (e : Evidence) :
    review check_8107e6000256_11 e = .complete ↔ fulfilled check_8107e6000256_11 e :=
  complete_iff check_8107e6000256_11 e
example : tests check_8107e6000256_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十六条（节选）　对处于职业发展特定时期或者在特殊岗位工作的职工，应当定期进行心理健康检查、评估和辅导。
周期办理
-/
def check_8107e6000256_16 : Rule := ⟨.period, "对处于职业发展特定时期或者在特殊岗位工作的职工，", "定期", "进行心理健康检查、评估和辅导"⟩
theorem rule_8107e6000256_16 (e : Evidence) :
    review check_8107e6000256_16 e = .complete ↔ fulfilled check_8107e6000256_16 e :=
  complete_iff check_8107e6000256_16 e
example : tests check_8107e6000256_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十六条（节选）　市、县（市）区人民政府统计机构和有关部门应当定期对在岗统计人员进行专业培训和职业道德教育，
周期办理
-/
def check_b878de13e74a_16 : Rule := ⟨.period, "市、县（市）区人民政府统计机构和有关部门", "定期", "对在岗统计人员进行专业培训和职业道德教育"⟩
theorem rule_b878de13e74a_16 (e : Evidence) :
    review check_b878de13e74a_16 e = .complete ↔ fulfilled check_b878de13e74a_16 e :=
  complete_iff check_b878de13e74a_16 e
example : tests check_b878de13e74a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十六条（节选）　市、县（市）区人民政府统计机构应当会同有关部门建立统一的统计基本单位名录库。
会同办理
-/
def check_b878de13e74a_26 : Rule := ⟨.joint, "市、县（市）区人民政府统计机构", "会同有关部门", "建立统一的统计基本单位名录库"⟩
theorem rule_b878de13e74a_26 (e : Evidence) :
    review check_b878de13e74a_26 e = .complete ↔ fulfilled check_b878de13e74a_26 e :=
  complete_iff check_b878de13e74a_26 e
example : tests check_b878de13e74a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十六条（节选）　国家机关、企业事业单位和其他组织等统计调查对象应当按照国家有关规定设置原始记录、统计台账，
依指定依据办理
-/
def check_b878de13e74a_36 : Rule := ⟨.basis, "国家机关、企业事业单位和其他组织等统计调查对象", "按照国家有关规定", "设置原始记录、统计台账"⟩
theorem rule_b878de13e74a_36 (e : Evidence) :
    review check_b878de13e74a_36 e = .complete ↔ fulfilled check_b878de13e74a_36 e :=
  complete_iff check_b878de13e74a_36 e
example : tests check_b878de13e74a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十四条（节选）　市、县（市）区人民政府统计机构依法履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_b878de13e74a_44 : Rule := ⟨.truthful, "市、县（市）区人民政府统计机构依法履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_b878de13e74a_44 (e : Evidence) :
    review check_b878de13e74a_44 e = .complete ↔ fulfilled check_b878de13e74a_44 e :=
  complete_iff check_b878de13e74a_44 e
example : tests check_b878de13e74a_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十五条（节选）　市、县（市）区人民政府统计机构应当会同有关部门对统计严重失信企业和责任人员实施联合惩戒。
会同办理
-/
def check_b878de13e74a_45 : Rule := ⟨.joint, "市、县（市）区人民政府统计机构", "会同有关部门", "对统计严重失信企业和责任人员实施联合惩戒"⟩
theorem rule_b878de13e74a_45 (e : Evidence) :
    review check_b878de13e74a_45 e = .complete ↔ fulfilled check_b878de13e74a_45 e :=
  complete_iff check_b878de13e74a_45 e
example : tests check_b878de13e74a_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五条（节选）　老龄工作机构应当会同统计、公安、民政、人力资源和社会保障、卫生健康等部门建立老年人状况调查统计和发布制度。
会同办理
-/
def check_9463d9cc8fa7_5 : Rule := ⟨.joint, "老龄工作机构", "会同统计、公安、民政、人力资源和社会保障、卫生健康等部门", "建立老年人状况调查统计和发布制度"⟩
theorem rule_9463d9cc8fa7_5 (e : Evidence) :
    review check_9463d9cc8fa7_5 e = .complete ↔ fulfilled check_9463d9cc8fa7_5 e :=
  complete_iff check_9463d9cc8fa7_5 e
example : tests check_9463d9cc8fa7_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十一条（节选）　赡养人应当定期探望入住养老机构的老年人。
周期办理
-/
def check_9463d9cc8fa7_11 : Rule := ⟨.period, "赡养人", "定期", "探望入住养老机构的老年人"⟩
theorem rule_9463d9cc8fa7_11 (e : Evidence) :
    review check_9463d9cc8fa7_11 e = .complete ↔ fulfilled check_9463d9cc8fa7_11 e :=
  complete_iff check_9463d9cc8fa7_11 e
example : tests check_9463d9cc8fa7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十二条（节选）　居民委员会（社区）、村民委员会、养老机构、老年人组织和老年人退休前所在单位发现赡养人侮辱、虐待、遗弃老年人，或者对老年人实施其他家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_9463d9cc8fa7_12 : Rule := ⟨.time, "居民委员会（社区）、村民委员会、养老机构、老年人组织和老年人退休前所在单位发现赡养人侮辱、虐待、遗弃老年人，或者对老年人实施其他家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_9463d9cc8fa7_12 (e : Evidence) :
    review check_9463d9cc8fa7_12 e = .complete ↔ fulfilled check_9463d9cc8fa7_12 e :=
  complete_iff check_9463d9cc8fa7_12 e
example : tests check_9463d9cc8fa7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十二条（节选）　各类公共场所的交通、体育、文化、信息服务等设施应当根据老年人的身心特点在照明、查询以及紧急救助等方面进行优化并按照有关规定设置安全辅助设施。
依指定依据办理
-/
def check_9463d9cc8fa7_42 : Rule := ⟨.basis, "各类公共场所的交通、体育、文化、信息服务等设施", "根据老年人的身心特点在照明、查询以及紧急救助等方面进行优化并按照有关规定", "设置安全辅助设施"⟩
theorem rule_9463d9cc8fa7_42 (e : Evidence) :
    review check_9463d9cc8fa7_42 e = .complete ↔ fulfilled check_9463d9cc8fa7_42 e :=
  complete_iff check_9463d9cc8fa7_42 e
example : tests check_9463d9cc8fa7_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十条（节选）　畜禽屠宰厂（场）生产区域应当定期清洗消毒，
周期办理
-/
def check_d77b6c85b624_10 : Rule := ⟨.period, "畜禽屠宰厂（场）生产区域", "定期", "清洗消毒"⟩
theorem rule_d77b6c85b624_10 (e : Evidence) :
    review check_d77b6c85b624_10 e = .complete ↔ fulfilled check_d77b6c85b624_10 e :=
  complete_iff check_d77b6c85b624_10 e
example : tests check_d77b6c85b624_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第三十二条（节选）　发生肉品质量安全事故，需要启动应急预案的，市、县（市）区人民政府应当立即成立事故处置指挥机构，
立即办理
-/
def check_d77b6c85b624_32 : Rule := ⟨.time, "发生肉品质量安全事故，需要启动应急预案的，市、县（市）区人民政府", "立即", "成立事故处置指挥机构"⟩
theorem rule_d77b6c85b624_32 (e : Evidence) :
    review check_d77b6c85b624_32 e = .complete ↔ fulfilled check_d77b6c85b624_32 e :=
  complete_iff check_d77b6c85b624_32 e
example : tests check_d77b6c85b624_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十六条（节选）　市人民政府相关部门应当定期对能源生产、经营单位的供能质量进行监督检查。
周期办理
-/
def check_a3affde58831_16 : Rule := ⟨.period, "市人民政府相关部门", "定期", "对能源生产、经营单位的供能质量进行监督检查"⟩
theorem rule_a3affde58831_16 (e : Evidence) :
    review check_a3affde58831_16 e = .complete ↔ fulfilled check_a3affde58831_16 e :=
  complete_iff check_a3affde58831_16 e
example : tests check_a3affde58831_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十条（节选）　作业过程中出现危及运营安全情形时，作业单位应当立即停止作业，
立即办理
-/
def check_2ed894ca30c5_40 : Rule := ⟨.time, "作业过程中出现危及运营安全情形时，作业单位", "立即", "停止作业"⟩
theorem rule_2ed894ca30c5_40 (e : Evidence) :
    review check_2ed894ca30c5_40 e = .complete ↔ fulfilled check_2ed894ca30c5_40 e :=
  complete_iff check_2ed894ca30c5_40 e
example : tests check_2ed894ca30c5_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十二条（节选）　市轨道交通建设、交通运输主管部门应当会同有关部门制定本市轨道交通建设、运营突发事件应急预案，
会同办理
-/
def check_2ed894ca30c5_42 : Rule := ⟨.joint, "市轨道交通建设、交通运输主管部门", "会同有关部门", "制定本市轨道交通建设、运营突发事件应急预案"⟩
theorem rule_2ed894ca30c5_42 (e : Evidence) :
    review check_2ed894ca30c5_42 e = .complete ↔ fulfilled check_2ed894ca30c5_42 e :=
  complete_iff check_2ed894ca30c5_42 e
example : tests check_2ed894ca30c5_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第八条（节选）　野生动物保护主管部门和其他有关部门对举报或者控告，应当及时依法查处。
及时办理
-/
def check_0c94c44f86b9_8 : Rule := ⟨.time, "野生动物保护主管部门和其他有关部门对举报或者控告，", "及时", "依法查处"⟩
theorem rule_0c94c44f86b9_8 (e : Evidence) :
    review check_0c94c44f86b9_8 e = .complete ↔ fulfilled check_0c94c44f86b9_8 e :=
  complete_iff check_0c94c44f86b9_8 e
example : tests check_0c94c44f86b9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第二十一条（节选）　任何单位和个人发现保护的野生动物受到自然灾害或者疾病威胁，以及受伤、迷途、被困时，应当及时报告野生动物保护主管部门并配合做好紧急救护。
及时办理
-/
def check_0c94c44f86b9_21 : Rule := ⟨.time, "任何单位和个人发现保护的野生动物受到自然灾害或者疾病威胁，以及受伤、迷途、被困时，", "及时", "报告野生动物保护主管部门并配合做好紧急救护"⟩
theorem rule_0c94c44f86b9_21 (e : Evidence) :
    review check_0c94c44f86b9_21 e = .complete ↔ fulfilled check_0c94c44f86b9_21 e :=
  complete_iff check_0c94c44f86b9_21 e
example : tests check_0c94c44f86b9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十六条（节选）　市、县（市）区人民政府有关部门依法扣留、没收的野生动物及其制品，应当及时移交野生动物保护主管部门按照有关规定处理。
及时办理
-/
def check_0c94c44f86b9_36 : Rule := ⟨.time, "市、县（市）区人民政府有关部门依法扣留、没收的野生动物及其制品，", "及时", "移交野生动物保护主管部门按照有关规定处理"⟩
theorem rule_0c94c44f86b9_36 (e : Evidence) :
    review check_0c94c44f86b9_36 e = .complete ↔ fulfilled check_0c94c44f86b9_36 e :=
  complete_iff check_0c94c44f86b9_36 e
example : tests check_0c94c44f86b9_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第十条（节选）　市人大财经委员会在初步审查中对预算安排的重大事项，应当及时向市人大常委会主任会议报告。
及时办理
-/
def check_977e3322a93b_10 : Rule := ⟨.time, "市人大财经委员会在初步审查中对预算安排的重大事项，", "及时", "向市人大常委会主任会议报告"⟩
theorem rule_977e3322a93b_10 (e : Evidence) :
    review check_977e3322a93b_10 e = .complete ↔ fulfilled check_977e3322a93b_10 e :=
  complete_iff check_977e3322a93b_10 e
example : tests check_977e3322a93b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十五条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案。
及时办理
-/
def check_b285b05dbf89_15 : Rule := ⟨.time, "学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者遭受或者疑似遭受家庭暴力的，", "及时", "向公安机关报案"⟩
theorem rule_b285b05dbf89_15 (e : Evidence) :
    review check_b285b05dbf89_15 e = .complete ↔ fulfilled check_b285b05dbf89_15 e :=
  complete_iff check_b285b05dbf89_15 e
example : tests check_b285b05dbf89_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第二十四条（节选）　在学校、幼儿园就读的未成年人遭受家庭暴力伤害的，其所在学校、幼儿园应当及时向公安机关报案，
及时办理
-/
def check_b285b05dbf89_24 : Rule := ⟨.time, "在学校、幼儿园就读的未成年人遭受家庭暴力伤害的，其所在学校、幼儿园", "及时", "向公安机关报案"⟩
theorem rule_b285b05dbf89_24 (e : Evidence) :
    review check_b285b05dbf89_24 e = .complete ↔ fulfilled check_b285b05dbf89_24 e :=
  complete_iff check_b285b05dbf89_24 e
example : tests check_b285b05dbf89_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第九条（节选）　市、县（市）区生态环境部门应当会同同级发展和改革、水行政、城乡建设、规划和自然资源、卫生健康等部门编制本行政区域的饮用水水源地环境保护规划；
会同办理
-/
def check_5c11ad1a5271_9 : Rule := ⟨.joint, "市、县（市）区生态环境部门", "会同同级发展和改革、水行政、城乡建设、规划和自然资源、卫生健康等部门", "编制本行政区域的饮用水水源地环境保护规划"⟩
theorem rule_5c11ad1a5271_9 (e : Evidence) :
    review check_5c11ad1a5271_9 e = .complete ↔ fulfilled check_5c11ad1a5271_9 e :=
  complete_iff check_5c11ad1a5271_9 e
example : tests check_5c11ad1a5271_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十五条（节选）　保护区、准保护区和保护范围内河湖的各级河长、湖长，应当按照河长制、湖长制的有关规定组织领导饮用水水源保护、水域岸线管理、水污染防治、水环境治理等工作。
依指定依据办理
-/
def check_5c11ad1a5271_15 : Rule := ⟨.basis, "保护区、准保护区和保护范围内河湖的各级河长、湖长，", "按照河长制、湖长制的有关规定", "组织领导饮用水水源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_5c11ad1a5271_15 (e : Evidence) :
    review check_5c11ad1a5271_15 e = .complete ↔ fulfilled check_5c11ad1a5271_15 e :=
  complete_iff check_5c11ad1a5271_15 e
example : tests check_5c11ad1a5271_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十九条（节选）　对汽开区内的出口重点零部件企业，在立项、核准、备案、技术改造贴息、专项资金申报以及银行贷款等方面，汽开区管委会应当按照有关规定给予支持。
依指定依据办理
-/
def check_9a4f77c01dfc_29 : Rule := ⟨.basis, "对汽开区内的出口重点零部件企业，在立项、核准、备案、技术改造贴息、专项资金申报以及银行贷款等方面，汽开区管委会", "按照有关规定", "给予支持"⟩
theorem rule_9a4f77c01dfc_29 (e : Evidence) :
    review check_9a4f77c01dfc_29 e = .complete ↔ fulfilled check_9a4f77c01dfc_29 e :=
  complete_iff check_9a4f77c01dfc_29 e
example : tests check_9a4f77c01dfc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
