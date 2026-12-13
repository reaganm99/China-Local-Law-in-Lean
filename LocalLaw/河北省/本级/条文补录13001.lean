import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十八条（节选）　对采用告知承诺制办理的行政许可事项,行业主管部门应当在规定期限内对承诺的内容是否属实进行核查,并加强监督管理；对在核查或者日常监督管理中发现承诺不实的,应当责令限期整改。
同句分段核对义务与义务
-/
def check_cf896130120c_28 : Rule :=
  ⟨⟨"对采用告知承诺制办理的行政许可事项,行业主管部门", .duty, "在规定期限内对承诺的内容是否属实进行核查,并加强监督管理"⟩, ⟨"对在核查或者日常监督管理中发现承诺不实的,", .duty, "责令限期整改"⟩⟩
theorem rule_cf896130120c_28 (a b : Evidence) :
    review check_cf896130120c_28 a b =
      (interpret check_cf896130120c_28.first.mode .yes, interpret check_cf896130120c_28.second.mode .yes) ↔
      (a.applies check_cf896130120c_28.first = .yes ∧ a.occurrence check_cf896130120c_28.first = .yes) ∧
      (b.applies check_cf896130120c_28.second = .yes ∧ b.occurrence check_cf896130120c_28.second = .yes) :=
  review_iff check_cf896130120c_28 a b
example : tests check_cf896130120c_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十二条（节选）　选举委员会应当向选民介绍代表候选人的情况，推荐代表候选人的政党、人民团体和选民可以在选民小组会议上介绍所推荐的代表候选人的情况。
同句分段核对义务与可选行为
-/
def check_8cc259167bfe_32 : Rule :=
  ⟨⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩, ⟨"推荐代表候选人的政党、人民团体和选民", .option, "在选民小组会议上介绍所推荐的代表候选人的情况"⟩⟩
theorem rule_8cc259167bfe_32 (a b : Evidence) :
    review check_8cc259167bfe_32 a b =
      (interpret check_8cc259167bfe_32.first.mode .yes, interpret check_8cc259167bfe_32.second.mode .yes) ↔
      (a.applies check_8cc259167bfe_32.first = .yes ∧ a.occurrence check_8cc259167bfe_32.first = .yes) ∧
      (b.applies check_8cc259167bfe_32.second = .yes ∧ b.occurrence check_8cc259167bfe_32.second = .yes) :=
  review_iff check_8cc259167bfe_32 a b
example : tests check_8cc259167bfe_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第十六条（节选）　县级以上各级人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十五条所列情形的，可以向其书面提出审查要求；设区的市、县级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十五条所列情形的，可以向其书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_947ea75fd192_16 : Rule :=
  ⟨⟨"县级以上各级人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十五条所列情形的，", .option, "向其书面提出审查要求"⟩, ⟨"设区的市、县级人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十五条所列情形的，", .option, "向其书面提出审查要求"⟩⟩
theorem rule_947ea75fd192_16 (a b : Evidence) :
    review check_947ea75fd192_16 a b =
      (interpret check_947ea75fd192_16.first.mode .yes, interpret check_947ea75fd192_16.second.mode .yes) ↔
      (a.applies check_947ea75fd192_16.first = .yes ∧ a.occurrence check_947ea75fd192_16.first = .yes) ∧
      (b.applies check_947ea75fd192_16.second = .yes ∧ b.occurrence check_947ea75fd192_16.second = .yes) :=
  review_iff check_947ea75fd192_16 a b
example : tests check_947ea75fd192_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十条（节选）　机动车驶入、驶出道路时，对在道路上的行人和正常行驶的车辆应当让行；驶入、驶出设有主路、辅路的道路时，驶入主路的机动车对在主路正常行驶和驶出主路的车辆应当让行。
同句分段核对义务与义务
-/
def check_50416c5d08e1_30 : Rule :=
  ⟨⟨"机动车驶入、驶出道路时，对在道路上的行人和正常行驶的车辆", .duty, "让行"⟩, ⟨"驶入、驶出设有主路、辅路的道路时，驶入主路的机动车对在主路正常行驶和驶出主路的车辆", .duty, "让行"⟩⟩
theorem rule_50416c5d08e1_30 (a b : Evidence) :
    review check_50416c5d08e1_30 a b =
      (interpret check_50416c5d08e1_30.first.mode .yes, interpret check_50416c5d08e1_30.second.mode .yes) ↔
      (a.applies check_50416c5d08e1_30.first = .yes ∧ a.occurrence check_50416c5d08e1_30.first = .yes) ∧
      (b.applies check_50416c5d08e1_30.second = .yes ∧ b.occurrence check_50416c5d08e1_30.second = .yes) :=
  review_iff check_50416c5d08e1_30 a b
