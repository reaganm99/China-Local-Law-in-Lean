import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三条（节选）　本条例所称宜兴陶瓷，是指宜兴市行政区域内生产制造的以紫砂陶为特色代表，包括均陶、青瓷、美彩陶、精陶等在内的艺术陶瓷，以及日用陶瓷、建筑陶瓷、卫生陶瓷和工业陶瓷等各类陶瓷制品及其制作技艺。
本法规术语与完整定义的双向比对
-/
def check_31fb58e69907_3 : Rule :=
  ⟨"宜兴陶瓷", "宜兴市行政区域内生产制造的以紫砂陶为特色代表，包括均陶、青瓷、美彩陶、精陶等在内的艺术陶瓷，以及日用陶瓷、建筑陶瓷、卫生陶瓷和工业陶瓷等各类陶瓷制品及其制作技艺"⟩
theorem rule_31fb58e69907_3 (e : Review) :
    assess check_31fb58e69907_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_31fb58e69907_3.term = .yes ∧
      ((e.description check_31fb58e69907_3.meaning = .yes ∧ e.usage check_31fb58e69907_3.term = .no) ∨
       (e.description check_31fb58e69907_3.meaning = .no ∧ e.usage check_31fb58e69907_3.term = .yes)) :=
  conflict_iff check_31fb58e69907_3 e
example : tests check_31fb58e69907_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三条（节选）　本条例所称公共文化服务，是指由地方各级人民政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、公共文化产品、公共文化活动、公共文化项目以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_17f09cc88a5e_3 : Rule :=
  ⟨"公共文化服务", "由地方各级人民政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、公共文化产品、公共文化活动、公共文化项目以及其他相关服务"⟩
theorem rule_17f09cc88a5e_3 (e : Review) :
    assess check_17f09cc88a5e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17f09cc88a5e_3.term = .yes ∧
      ((e.description check_17f09cc88a5e_3.meaning = .yes ∧ e.usage check_17f09cc88a5e_3.term = .no) ∨
       (e.description check_17f09cc88a5e_3.meaning = .no ∧ e.usage check_17f09cc88a5e_3.term = .yes)) :=
  conflict_iff check_17f09cc88a5e_3 e
example : tests check_17f09cc88a5e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第二十一条（节选）　本条例所称公共文化设施，是指用于提供公共文化服务的公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、展览馆、体育场、工人文化宫、青少年宫、妇女儿童活动中心，乡镇和街道综合文化站、村和社区综合文化服务中心（含农家书屋），广播电视播出传输覆盖设施、公共数字文化服务点以及其他建筑物、场地和设备。
本法规术语与完整定义的双向比对
-/
def check_17f09cc88a5e_21 : Rule :=
  ⟨"公共文化设施", "用于提供公共文化服务的公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、展览馆、体育场、工人文化宫、青少年宫、妇女儿童活动中心，乡镇和街道综合文化站、村和社区综合文化服务中心（含农家书屋），广播电视播出传输覆盖设施、公共数字文化服务点以及其他建筑物、场地和设备"⟩
theorem rule_17f09cc88a5e_21 (e : Review) :
    assess check_17f09cc88a5e_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17f09cc88a5e_21.term = .yes ∧
      ((e.description check_17f09cc88a5e_21.meaning = .yes ∧ e.usage check_17f09cc88a5e_21.term = .no) ∨
       (e.description check_17f09cc88a5e_21.meaning = .no ∧ e.usage check_17f09cc88a5e_21.term = .yes)) :=
  conflict_iff check_17f09cc88a5e_21 e
example : tests check_17f09cc88a5e_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_6b293e4f4efd_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_6b293e4f4efd_2 (e : Review) :
    assess check_6b293e4f4efd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b293e4f4efd_2.term = .yes ∧
      ((e.description check_6b293e4f4efd_2.meaning = .yes ∧ e.usage check_6b293e4f4efd_2.term = .no) ∨
       (e.description check_6b293e4f4efd_2.meaning = .no ∧ e.usage check_6b293e4f4efd_2.term = .yes)) :=
  conflict_iff check_6b293e4f4efd_2 e
example : tests check_6b293e4f4efd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第二条（节选）　本条例所称学生，是指在依法举办的小学、初级中学、高级中学、中等职业学校和高等学校全日制就读的受教育者。
本法规术语与完整定义的双向比对
-/
def check_13606added3b_2 : Rule :=
  ⟨"学生", "在依法举办的小学、初级中学、高级中学、中等职业学校和高等学校全日制就读的受教育者"⟩
