import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十八条（节选）　县级以上人民政府绿化委员会办公室应当在每年10月发布适宜造林的地点、面积和树种，对确定的义务植树地点，应当征得土地所有权人或者土地使用权人同意。
相邻行为分别核对义务与义务
-/
def check_2893ef6bba5b_18 : Rule :=
  ⟨⟨"县级以上人民政府绿化委员会办公室", .duty, "在每年10月发布适宜造林的地点、面积和树种，对确定的义务植树地点"⟩, ⟨"", .duty, "征得土地所有权人或者土地使用权人同意"⟩⟩
theorem rule_2893ef6bba5b_18 (a b : Evidence) :
    review check_2893ef6bba5b_18 a b =
      (interpret check_2893ef6bba5b_18.first.mode .yes, interpret check_2893ef6bba5b_18.second.mode .yes) ↔
      (a.applies check_2893ef6bba5b_18.first = .yes ∧ a.occurrence check_2893ef6bba5b_18.first = .yes) ∧
      (b.applies check_2893ef6bba5b_18.second = .yes ∧ b.occurrence check_2893ef6bba5b_18.second = .yes) :=
  review_iff check_2893ef6bba5b_18 a b
example : tests check_2893ef6bba5b_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第四条（节选）　人工影响天气工作机构应当把防灾减灾、促进生态文明建设、服务经济社会发展放在首位，在满足公益性服务的基础上，可以根据需要开展其他人工影响天气服务。
相邻行为分别核对义务与可选行为
-/
def check_ee558237ce8d_4 : Rule :=
  ⟨⟨"人工影响天气工作机构", .duty, "把防灾减灾、促进生态文明建设、服务经济社会发展放在首位，在满足公益性服务的基础上"⟩, ⟨"", .option, "根据需要开展其他人工影响天气服务"⟩⟩
theorem rule_ee558237ce8d_4 (a b : Evidence) :
    review check_ee558237ce8d_4 a b =
      (interpret check_ee558237ce8d_4.first.mode .yes, interpret check_ee558237ce8d_4.second.mode .yes) ↔
      (a.applies check_ee558237ce8d_4.first = .yes ∧ a.occurrence check_ee558237ce8d_4.first = .yes) ∧
      (b.applies check_ee558237ce8d_4.second = .yes ∧ b.occurrence check_ee558237ce8d_4.second = .yes) :=
  review_iff check_ee558237ce8d_4 a b
example : tests check_ee558237ce8d_4 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第十六条（节选）　教育、体育部门和学校应当组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖、脊柱侧弯、心理疾病等不良健康状况，家庭应当予以配合。
相邻行为分别核对义务与义务
-/
def check_c455b91e5b79_16 : Rule :=
  ⟨⟨"教育、体育部门和学校", .duty, "组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖、脊柱侧弯、心理疾病等不良健康状况"⟩, ⟨"家庭", .duty, "予以配合"⟩⟩
theorem rule_c455b91e5b79_16 (a b : Evidence) :
    review check_c455b91e5b79_16 a b =
      (interpret check_c455b91e5b79_16.first.mode .yes, interpret check_c455b91e5b79_16.second.mode .yes) ↔
      (a.applies check_c455b91e5b79_16.first = .yes ∧ a.occurrence check_c455b91e5b79_16.first = .yes) ∧
      (b.applies check_c455b91e5b79_16.second = .yes ∧ b.occurrence check_c455b91e5b79_16.second = .yes) :=
  review_iff check_c455b91e5b79_16 a b
example : tests check_c455b91e5b79_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十六条（节选）　任何组织和个人有权举报保健用品生产、销售中的违法行为，有权向有关部门了解保健用品安全信息，对保健用品安全监督管理工作提出意见和建议。
相邻行为分别核对权利与权利
-/
def check_a61d605622df_26 : Rule :=
  ⟨⟨"任何组织和个人", .right, "举报保健用品生产、销售中的违法行为"⟩, ⟨"", .right, "向有关部门了解保健用品安全信息，对保健用品安全监督管理工作提出意见和建议"⟩⟩
theorem rule_a61d605622df_26 (a b : Evidence) :
    review check_a61d605622df_26 a b =
      (interpret check_a61d605622df_26.first.mode .yes, interpret check_a61d605622df_26.second.mode .yes) ↔
      (a.applies check_a61d605622df_26.first = .yes ∧ a.occurrence check_a61d605622df_26.first = .yes) ∧
      (b.applies check_a61d605622df_26.second = .yes ∧ b.occurrence check_a61d605622df_26.second = .yes) :=
  review_iff check_a61d605622df_26 a b