example : tests check_50416c5d08e1_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十二条（节选）　在村镇从事施工的单位必须持有施工资质等级证书，从事建筑业经营的个体工匠必须持有从业资格证书，并按照规定的经营范围承揽施工任务。
同句分段核对义务与义务
-/
def check_b963c3a0416f_22 : Rule :=
  ⟨⟨"在村镇从事施工的单位", .duty, "持有施工资质等级证书"⟩, ⟨"从事建筑业经营的个体工匠", .duty, "持有从业资格证书，并按照规定的经营范围承揽施工任务"⟩⟩
theorem rule_b963c3a0416f_22 (a b : Evidence) :
    review check_b963c3a0416f_22 a b =
      (interpret check_b963c3a0416f_22.first.mode .yes, interpret check_b963c3a0416f_22.second.mode .yes) ↔
      (a.applies check_b963c3a0416f_22.first = .yes ∧ a.occurrence check_b963c3a0416f_22.first = .yes) ∧
      (b.applies check_b963c3a0416f_22.second = .yes ∧ b.occurrence check_b963c3a0416f_22.second = .yes) :=
  review_iff check_b963c3a0416f_22 a b
example : tests check_b963c3a0416f_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第九条（节选）　限额以上的装饰装修工程，装修人应当申领施工许可证后方可进行施工，不得为规避办理施工许可证将工程项目分解后擅自施工。
同句分段核对义务与禁止
-/
def check_a922e41480ae_9 : Rule :=
  ⟨⟨"限额以上的装饰装修工程，装修人", .duty, "申领施工许可证后方可进行施工"⟩, ⟨"", .ban, "为规避办理施工许可证将工程项目分解后擅自施工"⟩⟩
theorem rule_a922e41480ae_9 (a b : Evidence) :
    review check_a922e41480ae_9 a b =
      (interpret check_a922e41480ae_9.first.mode .yes, interpret check_a922e41480ae_9.second.mode .yes) ↔
      (a.applies check_a922e41480ae_9.first = .yes ∧ a.occurrence check_a922e41480ae_9.first = .yes) ∧
      (b.applies check_a922e41480ae_9.second = .yes ∧ b.occurrence check_a922e41480ae_9.second = .yes) :=
  review_iff check_a922e41480ae_9 a b
example : tests check_a922e41480ae_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十七条（节选）　生产、销售定量包装商品的，应当在其包装上标明内装商品的净含量，商品标识应当符合国家有关规定。
同句分段核对义务与义务
-/
def check_e319d6a5d829_27 : Rule :=
  ⟨⟨"生产、销售定量包装商品的，", .duty, "在其包装上标明内装商品的净含量"⟩, ⟨"商品标识", .duty, "符合国家有关规定"⟩⟩
theorem rule_e319d6a5d829_27 (a b : Evidence) :
    review check_e319d6a5d829_27 a b =
      (interpret check_e319d6a5d829_27.first.mode .yes, interpret check_e319d6a5d829_27.second.mode .yes) ↔
      (a.applies check_e319d6a5d829_27.first = .yes ∧ a.occurrence check_e319d6a5d829_27.first = .yes) ∧
      (b.applies check_e319d6a5d829_27.second = .yes ∧ b.occurrence check_e319d6a5d829_27.second = .yes) :=
  review_iff check_e319d6a5d829_27 a b
example : tests check_e319d6a5d829_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文节选
第三条（节选）　餐饮服务从业人员在工作期间应当佩戴符合国家、行业等相关标准的口罩，佩戴口罩应当遮住口鼻并及时更换。
同句分段核对义务与义务
-/
def check_cadbf7215281_3 : Rule :=
  ⟨⟨"餐饮服务从业人员在工作期间", .duty, "佩戴符合国家、行业等相关标准的口罩"⟩, ⟨"佩戴口罩", .duty, "遮住口鼻并及时更换"⟩⟩
theorem rule_cadbf7215281_3 (a b : Evidence) :
    review check_cadbf7215281_3 a b =
      (interpret check_cadbf7215281_3.first.mode .yes, interpret check_cadbf7215281_3.second.mode .yes) ↔
      (a.applies check_cadbf7215281_3.first = .yes ∧ a.occurrence check_cadbf7215281_3.first = .yes) ∧
      (b.applies check_cadbf7215281_3.second = .yes ∧ b.occurrence check_cadbf7215281_3.second = .yes) :=
  review_iff check_cadbf7215281_3 a b
example : tests check_cadbf7215281_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
