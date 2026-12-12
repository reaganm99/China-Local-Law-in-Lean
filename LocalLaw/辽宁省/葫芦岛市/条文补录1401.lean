import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三条（节选）　供热应当遵循科学规划、属地管理、安全运行、保证质量、节能环保、公众利益优先的原则。
并列原则核对
-/
def check_f36863c622a0_3 : Rule := ⟨.principles, "供热", "遵循", "科学规划", ["属地管理", "安全运行", "保证质量", "节能环保", "公众利益优先"]⟩
theorem rule_f36863c622a0_3 (e : Evidence) :
    review check_f36863c622a0_3 e = .unmet ↔ gap check_f36863c622a0_3 e :=
  gap_iff check_f36863c622a0_3 e
example : tests check_f36863c622a0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十条（节选）　责任区内的市容环境卫生应当符合国家城市容貌标准和城市环境卫生质量标准，
标准规范核对
-/
def check_91534527b6ac_10 : Rule := ⟨.technical, "责任区内的市容环境卫生", "符合", "国家城市容貌标准和城市环境卫生质量标准", []⟩
theorem rule_91534527b6ac_10 (e : Evidence) :
    review check_91534527b6ac_10 e = .unmet ↔ gap check_91534527b6ac_10 e :=
  gap_iff check_91534527b6ac_10 e
example : tests check_91534527b6ac_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十一条（节选）　在城市建成区内新建、改建、扩建建筑物、构筑物应当符合国土空间规划要求，
规划方案核对
-/
def check_91534527b6ac_11 : Rule := ⟨.planning, "在城市建成区内新建、改建、扩建建筑物、构筑物", "符合", "国土空间规划要求", []⟩
theorem rule_91534527b6ac_11 (e : Evidence) :
    review check_91534527b6ac_11 e = .unmet ↔ gap check_91534527b6ac_11 e :=
  gap_iff check_91534527b6ac_11 e
example : tests check_91534527b6ac_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第四条（节选）　机动车停车管理应当遵循政府主导、开放共享、市场运作、依法治理的原则。
并列原则核对
-/
def check_5ddcb8b48d9d_4 : Rule := ⟨.principles, "机动车停车管理", "遵循", "政府主导", ["开放共享", "市场运作", "依法治理"]⟩
theorem rule_5ddcb8b48d9d_4 (e : Evidence) :
    review check_5ddcb8b48d9d_4 e = .unmet ↔ gap check_5ddcb8b48d9d_4 e :=
  gap_iff check_5ddcb8b48d9d_4 e
example : tests check_5ddcb8b48d9d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第九条（节选）　海绵城市专项规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_a7647e004743_9 : Rule := ⟨.planning, "海绵城市专项规划", "遵循", "国土空间总体规划", []⟩
theorem rule_a7647e004743_9 (e : Evidence) :
    review check_a7647e004743_9 e = .unmet ↔ gap check_a7647e004743_9 e :=
  gap_iff check_a7647e004743_9 e
example : tests check_a7647e004743_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十四条（节选）　新建、扩建建设项目的雨水年径流总量控制率等控制指标，应当符合海绵城市建设规划设计条件和技术标准要求。
规定要求核对
-/
def check_a7647e004743_14 : Rule := ⟨.provisions, "新建、扩建建设项目的雨水年径流总量控制率等控制指标，", "符合", "海绵城市建设规划设计条件和技术标准要求", []⟩
theorem rule_a7647e004743_14 (e : Evidence) :
    review check_a7647e004743_14 e = .unmet ↔ gap check_a7647e004743_14 e :=
  gap_iff check_a7647e004743_14 e
example : tests check_a7647e004743_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第八条（节选）　渔港建设应当符合渔港布局规划和渔港总体规划。
规划方案核对
-/
def check_2a5e490a7b2b_8 : Rule := ⟨.planning, "渔港建设", "符合", "渔港布局规划和渔港总体规划", []⟩
theorem rule_2a5e490a7b2b_8 (e : Evidence) :
    review check_2a5e490a7b2b_8 e = .unmet ↔ gap check_2a5e490a7b2b_8 e :=
  gap_iff check_2a5e490a7b2b_8 e
example : tests check_2a5e490a7b2b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十五条（节选）　生产者应当遵守国家有关清洁生产的规定，
规定要求核对
-/
def check_9309fe406a6e_15 : Rule := ⟨.provisions, "生产者", "遵守", "国家有关清洁生产的规定", []⟩
theorem rule_9309fe406a6e_15 (e : Evidence) :
    review check_9309fe406a6e_15 e = .unmet ↔ gap check_9309fe406a6e_15 e :=
  gap_iff check_9309fe406a6e_15 e
example : tests check_9309fe406a6e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三条（节选）　电动自行车管理应当遵循科学规划、依法管理、保障安全、绿色发展、协同共治、高效便民的原则。
并列原则核对
-/
def check_0e10219e9434_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "科学规划", ["依法管理", "保障安全", "绿色发展", "协同共治", "高效便民"]⟩
theorem rule_0e10219e9434_3 (e : Evidence) :
    review check_0e10219e9434_3 e = .unmet ↔ gap check_0e10219e9434_3 e :=
  gap_iff check_0e10219e9434_3 e
example : tests check_0e10219e9434_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第七条（节选）　生产、销售的电动自行车应当符合强制性国家标准，
标准规范核对
-/
def check_0e10219e9434_7 : Rule := ⟨.technical, "生产、销售的电动自行车", "符合", "强制性国家标准", []⟩
theorem rule_0e10219e9434_7 (e : Evidence) :
    review check_0e10219e9434_7 e = .unmet ↔ gap check_0e10219e9434_7 e :=
  gap_iff check_0e10219e9434_7 e
example : tests check_0e10219e9434_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二十九条（节选）　电动自行车集中充电场所应当符合消防安全要求。
规定要求核对
-/
def check_0e10219e9434_29 : Rule := ⟨.provisions, "电动自行车集中充电场所", "符合", "消防安全要求", []⟩
theorem rule_0e10219e9434_29 (e : Evidence) :
    review check_0e10219e9434_29 e = .unmet ↔ gap check_0e10219e9434_29 e :=
  gap_iff check_0e10219e9434_29 e
example : tests check_0e10219e9434_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第七条（节选）　从事畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理活动，应当符合国家有关畜禽养殖污染防治的要求，
规定要求核对
-/
def check_52fbd9d273eb_7 : Rule := ⟨.provisions, "从事畜禽养殖以及畜禽养殖废弃物综合利用和无害化处理活动，", "符合", "国家有关畜禽养殖污染防治的要求", []⟩
theorem rule_52fbd9d273eb_7 (e : Evidence) :
    review check_52fbd9d273eb_7 e = .unmet ↔ gap check_52fbd9d273eb_7 e :=
  gap_iff check_52fbd9d273eb_7 e
example : tests check_52fbd9d273eb_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十四条（节选）　畜禽养殖场所的生产设施用地、附属设施用地、配套设施用地应当符合法律、法规和设施农用地管理有关规定的要求。
规定要求核对
-/
def check_52fbd9d273eb_14 : Rule := ⟨.provisions, "畜禽养殖场所的生产设施用地、附属设施用地、配套设施用地", "符合", "法律、法规和设施农用地管理有关规定的要求", []⟩
theorem rule_52fbd9d273eb_14 (e : Evidence) :
    review check_52fbd9d273eb_14 e = .unmet ↔ gap check_52fbd9d273eb_14 e :=
  gap_iff check_52fbd9d273eb_14 e
example : tests check_52fbd9d273eb_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
