import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十六条（节选）　相关专业经营单位不得强制物业服务人代收费用，不得因部分最终用户未交费而对已交费用户和物业共用部位、共用设施设备停止服务。
同句分段核对禁止与禁止
-/
def check_d2c63f5fc350_66 : Rule :=
  ⟨⟨"相关专业经营单位", .ban, "强制物业服务人代收费用"⟩, ⟨"", .ban, "因部分最终用户未交费而对已交费用户和物业共用部位、共用设施设备停止服务"⟩⟩
theorem rule_d2c63f5fc350_66 (a b : Evidence) :
    review check_d2c63f5fc350_66 a b =
      (interpret check_d2c63f5fc350_66.first.mode .yes, interpret check_d2c63f5fc350_66.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_66.first = .yes ∧ a.occurrence check_d2c63f5fc350_66.first = .yes) ∧
      (b.applies check_d2c63f5fc350_66.second = .yes ∧ b.occurrence check_d2c63f5fc350_66.second = .yes) :=
  review_iff check_d2c63f5fc350_66 a b
example : tests check_d2c63f5fc350_66 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十一条（节选）　业主或者业主大会决定自行管理的住宅小区，可以将物业管理区域内的秩序维护、清洁卫生、园林绿化、设施设备维修养护、工程施工等专项服务业务委托给专业性服务机构或者个人，专业性服务机构或者个人不得将承接的专项服务业务再次委托给他人。
同句分段核对可选行为与禁止
-/
def check_d2c63f5fc350_71 : Rule :=
  ⟨⟨"业主或者业主大会决定自行管理的住宅小区，", .option, "将物业管理区域内的秩序维护、清洁卫生、园林绿化、设施设备维修养护、工程施工等专项服务业务委托给专业性服务机构或者个人"⟩, ⟨"专业性服务机构或者个人", .ban, "将承接的专项服务业务再次委托给他人"⟩⟩
theorem rule_d2c63f5fc350_71 (a b : Evidence) :
    review check_d2c63f5fc350_71 a b =
      (interpret check_d2c63f5fc350_71.first.mode .yes, interpret check_d2c63f5fc350_71.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_71.first = .yes ∧ a.occurrence check_d2c63f5fc350_71.first = .yes) ∧
      (b.applies check_d2c63f5fc350_71.second = .yes ∧ b.occurrence check_d2c63f5fc350_71.second = .yes) :=
  review_iff check_d2c63f5fc350_71 a b
example : tests check_d2c63f5fc350_71 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十三条（节选）　物业服务人应当按照政府要求开展相关应对工作，业主委员会、业主、物业使用人应当予以配合。
同句分段核对义务与义务
-/
def check_d2c63f5fc350_73 : Rule :=
  ⟨⟨"物业服务人", .duty, "按照政府要求开展相关应对工作"⟩, ⟨"业主委员会、业主、物业使用人", .duty, "予以配合"⟩⟩
theorem rule_d2c63f5fc350_73 (a b : Evidence) :
    review check_d2c63f5fc350_73 a b =
      (interpret check_d2c63f5fc350_73.first.mode .yes, interpret check_d2c63f5fc350_73.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_73.first = .yes ∧ a.occurrence check_d2c63f5fc350_73.first = .yes) ∧
      (b.applies check_d2c63f5fc350_73.second = .yes ∧ b.occurrence check_d2c63f5fc350_73.second = .yes) :=
  review_iff check_d2c63f5fc350_73 a b
example : tests check_d2c63f5fc350_73 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十五条（节选）　业主、业主委员会、物业服务人等有关单位和个人应当予以配合和协助，不得拒绝或者阻碍监督检查人员依法执行职务。
同句分段核对义务与禁止
-/
def check_d2c63f5fc350_95 : Rule :=
  ⟨⟨"业主、业主委员会、物业服务人等有关单位和个人", .duty, "予以配合和协助"⟩, ⟨"", .ban, "拒绝或者阻碍监督检查人员依法执行职务"⟩⟩
theorem rule_d2c63f5fc350_95 (a b : Evidence) :
    review check_d2c63f5fc350_95 a b =
      (interpret check_d2c63f5fc350_95.first.mode .yes, interpret check_d2c63f5fc350_95.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_95.first = .yes ∧ a.occurrence check_d2c63f5fc350_95.first = .yes) ∧
      (b.applies check_d2c63f5fc350_95.second = .yes ∧ b.occurrence check_d2c63f5fc350_95.second = .yes) :=
  review_iff check_d2c63f5fc350_95 a b
example : tests check_d2c63f5fc350_95 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第九条（节选）　公民不得冒名顶替献血，不得雇用他人献血。
同句分段核对禁止与禁止
-/
def check_7bc53df7de51_9 : Rule :=
  ⟨⟨"公民", .ban, "冒名顶替献血"⟩, ⟨"", .ban, "雇用他人献血"⟩⟩
theorem rule_7bc53df7de51_9 (a b : Evidence) :
    review check_7bc53df7de51_9 a b =
      (interpret check_7bc53df7de51_9.first.mode .yes, interpret check_7bc53df7de51_9.second.mode .yes) ↔
      (a.applies check_7bc53df7de51_9.first = .yes ∧ a.occurrence check_7bc53df7de51_9.first = .yes) ∧
      (b.applies check_7bc53df7de51_9.second = .yes ∧ b.occurrence check_7bc53df7de51_9.second = .yes) :=
  review_iff check_7bc53df7de51_9 a b
example : tests check_7bc53df7de51_9 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第七条（节选）　乡、镇人民政府应当有专人负责环境保护工作，街道办事处和基层群众性自治组织应当协助做好环境保护工作。
同句分段核对义务与义务
-/
def check_bb557d6e4999_7 : Rule :=
  ⟨⟨"乡、镇人民政府", .duty, "有专人负责环境保护工作"⟩, ⟨"街道办事处和基层群众性自治组织", .duty, "协助做好环境保护工作"⟩⟩
theorem rule_bb557d6e4999_7 (a b : Evidence) :
    review check_bb557d6e4999_7 a b =
      (interpret check_bb557d6e4999_7.first.mode .yes, interpret check_bb557d6e4999_7.second.mode .yes) ↔
      (a.applies check_bb557d6e4999_7.first = .yes ∧ a.occurrence check_bb557d6e4999_7.first = .yes) ∧
      (b.applies check_bb557d6e4999_7.second = .yes ∧ b.occurrence check_bb557d6e4999_7.second = .yes) :=
  review_iff check_bb557d6e4999_7 a b
example : tests check_bb557d6e4999_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十条（节选）　建筑土方、建筑垃圾、渣土和散装物料应当及时清运，在工地内堆存的应当采用密闭式防尘网遮盖或者洒水抑尘等有效防尘措施。
同句分段核对义务与义务
-/
def check_bb557d6e4999_50 : Rule :=
  ⟨⟨"建筑土方、建筑垃圾、渣土和散装物料", .duty, "及时清运"⟩, ⟨"在工地内堆存的", .duty, "采用密闭式防尘网遮盖或者洒水抑尘等有效防尘措施"⟩⟩
theorem rule_bb557d6e4999_50 (a b : Evidence) :
    review check_bb557d6e4999_50 a b =
      (interpret check_bb557d6e4999_50.first.mode .yes, interpret check_bb557d6e4999_50.second.mode .yes) ↔
      (a.applies check_bb557d6e4999_50.first = .yes ∧ a.occurrence check_bb557d6e4999_50.first = .yes) ∧
      (b.applies check_bb557d6e4999_50.second = .yes ∧ b.occurrence check_bb557d6e4999_50.second = .yes) :=
  review_iff check_bb557d6e4999_50 a b
