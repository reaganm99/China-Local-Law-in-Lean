import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当将体育发展工作纳入基层公共文化服务体系，加强农村、社区体育场地设施建设，协调体育设施的开放和利用，组织开展各类体育活动。
乡镇和街道职责
-/
def check_b5d95046d618_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将体育发展工作纳入基层公共文化服务体系，加强农村、社区体育场地设施建设，协调体育设施的开放和利用，组织开展各类体育活动", false⟩
theorem rule_b5d95046d618_3 (xs : List Entry) :
    review check_b5d95046d618_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5d95046d618_3 x :=
  witness _ _
example : tests check_b5d95046d618_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内养犬管理相关工作。
乡镇和街道职责
-/
def check_9ff6b7dfdd39_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内养犬管理相关工作", false⟩
theorem rule_9ff6b7dfdd39_4 (xs : List Entry) :
    review check_9ff6b7dfdd39_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ff6b7dfdd39_4 x :=
  witness _ _
example : tests check_9ff6b7dfdd39_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四条（节选）　村民委员会、居民委员会应当配合开展历史文化名城、名镇、名村保护工作。
村居委员会职责
-/
def check_3fcc33cad437_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合开展历史文化名城、名镇、名村保护工作", false⟩
theorem rule_3fcc33cad437_4 (xs : List Entry) :
    review check_3fcc33cad437_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fcc33cad437_4 x :=
  witness _ _
example : tests check_3fcc33cad437_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好大气污染防治相关工作。
乡镇和街道职责
-/
def check_f51297b3b9c9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好大气污染防治相关工作", false⟩
theorem rule_f51297b3b9c9_5 (xs : List Entry) :
    review check_f51297b3b9c9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f51297b3b9c9_5 x :=
  witness _ _
example : tests check_f51297b3b9c9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十四条（节选）　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。
各级职责
-/
def check_f51297b3b9c9_54 : Rule := ⟨.localLevels, "各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", false⟩
theorem rule_f51297b3b9c9_54 (xs : List Entry) :
    review check_f51297b3b9c9_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f51297b3b9c9_54 x :=
  witness _ _
example : tests check_f51297b3b9c9_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内大运河文化遗产保护传承利用有关工作。
乡镇和街道职责
-/
def check_3f97e241c666_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内大运河文化遗产保护传承利用有关工作", false⟩
theorem rule_3f97e241c666_4 (xs : List Entry) :
    review check_3f97e241c666_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f97e241c666_4 x :=
  witness _ _
example : tests check_3f97e241c666_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第四条（节选）　居民委员会、村民委员会应当发挥自治功能和优势，协助做好失能老年人照护服务工作。
村居委员会职责
-/
def check_ce119d5a9910_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥自治功能和优势，协助做好失能老年人照护服务工作", false⟩
theorem rule_ce119d5a9910_4 (xs : List Entry) :
    review check_ce119d5a9910_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce119d5a9910_4 x :=
  witness _ _
example : tests check_ce119d5a9910_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强对本辖区户外广告设施和招牌设置的日常巡查，并接受所在地城市管理（综合行政执法）等部门的指导。
乡镇和街道职责
-/
def check_6686af0e959d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对本辖区户外广告设施和招牌设置的日常巡查，并接受所在地城市管理（综合行政执法）等部门的指导", false⟩
theorem rule_6686af0e959d_5 (xs : List Entry) :
    review check_6686af0e959d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6686af0e959d_5 x :=
  witness _ _
example : tests check_6686af0e959d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十九条（节选）　任何组织和个人不得伪造、变造、涂改、租借、倒卖户外广告设施设置许可证。
普遍禁止
-/
def check_6686af0e959d_19 : Rule := ⟨.publicActors, "任何组织和个人", "伪造、变造、涂改、租借、倒卖户外广告设施设置许可证", true⟩
theorem rule_6686af0e959d_19 (xs : List Entry) :
    review check_6686af0e959d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6686af0e959d_19 x :=
  witness _ _
example : tests check_6686af0e959d_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第六条（节选）　居民委员会、村民委员会应当加强文明行为宣传和引导，做好有关文明行为促进工作，并对相关部门、单位予以支持配合。
村居委员会职责
-/
def check_fe26c23acc48_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为宣传和引导，做好有关文明行为促进工作，并对相关部门、单位予以支持配合", false⟩
theorem rule_fe26c23acc48_6 (xs : List Entry) :
    review check_fe26c23acc48_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe26c23acc48_6 x :=
  witness _ _
example : tests check_fe26c23acc48_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十六条（节选）　村民委员会、居民委员会应当开展经常性文明素养教育，推动移风易俗，治理陈规陋习。
村居委员会职责
-/
def check_fe26c23acc48_36 : Rule := ⟨.committees, "村民委员会、居民委员会", "开展经常性文明素养教育，推动移风易俗，治理陈规陋习", false⟩
theorem rule_fe26c23acc48_36 (xs : List Entry) :
    review check_fe26c23acc48_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe26c23acc48_36 x :=
  witness _ _
example : tests check_fe26c23acc48_36 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十七条（节选）　任何组织和个人不得侵占、损害大运河河道、水工遗存、各类伴生历史遗存等大运河文物。
普遍禁止
-/
def check_306def16cd77_27 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、损害大运河河道、水工遗存、各类伴生历史遗存等大运河文物", true⟩
theorem rule_306def16cd77_27 (xs : List Entry) :
    review check_306def16cd77_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_306def16cd77_27 x :=
  witness _ _
example : tests check_306def16cd77_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好水生态环境保护相关工作。
乡镇和街道职责
-/
def check_c05b328b2e02_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好水生态环境保护相关工作", false⟩
theorem rule_c05b328b2e02_4 (xs : List Entry) :
    review check_c05b328b2e02_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c05b328b2e02_4 x :=
  witness _ _
example : tests check_c05b328b2e02_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内道路交通安全工作。
乡镇和街道职责
-/
def check_c558358b5288_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内道路交通安全工作", false⟩
theorem rule_c558358b5288_5 (xs : List Entry) :
    review check_c558358b5288_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c558358b5288_5 x :=
  witness _ _
example : tests check_c558358b5288_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处应当明确道路交通安全管理机构，负责辖区内的道路交通安全工作。
乡镇和街道职责
-/
def check_c558358b5288_51 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确道路交通安全管理机构，负责辖区内的道路交通安全工作", false⟩
theorem rule_c558358b5288_51 (xs : List Entry) :
    review check_c558358b5288_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c558358b5288_51 x :=
  witness _ _
example : tests check_c558358b5288_51 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合做好本行政区域内节约集约利用黄河水资源的相关工作。
乡镇和街道职责
-/
def check_6f6df8c23dc0_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好本行政区域内节约集约利用黄河水资源的相关工作", false⟩
theorem rule_6f6df8c23dc0_4 (xs : List Entry) :
    review check_6f6df8c23dc0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f6df8c23dc0_4 x :=
  witness _ _
example : tests check_6f6df8c23dc0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
