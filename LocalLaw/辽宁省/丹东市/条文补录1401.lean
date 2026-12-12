import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门和提供公共服务的企业事业单位，为老年人提供公共服务时，应当符合无障碍环境建设标准，
标准规范核对
-/
def check_76b65bc62918_14 : Rule := ⟨.technical, "市、县（市、区）人民政府及其有关部门和提供公共服务的企业事业单位，为老年人提供公共服务时，", "符合", "无障碍环境建设标准", []⟩
theorem rule_76b65bc62918_14 (e : Evidence) :
    review check_76b65bc62918_14 e = .unmet ↔ gap check_76b65bc62918_14 e :=
  gap_iff check_76b65bc62918_14 e
example : tests check_76b65bc62918_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十七条（节选）　养老机构的建设应当符合社会养老服务设施建设规划、规范和标准，
标准规范核对
-/
def check_76b65bc62918_27 : Rule := ⟨.technical, "养老机构的建设", "符合", "社会养老服务设施建设规划、规范和标准", []⟩
theorem rule_76b65bc62918_27 (e : Evidence) :
    review check_76b65bc62918_27 e = .unmet ↔ gap check_76b65bc62918_27 e :=
  gap_iff check_76b65bc62918_27 e
example : tests check_76b65bc62918_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十二条（节选）　各专项规划内容应当符合省域城镇体系规划、跨行政区域的城镇体系规划、城市总体规划、镇总体规划，
规划方案核对
-/
def check_afed4ad3c930_12 : Rule := ⟨.planning, "各专项规划内容", "符合", "省域城镇体系规划、跨行政区域的城镇体系规划、城市总体规划、镇总体规划", []⟩
theorem rule_afed4ad3c930_12 (e : Evidence) :
    review check_afed4ad3c930_12 e = .unmet ↔ gap check_afed4ad3c930_12 e :=
  gap_iff check_afed4ad3c930_12 e
example : tests check_afed4ad3c930_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十一条（节选）　开发和利用地下空间的建设项目，应当符合地下空间开发和利用专项规划、控制性详细规划和建设地块规划条件的要求，
规定要求核对
-/
def check_afed4ad3c930_31 : Rule := ⟨.provisions, "开发和利用地下空间的建设项目，", "符合", "地下空间开发和利用专项规划、控制性详细规划和建设地块规划条件的要求", []⟩
theorem rule_afed4ad3c930_31 (e : Evidence) :
    review check_afed4ad3c930_31 e = .unmet ↔ gap check_afed4ad3c930_31 e :=
  gap_iff check_afed4ad3c930_31 e
example : tests check_afed4ad3c930_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十四条（节选）　交通运输主管部门整治航道，应当符合防洪安全要求，
规定要求核对
-/
def check_094012389146_24 : Rule := ⟨.provisions, "交通运输主管部门整治航道，", "符合", "防洪安全要求", []⟩
theorem rule_094012389146_24 (e : Evidence) :
    review check_094012389146_24 e = .unmet ↔ gap check_094012389146_24 e :=
  gap_iff check_094012389146_24 e
example : tests check_094012389146_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十六条（节选）　开发利用河道资源，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_094012389146_26 : Rule := ⟨.technical, "开发利用河道资源，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_094012389146_26 (e : Evidence) :
    review check_094012389146_26 e = .unmet ↔ gap check_094012389146_26 e :=
  gap_iff check_094012389146_26 e
example : tests check_094012389146_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十三条（节选）　河道采砂应当坚持统筹规划、保护环境、总量控制、有序开采、确保安全的原则，
并列原则核对
-/
def check_094012389146_33 : Rule := ⟨.principles, "河道采砂", "坚持", "统筹规划", ["保护环境", "总量控制", "有序开采", "确保安全"]⟩
theorem rule_094012389146_33 (e : Evidence) :
    review check_094012389146_33 e = .unmet ↔ gap check_094012389146_33 e :=
  gap_iff check_094012389146_33 e
example : tests check_094012389146_33 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十五条（节选）　草莓在包装、保鲜、贮藏、运输和加工中所使用的保鲜剂、防腐剂、添加剂、包装材料等，应当符合国家有关强制性标准以及其他质量安全规定；
规定要求核对
-/
def check_b7136f5f1f43_25 : Rule := ⟨.provisions, "草莓在包装、保鲜、贮藏、运输和加工中所使用的保鲜剂、防腐剂、添加剂、包装材料等，", "符合", "国家有关强制性标准以及其他质量安全规定", []⟩
theorem rule_b7136f5f1f43_25 (e : Evidence) :
    review check_b7136f5f1f43_25 e = .unmet ↔ gap check_b7136f5f1f43_25 e :=
  gap_iff check_b7136f5f1f43_25 e
example : tests check_b7136f5f1f43_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第四条（节选）　自然保护区的建设、管理和保护应当坚持科学规划、严格保护、合理利用、持续发展的原则，
并列原则核对
-/
def check_402e035083e1_4 : Rule := ⟨.principles, "自然保护区的建设、管理和保护", "坚持", "科学规划", ["严格保护", "合理利用", "持续发展"]⟩
theorem rule_402e035083e1_4 (e : Evidence) :
    review check_402e035083e1_4 e = .unmet ↔ gap check_402e035083e1_4 e :=
  gap_iff check_402e035083e1_4 e
example : tests check_402e035083e1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
