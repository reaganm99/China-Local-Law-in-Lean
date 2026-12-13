import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第三条（节选）　本条例所称继续教育，是指对在职专业技术人员进行知识技能的补充、更新、拓展和提高，促使专业技术人员学习新知识、新技术，提高业务技能和管理水平。
本法规术语与完整定义的双向比对
-/
def check_83f1a18ed8b6_3 : Rule :=
  ⟨"继续教育", "对在职专业技术人员进行知识技能的补充、更新、拓展和提高，促使专业技术人员学习新知识、新技术，提高业务技能和管理水平"⟩
theorem rule_83f1a18ed8b6_3 (e : Review) :
    assess check_83f1a18ed8b6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83f1a18ed8b6_3.term = .yes ∧
      ((e.description check_83f1a18ed8b6_3.meaning = .yes ∧ e.usage check_83f1a18ed8b6_3.term = .no) ∨
       (e.description check_83f1a18ed8b6_3.meaning = .no ∧ e.usage check_83f1a18ed8b6_3.term = .yes)) :=
  conflict_iff check_83f1a18ed8b6_3 e
example : tests check_83f1a18ed8b6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第二条（节选）　本条例所称营商环境，是指各类市场主体在市场经济活动中所涉及的体制机制性因素和条件。
本法规术语与完整定义的双向比对
-/
def check_7d5f79c19065_2 : Rule :=
  ⟨"营商环境", "各类市场主体在市场经济活动中所涉及的体制机制性因素和条件"⟩
theorem rule_7d5f79c19065_2 (e : Review) :
    assess check_7d5f79c19065_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7d5f79c19065_2.term = .yes ∧
      ((e.description check_7d5f79c19065_2.meaning = .yes ∧ e.usage check_7d5f79c19065_2.term = .no) ∨
       (e.description check_7d5f79c19065_2.meaning = .no ∧ e.usage check_7d5f79c19065_2.term = .yes)) :=
  conflict_iff check_7d5f79c19065_2 e
example : tests check_7d5f79c19065_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第三条（节选）　本条例所称的体育场馆是指用于体育比赛、训练、教学以及健身的体育运动场地、建筑物及其设施。
本法规术语与完整定义的双向比对
-/
def check_cbecf423e4da_3 : Rule :=
  ⟨"体育场馆", "用于体育比赛、训练、教学以及健身的体育运动场地、建筑物及其设施"⟩
theorem rule_cbecf423e4da_3 (e : Review) :
    assess check_cbecf423e4da_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cbecf423e4da_3.term = .yes ∧
      ((e.description check_cbecf423e4da_3.meaning = .yes ∧ e.usage check_cbecf423e4da_3.term = .no) ∨
       (e.description check_cbecf423e4da_3.meaning = .no ∧ e.usage check_cbecf423e4da_3.term = .yes)) :=
  conflict_iff check_cbecf423e4da_3 e
example : tests check_cbecf423e4da_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第三条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_4856bd18d1e6_3 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务"⟩
theorem rule_4856bd18d1e6_3 (e : Review) :
    assess check_4856bd18d1e6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4856bd18d1e6_3.term = .yes ∧
      ((e.description check_4856bd18d1e6_3.meaning = .yes ∧ e.usage check_4856bd18d1e6_3.term = .no) ∨
       (e.description check_4856bd18d1e6_3.meaning = .no ∧ e.usage check_4856bd18d1e6_3.term = .yes)) :=
  conflict_iff check_4856bd18d1e6_3 e
example : tests check_4856bd18d1e6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_711a5c838513_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_711a5c838513_2 (e : Review) :
    assess check_711a5c838513_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_711a5c838513_2.term = .yes ∧
      ((e.description check_711a5c838513_2.meaning = .yes ∧ e.usage check_711a5c838513_2.term = .no) ∨
       (e.description check_711a5c838513_2.meaning = .no ∧ e.usage check_711a5c838513_2.term = .yes)) :=
  conflict_iff check_711a5c838513_2 e
