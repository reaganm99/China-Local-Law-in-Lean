import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十一条（节选）　个体工商户和私营企业自主决定购进商品或销售产品,有权拒绝任何部门、单位或个人的强制交易行为。
适用语境与行使权利
-/
def check_f5bed2c6b44f_11 : Rule :=
  ⟨"个体工商户和私营企业自主决定购进商品或销售产品,", "个体工商户和私营企业自主决定购进商品或销售产品,", "", "拒绝任何部门、单位或个人的强制交易行为", .right⟩
theorem rule_f5bed2c6b44f_11 (e : Evidence) :
    review check_f5bed2c6b44f_11 e = outcome check_f5bed2c6b44f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bed2c6b44f_11.context = .yes ∧ e.party check_f5bed2c6b44f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bed2c6b44f_11.action = .yes ∧ qualification check_f5bed2c6b44f_11 e = .yes :=
  review_iff check_f5bed2c6b44f_11 e
example : tests check_f5bed2c6b44f_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十二条（节选）　个体工商户和私营企业享有劳动用工权,依法自主决定用工数量、期限和工资水平及分配方式,有权依照有关法定条件和合法的劳动合同约定解聘或解雇从业人员。
适用语境与行使权利
-/
def check_f5bed2c6b44f_12 : Rule :=
  ⟨"个体工商户和私营企业享有劳动用工权,依法自主决定用工数量、期限和工资水平及分配方式,", "个体工商户和私营企业享有劳动用工权,依法自主决定用工数量、期限和工资水平及分配方式,", "", "依照有关法定条件和合法的劳动合同约定解聘或解雇从业人员", .right⟩
theorem rule_f5bed2c6b44f_12 (e : Evidence) :
    review check_f5bed2c6b44f_12 e = outcome check_f5bed2c6b44f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bed2c6b44f_12.context = .yes ∧ e.party check_f5bed2c6b44f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bed2c6b44f_12.action = .yes ∧ qualification check_f5bed2c6b44f_12 e = .yes :=
  review_iff check_f5bed2c6b44f_12 e
example : tests check_f5bed2c6b44f_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第六条（节选）　公民、法人和其他组织应当支持和配合价格主管部门依法开展价格监测工作。
适用语境与履行义务
-/
def check_daec50664faf_6 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "支持和配合价格主管部门依法开展价格监测工作", .duty⟩
theorem rule_daec50664faf_6 (e : Evidence) :
    review check_daec50664faf_6 e = outcome check_daec50664faf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_daec50664faf_6.context = .yes ∧ e.party check_daec50664faf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daec50664faf_6.action = .yes ∧ qualification check_daec50664faf_6 e = .yes :=
  review_iff check_daec50664faf_6 e
example : tests check_daec50664faf_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第七条（节选）　登记犬只死亡、失踪或者转让给他人的，养犬人应当到养犬登记服务场所办理注销登记。
适用语境与履行义务
-/
def check_6c7afb5ef876_7 : Rule :=
  ⟨"登记犬只死亡、失踪或者转让给他人的", "养犬人", "", "到养犬登记服务场所办理注销登记", .duty⟩
theorem rule_6c7afb5ef876_7 (e : Evidence) :
    review check_6c7afb5ef876_7 e = outcome check_6c7afb5ef876_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c7afb5ef876_7.context = .yes ∧ e.party check_6c7afb5ef876_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c7afb5ef876_7.action = .yes ∧ qualification check_6c7afb5ef876_7 e = .yes :=
  review_iff check_6c7afb5ef876_7 e
example : tests check_6c7afb5ef876_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十九条（节选）　市、区（市）人民政府及其有关部门应当围绕经营主体品牌建设需求，开展质量诊断、咨询培训、供需对接、品牌推介等活动，为经营主体品牌培育管理提供指导和服务。
适用语境与履行义务
-/
def check_c76aa3e69189_29 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门", "市、区（市）人民政府及其有关部门", "", "围绕经营主体品牌建设需求，开展质量诊断、咨询培训、供需对接、品牌推介等活动，为经营主体品牌培育管理提供指导和服务", .duty⟩
theorem rule_c76aa3e69189_29 (e : Evidence) :
    review check_c76aa3e69189_29 e = outcome check_c76aa3e69189_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c76aa3e69189_29.context = .yes ∧ e.party check_c76aa3e69189_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c76aa3e69189_29.action = .yes ∧ qualification check_c76aa3e69189_29 e = .yes :=
  review_iff check_c76aa3e69189_29 e
