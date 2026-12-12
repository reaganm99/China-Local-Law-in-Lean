import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第五条（节选）　乘客应当遵守水上交通安全规定，
规定要求核对
-/
def check_2916068213cd_5 : Rule := ⟨.provisions, "乘客", "遵守", "水上交通安全规定", []⟩
theorem rule_2916068213cd_5 (e : Evidence) :
    review check_2916068213cd_5 e = .unmet ↔ gap check_2916068213cd_5 e :=
  gap_iff check_2916068213cd_5 e
example : tests check_2916068213cd_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三条（节选）　东江湖水环境保护应当坚持统一管理、分级负责的原则，
并列原则核对
-/
def check_1194d1dd4b28_3 : Rule := ⟨.principles, "东江湖水环境保护", "坚持", "统一管理", ["分级负责"]⟩
theorem rule_1194d1dd4b28_3 (e : Evidence) :
    review check_1194d1dd4b28_3 e = .unmet ↔ gap check_1194d1dd4b28_3 e :=
  gap_iff check_1194d1dd4b28_3 e
example : tests check_1194d1dd4b28_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第九条（节选）　二级保护区的水质应当符合国家《地表水环境质量标准》中Ⅲ类标准和《生活饮用水水源水质标准》的二级标准。
标准规范核对
-/
def check_1194d1dd4b28_9 : Rule := ⟨.technical, "二级保护区的水质", "符合", "国家《地表水环境质量标准》中Ⅲ类标准和《生活饮用水水源水质标准》的二级标准", []⟩
theorem rule_1194d1dd4b28_9 (e : Evidence) :
    review check_1194d1dd4b28_9 e = .unmet ↔ gap check_1194d1dd4b28_9 e :=
  gap_iff check_1194d1dd4b28_9 e
example : tests check_1194d1dd4b28_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第二条（节选）　中小学校、幼儿园规划和建设应当遵循城乡统筹、科学规划、合理布局、就近入学的原则，
并列原则核对
-/
def check_a8312104dc2c_2 : Rule := ⟨.principles, "中小学校、幼儿园规划和建设", "遵循", "城乡统筹", ["科学规划", "合理布局", "就近入学"]⟩
theorem rule_a8312104dc2c_2 (e : Evidence) :
    review check_a8312104dc2c_2 e = .unmet ↔ gap check_a8312104dc2c_2 e :=
  gap_iff check_a8312104dc2c_2 e
example : tests check_a8312104dc2c_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第十一条（节选）　在传统村落保护范围内进行建设活动，应当符合传统村落保护规划，
规划方案核对
-/
def check_a313fc5eb6e1_11 : Rule := ⟨.planning, "在传统村落保护范围内进行建设活动，", "符合", "传统村落保护规划", []⟩
theorem rule_a313fc5eb6e1_11 (e : Evidence) :
    review check_a313fc5eb6e1_11 e = .unmet ↔ gap check_a313fc5eb6e1_11 e :=
  gap_iff check_a313fc5eb6e1_11 e
example : tests check_a313fc5eb6e1_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第二条（节选）　促进先进制造业发展，应当遵循市场主导、政府引导、创新引领、开放带动、统筹推进、区域协同、重点突破的原则。
并列原则核对
-/
def check_c4e9f33397ec_2 : Rule := ⟨.principles, "促进先进制造业发展，", "遵循", "市场主导", ["政府引导", "创新引领", "开放带动", "统筹推进", "区域协同", "重点突破"]⟩
theorem rule_c4e9f33397ec_2 (e : Evidence) :
    review check_c4e9f33397ec_2 e = .unmet ↔ gap check_c4e9f33397ec_2 e :=
  gap_iff check_c4e9f33397ec_2 e
example : tests check_c4e9f33397ec_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第九条（节选）　销售的旧农业机械产品应当符合国家规定的安全技术使用标准。
标准规范核对
-/
def check_45a90e957fdf_9 : Rule := ⟨.technical, "销售的旧农业机械产品", "符合", "国家规定的安全技术使用标准", []⟩
theorem rule_45a90e957fdf_9 (e : Evidence) :
    review check_45a90e957fdf_9 e = .unmet ↔ gap check_45a90e957fdf_9 e :=
  gap_iff check_45a90e957fdf_9 e
example : tests check_45a90e957fdf_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十七条（节选）　募捐人应当遵守国家的有关规定，
规定要求核对
-/
def check_34028403cd11_17 : Rule := ⟨.provisions, "募捐人", "遵守", "国家的有关规定", []⟩
theorem rule_34028403cd11_17 (e : Evidence) :
    review check_34028403cd11_17 e = .unmet ↔ gap check_34028403cd11_17 e :=
  gap_iff check_34028403cd11_17 e
example : tests check_34028403cd11_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三条（节选）　南岳衡山风景名胜区的保护和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_2190882a59d1_3 : Rule := ⟨.principles, "南岳衡山风景名胜区的保护和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_2190882a59d1_3 (e : Evidence) :
    review check_2190882a59d1_3 e = .unmet ↔ gap check_2190882a59d1_3 e :=
  gap_iff check_2190882a59d1_3 e
example : tests check_2190882a59d1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十九条（节选）　南岳衡山风景名胜区内的建设项目应当符合规划要求，
规划方案核对
-/
def check_2190882a59d1_19 : Rule := ⟨.planning, "南岳衡山风景名胜区内的建设项目", "符合", "规划要求", []⟩
theorem rule_2190882a59d1_19 (e : Evidence) :
    review check_2190882a59d1_19 e = .unmet ↔ gap check_2190882a59d1_19 e :=
  gap_iff check_2190882a59d1_19 e
example : tests check_2190882a59d1_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十条（节选）　风景名胜区内村（居）民建设住宅应当符合风景名胜区规划，
规划方案核对
-/
def check_2190882a59d1_20 : Rule := ⟨.planning, "风景名胜区内村（居）民建设住宅", "符合", "风景名胜区规划", []⟩
theorem rule_2190882a59d1_20 (e : Evidence) :
    review check_2190882a59d1_20 e = .unmet ↔ gap check_2190882a59d1_20 e :=
  gap_iff check_2190882a59d1_20 e
example : tests check_2190882a59d1_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第二条（节选）　排放噪声、产生振动，应当符合噪声排放标准以及相关的环境振动控制标准和有关法律、法规、规章的要求。
规定要求核对
-/
def check_6363cb16537e_2 : Rule := ⟨.provisions, "排放噪声、产生振动，", "符合", "噪声排放标准以及相关的环境振动控制标准和有关法律、法规、规章的要求", []⟩
theorem rule_6363cb16537e_2 (e : Evidence) :
    review check_6363cb16537e_2 e = .unmet ↔ gap check_6363cb16537e_2 e :=
  gap_iff check_6363cb16537e_2 e
