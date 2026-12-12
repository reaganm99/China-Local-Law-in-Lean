import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，提案人要求撤回的，应当书面说明理由，
书面方式
-/
def check_650a97aa7304_25 : Rule := ⟨.written, "列入市人民代表大会会议议程的法规案，提案人要求撤回的，", "书面", "说明理由"⟩
theorem rule_650a97aa7304_25 (e : Evidence) :
    review check_650a97aa7304_25 e = .complete ↔ fulfilled check_650a97aa7304_25 e :=
  complete_iff check_650a97aa7304_25 e
example : tests check_650a97aa7304_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四十六条（节选）　法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和常务委员会门户网站以及本市的报纸上刊载。
及时办理
-/
def check_650a97aa7304_46 : Rule := ⟨.time, "法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和常务委员会门户网站以及本市的报纸上刊载"⟩
theorem rule_650a97aa7304_46 (e : Evidence) :
    review check_650a97aa7304_46 e = .complete ↔ fulfilled check_650a97aa7304_46 e :=
  complete_iff check_650a97aa7304_46 e
example : tests check_650a97aa7304_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十条（节选）　对已撤除的停车泊位，应当及时清除标志标线和标牌，
及时办理
-/
def check_c885bab9d078_20 : Rule := ⟨.time, "对已撤除的停车泊位，", "及时", "清除标志标线和标牌"⟩
theorem rule_c885bab9d078_20 (e : Evidence) :
    review check_c885bab9d078_20 e = .complete ↔ fulfilled check_c885bab9d078_20 e :=
  complete_iff check_c885bab9d078_20 e
example : tests check_c885bab9d078_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十八条（节选）　户外设施的设置单位负责日常维护保养，对图案、文字显示不全或者污浊、腐蚀、陈旧、破损、废弃的户外设施，应当及时予以清洗、修复或者拆除。
及时办理
-/
def check_0d5594b6f57e_18 : Rule := ⟨.time, "户外设施的设置单位负责日常维护保养，对图案、文字显示不全或者污浊、腐蚀、陈旧、破损、废弃的户外设施，", "及时", "予以清洗、修复或者拆除"⟩
theorem rule_0d5594b6f57e_18 (e : Evidence) :
    review check_0d5594b6f57e_18 e = .complete ↔ fulfilled check_0d5594b6f57e_18 e :=
  complete_iff check_0d5594b6f57e_18 e
example : tests check_0d5594b6f57e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十三条（节选）　责任人未即时清理的，所在地的县（市、区）城市管理综合执法部门应当立即委托环境卫生作业单位清理，
立即办理
-/
def check_0d5594b6f57e_23 : Rule := ⟨.time, "责任人未即时清理的，所在地的县（市、区）城市管理综合执法部门", "立即", "委托环境卫生作业单位清理"⟩
theorem rule_0d5594b6f57e_23 (e : Evidence) :
    review check_0d5594b6f57e_23 e = .complete ↔ fulfilled check_0d5594b6f57e_23 e :=
  complete_iff check_0d5594b6f57e_23 e
example : tests check_0d5594b6f57e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十七条（节选）　宠物饲养人对宠物在城市道路和其他公共场所产生的排泄物应当立即自行清除。
立即办理
-/
def check_0d5594b6f57e_27 : Rule := ⟨.time, "宠物饲养人对宠物在城市道路和其他公共场所产生的排泄物", "立即", "自行清除"⟩
theorem rule_0d5594b6f57e_27 (e : Evidence) :
    review check_0d5594b6f57e_27 e = .complete ↔ fulfilled check_0d5594b6f57e_27 e :=
  complete_iff check_0d5594b6f57e_27 e
example : tests check_0d5594b6f57e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第八条（节选）　市、县（市、区）文化和旅游主管部门应当会同住房和城乡建设、自然资源、水利等有关部门开展廊桥专项调查，
会同办理
-/
def check_9abaa1212eef_8 : Rule := ⟨.joint, "市、县（市、区）文化和旅游主管部门", "会同住房和城乡建设、自然资源、水利等有关部门", "开展廊桥专项调查"⟩
theorem rule_9abaa1212eef_8 (e : Evidence) :
    review check_9abaa1212eef_8 e = .complete ↔ fulfilled check_9abaa1212eef_8 e :=
  complete_iff check_9abaa1212eef_8 e
