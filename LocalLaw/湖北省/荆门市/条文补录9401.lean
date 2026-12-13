import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第四十五条（节选）　市人民政府派出的区域性管理委员会按照本条例有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_ac4e1145cbad_45 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本条例有关县级人民政府的规定", "执行", .direct⟩
theorem rule_ac4e1145cbad_45 (e : Evidence) :
    review check_ac4e1145cbad_45 e = success check_ac4e1145cbad_45.mode ↔
    e.scope check_ac4e1145cbad_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ac4e1145cbad_45.authority = .yes ∧ e.version check_ac4e1145cbad_45.authority = .yes ∧
    route check_ac4e1145cbad_45 e = .yes ∧ e.performed check_ac4e1145cbad_45.act = .yes ∧
    e.conformity check_ac4e1145cbad_45.authority check_ac4e1145cbad_45.act = .yes :=
  success_iff check_ac4e1145cbad_45 e
example : tests check_ac4e1145cbad_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七十四条（节选）　市人民政府派出的区域性管理委员会按照本条例有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_0369012b6af4_74 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本条例有关县级人民政府的规定", "执行", .direct⟩
theorem rule_0369012b6af4_74 (e : Evidence) :
    review check_0369012b6af4_74 e = success check_0369012b6af4_74.mode ↔
    e.scope check_0369012b6af4_74.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0369012b6af4_74.authority = .yes ∧ e.version check_0369012b6af4_74.authority = .yes ∧
    route check_0369012b6af4_74 e = .yes ∧ e.performed check_0369012b6af4_74.act = .yes ∧
    e.conformity check_0369012b6af4_74.authority check_0369012b6af4_74.act = .yes :=
  success_iff check_0369012b6af4_74 e
example : tests check_0369012b6af4_74 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第三十二条（节选）　市人民政府派出的区域性管理委员会按照本办法有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_06aadd6bd363_32 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本办法有关县级人民政府的规定", "执行", .direct⟩
theorem rule_06aadd6bd363_32 (e : Evidence) :
    review check_06aadd6bd363_32 e = success check_06aadd6bd363_32.mode ↔
    e.scope check_06aadd6bd363_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_06aadd6bd363_32.authority = .yes ∧ e.version check_06aadd6bd363_32.authority = .yes ∧
    route check_06aadd6bd363_32 e = .yes ∧ e.performed check_06aadd6bd363_32.act = .yes ∧
    e.conformity check_06aadd6bd363_32.authority check_06aadd6bd363_32.act = .yes :=
  success_iff check_06aadd6bd363_32 e
example : tests check_06aadd6bd363_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第五十二条（节选）　中共荆门市委派出的区域性工作委员会确定的机构按照本条例有关县级精神文明建设指导委员会及其办事机构的规定执行。
按明文援引核对办理
-/
def check_9d27e3a0d5f8_52 : Rule :=
  ⟨"中共荆门市委派出的区域性工作委员会确定的机构", "按照", "本条例有关县级精神文明建设指导委员会及其办事机构的规定", "执行", .direct⟩
theorem rule_9d27e3a0d5f8_52 (e : Evidence) :
    review check_9d27e3a0d5f8_52 e = success check_9d27e3a0d5f8_52.mode ↔
    e.scope check_9d27e3a0d5f8_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9d27e3a0d5f8_52.authority = .yes ∧ e.version check_9d27e3a0d5f8_52.authority = .yes ∧
    route check_9d27e3a0d5f8_52 e = .yes ∧ e.performed check_9d27e3a0d5f8_52.act = .yes ∧
    e.conformity check_9d27e3a0d5f8_52.authority check_9d27e3a0d5f8_52.act = .yes :=
  success_iff check_9d27e3a0d5f8_52 e
example : tests check_9d27e3a0d5f8_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第三十二条（节选）　市人民政府派出的区域性管理委员会按照本条例有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_4f107cc1857d_32 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本条例有关县级人民政府的规定", "执行", .direct⟩
theorem rule_4f107cc1857d_32 (e : Evidence) :
    review check_4f107cc1857d_32 e = success check_4f107cc1857d_32.mode ↔
    e.scope check_4f107cc1857d_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f107cc1857d_32.authority = .yes ∧ e.version check_4f107cc1857d_32.authority = .yes ∧
    route check_4f107cc1857d_32 e = .yes ∧ e.performed check_4f107cc1857d_32.act = .yes ∧
    e.conformity check_4f107cc1857d_32.authority check_4f107cc1857d_32.act = .yes :=
  success_iff check_4f107cc1857d_32 e
example : tests check_4f107cc1857d_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十六条（节选）　物业服务企业或者房屋管理机构应当按照相关规定为其办理登记。
按明文援引核对办理
-/
def check_b688ea95188a_16 : Rule :=
  ⟨"物业服务企业或者房屋管理机构应当", "按照", "相关规定", "为其办理登记", .direct⟩
theorem rule_b688ea95188a_16 (e : Evidence) :
    review check_b688ea95188a_16 e = success check_b688ea95188a_16.mode ↔
    e.scope check_b688ea95188a_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b688ea95188a_16.authority = .yes ∧ e.version check_b688ea95188a_16.authority = .yes ∧
    route check_b688ea95188a_16 e = .yes ∧ e.performed check_b688ea95188a_16.act = .yes ∧
    e.conformity check_b688ea95188a_16.authority check_b688ea95188a_16.act = .yes :=
  success_iff check_b688ea95188a_16 e
example : tests check_b688ea95188a_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第六十八条（节选）　市人民政府派出的区域性管理委员会按照本条例有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_ba0116bd5c90_68 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本条例有关县级人民政府的规定", "执行", .direct⟩
theorem rule_ba0116bd5c90_68 (e : Evidence) :
    review check_ba0116bd5c90_68 e = success check_ba0116bd5c90_68.mode ↔
    e.scope check_ba0116bd5c90_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba0116bd5c90_68.authority = .yes ∧ e.version check_ba0116bd5c90_68.authority = .yes ∧
    route check_ba0116bd5c90_68 e = .yes ∧ e.performed check_ba0116bd5c90_68.act = .yes ∧
    e.conformity check_ba0116bd5c90_68.authority check_ba0116bd5c90_68.act = .yes :=
  success_iff check_ba0116bd5c90_68 e
example : tests check_ba0116bd5c90_68 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第四十五条（节选）　市人民政府派出的区域性管理委员会按照本条例有关县级人民政府的规定执行。
按明文援引核对办理
-/
def check_855748727ad2_45 : Rule :=
  ⟨"市人民政府派出的区域性管理委员会", "按照", "本条例有关县级人民政府的规定", "执行", .direct⟩
theorem rule_855748727ad2_45 (e : Evidence) :
    review check_855748727ad2_45 e = success check_855748727ad2_45.mode ↔
    e.scope check_855748727ad2_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_855748727ad2_45.authority = .yes ∧ e.version check_855748727ad2_45.authority = .yes ∧
    route check_855748727ad2_45 e = .yes ∧ e.performed check_855748727ad2_45.act = .yes ∧
    e.conformity check_855748727ad2_45.authority check_855748727ad2_45.act = .yes :=
  success_iff check_855748727ad2_45 e
example : tests check_855748727ad2_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