example : tests check_bb557d6e4999_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十三条（节选）　民用建筑物和市政公用设施的开发者、产权人或者管理者应当为电信业务经营者提供平等的电信设施接入和使用条件，不得阻碍依法进行的电信设施建设。
同句分段核对义务与禁止
-/
def check_26eca55bd551_23 : Rule :=
  ⟨⟨"民用建筑物和市政公用设施的开发者、产权人或者管理者", .duty, "为电信业务经营者提供平等的电信设施接入和使用条件"⟩, ⟨"", .ban, "阻碍依法进行的电信设施建设"⟩⟩
theorem rule_26eca55bd551_23 (a b : Evidence) :
    review check_26eca55bd551_23 a b =
      (interpret check_26eca55bd551_23.first.mode .yes, interpret check_26eca55bd551_23.second.mode .yes) ↔
      (a.applies check_26eca55bd551_23.first = .yes ∧ a.occurrence check_26eca55bd551_23.first = .yes) ∧
      (b.applies check_26eca55bd551_23.second = .yes ∧ b.occurrence check_26eca55bd551_23.second = .yes) :=
  review_iff check_26eca55bd551_23 a b
example : tests check_26eca55bd551_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十五条（节选）　电子商务平台经营者应当建立知识产权保护制度和维权机制，不得对知识产权权利人依法维权设置不合理的条件或者障碍。
同句分段核对义务与禁止
-/
def check_ce6ed26cd901_25 : Rule :=
  ⟨⟨"电子商务平台经营者", .duty, "建立知识产权保护制度和维权机制"⟩, ⟨"", .ban, "对知识产权权利人依法维权设置不合理的条件或者障碍"⟩⟩
theorem rule_ce6ed26cd901_25 (a b : Evidence) :
    review check_ce6ed26cd901_25 a b =
      (interpret check_ce6ed26cd901_25.first.mode .yes, interpret check_ce6ed26cd901_25.second.mode .yes) ↔
      (a.applies check_ce6ed26cd901_25.first = .yes ∧ a.occurrence check_ce6ed26cd901_25.first = .yes) ∧
      (b.applies check_ce6ed26cd901_25.second = .yes ∧ b.occurrence check_ce6ed26cd901_25.second = .yes) :=
  review_iff check_ce6ed26cd901_25 a b
example : tests check_ce6ed26cd901_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十六条（节选）　被投诉人应当在二十四小时内提交知识产权权利证明材料；未能提交的，展会主办方、承办方应当要求被投诉人按照约定撤展或者采取遮盖等处理措施。
同句分段核对义务与义务
-/
def check_ce6ed26cd901_26 : Rule :=
  ⟨⟨"被投诉人", .duty, "在二十四小时内提交知识产权权利证明材料"⟩, ⟨"未能提交的，展会主办方、承办方", .duty, "要求被投诉人按照约定撤展或者采取遮盖等处理措施"⟩⟩
theorem rule_ce6ed26cd901_26 (a b : Evidence) :
    review check_ce6ed26cd901_26 a b =
      (interpret check_ce6ed26cd901_26.first.mode .yes, interpret check_ce6ed26cd901_26.second.mode .yes) ↔
      (a.applies check_ce6ed26cd901_26.first = .yes ∧ a.occurrence check_ce6ed26cd901_26.first = .yes) ∧
      (b.applies check_ce6ed26cd901_26.second = .yes ∧ b.occurrence check_ce6ed26cd901_26.second = .yes) :=
  review_iff check_ce6ed26cd901_26 a b
example : tests check_ce6ed26cd901_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十条（节选）　开采矿产资源，必须按照有关主管部门批准、地质矿产主管部门认可的矿产资源开发利用方案施工，不得随意丢弃矿产资源。
同句分段核对义务与禁止
-/
def check_965f39e06827_30 : Rule :=
  ⟨⟨"开采矿产资源，", .duty, "按照有关主管部门批准、地质矿产主管部门认可的矿产资源开发利用方案施工"⟩, ⟨"", .ban, "随意丢弃矿产资源"⟩⟩
theorem rule_965f39e06827_30 (a b : Evidence) :
    review check_965f39e06827_30 a b =
      (interpret check_965f39e06827_30.first.mode .yes, interpret check_965f39e06827_30.second.mode .yes) ↔
      (a.applies check_965f39e06827_30.first = .yes ∧ a.occurrence check_965f39e06827_30.first = .yes) ∧
      (b.applies check_965f39e06827_30.second = .yes ∧ b.occurrence check_965f39e06827_30.second = .yes) :=
  review_iff check_965f39e06827_30 a b
example : tests check_965f39e06827_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十一条（节选）　收购矿山企业和个体采矿者出售的矿产品，收购单位和个人应当要求出售者出示采矿许可证；无采矿许可证的，收购单位和个人不得收购。
同句分段核对义务与禁止
-/
def check_965f39e06827_31 : Rule :=
  ⟨⟨"收购矿山企业和个体采矿者出售的矿产品，收购单位和个人", .duty, "要求出售者出示采矿许可证"⟩, ⟨"无采矿许可证的，收购单位和个人", .ban, "收购"⟩⟩
theorem rule_965f39e06827_31 (a b : Evidence) :
    review check_965f39e06827_31 a b =
      (interpret check_965f39e06827_31.first.mode .yes, interpret check_965f39e06827_31.second.mode .yes) ↔
      (a.applies check_965f39e06827_31.first = .yes ∧ a.occurrence check_965f39e06827_31.first = .yes) ∧
      (b.applies check_965f39e06827_31.second = .yes ∧ b.occurrence check_965f39e06827_31.second = .yes) :=
  review_iff check_965f39e06827_31 a b
example : tests check_965f39e06827_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十七条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织对严重失信主体以外的其他失信主体作出失信惩戒决定前，应当书面告知当事人列入的事实、理由、依据、惩戒措施以及当事人享有的陈述、申辩等权利；无法书面告知的，应当公告告知。
同句分段核对义务与义务
-/
def check_c7b050c547da_47 : Rule :=
  ⟨⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织对严重失信主体以外的其他失信主体作出失信惩戒决定前，", .duty, "书面告知当事人列入的事实、理由、依据、惩戒措施以及当事人享有的陈述、申辩等权利"⟩, ⟨"无法书面告知的，", .duty, "公告告知"⟩⟩
theorem rule_c7b050c547da_47 (a b : Evidence) :
    review check_c7b050c547da_47 a b =
      (interpret check_c7b050c547da_47.first.mode .yes, interpret check_c7b050c547da_47.second.mode .yes) ↔
      (a.applies check_c7b050c547da_47.first = .yes ∧ a.occurrence check_c7b050c547da_47.first = .yes) ∧
      (b.applies check_c7b050c547da_47.second = .yes ∧ b.occurrence check_c7b050c547da_47.second = .yes) :=
  review_iff check_c7b050c547da_47 a b
example : tests check_c7b050c547da_47 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十九条（节选）　失信惩戒决定书应当在宣告后当场交付当事人；当事人不在场的，作出失信惩戒决定的机关应当在七日内送达当事人。
同句分段核对义务与义务
-/
def check_c7b050c547da_49 : Rule :=
  ⟨⟨"失信惩戒决定书", .duty, "在宣告后当场交付当事人"⟩, ⟨"当事人不在场的，作出失信惩戒决定的机关", .duty, "在七日内送达当事人"⟩⟩
theorem rule_c7b050c547da_49 (a b : Evidence) :
    review check_c7b050c547da_49 a b =
      (interpret check_c7b050c547da_49.first.mode .yes, interpret check_c7b050c547da_49.second.mode .yes) ↔
      (a.applies check_c7b050c547da_49.first = .yes ∧ a.occurrence check_c7b050c547da_49.first = .yes) ∧
      (b.applies check_c7b050c547da_49.second = .yes ∧ b.occurrence check_c7b050c547da_49.second = .yes) :=
  review_iff check_c7b050c547da_49 a b
