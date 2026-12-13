import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十二条（节选）　常务委员会会议审议地方性法规案，依照制定地方性法规的有关规定办理。
按明文援引核对办理
-/
def check_37b178b023ed_22 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，", "依照", "制定地方性法规的有关规定", "办理", .direct⟩
theorem rule_37b178b023ed_22 (e : Evidence) :
    review check_37b178b023ed_22 e = success check_37b178b023ed_22.mode ↔
    e.scope check_37b178b023ed_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_37b178b023ed_22.authority = .yes ∧ e.version check_37b178b023ed_22.authority = .yes ∧
    route check_37b178b023ed_22 e = .yes ∧ e.performed check_37b178b023ed_22.act = .yes ∧
    e.conformity check_37b178b023ed_22.authority check_37b178b023ed_22.act = .yes :=
  success_iff check_37b178b023ed_22 e
example : tests check_37b178b023ed_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十八条（节选）　市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_c1021ec9d121_38 : Rule :=
  ⟨"市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_c1021ec9d121_38 (e : Evidence) :
    review check_c1021ec9d121_38 e = success check_c1021ec9d121_38.mode ↔
    e.scope check_c1021ec9d121_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1021ec9d121_38.authority = .yes ∧ e.version check_c1021ec9d121_38.authority = .yes ∧
    route check_c1021ec9d121_38 e = .yes ∧ e.performed check_c1021ec9d121_38.act = .yes ∧
    e.conformity check_c1021ec9d121_38.authority check_c1021ec9d121_38.act = .yes :=
  success_iff check_c1021ec9d121_38 e
example : tests check_c1021ec9d121_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第二条（节选）　企务公开是指企业依照本条例规定，向本企业职工公开企业的重大决策、企业生产经营管理的重大事项、涉及职工的切身利益和企业廉政建设的事项，接受职工监督的民主管理制度。
按明文援引核对办理
-/
def check_feb4429d0b5c_2 : Rule :=
  ⟨"企务公开是指企业", "依照", "本条例规定", "向本企业职工公开企业的重大决策、企业生产经营管理的重大事项、涉及职工的切身利益和企业廉政建设的事项，接受职工监督的民主管理制度", .direct⟩
theorem rule_feb4429d0b5c_2 (e : Evidence) :
    review check_feb4429d0b5c_2 e = success check_feb4429d0b5c_2.mode ↔
    e.scope check_feb4429d0b5c_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_feb4429d0b5c_2.authority = .yes ∧ e.version check_feb4429d0b5c_2.authority = .yes ∧
    route check_feb4429d0b5c_2 e = .yes ∧ e.performed check_feb4429d0b5c_2.act = .yes ∧
    e.conformity check_feb4429d0b5c_2.authority check_feb4429d0b5c_2.act = .yes :=
  success_iff check_feb4429d0b5c_2 e
example : tests check_feb4429d0b5c_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二条（节选）　市人民政府规章的制定、修改和废止，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_96651660d287_2 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_96651660d287_2 (e : Evidence) :
    review check_96651660d287_2 e = success check_96651660d287_2.mode ↔
    e.scope check_96651660d287_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_96651660d287_2.authority = .yes ∧ e.version check_96651660d287_2.authority = .yes ∧
    route check_96651660d287_2 e = .yes ∧ e.performed check_96651660d287_2.act = .yes ∧
    e.conformity check_96651660d287_2.authority check_96651660d287_2.act = .yes :=
  success_iff check_96651660d287_2 e
example : tests check_96651660d287_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四十八条（节选）　涉及排水防涝设施管理，依照《大同市城镇排水与污水处理条例》有关规定执行。
按明文援引核对办理
-/
def check_945a181b61ed_48 : Rule :=
  ⟨"涉及排水防涝设施管理，", "依照", "《大同市城镇排水与污水处理条例》有关规定", "执行", .direct⟩
theorem rule_945a181b61ed_48 (e : Evidence) :
    review check_945a181b61ed_48 e = success check_945a181b61ed_48.mode ↔
    e.scope check_945a181b61ed_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_945a181b61ed_48.authority = .yes ∧ e.version check_945a181b61ed_48.authority = .yes ∧
    route check_945a181b61ed_48 e = .yes ∧ e.performed check_945a181b61ed_48.act = .yes ∧
    e.conformity check_945a181b61ed_48.authority check_945a181b61ed_48.act = .yes :=
  success_iff check_945a181b61ed_48 e
