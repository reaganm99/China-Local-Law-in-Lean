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

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十条（节选）　任何单位和个人不得在规划控制区内进行开矿、采砂等破坏自然景观和生态环境的活动。
普遍禁止
-/
def check_af72032b615f_10 : Rule := ⟨.publicActors, "任何单位和个人", "在规划控制区内进行开矿、采砂等破坏自然景观和生态环境的活动", true⟩
theorem rule_af72032b615f_10 (xs : List Entry) :
    review check_af72032b615f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af72032b615f_10 x :=
  witness _ _
example : tests check_af72032b615f_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十七条（节选）　任何单位和个人不得侵占绿地、破坏林木、花草，采集花果。
普遍禁止
-/
def check_e9fe6c53d35b_17 : Rule := ⟨.publicActors, "任何单位和个人", "侵占绿地、破坏林木、花草，采集花果", true⟩
theorem rule_e9fe6c53d35b_17 (xs : List Entry) :
    review check_e9fe6c53d35b_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9fe6c53d35b_17 x :=
  witness _ _
example : tests check_e9fe6c53d35b_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十四条（节选）　任何单位和个人不得损坏和擅自改装、拆除或者迁移市政消防供水设施。
普遍禁止
-/
def check_7b8391d0e3f8_24 : Rule := ⟨.publicActors, "任何单位和个人", "损坏和擅自改装、拆除或者迁移市政消防供水设施", true⟩
theorem rule_7b8391d0e3f8_24 (xs : List Entry) :
    review check_7b8391d0e3f8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b8391d0e3f8_24 x :=
  witness _ _
example : tests check_7b8391d0e3f8_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十六条（节选）　社区居民委员会、村民委员会应当建立健身点，并根据各自特点、条件，组织居民、村民开展适宜的健身活动。
村居委员会职责
-/
def check_a12901c45cbf_26 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "建立健身点，并根据各自特点、条件，组织居民、村民开展适宜的健身活动", false⟩
theorem rule_a12901c45cbf_26 (xs : List Entry) :
    review check_a12901c45cbf_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a12901c45cbf_26 x :=
  witness _ _
example : tests check_a12901c45cbf_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将养犬管理工作纳入网格化管理体系，依法履行养犬管理相关职责。
乡镇和街道职责
-/
def check_f608e370159b_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将养犬管理工作纳入网格化管理体系，依法履行养犬管理相关职责", false⟩
theorem rule_f608e370159b_6 (xs : List Entry) :
    review check_f608e370159b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f608e370159b_6 x :=
  witness _ _
example : tests check_f608e370159b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十六条（节选）　任何单位和个人不得自行掩埋、丢弃、买卖、加工犬只尸体。
普遍禁止
-/
def check_f608e370159b_26 : Rule := ⟨.publicActors, "任何单位和个人", "自行掩埋、丢弃、买卖、加工犬只尸体", true⟩
theorem rule_f608e370159b_26 (xs : List Entry) :
    review check_f608e370159b_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f608e370159b_26 x :=
  witness _ _
example : tests check_f608e370159b_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十三条（节选）　任何单位和个人不得侵占和挪用。
普遍禁止
-/
def check_f2cfa542b52f_23 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和挪用", true⟩
theorem rule_f2cfa542b52f_23 (xs : List Entry) :
    review check_f2cfa542b52f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2cfa542b52f_23 x :=
  witness _ _
example : tests check_f2cfa542b52f_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第三条（节选）　任何单位和个人都应当采取措施，减少危险废物的产生量，促进危险废物的综合利用，降低危险废物的危害性。
普遍义务
-/
def check_2f418fe841d4_3 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，减少危险废物的产生量，促进危险废物的综合利用，降低危险废物的危害性", false⟩
theorem rule_2f418fe841d4_3 (xs : List Entry) :
    review check_2f418fe841d4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f418fe841d4_3 x :=
  witness _ _
example : tests check_2f418fe841d4_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十八条（节选）　任何单位和个人不得擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志。
普遍禁止
-/
def check_f7ea3c4dc2b8_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志", true⟩
theorem rule_f7ea3c4dc2b8_38 (xs : List Entry) :
    review check_f7ea3c4dc2b8_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7ea3c4dc2b8_38 x :=
  witness _ _
