import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十一条（节选）　逐步推行供热设施改造资金由政府与居民、社会力量合理共担机制，申请人应当按照有关规定承担相关费用。
依指定依据办理
-/
def check_baf467034e26_21 : Rule := ⟨.basis, "逐步推行供热设施改造资金由政府与居民、社会力量合理共担机制，申请人", "按照有关规定", "承担相关费用"⟩
theorem rule_baf467034e26_21 (e : Evidence) :
    review check_baf467034e26_21 e = .complete ↔ fulfilled check_baf467034e26_21 e :=
  complete_iff check_baf467034e26_21 e
example : tests check_baf467034e26_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第四十三条（节选）　用户室内（含储藏室、车库等）自有供热设施和公共供热设施发生泄漏等紧急情况，对公共安全和其他用户的利益造成严重影响时，供热企业应当立即采取应急措施，
立即办理
-/
def check_baf467034e26_43 : Rule := ⟨.time, "用户室内（含储藏室、车库等）自有供热设施和公共供热设施发生泄漏等紧急情况，对公共安全和其他用户的利益造成严重影响时，供热企业", "立即", "采取应急措施"⟩
theorem rule_baf467034e26_43 (e : Evidence) :
    review check_baf467034e26_43 e = .complete ↔ fulfilled check_baf467034e26_43 e :=
  complete_iff check_baf467034e26_43 e
example : tests check_baf467034e26_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第六条（节选）　市人民政府应当及时公布市辖区内的重点管理区，
及时办理
-/
def check_c99f1a381330_6 : Rule := ⟨.time, "市人民政府", "及时", "公布市辖区内的重点管理区"⟩
theorem rule_c99f1a381330_6 (e : Evidence) :
    review check_c99f1a381330_6 e = .complete ↔ fulfilled check_c99f1a381330_6 e :=
  complete_iff check_c99f1a381330_6 e
example : tests check_c99f1a381330_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第八条（节选）　相关部门应当向社会公布投诉、举报渠道，
社会公开
-/
def check_c99f1a381330_8 : Rule := ⟨.publicNotice, "相关部门", "向社会", "公布投诉、举报渠道"⟩
theorem rule_c99f1a381330_8 (e : Evidence) :
    review check_c99f1a381330_8 e = .complete ↔ fulfilled check_c99f1a381330_8 e :=
  complete_iff check_c99f1a381330_8 e
example : tests check_c99f1a381330_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人或者其他携犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_c99f1a381330_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人或者其他携犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_c99f1a381330_26 (e : Evidence) :
    review check_c99f1a381330_26 e = .complete ↔ fulfilled check_c99f1a381330_26 e :=
  complete_iff check_c99f1a381330_26 e
example : tests check_c99f1a381330_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十七条（节选）　对患有或者疑似患有狂犬病的犬只，养犬人或者犬只经营、诊疗机构应当立即采取隔离等控制措施，
立即办理
-/
def check_c99f1a381330_27 : Rule := ⟨.time, "对患有或者疑似患有狂犬病的犬只，养犬人或者犬只经营、诊疗机构", "立即", "采取隔离等控制措施"⟩
theorem rule_c99f1a381330_27 (e : Evidence) :
    review check_c99f1a381330_27 e = .complete ↔ fulfilled check_c99f1a381330_27 e :=
  complete_iff check_c99f1a381330_27 e
example : tests check_c99f1a381330_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第七条（节选）　城市中的单位和有劳动能力的公民，应当按照国家规定履行植树义务或者其他绿化义务。
依指定依据办理
-/
def check_b2c5ca888163_7 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "按照国家规定", "履行植树义务或者其他绿化义务"⟩
theorem rule_b2c5ca888163_7 (e : Evidence) :
    review check_b2c5ca888163_7 e = .complete ↔ fulfilled check_b2c5ca888163_7 e :=
  complete_iff check_b2c5ca888163_7 e
example : tests check_b2c5ca888163_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十一条（节选）　市、县（市）规划行政主管部门应当会同本级城市绿化行政主管部门根据国土空间规划、城市绿地系统规划、详细规划，
会同办理
-/
def check_b2c5ca888163_11 : Rule := ⟨.joint, "市、县（市）规划行政主管部门", "会同本级城市绿化行政主管部门", "根据国土空间规划、城市绿地系统规划、详细规划"⟩
theorem rule_b2c5ca888163_11 (e : Evidence) :
    review check_b2c5ca888163_11 e = .complete ↔ fulfilled check_b2c5ca888163_11 e :=
  complete_iff check_b2c5ca888163_11 e
