import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十二条（节选）　建设收费公路应当符合国家和省公路发展规划，
规划方案核对
-/
def check_2767d51d3de0_32 : Rule := ⟨.planning, "建设收费公路", "符合", "国家和省公路发展规划", []⟩
theorem rule_2767d51d3de0_32 (e : Evidence) :
    review check_2767d51d3de0_32 e = .unmet ↔ gap check_2767d51d3de0_32 e :=
  gap_iff check_2767d51d3de0_32 e
example : tests check_2767d51d3de0_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三十四条（节选）　使用无线电发射设备实施技术防范，应当符合《中华人民共和国无线电管理条例》等法律、法规的规定。
规定要求核对
-/
def check_2734ba00ba2a_34 : Rule := ⟨.provisions, "使用无线电发射设备实施技术防范，", "符合", "《中华人民共和国无线电管理条例》等法律、法规的规定", []⟩
theorem rule_2734ba00ba2a_34 (e : Evidence) :
    review check_2734ba00ba2a_34 e = .unmet ↔ gap check_2734ba00ba2a_34 e :=
  gap_iff check_2734ba00ba2a_34 e
example : tests check_2734ba00ba2a_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十条（节选）　开发利用地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_151546df6503_50 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_151546df6503_50 (e : Evidence) :
    review check_151546df6503_50 e = .unmet ↔ gap check_151546df6503_50 e :=
  gap_iff check_151546df6503_50 e
example : tests check_151546df6503_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第十四条（节选）　民办高等学校招收接受高等学历教育的学生应当遵守国家有关规定。
规定要求核对
-/
def check_2d6dc5288e99_14 : Rule := ⟨.provisions, "民办高等学校招收接受高等学历教育的学生", "遵守", "国家有关规定", []⟩
theorem rule_2d6dc5288e99_14 (e : Evidence) :
    review check_2d6dc5288e99_14 e = .unmet ↔ gap check_2d6dc5288e99_14 e :=
  gap_iff check_2d6dc5288e99_14 e
example : tests check_2d6dc5288e99_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十条（节选）　从事雷电灾害防护装置检测、防雷工程专业设计或施工的单位和个人，应当遵守国家有关防雷减灾管理规定，
规定要求核对
-/
def check_d23a15aa40df_20 : Rule := ⟨.provisions, "从事雷电灾害防护装置检测、防雷工程专业设计或施工的单位和个人，", "遵守", "国家有关防雷减灾管理规定", []⟩
theorem rule_d23a15aa40df_20 (e : Evidence) :
    review check_d23a15aa40df_20 e = .unmet ↔ gap check_d23a15aa40df_20 e :=
  gap_iff check_d23a15aa40df_20 e
example : tests check_d23a15aa40df_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十一条（节选）　建设水工程，必须符合流域水资源综合规划。
规划方案核对
-/
def check_86573cdf3649_11 : Rule := ⟨.planning, "建设水工程，", "符合", "流域水资源综合规划", []⟩
theorem rule_86573cdf3649_11 (e : Evidence) :
    review check_86573cdf3649_11 e = .unmet ↔ gap check_86573cdf3649_11 e :=
  gap_iff check_86573cdf3649_11 e
example : tests check_86573cdf3649_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十二条（节选）　开发利用水资源和水能资源应当符合流域水资源综合规划和有关专业规划。
规划方案核对
-/
def check_86573cdf3649_12 : Rule := ⟨.planning, "开发利用水资源和水能资源", "符合", "流域水资源综合规划和有关专业规划", []⟩
theorem rule_86573cdf3649_12 (e : Evidence) :
    review check_86573cdf3649_12 e = .unmet ↔ gap check_86573cdf3649_12 e :=
  gap_iff check_86573cdf3649_12 e
example : tests check_86573cdf3649_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十三条（节选）　有特殊安全要求的设备、器材、防护用品、安全检测仪器，以及矿山作业场所空气中的有毒有害物质的浓度和井下风量、风质、风速、温度等，必须符合国家安全标准或行业安全标准。
标准规范核对
-/
def check_c96271d04ce1_23 : Rule := ⟨.technical, "有特殊安全要求的设备、器材、防护用品、安全检测仪器，以及矿山作业场所空气中的有毒有害物质的浓度和井下风量、风质、风速、温度等，", "符合", "国家安全标准或行业安全标准", []⟩
theorem rule_c96271d04ce1_23 (e : Evidence) :
    review check_c96271d04ce1_23 e = .unmet ↔ gap check_c96271d04ce1_23 e :=
  gap_iff check_c96271d04ce1_23 e
example : tests check_c96271d04ce1_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十条（节选）　三星堆遗址保护区域内的建（构）筑物，其风貌、体量、密度等应当符合保护规划的要求，
规划方案核对
-/
def check_510d09dfe268_20 : Rule := ⟨.planning, "三星堆遗址保护区域内的建（构）筑物，其风貌、体量、密度等", "符合", "保护规划的要求", []⟩
theorem rule_510d09dfe268_20 (e : Evidence) :
    review check_510d09dfe268_20 e = .unmet ↔ gap check_510d09dfe268_20 e :=
  gap_iff check_510d09dfe268_20 e
example : tests check_510d09dfe268_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十一条（节选）　世界遗产保护管理应当遵守自然保护地、文物保护单位、历史文化名城名镇名村、传统村落、历史文化街区和历史建筑等法律法规相关规定，
规定要求核对
-/
def check_bd567fc22f64_31 : Rule := ⟨.provisions, "世界遗产保护管理", "遵守", "自然保护地、文物保护单位、历史文化名城名镇名村、传统村落、历史文化街区和历史建筑等法律法规相关规定", []⟩
theorem rule_bd567fc22f64_31 (e : Evidence) :
    review check_bd567fc22f64_31 e = .unmet ↔ gap check_bd567fc22f64_31 e :=
  gap_iff check_bd567fc22f64_31 e
example : tests check_bd567fc22f64_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十五条（节选）　中药材的种植养殖、采集、贮存、初加工、包装、仓储和运输应当符合相关技术规范和标准，
标准规范核对
-/
def check_269e820c5cf3_25 : Rule := ⟨.technical, "中药材的种植养殖、采集、贮存、初加工、包装、仓储和运输", "符合", "相关技术规范和标准", []⟩
theorem rule_269e820c5cf3_25 (e : Evidence) :
    review check_269e820c5cf3_25 e = .unmet ↔ gap check_269e820c5cf3_25 e :=
  gap_iff check_269e820c5cf3_25 e
example : tests check_269e820c5cf3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十九条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_1760ab9b4aa8_79 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_1760ab9b4aa8_79 (e : Evidence) :
    review check_1760ab9b4aa8_79 e = .unmet ↔ gap check_1760ab9b4aa8_79 e :=
  gap_iff check_1760ab9b4aa8_79 e
example : tests check_1760ab9b4aa8_79 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十条（节选）　经营者从事价格活动，必须遵循公开、公平和诚实信用的原则，
并列原则核对
-/
def check_b18bf3acba7a_10 : Rule := ⟨.principles, "经营者从事价格活动，", "遵循", "公开", ["公平和诚实信用"]⟩
theorem rule_b18bf3acba7a_10 (e : Evidence) :
    review check_b18bf3acba7a_10 e = .unmet ↔ gap check_b18bf3acba7a_10 e :=
  gap_iff check_b18bf3acba7a_10 e
example : tests check_b18bf3acba7a_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十二条（节选）　在传统村落保护范围内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物的，应当符合传统村落保护发展规划的要求，
规划方案核对
-/
def check_2faf9ab3acd2_22 : Rule := ⟨.planning, "在传统村落保护范围内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物的，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_2faf9ab3acd2_22 (e : Evidence) :
    review check_2faf9ab3acd2_22 e = .unmet ↔ gap check_2faf9ab3acd2_22 e :=
  gap_iff check_2faf9ab3acd2_22 e
example : tests check_2faf9ab3acd2_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第二十八条（节选）　运动员选拔和运动队组建工作应当坚持公开、公平、择优的原则，
并列原则核对
-/
def check_f25451725166_28 : Rule := ⟨.principles, "运动员选拔和运动队组建工作", "坚持", "公开", ["公平", "择优"]⟩
theorem rule_f25451725166_28 (e : Evidence) :
    review check_f25451725166_28 e = .unmet ↔ gap check_f25451725166_28 e :=
  gap_iff check_f25451725166_28 e
example : tests check_f25451725166_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十五条（节选）　科技成果转化服务机构提供服务应当遵守法律法规规定，
规定要求核对
-/
def check_f0cd6d75015f_45 : Rule := ⟨.provisions, "科技成果转化服务机构提供服务", "遵守", "法律法规规定", []⟩
theorem rule_f0cd6d75015f_45 (e : Evidence) :
    review check_f0cd6d75015f_45 e = .unmet ↔ gap check_f0cd6d75015f_45 e :=
  gap_iff check_f0cd6d75015f_45 e
example : tests check_f0cd6d75015f_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第十三条（节选）　公共图书馆应当遵守知识产权保护相关法律、法规规定，
规定要求核对
-/
def check_34b61cae5968_13 : Rule := ⟨.provisions, "公共图书馆", "遵守", "知识产权保护相关法律、法规规定", []⟩
theorem rule_34b61cae5968_13 (e : Evidence) :
    review check_34b61cae5968_13 e = .unmet ↔ gap check_34b61cae5968_13 e :=
  gap_iff check_34b61cae5968_13 e
example : tests check_34b61cae5968_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十二条（节选）　公共图书馆的设计和建设应当符合相关的国家标准。
标准规范核对
-/
def check_34b61cae5968_22 : Rule := ⟨.technical, "公共图书馆的设计和建设", "符合", "相关的国家标准", []⟩
theorem rule_34b61cae5968_22 (e : Evidence) :
    review check_34b61cae5968_22 e = .unmet ↔ gap check_34b61cae5968_22 e :=
  gap_iff check_34b61cae5968_22 e
