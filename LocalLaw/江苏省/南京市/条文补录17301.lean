import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二条（节选）　本条例所称南京城墙（以下称城墙）是指原都城城墙（含宫城、皇城、京城、外郭及其附属建筑），包括城墙（城门）、护城河、城墙遗迹和城墙遗址。
地方用语在完整释义下的个案归类
-/
def check_36ace71d0dac_2 : Rule :=
  ⟨"南京城墙（以下称城墙）", "原都城城墙（含宫城、皇城、京城、外郭及其附属建筑），包括城墙（城门）、护城河、城墙遗迹和城墙遗址"⟩
theorem rule_36ace71d0dac_2 (e : Review) :
    assess check_36ace71d0dac_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36ace71d0dac_2.term = .yes ∧
      ((e.description check_36ace71d0dac_2.meaning = .yes ∧ e.usage check_36ace71d0dac_2.term = .no) ∨
       (e.description check_36ace71d0dac_2.meaning = .no ∧ e.usage check_36ace71d0dac_2.term = .yes)) :=
  conflict_iff check_36ace71d0dac_2 e
example : tests check_36ace71d0dac_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十八条（节选）　本条例所称动物散养户，是指基本用于自给需要而利用宅前屋后零星饲养动物的农民家庭和饲养宠物的家庭。
地方用语在完整释义下的个案归类
-/
def check_7d869faea8dd_38 : Rule :=
  ⟨"动物散养户", "基本用于自给需要而利用宅前屋后零星饲养动物的农民家庭和饲养宠物的家庭"⟩
theorem rule_7d869faea8dd_38 (e : Review) :
    assess check_7d869faea8dd_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7d869faea8dd_38.term = .yes ∧
      ((e.description check_7d869faea8dd_38.meaning = .yes ∧ e.usage check_7d869faea8dd_38.term = .no) ∨
       (e.description check_7d869faea8dd_38.meaning = .no ∧ e.usage check_7d869faea8dd_38.term = .yes)) :=
  conflict_iff check_7d869faea8dd_38 e
example : tests check_7d869faea8dd_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二条（节选）　本条例所称见义勇为，是指公民在法定职责或者法定义务之外，为保护国家利益、集体利益或者他人人身、财产安全，挺身而出，同违法犯罪行为作斗争或者实施抢险、救灾、救人的行为。
地方用语在完整释义下的个案归类
-/
def check_7f7dfbdd987e_2 : Rule :=
  ⟨"见义勇为", "公民在法定职责或者法定义务之外，为保护国家利益、集体利益或者他人人身、财产安全，挺身而出，同违法犯罪行为作斗争或者实施抢险、救灾、救人的行为"⟩
theorem rule_7f7dfbdd987e_2 (e : Review) :
    assess check_7f7dfbdd987e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7f7dfbdd987e_2.term = .yes ∧
      ((e.description check_7f7dfbdd987e_2.meaning = .yes ∧ e.usage check_7f7dfbdd987e_2.term = .no) ∨
       (e.description check_7f7dfbdd987e_2.meaning = .no ∧ e.usage check_7f7dfbdd987e_2.term = .yes)) :=
  conflict_iff check_7f7dfbdd987e_2 e
example : tests check_7f7dfbdd987e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第四条（节选）　本条例所称的学校和其他教育机构（以下统称学校），是指本市管辖的公办和民办的托儿所、幼儿园、普通中小学、中等职业学校、特殊教育学校、市属高校，青少年宫和从事教育科学研究、教师培训、电化教育、教育装备、招生考试等相关工作的教育机构以及其他非学历教育机构。
地方用语在完整释义下的个案归类
-/
def check_b2eec7f81bf0_4 : Rule :=
  ⟨"学校和其他教育机构（以下统称学校）", "本市管辖的公办和民办的托儿所、幼儿园、普通中小学、中等职业学校、特殊教育学校、市属高校，青少年宫和从事教育科学研究、教师培训、电化教育、教育装备、招生考试等相关工作的教育机构以及其他非学历教育机构"⟩
theorem rule_b2eec7f81bf0_4 (e : Review) :
    assess check_b2eec7f81bf0_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b2eec7f81bf0_4.term = .yes ∧
      ((e.description check_b2eec7f81bf0_4.meaning = .yes ∧ e.usage check_b2eec7f81bf0_4.term = .no) ∨
       (e.description check_b2eec7f81bf0_4.meaning = .no ∧ e.usage check_b2eec7f81bf0_4.term = .yes)) :=
  conflict_iff check_b2eec7f81bf0_4 e