example : tests check_b2c5ca888163_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第九条（节选）　保护名录实施动态管理，新发现的大运河文化遗产，应当及时列入保护名录。
及时办理
-/
def check_ac8b46ac042b_9 : Rule := ⟨.time, "保护名录实施动态管理，新发现的大运河文化遗产，", "及时", "列入保护名录"⟩
theorem rule_ac8b46ac042b_9 (e : Evidence) :
    review check_ac8b46ac042b_9 e = .complete ↔ fulfilled check_ac8b46ac042b_9 e :=
  complete_iff check_ac8b46ac042b_9 e
example : tests check_ac8b46ac042b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十九条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，市、县（市、区）人民政府或者有关部门应当依照法律、法规和有关规定予以表彰、奖励。
依指定依据办理
-/
def check_bac16612ad55_29 : Rule := ⟨.basis, "对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，市、县（市、区）人民政府或者有关部门", "依照法律、法规和有关规定", "予以表彰、奖励"⟩
theorem rule_bac16612ad55_29 (e : Evidence) :
    review check_bac16612ad55_29 e = .complete ↔ fulfilled check_bac16612ad55_29 e :=
  complete_iff check_bac16612ad55_29 e
example : tests check_bac16612ad55_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第三十二条（节选）　市、县（市、区）精神文明建设指导机构应当会同有关部门建立志愿服务激励回馈制度，
会同办理
-/
def check_bac16612ad55_32 : Rule := ⟨.joint, "市、县（市、区）精神文明建设指导机构", "会同有关部门", "建立志愿服务激励回馈制度"⟩
theorem rule_bac16612ad55_32 (e : Evidence) :
    review check_bac16612ad55_32 e = .complete ↔ fulfilled check_bac16612ad55_32 e :=
  complete_iff check_bac16612ad55_32 e
example : tests check_bac16612ad55_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十四条（节选）　对出现破损、倾斜、残缺、污损、褪色、灯光显示不全等情形的，设置人应当及时修复或者更新。
及时办理
-/
def check_95b86cd61084_24 : Rule := ⟨.time, "对出现破损、倾斜、残缺、污损、褪色、灯光显示不全等情形的，设置人", "及时", "修复或者更新"⟩
theorem rule_95b86cd61084_24 (e : Evidence) :
    review check_95b86cd61084_24 e = .complete ↔ fulfilled check_95b86cd61084_24 e :=
  complete_iff check_95b86cd61084_24 e
example : tests check_95b86cd61084_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十一条（节选）　对在紧急救助中做出突出贡献的公民，市、县（市、区）人民政府及其有关主管部门应当按照国家和省有关规定给予表扬、奖励。
依指定依据办理
-/
def check_b547e52de0d2_31 : Rule := ⟨.basis, "对在紧急救助中做出突出贡献的公民，市、县（市、区）人民政府及其有关主管部门", "按照国家和省有关规定", "给予表扬、奖励"⟩
theorem rule_b547e52de0d2_31 (e : Evidence) :
    review check_b547e52de0d2_31 e = .complete ↔ fulfilled check_b547e52de0d2_31 e :=
  complete_iff check_b547e52de0d2_31 e
example : tests check_b547e52de0d2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十三条（节选）　对可能发生威胁人身安全的山洪、洪水、内涝、山体滑坡、泥石流、塌陷等灾害影响的区域，乡镇人民政府、街道办事处以及有关单位接到暴雨预警信号后，应当立即组织人员转移避险，
立即办理
-/
def check_64e73dee8304_23 : Rule := ⟨.time, "对可能发生威胁人身安全的山洪、洪水、内涝、山体滑坡、泥石流、塌陷等灾害影响的区域，乡镇人民政府、街道办事处以及有关单位接到暴雨预警信号后，", "立即", "组织人员转移避险"⟩
theorem rule_64e73dee8304_23 (e : Evidence) :
    review check_64e73dee8304_23 e = .complete ↔ fulfilled check_64e73dee8304_23 e :=
  complete_iff check_64e73dee8304_23 e
