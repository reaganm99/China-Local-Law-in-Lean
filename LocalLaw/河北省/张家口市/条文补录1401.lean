import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第四条（节选）　张家口堡的保护利用工作应当遵循保护优先、严格管理、有效利用、传承文化的原则，
并列原则核对
-/
def check_31bb5a12b321_4 : Rule := ⟨.principles, "张家口堡的保护利用工作", "遵循", "保护优先", ["严格管理", "有效利用", "传承文化"]⟩
theorem rule_31bb5a12b321_4 (e : Evidence) :
    review check_31bb5a12b321_4 e = .unmet ↔ gap check_31bb5a12b321_4 e :=
  gap_iff check_31bb5a12b321_4 e
example : tests check_31bb5a12b321_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第三条（节选）　地下水管理应当遵循统筹规划、严格保护、高效利用、综合治理的原则。
并列原则核对
-/
def check_cbef9b900c60_3 : Rule := ⟨.principles, "地下水管理", "遵循", "统筹规划", ["严格保护", "高效利用", "综合治理"]⟩
theorem rule_cbef9b900c60_3 (e : Evidence) :
    review check_cbef9b900c60_3 e = .unmet ↔ gap check_cbef9b900c60_3 e :=
  gap_iff check_cbef9b900c60_3 e
example : tests check_cbef9b900c60_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十六条（节选）　牌匾标识的设置应当符合市容环境卫生主管部门的要求，
规定要求核对
-/
def check_7241e41a0088_26 : Rule := ⟨.provisions, "牌匾标识的设置", "符合", "市容环境卫生主管部门的要求", []⟩
theorem rule_7241e41a0088_26 (e : Evidence) :
    review check_7241e41a0088_26 e = .unmet ↔ gap check_7241e41a0088_26 e :=
  gap_iff check_7241e41a0088_26 e
example : tests check_7241e41a0088_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十二条（节选）　数据中心用电负荷等级及供电要求应当符合国家标准；
标准规范核对
-/
def check_6bddf5aebdfd_22 : Rule := ⟨.technical, "数据中心用电负荷等级及供电要求", "符合", "国家标准", []⟩
theorem rule_6bddf5aebdfd_22 (e : Evidence) :
    review check_6bddf5aebdfd_22 e = .unmet ↔ gap check_6bddf5aebdfd_22 e :=
  gap_iff check_6bddf5aebdfd_22 e
example : tests check_6bddf5aebdfd_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第三条（节选）　官厅水库湿地保护工作应当遵循全面保护、科学恢复、合理利用和可持续发展的原则。
并列原则核对
-/
def check_9c9a72f5d49e_3 : Rule := ⟨.principles, "官厅水库湿地保护工作", "遵循", "全面保护", ["科学恢复", "合理利用和可持续发展"]⟩
theorem rule_9c9a72f5d49e_3 (e : Evidence) :
    review check_9c9a72f5d49e_3 e = .unmet ↔ gap check_9c9a72f5d49e_3 e :=
  gap_iff check_9c9a72f5d49e_3 e
example : tests check_9c9a72f5d49e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第三条（节选）　快递业务经营和快递业发展应当遵循市场主导、创新驱动、绿色节能、保障安全的原则，
并列原则核对
-/
def check_8b7e3df0e11c_3 : Rule := ⟨.principles, "快递业务经营和快递业发展", "遵循", "市场主导", ["创新驱动", "绿色节能", "保障安全"]⟩
theorem rule_8b7e3df0e11c_3 (e : Evidence) :
    review check_8b7e3df0e11c_3 e = .unmet ↔ gap check_8b7e3df0e11c_3 e :=
  gap_iff check_8b7e3df0e11c_3 e
example : tests check_8b7e3df0e11c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第十四条（节选）　快递包装应当符合强制性国家标准。
标准规范核对
-/
def check_8b7e3df0e11c_14 : Rule := ⟨.technical, "快递包装", "符合", "强制性国家标准", []⟩
theorem rule_8b7e3df0e11c_14 (e : Evidence) :
    review check_8b7e3df0e11c_14 e = .unmet ↔ gap check_8b7e3df0e11c_14 e :=
  gap_iff check_8b7e3df0e11c_14 e