example : tests check_c7b050c547da_49 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十条（节选）　据以认定信用主体失信状态的判决、裁定或者行政决定等法律文书被依法撤销、变更或者确认无效的，原公共信用信息提供单位应当及时撤销或者变更相关失信信息并向信用信息共享平台和信用信息的使用单位共享更新信息，相关单位应当自收到更新信息之日起一个工作日内在数据库中删除该信息。
同句分段核对义务与义务
-/
def check_c7b050c547da_60 : Rule :=
  ⟨⟨"据以认定信用主体失信状态的判决、裁定或者行政决定等法律文书被依法撤销、变更或者确认无效的，原公共信用信息提供单位", .duty, "及时撤销或者变更相关失信信息并向信用信息共享平台和信用信息的使用单位共享更新信息"⟩, ⟨"相关单位", .duty, "自收到更新信息之日起一个工作日内在数据库中删除该信息"⟩⟩
theorem rule_c7b050c547da_60 (a b : Evidence) :
    review check_c7b050c547da_60 a b =
      (interpret check_c7b050c547da_60.first.mode .yes, interpret check_c7b050c547da_60.second.mode .yes) ↔
      (a.applies check_c7b050c547da_60.first = .yes ∧ a.occurrence check_c7b050c547da_60.first = .yes) ∧
      (b.applies check_c7b050c547da_60.second = .yes ∧ b.occurrence check_c7b050c547da_60.second = .yes) :=
  review_iff check_c7b050c547da_60 a b
example : tests check_c7b050c547da_60 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十五条（节选）　设区的市和有条件的县（市）、乡镇人民政府，应当将科普场馆和设施建设纳入城乡规划和基本建设计划，对现有科普场馆和设施应当加强维修、改造和利用。
同句分段核对义务与义务
-/
def check_a2780e125de7_15 : Rule :=
  ⟨⟨"设区的市和有条件的县（市）、乡镇人民政府，", .duty, "将科普场馆和设施建设纳入城乡规划和基本建设计划"⟩, ⟨"对现有科普场馆和设施", .duty, "加强维修、改造和利用"⟩⟩
theorem rule_a2780e125de7_15 (a b : Evidence) :
    review check_a2780e125de7_15 a b =
      (interpret check_a2780e125de7_15.first.mode .yes, interpret check_a2780e125de7_15.second.mode .yes) ↔
      (a.applies check_a2780e125de7_15.first = .yes ∧ a.occurrence check_a2780e125de7_15.first = .yes) ∧
      (b.applies check_a2780e125de7_15.second = .yes ∧ b.occurrence check_a2780e125de7_15.second = .yes) :=
  review_iff check_a2780e125de7_15 a b
example : tests check_a2780e125de7_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第九条（节选）　县级以上人民政府应当持续加大财政性科学技术经费投入力度；财政用于科学技术经费的增长幅度，应当高于财政经常性收入的增长幅度。
同句分段核对义务与义务
-/
def check_54b7a84fb807_9 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "持续加大财政性科学技术经费投入力度"⟩, ⟨"财政用于科学技术经费的增长幅度，", .duty, "高于财政经常性收入的增长幅度"⟩⟩
theorem rule_54b7a84fb807_9 (a b : Evidence) :
    review check_54b7a84fb807_9 a b =
      (interpret check_54b7a84fb807_9.first.mode .yes, interpret check_54b7a84fb807_9.second.mode .yes) ↔
      (a.applies check_54b7a84fb807_9.first = .yes ∧ a.occurrence check_54b7a84fb807_9.first = .yes) ∧
      (b.applies check_54b7a84fb807_9.second = .yes ∧ b.occurrence check_54b7a84fb807_9.second = .yes) :=
  review_iff check_54b7a84fb807_9 a b
example : tests check_54b7a84fb807_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十六条（节选）　企业引进人才费用可以列入经营成本，事业单位引进人才费用可以从事业经费中列支。
同句分段核对可选行为与可选行为
-/
def check_54b7a84fb807_36 : Rule :=
  ⟨⟨"企业引进人才费用", .option, "列入经营成本"⟩, ⟨"事业单位引进人才费用", .option, "从事业经费中列支"⟩⟩
theorem rule_54b7a84fb807_36 (a b : Evidence) :
    review check_54b7a84fb807_36 a b =
      (interpret check_54b7a84fb807_36.first.mode .yes, interpret check_54b7a84fb807_36.second.mode .yes) ↔
      (a.applies check_54b7a84fb807_36.first = .yes ∧ a.occurrence check_54b7a84fb807_36.first = .yes) ∧
      (b.applies check_54b7a84fb807_36.second = .yes ∧ b.occurrence check_54b7a84fb807_36.second = .yes) :=
  review_iff check_54b7a84fb807_36 a b
example : tests check_54b7a84fb807_36 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十七条（节选）　科学技术研究开发机构和高等院校科技创新人才可以按照有关规定到企业兼职、挂职或者参与项目合作并取得合法报酬，也可以在职创办企业或者离岗从事创新创业工作。
同句分段核对可选行为与可选行为
-/
def check_54b7a84fb807_37 : Rule :=
  ⟨⟨"科学技术研究开发机构和高等院校科技创新人才", .option, "按照有关规定到企业兼职、挂职或者参与项目合作并取得合法报酬"⟩, ⟨"也", .option, "在职创办企业或者离岗从事创新创业工作"⟩⟩
theorem rule_54b7a84fb807_37 (a b : Evidence) :
    review check_54b7a84fb807_37 a b =
      (interpret check_54b7a84fb807_37.first.mode .yes, interpret check_54b7a84fb807_37.second.mode .yes) ↔
      (a.applies check_54b7a84fb807_37.first = .yes ∧ a.occurrence check_54b7a84fb807_37.first = .yes) ∧
      (b.applies check_54b7a84fb807_37.second = .yes ∧ b.occurrence check_54b7a84fb807_37.second = .yes) :=
  review_iff check_54b7a84fb807_37 a b
example : tests check_54b7a84fb807_37 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十八条（节选）　县级以上人民政府审计机关、财政部门依法进行审计、检查时，发现被审计、检查单位有税收违法行为的，应当责成被审计、检查单位依法履行税收义务，缴纳应当缴纳的税款、滞纳金，同时将处理文书抄送税务机关。
同句分段核对义务与义务
-/
def check_7fee84fa050b_18 : Rule :=
  ⟨⟨"县级以上人民政府审计机关、财政部门依法进行审计、检查时，发现被审计、检查单位有税收违法行为的，", .duty, "责成被审计、检查单位依法履行税收义务"⟩, ⟨"缴纳", .duty, "缴纳的税款、滞纳金，同时将处理文书抄送税务机关"⟩⟩
theorem rule_7fee84fa050b_18 (a b : Evidence) :
    review check_7fee84fa050b_18 a b =
      (interpret check_7fee84fa050b_18.first.mode .yes, interpret check_7fee84fa050b_18.second.mode .yes) ↔
      (a.applies check_7fee84fa050b_18.first = .yes ∧ a.occurrence check_7fee84fa050b_18.first = .yes) ∧
      (b.applies check_7fee84fa050b_18.second = .yes ∧ b.occurrence check_7fee84fa050b_18.second = .yes) :=
  review_iff check_7fee84fa050b_18 a b
example : tests check_7fee84fa050b_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十条（节选）　人民法院拍卖、变卖被执行人财产时，应当协助税务机关依法征缴税款；在进行破产清算时，人民法院发现未结清税款的，应当通知税务机关参加清算。
同句分段核对义务与义务
-/
def check_7fee84fa050b_20 : Rule :=
  ⟨⟨"人民法院拍卖、变卖被执行人财产时，", .duty, "协助税务机关依法征缴税款"⟩, ⟨"在进行破产清算时，人民法院发现未结清税款的，", .duty, "通知税务机关参加清算"⟩⟩
