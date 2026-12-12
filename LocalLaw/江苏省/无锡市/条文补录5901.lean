import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十一条（节选）　公路超限超载运输治理坚持政府主导、部门联动、属地管理、社会参与，遵循安全第一、源头管理、综合治理的原则。
多项原则分项复核
-/
def check_583625fa1c80_51 : Rule :=
  ⟨"公路超限超载运输治理坚持政府主导、部门联动、属地管理、社会参与，", "遵循", "安全第一", "源头管理", ["综合治理"]⟩
theorem rule_583625fa1c80_51 (e : Evidence) :
    review check_583625fa1c80_51 e = .met ↔ confirmed check_583625fa1c80_51 e :=
  met_iff check_583625fa1c80_51 e
example : tests check_583625fa1c80_51 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四条（节选）　地名管理坚持尊重历史和现状、维护地名相对稳定、确保地名规范使用的原则。
多项原则分项复核
-/
def check_38bfce2b8504_4 : Rule :=
  ⟨"地名管理", "坚持", "尊重历史和现状", "维护地名相对稳定", ["确保地名规范使用"]⟩
theorem rule_38bfce2b8504_4 (e : Evidence) :
    review check_38bfce2b8504_4 e = .met ↔ confirmed check_38bfce2b8504_4 e :=
  met_iff check_38bfce2b8504_4 e
example : tests check_38bfce2b8504_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十八条（节选）　历史地名保护遵循使用为主、注重传承的原则。
并列原则分项复核
-/
def check_38bfce2b8504_48 : Rule :=
  ⟨"历史地名保护", "遵循", "使用为主", "注重传承", []⟩
theorem rule_38bfce2b8504_48 (e : Evidence) :
    review check_38bfce2b8504_48 e = .met ↔ confirmed check_38bfce2b8504_48 e :=
  met_iff check_38bfce2b8504_48 e
example : tests check_38bfce2b8504_48 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三条（节选）　城市照明工作应当遵循以人为本、安全节能、美化环境、生态环保的原则，
多项原则分项复核
-/
def check_40e31bcb6950_3 : Rule :=
  ⟨"城市照明工作应当", "遵循", "以人为本", "安全节能", ["美化环境", "生态环保"]⟩
theorem rule_40e31bcb6950_3 (e : Evidence) :
    review check_40e31bcb6950_3 e = .met ↔ confirmed check_40e31bcb6950_3 e :=
  met_iff check_40e31bcb6950_3 e
example : tests check_40e31bcb6950_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三条（节选）　滨水公共空间规划、建设、开放、保护和管理，应当遵循以人为本、生态优先、彰显特色、传承保护的原则，
多项原则分项复核
-/
def check_411d801f030f_3 : Rule :=
  ⟨"滨水公共空间规划、建设、开放、保护和管理，应当", "遵循", "以人为本", "生态优先", ["彰显特色", "传承保护"]⟩
theorem rule_411d801f030f_3 (e : Evidence) :
    review check_411d801f030f_3 e = .met ↔ confirmed check_411d801f030f_3 e :=
  met_iff check_411d801f030f_3 e
example : tests check_411d801f030f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三条（节选）　建筑垃圾处理应当遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_48608b8dc31b_3 : Rule :=
  ⟨"建筑垃圾处理应当", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_48608b8dc31b_3 (e : Evidence) :
    review check_48608b8dc31b_3 e = .met ↔ confirmed check_48608b8dc31b_3 e :=
  met_iff check_48608b8dc31b_3 e
example : tests check_48608b8dc31b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三条（节选）　房屋安全管理遵循属地管理、规范使用、预防为主、防治结合、确保安全的原则。
多项原则分项复核
-/
def check_f073d67d341c_3 : Rule :=
  ⟨"房屋安全管理", "遵循", "属地管理", "规范使用", ["预防为主", "防治结合", "确保安全"]⟩