example : tests check_945a181b61ed_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第二十条（节选）　市、县散装水泥和预拌混凝土管理机构的管理经费由同级财政部门按照基本支出预算和项目支出预算管理规定，从正常预算经费中核拨。
按明文援引核对办理
-/
def check_7eb7bb3d4109_20 : Rule :=
  ⟨"市、县散装水泥和预拌混凝土管理机构的管理经费由同级财政部门", "按照", "基本支出预算和项目支出预算管理规定", "从正常预算经费中核拨", .direct⟩
theorem rule_7eb7bb3d4109_20 (e : Evidence) :
    review check_7eb7bb3d4109_20 e = success check_7eb7bb3d4109_20.mode ↔
    e.scope check_7eb7bb3d4109_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7eb7bb3d4109_20.authority = .yes ∧ e.version check_7eb7bb3d4109_20.authority = .yes ∧
    route check_7eb7bb3d4109_20 e = .yes ∧ e.performed check_7eb7bb3d4109_20.act = .yes ∧
    e.conformity check_7eb7bb3d4109_20.authority check_7eb7bb3d4109_20.act = .yes :=
  success_iff check_7eb7bb3d4109_20 e
example : tests check_7eb7bb3d4109_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第五条（节选）　实行火葬和允许土葬的地区，依照国务院《殡葬管理条例》的规定划定。
按明文援引核对办理
-/
def check_4282971dfe6b_5 : Rule :=
  ⟨"实行火葬和允许土葬的地区，", "依照", "国务院《殡葬管理条例》的规定", "划定", .direct⟩
theorem rule_4282971dfe6b_5 (e : Evidence) :
    review check_4282971dfe6b_5 e = success check_4282971dfe6b_5.mode ↔
    e.scope check_4282971dfe6b_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4282971dfe6b_5.authority = .yes ∧ e.version check_4282971dfe6b_5.authority = .yes ∧
    route check_4282971dfe6b_5 e = .yes ∧ e.performed check_4282971dfe6b_5.act = .yes ∧
    e.conformity check_4282971dfe6b_5.authority check_4282971dfe6b_5.act = .yes :=
  success_iff check_4282971dfe6b_5 e
example : tests check_4282971dfe6b_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十五条（节选）　利用物业共用部分、共用设施设备进行经营的，应当在征得相关业主、业主大会的书面同意后，按照规定办理有关审批手续。
按明文援引核对办理
-/
def check_e3545483c009_45 : Rule :=
  ⟨"利用物业共用部分、共用设施设备进行经营的，应当在征得相关业主、业主大会的书面同意后，", "按照", "规定", "办理有关审批手续", .direct⟩
theorem rule_e3545483c009_45 (e : Evidence) :
    review check_e3545483c009_45 e = success check_e3545483c009_45.mode ↔
    e.scope check_e3545483c009_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e3545483c009_45.authority = .yes ∧ e.version check_e3545483c009_45.authority = .yes ∧
    route check_e3545483c009_45 e = .yes ∧ e.performed check_e3545483c009_45.act = .yes ∧
    e.conformity check_e3545483c009_45.authority check_e3545483c009_45.act = .yes :=
  success_iff check_e3545483c009_45 e
example : tests check_e3545483c009_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十三条（节选）　恒山风景名胜区内宗教场所的设立和管理，依照国家和省有关宗教事务管理的规定执行。
按明文援引核对办理
-/
def check_3c85cd6c83a1_23 : Rule :=
  ⟨"恒山风景名胜区内宗教场所的设立和管理，", "依照", "国家和省有关宗教事务管理的规定", "执行", .direct⟩
theorem rule_3c85cd6c83a1_23 (e : Evidence) :
    review check_3c85cd6c83a1_23 e = success check_3c85cd6c83a1_23.mode ↔
    e.scope check_3c85cd6c83a1_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3c85cd6c83a1_23.authority = .yes ∧ e.version check_3c85cd6c83a1_23.authority = .yes ∧
    route check_3c85cd6c83a1_23 e = .yes ∧ e.performed check_3c85cd6c83a1_23.act = .yes ∧
    e.conformity check_3c85cd6c83a1_23.authority check_3c85cd6c83a1_23.act = .yes :=
  success_iff check_3c85cd6c83a1_23 e
example : tests check_3c85cd6c83a1_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
