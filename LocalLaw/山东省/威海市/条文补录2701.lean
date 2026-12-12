import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第二十四条（节选）　政府投资建设的距离学校和幼儿园出入口三百米以内的经营性公共停车场应当依据学生和学龄前儿童上学放学时间确定合理时段，
遵照依据核对
-/
def check_b1f0c753829c_24 : Rule := ⟨"政府投资建设的距离学校和幼儿园出入口三百米以内的经营性公共停车场", .source, "依据", "学生和学龄前儿童上学放学时间", "确定合理时段"⟩
theorem rule_b1f0c753829c_24 (e : Evidence) :
    review check_b1f0c753829c_24 e = .met ↔ fulfilled check_b1f0c753829c_24 e :=
  met_iff check_b1f0c753829c_24 e
example : tests check_b1f0c753829c_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第八条（节选）　岛上的基础设施建设项目，在形式、高度、体量、风格、色彩等方面应当与整体环境相协调，
协调关系核对
-/
def check_c4c35e0d212c_8 : Rule := ⟨"岛上的基础设施建设项目，在形式、高度、体量、风格、色彩等方面", .relation, "与", "整体环境", "相协调"⟩
theorem rule_c4c35e0d212c_8 (e : Evidence) :
    review check_c4c35e0d212c_8 e = .met ↔ fulfilled check_c4c35e0d212c_8 e :=
  met_iff check_c4c35e0d212c_8 e
example : tests check_c4c35e0d212c_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五条（节选）　应当依照法定的权限和程序，从国家整体利益出发，
遵照依据核对
-/
def check_8dabf71afec6_5 : Rule := ⟨"", .source, "依照", "法定的权限和程序", "从国家整体利益出发"⟩
theorem rule_8dabf71afec6_5 (e : Evidence) :
    review check_8dabf71afec6_5 e = .met ↔ fulfilled check_8dabf71afec6_5 e :=
  met_iff check_8dabf71afec6_5 e
example : tests check_8dabf71afec6_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第三十一条（节选）　在海岸带新建建筑应当按照自大陆岸线向陆地一侧基岩海岸后退不小于八十米、砂质海岸不小于二百米、堤岸等人工岸线不小于二十米的距离的原则确定。
遵照依据核对
-/
def check_aa6d0d64f364_31 : Rule := ⟨"在海岸带新建建筑", .source, "按照", "自大陆岸线向陆地一侧基岩海岸后退不小于八十米、砂质海岸不小于二百米、堤岸等人工岸线不小于二十米的距离的原则", "确定"⟩
theorem rule_aa6d0d64f364_31 (e : Evidence) :
    review check_aa6d0d64f364_31 e = .met ↔ fulfilled check_aa6d0d64f364_31 e :=
  met_iff check_aa6d0d64f364_31 e
example : tests check_aa6d0d64f364_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十二条（节选）　镇人民政府、街道办事处应当根据养老服务设施专项规划，综合考虑社区老年人口数量、服务半径等因素，
遵照依据核对
-/
def check_f9d788f9021c_12 : Rule := ⟨"镇人民政府、街道办事处", .source, "根据", "养老服务设施专项规划", "综合考虑社区老年人口数量、服务半径等因素"⟩
theorem rule_f9d788f9021c_12 (e : Evidence) :
    review check_f9d788f9021c_12 e = .met ↔ fulfilled check_f9d788f9021c_12 e :=
  met_iff check_f9d788f9021c_12 e
example : tests check_f9d788f9021c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十三条（节选）　对因床位数量不足等原因无法入住政府投资兴办的养老机构的特困人员，区（县级市）人民政府应当通过向民办养老机构购买养老服务等方式保障其养老需求。
明示途径核对
-/
def check_f9d788f9021c_33 : Rule := ⟨"对因床位数量不足等原因无法入住政府投资兴办的养老机构的特困人员，区（县级市）人民政府", .means, "通过", "向民办养老机构购买养老服务等方式", "保障其养老需求"⟩
theorem rule_f9d788f9021c_33 (e : Evidence) :
    review check_f9d788f9021c_33 e = .met ↔ fulfilled check_f9d788f9021c_33 e :=
  met_iff check_f9d788f9021c_33 e
example : tests check_f9d788f9021c_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十二条（节选）　海岸带保护专项规划应当根据海岸带自然环境保护及沿海地区经济社会发展需求，将海岸带划分为严格保护区域、限制开发区域和优化利用区域，
遵照依据核对
-/
def check_329ec2c4b1d8_12 : Rule := ⟨"海岸带保护专项规划", .source, "根据", "海岸带自然环境保护及沿海地区经济社会发展需求", "将海岸带划分为严格保护区域、限制开发区域和优化利用区域"⟩
theorem rule_329ec2c4b1d8_12 (e : Evidence) :
    review check_329ec2c4b1d8_12 e = .met ↔ fulfilled check_329ec2c4b1d8_12 e :=
  met_iff check_329ec2c4b1d8_12 e