example : tests check_b2eec7f81bf0_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识，传播科学思想，弘扬科学精神，倡导科学方法，推广科学技术应用的活动。
地方用语在完整释义下的个案归类
-/
def check_f49981c16bb1_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识，传播科学思想，弘扬科学精神，倡导科学方法，推广科学技术应用的活动"⟩
theorem rule_f49981c16bb1_2 (e : Review) :
    assess check_f49981c16bb1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f49981c16bb1_2.term = .yes ∧
      ((e.description check_f49981c16bb1_2.meaning = .yes ∧ e.usage check_f49981c16bb1_2.term = .no) ∨
       (e.description check_f49981c16bb1_2.meaning = .no ∧ e.usage check_f49981c16bb1_2.term = .yes)) :=
  conflict_iff check_f49981c16bb1_2 e
example : tests check_f49981c16bb1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第三条（节选）　本条例所称遗体，是指自然人身故后的躯体。
地方用语在完整释义下的个案归类
-/
def check_54df3155a453_3 : Rule :=
  ⟨"遗体", "自然人身故后的躯体"⟩
theorem rule_54df3155a453_3 (e : Review) :
    assess check_54df3155a453_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54df3155a453_3.term = .yes ∧
      ((e.description check_54df3155a453_3.meaning = .yes ∧ e.usage check_54df3155a453_3.term = .no) ∨
       (e.description check_54df3155a453_3.meaning = .no ∧ e.usage check_54df3155a453_3.term = .yes)) :=
  conflict_iff check_54df3155a453_3 e
example : tests check_54df3155a453_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二条（节选）　本条例所称长江桥梁隧道，是指本市行政区域内跨越长江的桥梁和隧道，包括桥梁主桥、引桥和连接线，隧道洞身、洞门和连接线以及桥梁隧道的附属设施，不包括铁路、城市轨道交通专用桥梁隧道。
地方用语在完整释义下的个案归类
-/
def check_0bd80b8b2bd0_2 : Rule :=
  ⟨"长江桥梁隧道", "本市行政区域内跨越长江的桥梁和隧道，包括桥梁主桥、引桥和连接线，隧道洞身、洞门和连接线以及桥梁隧道的附属设施，不包括铁路、城市轨道交通专用桥梁隧道"⟩
theorem rule_0bd80b8b2bd0_2 (e : Review) :
    assess check_0bd80b8b2bd0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0bd80b8b2bd0_2.term = .yes ∧
      ((e.description check_0bd80b8b2bd0_2.meaning = .yes ∧ e.usage check_0bd80b8b2bd0_2.term = .no) ∨
       (e.description check_0bd80b8b2bd0_2.meaning = .no ∧ e.usage check_0bd80b8b2bd0_2.term = .yes)) :=
  conflict_iff check_0bd80b8b2bd0_2 e
example : tests check_0bd80b8b2bd0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三条（节选）　本条例所称急救网络医院，是指接受市急救中心指令，承担院前医疗急救任务的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_fffddb5d76b9_3 : Rule :=
  ⟨"急救网络医院", "接受市急救中心指令，承担院前医疗急救任务的医疗机构"⟩
theorem rule_fffddb5d76b9_3 (e : Review) :
    assess check_fffddb5d76b9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fffddb5d76b9_3.term = .yes ∧
      ((e.description check_fffddb5d76b9_3.meaning = .yes ∧ e.usage check_fffddb5d76b9_3.term = .no) ∨
       (e.description check_fffddb5d76b9_3.meaning = .no ∧ e.usage check_fffddb5d76b9_3.term = .yes)) :=
  conflict_iff check_fffddb5d76b9_3 e
example : tests check_fffddb5d76b9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二条（节选）　本条例所称的职务犯罪，是指我国刑法规定的国家工作人员贪污贿赂犯罪，国家机关工作人员渎职侵权犯罪以及其他利用职务实施的犯罪。
地方用语在完整释义下的个案归类
-/
def check_05ec6cf29c2d_2 : Rule :=
  ⟨"职务犯罪", "我国刑法规定的国家工作人员贪污贿赂犯罪，国家机关工作人员渎职侵权犯罪以及其他利用职务实施的犯罪"⟩
theorem rule_05ec6cf29c2d_2 (e : Review) :
    assess check_05ec6cf29c2d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_05ec6cf29c2d_2.term = .yes ∧
      ((e.description check_05ec6cf29c2d_2.meaning = .yes ∧ e.usage check_05ec6cf29c2d_2.term = .no) ∨
       (e.description check_05ec6cf29c2d_2.meaning = .no ∧ e.usage check_05ec6cf29c2d_2.term = .yes)) :=
  conflict_iff check_05ec6cf29c2d_2 e
example : tests check_05ec6cf29c2d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