example : tests check_34b61cae5968_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十三条（节选）　公众在使用公共文化设施时，应当遵守法律法规的规定，
规定要求核对
-/
def check_82476df2b9e5_23 : Rule := ⟨.provisions, "公众在使用公共文化设施时，", "遵守", "法律法规的规定", []⟩
theorem rule_82476df2b9e5_23 (e : Evidence) :
    review check_82476df2b9e5_23 e = .unmet ↔ gap check_82476df2b9e5_23 e :=
  gap_iff check_82476df2b9e5_23 e
example : tests check_82476df2b9e5_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第十七条（节选）　城市道路应当符合国家消防技术标准；
标准规范核对
-/
def check_bb0f49ef4a59_17 : Rule := ⟨.technical, "城市道路", "符合", "国家消防技术标准", []⟩
theorem rule_bb0f49ef4a59_17 (e : Evidence) :
    review check_bb0f49ef4a59_17 e = .unmet ↔ gap check_bb0f49ef4a59_17 e :=
  gap_iff check_bb0f49ef4a59_17 e
example : tests check_bb0f49ef4a59_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十六条（节选）　设置限高、限宽设施应当符合国家有关标准和要求。
规定要求核对
-/
def check_a98e25c936a4_36 : Rule := ⟨.provisions, "设置限高、限宽设施", "符合", "国家有关标准和要求", []⟩
theorem rule_a98e25c936a4_36 (e : Evidence) :
    review check_a98e25c936a4_36 e = .unmet ↔ gap check_a98e25c936a4_36 e :=
  gap_iff check_a98e25c936a4_36 e
example : tests check_a98e25c936a4_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第九条（节选）　农村机电提灌设施的建设和选址，必须符合农村机电提灌发展规划的要求。
规划方案核对
-/
def check_b6471b7a2ca4_9 : Rule := ⟨.planning, "农村机电提灌设施的建设和选址，", "符合", "农村机电提灌发展规划的要求", []⟩
theorem rule_b6471b7a2ca4_9 (e : Evidence) :
    review check_b6471b7a2ca4_9 e = .unmet ↔ gap check_b6471b7a2ca4_9 e :=
  gap_iff check_b6471b7a2ca4_9 e
example : tests check_b6471b7a2ca4_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第十七条（节选）　在嘉陵江干支流岸线新建、扩建化工园区和化工项目，应当符合《中华人民共和国长江保护法》和国家有关规定。
规定要求核对
-/
def check_2776517efd7d_17 : Rule := ⟨.provisions, "在嘉陵江干支流岸线新建、扩建化工园区和化工项目，", "符合", "《中华人民共和国长江保护法》和国家有关规定", []⟩
theorem rule_2776517efd7d_17 (e : Evidence) :
    review check_2776517efd7d_17 e = .unmet ↔ gap check_2776517efd7d_17 e :=
  gap_iff check_2776517efd7d_17 e
example : tests check_2776517efd7d_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四十七条（节选）　嘉陵江流域饮用水水源保护区的划定、调整和撤销应当符合国家和省有关规定，
规定要求核对
-/
def check_2776517efd7d_47 : Rule := ⟨.provisions, "嘉陵江流域饮用水水源保护区的划定、调整和撤销", "符合", "国家和省有关规定", []⟩
theorem rule_2776517efd7d_47 (e : Evidence) :
    review check_2776517efd7d_47 e = .unmet ↔ gap check_2776517efd7d_47 e :=
  gap_iff check_2776517efd7d_47 e
example : tests check_2776517efd7d_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十六条（节选）　拆解、利用、处置废弃电器电子产品、废弃机动车船等，应当遵守有关法律法规的规定，
规定要求核对
-/
def check_4c3f3d7c25e8_36 : Rule := ⟨.provisions, "拆解、利用、处置废弃电器电子产品、废弃机动车船等，", "遵守", "有关法律法规的规定", []⟩
theorem rule_4c3f3d7c25e8_36 (e : Evidence) :
    review check_4c3f3d7c25e8_36 e = .unmet ↔ gap check_4c3f3d7c25e8_36 e :=
  gap_iff check_4c3f3d7c25e8_36 e
example : tests check_4c3f3d7c25e8_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第八条（节选）　确需征收房屋的，其各项建设活动应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划。
规划方案核对
-/
def check_22082081f069_8 : Rule := ⟨.planning, "确需征收房屋的，其各项建设活动", "符合", "国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划", []⟩
theorem rule_22082081f069_8 (e : Evidence) :
    review check_22082081f069_8 e = .unmet ↔ gap check_22082081f069_8 e :=
  gap_iff check_22082081f069_8 e
example : tests check_22082081f069_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十四条（节选）　受委托从事风险管控、治理与修复的专业机构，应当遵守国家有关环境标准和技术规范，
标准规范核对
-/
def check_bc2c28dcaf05_54 : Rule := ⟨.technical, "受委托从事风险管控、治理与修复的专业机构，", "遵守", "国家有关环境标准和技术规范", []⟩
theorem rule_bc2c28dcaf05_54 (e : Evidence) :
    review check_bc2c28dcaf05_54 e = .unmet ↔ gap check_bc2c28dcaf05_54 e :=
  gap_iff check_bc2c28dcaf05_54 e
example : tests check_bc2c28dcaf05_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十八条（节选）　地质灾害治理工程的勘查、设计、施工和监理应当符合国家、省相关标准和技术规范。
标准规范核对
-/
def check_8e7ec063d542_38 : Rule := ⟨.technical, "地质灾害治理工程的勘查、设计、施工和监理", "符合", "国家、省相关标准和技术规范", []⟩
theorem rule_8e7ec063d542_38 (e : Evidence) :
    review check_8e7ec063d542_38 e = .unmet ↔ gap check_8e7ec063d542_38 e :=
  gap_iff check_8e7ec063d542_38 e
example : tests check_8e7ec063d542_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第七条（节选）　制定城乡环境综合治理总体规划应当符合国土空间规划要求，
规划方案核对
-/
def check_3b3cf57934b0_7 : Rule := ⟨.planning, "制定城乡环境综合治理总体规划", "符合", "国土空间规划要求", []⟩
theorem rule_3b3cf57934b0_7 (e : Evidence) :
    review check_3b3cf57934b0_7 e = .unmet ↔ gap check_3b3cf57934b0_7 e :=
  gap_iff check_3b3cf57934b0_7 e
example : tests check_3b3cf57934b0_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十二条（节选）　风景名胜区、文化古迹、广场、体育场馆、娱乐场所、公园、机场、车站、港口、码头、商场、医院、宾馆、酒店等公共场所，应当符合国家、地方容貌标准，
标准规范核对
-/
def check_3b3cf57934b0_22 : Rule := ⟨.technical, "风景名胜区、文化古迹、广场、体育场馆、娱乐场所、公园、机场、车站、港口、码头、商场、医院、宾馆、酒店等公共场所，", "符合", "国家、地方容貌标准", []⟩
theorem rule_3b3cf57934b0_22 (e : Evidence) :
    review check_3b3cf57934b0_22 e = .unmet ↔ gap check_3b3cf57934b0_22 e :=
  gap_iff check_3b3cf57934b0_22 e
example : tests check_3b3cf57934b0_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十八条（节选）　设置户外广告设施、招牌、标牌应当符合有关法律法规的规定和技术规范。
标准规范核对
-/
def check_3b3cf57934b0_28 : Rule := ⟨.technical, "设置户外广告设施、招牌、标牌", "符合", "有关法律法规的规定和技术规范", []⟩
theorem rule_3b3cf57934b0_28 (e : Evidence) :
    review check_3b3cf57934b0_28 e = .unmet ↔ gap check_3b3cf57934b0_28 e :=
  gap_iff check_3b3cf57934b0_28 e
example : tests check_3b3cf57934b0_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十九条（节选）　从事车辆修理、清洗、装饰和再生资源回收的，应当符合国土空间规划、城乡容貌管理的要求，
规定要求核对
-/
def check_3b3cf57934b0_39 : Rule := ⟨.provisions, "从事车辆修理、清洗、装饰和再生资源回收的，", "符合", "国土空间规划、城乡容貌管理的要求", []⟩
theorem rule_3b3cf57934b0_39 (e : Evidence) :
    review check_3b3cf57934b0_39 e = .unmet ↔ gap check_3b3cf57934b0_39 e :=
  gap_iff check_3b3cf57934b0_39 e
example : tests check_3b3cf57934b0_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十四条（节选）　设置车辆清洗站应当符合国家和省有关城市供水、排水和环境保护的法律、法规规定。
规定要求核对
-/
def check_3b3cf57934b0_54 : Rule := ⟨.provisions, "设置车辆清洗站", "符合", "国家和省有关城市供水、排水和环境保护的法律、法规规定", []⟩
theorem rule_3b3cf57934b0_54 (e : Evidence) :
    review check_3b3cf57934b0_54 e = .unmet ↔ gap check_3b3cf57934b0_54 e :=
  gap_iff check_3b3cf57934b0_54 e
example : tests check_3b3cf57934b0_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四条（节选）　制定和实施城乡规划应当遵守国家和地方有关技术标准和规范，
规定要求核对
-/
def check_8797dac80494_4 : Rule := ⟨.provisions, "制定和实施城乡规划", "遵守", "国家和地方有关技术标准和规范", []⟩
theorem rule_8797dac80494_4 (e : Evidence) :
    review check_8797dac80494_4 e = .unmet ↔ gap check_8797dac80494_4 e :=
  gap_iff check_8797dac80494_4 e
example : tests check_8797dac80494_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_8797dac80494_20 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_8797dac80494_20 (e : Evidence) :
    review check_8797dac80494_20 e = .unmet ↔ gap check_8797dac80494_20 e :=
  gap_iff check_8797dac80494_20 e