example : tests check_329ec2c4b1d8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十五条（节选）　因公共利益需要占用自然岸线的，应当采取整治修复等有效措施，恢复占用的同比例自然岸线长度，
明示途径核对
-/
def check_329ec2c4b1d8_35 : Rule := ⟨"因公共利益需要占用自然岸线的，", .means, "采取", "整治修复等有效措施", "恢复占用的同比例自然岸线长度"⟩
theorem rule_329ec2c4b1d8_35 (e : Evidence) :
    review check_329ec2c4b1d8_35 e = .met ↔ fulfilled check_329ec2c4b1d8_35 e :=
  met_iff check_329ec2c4b1d8_35 e
example : tests check_329ec2c4b1d8_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十三条（节选）　海洋牧场岸基配套设施建设应当与海岸带综合整治、渔业码头升级改造相衔接。
衔接关系核对
-/
def check_d5cae19aab85_13 : Rule := ⟨"海洋牧场岸基配套设施建设", .relation, "与", "海岸带综合整治、渔业码头升级改造", "相衔接"⟩
theorem rule_d5cae19aab85_13 (e : Evidence) :
    review check_d5cae19aab85_13 e = .met ↔ fulfilled check_d5cae19aab85_13 e :=
  met_iff check_d5cae19aab85_13 e
example : tests check_d5cae19aab85_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第九条（节选）　温泉资源保护利用规划应当根据温泉资源禀赋条件、勘查开发利用现状和经济社会发展需求，对地质勘查、温泉资源保护和开发利用等作出总量、结构、布局和时序安排。
遵照依据核对
-/
def check_5aebaae81f5b_9 : Rule := ⟨"温泉资源保护利用规划", .source, "根据", "温泉资源禀赋条件、勘查开发利用现状和经济社会发展需求", "对地质勘查、温泉资源保护和开发利用等作出总量、结构、布局和时序安排"⟩
theorem rule_5aebaae81f5b_9 (e : Evidence) :
    review check_5aebaae81f5b_9 e = .met ↔ fulfilled check_5aebaae81f5b_9 e :=
  met_iff check_5aebaae81f5b_9 e
example : tests check_5aebaae81f5b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十三条（节选）　新建、改建、扩建住房和其他建筑物应当与环境相协调，
协调关系核对
-/
def check_a351da003a05_23 : Rule := ⟨"新建、改建、扩建住房和其他建筑物", .relation, "与", "环境", "相协调"⟩
theorem rule_a351da003a05_23 (e : Evidence) :
    review check_a351da003a05_23 e = .met ↔ fulfilled check_a351da003a05_23 e :=
  met_iff check_a351da003a05_23 e
example : tests check_a351da003a05_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十八条（节选）　市、区（县级市）水行政主管部门应当根据本行政区域内地下水取水总量控制指标、地下水水位控制指标以及科学分析测算的地下水需求量和用水结构，制定地下水年度取水计划，
遵照依据核对
-/
def check_96c2df1d4fe3_18 : Rule := ⟨"市、区（县级市）水行政主管部门", .source, "根据", "本行政区域内地下水取水总量控制指标、地下水水位控制指标以及科学分析测算的地下水需求量和用水结构", "制定地下水年度取水计划"⟩
theorem rule_96c2df1d4fe3_18 (e : Evidence) :
    review check_96c2df1d4fe3_18 e = .met ↔ fulfilled check_96c2df1d4fe3_18 e :=
  met_iff check_96c2df1d4fe3_18 e
example : tests check_96c2df1d4fe3_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十八条（节选）　饮用水水源二级保护区内的畜禽养殖专业户、散养户应当采取必要的污染防治措施，妥善处理畜禽养殖废弃物，
明示途径核对
-/
def check_ccbaa8488601_18 : Rule := ⟨"饮用水水源二级保护区内的畜禽养殖专业户、散养户", .means, "采取", "必要的污染防治措施", "妥善处理畜禽养殖废弃物"⟩
theorem rule_ccbaa8488601_18 (e : Evidence) :
    review check_ccbaa8488601_18 e = .met ↔ fulfilled check_ccbaa8488601_18 e :=
  met_iff check_ccbaa8488601_18 e
example : tests check_ccbaa8488601_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