example : tests check_6363cb16537e_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第八条（节选）　在城市、村庄和集镇规划区内，城市、村庄和集镇建设用地应当符合城市规划、村庄和集镇规划。
规划方案核对
-/
def check_7d17c1adf523_8 : Rule := ⟨.planning, "在城市、村庄和集镇规划区内，城市、村庄和集镇建设用地", "符合", "城市规划、村庄和集镇规划", []⟩
theorem rule_7d17c1adf523_8 (e : Evidence) :
    review check_7d17c1adf523_8 e = .unmet ↔ gap check_7d17c1adf523_8 e :=
  gap_iff check_7d17c1adf523_8 e
example : tests check_7d17c1adf523_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第九条（节选）　在洞庭湖与湘、资、沅、澧水系的管理和保护范围以及蓄洪滞洪区内，土地利用应当符合洞庭湖与湘、资、沅、澧水系的综合治理规划，
规划方案核对
-/
def check_7d17c1adf523_9 : Rule := ⟨.planning, "在洞庭湖与湘、资、沅、澧水系的管理和保护范围以及蓄洪滞洪区内，土地利用", "符合", "洞庭湖与湘、资、沅、澧水系的综合治理规划", []⟩
theorem rule_7d17c1adf523_9 (e : Evidence) :
    review check_7d17c1adf523_9 e = .unmet ↔ gap check_7d17c1adf523_9 e :=
  gap_iff check_7d17c1adf523_9 e
example : tests check_7d17c1adf523_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第三条（节选）　土地开发整理应当符合土地利用总体规划，
规划方案核对
-/
def check_1cfac0445d67_3 : Rule := ⟨.planning, "土地开发整理", "符合", "土地利用总体规划", []⟩
theorem rule_1cfac0445d67_3 (e : Evidence) :
    review check_1cfac0445d67_3 e = .unmet ↔ gap check_1cfac0445d67_3 e :=
  gap_iff check_1cfac0445d67_3 e
example : tests check_1cfac0445d67_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第三条（节选）　地方金融监督管理应当遵循严格准入、分类管理、有序规范、安全审慎、稳健发展的原则。
并列原则核对
-/
def check_3267d4dc36fb_3 : Rule := ⟨.principles, "地方金融监督管理", "遵循", "严格准入", ["分类管理", "有序规范", "安全审慎", "稳健发展"]⟩
theorem rule_3267d4dc36fb_3 (e : Evidence) :
    review check_3267d4dc36fb_3 e = .unmet ↔ gap check_3267d4dc36fb_3 e :=
  gap_iff check_3267d4dc36fb_3 e
example : tests check_3267d4dc36fb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十四条（节选）　城市临街建（构）筑物外立面和屋顶应当符合城市容貌标准，
标准规范核对
-/
def check_c80f74b9c063_14 : Rule := ⟨.technical, "城市临街建（构）筑物外立面和屋顶", "符合", "城市容貌标准", []⟩
theorem rule_c80f74b9c063_14 (e : Evidence) :
    review check_c80f74b9c063_14 e = .unmet ↔ gap check_c80f74b9c063_14 e :=
  gap_iff check_c80f74b9c063_14 e
example : tests check_c80f74b9c063_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十二条（节选）　在户外使用音响器材，使用时段、区域和产生的音量应当符合法律法规规章的规定，
规定要求核对
-/
def check_c80f74b9c063_32 : Rule := ⟨.provisions, "在户外使用音响器材，使用时段、区域和产生的音量", "符合", "法律法规规章的规定", []⟩
theorem rule_c80f74b9c063_32 (e : Evidence) :
    review check_c80f74b9c063_32 e = .unmet ↔ gap check_c80f74b9c063_32 e :=
  gap_iff check_c80f74b9c063_32 e
example : tests check_c80f74b9c063_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第二条（节选）　排水管网建设应当符合有关法律、行政法规的规定和国家规定的标准。
标准规范核对
-/
def check_461b81911116_2 : Rule := ⟨.technical, "排水管网建设", "符合", "有关法律、行政法规的规定和国家规定的标准", []⟩
theorem rule_461b81911116_2 (e : Evidence) :
    review check_461b81911116_2 e = .unmet ↔ gap check_461b81911116_2 e :=
  gap_iff check_461b81911116_2 e
example : tests check_461b81911116_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三条（节选）　学生人身伤害事故预防应当坚持安全优先、多方配合、各司其职、各负其责的原则。
并列原则核对
-/
def check_9d2f422ff47c_3 : Rule := ⟨.principles, "学生人身伤害事故预防", "坚持", "安全优先", ["多方配合", "各司其职", "各负其责"]⟩
theorem rule_9d2f422ff47c_3 (e : Evidence) :
    review check_9d2f422ff47c_3 e = .unmet ↔ gap check_9d2f422ff47c_3 e :=
  gap_iff check_9d2f422ff47c_3 e
example : tests check_9d2f422ff47c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第七条（节选）　学生应当遵守法律、法规和学校的规章制度，
规定要求核对
-/
def check_9d2f422ff47c_7 : Rule := ⟨.provisions, "学生", "遵守", "法律、法规和学校的规章制度", []⟩
theorem rule_9d2f422ff47c_7 (e : Evidence) :
    review check_9d2f422ff47c_7 e = .unmet ↔ gap check_9d2f422ff47c_7 e :=
  gap_iff check_9d2f422ff47c_7 e
example : tests check_9d2f422ff47c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民应当遵守宪法、法律、法规和规章。
规定要求核对
-/
def check_39a4b2aab65b_4 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_39a4b2aab65b_4 (e : Evidence) :
    review check_39a4b2aab65b_4 e = .unmet ↔ gap check_39a4b2aab65b_4 e :=
  gap_iff check_39a4b2aab65b_4 e
example : tests check_39a4b2aab65b_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十四条（节选）　学校用于接送学生的车辆应当符合国家规定的标准。
标准规范核对
-/
def check_86fa7b368847_24 : Rule := ⟨.technical, "学校用于接送学生的车辆", "符合", "国家规定的标准", []⟩
theorem rule_86fa7b368847_24 (e : Evidence) :
    review check_86fa7b368847_24 e = .unmet ↔ gap check_86fa7b368847_24 e :=
  gap_iff check_86fa7b368847_24 e
example : tests check_86fa7b368847_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第八条（节选）　使用电子计算机进行会计核算的单位，所使用的会计核算软件及其生成的会计凭证、会计账簿、会计报表和其他会计资料，应当符合国家统一会计制度的规定。
规定要求核对
-/
def check_a645d43621d8_8 : Rule := ⟨.provisions, "使用电子计算机进行会计核算的单位，所使用的会计核算软件及其生成的会计凭证、会计账簿、会计报表和其他会计资料，", "符合", "国家统一会计制度的规定", []⟩
theorem rule_a645d43621d8_8 (e : Evidence) :
    review check_a645d43621d8_8 e = .unmet ↔ gap check_a645d43621d8_8 e :=
  gap_iff check_a645d43621d8_8 e