example : tests check_8797dac80494_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十条（节选）　历史文化名城、名镇、名村的保护以及受保护建筑物的维护和使用，应当遵守有关法律、法规的规定。
规定要求核对
-/
def check_8797dac80494_30 : Rule := ⟨.provisions, "历史文化名城、名镇、名村的保护以及受保护建筑物的维护和使用，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_8797dac80494_30 (e : Evidence) :
    review check_8797dac80494_30 e = .unmet ↔ gap check_8797dac80494_30 e :=
  gap_iff check_8797dac80494_30 e
example : tests check_8797dac80494_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十一条（节选）　风景名胜区的规划、建设和管理，应当遵守有关法律、法规的规定。
规定要求核对
-/
def check_8797dac80494_31 : Rule := ⟨.provisions, "风景名胜区的规划、建设和管理，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_8797dac80494_31 (e : Evidence) :
    review check_8797dac80494_31 e = .unmet ↔ gap check_8797dac80494_31 e :=
  gap_iff check_8797dac80494_31 e
example : tests check_8797dac80494_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十三条（节选）　规划区范围内的土地利用和各项建设应当符合城乡规划。
规划方案核对
-/
def check_8797dac80494_33 : Rule := ⟨.planning, "规划区范围内的土地利用和各项建设", "符合", "城乡规划", []⟩
theorem rule_8797dac80494_33 (e : Evidence) :
    review check_8797dac80494_33 e = .unmet ↔ gap check_8797dac80494_33 e :=
  gap_iff check_8797dac80494_33 e
example : tests check_8797dac80494_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第十七条（节选）　城市供水企业使用涉及饮用水的设施、设备、器具、管材和化学净水剂、消毒剂等材料必须符合国家、行业和省规定的质量、卫生、供水、节水标准。
标准规范核对
-/
def check_c9d1e62c7bd2_17 : Rule := ⟨.technical, "城市供水企业使用涉及饮用水的设施、设备、器具、管材和化学净水剂、消毒剂等材料", "符合", "国家、行业和省规定的质量、卫生、供水、节水标准", []⟩
theorem rule_c9d1e62c7bd2_17 (e : Evidence) :
    review check_c9d1e62c7bd2_17 e = .unmet ↔ gap check_c9d1e62c7bd2_17 e :=
  gap_iff check_c9d1e62c7bd2_17 e
example : tests check_c9d1e62c7bd2_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十六条（节选）　二次供水设施的设计应当符合国家生活饮用水卫生标准和工程技术规程的要求。
规定要求核对
-/
def check_c9d1e62c7bd2_26 : Rule := ⟨.provisions, "二次供水设施的设计", "符合", "国家生活饮用水卫生标准和工程技术规程的要求", []⟩
theorem rule_c9d1e62c7bd2_26 (e : Evidence) :
    review check_c9d1e62c7bd2_26 e = .unmet ↔ gap check_c9d1e62c7bd2_26 e :=
  gap_iff check_c9d1e62c7bd2_26 e
example : tests check_c9d1e62c7bd2_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十八条（节选）　城市公共绿地、居住区绿地、风景林地和干道绿化带等绿化工程的设计方案，应当符合城市详细规划和城市园林绿化规划。
规划方案核对
-/
def check_69c6da57150c_18 : Rule := ⟨.planning, "城市公共绿地、居住区绿地、风景林地和干道绿化带等绿化工程的设计方案，", "符合", "城市详细规划和城市园林绿化规划", []⟩
theorem rule_69c6da57150c_18 (e : Evidence) :
    review check_69c6da57150c_18 e = .unmet ↔ gap check_69c6da57150c_18 e :=
  gap_iff check_69c6da57150c_18 e
example : tests check_69c6da57150c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十五条（节选）　城市园林绿化工程施工应当符合园林绿化工程建设管理有关规定。
规定要求核对
-/
def check_69c6da57150c_25 : Rule := ⟨.provisions, "城市园林绿化工程施工", "符合", "园林绿化工程建设管理有关规定", []⟩
theorem rule_69c6da57150c_25 (e : Evidence) :
    review check_69c6da57150c_25 e = .unmet ↔ gap check_69c6da57150c_25 e :=
  gap_iff check_69c6da57150c_25 e
example : tests check_69c6da57150c_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十九条（节选）　提名推荐候选人，应当符合《中华人民共和国城市居民委员会组织法》相关规定。
规定要求核对
-/
def check_460ad363fe79_19 : Rule := ⟨.provisions, "提名推荐候选人，", "符合", "《中华人民共和国城市居民委员会组织法》相关规定", []⟩
theorem rule_460ad363fe79_19 (e : Evidence) :
    review check_460ad363fe79_19 e = .unmet ↔ gap check_460ad363fe79_19 e :=
  gap_iff check_460ad363fe79_19 e
example : tests check_460ad363fe79_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十六条（节选）　中水设施的设计、施工、竣工验收及水质标准，应当符合国家标准和规范。
规定要求核对
-/
def check_54a1352e089c_36 : Rule := ⟨.provisions, "中水设施的设计、施工、竣工验收及水质标准，", "符合", "国家标准和规范", []⟩
theorem rule_54a1352e089c_36 (e : Evidence) :
    review check_54a1352e089c_36 e = .unmet ↔ gap check_54a1352e089c_36 e :=
  gap_iff check_54a1352e089c_36 e
example : tests check_54a1352e089c_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第十七条（节选）　大熊猫国家公园内村（社区）和居民点的规划建设，应当符合国土空间规划、大熊猫国家公园规划和管理要求。
规定要求核对
-/
def check_a918762fe453_17 : Rule := ⟨.provisions, "大熊猫国家公园内村（社区）和居民点的规划建设，", "符合", "国土空间规划、大熊猫国家公园规划和管理要求", []⟩
theorem rule_a918762fe453_17 (e : Evidence) :
    review check_a918762fe453_17 e = .unmet ↔ gap check_a918762fe453_17 e :=
  gap_iff check_a918762fe453_17 e
example : tests check_a918762fe453_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十四条（节选）　允许在大熊猫国家公园内开展的活动，应当遵守法律、法规和相关规定，
规定要求核对
-/
def check_a918762fe453_24 : Rule := ⟨.provisions, "允许在大熊猫国家公园内开展的活动，", "遵守", "法律、法规和相关规定", []⟩
theorem rule_a918762fe453_24 (e : Evidence) :
    review check_a918762fe453_24 e = .unmet ↔ gap check_a918762fe453_24 e :=
  gap_iff check_a918762fe453_24 e
example : tests check_a918762fe453_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第四十五条（节选）　进入大熊猫国家公园的访客，应当遵守大熊猫国家公园管理规定，
规定要求核对
-/
def check_a918762fe453_45 : Rule := ⟨.provisions, "进入大熊猫国家公园的访客，", "遵守", "大熊猫国家公园管理规定", []⟩
theorem rule_a918762fe453_45 (e : Evidence) :
    review check_a918762fe453_45 e = .unmet ↔ gap check_a918762fe453_45 e :=
  gap_iff check_a918762fe453_45 e
example : tests check_a918762fe453_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十三条（节选）　生产经营单位的承包租赁活动应当符合法律法规的规定，
规定要求核对
-/
def check_57de30009e03_23 : Rule := ⟨.provisions, "生产经营单位的承包租赁活动", "符合", "法律法规的规定", []⟩
theorem rule_57de30009e03_23 (e : Evidence) :
    review check_57de30009e03_23 e = .unmet ↔ gap check_57de30009e03_23 e :=
  gap_iff check_57de30009e03_23 e
example : tests check_57de30009e03_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十四条（节选）　有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片等，应当符合有关法律、法规的规定，
规定要求核对
-/
def check_41b71eea06fb_34 : Rule := ⟨.provisions, "有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片等，", "符合", "有关法律、法规的规定", []⟩
theorem rule_41b71eea06fb_34 (e : Evidence) :
    review check_41b71eea06fb_34 e = .unmet ↔ gap check_41b71eea06fb_34 e :=
  gap_iff check_41b71eea06fb_34 e
example : tests check_41b71eea06fb_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十二条（节选）　宗教团体、宗教院校、宗教活动场所应当执行国家税收管理规定，
规定要求核对
-/
def check_41b71eea06fb_62 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所", "执行", "国家税收管理规定", []⟩
theorem rule_41b71eea06fb_62 (e : Evidence) :
    review check_41b71eea06fb_62 e = .unmet ↔ gap check_41b71eea06fb_62 e :=
  gap_iff check_41b71eea06fb_62 e
example : tests check_41b71eea06fb_62 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十三条（节选）　射钉器材的生产应当符合公共安全要求，
规定要求核对
-/
def check_2ec83db58aa3_13 : Rule := ⟨.provisions, "射钉器材的生产", "符合", "公共安全要求", []⟩
theorem rule_2ec83db58aa3_13 (e : Evidence) :
    review check_2ec83db58aa3_13 e = .unmet ↔ gap check_2ec83db58aa3_13 e :=
  gap_iff check_2ec83db58aa3_13 e
example : tests check_2ec83db58aa3_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第九条（节选）　施工现场专业人员、建筑工人职业培训应当执行国家和省有关规定。
规定要求核对
-/
def check_c7d575a98049_9 : Rule := ⟨.provisions, "施工现场专业人员、建筑工人职业培训", "执行", "国家和省有关规定", []⟩
theorem rule_c7d575a98049_9 (e : Evidence) :
    review check_c7d575a98049_9 e = .unmet ↔ gap check_c7d575a98049_9 e :=
  gap_iff check_c7d575a98049_9 e