theorem rule_7fee84fa050b_20 (a b : Evidence) :
    review check_7fee84fa050b_20 a b =
      (interpret check_7fee84fa050b_20.first.mode .yes, interpret check_7fee84fa050b_20.second.mode .yes) ↔
      (a.applies check_7fee84fa050b_20.first = .yes ∧ a.occurrence check_7fee84fa050b_20.first = .yes) ∧
      (b.applies check_7fee84fa050b_20.second = .yes ∧ b.occurrence check_7fee84fa050b_20.second = .yes) :=
  review_iff check_7fee84fa050b_20 a b
example : tests check_7fee84fa050b_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十二条（节选）　对病情稳定、就业就学、监护到位、自控力好的患者开展随访管理，应当坚持以不干扰其正常工作、学习和生活为原则，可以采取预约患者到门诊随访或者采用电话等方式随访。
同句分段核对义务与可选行为
-/
def check_84890e31113d_32 : Rule :=
  ⟨⟨"对病情稳定、就业就学、监护到位、自控力好的患者开展随访管理，", .duty, "坚持以不干扰其正常工作、学习和生活为原则"⟩, ⟨"", .option, "采取预约患者到门诊随访或者采用电话等方式随访"⟩⟩
theorem rule_84890e31113d_32 (a b : Evidence) :
    review check_84890e31113d_32 a b =
      (interpret check_84890e31113d_32.first.mode .yes, interpret check_84890e31113d_32.second.mode .yes) ↔
      (a.applies check_84890e31113d_32.first = .yes ∧ a.occurrence check_84890e31113d_32.first = .yes) ∧
      (b.applies check_84890e31113d_32.second = .yes ∧ b.occurrence check_84890e31113d_32.second = .yes) :=
  review_iff check_84890e31113d_32 a b
example : tests check_84890e31113d_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十八条（节选）　严重精神障碍患者监护人的所在单位应当为监护人履行监护职责提供支持和帮助，可以通过实行弹性工时制度、给予必要的陪护时间等方式，为监护人照护患者提供便利。
同句分段核对义务与可选行为
-/
def check_84890e31113d_38 : Rule :=
  ⟨⟨"严重精神障碍患者监护人的所在单位", .duty, "为监护人履行监护职责提供支持和帮助"⟩, ⟨"", .option, "通过实行弹性工时制度、给予必要的陪护时间等方式，为监护人照护患者提供便利"⟩⟩
theorem rule_84890e31113d_38 (a b : Evidence) :
    review check_84890e31113d_38 a b =
      (interpret check_84890e31113d_38.first.mode .yes, interpret check_84890e31113d_38.second.mode .yes) ↔
      (a.applies check_84890e31113d_38.first = .yes ∧ a.occurrence check_84890e31113d_38.first = .yes) ∧
      (b.applies check_84890e31113d_38.second = .yes ∧ b.occurrence check_84890e31113d_38.second = .yes) :=
  review_iff check_84890e31113d_38 a b
example : tests check_84890e31113d_38 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十九条（节选）　任何单位和个人都有依法保护红色资源的义务，有权对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源的行为进行劝阻、投诉、举报，有关部门应当依法及时对投诉或者举报进行处理。
同句分段核对权利与义务
-/
def check_0e52eec342f2_29 : Rule :=
  ⟨⟨"任何单位和个人都有依法保护红色资源的义务，", .right, "对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源的行为进行劝阻、投诉、举报"⟩, ⟨"有关部门", .duty, "依法及时对投诉或者举报进行处理"⟩⟩
theorem rule_0e52eec342f2_29 (a b : Evidence) :
    review check_0e52eec342f2_29 a b =
      (interpret check_0e52eec342f2_29.first.mode .yes, interpret check_0e52eec342f2_29.second.mode .yes) ↔
      (a.applies check_0e52eec342f2_29.first = .yes ∧ a.occurrence check_0e52eec342f2_29.first = .yes) ∧
      (b.applies check_0e52eec342f2_29.second = .yes ∧ b.occurrence check_0e52eec342f2_29.second = .yes) :=
  review_iff check_0e52eec342f2_29 a b
example : tests check_0e52eec342f2_29 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第六条（节选）　各地方、各部门、各单位领导应当遵守国家有关统计法律、法规，不得授意、指使、胁迫统计人员虚报、瞒报、伪造、篡改统计资料。
同句分段核对义务与禁止
-/
def check_a95482820f0a_6 : Rule :=
  ⟨⟨"各地方、各部门、各单位领导", .duty, "遵守国家有关统计法律、法规"⟩, ⟨"", .ban, "授意、指使、胁迫统计人员虚报、瞒报、伪造、篡改统计资料"⟩⟩
theorem rule_a95482820f0a_6 (a b : Evidence) :
    review check_a95482820f0a_6 a b =
      (interpret check_a95482820f0a_6.first.mode .yes, interpret check_a95482820f0a_6.second.mode .yes) ↔
      (a.applies check_a95482820f0a_6.first = .yes ∧ a.occurrence check_a95482820f0a_6.first = .yes) ∧
      (b.applies check_a95482820f0a_6.second = .yes ∧ b.occurrence check_a95482820f0a_6.second = .yes) :=
  review_iff check_a95482820f0a_6 a b
example : tests check_a95482820f0a_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十二条（节选）　企业、事业单位、社会团体和其他组织及公民个人可以依法单独举办或者联合举办职业学校、职业培训机构，也可以与职业学校、职业培训机构合作实施职业教育。
同句分段核对可选行为与可选行为
-/
def check_389391b7d573_12 : Rule :=
  ⟨⟨"企业、事业单位、社会团体和其他组织及公民个人", .option, "依法单独举办或者联合举办职业学校、职业培训机构"⟩, ⟨"也", .option, "与职业学校、职业培训机构合作实施职业教育"⟩⟩
theorem rule_389391b7d573_12 (a b : Evidence) :
    review check_389391b7d573_12 a b =
      (interpret check_389391b7d573_12.first.mode .yes, interpret check_389391b7d573_12.second.mode .yes) ↔
      (a.applies check_389391b7d573_12.first = .yes ∧ a.occurrence check_389391b7d573_12.first = .yes) ∧
      (b.applies check_389391b7d573_12.second = .yes ∧ b.occurrence check_389391b7d573_12.second = .yes) :=
  review_iff check_389391b7d573_12 a b
example : tests check_389391b7d573_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十八条（节选）　职业学校、职业培训机构的举办经费、财政拨款、学费收入、社会资助和捐赠等应当用于职业教育，任何组织和个人不得挪用、克扣。
同句分段核对义务与禁止
-/
def check_389391b7d573_28 : Rule :=
  ⟨⟨"职业学校、职业培训机构的举办经费、财政拨款、学费收入、社会资助和捐赠等", .duty, "用于职业教育"⟩, ⟨"任何组织和个人", .ban, "挪用、克扣"⟩⟩
theorem rule_389391b7d573_28 (a b : Evidence) :
    review check_389391b7d573_28 a b =
      (interpret check_389391b7d573_28.first.mode .yes, interpret check_389391b7d573_28.second.mode .yes) ↔
      (a.applies check_389391b7d573_28.first = .yes ∧ a.occurrence check_389391b7d573_28.first = .yes) ∧
      (b.applies check_389391b7d573_28.second = .yes ∧ b.occurrence check_389391b7d573_28.second = .yes) :=
  review_iff check_389391b7d573_28 a b
