import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三条（节选）　西安历史文化名城保护坚持科学规划、分类管理、严格保护、合理利用、共治共享、融合发展的原则，
多项原则分项复核
-/
def check_d27836e9ba4b_3 : Rule :=
  ⟨"西安历史文化名城保护", "坚持", "科学规划", "分类管理", ["严格保护", "合理利用", "共治共享", "融合发展"]⟩
theorem rule_d27836e9ba4b_3 (e : Evidence) :
    review check_d27836e9ba4b_3 e = .met ↔ confirmed check_d27836e9ba4b_3 e :=
  met_iff check_d27836e9ba4b_3 e
example : tests check_d27836e9ba4b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第五条（节选）　西安城墙保护坚持保护为主、统筹规划、合理利用、科学管理的原则。
多项原则分项复核
-/
def check_277ff1d04d15_5 : Rule :=
  ⟨"西安城墙保护", "坚持", "保护为主", "统筹规划", ["合理利用", "科学管理"]⟩
theorem rule_277ff1d04d15_5 (e : Evidence) :
    review check_277ff1d04d15_5 e = .met ↔ confirmed check_277ff1d04d15_5 e :=
  met_iff check_277ff1d04d15_5 e
example : tests check_277ff1d04d15_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十四条（节选）　平等协商应当遵守法律、法规，坚持公平公正、诚实守信、相互尊重的原则，
多项原则分项复核
-/
def check_fbb1087d55a0_34 : Rule :=
  ⟨"平等协商应当遵守法律、法规，", "坚持", "公平公正", "诚实守信", ["相互尊重"]⟩
theorem rule_fbb1087d55a0_34 (e : Evidence) :
    review check_fbb1087d55a0_34 e = .met ↔ confirmed check_fbb1087d55a0_34 e :=
  met_iff check_fbb1087d55a0_34 e
example : tests check_fbb1087d55a0_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第五条（节选）　住房公积金的管理实行住房公积金管理委员会决策、住房公积金管理中心运作、银行专户存储、财政监督的原则。
多项原则分项复核
-/
def check_aa3fb0c3dd9d_5 : Rule :=
  ⟨"住房公积金的管理", "实行", "住房公积金管理委员会决策", "住房公积金管理中心运作", ["银行专户存储", "财政监督"]⟩
theorem rule_aa3fb0c3dd9d_5 (e : Evidence) :
    review check_aa3fb0c3dd9d_5 e = .met ↔ confirmed check_aa3fb0c3dd9d_5 e :=
  met_iff check_aa3fb0c3dd9d_5 e
example : tests check_aa3fb0c3dd9d_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十二条（节选）　编制公园建设与保护专项规划，应当遵循分布均衡、功能完备的原则，
并列原则分项复核
-/
def check_429505fb179b_12 : Rule :=
  ⟨"编制公园建设与保护专项规划，应当", "遵循", "分布均衡", "功能完备", []⟩
theorem rule_429505fb179b_12 (e : Evidence) :
    review check_429505fb179b_12 e = .met ↔ confirmed check_429505fb179b_12 e :=
  met_iff check_429505fb179b_12 e
example : tests check_429505fb179b_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三条（节选）　反餐饮浪费坚持多措并举、精准施策、科学管理、社会共治的原则，
多项原则分项复核
-/
def check_c8d13dc5f9ba_3 : Rule :=
  ⟨"反餐饮浪费", "坚持", "多措并举", "精准施策", ["科学管理", "社会共治"]⟩
theorem rule_c8d13dc5f9ba_3 (e : Evidence) :
    review check_c8d13dc5f9ba_3 e = .met ↔ confirmed check_c8d13dc5f9ba_3 e :=
  met_iff check_c8d13dc5f9ba_3 e
example : tests check_c8d13dc5f9ba_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三条（节选）　地下水保护和管理应当坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、严格保护、节水优先、采补平衡、系统治理的原则。
多项原则分项复核
-/
def check_c565a1d273ee_3 : Rule :=
  ⟨"地下水保护和管理应当坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "统筹规划", "严格保护", ["节水优先", "采补平衡", "系统治理"]⟩
theorem rule_c565a1d273ee_3 (e : Evidence) :
    review check_c565a1d273ee_3 e = .met ↔ confirmed check_c565a1d273ee_3 e :=
  met_iff check_c565a1d273ee_3 e
example : tests check_c565a1d273ee_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四条（节选）　房屋使用安全管理应当坚持属地管理、预防为主、合理使用、规范治理的原则，
多项原则分项复核
-/
def check_6308d9e71cf0_4 : Rule :=
  ⟨"房屋使用安全管理应当", "坚持", "属地管理", "预防为主", ["合理使用", "规范治理"]⟩