example : tests check_c7d575a98049_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十九条（节选）　建设工程勘察、设计、施工的质量应当符合建设工程国家标准、行业标准、地方标准、企业标准的要求。
规定要求核对
-/
def check_c7d575a98049_29 : Rule := ⟨.provisions, "建设工程勘察、设计、施工的质量", "符合", "建设工程国家标准、行业标准、地方标准、企业标准的要求", []⟩
theorem rule_c7d575a98049_29 (e : Evidence) :
    review check_c7d575a98049_29 e = .unmet ↔ gap check_c7d575a98049_29 e :=
  gap_iff check_c7d575a98049_29 e
example : tests check_c7d575a98049_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十五条（节选）　建设单位、建筑业企业应当遵守国家有关文物保护、环境保护的法律、法规的规定，
规定要求核对
-/
def check_c7d575a98049_45 : Rule := ⟨.provisions, "建设单位、建筑业企业", "遵守", "国家有关文物保护、环境保护的法律、法规的规定", []⟩
theorem rule_c7d575a98049_45 (e : Evidence) :
    review check_c7d575a98049_45 e = .unmet ↔ gap check_c7d575a98049_45 e :=
  gap_iff check_c7d575a98049_45 e
example : tests check_c7d575a98049_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三条（节选）　建设工程勘察、设计应当遵守有关法律法规，
规定要求核对
-/
def check_0173abf23bc5_3 : Rule := ⟨.provisions, "建设工程勘察、设计", "遵守", "有关法律法规", []⟩
theorem rule_0173abf23bc5_3 (e : Evidence) :
    review check_0173abf23bc5_3 e = .unmet ↔ gap check_0173abf23bc5_3 e :=
  gap_iff check_0173abf23bc5_3 e
example : tests check_0173abf23bc5_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十七条（节选）　编制建设工程勘察、设计文件应当遵守有关法律法规的规定，
规定要求核对
-/
def check_0173abf23bc5_17 : Rule := ⟨.provisions, "编制建设工程勘察、设计文件", "遵守", "有关法律法规的规定", []⟩
theorem rule_0173abf23bc5_17 (e : Evidence) :
    review check_0173abf23bc5_17 e = .unmet ↔ gap check_0173abf23bc5_17 e :=
  gap_iff check_0173abf23bc5_17 e
example : tests check_0173abf23bc5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第三条（节选）　水泥生产和使用应当坚持发展散装、限制袋装的原则。
并列原则核对
-/
def check_94f90ffcbcdb_3 : Rule := ⟨.principles, "水泥生产和使用", "坚持", "发展散装", ["限制袋装"]⟩
theorem rule_94f90ffcbcdb_3 (e : Evidence) :
    review check_94f90ffcbcdb_3 e = .unmet ↔ gap check_94f90ffcbcdb_3 e :=
  gap_iff check_94f90ffcbcdb_3 e
example : tests check_94f90ffcbcdb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第二十九条（节选）　地方各级人民政府发展旅游业，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_c49cfdfca5ba_29 : Rule := ⟨.provisions, "地方各级人民政府发展旅游业，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_c49cfdfca5ba_29 (e : Evidence) :
    review check_c49cfdfca5ba_29 e = .unmet ↔ gap check_c49cfdfca5ba_29 e :=
  gap_iff check_c49cfdfca5ba_29 e
example : tests check_c49cfdfca5ba_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第八十一条（节选）　旅游者在旅游活动中，应当遵守法律、法规和国家有关规定，
规定要求核对
-/
def check_c49cfdfca5ba_81 : Rule := ⟨.provisions, "旅游者在旅游活动中，", "遵守", "法律、法规和国家有关规定", []⟩
theorem rule_c49cfdfca5ba_81 (e : Evidence) :
    review check_c49cfdfca5ba_81 e = .unmet ↔ gap check_c49cfdfca5ba_81 e :=
  gap_iff check_c49cfdfca5ba_81 e
example : tests check_c49cfdfca5ba_81 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第三十七条（节选）　尚未集中办公的机关，应当执行机关运行保障统一的制度和标准，
标准规范核对
-/
def check_95d83ec817d1_37 : Rule := ⟨.technical, "尚未集中办公的机关，", "执行", "机关运行保障统一的制度和标准", []⟩
theorem rule_95d83ec817d1_37 (e : Evidence) :
    review check_95d83ec817d1_37 e = .unmet ↔ gap check_95d83ec817d1_37 e :=
  gap_iff check_95d83ec817d1_37 e
example : tests check_95d83ec817d1_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十一条（节选）　提名推荐候选人，应当符合《中华人民共和国村民委员会组织法》相关规定。
规定要求核对
-/
def check_68b2532774be_21 : Rule := ⟨.provisions, "提名推荐候选人，", "符合", "《中华人民共和国村民委员会组织法》相关规定", []⟩
theorem rule_68b2532774be_21 (e : Evidence) :
    review check_68b2532774be_21 e = .unmet ↔ gap check_68b2532774be_21 e :=
  gap_iff check_68b2532774be_21 e
example : tests check_68b2532774be_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十条（节选）　新建、改建、扩建村镇供水工程应当符合村镇供水规划和相关技术标准、规范。
规定要求核对
-/
def check_1bf635de57c3_10 : Rule := ⟨.provisions, "新建、改建、扩建村镇供水工程", "符合", "村镇供水规划和相关技术标准、规范", []⟩
theorem rule_1bf635de57c3_10 (e : Evidence) :
    review check_1bf635de57c3_10 e = .unmet ↔ gap check_1bf635de57c3_10 e :=
  gap_iff check_1bf635de57c3_10 e
example : tests check_1bf635de57c3_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十九条（节选）　村镇供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_1bf635de57c3_19 : Rule := ⟨.technical, "村镇供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_1bf635de57c3_19 (e : Evidence) :
    review check_1bf635de57c3_19 e = .unmet ↔ gap check_1bf635de57c3_19 e :=
  gap_iff check_1bf635de57c3_19 e
example : tests check_1bf635de57c3_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第八条（节选）　制定地方标准应当符合法律、法规的规定和国家强制性标准的要求，
规定要求核对
-/
def check_69bcf05b0150_8 : Rule := ⟨.provisions, "制定地方标准", "符合", "法律、法规的规定和国家强制性标准的要求", []⟩
theorem rule_69bcf05b0150_8 (e : Evidence) :
    review check_69bcf05b0150_8 e = .unmet ↔ gap check_69bcf05b0150_8 e :=
  gap_iff check_69bcf05b0150_8 e
example : tests check_69bcf05b0150_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十一条（节选）　制定企业标准应当符合法律、法规的规定。
规定要求核对
-/
def check_69bcf05b0150_11 : Rule := ⟨.provisions, "制定企业标准", "符合", "法律、法规的规定", []⟩
theorem rule_69bcf05b0150_11 (e : Evidence) :
    review check_69bcf05b0150_11 e = .unmet ↔ gap check_69bcf05b0150_11 e :=
  gap_iff check_69bcf05b0150_11 e
example : tests check_69bcf05b0150_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十九条（节选）　异地备份选址应当满足安全保密等要求。
规定要求核对
-/
def check_0228fd29d47e_39 : Rule := ⟨.provisions, "异地备份选址", "满足", "安全保密等要求", []⟩
theorem rule_0228fd29d47e_39 (e : Evidence) :
    review check_0228fd29d47e_39 e = .unmet ↔ gap check_0228fd29d47e_39 e :=
  gap_iff check_0228fd29d47e_39 e
example : tests check_0228fd29d47e_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第四条（节选）　森林公园的建设应当坚持生态优先、保护优先、系统治理、合理利用的原则，
并列原则核对
-/
def check_ff6dbec764d2_4 : Rule := ⟨.principles, "森林公园的建设", "坚持", "生态优先", ["保护优先", "系统治理", "合理利用"]⟩
theorem rule_ff6dbec764d2_4 (e : Evidence) :
    review check_ff6dbec764d2_4 e = .unmet ↔ gap check_ff6dbec764d2_4 e :=
  gap_iff check_ff6dbec764d2_4 e
example : tests check_ff6dbec764d2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十六条（节选）　在航道、港口区域内新建、改建、扩建的工程项目，应当符合航道、港口规划和航道、港口技术标准的要求。
规定要求核对
-/
def check_034771c40f9d_36 : Rule := ⟨.provisions, "在航道、港口区域内新建、改建、扩建的工程项目，", "符合", "航道、港口规划和航道、港口技术标准的要求", []⟩
theorem rule_034771c40f9d_36 (e : Evidence) :
    review check_034771c40f9d_36 e = .unmet ↔ gap check_034771c40f9d_36 e :=
  gap_iff check_034771c40f9d_36 e
example : tests check_034771c40f9d_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十三条（节选）　在水利工程管理范围内新建、改建、扩建各类建设项目，应当符合国家规定的防洪标准和其他有关技术要求，
标准规范核对
-/
def check_1ef748246169_23 : Rule := ⟨.technical, "在水利工程管理范围内新建、改建、扩建各类建设项目，", "符合", "国家规定的防洪标准和其他有关技术要求", []⟩
theorem rule_1ef748246169_23 (e : Evidence) :
    review check_1ef748246169_23 e = .unmet ↔ gap check_1ef748246169_23 e :=
  gap_iff check_1ef748246169_23 e
example : tests check_1ef748246169_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第九条（节选）　水文测站的设立应当符合水文事业发展规划和专业规划，
规划方案核对
-/
def check_4a58e0a5b1a2_9 : Rule := ⟨.planning, "水文测站的设立", "符合", "水文事业发展规划和专业规划", []⟩
theorem rule_4a58e0a5b1a2_9 (e : Evidence) :
    review check_4a58e0a5b1a2_9 e = .unmet ↔ gap check_4a58e0a5b1a2_9 e :=
  gap_iff check_4a58e0a5b1a2_9 e