example : tests check_389391b7d573_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十一条（节选）　职业学校、职业培训机构应当建立教师定期到企业、事业单位实践的制度，企业、事业单位应当为教师的实践提供条件和方便。
同句分段核对义务与义务
-/
def check_389391b7d573_31 : Rule :=
  ⟨⟨"职业学校、职业培训机构", .duty, "建立教师定期到企业、事业单位实践的制度"⟩, ⟨"企业、事业单位", .duty, "为教师的实践提供条件和方便"⟩⟩
theorem rule_389391b7d573_31 (a b : Evidence) :
    review check_389391b7d573_31 a b =
      (interpret check_389391b7d573_31.first.mode .yes, interpret check_389391b7d573_31.second.mode .yes) ↔
      (a.applies check_389391b7d573_31.first = .yes ∧ a.occurrence check_389391b7d573_31.first = .yes) ∧
      (b.applies check_389391b7d573_31.second = .yes ∧ b.occurrence check_389391b7d573_31.second = .yes) :=
  review_iff check_389391b7d573_31 a b
example : tests check_389391b7d573_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十条（节选）　建设单位申请航道通航条件影响评价审核的，有审核权的交通运输主管部门在受理审核申请之日起二十个工作日内，对符合航道规划、国家规定的通航标准和技术要求的，应当作出通过的审核意见；对不符合航道规划、国家规定的通航标准和技术要求的，应当作出不予通过的审核意见并同时出具书面修改意见。
同句分段核对义务与义务
-/
def check_d04208e346a6_20 : Rule :=
  ⟨⟨"建设单位申请航道通航条件影响评价审核的，有审核权的交通运输主管部门在受理审核申请之日起二十个工作日内，对符合航道规划、国家规定的通航标准和技术要求的，", .duty, "作出通过的审核意见"⟩, ⟨"对不符合航道规划、国家规定的通航标准和技术要求的，", .duty, "作出不予通过的审核意见并同时出具书面修改意见"⟩⟩
theorem rule_d04208e346a6_20 (a b : Evidence) :
    review check_d04208e346a6_20 a b =
      (interpret check_d04208e346a6_20.first.mode .yes, interpret check_d04208e346a6_20.second.mode .yes) ↔
      (a.applies check_d04208e346a6_20.first = .yes ∧ a.occurrence check_d04208e346a6_20.first = .yes) ∧
      (b.applies check_d04208e346a6_20.second = .yes ∧ b.occurrence check_d04208e346a6_20.second = .yes) :=
  review_iff check_d04208e346a6_20 a b
example : tests check_d04208e346a6_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十一条（节选）　作品的复制单位接受复制业务时，不得擅自加制复制品；不得将委托印制的纸型、胶片、图片、母盘（带）等转让或者租借给他人使用。
同句分段核对禁止与禁止
-/
def check_efda952372af_11 : Rule :=
  ⟨⟨"作品的复制单位接受复制业务时，", .ban, "擅自加制复制品"⟩, ⟨"", .ban, "将委托印制的纸型、胶片、图片、母盘（带）等转让或者租借给他人使用"⟩⟩
theorem rule_efda952372af_11 (a b : Evidence) :
    review check_efda952372af_11 a b =
      (interpret check_efda952372af_11.first.mode .yes, interpret check_efda952372af_11.second.mode .yes) ↔
      (a.applies check_efda952372af_11.first = .yes ∧ a.occurrence check_efda952372af_11.first = .yes) ∧
      (b.applies check_efda952372af_11.second = .yes ∧ b.occurrence check_efda952372af_11.second = .yes) :=
  review_iff check_efda952372af_11 a b
example : tests check_efda952372af_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十六条（节选）　行政事业性收费收入应当依照国务院及其财政部门有关规定纳入预算管理或者财政专户管理，不得隐瞒、截留、坐支、转移或者私分。
同句分段核对义务与禁止
-/
def check_78251c3ff5b0_16 : Rule :=
  ⟨⟨"行政事业性收费收入", .duty, "依照国务院及其财政部门有关规定纳入预算管理或者财政专户管理"⟩, ⟨"", .ban, "隐瞒、截留、坐支、转移或者私分"⟩⟩
theorem rule_78251c3ff5b0_16 (a b : Evidence) :
    review check_78251c3ff5b0_16 a b =
      (interpret check_78251c3ff5b0_16.first.mode .yes, interpret check_78251c3ff5b0_16.second.mode .yes) ↔
      (a.applies check_78251c3ff5b0_16.first = .yes ∧ a.occurrence check_78251c3ff5b0_16.first = .yes) ∧
      (b.applies check_78251c3ff5b0_16.second = .yes ∧ b.occurrence check_78251c3ff5b0_16.second = .yes) :=
  review_iff check_78251c3ff5b0_16 a b
example : tests check_78251c3ff5b0_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十八条（节选）　经营者经销的按计量单位结算的商品量或者提供的计时服务量的实际值与结算值应当相符，其计量偏差必须符合国家和自治区有关规定。
同句分段核对义务与义务
-/
def check_0e9ac936dafa_18 : Rule :=
  ⟨⟨"经营者经销的按计量单位结算的商品量或者提供的计时服务量的实际值与结算值", .duty, "相符"⟩, ⟨"其计量偏差", .duty, "符合国家和自治区有关规定"⟩⟩
theorem rule_0e9ac936dafa_18 (a b : Evidence) :
    review check_0e9ac936dafa_18 a b =
      (interpret check_0e9ac936dafa_18.first.mode .yes, interpret check_0e9ac936dafa_18.second.mode .yes) ↔
      (a.applies check_0e9ac936dafa_18.first = .yes ∧ a.occurrence check_0e9ac936dafa_18.first = .yes) ∧
      (b.applies check_0e9ac936dafa_18.second = .yes ∧ b.occurrence check_0e9ac936dafa_18.second = .yes) :=
  review_iff check_0e9ac936dafa_18 a b
example : tests check_0e9ac936dafa_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十条（节选）　生产、销售定量包装的商品，经营者必须在包装物的显著位置标明内装商品的净含量，其计量偏差必须符合国家和自治区有关规定。
同句分段核对义务与义务
-/
def check_0e9ac936dafa_20 : Rule :=
  ⟨⟨"生产、销售定量包装的商品，经营者", .duty, "在包装物的显著位置标明内装商品的净含量"⟩, ⟨"其计量偏差", .duty, "符合国家和自治区有关规定"⟩⟩
theorem rule_0e9ac936dafa_20 (a b : Evidence) :
    review check_0e9ac936dafa_20 a b =
      (interpret check_0e9ac936dafa_20.first.mode .yes, interpret check_0e9ac936dafa_20.second.mode .yes) ↔
      (a.applies check_0e9ac936dafa_20.first = .yes ∧ a.occurrence check_0e9ac936dafa_20.first = .yes) ∧
      (b.applies check_0e9ac936dafa_20.second = .yes ∧ b.occurrence check_0e9ac936dafa_20.second = .yes) :=
  review_iff check_0e9ac936dafa_20 a b
example : tests check_0e9ac936dafa_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第八条（节选）　上级财政部门可以对下级财政部门管辖的监督事项实施财政监督，可以将其管辖的监督事项委托下级财政部门实施财政监督。
同句分段核对可选行为与可选行为
-/
def check_39c6fad0c7ba_8 : Rule :=
  ⟨⟨"上级财政部门", .option, "对下级财政部门管辖的监督事项实施财政监督"⟩, ⟨"", .option, "将其管辖的监督事项委托下级财政部门实施财政监督"⟩⟩
theorem rule_39c6fad0c7ba_8 (a b : Evidence) :
    review check_39c6fad0c7ba_8 a b =
      (interpret check_39c6fad0c7ba_8.first.mode .yes, interpret check_39c6fad0c7ba_8.second.mode .yes) ↔
      (a.applies check_39c6fad0c7ba_8.first = .yes ∧ a.occurrence check_39c6fad0c7ba_8.first = .yes) ∧
      (b.applies check_39c6fad0c7ba_8.second = .yes ∧ b.occurrence check_39c6fad0c7ba_8.second = .yes) :=
  review_iff check_39c6fad0c7ba_8 a b