theorem rule_6308d9e71cf0_4 (e : Evidence) :
    review check_6308d9e71cf0_4 e = .met ↔ confirmed check_6308d9e71cf0_4 e :=
  met_iff check_6308d9e71cf0_4 e
example : tests check_6308d9e71cf0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第四条（节选）　工业节能工作坚持节约与发展并举，遵循政府推动、市场调节、严格监管、降耗增效的原则。
多项原则分项复核
-/
def check_a705fd01a9b7_4 : Rule :=
  ⟨"工业节能工作坚持节约与发展并举，", "遵循", "政府推动", "市场调节", ["严格监管", "降耗增效"]⟩
theorem rule_a705fd01a9b7_4 (e : Evidence) :
    review check_a705fd01a9b7_4 e = .met ↔ confirmed check_a705fd01a9b7_4 e :=
  met_iff check_a705fd01a9b7_4 e
example : tests check_a705fd01a9b7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第五条（节选）　市政工程设施实行统一规划、配套建设、集中管理、协调发展的原则。
多项原则分项复核
-/
def check_138cc67b1861_5 : Rule :=
  ⟨"市政工程设施", "实行", "统一规划", "配套建设", ["集中管理", "协调发展"]⟩
theorem rule_138cc67b1861_5 (e : Evidence) :
    review check_138cc67b1861_5 e = .met ↔ confirmed check_138cc67b1861_5 e :=
  met_iff check_138cc67b1861_5 e
example : tests check_138cc67b1861_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第四条（节选）　建筑垃圾处置实行减量化、无害化、再利用、资源化和产生者承担处置责任的原则。
多项原则分项复核
-/
def check_d115a318d2bd_4 : Rule :=
  ⟨"建筑垃圾处置", "实行", "减量化", "无害化", ["再利用", "资源化和产生者承担处置责任"]⟩
theorem rule_d115a318d2bd_4 (e : Evidence) :
    review check_d115a318d2bd_4 e = .met ↔ confirmed check_d115a318d2bd_4 e :=
  met_iff check_d115a318d2bd_4 e
example : tests check_d115a318d2bd_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第五条（节选）　建筑装饰装修活动遵循质量合格、安全实用、绿色低碳的原则，
多项原则分项复核
-/
def check_f4013dba9c85_5 : Rule :=
  ⟨"建筑装饰装修活动", "遵循", "质量合格", "安全实用", ["绿色低碳"]⟩
theorem rule_f4013dba9c85_5 (e : Evidence) :
    review check_f4013dba9c85_5 e = .met ↔ confirmed check_f4013dba9c85_5 e :=
  met_iff check_f4013dba9c85_5 e
example : tests check_f4013dba9c85_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第四条（节选）　扬尘污染防治坚持谁辖区谁负责、谁审批谁监管、谁污染谁防治的原则。
多项原则分项复核
-/
def check_725e4391ea74_4 : Rule :=
  ⟨"扬尘污染防治", "坚持", "谁辖区谁负责", "谁审批谁监管", ["谁污染谁防治"]⟩
theorem rule_725e4391ea74_4 (e : Evidence) :
    review check_725e4391ea74_4 e = .met ↔ confirmed check_725e4391ea74_4 e :=
  met_iff check_725e4391ea74_4 e
example : tests check_725e4391ea74_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、共建共享、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_b941546247ee_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "共建共享", ["统筹推进", "奖惩结合"]⟩
theorem rule_b941546247ee_3 (e : Evidence) :
    review check_b941546247ee_3 e = .met ↔ confirmed check_b941546247ee_3 e :=
  met_iff check_b941546247ee_3 e
example : tests check_b941546247ee_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四条（节选）　本市机动车停车坚持政府主导、社会共治、科学规划、高效利用的原则，
多项原则分项复核
-/
def check_e298ba20766e_4 : Rule :=
  ⟨"本市机动车停车", "坚持", "政府主导", "社会共治", ["科学规划", "高效利用"]⟩
theorem rule_e298ba20766e_4 (e : Evidence) :
    review check_e298ba20766e_4 e = .met ↔ confirmed check_e298ba20766e_4 e :=
  met_iff check_e298ba20766e_4 e
example : tests check_e298ba20766e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十九条（节选）　停车场出入口因行车对人行道造成损坏的，按照谁经营、谁养护的原则，
并列原则分项复核
-/
def check_e298ba20766e_49 : Rule :=
  ⟨"停车场出入口因行车对人行道造成损坏的，", "按照", "谁经营", "谁养护", []⟩