example : tests check_a645d43621d8_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十三条（节选）　公众使用公共文化设施、参与群众性文化体育活动，应当遵守公共文化设施、公共活动场所管理规定，
规定要求核对
-/
def check_09ac27ab7732_13 : Rule := ⟨.provisions, "公众使用公共文化设施、参与群众性文化体育活动，", "遵守", "公共文化设施、公共活动场所管理规定", []⟩
theorem rule_09ac27ab7732_13 (e : Evidence) :
    review check_09ac27ab7732_13 e = .unmet ↔ gap check_09ac27ab7732_13 e :=
  gap_iff check_09ac27ab7732_13 e
example : tests check_09ac27ab7732_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第六条（节选）　台湾同胞投资应当符合国家产业政策和投资导向要求，
规定要求核对
-/
def check_48b801e6f720_6 : Rule := ⟨.provisions, "台湾同胞投资", "符合", "国家产业政策和投资导向要求", []⟩
theorem rule_48b801e6f720_6 (e : Evidence) :
    review check_48b801e6f720_6 e = .unmet ↔ gap check_48b801e6f720_6 e :=
  gap_iff check_48b801e6f720_6 e
example : tests check_48b801e6f720_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十四条（节选）　商品的包装、说明文字必须符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_113011d98c25_14 : Rule := ⟨.technical, "商品的包装、说明文字", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_113011d98c25_14 (e : Evidence) :
    review check_113011d98c25_14 e = .unmet ↔ gap check_113011d98c25_14 e :=
  gap_iff check_113011d98c25_14 e
example : tests check_113011d98c25_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十条（节选）　土地利用年度计划应当符合国土空间规划，
规划方案核对
-/
def check_291b9d3cfd4d_10 : Rule := ⟨.planning, "土地利用年度计划", "符合", "国土空间规划", []⟩
theorem rule_291b9d3cfd4d_10 (e : Evidence) :
    review check_291b9d3cfd4d_10 e = .unmet ↔ gap check_291b9d3cfd4d_10 e :=
  gap_iff check_291b9d3cfd4d_10 e
example : tests check_291b9d3cfd4d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十六条（节选）　土地评估机构及其评估专业人员应当遵守法律、行政法规和评估准则、估价规程，
标准规范核对
-/
def check_291b9d3cfd4d_36 : Rule := ⟨.technical, "土地评估机构及其评估专业人员", "遵守", "法律、行政法规和评估准则、估价规程", []⟩
theorem rule_291b9d3cfd4d_36 (e : Evidence) :
    review check_291b9d3cfd4d_36 e = .unmet ↔ gap check_291b9d3cfd4d_36 e :=
  gap_iff check_291b9d3cfd4d_36 e
example : tests check_291b9d3cfd4d_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十六条（节选）　开发利用地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_291b9d3cfd4d_46 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_291b9d3cfd4d_46 (e : Evidence) :
    review check_291b9d3cfd4d_46 e = .unmet ↔ gap check_291b9d3cfd4d_46 e :=
  gap_iff check_291b9d3cfd4d_46 e
example : tests check_291b9d3cfd4d_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十三条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_b1c5fb2e22f5_13 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_b1c5fb2e22f5_13 (e : Evidence) :
    review check_b1c5fb2e22f5_13 e = .unmet ↔ gap check_b1c5fb2e22f5_13 e :=
  gap_iff check_b1c5fb2e22f5_13 e
example : tests check_b1c5fb2e22f5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_4067b4996b07_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_4067b4996b07_3 (e : Evidence) :
    review check_4067b4996b07_3 e = .unmet ↔ gap check_4067b4996b07_3 e :=
  gap_iff check_4067b4996b07_3 e
example : tests check_4067b4996b07_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十一条（节选）　女职工所在单位应当执行国家有关女职工保健和劳动保护规定，
规定要求核对
-/
def check_d836c11ece02_21 : Rule := ⟨.provisions, "女职工所在单位", "执行", "国家有关女职工保健和劳动保护规定", []⟩
theorem rule_d836c11ece02_21 (e : Evidence) :
    review check_d836c11ece02_21 e = .unmet ↔ gap check_d836c11ece02_21 e :=
  gap_iff check_d836c11ece02_21 e
example : tests check_d836c11ece02_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十二条（节选）　从事雷电灾害防护装置检测、防雷工程专业设计和施工，应当遵守国家有关防雷减灾的规定，
规定要求核对
-/
def check_33a8cb61dc35_22 : Rule := ⟨.provisions, "从事雷电灾害防护装置检测、防雷工程专业设计和施工，", "遵守", "国家有关防雷减灾的规定", []⟩
theorem rule_33a8cb61dc35_22 (e : Evidence) :
    review check_33a8cb61dc35_22 e = .unmet ↔ gap check_33a8cb61dc35_22 e :=
  gap_iff check_33a8cb61dc35_22 e
example : tests check_33a8cb61dc35_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十四条（节选）　兴建水利水电、防治水害、整治河道的工程和拦河、跨河、穿河、穿堤、临河的闸坝、桥梁、码头、道路、渡口、取水口、排污口等设施及铺设跨河管道、电缆，必须符合国家规定的防洪标准、通航标准和其他有关技术要求。
标准规范核对
-/
def check_85db4955626b_14 : Rule := ⟨.technical, "兴建水利水电、防治水害、整治河道的工程和拦河、跨河、穿河、穿堤、临河的闸坝、桥梁、码头、道路、渡口、取水口、排污口等设施及铺设跨河管道、电缆，", "符合", "国家规定的防洪标准、通航标准和其他有关技术要求", []⟩
theorem rule_85db4955626b_14 (e : Evidence) :
    review check_85db4955626b_14 e = .unmet ↔ gap check_85db4955626b_14 e :=
  gap_iff check_85db4955626b_14 e
example : tests check_85db4955626b_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十二条（节选）　建设工程的消防设计、施工必须符合国家工程建设消防技术标准。
标准规范核对
-/
def check_043552042f00_22 : Rule := ⟨.technical, "建设工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_043552042f00_22 (e : Evidence) :
    review check_043552042f00_22 e = .unmet ↔ gap check_043552042f00_22 e :=
  gap_iff check_043552042f00_22 e
example : tests check_043552042f00_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十一条（节选）　储存可燃物资的仓库必须执行消防技术标准和管理规定。
规定要求核对
-/
def check_043552042f00_31 : Rule := ⟨.provisions, "储存可燃物资的仓库", "执行", "消防技术标准和管理规定", []⟩
theorem rule_043552042f00_31 (e : Evidence) :
    review check_043552042f00_31 e = .unmet ↔ gap check_043552042f00_31 e :=
  gap_iff check_043552042f00_31 e