example : tests check_39c6fad0c7ba_8 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第五条（节选）　下级物价主管部门不宜受理或者受理有困难的案件，可以报请上级物价主管部门进行估价；上级物价主管部门也可以把它负责估价的案件交给下级物价主管部门进行估价。
同句分段核对可选行为与可选行为
-/
def check_fb53560c8771_5 : Rule :=
  ⟨⟨"下级物价主管部门不宜受理或者受理有困难的案件，", .option, "报请上级物价主管部门进行估价"⟩, ⟨"上级物价主管部门也", .option, "把它负责估价的案件交给下级物价主管部门进行估价"⟩⟩
theorem rule_fb53560c8771_5 (a b : Evidence) :
    review check_fb53560c8771_5 a b =
      (interpret check_fb53560c8771_5.first.mode .yes, interpret check_fb53560c8771_5.second.mode .yes) ↔
      (a.applies check_fb53560c8771_5.first = .yes ∧ a.occurrence check_fb53560c8771_5.first = .yes) ∧
      (b.applies check_fb53560c8771_5.second = .yes ∧ b.occurrence check_fb53560c8771_5.second = .yes) :=
  review_iff check_fb53560c8771_5 a b
example : tests check_fb53560c8771_5 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十六条（节选）　机动车车身两侧的车窗和前后风窗玻璃，不得粘贴、喷涂妨碍驾驶视线的文字和图案，不得粘贴镜面反光遮阳膜。
同句分段核对禁止与禁止
-/
def check_2ae4e0e4396f_16 : Rule :=
  ⟨⟨"机动车车身两侧的车窗和前后风窗玻璃，", .ban, "粘贴、喷涂妨碍驾驶视线的文字和图案"⟩, ⟨"", .ban, "粘贴镜面反光遮阳膜"⟩⟩
theorem rule_2ae4e0e4396f_16 (a b : Evidence) :
    review check_2ae4e0e4396f_16 a b =
      (interpret check_2ae4e0e4396f_16.first.mode .yes, interpret check_2ae4e0e4396f_16.second.mode .yes) ↔
      (a.applies check_2ae4e0e4396f_16.first = .yes ∧ a.occurrence check_2ae4e0e4396f_16.first = .yes) ∧
      (b.applies check_2ae4e0e4396f_16.second = .yes ∧ b.occurrence check_2ae4e0e4396f_16.second = .yes) :=
  review_iff check_2ae4e0e4396f_16 a b
example : tests check_2ae4e0e4396f_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十条（节选）　拖拉机、低速载货汽车、三轮汽车、轮式专用机械车等低速机动车以及城市公共汽车，应当在慢速车道行驶，摩托车应当在最右侧机动车道行驶。
同句分段核对义务与义务
-/
def check_2ae4e0e4396f_30 : Rule :=
  ⟨⟨"拖拉机、低速载货汽车、三轮汽车、轮式专用机械车等低速机动车以及城市公共汽车，", .duty, "在慢速车道行驶"⟩, ⟨"摩托车", .duty, "在最右侧机动车道行驶"⟩⟩
theorem rule_2ae4e0e4396f_30 (a b : Evidence) :
    review check_2ae4e0e4396f_30 a b =
      (interpret check_2ae4e0e4396f_30.first.mode .yes, interpret check_2ae4e0e4396f_30.second.mode .yes) ↔
      (a.applies check_2ae4e0e4396f_30.first = .yes ∧ a.occurrence check_2ae4e0e4396f_30.first = .yes) ∧
      (b.applies check_2ae4e0e4396f_30.second = .yes ∧ b.occurrence check_2ae4e0e4396f_30.second = .yes) :=
  review_iff check_2ae4e0e4396f_30 a b
example : tests check_2ae4e0e4396f_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十五条（节选）　公共汽车进入站点时应当在站点一侧依次靠边停车；暂时不能进入站点的，应当在靠站点一侧机动车道内依次等候进站。
同句分段核对义务与义务
-/
def check_2ae4e0e4396f_35 : Rule :=
  ⟨⟨"公共汽车进入站点时", .duty, "在站点一侧依次靠边停车"⟩, ⟨"暂时不能进入站点的，", .duty, "在靠站点一侧机动车道内依次等候进站"⟩⟩
theorem rule_2ae4e0e4396f_35 (a b : Evidence) :
    review check_2ae4e0e4396f_35 a b =
      (interpret check_2ae4e0e4396f_35.first.mode .yes, interpret check_2ae4e0e4396f_35.second.mode .yes) ↔
      (a.applies check_2ae4e0e4396f_35.first = .yes ∧ a.occurrence check_2ae4e0e4396f_35.first = .yes) ∧
      (b.applies check_2ae4e0e4396f_35.second = .yes ∧ b.occurrence check_2ae4e0e4396f_35.second = .yes) :=
  review_iff check_2ae4e0e4396f_35 a b
example : tests check_2ae4e0e4396f_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十九条（节选）　驾驶非机动车不得在车行道上停车滞留，交通阻塞时不得在机动车之间穿行。
同句分段核对禁止与禁止
-/
def check_2ae4e0e4396f_39 : Rule :=
  ⟨⟨"驾驶非机动车", .ban, "在车行道上停车滞留"⟩, ⟨"交通阻塞时", .ban, "在机动车之间穿行"⟩⟩
theorem rule_2ae4e0e4396f_39 (a b : Evidence) :
    review check_2ae4e0e4396f_39 a b =
      (interpret check_2ae4e0e4396f_39.first.mode .yes, interpret check_2ae4e0e4396f_39.second.mode .yes) ↔
      (a.applies check_2ae4e0e4396f_39.first = .yes ∧ a.occurrence check_2ae4e0e4396f_39.first = .yes) ∧
      (b.applies check_2ae4e0e4396f_39.second = .yes ∧ b.occurrence check_2ae4e0e4396f_39.second = .yes) :=
  review_iff check_2ae4e0e4396f_39 a b
example : tests check_2ae4e0e4396f_39 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十二条（节选）　自行车、电动自行车可以搭载一人；在城市道路上驾驶时只可搭载一名十二周岁以下儿童，搭载六周岁以下儿童应当使用固定座椅。
同句分段核对可选行为与义务
-/
def check_2ae4e0e4396f_42 : Rule :=
  ⟨⟨"自行车、电动自行车", .option, "搭载一人"⟩, ⟨"在城市道路上驾驶时只可搭载一名十二周岁以下儿童，搭载六周岁以下儿童", .duty, "使用固定座椅"⟩⟩
theorem rule_2ae4e0e4396f_42 (a b : Evidence) :
    review check_2ae4e0e4396f_42 a b =
      (interpret check_2ae4e0e4396f_42.first.mode .yes, interpret check_2ae4e0e4396f_42.second.mode .yes) ↔
      (a.applies check_2ae4e0e4396f_42.first = .yes ∧ a.occurrence check_2ae4e0e4396f_42.first = .yes) ∧
      (b.applies check_2ae4e0e4396f_42.second = .yes ∧ b.occurrence check_2ae4e0e4396f_42.second = .yes) :=
  review_iff check_2ae4e0e4396f_42 a b
example : tests check_2ae4e0e4396f_42 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十二条（节选）　机关、团体、学校、企业事业等单位和其他组织以及住宅小区的物业服务企业应当在地面层便于投递的地方设置邮件收发室，并为邮政企业、快递企业投递邮件、快件的车辆提供通行和临时停放的便利，不得收取任何费用。
同句分段核对义务与禁止
-/
def check_395b168e7eb3_12 : Rule :=
  ⟨⟨"机关、团体、学校、企业事业等单位和其他组织以及住宅小区的物业服务企业", .duty, "在地面层便于投递的地方设置邮件收发室，并为邮政企业、快递企业投递邮件、快件的车辆提供通行和临时停放的便利"⟩, ⟨"", .ban, "收取任何费用"⟩⟩