theorem rule_f073d67d341c_3 (e : Evidence) :
    review check_f073d67d341c_3 e = .met ↔ confirmed check_f073d67d341c_3 e :=
  met_iff check_f073d67d341c_3 e
example : tests check_f073d67d341c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三条（节选）　数字化转型应当坚持整体性、系统性、协同性理念，遵循创新引领、数据赋能、开放融合、系统推进、绿色低碳、安全发展的原则。
多项原则分项复核
-/
def check_0274cc242b2c_3 : Rule :=
  ⟨"数字化转型应当坚持整体性、系统性、协同性理念，", "遵循", "创新引领", "数据赋能", ["开放融合", "系统推进", "绿色低碳", "安全发展"]⟩
theorem rule_0274cc242b2c_3 (e : Evidence) :
    review check_0274cc242b2c_3 e = .met ↔ confirmed check_0274cc242b2c_3 e :=
  met_iff check_0274cc242b2c_3 e
example : tests check_0274cc242b2c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三条（节选）　数据工作应当遵循统筹规划、创新引领、数实融合、价值转化、促进发展、保障安全的原则。
多项原则分项复核
-/
def check_e2b87a45285a_3 : Rule :=
  ⟨"数据工作应当", "遵循", "统筹规划", "创新引领", ["数实融合", "价值转化", "促进发展", "保障安全"]⟩
theorem rule_e2b87a45285a_3 (e : Evidence) :
    review check_e2b87a45285a_3 e = .met ↔ confirmed check_e2b87a45285a_3 e :=
  met_iff check_e2b87a45285a_3 e
example : tests check_e2b87a45285a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十条（节选）　编制旅游发展规划和专项规划，应当遵循统一规划、整体布局、资源优化利用原则，
多项原则分项复核
-/
def check_f83dc4fde213_10 : Rule :=
  ⟨"编制旅游发展规划和专项规划，应当", "遵循", "统一规划", "整体布局", ["资源优化利用"]⟩
theorem rule_f83dc4fde213_10 (e : Evidence) :
    review check_f83dc4fde213_10 e = .met ↔ confirmed check_f83dc4fde213_10 e :=
  met_iff check_f83dc4fde213_10 e
example : tests check_f83dc4fde213_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三条（节选）　水资源节约利用应当坚持和落实节水优先方针，遵循统筹规划、总量控制、综合利用、提高效率的原则。
多项原则分项复核
-/
def check_27c77244cd8b_3 : Rule :=
  ⟨"水资源节约利用应当坚持和落实节水优先方针，", "遵循", "统筹规划", "总量控制", ["综合利用", "提高效率"]⟩
theorem rule_27c77244cd8b_3 (e : Evidence) :
    review check_27c77244cd8b_3 e = .met ↔ confirmed check_27c77244cd8b_3 e :=
  met_iff check_27c77244cd8b_3 e
example : tests check_27c77244cd8b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三条（节选）　河道管理坚持统一规划、保护优先、综合治理、合理利用的原则，
多项原则分项复核
-/
def check_5aba2b9d4b26_3 : Rule :=
  ⟨"河道管理", "坚持", "统一规划", "保护优先", ["综合治理", "合理利用"]⟩
theorem rule_5aba2b9d4b26_3 (e : Evidence) :
    review check_5aba2b9d4b26_3 e = .met ↔ confirmed check_5aba2b9d4b26_3 e :=
  met_iff check_5aba2b9d4b26_3 e
example : tests check_5aba2b9d4b26_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十五条（节选）　在本市从事测绘项目的委托、承揽、技术咨询服务或者测绘成果交易等活动，必须遵守国家法律、法规及本条例规定，遵循公平竞争、诚实信用原则。
并列原则分项复核
-/
def check_e4502911af3b_15 : Rule :=
  ⟨"在本市从事测绘项目的委托、承揽、技术咨询服务或者测绘成果交易等活动，必须遵守国家法律、法规及本条例规定，", "遵循", "公平竞争", "诚实信用", []⟩