example : tests check_043552042f00_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十二条（节选）　学校、福利院、托幼机构、养老机构和医院等场所应当执行消防技术标准和有关管理规定，
规定要求核对
-/
def check_043552042f00_32 : Rule := ⟨.provisions, "学校、福利院、托幼机构、养老机构和医院等场所", "执行", "消防技术标准和有关管理规定", []⟩
theorem rule_043552042f00_32 (e : Evidence) :
    review check_043552042f00_32 e = .unmet ↔ gap check_043552042f00_32 e :=
  gap_iff check_043552042f00_32 e
example : tests check_043552042f00_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第七条（节选）　港口规划应当符合城镇体系规划，
规划方案核对
-/
def check_45418695b22d_7 : Rule := ⟨.planning, "港口规划", "符合", "城镇体系规划", []⟩
theorem rule_45418695b22d_7 (e : Evidence) :
    review check_45418695b22d_7 e = .unmet ↔ gap check_45418695b22d_7 e :=
  gap_iff check_45418695b22d_7 e
example : tests check_45418695b22d_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第二十四条（节选）　港口经营应当遵循公正、公平和诚实信用的原则，
并列原则核对
-/
def check_45418695b22d_24 : Rule := ⟨.principles, "港口经营", "遵循", "公正", ["公平和诚实信用"]⟩
theorem rule_45418695b22d_24 (e : Evidence) :
    review check_45418695b22d_24 e = .unmet ↔ gap check_45418695b22d_24 e :=
  gap_iff check_45418695b22d_24 e
example : tests check_45418695b22d_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十六条（节选）　医疗机构临床用血应当遵循合理、科学的原则，
并列原则核对
-/
def check_47a5c4ea0190_26 : Rule := ⟨.principles, "医疗机构临床用血", "遵循", "合理", ["科学"]⟩
theorem rule_47a5c4ea0190_26 (e : Evidence) :
    review check_47a5c4ea0190_26 e = .unmet ↔ gap check_47a5c4ea0190_26 e :=
  gap_iff check_47a5c4ea0190_26 e
example : tests check_47a5c4ea0190_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十八条（节选）　进行地震安全性评价，必须遵守国务院地震行政主管部门颁布的技术规范和要求，
规定要求核对
-/
def check_119536dbe657_18 : Rule := ⟨.provisions, "进行地震安全性评价，", "遵守", "国务院地震行政主管部门颁布的技术规范和要求", []⟩
theorem rule_119536dbe657_18 (e : Evidence) :
    review check_119536dbe657_18 e = .unmet ↔ gap check_119536dbe657_18 e :=
  gap_iff check_119536dbe657_18 e
example : tests check_119536dbe657_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第七条（节选）　设立高等学校，应当符合高等教育发展规划，
规划方案核对
-/
def check_d743c0f69e36_7 : Rule := ⟨.planning, "设立高等学校，", "符合", "高等教育发展规划", []⟩
theorem rule_d743c0f69e36_7 (e : Evidence) :
    review check_d743c0f69e36_7 e = .unmet ↔ gap check_d743c0f69e36_7 e :=
  gap_iff check_d743c0f69e36_7 e
example : tests check_d743c0f69e36_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第四条（节选）　崀山风景名胜区的保护、建设和管理，应当遵循科学规划、统一管理、严格保护、永续利用的原则，
并列原则核对
-/
def check_a7a7aa1d3ac1_4 : Rule := ⟨.principles, "崀山风景名胜区的保护、建设和管理，", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_a7a7aa1d3ac1_4 (e : Evidence) :
    review check_a7a7aa1d3ac1_4 e = .unmet ↔ gap check_a7a7aa1d3ac1_4 e :=
  gap_iff check_a7a7aa1d3ac1_4 e
example : tests check_a7a7aa1d3ac1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十四条（节选）　废水、废气和噪音的排放，必须符合国家标准。
标准规范核对
-/
def check_a7a7aa1d3ac1_14 : Rule := ⟨.technical, "废水、废气和噪音的排放，", "符合", "国家标准", []⟩
theorem rule_a7a7aa1d3ac1_14 (e : Evidence) :
    review check_a7a7aa1d3ac1_14 e = .unmet ↔ gap check_a7a7aa1d3ac1_14 e :=
  gap_iff check_a7a7aa1d3ac1_14 e
example : tests check_a7a7aa1d3ac1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十三条（节选）　勘察设计业务的发包与承包，应当执行国家和省的勘察设计取费标准；
标准规范核对
-/
def check_3a45e4edce13_23 : Rule := ⟨.technical, "勘察设计业务的发包与承包，", "执行", "国家和省的勘察设计取费标准", []⟩
theorem rule_3a45e4edce13_23 (e : Evidence) :
    review check_3a45e4edce13_23 e = .unmet ↔ gap check_3a45e4edce13_23 e :=
  gap_iff check_3a45e4edce13_23 e
example : tests check_3a45e4edce13_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十九条（节选）　编制投资估算、概算文件，必须符合国家、省以及项目所在地的计价规定。
规定要求核对
-/
def check_3a45e4edce13_29 : Rule := ⟨.provisions, "编制投资估算、概算文件，", "符合", "国家、省以及项目所在地的计价规定", []⟩
theorem rule_3a45e4edce13_29 (e : Evidence) :
    review check_3a45e4edce13_29 e = .unmet ↔ gap check_3a45e4edce13_29 e :=
  gap_iff check_3a45e4edce13_29 e
example : tests check_3a45e4edce13_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十六条（节选）　设计应当符合规划要求，
规划方案核对
-/
def check_3a45e4edce13_36 : Rule := ⟨.planning, "设计", "符合", "规划要求", []⟩
theorem rule_3a45e4edce13_36 (e : Evidence) :
    review check_3a45e4edce13_36 e = .unmet ↔ gap check_3a45e4edce13_36 e :=
  gap_iff check_3a45e4edce13_36 e
example : tests check_3a45e4edce13_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三条（节选）　从事建设工程监理活动，应当遵循客观、公正、科学和诚实信用的原则。
并列原则核对
-/
def check_abcd02e455d4_3 : Rule := ⟨.principles, "从事建设工程监理活动，", "遵循", "客观", ["公正", "科学和诚实信用"]⟩
theorem rule_abcd02e455d4_3 (e : Evidence) :
    review check_abcd02e455d4_3 e = .unmet ↔ gap check_abcd02e455d4_3 e :=
  gap_iff check_abcd02e455d4_3 e
example : tests check_abcd02e455d4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第七条（节选）　开发区的设立、升级以及规划面积和区位调整，应当符合全省开发区总体规划要求，
规划方案核对
-/
def check_119c4f63454a_7 : Rule := ⟨.planning, "开发区的设立、升级以及规划面积和区位调整，", "符合", "全省开发区总体规划要求", []⟩
theorem rule_119c4f63454a_7 (e : Evidence) :
    review check_119c4f63454a_7 e = .unmet ↔ gap check_119c4f63454a_7 e :=
  gap_iff check_119c4f63454a_7 e