example : tests check_8b7e3df0e11c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第三条（节选）　无障碍设施建设应当遵循安全、实用、便利、受益的原则。
并列原则核对
-/
def check_6d97ed1f1c34_3 : Rule := ⟨.principles, "无障碍设施建设", "遵循", "安全", ["实用", "便利", "受益"]⟩
theorem rule_6d97ed1f1c34_3 (e : Evidence) :
    review check_6d97ed1f1c34_3 e = .unmet ↔ gap check_6d97ed1f1c34_3 e :=
  gap_iff check_6d97ed1f1c34_3 e
example : tests check_6d97ed1f1c34_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十四条（节选）　停车场建设应当符合国家及本省有关停车场设计要求，
规定要求核对
-/
def check_7ffe1730425c_14 : Rule := ⟨.provisions, "停车场建设", "符合", "国家及本省有关停车场设计要求", []⟩
theorem rule_7ffe1730425c_14 (e : Evidence) :
    review check_7ffe1730425c_14 e = .unmet ↔ gap check_7ffe1730425c_14 e :=
  gap_iff check_7ffe1730425c_14 e
example : tests check_7ffe1730425c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三条（节选）　河道和水库管理应当遵循统筹规划、水岸同治、保护优先、合理利用、绿色发展的原则。
并列原则核对
-/
def check_2d43a677dec4_3 : Rule := ⟨.principles, "河道和水库管理", "遵循", "统筹规划", ["水岸同治", "保护优先", "合理利用", "绿色发展"]⟩
theorem rule_2d43a677dec4_3 (e : Evidence) :
    review check_2d43a677dec4_3 e = .unmet ↔ gap check_2d43a677dec4_3 e :=
  gap_iff check_2d43a677dec4_3 e
example : tests check_2d43a677dec4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十九条（节选）　利用河道和水库水域岸线空间从事旅游、餐饮服务、水上运动、冰上运动、影视拍摄、种植养殖等活动，应当符合有关规划和管控要求，
规定要求核对
-/
def check_2d43a677dec4_29 : Rule := ⟨.provisions, "利用河道和水库水域岸线空间从事旅游、餐饮服务、水上运动、冰上运动、影视拍摄、种植养殖等活动，", "符合", "有关规划和管控要求", []⟩
theorem rule_2d43a677dec4_29 (e : Evidence) :
    review check_2d43a677dec4_29 e = .unmet ↔ gap check_2d43a677dec4_29 e :=
  gap_iff check_2d43a677dec4_29 e
example : tests check_2d43a677dec4_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十四条（节选）　商品生产者和销售者应当执行国家限制商品过度包装的标准和要求，
规定要求核对
-/
def check_1f51a4a674b7_14 : Rule := ⟨.provisions, "商品生产者和销售者", "执行", "国家限制商品过度包装的标准和要求", []⟩
theorem rule_1f51a4a674b7_14 (e : Evidence) :
    review check_1f51a4a674b7_14 e = .unmet ↔ gap check_1f51a4a674b7_14 e :=
  gap_iff check_1f51a4a674b7_14 e
example : tests check_1f51a4a674b7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第四条（节选）　禁牧应当遵循生态优先、统筹规划、科学管理、应禁必禁、协调发展的原则。
并列原则核对
-/
def check_c0ec61b188f2_4 : Rule := ⟨.principles, "禁牧", "遵循", "生态优先", ["统筹规划", "科学管理", "应禁必禁", "协调发展"]⟩
theorem rule_c0ec61b188f2_4 (e : Evidence) :
    review check_c0ec61b188f2_4 e = .unmet ↔ gap check_c0ec61b188f2_4 e :=
  gap_iff check_c0ec61b188f2_4 e
example : tests check_c0ec61b188f2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三条（节选）　蔚县历史文化名城保护应当遵循保护优先、科学规划、合理利用、依法管理的原则，
并列原则核对
-/
def check_87f7cfd59687_3 : Rule := ⟨.principles, "蔚县历史文化名城保护", "遵循", "保护优先", ["科学规划", "合理利用", "依法管理"]⟩
theorem rule_87f7cfd59687_3 (e : Evidence) :
    review check_87f7cfd59687_3 e = .unmet ↔ gap check_87f7cfd59687_3 e :=
  gap_iff check_87f7cfd59687_3 e
example : tests check_87f7cfd59687_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