theorem rule_395b168e7eb3_12 (a b : Evidence) :
    review check_395b168e7eb3_12 a b =
      (interpret check_395b168e7eb3_12.first.mode .yes, interpret check_395b168e7eb3_12.second.mode .yes) ↔
      (a.applies check_395b168e7eb3_12.first = .yes ∧ a.occurrence check_395b168e7eb3_12.first = .yes) ∧
      (b.applies check_395b168e7eb3_12.second = .yes ∧ b.occurrence check_395b168e7eb3_12.second = .yes) :=
  review_iff check_395b168e7eb3_12 a b
example : tests check_395b168e7eb3_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十四条（节选）　快递服务组织应当依法取得快递业务经营许可；提供快递服务应当符合快递服务国家标准，公开服务承诺。
同句分段核对义务与义务
-/
def check_395b168e7eb3_24 : Rule :=
  ⟨⟨"快递服务组织", .duty, "依法取得快递业务经营许可"⟩, ⟨"提供快递服务", .duty, "符合快递服务国家标准，公开服务承诺"⟩⟩
theorem rule_395b168e7eb3_24 (a b : Evidence) :
    review check_395b168e7eb3_24 a b =
      (interpret check_395b168e7eb3_24.first.mode .yes, interpret check_395b168e7eb3_24.second.mode .yes) ↔
      (a.applies check_395b168e7eb3_24.first = .yes ∧ a.occurrence check_395b168e7eb3_24.first = .yes) ∧
      (b.applies check_395b168e7eb3_24.second = .yes ∧ b.occurrence check_395b168e7eb3_24.second = .yes) :=
  review_iff check_395b168e7eb3_24 a b
example : tests check_395b168e7eb3_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十九条（节选）　任何单位和个人不得违法生产、销售已经实行监制的邮政用品用具，不得伪造、冒用他人的邮政用品用具生产监制证书。
同句分段核对禁止与禁止
-/
def check_395b168e7eb3_39 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "违法生产、销售已经实行监制的邮政用品用具"⟩, ⟨"", .ban, "伪造、冒用他人的邮政用品用具生产监制证书"⟩⟩
theorem rule_395b168e7eb3_39 (a b : Evidence) :
    review check_395b168e7eb3_39 a b =
      (interpret check_395b168e7eb3_39.first.mode .yes, interpret check_395b168e7eb3_39.second.mode .yes) ↔
      (a.applies check_395b168e7eb3_39.first = .yes ∧ a.occurrence check_395b168e7eb3_39.first = .yes) ∧
      (b.applies check_395b168e7eb3_39.second = .yes ∧ b.occurrence check_395b168e7eb3_39.second = .yes) :=
  review_iff check_395b168e7eb3_39 a b
example : tests check_395b168e7eb3_39 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十条（节选）　县级以上人民政府教育主管部门应当将铁路安全知识作为中小学校安全教育的内容，中小学校应当加强对中小学生的日常铁路安全知识教育，提高中小学生的铁路安全意识。
同句分段核对义务与义务
-/
def check_2defe9659d0d_20 : Rule :=
  ⟨⟨"县级以上人民政府教育主管部门", .duty, "将铁路安全知识作为中小学校安全教育的内容"⟩, ⟨"中小学校", .duty, "加强对中小学生的日常铁路安全知识教育，提高中小学生的铁路安全意识"⟩⟩
theorem rule_2defe9659d0d_20 (a b : Evidence) :
    review check_2defe9659d0d_20 a b =
      (interpret check_2defe9659d0d_20.first.mode .yes, interpret check_2defe9659d0d_20.second.mode .yes) ↔
      (a.applies check_2defe9659d0d_20.first = .yes ∧ a.occurrence check_2defe9659d0d_20.first = .yes) ∧
      (b.applies check_2defe9659d0d_20.second = .yes ∧ b.occurrence check_2defe9659d0d_20.second = .yes) :=
  review_iff check_2defe9659d0d_20 a b
example : tests check_2defe9659d0d_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第九条（节选）　乡镇人民政府和街道办事处应当指定防震减灾助理员，村（居）民委员会应当指定防震减灾联络员。
同句分段核对义务与义务
-/
def check_1bc0869c33b6_9 : Rule :=
  ⟨⟨"乡镇人民政府和街道办事处", .duty, "指定防震减灾助理员"⟩, ⟨"村（居）民委员会", .duty, "指定防震减灾联络员"⟩⟩
theorem rule_1bc0869c33b6_9 (a b : Evidence) :
    review check_1bc0869c33b6_9 a b =
      (interpret check_1bc0869c33b6_9.first.mode .yes, interpret check_1bc0869c33b6_9.second.mode .yes) ↔
      (a.applies check_1bc0869c33b6_9.first = .yes ∧ a.occurrence check_1bc0869c33b6_9.first = .yes) ∧
      (b.applies check_1bc0869c33b6_9.second = .yes ∧ b.occurrence check_1bc0869c33b6_9.second = .yes) :=
  review_iff check_1bc0869c33b6_9 a b
example : tests check_1bc0869c33b6_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十一条（节选）　任何单位和个人不得向社会散布地震预测意见、地震预报意见及其评审结果，不得制造、散布地震虚假信息。
同句分段核对禁止与禁止
-/
def check_1bc0869c33b6_21 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "向社会散布地震预测意见、地震预报意见及其评审结果"⟩, ⟨"", .ban, "制造、散布地震虚假信息"⟩⟩
theorem rule_1bc0869c33b6_21 (a b : Evidence) :
    review check_1bc0869c33b6_21 a b =
      (interpret check_1bc0869c33b6_21.first.mode .yes, interpret check_1bc0869c33b6_21.second.mode .yes) ↔
      (a.applies check_1bc0869c33b6_21.first = .yes ∧ a.occurrence check_1bc0869c33b6_21.first = .yes) ∧
      (b.applies check_1bc0869c33b6_21.second = .yes ∧ b.occurrence check_1bc0869c33b6_21.second = .yes) :=
  review_iff check_1bc0869c33b6_21 a b
example : tests check_1bc0869c33b6_21 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十六条（节选）　恢复重建规划方案在报批前，应当广泛征求有关部门和社会公众的意见，必要时应当召开听证会。
同句分段核对义务与义务
-/
def check_1bc0869c33b6_46 : Rule :=
  ⟨⟨"恢复重建规划方案在报批前，", .duty, "广泛征求有关部门和社会公众的意见"⟩, ⟨"必要时", .duty, "召开听证会"⟩⟩
theorem rule_1bc0869c33b6_46 (a b : Evidence) :
    review check_1bc0869c33b6_46 a b =
      (interpret check_1bc0869c33b6_46.first.mode .yes, interpret check_1bc0869c33b6_46.second.mode .yes) ↔
      (a.applies check_1bc0869c33b6_46.first = .yes ∧ a.occurrence check_1bc0869c33b6_46.first = .yes) ∧
      (b.applies check_1bc0869c33b6_46.second = .yes ∧ b.occurrence check_1bc0869c33b6_46.second = .yes) :=
  review_iff check_1bc0869c33b6_46 a b