example : tests check_119c4f63454a_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第三条（节选）　教育督导应当坚持实事求是和公开、公平、公正的原则。
并列原则核对
-/
def check_af5d1b19f8e4_3 : Rule := ⟨.principles, "教育督导", "坚持", "实事求是和公开", ["公平", "公正"]⟩
theorem rule_af5d1b19f8e4_3 (e : Evidence) :
    review check_af5d1b19f8e4_3 e = .unmet ↔ gap check_af5d1b19f8e4_3 e :=
  gap_iff check_af5d1b19f8e4_3 e
example : tests check_af5d1b19f8e4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十一条（节选）　新建预拌混凝土、预拌砂浆生产项目应当符合散装水泥发展规划；
规划方案核对
-/
def check_b23c350477b5_11 : Rule := ⟨.planning, "新建预拌混凝土、预拌砂浆生产项目", "符合", "散装水泥发展规划", []⟩
theorem rule_b23c350477b5_11 (e : Evidence) :
    review check_b23c350477b5_11 e = .unmet ↔ gap check_b23c350477b5_11 e :=
  gap_iff check_b23c350477b5_11 e
example : tests check_b23c350477b5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十八条（节选）　散装水泥、预拌混凝土、预拌砂浆、水泥制品的生产、运输和使用以及施工现场机器搅拌混凝土、砂浆，应当符合环境保护和市容环境卫生管理规定，
规定要求核对
-/
def check_b23c350477b5_18 : Rule := ⟨.provisions, "散装水泥、预拌混凝土、预拌砂浆、水泥制品的生产、运输和使用以及施工现场机器搅拌混凝土、砂浆，", "符合", "环境保护和市容环境卫生管理规定", []⟩
theorem rule_b23c350477b5_18 (e : Evidence) :
    review check_b23c350477b5_18 e = .unmet ↔ gap check_b23c350477b5_18 e :=
  gap_iff check_b23c350477b5_18 e
example : tests check_b23c350477b5_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十八条（节选）　新型墙体材料应当符合产品质量标准，
标准规范核对
-/
def check_3c67da2c6372_18 : Rule := ⟨.technical, "新型墙体材料", "符合", "产品质量标准", []⟩
theorem rule_3c67da2c6372_18 (e : Evidence) :
    review check_3c67da2c6372_18 e = .unmet ↔ gap check_3c67da2c6372_18 e :=
  gap_iff check_3c67da2c6372_18 e
example : tests check_3c67da2c6372_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第八条（节选）　养老服务机构、居家社区养老服务场所以及提供养老服务的其他机构、场所，应当符合无障碍标准，
标准规范核对
-/
def check_16f71831bde0_8 : Rule := ⟨.technical, "养老服务机构、居家社区养老服务场所以及提供养老服务的其他机构、场所，", "符合", "无障碍标准", []⟩
theorem rule_16f71831bde0_8 (e : Evidence) :
    review check_16f71831bde0_8 e = .unmet ↔ gap check_16f71831bde0_8 e :=
  gap_iff check_16f71831bde0_8 e
example : tests check_16f71831bde0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十二条（节选）　食用林产品生产、加工企业和农民专业合作经济组织在林产品初级加工、保鲜、储存、运输过程中使用的保鲜剂、防腐剂等添加剂和包装材料，应当符合国家有关质量安全强制性技术规范。
标准规范核对
-/
def check_476285bee129_12 : Rule := ⟨.technical, "食用林产品生产、加工企业和农民专业合作经济组织在林产品初级加工、保鲜、储存、运输过程中使用的保鲜剂、防腐剂等添加剂和包装材料，", "符合", "国家有关质量安全强制性技术规范", []⟩
theorem rule_476285bee129_12 (e : Evidence) :
    review check_476285bee129_12 e = .unmet ↔ gap check_476285bee129_12 e :=
  gap_iff check_476285bee129_12 e
example : tests check_476285bee129_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第九条（节选）　档案馆的设置、变更和管理应当符合国家有关规定。
规定要求核对
-/
def check_8a4430e6e9e7_9 : Rule := ⟨.provisions, "档案馆的设置、变更和管理", "符合", "国家有关规定", []⟩
theorem rule_8a4430e6e9e7_9 (e : Evidence) :
    review check_8a4430e6e9e7_9 e = .unmet ↔ gap check_8a4430e6e9e7_9 e :=
  gap_iff check_8a4430e6e9e7_9 e
example : tests check_8a4430e6e9e7_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十七条（节选）　森林公园的建设，应当符合森林公园总体规划。
规划方案核对
-/
def check_38973eedc423_17 : Rule := ⟨.planning, "森林公园的建设，", "符合", "森林公园总体规划", []⟩
theorem rule_38973eedc423_17 (e : Evidence) :
    review check_38973eedc423_17 e = .unmet ↔ gap check_38973eedc423_17 e :=
  gap_iff check_38973eedc423_17 e
example : tests check_38973eedc423_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四条（节选）　武陵源世界自然遗产保护应当坚持科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_74947b0dd3d5_4 : Rule := ⟨.principles, "武陵源世界自然遗产保护", "坚持", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_74947b0dd3d5_4 (e : Evidence) :
    review check_74947b0dd3d5_4 e = .unmet ↔ gap check_74947b0dd3d5_4 e :=
  gap_iff check_74947b0dd3d5_4 e
example : tests check_74947b0dd3d5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十一条（节选）　任何单位和个人在武陵源世界自然遗产保护范围内占用土地进行建设，都必须符合土地利用总体规划和《武陵源风景名胜区总体规划》及其景区详细规划。
规划方案核对
-/
def check_74947b0dd3d5_31 : Rule := ⟨.planning, "任何单位和个人在武陵源世界自然遗产保护范围内占用土地进行建设，都", "符合", "土地利用总体规划和《武陵源风景名胜区总体规划》及其景区详细规划", []⟩
theorem rule_74947b0dd3d5_31 (e : Evidence) :
    review check_74947b0dd3d5_31 e = .unmet ↔ gap check_74947b0dd3d5_31 e :=
  gap_iff check_74947b0dd3d5_31 e
example : tests check_74947b0dd3d5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十九条（节选）　取得经营权的单位、个人在经营过程中应当遵守法律、法规的规定，
规定要求核对
-/
def check_98fe292538e0_19 : Rule := ⟨.provisions, "取得经营权的单位、个人在经营过程中", "遵守", "法律、法规的规定", []⟩
theorem rule_98fe292538e0_19 (e : Evidence) :
    review check_98fe292538e0_19 e = .unmet ↔ gap check_98fe292538e0_19 e :=
  gap_iff check_98fe292538e0_19 e
example : tests check_98fe292538e0_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十一条（节选）　从事水文监测活动的单位、个人应当遵守国家和省水文技术标准、规范和规程，
标准规范核对
-/
def check_989158f71ca5_11 : Rule := ⟨.technical, "从事水文监测活动的单位、个人", "遵守", "国家和省水文技术标准、规范和规程", []⟩
theorem rule_989158f71ca5_11 (e : Evidence) :
    review check_989158f71ca5_11 e = .unmet ↔ gap check_989158f71ca5_11 e :=
  gap_iff check_989158f71ca5_11 e
