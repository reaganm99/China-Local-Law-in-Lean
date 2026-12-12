import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第四条（节选）　淮安国家历史文化名城保护应当遵循保护优先、科学规划、活态传承、共保共享的原则，
并列原则核对
-/
def check_97295f9ae7d5_4 : Rule := ⟨.principles, "淮安国家历史文化名城保护", "遵循", "保护优先", ["科学规划", "活态传承", "共保共享"]⟩
theorem rule_97295f9ae7d5_4 (e : Evidence) :
    review check_97295f9ae7d5_4 e = .unmet ↔ gap check_97295f9ae7d5_4 e :=
  gap_iff check_97295f9ae7d5_4 e
example : tests check_97295f9ae7d5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十条（节选）　对各类保护对象设置保护标志应当符合相关法律、法规的规定和规范的要求，
规定要求核对
-/
def check_97295f9ae7d5_10 : Rule := ⟨.provisions, "对各类保护对象设置保护标志", "符合", "相关法律、法规的规定和规范的要求", []⟩
theorem rule_97295f9ae7d5_10 (e : Evidence) :
    review check_97295f9ae7d5_10 e = .unmet ↔ gap check_97295f9ae7d5_10 e :=
  gap_iff check_97295f9ae7d5_10 e
example : tests check_97295f9ae7d5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十一条（节选）　在淮安国家历史文化名城保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_97295f9ae7d5_11 : Rule := ⟨.planning, "在淮安国家历史文化名城保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_97295f9ae7d5_11 (e : Evidence) :
    review check_97295f9ae7d5_11 e = .unmet ↔ gap check_97295f9ae7d5_11 e :=
  gap_iff check_97295f9ae7d5_11 e
example : tests check_97295f9ae7d5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第十二条（节选）　既有住宅加装电梯应当遵循政府引导、业主自愿、保障安全的原则，
并列原则核对
-/
def check_ff2e9311b668_12 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "政府引导", ["业主自愿", "保障安全"]⟩
theorem rule_ff2e9311b668_12 (e : Evidence) :
    review check_ff2e9311b668_12 e = .unmet ↔ gap check_ff2e9311b668_12 e :=
  gap_iff check_ff2e9311b668_12 e
example : tests check_ff2e9311b668_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第十五条（节选）　市场开办者、场内经营者从事经营活动应当遵循自愿公平、诚实信用、守法经营的原则。
并列原则核对
-/
def check_be9b66173cfc_15 : Rule := ⟨.principles, "市场开办者、场内经营者从事经营活动", "遵循", "自愿公平", ["诚实信用", "守法经营"]⟩
theorem rule_be9b66173cfc_15 (e : Evidence) :
    review check_be9b66173cfc_15 e = .unmet ↔ gap check_be9b66173cfc_15 e :=
  gap_iff check_be9b66173cfc_15 e
example : tests check_be9b66173cfc_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十条（节选）　古淮河保护区内新建、改建、扩建项目，应当符合河道水域和堤防安全要求。
规定要求核对
-/
def check_886a0c835495_30 : Rule := ⟨.provisions, "古淮河保护区内新建、改建、扩建项目，", "符合", "河道水域和堤防安全要求", []⟩
theorem rule_886a0c835495_30 (e : Evidence) :
    review check_886a0c835495_30 e = .unmet ↔ gap check_886a0c835495_30 e :=
  gap_iff check_886a0c835495_30 e
example : tests check_886a0c835495_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第十四条（节选）　纪念设施的建设应当符合国家有关规定，
规定要求核对
-/
def check_82a6b1e7246f_14 : Rule := ⟨.provisions, "纪念设施的建设", "符合", "国家有关规定", []⟩
theorem rule_82a6b1e7246f_14 (e : Evidence) :
    review check_82a6b1e7246f_14 e = .unmet ↔ gap check_82a6b1e7246f_14 e :=
  gap_iff check_82a6b1e7246f_14 e
example : tests check_82a6b1e7246f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三条（节选）　地下管线管理应当遵循规划引领、综合协调、统筹建设、信息共享、安全运行的原则。
并列原则核对
-/
def check_519bd1f33e7f_3 : Rule := ⟨.principles, "地下管线管理", "遵循", "规划引领", ["综合协调", "统筹建设", "信息共享", "安全运行"]⟩
theorem rule_519bd1f33e7f_3 (e : Evidence) :
    review check_519bd1f33e7f_3 e = .unmet ↔ gap check_519bd1f33e7f_3 e :=
  gap_iff check_519bd1f33e7f_3 e
example : tests check_519bd1f33e7f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三十六条（节选）　档案、信息的存储、处理、传递、使用、销毁等应当符合国家有关保密规定。
规定要求核对
-/
def check_519bd1f33e7f_36 : Rule := ⟨.provisions, "档案、信息的存储、处理、传递、使用、销毁等", "符合", "国家有关保密规定", []⟩
theorem rule_519bd1f33e7f_36 (e : Evidence) :
    review check_519bd1f33e7f_36 e = .unmet ↔ gap check_519bd1f33e7f_36 e :=
  gap_iff check_519bd1f33e7f_36 e
example : tests check_519bd1f33e7f_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第八条（节选）　建筑垃圾资源化利用场所、转运调配场所和固定填埋场所建设，应当符合国家基本建设程序和环境污染防治、消防、安全生产、市容环境卫生管理等法律、法规的规定。
规定要求核对
-/
def check_34dc7f8cd778_8 : Rule := ⟨.provisions, "建筑垃圾资源化利用场所、转运调配场所和固定填埋场所建设，", "符合", "国家基本建设程序和环境污染防治、消防、安全生产、市容环境卫生管理等法律、法规的规定", []⟩
theorem rule_34dc7f8cd778_8 (e : Evidence) :
    review check_34dc7f8cd778_8 e = .unmet ↔ gap check_34dc7f8cd778_8 e :=
  gap_iff check_34dc7f8cd778_8 e
example : tests check_34dc7f8cd778_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十八条（节选）　文物利用应当遵循合理、适度和可持续的原则，
并列原则核对
-/
def check_0cf3cf18efbb_38 : Rule := ⟨.principles, "文物利用", "遵循", "合理", ["适度和可持续"]⟩
theorem rule_0cf3cf18efbb_38 (e : Evidence) :
    review check_0cf3cf18efbb_38 e = .unmet ↔ gap check_0cf3cf18efbb_38 e :=
  gap_iff check_0cf3cf18efbb_38 e
example : tests check_0cf3cf18efbb_38 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十一条（节选）　利用湿地资源应当符合湿地保护规划，
规划方案核对
-/
def check_bfc91567ae57_21 : Rule := ⟨.planning, "利用湿地资源", "符合", "湿地保护规划", []⟩
theorem rule_bfc91567ae57_21 (e : Evidence) :
    review check_bfc91567ae57_21 e = .unmet ↔ gap check_bfc91567ae57_21 e :=
  gap_iff check_bfc91567ae57_21 e
example : tests check_bfc91567ae57_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