example : tests check_a61d605622df_26 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第七十七条（节选）　单位和个人涉嫌借养老服务名义实施非法集资、诈骗等违法行为的，公安机关应当依法查处，其他有关部门应当协助配合，并按照规定移送有关证据材料。
相邻行为分别核对义务与义务
-/
def check_452161a4cf5b_77 : Rule :=
  ⟨⟨"单位和个人涉嫌借养老服务名义实施非法集资、诈骗等违法行为的，公安机关", .duty, "依法查处"⟩, ⟨"其他有关部门", .duty, "协助配合，并按照规定移送有关证据材料"⟩⟩
theorem rule_452161a4cf5b_77 (a b : Evidence) :
    review check_452161a4cf5b_77 a b =
      (interpret check_452161a4cf5b_77.first.mode .yes, interpret check_452161a4cf5b_77.second.mode .yes) ↔
      (a.applies check_452161a4cf5b_77.first = .yes ∧ a.occurrence check_452161a4cf5b_77.first = .yes) ∧
      (b.applies check_452161a4cf5b_77.second = .yes ∧ b.occurrence check_452161a4cf5b_77.second = .yes) :=
  review_iff check_452161a4cf5b_77 a b
example : tests check_452161a4cf5b_77 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十三条（节选）　种子使用者有权按照自己的意愿购买种子，任何单位和个人不得非法干预。
相邻行为分别核对权利与禁止
-/
def check_b2202d0dd9e2_33 : Rule :=
  ⟨⟨"种子使用者", .right, "按照自己的意愿购买种子"⟩, ⟨"任何单位和个人", .ban, "非法干预"⟩⟩
theorem rule_b2202d0dd9e2_33 (a b : Evidence) :
    review check_b2202d0dd9e2_33 a b =
      (interpret check_b2202d0dd9e2_33.first.mode .yes, interpret check_b2202d0dd9e2_33.second.mode .yes) ↔
      (a.applies check_b2202d0dd9e2_33.first = .yes ∧ a.occurrence check_b2202d0dd9e2_33.first = .yes) ∧
      (b.applies check_b2202d0dd9e2_33.second = .yes ∧ b.occurrence check_b2202d0dd9e2_33.second = .yes) :=
  review_iff check_b2202d0dd9e2_33 a b
example : tests check_b2202d0dd9e2_33 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十四条（节选）　国有林场护林员开展森林资源巡查，应当佩戴统一标识，有权对破坏国有林场自然资源或者违反有关法律、法规的行为予以制止，并及时向国有林场管理机构报告。
相邻行为分别核对义务与权利
-/
def check_d2f6205bd09d_24 : Rule :=
  ⟨⟨"国有林场护林员开展森林资源巡查，", .duty, "佩戴统一标识"⟩, ⟨"", .right, "对破坏国有林场自然资源或者违反有关法律、法规的行为予以制止，并及时向国有林场管理机构报告"⟩⟩
theorem rule_d2f6205bd09d_24 (a b : Evidence) :
    review check_d2f6205bd09d_24 a b =
      (interpret check_d2f6205bd09d_24.first.mode .yes, interpret check_d2f6205bd09d_24.second.mode .yes) ↔
      (a.applies check_d2f6205bd09d_24.first = .yes ∧ a.occurrence check_d2f6205bd09d_24.first = .yes) ∧
      (b.applies check_d2f6205bd09d_24.second = .yes ∧ b.occurrence check_d2f6205bd09d_24.second = .yes) :=
  review_iff check_d2f6205bd09d_24 a b
example : tests check_d2f6205bd09d_24 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会可以对省人民代表大会制定的地方性法规进行部分修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_3f94a88eb82f_5 : Rule :=
  ⟨⟨"在省人民代表大会闭会期间，省人民代表大会常务委员会", .option, "对省人民代表大会制定的地方性法规进行部分修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_3f94a88eb82f_5 (a b : Evidence) :
    review check_3f94a88eb82f_5 a b =
      (interpret check_3f94a88eb82f_5.first.mode .yes, interpret check_3f94a88eb82f_5.second.mode .yes) ↔
      (a.applies check_3f94a88eb82f_5.first = .yes ∧ a.occurrence check_3f94a88eb82f_5.first = .yes) ∧
      (b.applies check_3f94a88eb82f_5.second = .yes ∧ b.occurrence check_3f94a88eb82f_5.second = .yes) :=
  review_iff check_3f94a88eb82f_5 a b
