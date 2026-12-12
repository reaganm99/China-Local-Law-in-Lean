import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十二条（节选）　市、县（区）人才工作综合主管部门应当会同相关主管部门建立完善制造业、科技创新、教育、医疗卫生和乡村振兴等重点领域的高层次人才引进机制，
会同办理
-/
def check_f33efc3ecf96_22 : Rule := ⟨.joint, "市、县（区）人才工作综合主管部门", "会同相关主管部门", "建立完善制造业、科技创新、教育、医疗卫生和乡村振兴等重点领域的高层次人才引进机制"⟩
theorem rule_f33efc3ecf96_22 (e : Evidence) :
    review check_f33efc3ecf96_22 e = .complete ↔ fulfilled check_f33efc3ecf96_22 e :=
  complete_iff check_f33efc3ecf96_22 e
example : tests check_f33efc3ecf96_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十三条（节选）　市、县（区）人才工作综合主管部门应当会同机构编制、人力资源社会保障等主管部门做好人才编制规划，
会同办理
-/
def check_f33efc3ecf96_23 : Rule := ⟨.joint, "市、县（区）人才工作综合主管部门", "会同机构编制、人力资源社会保障等主管部门", "做好人才编制规划"⟩
theorem rule_f33efc3ecf96_23 (e : Evidence) :
    review check_f33efc3ecf96_23 e = .complete ↔ fulfilled check_f33efc3ecf96_23 e :=
  complete_iff check_f33efc3ecf96_23 e
example : tests check_f33efc3ecf96_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第二十条（节选）　矿山闭矿时应当及时进行复垦复绿。
及时办理
-/
def check_e5f345f5d0d8_20 : Rule := ⟨.time, "矿山闭矿时", "及时", "进行复垦复绿"⟩
theorem rule_e5f345f5d0d8_20 (e : Evidence) :
    review check_e5f345f5d0d8_20 e = .complete ↔ fulfilled check_e5f345f5d0d8_20 e :=
  complete_iff check_e5f345f5d0d8_20 e
example : tests check_e5f345f5d0d8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十五条（节选）　市、县（区）人民政府应当按照国家和省有关规定建立健全精神文明建设评选与表彰奖励等制度；
依指定依据办理
-/
def check_d4e6b0b673cf_25 : Rule := ⟨.basis, "市、县（区）人民政府", "按照国家和省有关规定", "建立健全精神文明建设评选与表彰奖励等制度"⟩
theorem rule_d4e6b0b673cf_25 (e : Evidence) :
    review check_d4e6b0b673cf_25 e = .complete ↔ fulfilled check_d4e6b0b673cf_25 e :=
  complete_iff check_d4e6b0b673cf_25 e
example : tests check_d4e6b0b673cf_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三十二条（节选）　市人民政府应当会同韶关市人民政府建立新丰江流域生态环境联合预防预警和应急处置联动机制，
会同办理
-/
def check_55b6f8f85cc9_32 : Rule := ⟨.joint, "市人民政府", "会同韶关市人民政府", "建立新丰江流域生态环境联合预防预警和应急处置联动机制"⟩
theorem rule_55b6f8f85cc9_32 (e : Evidence) :
    review check_55b6f8f85cc9_32 e = .complete ↔ fulfilled check_55b6f8f85cc9_32 e :=
  complete_iff check_55b6f8f85cc9_32 e
example : tests check_55b6f8f85cc9_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三十四条（节选）　市、相关县（区）人民代表大会常务委员会应当会同韶关市同级人民代表大会常务委员会建立新丰江流域监督协作机制，
会同办理
-/
def check_55b6f8f85cc9_34 : Rule := ⟨.joint, "市、相关县（区）人民代表大会常务委员会", "会同韶关市同级人民代表大会常务委员会", "建立新丰江流域监督协作机制"⟩
theorem rule_55b6f8f85cc9_34 (e : Evidence) :
    review check_55b6f8f85cc9_34 e = .complete ↔ fulfilled check_55b6f8f85cc9_34 e :=
  complete_iff check_55b6f8f85cc9_34 e
example : tests check_55b6f8f85cc9_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第七条（节选）　应当每年定期进行应急演练，
逐年办理
-/
def check_6d983bd94006_7 : Rule := ⟨.period, "", "每年", "定期进行应急演练"⟩
theorem rule_6d983bd94006_7 (e : Evidence) :
    review check_6d983bd94006_7 e = .complete ↔ fulfilled check_6d983bd94006_7 e :=
  complete_iff check_6d983bd94006_7 e
example : tests check_6d983bd94006_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十七条（节选）　预警范围内的乡镇人民政府、街道办事处应当及时启动相应级别的应急响应，
及时办理
-/
def check_6d983bd94006_17 : Rule := ⟨.time, "预警范围内的乡镇人民政府、街道办事处", "及时", "启动相应级别的应急响应"⟩
theorem rule_6d983bd94006_17 (e : Evidence) :
    review check_6d983bd94006_17 e = .complete ↔ fulfilled check_6d983bd94006_17 e :=
  complete_iff check_6d983bd94006_17 e
example : tests check_6d983bd94006_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十五条（节选）　对于非电力用户原因引起的，供电企业应当免费维修或者更换用电计量装置，
免费办理
-/
def check_b7c49c099cb0_25 : Rule := ⟨.free, "对于非电力用户原因引起的，供电企业", "免费", "维修或者更换用电计量装置"⟩
theorem rule_b7c49c099cb0_25 (e : Evidence) :
    review check_b7c49c099cb0_25 e = .complete ↔ fulfilled check_b7c49c099cb0_25 e :=
  complete_iff check_b7c49c099cb0_25 e
example : tests check_b7c49c099cb0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十六条（节选）　对符合申报文物、烈士纪念设施、历史建筑条件的革命旧址，应当及时申报为相应类别的保护单位。
及时办理
-/
def check_3639ae57cd04_16 : Rule := ⟨.time, "对符合申报文物、烈士纪念设施、历史建筑条件的革命旧址，", "及时", "申报为相应类别的保护单位"⟩
theorem rule_3639ae57cd04_16 (e : Evidence) :
    review check_3639ae57cd04_16 e = .complete ↔ fulfilled check_3639ae57cd04_16 e :=
  complete_iff check_3639ae57cd04_16 e
example : tests check_3639ae57cd04_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十二条（节选）　属于第四类的革命旧址，县（区）文化行政主管部门应当会同有关部门根据革命旧址的历史和现实情况，
会同办理
-/
def check_3639ae57cd04_22 : Rule := ⟨.joint, "属于第四类的革命旧址，县（区）文化行政主管部门", "会同有关部门", "根据革命旧址的历史和现实情况"⟩
theorem rule_3639ae57cd04_22 (e : Evidence) :
    review check_3639ae57cd04_22 e = .complete ↔ fulfilled check_3639ae57cd04_22 e :=
  complete_iff check_3639ae57cd04_22 e
example : tests check_3639ae57cd04_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