example : tests check_4a58e0a5b1a2_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十三条（节选）　水文测站建设选址应当符合国土空间规划、水文技术标准和规范。
规定要求核对
-/
def check_4a58e0a5b1a2_13 : Rule := ⟨.provisions, "水文测站建设选址", "符合", "国土空间规划、水文技术标准和规范", []⟩
theorem rule_4a58e0a5b1a2_13 (e : Evidence) :
    review check_4a58e0a5b1a2_13 e = .unmet ↔ gap check_4a58e0a5b1a2_13 e :=
  gap_iff check_4a58e0a5b1a2_13 e
example : tests check_4a58e0a5b1a2_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十四条（节选）　从事水文监测的单位和个人应当遵守水文水资源监测技术标准、规范和规程，
标准规范核对
-/
def check_4a58e0a5b1a2_14 : Rule := ⟨.technical, "从事水文监测的单位和个人", "遵守", "水文水资源监测技术标准、规范和规程", []⟩
theorem rule_4a58e0a5b1a2_14 (e : Evidence) :
    review check_4a58e0a5b1a2_14 e = .unmet ↔ gap check_4a58e0a5b1a2_14 e :=
  gap_iff check_4a58e0a5b1a2_14 e
example : tests check_4a58e0a5b1a2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第九条（节选）　从事货物运输的单位或个人应当遵守国家水路交通货运管理规定，
规定要求核对
-/
def check_5395ba9b949f_9 : Rule := ⟨.provisions, "从事货物运输的单位或个人", "遵守", "国家水路交通货运管理规定", []⟩
theorem rule_5395ba9b949f_9 (e : Evidence) :
    review check_5395ba9b949f_9 e = .unmet ↔ gap check_5395ba9b949f_9 e :=
  gap_iff check_5395ba9b949f_9 e
example : tests check_5395ba9b949f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十六条（节选）　航道的建设、开发和利用应当符合航道发展规划。
规划方案核对
-/
def check_5395ba9b949f_16 : Rule := ⟨.planning, "航道的建设、开发和利用", "符合", "航道发展规划", []⟩
theorem rule_5395ba9b949f_16 (e : Evidence) :
    review check_5395ba9b949f_16 e = .unmet ↔ gap check_5395ba9b949f_16 e :=
  gap_iff check_5395ba9b949f_16 e
example : tests check_5395ba9b949f_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十九条（节选）　航务管理机构在通航水域中设置的助航标志必须符合国家标准。
标准规范核对
-/
def check_5395ba9b949f_19 : Rule := ⟨.technical, "航务管理机构在通航水域中设置的助航标志", "符合", "国家标准", []⟩
theorem rule_5395ba9b949f_19 (e : Evidence) :
    review check_5395ba9b949f_19 e = .unmet ↔ gap check_5395ba9b949f_19 e :=
  gap_iff check_5395ba9b949f_19 e
example : tests check_5395ba9b949f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十五条（节选）　港口规划的编制和审批应当符合国家和省人民政府的规定。
规定要求核对
-/
def check_5395ba9b949f_25 : Rule := ⟨.provisions, "港口规划的编制和审批", "符合", "国家和省人民政府的规定", []⟩
theorem rule_5395ba9b949f_25 (e : Evidence) :
    review check_5395ba9b949f_25 e = .unmet ↔ gap check_5395ba9b949f_25 e :=
  gap_iff check_5395ba9b949f_25 e
example : tests check_5395ba9b949f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十条（节选）　船舶设计、制造、维修必须符合国家船舶检验规范、规程的技术标准。
标准规范核对
-/
def check_5395ba9b949f_30 : Rule := ⟨.technical, "船舶设计、制造、维修", "符合", "国家船舶检验规范、规程的技术标准", []⟩
theorem rule_5395ba9b949f_30 (e : Evidence) :
    review check_5395ba9b949f_30 e = .unmet ↔ gap check_5395ba9b949f_30 e :=
  gap_iff check_5395ba9b949f_30 e
example : tests check_5395ba9b949f_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第九条（节选）　河道采砂规划应当符合河道防洪、通航和涉河工程安全及水生态环境建设和河势稳定的要求，
规定要求核对
-/
def check_eed328498255_9 : Rule := ⟨.provisions, "河道采砂规划", "符合", "河道防洪、通航和涉河工程安全及水生态环境建设和河势稳定的要求", []⟩
theorem rule_eed328498255_9 (e : Evidence) :
    review check_eed328498255_9 e = .unmet ↔ gap check_eed328498255_9 e :=
  gap_iff check_eed328498255_9 e
example : tests check_eed328498255_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十九条（节选）　在航道和通航水域内航行、停泊、作业的采砂船舶，应当遵守有关通航安全规定，
规定要求核对
-/
def check_eed328498255_29 : Rule := ⟨.provisions, "在航道和通航水域内航行、停泊、作业的采砂船舶，", "遵守", "有关通航安全规定", []⟩
theorem rule_eed328498255_29 (e : Evidence) :
    review check_eed328498255_29 e = .unmet ↔ gap check_eed328498255_29 e :=
  gap_iff check_eed328498255_29 e
example : tests check_eed328498255_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十五条（节选）　在生态保护缓冲区和绿色发展区新建、改建、扩建项目，应当符合泸沽湖所在区域的国土空间规划、泸沽湖保护和科学利用专项规划，
规划方案核对
-/
def check_1c156a77d699_15 : Rule := ⟨.planning, "在生态保护缓冲区和绿色发展区新建、改建、扩建项目，", "符合", "泸沽湖所在区域的国土空间规划、泸沽湖保护和科学利用专项规划", []⟩
theorem rule_1c156a77d699_15 (e : Evidence) :
    review check_1c156a77d699_15 e = .unmet ↔ gap check_1c156a77d699_15 e :=
  gap_iff check_1c156a77d699_15 e
example : tests check_1c156a77d699_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十八条（节选）　入湖船只及人员应当遵守水上交通安全管理的有关规定。
规定要求核对
-/
def check_1c156a77d699_18 : Rule := ⟨.provisions, "入湖船只及人员", "遵守", "水上交通安全管理的有关规定", []⟩
theorem rule_1c156a77d699_18 (e : Evidence) :
    review check_1c156a77d699_18 e = .unmet ↔ gap check_1c156a77d699_18 e :=
  gap_iff check_1c156a77d699_18 e
example : tests check_1c156a77d699_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第六条（节选）　卫星导航定位基准服务系统应当符合国家有关标准、规范和要求。
规定要求核对
-/
def check_1e26ca2df728_6 : Rule := ⟨.provisions, "卫星导航定位基准服务系统", "符合", "国家有关标准、规范和要求", []⟩
theorem rule_1e26ca2df728_6 (e : Evidence) :
    review check_1e26ca2df728_6 e = .unmet ↔ gap check_1e26ca2df728_6 e :=
  gap_iff check_1e26ca2df728_6 e
example : tests check_1e26ca2df728_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十五条（节选）　和解协议应当符合法律、法规的规定，
规定要求核对
-/
def check_4ba3cd5029e6_55 : Rule := ⟨.provisions, "和解协议", "符合", "法律、法规的规定", []⟩
theorem rule_4ba3cd5029e6_55 (e : Evidence) :
    review check_4ba3cd5029e6_55 e = .unmet ↔ gap check_4ba3cd5029e6_55 e :=
  gap_iff check_4ba3cd5029e6_55 e
example : tests check_4ba3cd5029e6_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十二条（节选）　供用电设施、燃气管道的配置和设置，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_f0d06874fe7c_42 : Rule := ⟨.provisions, "供用电设施、燃气管道的配置和设置，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_f0d06874fe7c_42 (e : Evidence) :
    review check_f0d06874fe7c_42 e = .unmet ↔ gap check_f0d06874fe7c_42 e :=
  gap_iff check_f0d06874fe7c_42 e
example : tests check_f0d06874fe7c_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十四条（节选）　国家综合性消防救援队人员和专职消防队员的职业健康保障，应当符合国家有关标准。
标准规范核对
-/
def check_f0d06874fe7c_54 : Rule := ⟨.technical, "国家综合性消防救援队人员和专职消防队员的职业健康保障，", "符合", "国家有关标准", []⟩
theorem rule_f0d06874fe7c_54 (e : Evidence) :
    review check_f0d06874fe7c_54 e = .unmet ↔ gap check_f0d06874fe7c_54 e :=
  gap_iff check_f0d06874fe7c_54 e
example : tests check_f0d06874fe7c_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十一条（节选）　港口建设应当符合港口规划。
规划方案核对
-/
def check_23adc7135764_11 : Rule := ⟨.planning, "港口建设", "符合", "港口规划", []⟩
theorem rule_23adc7135764_11 (e : Evidence) :
    review check_23adc7135764_11 e = .unmet ↔ gap check_23adc7135764_11 e :=
  gap_iff check_23adc7135764_11 e
example : tests check_23adc7135764_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十四条（节选）　港口岸线的使用应当符合港口规划，
规划方案核对
-/
def check_23adc7135764_14 : Rule := ⟨.planning, "港口岸线的使用", "符合", "港口规划", []⟩
theorem rule_23adc7135764_14 (e : Evidence) :
    review check_23adc7135764_14 e = .unmet ↔ gap check_23adc7135764_14 e :=
  gap_iff check_23adc7135764_14 e
example : tests check_23adc7135764_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第四十三条（节选）　渔业港口的规划、建设应当符合全省港口布局规划和港口总体规划。
规划方案核对
-/
def check_23adc7135764_43 : Rule := ⟨.planning, "渔业港口的规划、建设", "符合", "全省港口布局规划和港口总体规划", []⟩
theorem rule_23adc7135764_43 (e : Evidence) :
    review check_23adc7135764_43 e = .unmet ↔ gap check_23adc7135764_43 e :=
  gap_iff check_23adc7135764_43 e
example : tests check_23adc7135764_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_885e8e373a45_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_885e8e373a45_3 (e : Evidence) :
    review check_885e8e373a45_3 e = .unmet ↔ gap check_885e8e373a45_3 e :=
  gap_iff check_885e8e373a45_3 e