example : tests check_f7ea3c4dc2b8_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第七条（节选）　村（居）民委员会应当将反餐饮浪费纳入村规民约、居民公约，协助做好反餐饮浪费工作。
村居委员会职责
-/
def check_30883d445a01_7 : Rule := ⟨.committees, "村（居）民委员会", "将反餐饮浪费纳入村规民约、居民公约，协助做好反餐饮浪费工作", false⟩
theorem rule_30883d445a01_7 (xs : List Entry) :
    review check_30883d445a01_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30883d445a01_7 x :=
  witness _ _
example : tests check_30883d445a01_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十四条（节选）　任何单位和个人不得采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁。
普遍禁止
-/
def check_71d2fef7b361_34 : Rule := ⟨.publicActors, "任何单位和个人", "采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁", true⟩
theorem rule_71d2fef7b361_34 (xs : List Entry) :
    review check_71d2fef7b361_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71d2fef7b361_34 x :=
  witness _ _
example : tests check_71d2fef7b361_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十五条（节选）　任何单位和个人不得擅自编排门牌号和使用非标准门牌。
普遍禁止
-/
def check_9a81fb0719e0_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自编排门牌号和使用非标准门牌", true⟩
theorem rule_9a81fb0719e0_15 (xs : List Entry) :
    review check_9a81fb0719e0_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a81fb0719e0_15 x :=
  witness _ _
example : tests check_9a81fb0719e0_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第七条（节选）　社区居民委员会、村民委员会应当以服务居（村）民为宗旨，发挥基层群众性自治组织作用，在基层党组织的领导下，履行法定职责，协助县（市）区人民政府或者街道办事处、乡（镇）人民政府开展工作。
村居委员会职责
-/
def check_913c11d90d70_7 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "以服务居（村）民为宗旨，发挥基层群众性自治组织作用，在基层党组织的领导下，履行法定职责，协助县（市）区人民政府或者街道办事处、乡（镇）人民政府开展工作", false⟩
theorem rule_913c11d90d70_7 (xs : List Entry) :
    review check_913c11d90d70_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_913c11d90d70_7 x :=
  witness _ _
example : tests check_913c11d90d70_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十五条（节选）　社区居民委员会、村民委员会应当在基层党组织的领导下，组织居（村）民依法制定或者修改居民公约、村规民约、村民自治章程，并报街道办事处或者乡（镇）人民政府备案。
村居委员会职责
-/
def check_913c11d90d70_25 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "在基层党组织的领导下，组织居（村）民依法制定或者修改居民公约、村规民约、村民自治章程，并报街道办事处或者乡（镇）人民政府备案", false⟩
theorem rule_913c11d90d70_25 (xs : List Entry) :
    review check_913c11d90d70_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_913c11d90d70_25 x :=
  witness _ _
example : tests check_913c11d90d70_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十七条（节选）　社区居民委员会、村民委员会应当通过设立宣传栏、电子屏等社区公共文化设施,宣传社会主义核心价值观,弘扬中华优秀传统文化、革命文化和社会主义先进文化,宣传好人好事,提升公共文化服务水平。
村居委员会职责
-/
def check_913c11d90d70_27 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "通过设立宣传栏、电子屏等社区公共文化设施,宣传社会主义核心价值观,弘扬中华优秀传统文化、革命文化和社会主义先进文化,宣传好人好事,提升公共文化服务水平", false⟩
theorem rule_913c11d90d70_27 (xs : List Entry) :
    review check_913c11d90d70_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_913c11d90d70_27 x :=
  witness _ _
example : tests check_913c11d90d70_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第七条（节选）　任何单位和个人应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_5152916e18a2_7 : Rule := ⟨.publicActors, "任何单位和个人", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_5152916e18a2_7 (xs : List Entry) :
    review check_5152916e18a2_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5152916e18a2_7 x :=
  witness _ _