example : tests check_1bc0869c33b6_46 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十三条（节选）　对在预算联网监督以及其他日常监督工作中发现的问题，县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会等工作机构应当依照法定程序向本级人民政府有关部门通报情况，也可以按照程序要求其了解核实。
同句分段核对义务与可选行为
-/
def check_716111822760_13 : Rule :=
  ⟨⟨"对在预算联网监督以及其他日常监督工作中发现的问题，县级以上人民代表大会财政经济委员会、常务委员会预算工作委员会等工作机构", .duty, "依照法定程序向本级人民政府有关部门通报情况"⟩, ⟨"也", .option, "按照程序要求其了解核实"⟩⟩
theorem rule_716111822760_13 (a b : Evidence) :
    review check_716111822760_13 a b =
      (interpret check_716111822760_13.first.mode .yes, interpret check_716111822760_13.second.mode .yes) ↔
      (a.applies check_716111822760_13.first = .yes ∧ a.occurrence check_716111822760_13.first = .yes) ∧
      (b.applies check_716111822760_13.second = .yes ∧ b.occurrence check_716111822760_13.second = .yes) :=
  review_iff check_716111822760_13 a b
example : tests check_716111822760_13 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十四条（节选）　各级预算经本级人民代表大会批准后，本级人民政府财政部门应当依法批复本级各部门预算，各部门应当依法批复所属各单位预算。
同句分段核对义务与义务
-/
def check_716111822760_24 : Rule :=
  ⟨⟨"各级预算经本级人民代表大会批准后，本级人民政府财政部门", .duty, "依法批复本级各部门预算"⟩, ⟨"各部门", .duty, "依法批复所属各单位预算"⟩⟩
theorem rule_716111822760_24 (a b : Evidence) :
    review check_716111822760_24 a b =
      (interpret check_716111822760_24.first.mode .yes, interpret check_716111822760_24.second.mode .yes) ↔
      (a.applies check_716111822760_24.first = .yes ∧ a.occurrence check_716111822760_24.first = .yes) ∧
      (b.applies check_716111822760_24.second = .yes ∧ b.occurrence check_716111822760_24.second = .yes) :=
  review_iff check_716111822760_24 a b
example : tests check_716111822760_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十二条（节选）　检查时，不得妨碍用户的正常生产生活秩序；进入公民住宅进行检查的，还应当征得公民的同意。
同句分段核对禁止与义务
-/
def check_e38e2c5daf31_12 : Rule :=
  ⟨⟨"检查时，", .ban, "妨碍用户的正常生产生活秩序"⟩, ⟨"进入公民住宅进行检查的，还", .duty, "征得公民的同意"⟩⟩
theorem rule_e38e2c5daf31_12 (a b : Evidence) :
    review check_e38e2c5daf31_12 a b =
      (interpret check_e38e2c5daf31_12.first.mode .yes, interpret check_e38e2c5daf31_12.second.mode .yes) ↔
      (a.applies check_e38e2c5daf31_12.first = .yes ∧ a.occurrence check_e38e2c5daf31_12.first = .yes) ∧
      (b.applies check_e38e2c5daf31_12.second = .yes ∧ b.occurrence check_e38e2c5daf31_12.second = .yes) :=
  review_iff check_e38e2c5daf31_12 a b
example : tests check_e38e2c5daf31_12 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十条（节选）　设立风景名胜区，非经法定程序不得改变风景名胜区内土地、地面建筑物、附着物及其他资产的权属关系，不得改变风景名胜区内机关、企业、事业单位及其他组织的隶属关系。
同句分段核对禁止与禁止
-/
def check_ad85c9b891b0_10 : Rule :=
  ⟨⟨"设立风景名胜区，非经法定程序", .ban, "改变风景名胜区内土地、地面建筑物、附着物及其他资产的权属关系"⟩, ⟨"", .ban, "改变风景名胜区内机关、企业、事业单位及其他组织的隶属关系"⟩⟩
theorem rule_ad85c9b891b0_10 (a b : Evidence) :
    review check_ad85c9b891b0_10 a b =
      (interpret check_ad85c9b891b0_10.first.mode .yes, interpret check_ad85c9b891b0_10.second.mode .yes) ↔
      (a.applies check_ad85c9b891b0_10.first = .yes ∧ a.occurrence check_ad85c9b891b0_10.first = .yes) ∧
      (b.applies check_ad85c9b891b0_10.second = .yes ∧ b.occurrence check_ad85c9b891b0_10.second = .yes) :=
  review_iff check_ad85c9b891b0_10 a b
example : tests check_ad85c9b891b0_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十条（节选）　任何单位和个人不得破坏风景名胜区及其外围保护地带的植被及砍伐风景林木；因景区建设、林木更新、景观和安全需要砍伐的，应当依照有关法律、法规的规定报有关部门办理批准手续后始得进行。
同句分段核对禁止与义务
-/
def check_ad85c9b891b0_30 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "破坏风景名胜区及其外围保护地带的植被及砍伐风景林木"⟩, ⟨"因景区建设、林木更新、景观和安全需要砍伐的，", .duty, "依照有关法律、法规的规定报有关部门办理批准手续后始得进行"⟩⟩
theorem rule_ad85c9b891b0_30 (a b : Evidence) :
    review check_ad85c9b891b0_30 a b =
      (interpret check_ad85c9b891b0_30.first.mode .yes, interpret check_ad85c9b891b0_30.second.mode .yes) ↔
      (a.applies check_ad85c9b891b0_30.first = .yes ∧ a.occurrence check_ad85c9b891b0_30.first = .yes) ∧
      (b.applies check_ad85c9b891b0_30.second = .yes ∧ b.occurrence check_ad85c9b891b0_30.second = .yes) :=
  review_iff check_ad85c9b891b0_30 a b
example : tests check_ad85c9b891b0_30 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第七条（节选）　经依法批准的高速公路规划，不得擅自变更或者调整；确需变更或者调整的，应当按照原编制程序报批。
同句分段核对禁止与义务
-/
def check_a940fc36abe8_7 : Rule :=
  ⟨⟨"经依法批准的高速公路规划，", .ban, "擅自变更或者调整"⟩, ⟨"确需变更或者调整的，", .duty, "按照原编制程序报批"⟩⟩
theorem rule_a940fc36abe8_7 (a b : Evidence) :
    review check_a940fc36abe8_7 a b =
      (interpret check_a940fc36abe8_7.first.mode .yes, interpret check_a940fc36abe8_7.second.mode .yes) ↔
      (a.applies check_a940fc36abe8_7.first = .yes ∧ a.occurrence check_a940fc36abe8_7.first = .yes) ∧
      (b.applies check_a940fc36abe8_7.second = .yes ∧ b.occurrence check_a940fc36abe8_7.second = .yes) :=
  review_iff check_a940fc36abe8_7 a b
example : tests check_a940fc36abe8_7 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十一条（节选）　高速公路建设期间，高速公路建设单位应当避免损坏其他道路、设施；确实无法避免的，应当按照不低于其他道路、设施原有的技术标准予以恢复功能或者给予相应的经济补偿。
同句分段核对义务与义务
-/
def check_a940fc36abe8_11 : Rule :=
  ⟨⟨"高速公路建设期间，高速公路建设单位", .duty, "避免损坏其他道路、设施"⟩, ⟨"确实无法避免的，", .duty, "按照不低于其他道路、设施原有的技术标准予以恢复功能或者给予相应的经济补偿"⟩⟩
theorem rule_a940fc36abe8_11 (a b : Evidence) :
    review check_a940fc36abe8_11 a b =
      (interpret check_a940fc36abe8_11.first.mode .yes, interpret check_a940fc36abe8_11.second.mode .yes) ↔
      (a.applies check_a940fc36abe8_11.first = .yes ∧ a.occurrence check_a940fc36abe8_11.first = .yes) ∧
      (b.applies check_a940fc36abe8_11.second = .yes ∧ b.occurrence check_a940fc36abe8_11.second = .yes) :=
  review_iff check_a940fc36abe8_11 a b
example : tests check_a940fc36abe8_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