example : tests check_64e73dee8304_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十七条（节选）　泰山风景名胜区管委会以及其他旅游景区和游乐场所的管理机构接到暴雨预警信号后，应当及时向游客发布灾害风险提示，
及时办理
-/
def check_64e73dee8304_27 : Rule := ⟨.time, "泰山风景名胜区管委会以及其他旅游景区和游乐场所的管理机构接到暴雨预警信号后，", "及时", "向游客发布灾害风险提示"⟩
theorem rule_64e73dee8304_27 (e : Evidence) :
    review check_64e73dee8304_27 e = .complete ↔ fulfilled check_64e73dee8304_27 e :=
  complete_iff check_64e73dee8304_27 e
example : tests check_64e73dee8304_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十八条（节选）　城区发生暴雨时，城市管理、公安、住房和城乡建设等有关部门应当及时对易积水区域、路段开展巡查、排水作业，
及时办理
-/
def check_64e73dee8304_28 : Rule := ⟨.time, "城区发生暴雨时，城市管理、公安、住房和城乡建设等有关部门", "及时", "对易积水区域、路段开展巡查、排水作业"⟩
theorem rule_64e73dee8304_28 (e : Evidence) :
    review check_64e73dee8304_28 e = .complete ↔ fulfilled check_64e73dee8304_28 e :=
  complete_iff check_64e73dee8304_28 e
example : tests check_64e73dee8304_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十二条（节选）　高耗水企业应当按照国家和省规定使用再生水。
依指定依据办理
-/
def check_f8bb4b746ed3_22 : Rule := ⟨.basis, "高耗水企业", "按照国家和省规定", "使用再生水"⟩
theorem rule_f8bb4b746ed3_22 (e : Evidence) :
    review check_f8bb4b746ed3_22 e = .complete ↔ fulfilled check_f8bb4b746ed3_22 e :=
  complete_iff check_f8bb4b746ed3_22 e
example : tests check_f8bb4b746ed3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十一条（节选）　临时用地期满后，用地单位应当及时复垦、恢复种植条件，
及时办理
-/
def check_cc68abffa4dd_11 : Rule := ⟨.time, "临时用地期满后，用地单位", "及时", "复垦、恢复种植条件"⟩
theorem rule_cc68abffa4dd_11 (e : Evidence) :
    review check_cc68abffa4dd_11 e = .complete ↔ fulfilled check_cc68abffa4dd_11 e :=
  complete_iff check_cc68abffa4dd_11 e
example : tests check_cc68abffa4dd_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十二条（节选）　因发生事故或者其他突然性事件，造成或者可能造成汶阳田环境污染事故的，当事人必须立即采取措施处理，
立即办理
-/
def check_cc68abffa4dd_22 : Rule := ⟨.time, "因发生事故或者其他突然性事件，造成或者可能造成汶阳田环境污染事故的，当事人", "立即", "采取措施处理"⟩
theorem rule_cc68abffa4dd_22 (e : Evidence) :
    review check_cc68abffa4dd_22 e = .complete ↔ fulfilled check_cc68abffa4dd_22 e :=
  complete_iff check_cc68abffa4dd_22 e
example : tests check_cc68abffa4dd_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十二条（节选）　属于危险废物的有害垃圾，应当按照危险废物管理有关规定进行收集运输。
依指定依据办理
-/
def check_0b36fc171dda_32 : Rule := ⟨.basis, "属于危险废物的有害垃圾，", "按照危险废物管理有关规定", "进行收集运输"⟩
theorem rule_0b36fc171dda_32 (e : Evidence) :
    review check_0b36fc171dda_32 e = .complete ↔ fulfilled check_0b36fc171dda_32 e :=
  complete_iff check_0b36fc171dda_32 e
example : tests check_0b36fc171dda_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十一条（节选）　泰山景区管委会应当会同相关部门加强对泰山景区内奇石交易场所的监管，
会同办理
-/
def check_5d28ef99fd9b_31 : Rule := ⟨.joint, "泰山景区管委会", "会同相关部门", "加强对泰山景区内奇石交易场所的监管"⟩
theorem rule_5d28ef99fd9b_31 (e : Evidence) :
    review check_5d28ef99fd9b_31 e = .complete ↔ fulfilled check_5d28ef99fd9b_31 e :=
  complete_iff check_5d28ef99fd9b_31 e
example : tests check_5d28ef99fd9b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