example : tests check_5152916e18a2_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三十条（节选）　任何单位和个人不得改变湿地、河流、沟渠、水塘的地形和自然地貌。
普遍禁止
-/
def check_6bf7c35e6774_30 : Rule := ⟨.publicActors, "任何单位和个人", "改变湿地、河流、沟渠、水塘的地形和自然地貌", true⟩
theorem rule_6bf7c35e6774_30 (xs : List Entry) :
    review check_6bf7c35e6774_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bf7c35e6774_30 x :=
  witness _ _
example : tests check_6bf7c35e6774_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十四条（节选）　居民委员会、村民委员会应当为妇女参与居民自治、村民自治提供便利、创造条件。
村居委员会职责
-/
def check_9f45e7c83c59_14 : Rule := ⟨.committees, "居民委员会、村民委员会", "为妇女参与居民自治、村民自治提供便利、创造条件", false⟩
theorem rule_9f45e7c83c59_14 (xs : List Entry) :
    review check_9f45e7c83c59_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f45e7c83c59_14 x :=
  witness _ _
example : tests check_9f45e7c83c59_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照各自的职责，做好学前教育工作。
乡镇和街道职责
-/
def check_d9106782bc39_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自的职责，做好学前教育工作", false⟩
theorem rule_d9106782bc39_5 (xs : List Entry) :
    review check_d9106782bc39_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9106782bc39_5 x :=
  witness _ _
example : tests check_d9106782bc39_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十条（节选）　任何组织和个人不得擅自改变配套幼儿园性质和用途。
普遍禁止
-/
def check_d9106782bc39_10 : Rule := ⟨.publicActors, "任何组织和个人", "擅自改变配套幼儿园性质和用途", true⟩
theorem rule_d9106782bc39_10 (xs : List Entry) :
    review check_d9106782bc39_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9106782bc39_10 x :=
  witness _ _
example : tests check_d9106782bc39_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五条（节选）　乡(镇)人民政府、街道办事处应当按照职责，加强对本行政区域内生产经营单位安全生产的监督检查，协助上级人民政府有关部门依法履行安全生产监督管理职责。
乡镇和街道职责
-/
def check_df78ac8642fc_5 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "按照职责，加强对本行政区域内生产经营单位安全生产的监督检查，协助上级人民政府有关部门依法履行安全生产监督管理职责", false⟩
theorem rule_df78ac8642fc_5 (xs : List Entry) :
    review check_df78ac8642fc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df78ac8642fc_5 x :=
  witness _ _
example : tests check_df78ac8642fc_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十九条（节选）　任何单位和个人不得随意侵占、破坏回族墓地。
普遍禁止
-/
def check_0f14257b68c7_39 : Rule := ⟨.publicActors, "任何单位和个人", "随意侵占、破坏回族墓地", true⟩
theorem rule_0f14257b68c7_39 (xs : List Entry) :
    review check_0f14257b68c7_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f14257b68c7_39 x :=
  witness _ _
example : tests check_0f14257b68c7_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第五十七条（节选）　任何单位和个人均应当按照有关规定缴纳生活垃圾处理费。
普遍义务
-/
def check_19bd959a2791_57 : Rule := ⟨.publicActors, "任何单位和个人均", "按照有关规定缴纳生活垃圾处理费", false⟩
theorem rule_19bd959a2791_57 (xs : List Entry) :
    review check_19bd959a2791_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19bd959a2791_57 x :=
  witness _ _
example : tests check_19bd959a2791_57 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本辖区内旅游业发展相关工作。
乡镇和街道职责
-/
def check_a355a167776d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本辖区内旅游业发展相关工作", false⟩
theorem rule_a355a167776d_5 (xs : List Entry) :
    review check_a355a167776d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a355a167776d_5 x :=
  witness _ _
example : tests check_a355a167776d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第三十六条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_415d0b1a74dd_36 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_415d0b1a74dd_36 (xs : List Entry) :
    review check_415d0b1a74dd_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_415d0b1a74dd_36 x :=
  witness _ _