example : tests check_989158f71ca5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十七条（节选）　设立专用水文测站应当符合本省水文事业发展规划，
规划方案核对
-/
def check_989158f71ca5_17 : Rule := ⟨.planning, "设立专用水文测站", "符合", "本省水文事业发展规划", []⟩
theorem rule_989158f71ca5_17 (e : Evidence) :
    review check_989158f71ca5_17 e = .unmet ↔ gap check_989158f71ca5_17 e :=
  gap_iff check_989158f71ca5_17 e
example : tests check_989158f71ca5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十五条（节选）　设区的市（自治州）、县（市、区）饮用水水源保护区的划定和调整应当符合国家和省有关规定。
规定要求核对
-/
def check_dae270e2313d_35 : Rule := ⟨.provisions, "设区的市（自治州）、县（市、区）饮用水水源保护区的划定和调整", "符合", "国家和省有关规定", []⟩
theorem rule_dae270e2313d_35 (e : Evidence) :
    review check_dae270e2313d_35 e = .unmet ↔ gap check_dae270e2313d_35 e :=
  gap_iff check_dae270e2313d_35 e
example : tests check_dae270e2313d_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第三条（节选）　水能资源的开发利用，应当坚持统筹规划、合理开发、保护生态、统一管理的原则。
并列原则核对
-/
def check_f565fc4ebdf5_3 : Rule := ⟨.principles, "水能资源的开发利用，", "坚持", "统筹规划", ["合理开发", "保护生态", "统一管理"]⟩
theorem rule_f565fc4ebdf5_3 (e : Evidence) :
    review check_f565fc4ebdf5_3 e = .unmet ↔ gap check_f565fc4ebdf5_3 e :=
  gap_iff check_f565fc4ebdf5_3 e
example : tests check_f565fc4ebdf5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第四条（节选）　河道采砂管理应当遵循保护优先、科学规划、有序开采、严格监管的原则。
并列原则核对
-/
def check_21f949f58c39_4 : Rule := ⟨.principles, "河道采砂管理", "遵循", "保护优先", ["科学规划", "有序开采", "严格监管"]⟩
theorem rule_21f949f58c39_4 (e : Evidence) :
    review check_21f949f58c39_4 e = .unmet ↔ gap check_21f949f58c39_4 e :=
  gap_iff check_21f949f58c39_4 e
example : tests check_21f949f58c39_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十条（节选）　企业生产、销售的货运车辆的外廓尺寸、轴荷和质量等应当符合国家有关机动车安全技术标准。
标准规范核对
-/
def check_58d2dc9e7847_10 : Rule := ⟨.technical, "企业生产、销售的货运车辆的外廓尺寸、轴荷和质量等", "符合", "国家有关机动车安全技术标准", []⟩
theorem rule_58d2dc9e7847_10 (e : Evidence) :
    review check_58d2dc9e7847_10 e = .unmet ↔ gap check_58d2dc9e7847_10 e :=
  gap_iff check_58d2dc9e7847_10 e
example : tests check_58d2dc9e7847_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十条（节选）　洞庭湖生态保护红线划定、永久基本农田划定、城镇开发边界划定应当满足防洪设施建设管理要求，
规定要求核对
-/
def check_d5d34d1941fb_20 : Rule := ⟨.provisions, "洞庭湖生态保护红线划定、永久基本农田划定、城镇开发边界划定", "满足", "防洪设施建设管理要求", []⟩
theorem rule_d5d34d1941fb_20 (e : Evidence) :
    review check_d5d34d1941fb_20 e = .unmet ↔ gap check_d5d34d1941fb_20 e :=
  gap_iff check_d5d34d1941fb_20 e
example : tests check_d5d34d1941fb_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第三条（节选）　洞庭湖区水利管理应当遵循统一规划、分级管理、科学利用、严格保护和协调发展的原则。
并列原则核对
-/
def check_ef5783cf724e_3 : Rule := ⟨.principles, "洞庭湖区水利管理", "遵循", "统一规划", ["分级管理", "科学利用", "严格保护和协调发展"]⟩
theorem rule_ef5783cf724e_3 (e : Evidence) :
    review check_ef5783cf724e_3 e = .unmet ↔ gap check_ef5783cf724e_3 e :=
  gap_iff check_ef5783cf724e_3 e
example : tests check_ef5783cf724e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十条（节选）　在洞庭湖区水域、滩地、岸线内进行开发活动，应当符合法律法规的规定和洞庭湖区综合治理规划以及有关专业规划的要求。
规划方案核对
-/
def check_ef5783cf724e_10 : Rule := ⟨.planning, "在洞庭湖区水域、滩地、岸线内进行开发活动，", "符合", "法律法规的规定和洞庭湖区综合治理规划以及有关专业规划的要求", []⟩
theorem rule_ef5783cf724e_10 (e : Evidence) :
    review check_ef5783cf724e_10 e = .unmet ↔ gap check_ef5783cf724e_10 e :=
  gap_iff check_ef5783cf724e_10 e
example : tests check_ef5783cf724e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十七条（节选）　在河道管理范围内修建桥梁、码头和其他拦河、跨河、临河建（构）筑物，铺设跨河管道、缆线，应当符合国家规定的防洪标准、洲滩岸线利用规划、航运要求和其他有关技术要求；
标准规范核对
-/
def check_ef5783cf724e_17 : Rule := ⟨.technical, "在河道管理范围内修建桥梁、码头和其他拦河、跨河、临河建（构）筑物，铺设跨河管道、缆线，", "符合", "国家规定的防洪标准、洲滩岸线利用规划、航运要求和其他有关技术要求", []⟩
theorem rule_ef5783cf724e_17 (e : Evidence) :
    review check_ef5783cf724e_17 e = .unmet ↔ gap check_ef5783cf724e_17 e :=
  gap_iff check_ef5783cf724e_17 e
example : tests check_ef5783cf724e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第四条（节选）　任何单位和个人在地理信息采集、处理、存储、传输和应用中，应当遵守法律法规和相关保密规定，
规定要求核对
-/
def check_9f50402cc913_4 : Rule := ⟨.provisions, "任何单位和个人在地理信息采集、处理、存储、传输和应用中，", "遵守", "法律法规和相关保密规定", []⟩
theorem rule_9f50402cc913_4 (e : Evidence) :
    review check_9f50402cc913_4 e = .unmet ↔ gap check_9f50402cc913_4 e :=
  gap_iff check_9f50402cc913_4 e