example : tests check_c76aa3e69189_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五十条（节选）　盗用城市公共供水给供水企业造成损失的,应当依法给予赔偿。
限定方式与履行义务
-/
def check_4b925ffb6665_50 : Rule :=
  ⟨"盗用城市公共供水给供水企业造成损失的,", "盗用城市公共供水给供水企业造成损失的,", "依法", "给予赔偿", .duty⟩
theorem rule_4b925ffb6665_50 (e : Evidence) :
    review check_4b925ffb6665_50 e = outcome check_4b925ffb6665_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b925ffb6665_50.context = .yes ∧ e.party check_4b925ffb6665_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b925ffb6665_50.action = .yes ∧ qualification check_4b925ffb6665_50 e = .yes :=
  review_iff check_4b925ffb6665_50 e
example : tests check_4b925ffb6665_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第五十三条（节选）　(三)再生水,指城市污水和废水经净化处理,水质改善后达到国家城市污水再生利用标准,可以在一定范围内使用的非饮用水。
适用语境与选择办理
-/
def check_4b925ffb6665_53 : Rule :=
  ⟨"(三)再生水,指城市污水和废水经净化处理,水质改善后达到国家城市污水再生利用标准,", "(三)再生水,指城市污水和废水经净化处理,水质改善后达到国家城市污水再生利用标准,", "", "在一定范围内使用的非饮用水", .choice⟩
theorem rule_4b925ffb6665_53 (e : Evidence) :
    review check_4b925ffb6665_53 e = outcome check_4b925ffb6665_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b925ffb6665_53.context = .yes ∧ e.party check_4b925ffb6665_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b925ffb6665_53.action = .yes ∧ qualification check_4b925ffb6665_53 e = .yes :=
  review_iff check_4b925ffb6665_53 e
example : tests check_4b925ffb6665_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第八条（节选）　常住人口在一万人以上并具备城市公共汽车通行条件的住宅区域,应当设置城市公共汽车客运线路。
适用语境与履行义务
-/
def check_aad1d9883f2f_8 : Rule :=
  ⟨"常住人口在一万人以上并具备城市公共汽车通行条件的住宅区域,", "常住人口在一万人以上并具备城市公共汽车通行条件的住宅区域,", "", "设置城市公共汽车客运线路", .duty⟩
theorem rule_aad1d9883f2f_8 (e : Evidence) :
    review check_aad1d9883f2f_8 e = outcome check_aad1d9883f2f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_8.context = .yes ∧ e.party check_aad1d9883f2f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_8.action = .yes ∧ qualification check_aad1d9883f2f_8 e = .yes :=
  review_iff check_aad1d9883f2f_8 e
example : tests check_aad1d9883f2f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第九条（节选）　现有占用城市道路的城市公共汽车客运停车场,应当逐步退出所占用的城市道路。
适用语境与履行义务
-/
def check_aad1d9883f2f_9 : Rule :=
  ⟨"现有占用城市道路的城市公共汽车客运停车场,", "现有占用城市道路的城市公共汽车客运停车场,", "", "逐步退出所占用的城市道路", .duty⟩
theorem rule_aad1d9883f2f_9 (e : Evidence) :
    review check_aad1d9883f2f_9 e = outcome check_aad1d9883f2f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_9.context = .yes ∧ e.party check_aad1d9883f2f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_9.action = .yes ∧ qualification check_aad1d9883f2f_9 e = .yes :=
  review_iff check_aad1d9883f2f_9 e
example : tests check_aad1d9883f2f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十四条（节选）　凡承租公有房屋的单位，因关、停、并、转、迁等所腾出的非住宅房屋，应退还给出租单位，不得任意改变房屋的用途或自行转让使用权。
适用语境与禁止行为
-/
def check_4b8f453a6c21_24 : Rule :=
  ⟨"凡承租公有房屋的单位，因关、停、并、转、迁等所腾出的非住宅房屋，应退还给出租单位", "凡承租公有房屋的单位，因关、停、并、转、迁等所腾出的非住宅房屋，应退还给出租单位", "", "任意改变房屋的用途或自行转让使用权", .ban⟩
theorem rule_4b8f453a6c21_24 (e : Evidence) :
    review check_4b8f453a6c21_24 e = outcome check_4b8f453a6c21_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_24.context = .yes ∧ e.party check_4b8f453a6c21_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_24.action = .yes ∧ qualification check_4b8f453a6c21_24 e = .yes :=
  review_iff check_4b8f453a6c21_24 e
