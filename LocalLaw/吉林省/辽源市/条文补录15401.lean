import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十条（节选）　禁止下列养犬行为：（一）干扰他人正常生活；（二）放任犬只恐吓他人;（三）驱使犬只伤害他人;（四）组织犬只互相争斗；（五）在居民住宅的共用区域养犬；（六）法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_3d12b3eb342e_20 : Rule :=
  ⟨"禁止下列养犬行为：", .prohibited, ["干扰他人正常生活", "放任犬只恐吓他人", "驱使犬只伤害他人", "组织犬只互相争斗", "在居民住宅的共用区域养犬", "法律、法规禁止的其他行为"]⟩
theorem rule_3d12b3eb342e_20 (e : Evidence) :
    confirmed check_3d12b3eb342e_20 e = true ↔ e.sameCase = true ∧ e.common check_3d12b3eb342e_20.head = .yes ∧
      (∃ s ∈ check_3d12b3eb342e_20.items, matched check_3d12b3eb342e_20 e s = true) ∧
      (requiresAll check_3d12b3eb342e_20.mode = true → ∀ s ∈ check_3d12b3eb342e_20.items, accounted check_3d12b3eb342e_20 e s = true) :=
  confirmed_iff check_3d12b3eb342e_20 e
set_option maxRecDepth 4096 in
example : tests check_3d12b3eb342e_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十四条（节选）　任何单位和个人不得实施影响垃圾治理的下列行为：（一）随意倾倒、抛撒、堆放或者焚烧垃圾；（二）将灰土、植物枝叶、粪污投入垃圾箱（池）内或者沟渠内；（三）将城镇工业固体废物、生活垃圾、建筑垃圾、危险废物等向指定场所以外的农村倾倒、堆放、丢弃、遗撒；（四）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途；（五）其他影响垃圾治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_b3804afb5945_14 : Rule :=
  ⟨"任何单位和个人不得实施影响垃圾治理的下列行为：", .prohibited, ["随意倾倒、抛撒、堆放或者焚烧垃圾", "将灰土、植物枝叶、粪污投入垃圾箱（池）内或者沟渠内", "将城镇工业固体废物、生活垃圾、建筑垃圾、危险废物等向指定场所以外的农村倾倒、堆放、丢弃、遗撒", "擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途", "其他影响垃圾治理的行为"]⟩
theorem rule_b3804afb5945_14 (e : Evidence) :
    confirmed check_b3804afb5945_14 e = true ↔ e.sameCase = true ∧ e.common check_b3804afb5945_14.head = .yes ∧
      (∃ s ∈ check_b3804afb5945_14.items, matched check_b3804afb5945_14 e s = true) ∧
      (requiresAll check_b3804afb5945_14.mode = true → ∀ s ∈ check_b3804afb5945_14.items, accounted check_b3804afb5945_14 e s = true) :=
  confirmed_iff check_b3804afb5945_14 e
set_option maxRecDepth 4096 in
example : tests check_b3804afb5945_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第八条（节选）　本条例确定下列场所和构筑物，为煤矿文化遗产，按照本条例的规定予以保护：（一）辽源矿业集团办公楼；（二）辽源矿业集团办公楼前广场中纪念毛泽东接见全国煤矿工人代表立体全身雕塑像；（三）辽源矿业集团西安煤业公司第一采煤区旧址；（四）辽源矿业集团西安煤业公司第六采煤区；（五）辽源矿业集团西安煤业公司煤质科选煤场旧址；（六）辽源矿业集团铁路运输公司机务段机车库和铁路专用线；（七）辽源矿业集团铁路道岔公司旧址；（八）辽源矿业集团西安煤业公司泰信变电所；（九）辽源矿业集团总医院机关办公楼；（十）辽源矿业集团总医院医护办公楼。
连续编号分项核对·列举事项的分项归属
-/
def check_734a06b70d45_8 : Rule :=
  ⟨"本条例确定下列场所和构筑物，为煤矿文化遗产，按照本条例的规定予以保护：", .candidate, ["辽源矿业集团办公楼", "辽源矿业集团办公楼前广场中纪念毛泽东接见全国煤矿工人代表立体全身雕塑像", "辽源矿业集团西安煤业公司第一采煤区旧址", "辽源矿业集团西安煤业公司第六采煤区", "辽源矿业集团西安煤业公司煤质科选煤场旧址", "辽源矿业集团铁路运输公司机务段机车库和铁路专用线", "辽源矿业集团铁路道岔公司旧址", "辽源矿业集团西安煤业公司泰信变电所", "辽源矿业集团总医院机关办公楼", "辽源矿业集团总医院医护办公楼"]⟩
theorem rule_734a06b70d45_8 (e : Evidence) :
    confirmed check_734a06b70d45_8 e = true ↔ e.sameCase = true ∧ e.common check_734a06b70d45_8.head = .yes ∧
      (∃ s ∈ check_734a06b70d45_8.items, matched check_734a06b70d45_8 e s = true) ∧
      (requiresAll check_734a06b70d45_8.mode = true → ∀ s ∈ check_734a06b70d45_8.items, accounted check_734a06b70d45_8 e s = true) :=
  confirmed_iff check_734a06b70d45_8 e
set_option maxRecDepth 4096 in
example : tests check_734a06b70d45_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