example : tests check_885e8e373a45_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二十七条（节选）　在湿地范围内从事生态旅游的，建设旅游设施、确定旅游线路以及开展旅游活动应当符合有关法律法规和湿地保护规划，
规划方案核对
-/
def check_885e8e373a45_27 : Rule := ⟨.planning, "在湿地范围内从事生态旅游的，建设旅游设施、确定旅游线路以及开展旅游活动", "符合", "有关法律法规和湿地保护规划", []⟩
theorem rule_885e8e373a45_27 (e : Evidence) :
    review check_885e8e373a45_27 e = .unmet ↔ gap check_885e8e373a45_27 e :=
  gap_iff check_885e8e373a45_27 e
example : tests check_885e8e373a45_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第八条（节选）　生产者和销售者生产、销售的燃气用气设备以及附属装置、配件、气瓶应当符合保障公民人身、财产安全的国家标准、行业标准。
标准规范核对
-/
def check_ce5c5d4d2554_8 : Rule := ⟨.technical, "生产者和销售者生产、销售的燃气用气设备以及附属装置、配件、气瓶", "符合", "保障公民人身、财产安全的国家标准、行业标准", []⟩
theorem rule_ce5c5d4d2554_8 (e : Evidence) :
    review check_ce5c5d4d2554_8 e = .unmet ↔ gap check_ce5c5d4d2554_8 e :=
  gap_iff check_ce5c5d4d2554_8 e
example : tests check_ce5c5d4d2554_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十六条（节选）　燃气销售价格以及相关服务收费项目和标准的制定、调整，应当遵守法律、法规的有关规定，
规定要求核对
-/
def check_ce5c5d4d2554_26 : Rule := ⟨.provisions, "燃气销售价格以及相关服务收费项目和标准的制定、调整，", "遵守", "法律、法规的有关规定", []⟩
theorem rule_ce5c5d4d2554_26 (e : Evidence) :
    review check_ce5c5d4d2554_26 e = .unmet ↔ gap check_ce5c5d4d2554_26 e :=
  gap_iff check_ce5c5d4d2554_26 e
example : tests check_ce5c5d4d2554_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十七条（节选）　通过道路、水路、铁路运输燃气的，应当遵守法律、法规有关危险货物运输安全的规定以及国务院交通运输主管部门、国务院铁路主管部门的有关规定，
规定要求核对
-/
def check_ce5c5d4d2554_27 : Rule := ⟨.provisions, "通过道路、水路、铁路运输燃气的，", "遵守", "法律、法规有关危险货物运输安全的规定以及国务院交通运输主管部门、国务院铁路主管部门的有关规定", []⟩
theorem rule_ce5c5d4d2554_27 (e : Evidence) :
    review check_ce5c5d4d2554_27 e = .unmet ↔ gap check_ce5c5d4d2554_27 e :=
  gap_iff check_ce5c5d4d2554_27 e
example : tests check_ce5c5d4d2554_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第三条（节选）　物业管理应当遵循公开、公平、公正、诚信的原则，
并列原则核对
-/
def check_c3961b007c34_3 : Rule := ⟨.principles, "物业管理", "遵循", "公开", ["公平", "公正", "诚信"]⟩
theorem rule_c3961b007c34_3 (e : Evidence) :
    review check_c3961b007c34_3 e = .unmet ↔ gap check_c3961b007c34_3 e :=
  gap_iff check_c3961b007c34_3 e
example : tests check_c3961b007c34_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第三条（节选）　建设项目的生态环境影响评价，应当符合规划生态环境影响评价的要求。
规定要求核对
-/
def check_138321ee86d2_3 : Rule := ⟨.provisions, "建设项目的生态环境影响评价，", "符合", "规划生态环境影响评价的要求", []⟩
theorem rule_138321ee86d2_3 (e : Evidence) :
    review check_138321ee86d2_3 e = .unmet ↔ gap check_138321ee86d2_3 e :=
  gap_iff check_138321ee86d2_3 e
example : tests check_138321ee86d2_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十一条（节选）　电信设施管理和保护应当坚持政府主导、企业主体、社会参与和分级保护、确保安全的原则，
并列原则核对
-/
def check_6a83c535926b_21 : Rule := ⟨.principles, "电信设施管理和保护", "坚持", "政府主导", ["企业主体", "社会参与和分级保护", "确保安全"]⟩
theorem rule_6a83c535926b_21 (e : Evidence) :
    review check_6a83c535926b_21 e = .unmet ↔ gap check_6a83c535926b_21 e :=
  gap_iff check_6a83c535926b_21 e
example : tests check_6a83c535926b_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十一条（节选）　自然保护区、风景名胜区内的电力设施布局应当符合自然保护区总体规划、风景名胜区总体规划，
规划方案核对
-/
def check_3d0f2a230e2c_21 : Rule := ⟨.planning, "自然保护区、风景名胜区内的电力设施布局", "符合", "自然保护区总体规划、风景名胜区总体规划", []⟩
theorem rule_3d0f2a230e2c_21 (e : Evidence) :
    review check_3d0f2a230e2c_21 e = .unmet ↔ gap check_3d0f2a230e2c_21 e :=
  gap_iff check_3d0f2a230e2c_21 e
example : tests check_3d0f2a230e2c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第三十二条（节选）　电梯拆除施工过程中，施工单位应当遵守施工现场的安全生产要求，
规定要求核对
-/
def check_435a94e3f23a_32 : Rule := ⟨.provisions, "电梯拆除施工过程中，施工单位", "遵守", "施工现场的安全生产要求", []⟩
theorem rule_435a94e3f23a_32 (e : Evidence) :
    review check_435a94e3f23a_32 e = .unmet ↔ gap check_435a94e3f23a_32 e :=
  gap_iff check_435a94e3f23a_32 e
example : tests check_435a94e3f23a_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第八条（节选）　食盐生产经营者生产经营的食盐应当符合法律、法规、规章和食品安全标准的规定，
规定要求核对
-/
def check_1e9cd5f54d14_8 : Rule := ⟨.provisions, "食盐生产经营者生产经营的食盐", "符合", "法律、法规、规章和食品安全标准的规定", []⟩
theorem rule_1e9cd5f54d14_8 (e : Evidence) :
    review check_1e9cd5f54d14_8 e = .unmet ↔ gap check_1e9cd5f54d14_8 e :=
  gap_iff check_1e9cd5f54d14_8 e
example : tests check_1e9cd5f54d14_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三条（节选）　知识产权保护和促进应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_679f42f8e08b_3 : Rule := ⟨.principles, "知识产权保护和促进", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_679f42f8e08b_3 (e : Evidence) :
    review check_679f42f8e08b_3 e = .unmet ↔ gap check_679f42f8e08b_3 e :=
  gap_iff check_679f42f8e08b_3 e
example : tests check_679f42f8e08b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第六条（节选）　勘查、开采矿产资源必须遵守环境保护的法律规定，
规定要求核对
-/
def check_0f49f4e0d995_6 : Rule := ⟨.provisions, "勘查、开采矿产资源", "遵守", "环境保护的法律规定", []⟩
theorem rule_0f49f4e0d995_6 (e : Evidence) :
    review check_0f49f4e0d995_6 e = .unmet ↔ gap check_0f49f4e0d995_6 e :=
  gap_iff check_0f49f4e0d995_6 e
example : tests check_0f49f4e0d995_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第三条（节选）　社会保障卡一卡通的服务管理应当遵循统筹推进、便民高效、开放融合、安全可控的原则。
并列原则核对
-/
def check_8b2d32049fc0_3 : Rule := ⟨.principles, "社会保障卡一卡通的服务管理", "遵循", "统筹推进", ["便民高效", "开放融合", "安全可控"]⟩
theorem rule_8b2d32049fc0_3 (e : Evidence) :
    review check_8b2d32049fc0_3 e = .unmet ↔ gap check_8b2d32049fc0_3 e :=
  gap_iff check_8b2d32049fc0_3 e
example : tests check_8b2d32049fc0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四条（节选）　社会信用体系建设工作应当遵循政府推动、社会共建、信息共享、奖惩结合的原则，
并列原则核对
-/
def check_cce8bf4aba01_4 : Rule := ⟨.principles, "社会信用体系建设工作", "遵循", "政府推动", ["社会共建", "信息共享", "奖惩结合"]⟩
theorem rule_cce8bf4aba01_4 (e : Evidence) :
    review check_cce8bf4aba01_4 e = .unmet ↔ gap check_cce8bf4aba01_4 e :=
  gap_iff check_cce8bf4aba01_4 e
example : tests check_cce8bf4aba01_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二十四条（节选）　红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_0896c3aaf8a9_24 : Rule := ⟨.principles, "红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_0896c3aaf8a9_24 (e : Evidence) :
    review check_0896c3aaf8a9_24 e = .unmet ↔ gap check_0896c3aaf8a9_24 e :=
  gap_iff check_0896c3aaf8a9_24 e
example : tests check_0896c3aaf8a9_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二十六条（节选）　征集、收集红色物质资源，应当遵循公平、自愿的原则。
并列原则核对
-/
def check_0896c3aaf8a9_26 : Rule := ⟨.principles, "征集、收集红色物质资源，", "遵循", "公平", ["自愿"]⟩
theorem rule_0896c3aaf8a9_26 (e : Evidence) :
    review check_0896c3aaf8a9_26 e = .unmet ↔ gap check_0896c3aaf8a9_26 e :=
  gap_iff check_0896c3aaf8a9_26 e
example : tests check_0896c3aaf8a9_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十四条（节选）　标志应当符合国家有关图形标志标准。
标准规范核对
-/
def check_e9444439b58a_14 : Rule := ⟨.technical, "标志", "符合", "国家有关图形标志标准", []⟩
theorem rule_e9444439b58a_14 (e : Evidence) :
    review check_e9444439b58a_14 e = .unmet ↔ gap check_e9444439b58a_14 e :=
  gap_iff check_e9444439b58a_14 e