example : tests check_4b8f453a6c21_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十六条（节选）　凡承租人共同使用的房屋部位和院落，应共同合理使用，不得独自占用。
适用语境与禁止行为
-/
def check_4b8f453a6c21_26 : Rule :=
  ⟨"凡承租人共同使用的房屋部位和院落，应共同合理使用", "凡承租人共同使用的房屋部位和院落，应共同合理使用", "", "独自占用", .ban⟩
theorem rule_4b8f453a6c21_26 (e : Evidence) :
    review check_4b8f453a6c21_26 e = outcome check_4b8f453a6c21_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_26.context = .yes ∧ e.party check_4b8f453a6c21_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_26.action = .yes ∧ qualification check_4b8f453a6c21_26 e = .yes :=
  review_iff check_4b8f453a6c21_26 e
example : tests check_4b8f453a6c21_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_95956739203e_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_95956739203e_3 (e : Evidence) :
    review check_95956739203e_3 e = outcome check_95956739203e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_3.context = .yes ∧ e.party check_95956739203e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_3.action = .yes ∧ qualification check_95956739203e_3 e = .yes :=
  review_iff check_95956739203e_3 e
example : tests check_95956739203e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十条（节选）　在不放松安全生产风险管控、不降低安全生产准入条件的前提下，市人民政府负有安全生产监督管理职责的部门可以在其法定职权范围内，将安全生产有关许可的具体审核工作委托区（市）人民政府负有安全生产监督管理职责的部门实施。
适用语境与选择办理
-/
def check_95956739203e_40 : Rule :=
  ⟨"在不放松安全生产风险管控、不降低安全生产准入条件的前提下", "市人民政府负有安全生产监督管理职责的部门", "", "在其法定职权范围内，将安全生产有关许可的具体审核工作委托区（市）人民政府负有安全生产监督管理职责的部门实施", .choice⟩
theorem rule_95956739203e_40 (e : Evidence) :
    review check_95956739203e_40 e = outcome check_95956739203e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_40.context = .yes ∧ e.party check_95956739203e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_40.action = .yes ∧ qualification check_95956739203e_40 e = .yes :=
  review_iff check_95956739203e_40 e
example : tests check_95956739203e_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十七条（节选）　因客观原因举证困难的，受害妇女可以申请人民法院依照职权调查取证。
适用语境与选择办理
-/
def check_aecad8dee743_47 : Rule :=
  ⟨"因客观原因举证困难的", "受害妇女", "", "申请人民法院依照职权调查取证", .choice⟩
theorem rule_aecad8dee743_47 (e : Evidence) :
    review check_aecad8dee743_47 e = outcome check_aecad8dee743_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_aecad8dee743_47.context = .yes ∧ e.party check_aecad8dee743_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aecad8dee743_47.action = .yes ∧ qualification check_aecad8dee743_47 e = .yes :=
  review_iff check_aecad8dee743_47 e
example : tests check_aecad8dee743_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十二条（节选）　教师的平均工资水平应当不低于或者高于当地国家公务员平均工资水平。
适用语境与履行义务
-/
def check_95d79d4d917f_12 : Rule :=
  ⟨"教师的平均工资水平", "教师的平均工资水平", "", "不低于或者高于当地国家公务员平均工资水平", .duty⟩
theorem rule_95d79d4d917f_12 (e : Evidence) :
    review check_95d79d4d917f_12 e = outcome check_95d79d4d917f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_95d79d4d917f_12.context = .yes ∧ e.party check_95d79d4d917f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95d79d4d917f_12.action = .yes ∧ qualification check_95d79d4d917f_12 e = .yes :=
  review_iff check_95d79d4d917f_12 e
example : tests check_95d79d4d917f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十二条（节选）　审计机关审计建设项目所作出的审计决定，投资项目有关各方应当执行。
适用语境与履行义务
-/
def check_f4da8b1917eb_22 : Rule :=
  ⟨"审计机关审计建设项目所作出的审计决定", "投资项目有关各方", "", "执行", .duty⟩
theorem rule_f4da8b1917eb_22 (e : Evidence) :
    review check_f4da8b1917eb_22 e = outcome check_f4da8b1917eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4da8b1917eb_22.context = .yes ∧ e.party check_f4da8b1917eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4da8b1917eb_22.action = .yes ∧ qualification check_f4da8b1917eb_22 e = .yes :=
  review_iff check_f4da8b1917eb_22 e