example : tests check_711a5c838513_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二条（节选）　本条例所称出租汽车，是指按照乘客要求提供客运服务，以行驶里程或者以行驶里程和时间计费的五座以下小型汽车。
本法规术语与完整定义的双向比对
-/
def check_10a1aa0ae19d_2 : Rule :=
  ⟨"出租汽车", "按照乘客要求提供客运服务，以行驶里程或者以行驶里程和时间计费的五座以下小型汽车"⟩
theorem rule_10a1aa0ae19d_2 (e : Review) :
    assess check_10a1aa0ae19d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_10a1aa0ae19d_2.term = .yes ∧
      ((e.description check_10a1aa0ae19d_2.meaning = .yes ∧ e.usage check_10a1aa0ae19d_2.term = .no) ∨
       (e.description check_10a1aa0ae19d_2.meaning = .no ∧ e.usage check_10a1aa0ae19d_2.term = .yes)) :=
  conflict_iff check_10a1aa0ae19d_2 e
example : tests check_10a1aa0ae19d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三条（节选）　本条例所称城市公共空间是指城市规划区域内向社会公众开放、供公共使用和活动的场所，包括道路、公园、广场、绿地、体育场地、公共停车场、公共交通换乘站、城市滨水区域等。
本法规术语与完整定义的双向比对
-/
def check_36bb073df22f_3 : Rule :=
  ⟨"城市公共空间", "城市规划区域内向社会公众开放、供公共使用和活动的场所，包括道路、公园、广场、绿地、体育场地、公共停车场、公共交通换乘站、城市滨水区域等"⟩
theorem rule_36bb073df22f_3 (e : Review) :
    assess check_36bb073df22f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36bb073df22f_3.term = .yes ∧
      ((e.description check_36bb073df22f_3.meaning = .yes ∧ e.usage check_36bb073df22f_3.term = .no) ∨
       (e.description check_36bb073df22f_3.meaning = .no ∧ e.usage check_36bb073df22f_3.term = .yes)) :=
  conflict_iff check_36bb073df22f_3 e
example : tests check_36bb073df22f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十六条（节选）　本条例所称的城市，是指国家按行政建制设立的市。
本法规术语与完整定义的双向比对
-/
def check_791e915abcf8_46 : Rule :=
  ⟨"城市", "国家按行政建制设立的市"⟩
theorem rule_791e915abcf8_46 (e : Review) :
    assess check_791e915abcf8_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_791e915abcf8_46.term = .yes ∧
      ((e.description check_791e915abcf8_46.meaning = .yes ∧ e.usage check_791e915abcf8_46.term = .no) ∨
       (e.description check_791e915abcf8_46.meaning = .no ∧ e.usage check_791e915abcf8_46.term = .yes)) :=
  conflict_iff check_791e915abcf8_46 e
example : tests check_791e915abcf8_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十三条（节选）　本条例所称城镇，是指按照国家行政建制设立的城市和镇。
本法规术语与完整定义的双向比对
-/
def check_71781dd3b785_43 : Rule :=
  ⟨"城镇", "按照国家行政建制设立的城市和镇"⟩
theorem rule_71781dd3b785_43 (e : Review) :
    assess check_71781dd3b785_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_71781dd3b785_43.term = .yes ∧
      ((e.description check_71781dd3b785_43.meaning = .yes ∧ e.usage check_71781dd3b785_43.term = .no) ∨
       (e.description check_71781dd3b785_43.meaning = .no ∧ e.usage check_71781dd3b785_43.term = .yes)) :=
  conflict_iff check_71781dd3b785_43 e
example : tests check_71781dd3b785_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二条（节选）　本办法所称的国家通用语言文字，是指普通话和规范汉字。
本法规术语与完整定义的双向比对
-/
def check_c41f018e438d_2 : Rule :=
  ⟨"国家通用语言文字", "普通话和规范汉字"⟩
theorem rule_c41f018e438d_2 (e : Review) :
    assess check_c41f018e438d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c41f018e438d_2.term = .yes ∧
      ((e.description check_c41f018e438d_2.meaning = .yes ∧ e.usage check_c41f018e438d_2.term = .no) ∨
       (e.description check_c41f018e438d_2.meaning = .no ∧ e.usage check_c41f018e438d_2.term = .yes)) :=
  conflict_iff check_c41f018e438d_2 e