theorem rule_13606added3b_2 (e : Review) :
    assess check_13606added3b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_13606added3b_2.term = .yes ∧
      ((e.description check_13606added3b_2.meaning = .yes ∧ e.usage check_13606added3b_2.term = .no) ∨
       (e.description check_13606added3b_2.meaning = .no ∧ e.usage check_13606added3b_2.term = .yes)) :=
  conflict_iff check_13606added3b_2 e
example : tests check_13606added3b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三条（节选）　本条例所称家庭教育，是指父母或者其他监护人以及有监护能力的家庭成员通过言传身教和生活实践，对未成年人进行的正面引导和积极影响。
本法规术语与完整定义的双向比对
-/
def check_fe8beeab724c_3 : Rule :=
  ⟨"家庭教育", "父母或者其他监护人以及有监护能力的家庭成员通过言传身教和生活实践，对未成年人进行的正面引导和积极影响"⟩
theorem rule_fe8beeab724c_3 (e : Review) :
    assess check_fe8beeab724c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fe8beeab724c_3.term = .yes ∧
      ((e.description check_fe8beeab724c_3.meaning = .yes ∧ e.usage check_fe8beeab724c_3.term = .no) ∨
       (e.description check_fe8beeab724c_3.meaning = .no ∧ e.usage check_fe8beeab724c_3.term = .yes)) :=
  conflict_iff check_fe8beeab724c_3 e
example : tests check_fe8beeab724c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十二条（节选）　本条例所称正常劳动是指劳动者按照依法签订的劳动合同，在法定工作时间或者劳动合同约定的工作时间内从事的劳动。
本法规术语与完整定义的双向比对
-/
def check_3a48a7636af6_62 : Rule :=
  ⟨"正常劳动", "劳动者按照依法签订的劳动合同，在法定工作时间或者劳动合同约定的工作时间内从事的劳动"⟩
theorem rule_3a48a7636af6_62 (e : Review) :
    assess check_3a48a7636af6_62 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a48a7636af6_62.term = .yes ∧
      ((e.description check_3a48a7636af6_62.meaning = .yes ∧ e.usage check_3a48a7636af6_62.term = .no) ∨
       (e.description check_3a48a7636af6_62.meaning = .no ∧ e.usage check_3a48a7636af6_62.term = .yes)) :=
  conflict_iff check_3a48a7636af6_62 e
example : tests check_3a48a7636af6_62 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第五十七条（节选）　本条例所称收费公路经营管理者，是指经营性公路收费权、广告经营权、服务设施经营权的享有者及其相关义务的承担者，以及政府还贷公路收费、管理等职责的承担者。
本法规术语与完整定义的双向比对
-/
def check_1fe930c4113d_57 : Rule :=
  ⟨"收费公路经营管理者", "经营性公路收费权、广告经营权、服务设施经营权的享有者及其相关义务的承担者，以及政府还贷公路收费、管理等职责的承担者"⟩
theorem rule_1fe930c4113d_57 (e : Review) :
    assess check_1fe930c4113d_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1fe930c4113d_57.term = .yes ∧
      ((e.description check_1fe930c4113d_57.meaning = .yes ∧ e.usage check_1fe930c4113d_57.term = .no) ∨
       (e.description check_1fe930c4113d_57.meaning = .no ∧ e.usage check_1fe930c4113d_57.term = .yes)) :=
  conflict_iff check_1fe930c4113d_57 e
example : tests check_1fe930c4113d_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第四十四条（节选）　本条例所称的船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置。
本法规术语与完整定义的双向比对
-/
def check_0ff3dfd51d73_44 : Rule :=
  ⟨"船舶", "各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置"⟩
theorem rule_0ff3dfd51d73_44 (e : Review) :
    assess check_0ff3dfd51d73_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ff3dfd51d73_44.term = .yes ∧
      ((e.description check_0ff3dfd51d73_44.meaning = .yes ∧ e.usage check_0ff3dfd51d73_44.term = .no) ∨
       (e.description check_0ff3dfd51d73_44.meaning = .no ∧ e.usage check_0ff3dfd51d73_44.term = .yes)) :=
  conflict_iff check_0ff3dfd51d73_44 e
example : tests check_0ff3dfd51d73_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第二十七条（节选）　本条例所称风险点，是指安全风险伴随的设施、设备、部位、场所、区域和系统，以及在设施、设备、部位、场所、区域的伴随安全风险的作业活动，或者以上两者的组合。
本法规术语与完整定义的双向比对
-/
def check_b926d136596c_27 : Rule :=
  ⟨"风险点", "安全风险伴随的设施、设备、部位、场所、区域和系统，以及在设施、设备、部位、场所、区域的伴随安全风险的作业活动，或者以上两者的组合"⟩