example : tests check_415d0b1a74dd_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四条（节选）　各级人民政府应当实施科技兴林，普及林业科学技术知识，鼓励林业科学研究和技术发明创造，提高林业科学技术水平。
各级职责
-/
def check_08b28a7c83e7_4 : Rule := ⟨.localLevels, "各级人民政府", "实施科技兴林，普及林业科学技术知识，鼓励林业科学研究和技术发明创造，提高林业科学技术水平", false⟩
theorem rule_08b28a7c83e7_4 (xs : List Entry) :
    review check_08b28a7c83e7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08b28a7c83e7_4 x :=
  witness _ _
example : tests check_08b28a7c83e7_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五条（节选）　各级人民政府应当组织全民义务植树，开展植树造林活动。
各级职责
-/
def check_08b28a7c83e7_5 : Rule := ⟨.localLevels, "各级人民政府", "组织全民义务植树，开展植树造林活动", false⟩
theorem rule_08b28a7c83e7_5 (xs : List Entry) :
    review check_08b28a7c83e7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08b28a7c83e7_5 x :=
  witness _ _
example : tests check_08b28a7c83e7_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十一条（节选）　任何单位和个人不得收购、加工、运输明知是盗伐、滥伐等非法来源的林木。
普遍禁止
-/
def check_08b28a7c83e7_41 : Rule := ⟨.publicActors, "任何单位和个人", "收购、加工、运输明知是盗伐、滥伐等非法来源的林木", true⟩
theorem rule_08b28a7c83e7_41 (xs : List Entry) :
    review check_08b28a7c83e7_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08b28a7c83e7_41 x :=
  witness _ _
example : tests check_08b28a7c83e7_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十六条（节选）　任何单位和个人不得损坏、占用无障碍设施或者改变无障碍设施用途。
普遍禁止
-/
def check_173809891173_16 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、占用无障碍设施或者改变无障碍设施用途", true⟩
theorem rule_173809891173_16 (xs : List Entry) :
    review check_173809891173_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_173809891173_16 x :=
  witness _ _
example : tests check_173809891173_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依照有关法律、法规规定，做好气象灾害防御工作。
乡镇和街道职责
-/
def check_496f77c7568f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依照有关法律、法规规定，做好气象灾害防御工作", false⟩
theorem rule_496f77c7568f_5 (xs : List Entry) :
    review check_496f77c7568f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496f77c7568f_5 x :=
  witness _ _
example : tests check_496f77c7568f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十一条（节选）　任何单位或者个人不得破坏或者侵占水土保持设施、设备。
普遍禁止
-/
def check_1bdda1a1df97_11 : Rule := ⟨.publicActors, "任何单位或者个人", "破坏或者侵占水土保持设施、设备", true⟩
theorem rule_1bdda1a1df97_11 (xs : List Entry) :
    review check_1bdda1a1df97_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bdda1a1df97_11 x :=
  witness _ _
example : tests check_1bdda1a1df97_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十四条（节选）　任何单位和个人不得破坏或者擅自改变永久基本农田的保护标志。
普遍禁止
-/
def check_ed6aa9107147_14 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自改变永久基本农田的保护标志", true⟩
theorem rule_ed6aa9107147_14 (xs : List Entry) :
    review check_ed6aa9107147_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed6aa9107147_14 x :=
  witness _ _
example : tests check_ed6aa9107147_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第七条（节选）　社区居民委员会、村民委员会应当做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入居民公约、村规民约，配合乡（镇）人民政府、街道办事处组织、动员、督促居民、村民开展生活垃圾源头减量和分类投放工作。
村居委员会职责
-/
def check_37a5d2476fb6_7 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入居民公约、村规民约，配合乡（镇）人民政府、街道办事处组织、动员、督促居民、村民开展生活垃圾源头减量和分类投放工作", false⟩
theorem rule_37a5d2476fb6_7 (xs : List Entry) :
    review check_37a5d2476fb6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37a5d2476fb6_7 x :=
  witness _ _
example : tests check_37a5d2476fb6_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当确定人员具体负责老年人权益保障工作。
乡镇和街道职责
-/
def check_9463d9cc8fa7_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员具体负责老年人权益保障工作", false⟩
theorem rule_9463d9cc8fa7_4 (xs : List Entry) :
    review check_9463d9cc8fa7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9463d9cc8fa7_4 x :=
  witness _ _