example : tests check_c41f018e438d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二条（节选）　本条例所称建筑市场，是指发包方、承包方、中介方进行建筑产品交易的活动及其场所。
本法规术语与完整定义的双向比对
-/
def check_7e62a9b07b49_2 : Rule :=
  ⟨"建筑市场", "发包方、承包方、中介方进行建筑产品交易的活动及其场所"⟩
theorem rule_7e62a9b07b49_2 (e : Review) :
    assess check_7e62a9b07b49_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7e62a9b07b49_2.term = .yes ∧
      ((e.description check_7e62a9b07b49_2.meaning = .yes ∧ e.usage check_7e62a9b07b49_2.term = .no) ∨
       (e.description check_7e62a9b07b49_2.meaning = .no ∧ e.usage check_7e62a9b07b49_2.term = .yes)) :=
  conflict_iff check_7e62a9b07b49_2 e
example : tests check_7e62a9b07b49_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百一十三条（节选）　本条例所称渭河的重要支流，是指跨省的泾河、洛河、千河，跨设区的市的石川河、漆水河、沣河、零河等一级支流。
本法规术语与完整定义的双向比对
-/
def check_872bf1468634_113 : Rule :=
  ⟨"渭河的重要支流", "跨省的泾河、洛河、千河，跨设区的市的石川河、漆水河、沣河、零河等一级支流"⟩
theorem rule_872bf1468634_113 (e : Review) :
    assess check_872bf1468634_113 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_872bf1468634_113.term = .yes ∧
      ((e.description check_872bf1468634_113.meaning = .yes ∧ e.usage check_872bf1468634_113.term = .no) ∨
       (e.description check_872bf1468634_113.meaning = .no ∧ e.usage check_872bf1468634_113.term = .yes)) :=
  conflict_iff check_872bf1468634_113 e
example : tests check_872bf1468634_113 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十九条（节选）　本条例所称行政执法机关，是指依法具有行政执法权的行政机关，法律、法规授权的具有管理公共事务职能的组织，以及依法接受行政机关委托承担行政执法职能的行政机关和组织。
本法规术语与完整定义的双向比对
-/
def check_7a14496b584e_29 : Rule :=
  ⟨"行政执法机关", "依法具有行政执法权的行政机关，法律、法规授权的具有管理公共事务职能的组织，以及依法接受行政机关委托承担行政执法职能的行政机关和组织"⟩
theorem rule_7a14496b584e_29 (e : Review) :
    assess check_7a14496b584e_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a14496b584e_29.term = .yes ∧
      ((e.description check_7a14496b584e_29.meaning = .yes ∧ e.usage check_7a14496b584e_29.term = .no) ∨
       (e.description check_7a14496b584e_29.meaning = .no ∧ e.usage check_7a14496b584e_29.term = .yes)) :=
  conflict_iff check_7a14496b584e_29 e
example : tests check_7a14496b584e_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二条（节选）　本条例所称黄帝陵是指经国务院核定公布的第一批全国重点文物保护单位，古墓葬分类第1号，位于延安市黄陵县的黄帝陵及轩辕庙等附属遗存。
本法规术语与完整定义的双向比对
-/
def check_8a1329c7f4f4_2 : Rule :=
  ⟨"黄帝陵", "经国务院核定公布的第一批全国重点文物保护单位，古墓葬分类第1号，位于延安市黄陵县的黄帝陵及轩辕庙等附属遗存"⟩
theorem rule_8a1329c7f4f4_2 (e : Review) :
    assess check_8a1329c7f4f4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8a1329c7f4f4_2.term = .yes ∧
      ((e.description check_8a1329c7f4f4_2.meaning = .yes ∧ e.usage check_8a1329c7f4f4_2.term = .no) ∨
       (e.description check_8a1329c7f4f4_2.meaning = .no ∧ e.usage check_8a1329c7f4f4_2.term = .yes)) :=
  conflict_iff check_8a1329c7f4f4_2 e
example : tests check_8a1329c7f4f4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