example : tests check_f4da8b1917eb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四十六条（节选）　出租汽车经营许可证、道路运输证、驾驶员从业资格证被依法吊销的，自吊销之日起三年内不得重新申领。
适用语境与禁止行为
-/
def check_ad6801cd932a_46 : Rule :=
  ⟨"出租汽车经营许可证、道路运输证、驾驶员从业资格证被依法吊销的", "自吊销之日起三年内", "", "重新申领", .ban⟩
theorem rule_ad6801cd932a_46 (e : Evidence) :
    review check_ad6801cd932a_46 e = outcome check_ad6801cd932a_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad6801cd932a_46.context = .yes ∧ e.party check_ad6801cd932a_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad6801cd932a_46.action = .yes ∧ qualification check_ad6801cd932a_46 e = .yes :=
  review_iff check_ad6801cd932a_46 e
example : tests check_ad6801cd932a_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十条（节选）　危害排除后，区（市）房屋行政主管部门或者镇人民政府、街道办事处应当及时解除措施并在现场予以公告。
限定方式与履行义务
-/
def check_967f3f687f43_30 : Rule :=
  ⟨"危害排除后", "区（市）房屋行政主管部门或者镇人民政府、街道办事处", "及时", "解除措施并在现场予以公告", .duty⟩
theorem rule_967f3f687f43_30 (e : Evidence) :
    review check_967f3f687f43_30 e = outcome check_967f3f687f43_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_967f3f687f43_30.context = .yes ∧ e.party check_967f3f687f43_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_967f3f687f43_30.action = .yes ∧ qualification check_967f3f687f43_30 e = .yes :=
  review_iff check_967f3f687f43_30 e
example : tests check_967f3f687f43_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第十九条（节选）　教育督导机构可以通过政府购买服务等方式，委托第三方专业评估监测机构或者其他社会组织，承担相关评估监测工作。
适用语境与选择办理
-/
def check_b1ab4f580d0f_19 : Rule :=
  ⟨"教育督导机构", "教育督导机构", "", "通过政府购买服务等方式，委托第三方专业评估监测机构或者其他社会组织，承担相关评估监测工作", .choice⟩
theorem rule_b1ab4f580d0f_19 (e : Evidence) :
    review check_b1ab4f580d0f_19 e = outcome check_b1ab4f580d0f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ab4f580d0f_19.context = .yes ∧ e.party check_b1ab4f580d0f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ab4f580d0f_19.action = .yes ∧ qualification check_b1ab4f580d0f_19 e = .yes :=
  review_iff check_b1ab4f580d0f_19 e
example : tests check_b1ab4f580d0f_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十四条（节选）　从事物业服务、保安服务的企业应当劝阻服务区域内的不文明行为。
适用语境与履行义务
-/
def check_4d9f38e8a458_24 : Rule :=
  ⟨"从事物业服务、保安服务的企业", "从事物业服务、保安服务的企业", "", "劝阻服务区域内的不文明行为", .duty⟩
theorem rule_4d9f38e8a458_24 (e : Evidence) :
    review check_4d9f38e8a458_24 e = outcome check_4d9f38e8a458_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d9f38e8a458_24.context = .yes ∧ e.party check_4d9f38e8a458_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d9f38e8a458_24.action = .yes ∧ qualification check_4d9f38e8a458_24 e = .yes :=
  review_iff check_4d9f38e8a458_24 e
example : tests check_4d9f38e8a458_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三条（节选）　旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，发挥“山海城岛湾”资源优势，突出国家历史文化名城和现代海洋城市特色，促进文旅融合、产业融合、产城融合，打造国际滨海旅游度假目的地。
适用语境与履行义务
-/
def check_bf7935d78eee_3 : Rule :=
  ⟨"旅游业发展", "旅游业发展", "", "遵循社会效益、经济效益和生态效益相统一的原则，发挥“山海城岛湾”资源优势，突出国家历史文化名城和现代海洋城市特色，促进文旅融合、产业融合、产城融合，打造国际滨海旅游度假目的地", .duty⟩
theorem rule_bf7935d78eee_3 (e : Evidence) :
    review check_bf7935d78eee_3 e = outcome check_bf7935d78eee_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf7935d78eee_3.context = .yes ∧ e.party check_bf7935d78eee_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf7935d78eee_3.action = .yes ∧ qualification check_bf7935d78eee_3 e = .yes :=
  review_iff check_bf7935d78eee_3 e