example : tests check_e9444439b58a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十七条（节选）　老鹰水库饮用水水源保护区、准保护区水域内航行、停泊、作业的船舶，应当遵守国家和省饮用水水源保护区、准保护区水域有关污染防治的规定、标准。
标准规范核对
-/
def check_e9444439b58a_27 : Rule := ⟨.technical, "老鹰水库饮用水水源保护区、准保护区水域内航行、停泊、作业的船舶，", "遵守", "国家和省饮用水水源保护区、准保护区水域有关污染防治的规定、标准", []⟩
theorem rule_e9444439b58a_27 (e : Evidence) :
    review check_e9444439b58a_27 e = .unmet ↔ gap check_e9444439b58a_27 e :=
  gap_iff check_e9444439b58a_27 e
example : tests check_e9444439b58a_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十二条（节选）　老鹰水库饮用水水源的水质应当符合国家相关标准，
标准规范核对
-/
def check_e9444439b58a_32 : Rule := ⟨.technical, "老鹰水库饮用水水源的水质", "符合", "国家相关标准", []⟩
theorem rule_e9444439b58a_32 (e : Evidence) :
    review check_e9444439b58a_32 e = .unmet ↔ gap check_e9444439b58a_32 e :=
  gap_iff check_e9444439b58a_32 e
example : tests check_e9444439b58a_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第二十五条（节选）　职业学校、职业培训机构的设立、变更和终止应当符合法律、法规规定，
规定要求核对
-/
def check_3198c03cb11b_25 : Rule := ⟨.provisions, "职业学校、职业培训机构的设立、变更和终止", "符合", "法律、法规规定", []⟩
theorem rule_3198c03cb11b_25 (e : Evidence) :
    review check_3198c03cb11b_25 e = .unmet ↔ gap check_3198c03cb11b_25 e :=
  gap_iff check_3198c03cb11b_25 e
example : tests check_3198c03cb11b_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十一条（节选）　校企合作应当坚持育人为本、依法实施、平等自愿、共同发展的原则，
并列原则核对
-/
def check_3198c03cb11b_51 : Rule := ⟨.principles, "校企合作", "坚持", "育人为本", ["依法实施", "平等自愿", "共同发展"]⟩
theorem rule_3198c03cb11b_51 (e : Evidence) :
    review check_3198c03cb11b_51 e = .unmet ↔ gap check_3198c03cb11b_51 e :=
  gap_iff check_3198c03cb11b_51 e
example : tests check_3198c03cb11b_51 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第四条（节选）　自然保护区应当坚持全面规划、严格保护、科学管理、合理利用、持续发展的原则，
并列原则核对
-/
def check_b90efb018fd0_4 : Rule := ⟨.principles, "自然保护区", "坚持", "全面规划", ["严格保护", "科学管理", "合理利用", "持续发展"]⟩
theorem rule_b90efb018fd0_4 (e : Evidence) :
    review check_b90efb018fd0_4 e = .unmet ↔ gap check_b90efb018fd0_4 e :=
  gap_iff check_b90efb018fd0_4 e
example : tests check_b90efb018fd0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十三条（节选）　进入自然保护区的外国人，应当遵守有关自然保护区的法律、法规和规定，
规定要求核对
-/
def check_b90efb018fd0_23 : Rule := ⟨.provisions, "进入自然保护区的外国人，", "遵守", "有关自然保护区的法律、法规和规定", []⟩
theorem rule_b90efb018fd0_23 (e : Evidence) :
    review check_b90efb018fd0_23 e = .unmet ↔ gap check_b90efb018fd0_23 e :=
  gap_iff check_b90efb018fd0_23 e
example : tests check_b90efb018fd0_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第三条（节选）　航道的规划、建设、养护、保护应当遵循统筹兼顾、综合利用、安全畅通、生态环保的原则。
并列原则核对
-/
def check_ffaa3a4b6ce0_3 : Rule := ⟨.principles, "航道的规划、建设、养护、保护", "遵循", "统筹兼顾", ["综合利用", "安全畅通", "生态环保"]⟩
theorem rule_ffaa3a4b6ce0_3 (e : Evidence) :
    review check_ffaa3a4b6ce0_3 e = .unmet ↔ gap check_ffaa3a4b6ce0_3 e :=
  gap_iff check_ffaa3a4b6ce0_3 e
example : tests check_ffaa3a4b6ce0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十二条（节选）　新建航道以及为改善航道通航条件而进行的航道工程建设应当遵守法律法规关于建设工程质量管理、安全管理、生态环境保护和防洪的规定，
规定要求核对
-/
def check_ffaa3a4b6ce0_12 : Rule := ⟨.provisions, "新建航道以及为改善航道通航条件而进行的航道工程建设", "遵守", "法律法规关于建设工程质量管理、安全管理、生态环境保护和防洪的规定", []⟩
theorem rule_ffaa3a4b6ce0_12 (e : Evidence) :
    review check_ffaa3a4b6ce0_12 e = .unmet ↔ gap check_ffaa3a4b6ce0_12 e :=
  gap_iff check_ffaa3a4b6ce0_12 e
example : tests check_ffaa3a4b6ce0_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四条（节选）　行政执法监督工作应当遵循合法公正、程序正当、权威高效、有错必纠、监督为民的原则，
并列原则核对
-/
def check_1f564556526d_4 : Rule := ⟨.principles, "行政执法监督工作", "遵循", "合法公正", ["程序正当", "权威高效", "有错必纠", "监督为民"]⟩
theorem rule_1f564556526d_4 (e : Evidence) :
    review check_1f564556526d_4 e = .unmet ↔ gap check_1f564556526d_4 e :=
  gap_iff check_1f564556526d_4 e
example : tests check_1f564556526d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第三条（节选）　财会监督工作应当遵循依法监督、问题导向、协同联动的原则。
并列原则核对
-/
def check_5fe52c96f18d_3 : Rule := ⟨.principles, "财会监督工作", "遵循", "依法监督", ["问题导向", "协同联动"]⟩
theorem rule_5fe52c96f18d_3 (e : Evidence) :
    review check_5fe52c96f18d_3 e = .unmet ↔ gap check_5fe52c96f18d_3 e :=
  gap_iff check_5fe52c96f18d_3 e
example : tests check_5fe52c96f18d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十四条（节选）　排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_f328f43bb027_34 : Rule := ⟨.provisions, "排放污染物，", "符合", "污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_f328f43bb027_34 (e : Evidence) :
    review check_f328f43bb027_34 e = .unmet ↔ gap check_f328f43bb027_34 e :=
  gap_iff check_f328f43bb027_34 e
example : tests check_f328f43bb027_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十五条（节选）　移动通信基站、广播电视发射台（站）、高压输变电设施、雷达、微波通信站、卫星通信地球站等选址应当符合城乡规划和电磁辐射污染防治的要求。
规定要求核对
-/
def check_a693e8884dc3_35 : Rule := ⟨.provisions, "移动通信基站、广播电视发射台（站）、高压输变电设施、雷达、微波通信站、卫星通信地球站等选址", "符合", "城乡规划和电磁辐射污染防治的要求", []⟩
theorem rule_a693e8884dc3_35 (e : Evidence) :
    review check_a693e8884dc3_35 e = .unmet ↔ gap check_a693e8884dc3_35 e :=
  gap_iff check_a693e8884dc3_35 e
example : tests check_a693e8884dc3_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三十三条（节选）　从事道路运输站（场）、机动车维修和机动车驾驶培训经营的，应当符合有关国家标准、地方标准和道路运输发展规划，
规划方案核对
-/
def check_64d4165d6897_33 : Rule := ⟨.planning, "从事道路运输站（场）、机动车维修和机动车驾驶培训经营的，", "符合", "有关国家标准、地方标准和道路运输发展规划", []⟩
theorem rule_64d4165d6897_33 (e : Evidence) :
    review check_64d4165d6897_33 e = .unmet ↔ gap check_64d4165d6897_33 e :=
  gap_iff check_64d4165d6897_33 e
example : tests check_64d4165d6897_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十六条（节选）　机动车驾驶培训教练车应当符合国家和交通行业标准，
标准规范核对
-/
def check_64d4165d6897_46 : Rule := ⟨.technical, "机动车驾驶培训教练车", "符合", "国家和交通行业标准", []⟩
theorem rule_64d4165d6897_46 (e : Evidence) :
    review check_64d4165d6897_46 e = .unmet ↔ gap check_64d4165d6897_46 e :=
  gap_iff check_64d4165d6897_46 e
example : tests check_64d4165d6897_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十三条（节选）　邮政信报箱的规格和样式应当符合国家标准。
标准规范核对
-/
def check_128215ca4c03_13 : Rule := ⟨.technical, "邮政信报箱的规格和样式", "符合", "国家标准", []⟩
theorem rule_128215ca4c03_13 (e : Evidence) :
    review check_128215ca4c03_13 e = .unmet ↔ gap check_128215ca4c03_13 e :=
  gap_iff check_128215ca4c03_13 e
example : tests check_128215ca4c03_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十二条（节选）　灌区总体规划和专项规划应当符合国土空间规划，
规划方案核对
-/
def check_5cd03b01ac95_12 : Rule := ⟨.planning, "灌区总体规划和专项规划", "符合", "国土空间规划", []⟩
theorem rule_5cd03b01ac95_12 (e : Evidence) :
    review check_5cd03b01ac95_12 e = .unmet ↔ gap check_5cd03b01ac95_12 e :=
  gap_iff check_5cd03b01ac95_12 e