example : tests check_9463d9cc8fa7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处应当为城乡留守、空巢以及失独老年人、无子女老年人提供生活照料、生产帮助、房屋维修、紧急救援、医疗护理、精神慰藉、文化娱乐等关爱服务。
乡镇和街道职责
-/
def check_9463d9cc8fa7_24 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "为城乡留守、空巢以及失独老年人、无子女老年人提供生活照料、生产帮助、房屋维修、紧急救援、医疗护理、精神慰藉、文化娱乐等关爱服务", false⟩
theorem rule_9463d9cc8fa7_24 (xs : List Entry) :
    review check_9463d9cc8fa7_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9463d9cc8fa7_24 x :=
  witness _ _
example : tests check_9463d9cc8fa7_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当扶持邻里互助、亲友相助、志愿服务等养老服务方式，发展适合农村特点的养老服务。
乡镇和街道职责
-/
def check_9463d9cc8fa7_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "扶持邻里互助、亲友相助、志愿服务等养老服务方式，发展适合农村特点的养老服务", false⟩
theorem rule_9463d9cc8fa7_32 (xs : List Entry) :
    review check_9463d9cc8fa7_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9463d9cc8fa7_32 x :=
  witness _ _
example : tests check_9463d9cc8fa7_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十六条（节选）　乡（镇）人民政府、街道办事处应当按照方便老年人的原则，合理设置老年活动室等文体娱乐场所，增加适合老年人的特色文化服务项目。
乡镇和街道职责
-/
def check_9463d9cc8fa7_46 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照方便老年人的原则，合理设置老年活动室等文体娱乐场所，增加适合老年人的特色文化服务项目", false⟩
theorem rule_9463d9cc8fa7_46 (xs : List Entry) :
    review check_9463d9cc8fa7_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9463d9cc8fa7_46 x :=
  witness _ _
example : tests check_9463d9cc8fa7_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十八条（节选）　任何单位和个人不得毁损或者擅自移动轨道交通沿线工程监测设施。
普遍禁止
-/
def check_2ed894ca30c5_18 : Rule := ⟨.publicActors, "任何单位和个人", "毁损或者擅自移动轨道交通沿线工程监测设施", true⟩
theorem rule_2ed894ca30c5_18 (xs : List Entry) :
    review check_2ed894ca30c5_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ed894ca30c5_18 x :=
  witness _ _
example : tests check_2ed894ca30c5_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内家庭暴力的预防、调解、制止和对受害人的救助工作。
乡镇和街道职责
-/
def check_b285b05dbf89_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内家庭暴力的预防、调解、制止和对受害人的救助工作", false⟩
theorem rule_b285b05dbf89_5 (xs : List Entry) :
    review check_b285b05dbf89_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b285b05dbf89_5 x :=
  witness _ _
example : tests check_b285b05dbf89_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十三条（节选）　任何单位和个人不得移动、占用、损毁、涂改保护区、准保护区的防护网、界桩、界碑和警示标志以及保护范围的隔离防护设施和警示标志。
普遍禁止
-/
def check_5c11ad1a5271_13 : Rule := ⟨.publicActors, "任何单位和个人", "移动、占用、损毁、涂改保护区、准保护区的防护网、界桩、界碑和警示标志以及保护范围的隔离防护设施和警示标志", true⟩
theorem rule_5c11ad1a5271_13 (xs : List Entry) :
    review check_5c11ad1a5271_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c11ad1a5271_13 x :=
  witness _ _
example : tests check_5c11ad1a5271_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十八条（节选）　各级人民政府有关部门应当为其提供工作、生活的便利。
各级职责
-/
def check_4604e8b75234_38 : Rule := ⟨.localLevels, "各级人民政府有关部门", "为其提供工作、生活的便利", false⟩
theorem rule_4604e8b75234_38 (xs : List Entry) :
    review check_4604e8b75234_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4604e8b75234_38 x :=
  witness _ _
example : tests check_4604e8b75234_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