theorem rule_e4502911af3b_15 (e : Evidence) :
    review check_e4502911af3b_15 e = .met ↔ confirmed check_e4502911af3b_15 e :=
  met_iff check_e4502911af3b_15 e
example : tests check_e4502911af3b_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四条（节选）　湿地保护遵循全面保护、生态优先、科学规划、合理利用和持续发展的原则。
多项原则分项复核
-/
def check_11af47361a40_4 : Rule :=
  ⟨"湿地保护", "遵循", "全面保护", "生态优先", ["科学规划", "合理利用和持续发展"]⟩
theorem rule_11af47361a40_4 (e : Evidence) :
    review check_11af47361a40_4 e = .met ↔ confirmed check_11af47361a40_4 e :=
  met_iff check_11af47361a40_4 e
example : tests check_11af47361a40_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第三条（节选）　知识产权促进和保护工作应当遵循激励创造、促进运用、优化服务、加强协作、公平竞争、依法保护的原则。
多项原则分项复核
-/
def check_dbbea5e914b4_3 : Rule :=
  ⟨"知识产权促进和保护工作应当", "遵循", "激励创造", "促进运用", ["优化服务", "加强协作", "公平竞争", "依法保护"]⟩
theorem rule_dbbea5e914b4_3 (e : Evidence) :
    review check_dbbea5e914b4_3 e = .met ↔ confirmed check_dbbea5e914b4_3 e :=
  met_iff check_dbbea5e914b4_3 e
example : tests check_dbbea5e914b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三条（节选）　精神卫生工作应当遵循预防为主、防治结合、重点干预、广泛覆盖的原则，
多项原则分项复核
-/
def check_e19c0cc1029a_3 : Rule :=
  ⟨"精神卫生工作应当", "遵循", "预防为主", "防治结合", ["重点干预", "广泛覆盖"]⟩
theorem rule_e19c0cc1029a_3 (e : Evidence) :
    review check_e19c0cc1029a_3 e = .met ↔ confirmed check_e19c0cc1029a_3 e :=
  met_iff check_e19c0cc1029a_3 e
example : tests check_e19c0cc1029a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第三条（节选）　蔬菜基地保护和管理坚持合理布局、相对集中、政府扶持、稳定发展的原则。
多项原则分项复核
-/
def check_94962c93f18d_3 : Rule :=
  ⟨"蔬菜基地保护和管理", "坚持", "合理布局", "相对集中", ["政府扶持", "稳定发展"]⟩
theorem rule_94962c93f18d_3 (e : Evidence) :
    review check_94962c93f18d_3 e = .met ↔ confirmed check_94962c93f18d_3 e :=
  met_iff check_94962c93f18d_3 e
example : tests check_94962c93f18d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三条（节选）　车联网发展促进应当坚持政府引导、市场主导、创新驱动、协同发展、包容审慎、安全有序原则。
多项原则分项复核
-/
def check_1449a441bb63_3 : Rule :=
  ⟨"车联网发展促进应当", "坚持", "政府引导", "市场主导", ["创新驱动", "协同发展", "包容审慎", "安全有序"]⟩
theorem rule_1449a441bb63_3 (e : Evidence) :
    review check_1449a441bb63_3 e = .met ↔ confirmed check_1449a441bb63_3 e :=
  met_iff check_1449a441bb63_3 e
example : tests check_1449a441bb63_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第七条（节选）　本市按照政府投入引导、鼓励社会捐赠的原则，
并列原则分项复核
-/
def check_dfae19bd5462_7 : Rule :=
  ⟨"本市", "按照", "政府投入引导", "鼓励社会捐赠", []⟩
theorem rule_dfae19bd5462_7 (e : Evidence) :
    review check_dfae19bd5462_7 e = .met ↔ confirmed check_dfae19bd5462_7 e :=
  met_iff check_dfae19bd5462_7 e
example : tests check_dfae19bd5462_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