example : tests check_5cd03b01ac95_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十三条（节选）　都江堰水利工程的改建、扩建、配套设施建设以及其他水利工程建设，应当符合都江堰灌区总体规划。
规划方案核对
-/
def check_5cd03b01ac95_13 : Rule := ⟨.planning, "都江堰水利工程的改建、扩建、配套设施建设以及其他水利工程建设，", "符合", "都江堰灌区总体规划", []⟩
theorem rule_5cd03b01ac95_13 (e : Evidence) :
    review check_5cd03b01ac95_13 e = .unmet ↔ gap check_5cd03b01ac95_13 e :=
  gap_iff check_5cd03b01ac95_13 e
example : tests check_5cd03b01ac95_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第九条（节选）　从事酒类生产加工的小作坊，应当符合《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求。
规定要求核对
-/
def check_c970b2b2d406_9 : Rule := ⟨.provisions, "从事酒类生产加工的小作坊，", "符合", "《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求", []⟩
theorem rule_c970b2b2d406_9 (e : Evidence) :
    review check_c970b2b2d406_9 e = .unmet ↔ gap check_c970b2b2d406_9 e :=
  gap_iff check_c970b2b2d406_9 e
example : tests check_c970b2b2d406_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十八条（节选）　储运酒类应当符合食品安全管理、防火和有关安全要求。
规定要求核对
-/
def check_c970b2b2d406_18 : Rule := ⟨.provisions, "储运酒类", "符合", "食品安全管理、防火和有关安全要求", []⟩
theorem rule_c970b2b2d406_18 (e : Evidence) :
    review check_c970b2b2d406_18 e = .unmet ↔ gap check_c970b2b2d406_18 e :=
  gap_iff check_c970b2b2d406_18 e
example : tests check_c970b2b2d406_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十六条（节选）　申请使用酒类地理标志产品专用标志保护的产品应当符合安全、卫生、环保的要求，
规定要求核对
-/
def check_c970b2b2d406_26 : Rule := ⟨.provisions, "申请使用酒类地理标志产品专用标志保护的产品", "符合", "安全、卫生、环保的要求", []⟩
theorem rule_c970b2b2d406_26 (e : Evidence) :
    review check_c970b2b2d406_26 e = .unmet ↔ gap check_c970b2b2d406_26 e :=
  gap_iff check_c970b2b2d406_26 e
example : tests check_c970b2b2d406_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第四条（节选）　阆中古城的保护应当遵循尊重历史、科学规划、分类管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_0ee331bcb530_4 : Rule := ⟨.principles, "阆中古城的保护", "遵循", "尊重历史", ["科学规划", "分类管理", "严格保护", "永续利用"]⟩
theorem rule_0ee331bcb530_4 (e : Evidence) :
    review check_0ee331bcb530_4 e = .unmet ↔ gap check_0ee331bcb530_4 e :=
  gap_iff check_0ee331bcb530_4 e
example : tests check_0ee331bcb530_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十九条（节选）　阆中古城核心保护区内的修缮活动应当符合保护规划和古城维修规范。
规定要求核对
-/
def check_0ee331bcb530_19 : Rule := ⟨.provisions, "阆中古城核心保护区内的修缮活动", "符合", "保护规划和古城维修规范", []⟩
theorem rule_0ee331bcb530_19 (e : Evidence) :
    review check_0ee331bcb530_19 e = .unmet ↔ gap check_0ee331bcb530_19 e :=
  gap_iff check_0ee331bcb530_19 e
example : tests check_0ee331bcb530_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第七条（节选）　从事防震减灾活动，应当遵守国家有关防震减灾标准。
标准规范核对
-/
def check_e6dde9287e30_7 : Rule := ⟨.technical, "从事防震减灾活动，", "遵守", "国家有关防震减灾标准", []⟩
theorem rule_e6dde9287e30_7 (e : Evidence) :
    review check_e6dde9287e30_7 e = .unmet ↔ gap check_e6dde9287e30_7 e :=
  gap_iff check_e6dde9287e30_7 e
example : tests check_e6dde9287e30_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十九条（节选）　地震监测台网及强震动监测设施的设计、施工及采用的设备、软件，应当符合国家相关技术标准和规范。
规定要求核对
-/
def check_e6dde9287e30_19 : Rule := ⟨.provisions, "地震监测台网及强震动监测设施的设计、施工及采用的设备、软件，", "符合", "国家相关技术标准和规范", []⟩
theorem rule_e6dde9287e30_19 (e : Evidence) :
    review check_e6dde9287e30_19 e = .unmet ↔ gap check_e6dde9287e30_19 e :=
  gap_iff check_e6dde9287e30_19 e
example : tests check_e6dde9287e30_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第五条（节选）　签订集体合同应当遵循平等合作、协商一致、维护正常生产经营秩序的原则。
并列原则核对
-/
def check_88b13df21348_5 : Rule := ⟨.principles, "签订集体合同", "遵循", "平等合作", ["协商一致", "维护正常生产经营秩序"]⟩
theorem rule_88b13df21348_5 (e : Evidence) :
    review check_88b13df21348_5 e = .unmet ↔ gap check_88b13df21348_5 e :=
  gap_iff check_88b13df21348_5 e
example : tests check_88b13df21348_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第八条（节选）　非税收入项目的设立和管理应当坚持依法、公开、公平、公正的原则，
并列原则核对
-/
def check_9285a0a8458d_8 : Rule := ⟨.principles, "非税收入项目的设立和管理", "坚持", "依法", ["公开", "公平", "公正"]⟩
theorem rule_9285a0a8458d_8 (e : Evidence) :
    review check_9285a0a8458d_8 e = .unmet ↔ gap check_9285a0a8458d_8 e :=
  gap_iff check_9285a0a8458d_8 e
example : tests check_9285a0a8458d_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十四条（节选）　风景名胜区详细规划，应当符合风景名胜区总体规划。
规划方案核对
-/
def check_176ca4b79cef_14 : Rule := ⟨.planning, "风景名胜区详细规划，", "符合", "风景名胜区总体规划", []⟩
theorem rule_176ca4b79cef_14 (e : Evidence) :
    review check_176ca4b79cef_14 e = .unmet ↔ gap check_176ca4b79cef_14 e :=
  gap_iff check_176ca4b79cef_14 e
example : tests check_176ca4b79cef_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十五条（节选）　进入风景名胜区的车辆、船只等交通工具，应当遵守风景名胜区管理机构的相关规定，
规定要求核对
-/
def check_176ca4b79cef_45 : Rule := ⟨.provisions, "进入风景名胜区的车辆、船只等交通工具，", "遵守", "风景名胜区管理机构的相关规定", []⟩
theorem rule_176ca4b79cef_45 (e : Evidence) :
    review check_176ca4b79cef_45 e = .unmet ↔ gap check_176ca4b79cef_45 e :=
  gap_iff check_176ca4b79cef_45 e
example : tests check_176ca4b79cef_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十七条（节选）　餐饮服务场所应当符合餐饮服务食品安全标准，
标准规范核对
-/
def check_d040942681ff_37 : Rule := ⟨.technical, "餐饮服务场所", "符合", "餐饮服务食品安全标准", []⟩
theorem rule_d040942681ff_37 (e : Evidence) :
    review check_d040942681ff_37 e = .unmet ↔ gap check_d040942681ff_37 e :=
  gap_iff check_d040942681ff_37 e
example : tests check_d040942681ff_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十四条（节选）　食品摊贩从事食品经营，应当符合食品安全要求，
规定要求核对
-/
def check_d040942681ff_54 : Rule := ⟨.provisions, "食品摊贩从事食品经营，", "符合", "食品安全要求", []⟩
theorem rule_d040942681ff_54 (e : Evidence) :
    review check_d040942681ff_54 e = .unmet ↔ gap check_d040942681ff_54 e :=
  gap_iff check_d040942681ff_54 e
example : tests check_d040942681ff_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十八条（节选）　网络食品经营监督管理应当坚持严守底线、线上线下一体化监管的原则。
并列原则核对
-/
def check_d040942681ff_58 : Rule := ⟨.principles, "网络食品经营监督管理", "坚持", "严守底线", ["线上线下一体化监管"]⟩
theorem rule_d040942681ff_58 (e : Evidence) :
    review check_d040942681ff_58 e = .unmet ↔ gap check_d040942681ff_58 e :=
  gap_iff check_d040942681ff_58 e
example : tests check_d040942681ff_58 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十三条（节选）　标志应当符合国家有关图形标志标准。
标准规范核对
-/
def check_9a7ad601dfb4_13 : Rule := ⟨.technical, "标志", "符合", "国家有关图形标志标准", []⟩
theorem rule_9a7ad601dfb4_13 (e : Evidence) :
    review check_9a7ad601dfb4_13 e = .unmet ↔ gap check_9a7ad601dfb4_13 e :=
  gap_iff check_9a7ad601dfb4_13 e
example : tests check_9a7ad601dfb4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十四条（节选）　饮用水水源的水质应当符合国家相关标准，
标准规范核对
-/
def check_9a7ad601dfb4_14 : Rule := ⟨.technical, "饮用水水源的水质", "符合", "国家相关标准", []⟩
theorem rule_9a7ad601dfb4_14 (e : Evidence) :
    review check_9a7ad601dfb4_14 e = .unmet ↔ gap check_9a7ad601dfb4_14 e :=
  gap_iff check_9a7ad601dfb4_14 e
example : tests check_9a7ad601dfb4_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十八条（节选）　高速公路交通标志、标线应当符合国家有关标准和技术规范。
标准规范核对
-/
def check_e5669cdbddaf_38 : Rule := ⟨.technical, "高速公路交通标志、标线", "符合", "国家有关标准和技术规范", []⟩
theorem rule_e5669cdbddaf_38 (e : Evidence) :
    review check_e5669cdbddaf_38 e = .unmet ↔ gap check_e5669cdbddaf_38 e :=
  gap_iff check_e5669cdbddaf_38 e
example : tests check_e5669cdbddaf_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