example : tests check_9f50402cc913_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第三条（节选）　涉案物价格认定应当遵循依法、公正、科学、效率的原则。
并列原则核对
-/
def check_98b21cedf5d7_3 : Rule := ⟨.principles, "涉案物价格认定", "遵循", "依法", ["公正", "科学", "效率"]⟩
theorem rule_98b21cedf5d7_3 (e : Evidence) :
    review check_98b21cedf5d7_3 e = .unmet ↔ gap check_98b21cedf5d7_3 e :=
  gap_iff check_98b21cedf5d7_3 e
example : tests check_98b21cedf5d7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十一条（节选）　渔船作业、航行，必须遵守国家和省有关渔船、渔港安全监督管理和渔船检验的规定。
规定要求核对
-/
def check_120c656d809b_21 : Rule := ⟨.provisions, "渔船作业、航行，", "遵守", "国家和省有关渔船、渔港安全监督管理和渔船检验的规定", []⟩
theorem rule_120c656d809b_21 (e : Evidence) :
    review check_120c656d809b_21 e = .unmet ↔ gap check_120c656d809b_21 e :=
  gap_iff check_120c656d809b_21 e
example : tests check_120c656d809b_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第八条（节选）　燃气工程设计必须符合工程建设强制性标准和消防、安全生产、抗震、防雷、防洪、环境保护的要求，
规定要求核对
-/
def check_f34796336f02_8 : Rule := ⟨.provisions, "燃气工程设计", "符合", "工程建设强制性标准和消防、安全生产、抗震、防雷、防洪、环境保护的要求", []⟩
theorem rule_f34796336f02_8 (e : Evidence) :
    review check_f34796336f02_8 e = .unmet ↔ gap check_f34796336f02_8 e :=
  gap_iff check_f34796336f02_8 e
example : tests check_f34796336f02_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第八条（节选）　屠宰生猪排放的废水、废气、噪声和产生的固体废物等应当符合国家、省规定的相关标准。
标准规范核对
-/
def check_05bbd60d7081_8 : Rule := ⟨.technical, "屠宰生猪排放的废水、废气、噪声和产生的固体废物等", "符合", "国家、省规定的相关标准", []⟩
theorem rule_05bbd60d7081_8 (e : Evidence) :
    review check_05bbd60d7081_8 e = .unmet ↔ gap check_05bbd60d7081_8 e :=
  gap_iff check_05bbd60d7081_8 e
example : tests check_05bbd60d7081_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十条（节选）　建设电力设施应当坚持保护耕地、节约利用土地的原则，
并列原则核对
-/
def check_bde946273f03_10 : Rule := ⟨.principles, "建设电力设施", "坚持", "保护耕地", ["节约利用土地"]⟩
theorem rule_bde946273f03_10 (e : Evidence) :
    review check_bde946273f03_10 e = .unmet ↔ gap check_bde946273f03_10 e :=
  gap_iff check_bde946273f03_10 e
example : tests check_bde946273f03_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三条（节选）　社会信用体系建设工作应当坚持政府推动、社会共建、信息共享、保护权益、奖惩结合的原则。
并列原则核对
-/
def check_891491d45673_3 : Rule := ⟨.principles, "社会信用体系建设工作", "坚持", "政府推动", ["社会共建", "信息共享", "保护权益", "奖惩结合"]⟩
theorem rule_891491d45673_3 (e : Evidence) :
    review check_891491d45673_3 e = .unmet ↔ gap check_891491d45673_3 e :=
  gap_iff check_891491d45673_3 e
example : tests check_891491d45673_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文节选
第四条（节选）　社区居家养老助餐服务提供者应当遵守食品安全、安全生产、养老服务等方面的有关规定和标准，
标准规范核对
-/
def check_444a93d7f56a_4 : Rule := ⟨.technical, "社区居家养老助餐服务提供者", "遵守", "食品安全、安全生产、养老服务等方面的有关规定和标准", []⟩
theorem rule_444a93d7f56a_4 (e : Evidence) :
    review check_444a93d7f56a_4 e = .unmet ↔ gap check_444a93d7f56a_4 e :=
  gap_iff check_444a93d7f56a_4 e
example : tests check_444a93d7f56a_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第七条（节选）　露天焚烧秸秆应当遵守相关法律法规，
规定要求核对
-/
def check_021985285fb8_7 : Rule := ⟨.provisions, "露天焚烧秸秆", "遵守", "相关法律法规", []⟩
theorem rule_021985285fb8_7 (e : Evidence) :
    review check_021985285fb8_7 e = .unmet ↔ gap check_021985285fb8_7 e :=
  gap_iff check_021985285fb8_7 e
example : tests check_021985285fb8_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二条（节选）　细胞和基因技术、产品应当符合《中华人民共和国标准化法》规定的标准化要求，
规定要求核对
-/
def check_872ae7fb70a9_2 : Rule := ⟨.provisions, "细胞和基因技术、产品", "符合", "《中华人民共和国标准化法》规定的标准化要求", []⟩
theorem rule_872ae7fb70a9_2 (e : Evidence) :
    review check_872ae7fb70a9_2 e = .unmet ↔ gap check_872ae7fb70a9_2 e :=
  gap_iff check_872ae7fb70a9_2 e
example : tests check_872ae7fb70a9_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三条（节选）　促进细胞和基因产业的发展应当坚持科学规范、符合伦理、安全审慎、优化服务的原则。
并列原则核对
-/
def check_872ae7fb70a9_3 : Rule := ⟨.principles, "促进细胞和基因产业的发展", "坚持", "科学规范", ["符合伦理", "安全审慎", "优化服务"]⟩
theorem rule_872ae7fb70a9_3 (e : Evidence) :
    review check_872ae7fb70a9_3 e = .unmet ↔ gap check_872ae7fb70a9_3 e :=
  gap_iff check_872ae7fb70a9_3 e
example : tests check_872ae7fb70a9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十六条（节选）　细胞和基因产品的生产应当符合国家关于药品、医疗器械生产质量管理的有关规定以及相关附录的要求。
规定要求核对
-/
def check_872ae7fb70a9_26 : Rule := ⟨.provisions, "细胞和基因产品的生产", "符合", "国家关于药品、医疗器械生产质量管理的有关规定以及相关附录的要求", []⟩
theorem rule_872ae7fb70a9_26 (e : Evidence) :
    review check_872ae7fb70a9_26 e = .unmet ↔ gap check_872ae7fb70a9_26 e :=
  gap_iff check_872ae7fb70a9_26 e
example : tests check_872ae7fb70a9_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十八条（节选）　建设、设计、施工、监理单位应当遵守建筑工程质量、安全生产相关法律法规的规定，
规定要求核对
-/
def check_373c4c22b665_18 : Rule := ⟨.provisions, "建设、设计、施工、监理单位", "遵守", "建筑工程质量、安全生产相关法律法规的规定", []⟩
theorem rule_373c4c22b665_18 (e : Evidence) :
    review check_373c4c22b665_18 e = .unmet ↔ gap check_373c4c22b665_18 e :=
  gap_iff check_373c4c22b665_18 e