example : tests check_9abaa1212eef_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十九条（节选）　建瓯历史文化名城保护主管部门应当会同同级人力资源和社会保障等主管部门组织开展传统工匠专业培训和职业技能认定，
会同办理
-/
def check_9db674fea313_39 : Rule := ⟨.joint, "建瓯历史文化名城保护主管部门", "会同同级人力资源和社会保障等主管部门", "组织开展传统工匠专业培训和职业技能认定"⟩
theorem rule_9db674fea313_39 (e : Evidence) :
    review check_9db674fea313_39 e = .complete ↔ fulfilled check_9db674fea313_39 e :=
  complete_iff check_9db674fea313_39 e
example : tests check_9db674fea313_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十六条（节选）　发生突发事件造成或者可能造成朱子文化遗存重大损失时，所在地的县级人民政府及其文化文物主管部门应当及时采取应急措施，
及时办理
-/
def check_e2baa7a7ae66_26 : Rule := ⟨.time, "发生突发事件造成或者可能造成朱子文化遗存重大损失时，所在地的县级人民政府及其文化文物主管部门", "及时", "采取应急措施"⟩
theorem rule_e2baa7a7ae66_26 (e : Evidence) :
    review check_e2baa7a7ae66_26 e = .complete ↔ fulfilled check_e2baa7a7ae66_26 e :=
  complete_iff check_e2baa7a7ae66_26 e
example : tests check_e2baa7a7ae66_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第五条（节选）　有关部门对举报，应当及时受理并组织核查、处理。
及时办理
-/
def check_bbaf48241c89_5 : Rule := ⟨.time, "有关部门对举报，", "及时", "受理并组织核查、处理"⟩
theorem rule_bbaf48241c89_5 (e : Evidence) :
    review check_bbaf48241c89_5 e = .complete ↔ fulfilled check_bbaf48241c89_5 e :=
  complete_iff check_bbaf48241c89_5 e
example : tests check_bbaf48241c89_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第二十九条（节选）　海绵城市设施维护管理人应当定期对设施进行监测评估，
周期办理
-/
def check_fe51e9f285c0_29 : Rule := ⟨.period, "海绵城市设施维护管理人", "定期", "对设施进行监测评估"⟩
theorem rule_fe51e9f285c0_29 (e : Evidence) :
    review check_fe51e9f285c0_29 e = .complete ↔ fulfilled check_fe51e9f285c0_29 e :=
  complete_iff check_fe51e9f285c0_29 e
example : tests check_fe51e9f285c0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十六条（节选）　对存在重大安全隐患的革命旧址，市、县级人民政府应当及时开展抢救性保护和修复。
及时办理
-/
def check_d39b0398f916_16 : Rule := ⟨.time, "对存在重大安全隐患的革命旧址，市、县级人民政府", "及时", "开展抢救性保护和修复"⟩
theorem rule_d39b0398f916_16 (e : Evidence) :
    review check_d39b0398f916_16 e = .complete ↔ fulfilled check_d39b0398f916_16 e :=
  complete_iff check_d39b0398f916_16 e
example : tests check_d39b0398f916_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十四条（节选）　鼓励革命旧址对社会公众开放，具备条件的国有革命旧址应当免费向社会公众开放。
免费办理
-/
def check_d39b0398f916_24 : Rule := ⟨.free, "鼓励革命旧址对社会公众开放，具备条件的国有革命旧址", "免费", "向社会公众开放"⟩
theorem rule_d39b0398f916_24 (e : Evidence) :
    review check_d39b0398f916_24 e = .complete ↔ fulfilled check_d39b0398f916_24 e :=
  complete_iff check_d39b0398f916_24 e
example : tests check_d39b0398f916_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十三条（节选）　饮用水水源保护范围实行目录化管理，市、县级人民政府应当向社会公布饮用水水源保护区的名称和范围。
社会公开
-/
def check_a11bec652210_13 : Rule := ⟨.publicNotice, "饮用水水源保护范围实行目录化管理，市、县级人民政府", "向社会", "公布饮用水水源保护区的名称和范围"⟩
theorem rule_a11bec652210_13 (e : Evidence) :
    review check_a11bec652210_13 e = .complete ↔ fulfilled check_a11bec652210_13 e :=
  complete_iff check_a11bec652210_13 e
example : tests check_a11bec652210_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