theorem rule_b926d136596c_27 (e : Review) :
    assess check_b926d136596c_27 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b926d136596c_27.term = .yes ∧
      ((e.description check_b926d136596c_27.meaning = .yes ∧ e.usage check_b926d136596c_27.term = .no) ∨
       (e.description check_b926d136596c_27.meaning = .no ∧ e.usage check_b926d136596c_27.term = .yes)) :=
  conflict_iff check_b926d136596c_27 e
example : tests check_b926d136596c_27 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第四十五条（节选）　本条例所称计划用水户，是指纳入用水计划管理的用水户，包括自备水源取水的和年使用公共供水水量达到设区的市规定标准的单位。
本法规术语与完整定义的双向比对
-/
def check_9398348b5efe_45 : Rule :=
  ⟨"计划用水户", "纳入用水计划管理的用水户，包括自备水源取水的和年使用公共供水水量达到设区的市规定标准的单位"⟩
theorem rule_9398348b5efe_45 (e : Review) :
    assess check_9398348b5efe_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9398348b5efe_45.term = .yes ∧
      ((e.description check_9398348b5efe_45.meaning = .yes ∧ e.usage check_9398348b5efe_45.term = .no) ∨
       (e.description check_9398348b5efe_45.meaning = .no ∧ e.usage check_9398348b5efe_45.term = .yes)) :=
  conflict_iff check_9398348b5efe_45 e
example : tests check_9398348b5efe_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三条（节选）　本条例所称行业协会是指由同业经济组织和个人自愿组成，实行行业服务和自律管理，在县级以上地方人民政府社团登记管理机关依法登记的非营利性社团法人。
本法规术语与完整定义的双向比对
-/
def check_13a0435d95ff_3 : Rule :=
  ⟨"行业协会", "由同业经济组织和个人自愿组成，实行行业服务和自律管理，在县级以上地方人民政府社团登记管理机关依法登记的非营利性社团法人"⟩
theorem rule_13a0435d95ff_3 (e : Review) :
    assess check_13a0435d95ff_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_13a0435d95ff_3.term = .yes ∧
      ((e.description check_13a0435d95ff_3.meaning = .yes ∧ e.usage check_13a0435d95ff_3.term = .no) ∨
       (e.description check_13a0435d95ff_3.meaning = .no ∧ e.usage check_13a0435d95ff_3.term = .yes)) :=
  conflict_iff check_13a0435d95ff_3 e
example : tests check_13a0435d95ff_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十二条（节选）　本条例所称行政规划，是指行政机关对国民经济和社会发展全局或者某一领域、某一方面所作的比较全面的、一定时期的部署和安排。
本法规术语与完整定义的双向比对
-/
def check_9058c6e11002_72 : Rule :=
  ⟨"行政规划", "行政机关对国民经济和社会发展全局或者某一领域、某一方面所作的比较全面的、一定时期的部署和安排"⟩
theorem rule_9058c6e11002_72 (e : Review) :
    assess check_9058c6e11002_72 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9058c6e11002_72.term = .yes ∧
      ((e.description check_9058c6e11002_72.meaning = .yes ∧ e.usage check_9058c6e11002_72.term = .no) ∨
       (e.description check_9058c6e11002_72.meaning = .no ∧ e.usage check_9058c6e11002_72.term = .yes)) :=
  conflict_iff check_9058c6e11002_72 e
example : tests check_9058c6e11002_72 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零九条（节选）　本条例所称行政指导，是指行政机关从技术、政策、安全、信息等方面帮助公民、法人或者其他组织维护、增进其合法利益，或者为预防公民、法人或者其他组织可能出现的妨害行政管理秩序的违法行为等，以非强制性方式引导公民、法人或者其他组织作出或者不作出某种行为的活动。
本法规术语与完整定义的双向比对
-/
def check_9058c6e11002_109 : Rule :=
  ⟨"行政指导", "行政机关从技术、政策、安全、信息等方面帮助公民、法人或者其他组织维护、增进其合法利益，或者为预防公民、法人或者其他组织可能出现的妨害行政管理秩序的违法行为等，以非强制性方式引导公民、法人或者其他组织作出或者不作出某种行为的活动"⟩
theorem rule_9058c6e11002_109 (e : Review) :
    assess check_9058c6e11002_109 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9058c6e11002_109.term = .yes ∧
      ((e.description check_9058c6e11002_109.meaning = .yes ∧ e.usage check_9058c6e11002_109.term = .no) ∨
       (e.description check_9058c6e11002_109.meaning = .no ∧ e.usage check_9058c6e11002_109.term = .yes)) :=
  conflict_iff check_9058c6e11002_109 e
example : tests check_9058c6e11002_109 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