example : tests check_373c4c22b665_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十四条（节选）　作为肥料直接施入耕地的污泥、粉煤灰及城乡生活垃圾等，应当符合国家有关标准。
标准规范核对
-/
def check_76716ab7445e_14 : Rule := ⟨.technical, "作为肥料直接施入耕地的污泥、粉煤灰及城乡生活垃圾等，", "符合", "国家有关标准", []⟩
theorem rule_76716ab7445e_14 (e : Evidence) :
    review check_76716ab7445e_14 e = .unmet ↔ gap check_76716ab7445e_14 e :=
  gap_iff check_76716ab7445e_14 e
example : tests check_76716ab7445e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省茶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018413719d87237a
原文节选
第五条（节选）　茶叶生产、加工应当遵守有关食品安全国家标准。
标准规范核对
-/
def check_acd13ab3f000_5 : Rule := ⟨.technical, "茶叶生产、加工", "遵守", "有关食品安全国家标准", []⟩
theorem rule_acd13ab3f000_5 (e : Evidence) :
    review check_acd13ab3f000_5 e = .unmet ↔ gap check_acd13ab3f000_5 e :=
  gap_iff check_acd13ab3f000_5 e
example : tests check_acd13ab3f000_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第三条（节选）　行政执法监督工作应当遵循合法公正、程序正当、有错必纠、监督为民的原则，
并列原则核对
-/
def check_2212b37bff8f_3 : Rule := ⟨.principles, "行政执法监督工作", "遵循", "合法公正", ["程序正当", "有错必纠", "监督为民"]⟩
theorem rule_2212b37bff8f_3 (e : Evidence) :
    review check_2212b37bff8f_3 e = .unmet ↔ gap check_2212b37bff8f_3 e :=
  gap_iff check_2212b37bff8f_3 e
example : tests check_2212b37bff8f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第五条（节选）　编制通信基础设施专项规划，应当符合城市总体规划、县城总体规划和土地利用总体规划，
规划方案核对
-/
def check_7fc5fe70fe96_5 : Rule := ⟨.planning, "编制通信基础设施专项规划，", "符合", "城市总体规划、县城总体规划和土地利用总体规划", []⟩
theorem rule_7fc5fe70fe96_5 (e : Evidence) :
    review check_7fc5fe70fe96_5 e = .unmet ↔ gap check_7fc5fe70fe96_5 e :=
  gap_iff check_7fc5fe70fe96_5 e
example : tests check_7fc5fe70fe96_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第三十九条（节选）　通信业务经营者建设移动通信基站应当符合国家电磁辐射安全标准，
标准规范核对
-/
def check_7fc5fe70fe96_39 : Rule := ⟨.technical, "通信业务经营者建设移动通信基站", "符合", "国家电磁辐射安全标准", []⟩
theorem rule_7fc5fe70fe96_39 (e : Evidence) :
    review check_7fc5fe70fe96_39 e = .unmet ↔ gap check_7fc5fe70fe96_39 e :=
  gap_iff check_7fc5fe70fe96_39 e
example : tests check_7fc5fe70fe96_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三条（节选）　发展通用航空应当遵循安全第一、统筹协调、创新驱动、绿色发展的原则，
并列原则核对
-/
def check_32d2c9be3bea_3 : Rule := ⟨.principles, "发展通用航空", "遵循", "安全第一", ["统筹协调", "创新驱动", "绿色发展"]⟩
theorem rule_32d2c9be3bea_3 (e : Evidence) :
    review check_32d2c9be3bea_3 e = .unmet ↔ gap check_32d2c9be3bea_3 e :=
  gap_iff check_32d2c9be3bea_3 e
example : tests check_32d2c9be3bea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第三条（节选）　编制和实施长株潭城市群区域规划，应当坚持城乡统筹、经济和社会协调发展的原则，
并列原则核对
-/
def check_e14b7212c4f1_3 : Rule := ⟨.principles, "编制和实施长株潭城市群区域规划，", "坚持", "城乡统筹", ["经济和社会协调发展"]⟩
theorem rule_e14b7212c4f1_3 (e : Evidence) :
    review check_e14b7212c4f1_3 e = .unmet ↔ gap check_e14b7212c4f1_3 e :=
  gap_iff check_e14b7212c4f1_3 e
example : tests check_e14b7212c4f1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十四条（节选）　在限制开发区内，应当坚持保护优先、适度开发的原则，
并列原则核对
-/
def check_e14b7212c4f1_14 : Rule := ⟨.principles, "在限制开发区内，", "坚持", "保护优先", ["适度开发"]⟩
theorem rule_e14b7212c4f1_14 (e : Evidence) :
    review check_e14b7212c4f1_14 e = .unmet ↔ gap check_e14b7212c4f1_14 e :=
  gap_iff check_e14b7212c4f1_14 e
example : tests check_e14b7212c4f1_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第七条（节选）　绿心内的农村集体经济组织成员住宅建设应当符合村庄规划，
规划方案核对
-/
def check_a82c2c0dc2e1_7 : Rule := ⟨.planning, "绿心内的农村集体经济组织成员住宅建设", "符合", "村庄规划", []⟩
theorem rule_a82c2c0dc2e1_7 (e : Evidence) :
    review check_a82c2c0dc2e1_7 e = .unmet ↔ gap check_a82c2c0dc2e1_7 e :=
  gap_iff check_a82c2c0dc2e1_7 e
example : tests check_a82c2c0dc2e1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第十八条（节选）　韶山风景名胜区内的建设项目应当符合韶山风景名胜区规划要求；
规划方案核对
-/
def check_0810c7e216df_18 : Rule := ⟨.planning, "韶山风景名胜区内的建设项目", "符合", "韶山风景名胜区规划要求", []⟩
theorem rule_0810c7e216df_18 (e : Evidence) :
    review check_0810c7e216df_18 e = .unmet ↔ gap check_0810c7e216df_18 e :=
  gap_iff check_0810c7e216df_18 e
example : tests check_0810c7e216df_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十七条（节选）　风景名胜区内的建设项目应当符合经批准的风景名胜区规划，
规划方案核对
-/
def check_5c502569772d_27 : Rule := ⟨.planning, "风景名胜区内的建设项目", "符合", "经批准的风景名胜区规划", []⟩
theorem rule_5c502569772d_27 (e : Evidence) :
    review check_5c502569772d_27 e = .unmet ↔ gap check_5c502569772d_27 e :=
  gap_iff check_5c502569772d_27 e
example : tests check_5c502569772d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十条（节选）　高速公路规划与建设应当遵守相关法律法规，
规定要求核对
-/
def check_d85874de50f2_10 : Rule := ⟨.provisions, "高速公路规划与建设", "遵守", "相关法律法规", []⟩
theorem rule_d85874de50f2_10 (e : Evidence) :
    review check_d85874de50f2_10 e = .unmet ↔ gap check_d85874de50f2_10 e :=
  gap_iff check_d85874de50f2_10 e
example : tests check_d85874de50f2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
