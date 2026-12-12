import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第九条（节选）　新建农贸市场应当符合农贸市场专项规划和建设规范。
标准规范核对
-/
def check_a2056ca709d1_9 : Rule := ⟨.technical, "新建农贸市场", "符合", "农贸市场专项规划和建设规范", []⟩
theorem rule_a2056ca709d1_9 (e : Evidence) :
    review check_a2056ca709d1_9 e = .unmet ↔ gap check_a2056ca709d1_9 e :=
  gap_iff check_a2056ca709d1_9 e
example : tests check_a2056ca709d1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三条（节选）　制定和实施市城乡规划应当遵循城乡统筹、合理布局、节约土地的原则，
并列原则核对
-/
def check_19c1c03c1a7a_3 : Rule := ⟨.principles, "制定和实施市城乡规划", "遵循", "城乡统筹", ["合理布局", "节约土地"]⟩
theorem rule_19c1c03c1a7a_3 (e : Evidence) :
    review check_19c1c03c1a7a_3 e = .unmet ↔ gap check_19c1c03c1a7a_3 e :=
  gap_iff check_19c1c03c1a7a_3 e
example : tests check_19c1c03c1a7a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第九条（节选）　各类开发区（园区）规划应当符合城市总体规划要求，
规划方案核对
-/
def check_19c1c03c1a7a_9 : Rule := ⟨.planning, "各类开发区（园区）规划", "符合", "城市总体规划要求", []⟩
theorem rule_19c1c03c1a7a_9 (e : Evidence) :
    review check_19c1c03c1a7a_9 e = .unmet ↔ gap check_19c1c03c1a7a_9 e :=
  gap_iff check_19c1c03c1a7a_9 e
example : tests check_19c1c03c1a7a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十条（节选）　专项规划应当符合城市总体规划要求，
规划方案核对
-/
def check_19c1c03c1a7a_10 : Rule := ⟨.planning, "专项规划", "符合", "城市总体规划要求", []⟩
theorem rule_19c1c03c1a7a_10 (e : Evidence) :
    review check_19c1c03c1a7a_10 e = .unmet ↔ gap check_19c1c03c1a7a_10 e :=
  gap_iff check_19c1c03c1a7a_10 e
example : tests check_19c1c03c1a7a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十三条（节选）　控制性详细规划应当符合城市总体规划要求，
规划方案核对
-/
def check_19c1c03c1a7a_13 : Rule := ⟨.planning, "控制性详细规划", "符合", "城市总体规划要求", []⟩
theorem rule_19c1c03c1a7a_13 (e : Evidence) :
    review check_19c1c03c1a7a_13 e = .unmet ↔ gap check_19c1c03c1a7a_13 e :=
  gap_iff check_19c1c03c1a7a_13 e
example : tests check_19c1c03c1a7a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十四条（节选）　城市设计由市自然资源主管部门会同相关单位组织编制，总体城市设计应当符合城市总体规划要求，
规划方案核对
-/
def check_19c1c03c1a7a_14 : Rule := ⟨.planning, "城市设计由市自然资源主管部门会同相关单位组织编制，总体城市设计", "符合", "城市总体规划要求", []⟩
theorem rule_19c1c03c1a7a_14 (e : Evidence) :
    review check_19c1c03c1a7a_14 e = .unmet ↔ gap check_19c1c03c1a7a_14 e :=
  gap_iff check_19c1c03c1a7a_14 e
example : tests check_19c1c03c1a7a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文节选
第六条（节选）　蚊虫防治工作应当符合国家和自治区相关要求，
规定要求核对
-/
def check_b112665c6913_6 : Rule := ⟨.provisions, "蚊虫防治工作", "符合", "国家和自治区相关要求", []⟩
theorem rule_b112665c6913_6 (e : Evidence) :
    review check_b112665c6913_6 e = .unmet ↔ gap check_b112665c6913_6 e :=
  gap_iff check_b112665c6913_6 e
example : tests check_b112665c6913_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十条（节选）　工业项目大气污染物排放应当符合国家和自治区规定的标准。
标准规范核对
-/
def check_d3d6930a6fa9_10 : Rule := ⟨.technical, "工业项目大气污染物排放", "符合", "国家和自治区规定的标准", []⟩
theorem rule_d3d6930a6fa9_10 (e : Evidence) :
    review check_d3d6930a6fa9_10 e = .unmet ↔ gap check_d3d6930a6fa9_10 e :=
  gap_iff check_d3d6930a6fa9_10 e
example : tests check_d3d6930a6fa9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第四条（节选）　石油工业遗产的保护，应当遵循科学规划、分类保护、合理利用、动态传承的原则。
并列原则核对
-/
def check_14f25fe57614_4 : Rule := ⟨.principles, "石油工业遗产的保护，", "遵循", "科学规划", ["分类保护", "合理利用", "动态传承"]⟩
theorem rule_14f25fe57614_4 (e : Evidence) :
    review check_14f25fe57614_4 e = .unmet ↔ gap check_14f25fe57614_4 e :=
  gap_iff check_14f25fe57614_4 e
example : tests check_14f25fe57614_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第四条（节选）　社会信用信息的采集、归集、披露、共享、查询、使用等活动，应当遵循合法、正当、必要、审慎、安全的原则，
并列原则核对
-/
def check_7d8aeb5944ad_4 : Rule := ⟨.principles, "社会信用信息的采集、归集、披露、共享、查询、使用等活动，", "遵循", "合法", ["正当", "必要", "审慎", "安全"]⟩
theorem rule_7d8aeb5944ad_4 (e : Evidence) :
    review check_7d8aeb5944ad_4 e = .unmet ↔ gap check_7d8aeb5944ad_4 e :=
  gap_iff check_7d8aeb5944ad_4 e
example : tests check_7d8aeb5944ad_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