example : tests check_bf7935d78eee_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十条（节选）　镇人民政府、街道办事处应当支持和配合有关部门开展“三无”船舶治理工作。
适用语境与履行义务
-/
def check_bf7935d78eee_50 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "", "支持和配合有关部门开展“三无”船舶治理工作", .duty⟩
theorem rule_bf7935d78eee_50 (e : Evidence) :
    review check_bf7935d78eee_50 e = outcome check_bf7935d78eee_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf7935d78eee_50.context = .yes ∧ e.party check_bf7935d78eee_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf7935d78eee_50.action = .yes ∧ qualification check_bf7935d78eee_50 e = .yes :=
  review_iff check_bf7935d78eee_50 e
example : tests check_bf7935d78eee_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三条（节选）　本市行政区域内的国家机关、社会团体、企业、事业单位和其他组织(以下统称单位)以及个人,均应当遵守本条例。
适用语境与履行义务
-/
def check_51c366a4ef51_3 : Rule :=
  ⟨"本市行政区域内的国家机关、社会团体、企业、事业单位和其他组织(以下统称单位)以及个人,均", "本市行政区域内的国家机关、社会团体、企业、事业单位和其他组织(以下统称单位)以及个人,均", "", "遵守本条例", .duty⟩
theorem rule_51c366a4ef51_3 (e : Evidence) :
    review check_51c366a4ef51_3 e = outcome check_51c366a4ef51_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c366a4ef51_3.context = .yes ∧ e.party check_51c366a4ef51_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c366a4ef51_3.action = .yes ∧ qualification check_51c366a4ef51_3 e = .yes :=
  review_iff check_51c366a4ef51_3 e
example : tests check_51c366a4ef51_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十五条（节选）　因保管条件恶劣,可能导致档案不安全或者严重损毁的,经有关档案行政管理部门批准,可以由综合档案馆代为保管、收购或者征购。
适用语境与选择办理
-/
def check_51c366a4ef51_25 : Rule :=
  ⟨"因保管条件恶劣,可能导致档案不安全或者严重损毁的,经有关档案行政管理部门批准,", "因保管条件恶劣,可能导致档案不安全或者严重损毁的,经有关档案行政管理部门批准,", "", "由综合档案馆代为保管、收购或者征购", .choice⟩
theorem rule_51c366a4ef51_25 (e : Evidence) :
    review check_51c366a4ef51_25 e = outcome check_51c366a4ef51_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c366a4ef51_25.context = .yes ∧ e.party check_51c366a4ef51_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c366a4ef51_25.action = .yes ∧ qualification check_51c366a4ef51_25 e = .yes :=
  review_iff check_51c366a4ef51_25 e
example : tests check_51c366a4ef51_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十条（节选）　国家所有的档案,任何组织和个人不得赠送、交换或出卖。
适用语境与禁止行为
-/
def check_51c366a4ef51_30 : Rule :=
  ⟨"国家所有的档案,任何组织和个人", "国家所有的档案,任何组织和个人", "", "赠送、交换或出卖", .ban⟩
theorem rule_51c366a4ef51_30 (e : Evidence) :
    review check_51c366a4ef51_30 e = outcome check_51c366a4ef51_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c366a4ef51_30.context = .yes ∧ e.party check_51c366a4ef51_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c366a4ef51_30.action = .yes ∧ qualification check_51c366a4ef51_30 e = .yes :=
  review_iff check_51c366a4ef51_30 e
example : tests check_51c366a4ef51_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十九条（节选）　市、区（市）人民政府应当结合当地残疾儿童的数量、分布状况和残疾类别等因素，根据实际需要设置残疾儿童公办幼儿园。
适用语境与履行义务
-/
def check_99d386e0fb91_19 : Rule :=
  ⟨"市、区（市）人民政府", "市、区（市）人民政府", "", "结合当地残疾儿童的数量、分布状况和残疾类别等因素，根据实际需要设置残疾儿童公办幼儿园", .duty⟩
theorem rule_99d386e0fb91_19 (e : Evidence) :
    review check_99d386e0fb91_19 e = outcome check_99d386e0fb91_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_99d386e0fb91_19.context = .yes ∧ e.party check_99d386e0fb91_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99d386e0fb91_19.action = .yes ∧ qualification check_99d386e0fb91_19 e = .yes :=
  review_iff check_99d386e0fb91_19 e
example : tests check_99d386e0fb91_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十三条（节选）　接受中等及中等以下教育的残疾学生和儿童，生均公用经费不得低于当地普通初中生均公用经费标准的十倍。
适用语境与禁止行为
-/
def check_99d386e0fb91_23 : Rule :=
  ⟨"接受中等及中等以下教育的残疾学生和儿童", "生均公用经费", "", "低于当地普通初中生均公用经费标准的十倍", .ban⟩