theorem rule_e298ba20766e_49 (e : Evidence) :
    review check_e298ba20766e_49 e = .met ↔ confirmed check_e298ba20766e_49 e :=
  met_iff check_e298ba20766e_49 e
example : tests check_e298ba20766e_49 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四条（节选）　档案工作坚持统一领导、分级管理、完整安全、便于利用的原则。
多项原则分项复核
-/
def check_99e3e5a0c876_4 : Rule :=
  ⟨"档案工作", "坚持", "统一领导", "分级管理", ["完整安全", "便于利用"]⟩
theorem rule_99e3e5a0c876_4 (e : Evidence) :
    review check_99e3e5a0c876_4 e = .met ↔ confirmed check_99e3e5a0c876_4 e :=
  met_iff check_99e3e5a0c876_4 e
example : tests check_99e3e5a0c876_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第七条（节选）　气象灾害防御，坚持预防为主、统筹规划、分工合作、分级负责的原则。
多项原则分项复核
-/
def check_d54a50f9525d_7 : Rule :=
  ⟨"气象灾害防御，", "坚持", "预防为主", "统筹规划", ["分工合作", "分级负责"]⟩
theorem rule_d54a50f9525d_7 (e : Evidence) :
    review check_d54a50f9525d_7 e = .met ↔ confirmed check_d54a50f9525d_7 e :=
  met_iff check_d54a50f9525d_7 e
example : tests check_d54a50f9525d_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第六条（节选）　涉案物品的价格鉴证，应遵循合法、客观、公正、科学的原则。
多项原则分项复核
-/
def check_c82fa09f88f7_6 : Rule :=
  ⟨"涉案物品的价格鉴证，应", "遵循", "合法", "客观", ["公正", "科学"]⟩
theorem rule_c82fa09f88f7_6 (e : Evidence) :
    review check_c82fa09f88f7_6 e = .met ↔ confirmed check_c82fa09f88f7_6 e :=
  met_iff check_c82fa09f88f7_6 e
example : tests check_c82fa09f88f7_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四条（节选）　湿地保护坚持全面保护、积极恢复、科学规划、合理利用、可持续发展的原则。
多项原则分项复核
-/
def check_216763adea20_4 : Rule :=
  ⟨"湿地保护", "坚持", "全面保护", "积极恢复", ["科学规划", "合理利用", "可持续发展"]⟩
theorem rule_216763adea20_4 (e : Evidence) :
    review check_216763adea20_4 e = .met ↔ confirmed check_216763adea20_4 e :=
  met_iff check_216763adea20_4 e
example : tests check_216763adea20_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第五条（节选）　燃气发展坚持安全第一、统筹规划、协调发展、节能高效、公平竞争、规范服务的原则。
多项原则分项复核
-/
def check_4e370f67cd8c_5 : Rule :=
  ⟨"燃气发展", "坚持", "安全第一", "统筹规划", ["协调发展", "节能高效", "公平竞争", "规范服务"]⟩
theorem rule_4e370f67cd8c_5 (e : Evidence) :
    review check_4e370f67cd8c_5 e = .met ↔ confirmed check_4e370f67cd8c_5 e :=
  met_iff check_4e370f67cd8c_5 e
example : tests check_4e370f67cd8c_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第三条（节选）　知识产权保护和促进工作坚持激励创新、高效运用、依法保护、科学管理、优化服务的原则，
多项原则分项复核
-/
def check_37092a90541d_3 : Rule :=
  ⟨"知识产权保护和促进工作", "坚持", "激励创新", "高效运用", ["依法保护", "科学管理", "优化服务"]⟩
theorem rule_37092a90541d_3 (e : Evidence) :
    review check_37092a90541d_3 e = .met ↔ confirmed check_37092a90541d_3 e :=
  met_iff check_37092a90541d_3 e
example : tests check_37092a90541d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三条（节选）　节约用水工作应当坚持中国共产党的领导，遵循统筹规划、总量控制、合理配置、分类指导、高效利用、循环再生的原则，
多项原则分项复核
-/
def check_4cd559c5f47e_3 : Rule :=
  ⟨"节约用水工作应当坚持中国共产党的领导，", "遵循", "统筹规划", "总量控制", ["合理配置", "分类指导", "高效利用", "循环再生"]⟩
theorem rule_4cd559c5f47e_3 (e : Evidence) :
    review check_4cd559c5f47e_3 e = .met ↔ confirmed check_4cd559c5f47e_3 e :=
  met_iff check_4cd559c5f47e_3 e
example : tests check_4cd559c5f47e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