example : tests check_3f94a88eb82f_5 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十一条（节选）　通过大数据分析、挖掘、整合等取得的数据或者得出的结论，可能危害国家安全、损害国家利益、社会公共利益的，不得使用、传播，并应当立即停止相关活动，报公安机关依法予以处理。
相邻行为分别核对禁止与义务
-/
def check_a29264758ec6_31 : Rule :=
  ⟨⟨"通过大数据分析、挖掘、整合等取得的数据或者得出的结论，可能危害国家安全、损害国家利益、社会公共利益的，", .ban, "使用、传播"⟩, ⟨"并", .duty, "立即停止相关活动，报公安机关依法予以处理"⟩⟩
theorem rule_a29264758ec6_31 (a b : Evidence) :
    review check_a29264758ec6_31 a b =
      (interpret check_a29264758ec6_31.first.mode .yes, interpret check_a29264758ec6_31.second.mode .yes) ↔
      (a.applies check_a29264758ec6_31.first = .yes ∧ a.occurrence check_a29264758ec6_31.first = .yes) ∧
      (b.applies check_a29264758ec6_31.second = .yes ∧ b.occurrence check_a29264758ec6_31.second = .yes) :=
  review_iff check_a29264758ec6_31 a b
example : tests check_a29264758ec6_31 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十八条（节选）　宗教团体、宗教活动场所、宗教教职人员按照宗教习惯可以接受公民自愿捐赠的布施、乜贴、奉献等宗教性捐赠，但是不得以任何方式索捐。
相邻行为分别核对可选行为与禁止
-/
def check_5ca8e990f689_48 : Rule :=
  ⟨⟨"宗教团体、宗教活动场所、宗教教职人员按照宗教习惯", .option, "接受公民自愿捐赠的布施、乜贴、奉献等宗教性捐赠"⟩, ⟨"但是", .ban, "以任何方式索捐"⟩⟩
theorem rule_5ca8e990f689_48 (a b : Evidence) :
    review check_5ca8e990f689_48 a b =
      (interpret check_5ca8e990f689_48.first.mode .yes, interpret check_5ca8e990f689_48.second.mode .yes) ↔
      (a.applies check_5ca8e990f689_48.first = .yes ∧ a.occurrence check_5ca8e990f689_48.first = .yes) ∧
      (b.applies check_5ca8e990f689_48.second = .yes ∧ b.occurrence check_5ca8e990f689_48.second = .yes) :=
  review_iff check_5ca8e990f689_48 a b
example : tests check_5ca8e990f689_48 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十二条（节选）　居民委员会依照法律和自治章程规定管理居民委员会的财产，可以从事为履行职能所需要的民事活动，但是不得提供担保。
相邻行为分别核对可选行为与禁止
-/
def check_39e9a4982da2_12 : Rule :=
  ⟨⟨"居民委员会依照法律和自治章程规定管理居民委员会的财产，", .option, "从事为履行职能所需要的民事活动"⟩, ⟨"但是", .ban, "提供担保"⟩⟩
theorem rule_39e9a4982da2_12 (a b : Evidence) :
    review check_39e9a4982da2_12 a b =
      (interpret check_39e9a4982da2_12.first.mode .yes, interpret check_39e9a4982da2_12.second.mode .yes) ↔
      (a.applies check_39e9a4982da2_12.first = .yes ∧ a.occurrence check_39e9a4982da2_12.first = .yes) ∧
      (b.applies check_39e9a4982da2_12.second = .yes ∧ b.occurrence check_39e9a4982da2_12.second = .yes) :=
  review_iff check_39e9a4982da2_12 a b
example : tests check_39e9a4982da2_12 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第十一条（节选）　村民委员会可以从事为履行职能所需要的民事活动，但是不得提供担保。
相邻行为分别核对可选行为与禁止
-/
def check_9c33de8baf07_11 : Rule :=
  ⟨⟨"村民委员会", .option, "从事为履行职能所需要的民事活动"⟩, ⟨"但是", .ban, "提供担保"⟩⟩
theorem rule_9c33de8baf07_11 (a b : Evidence) :
    review check_9c33de8baf07_11 a b =
      (interpret check_9c33de8baf07_11.first.mode .yes, interpret check_9c33de8baf07_11.second.mode .yes) ↔
      (a.applies check_9c33de8baf07_11.first = .yes ∧ a.occurrence check_9c33de8baf07_11.first = .yes) ∧
      (b.applies check_9c33de8baf07_11.second = .yes ∧ b.occurrence check_9c33de8baf07_11.second = .yes) :=
  review_iff check_9c33de8baf07_11 a b