theorem rule_99d386e0fb91_23 (e : Evidence) :
    review check_99d386e0fb91_23 e = outcome check_99d386e0fb91_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_99d386e0fb91_23.context = .yes ∧ e.party check_99d386e0fb91_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99d386e0fb91_23.action = .yes ∧ qualification check_99d386e0fb91_23 e = .yes :=
  review_iff check_99d386e0fb91_23 e
example : tests check_99d386e0fb91_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十条（节选）　居（村）民委员会、物业服务企业以及相关单位应当予以协助。
适用语境与履行义务
-/
def check_802428894222_30 : Rule :=
  ⟨"居（村）民委员会、物业服务企业以及相关单位", "居（村）民委员会、物业服务企业以及相关单位", "", "予以协助", .duty⟩
theorem rule_802428894222_30 (e : Evidence) :
    review check_802428894222_30 e = outcome check_802428894222_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_802428894222_30.context = .yes ∧ e.party check_802428894222_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_802428894222_30.action = .yes ∧ qualification check_802428894222_30 e = .yes :=
  review_iff check_802428894222_30 e
example : tests check_802428894222_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四十四条（节选）　交通运输主管部门负责对燃气道路运输、水路运输许可以及运输工具的安全管理实施监督。
适用语境与选择办理
-/
def check_802428894222_44 : Rule :=
  ⟨"交通运输主管部门负责对燃气道路运输、水路运输许", "交通运输主管部门负责对燃气道路运输、水路运输许", "", "及运输工具的安全管理实施监督", .choice⟩
theorem rule_802428894222_44 (e : Evidence) :
    review check_802428894222_44 e = outcome check_802428894222_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_802428894222_44.context = .yes ∧ e.party check_802428894222_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_802428894222_44.action = .yes ∧ qualification check_802428894222_44 e = .yes :=
  review_iff check_802428894222_44 e
example : tests check_802428894222_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第三条（节选）　区（市）人民政府可以依法确定监督管理部门，承担本规定所规定的城市管理部门、园林和林业部门的职责。
适用语境与选择办理
-/
def check_c6e3c9b6baa3_3 : Rule :=
  ⟨"区（市）人民政府", "区（市）人民政府", "", "依法确定监督管理部门，承担本规定所规定的城市管理部门、园林和林业部门的职责", .choice⟩
theorem rule_c6e3c9b6baa3_3 (e : Evidence) :
    review check_c6e3c9b6baa3_3 e = outcome check_c6e3c9b6baa3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6e3c9b6baa3_3.context = .yes ∧ e.party check_c6e3c9b6baa3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6e3c9b6baa3_3.action = .yes ∧ qualification check_c6e3c9b6baa3_3 e = .yes :=
  review_iff check_c6e3c9b6baa3_3 e
example : tests check_c6e3c9b6baa3_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十条（节选）　任何组织和个人发现违法建设，有权向查处机关投诉举报。
适用语境与行使权利
-/
def check_c24146af72c0_10 : Rule :=
  ⟨"任何组织和个人发现违法建设", "任何组织和个人发现违法建设", "", "向查处机关投诉举报", .right⟩
theorem rule_c24146af72c0_10 (e : Evidence) :
    review check_c24146af72c0_10 e = outcome check_c24146af72c0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c24146af72c0_10.context = .yes ∧ e.party check_c24146af72c0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c24146af72c0_10.action = .yes ∧ qualification check_c24146af72c0_10 e = .yes :=
  review_iff check_c24146af72c0_10 e
example : tests check_c24146af72c0_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第八条（节选）　财政部门应当对第三方参与预算绩效管理工作进行管理和指导。
适用语境与履行义务
-/
def check_a4cb8e30f921_8 : Rule :=
  ⟨"财政部门", "财政部门", "", "对第三方参与预算绩效管理工作进行管理和指导", .duty⟩
theorem rule_a4cb8e30f921_8 (e : Evidence) :
    review check_a4cb8e30f921_8 e = outcome check_a4cb8e30f921_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4cb8e30f921_8.context = .yes ∧ e.party check_a4cb8e30f921_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4cb8e30f921_8.action = .yes ∧ qualification check_a4cb8e30f921_8 e = .yes :=
  review_iff check_a4cb8e30f921_8 e
example : tests check_a4cb8e30f921_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
