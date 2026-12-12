import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三条（节选）　促进人才发展应当遵循党管人才、服务大局、市场导向、分类施策、创新驱动、扩大开放的原则，
并列原则核对
-/
def check_cc1e4a14e134_3 : Rule := ⟨.principles, "促进人才发展", "遵循", "党管人才", ["服务大局", "市场导向", "分类施策", "创新驱动", "扩大开放"]⟩
theorem rule_cc1e4a14e134_3 (e : Evidence) :
    review check_cc1e4a14e134_3 e = .unmet ↔ gap check_cc1e4a14e134_3 e :=
  gap_iff check_cc1e4a14e134_3 e
example : tests check_cc1e4a14e134_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十二条（节选）　安装机械式立体停车设备的，应当遵守特种设备安全有关法律、法规的规定，
规定要求核对
-/
def check_f0c272dc9683_12 : Rule := ⟨.provisions, "安装机械式立体停车设备的，", "遵守", "特种设备安全有关法律、法规的规定", []⟩
theorem rule_f0c272dc9683_12 (e : Evidence) :
    review check_f0c272dc9683_12 e = .unmet ↔ gap check_f0c272dc9683_12 e :=
  gap_iff check_f0c272dc9683_12 e
example : tests check_f0c272dc9683_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第三条（节选）　前山河流域协同保护应当坚持保护优先、合理利用、统筹协调、跨域联动、综合施策的原则，
并列原则核对
-/
def check_07cf58786979_3 : Rule := ⟨.principles, "前山河流域协同保护", "坚持", "保护优先", ["合理利用", "统筹协调", "跨域联动", "综合施策"]⟩
theorem rule_07cf58786979_3 (e : Evidence) :
    review check_07cf58786979_3 e = .unmet ↔ gap check_07cf58786979_3 e :=
  gap_iff check_07cf58786979_3 e
example : tests check_07cf58786979_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十五条（节选）　建筑物、构筑物和其他设施应当符合国家和本市的市容标准和规范，
规定要求核对
-/
def check_1efbe0267573_15 : Rule := ⟨.provisions, "建筑物、构筑物和其他设施", "符合", "国家和本市的市容标准和规范", []⟩
theorem rule_1efbe0267573_15 (e : Evidence) :
    review check_1efbe0267573_15 e = .unmet ↔ gap check_1efbe0267573_15 e :=
  gap_iff check_1efbe0267573_15 e
example : tests check_1efbe0267573_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十九条（节选）　电力、电信、有线电视、通讯等空中架设的缆线，应当符合国家和本市的市容标准，
标准规范核对
-/
def check_1efbe0267573_19 : Rule := ⟨.technical, "电力、电信、有线电视、通讯等空中架设的缆线，", "符合", "国家和本市的市容标准", []⟩
theorem rule_1efbe0267573_19 (e : Evidence) :
    review check_1efbe0267573_19 e = .unmet ↔ gap check_1efbe0267573_19 e :=
  gap_iff check_1efbe0267573_19 e
example : tests check_1efbe0267573_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十二条（节选）　排水规划应当符合国民经济和社会发展规划、国土空间总体规划、水污染防治规划、防洪规划等规划要求，
规划方案核对
-/
def check_90f6773ccffc_12 : Rule := ⟨.planning, "排水规划", "符合", "国民经济和社会发展规划、国土空间总体规划、水污染防治规划、防洪规划等规划要求", []⟩
theorem rule_90f6773ccffc_12 (e : Evidence) :
    review check_90f6773ccffc_12 e = .unmet ↔ gap check_90f6773ccffc_12 e :=
  gap_iff check_90f6773ccffc_12 e
example : tests check_90f6773ccffc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