example : tests check_9c33de8baf07_11 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十九条（节选）　国有、集体经济组织或者村民委员会流转森林、林木、林地已经进行森林资源资产评估的，流转价格应当以资产评估价值为基准，原则上不得低于评估价值。
相邻行为分别核对义务与禁止
-/
def check_99079c04de67_19 : Rule :=
  ⟨⟨"国有、集体经济组织或者村民委员会流转森林、林木、林地已经进行森林资源资产评估的，流转价格", .duty, "以资产评估价值为基准"⟩, ⟨"原则上", .ban, "低于评估价值"⟩⟩
theorem rule_99079c04de67_19 (a b : Evidence) :
    review check_99079c04de67_19 a b =
      (interpret check_99079c04de67_19.first.mode .yes, interpret check_99079c04de67_19.second.mode .yes) ↔
      (a.applies check_99079c04de67_19.first = .yes ∧ a.occurrence check_99079c04de67_19.first = .yes) ∧
      (b.applies check_99079c04de67_19.second = .yes ∧ b.occurrence check_99079c04de67_19.second = .yes) :=
  review_iff check_99079c04de67_19 a b
example : tests check_99079c04de67_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第十八条（节选）　县以上气象主管机构及有关部门应当加强气候资源保护的监督管理，避免气候环境恶化，对可能造成局地气候不利影响或者直接涉及公众气候环境权益的建设项目，应当组织听证会。
相邻行为分别核对义务与义务
-/
def check_d084b077a4f8_18 : Rule :=
  ⟨⟨"县以上气象主管机构及有关部门", .duty, "加强气候资源保护的监督管理，避免气候环境恶化，对可能造成局地气候不利影响或者直接涉及公众气候环境权益的建设项目"⟩, ⟨"", .duty, "组织听证会"⟩⟩
theorem rule_d084b077a4f8_18 (a b : Evidence) :
    review check_d084b077a4f8_18 a b =
      (interpret check_d084b077a4f8_18.first.mode .yes, interpret check_d084b077a4f8_18.second.mode .yes) ↔
      (a.applies check_d084b077a4f8_18.first = .yes ∧ a.occurrence check_d084b077a4f8_18.first = .yes) ∧
      (b.applies check_d084b077a4f8_18.second = .yes ∧ b.occurrence check_d084b077a4f8_18.second = .yes) :=
  review_iff check_d084b077a4f8_18 a b
example : tests check_d084b077a4f8_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第七十一条（节选）　市场监督管理、农业农村等部门可以根据食品安全监督管理工作需要，在食品生产经营企业推行建立电子信息追溯系统，食品生产经营企业应当予以配合。
相邻行为分别核对可选行为与义务
-/
def check_fe71c29d6ed8_71 : Rule :=
  ⟨⟨"市场监督管理、农业农村等部门", .option, "根据食品安全监督管理工作需要，在食品生产经营企业推行建立电子信息追溯系统"⟩, ⟨"食品生产经营企业", .duty, "予以配合"⟩⟩
theorem rule_fe71c29d6ed8_71 (a b : Evidence) :
    review check_fe71c29d6ed8_71 a b =
      (interpret check_fe71c29d6ed8_71.first.mode .yes, interpret check_fe71c29d6ed8_71.second.mode .yes) ↔
      (a.applies check_fe71c29d6ed8_71.first = .yes ∧ a.occurrence check_fe71c29d6ed8_71.first = .yes) ∧
      (b.applies check_fe71c29d6ed8_71.second = .yes ∧ b.occurrence check_fe71c29d6ed8_71.second = .yes) :=
  review_iff check_fe71c29d6ed8_71 a b
example : tests check_fe71c29d6ed8_71 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十八条（节选）　黔中水利枢纽工程涉及的县级以上人民政府生态环境等主管部门应当加强对黔中水利枢纽工程水源保护区水污染防治和生态环境保护的监督检查，对造成水质污染和生态环境破坏的单位或者个人，应当依法处理。
相邻行为分别核对义务与义务
-/
def check_707974229dac_28 : Rule :=
  ⟨⟨"黔中水利枢纽工程涉及的县级以上人民政府生态环境等主管部门", .duty, "加强对黔中水利枢纽工程水源保护区水污染防治和生态环境保护的监督检查，对造成水质污染和生态环境破坏的单位或者个人"⟩, ⟨"", .duty, "依法处理"⟩⟩
theorem rule_707974229dac_28 (a b : Evidence) :
    review check_707974229dac_28 a b =
      (interpret check_707974229dac_28.first.mode .yes, interpret check_707974229dac_28.second.mode .yes) ↔
      (a.applies check_707974229dac_28.first = .yes ∧ a.occurrence check_707974229dac_28.first = .yes) ∧
      (b.applies check_707974229dac_28.second = .yes ∧ b.occurrence check_707974229dac_28.second = .yes) :=
  review_iff check_707974229dac_28 a b
example : tests check_707974229dac_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
