import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三条（节选）　实施商事登记，应当遵循公开、公平、公正、便民、高效的原则。
适用语境与履行义务
-/
def check_9722add26f57_3 : Rule :=
  ⟨"实施商事登记", "实施商事登记", "", "遵循公开、公平、公正、便民、高效的原则", .duty⟩
theorem rule_9722add26f57_3 (e : Evidence) :
    review check_9722add26f57_3 e = outcome check_9722add26f57_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_3.context = .yes ∧ e.party check_9722add26f57_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_3.action = .yes ∧ qualification check_9722add26f57_3 e = .yes :=
  review_iff check_9722add26f57_3 e
example : tests check_9722add26f57_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五条（节选）　未经登记机关登记的，不得以商事主体名义从事商事活动。
适用语境与禁止行为
-/
def check_9722add26f57_5 : Rule :=
  ⟨"未经登记机关登记的", "未经登记机关登记的", "", "以商事主体名义从事商事活动", .ban⟩
theorem rule_9722add26f57_5 (e : Evidence) :
    review check_9722add26f57_5 e = outcome check_9722add26f57_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_5.context = .yes ∧ e.party check_9722add26f57_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_5.action = .yes ∧ qualification check_9722add26f57_5 e = .yes :=
  review_iff check_9722add26f57_5 e
example : tests check_9722add26f57_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六条（节选）　申请商事登记，申请人应当对申请材料的真实性负责。
适用语境与履行义务
-/
def check_9722add26f57_6 : Rule :=
  ⟨"申请商事登记", "申请人", "", "对申请材料的真实性负责", .duty⟩
theorem rule_9722add26f57_6 (e : Evidence) :
    review check_9722add26f57_6 e = outcome check_9722add26f57_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_6.context = .yes ∧ e.party check_9722add26f57_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_6.action = .yes ∧ qualification check_9722add26f57_6 e = .yes :=
  review_iff check_9722add26f57_6 e
example : tests check_9722add26f57_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十五条（节选）　分支机构名称可以在行业部分前使用不同于从属企业字号。
适用语境与选择办理
-/
def check_9722add26f57_15 : Rule :=
  ⟨"分支机构名称", "分支机构名称", "", "在行业部分前使用不同于从属企业字号", .choice⟩
theorem rule_9722add26f57_15 (e : Evidence) :
    review check_9722add26f57_15 e = outcome check_9722add26f57_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_15.context = .yes ∧ e.party check_9722add26f57_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_15.action = .yes ∧ qualification check_9722add26f57_15 e = .yes :=
  review_iff check_9722add26f57_15 e
example : tests check_9722add26f57_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十九条（节选）　地级以上市人民政府公布经营场所禁设区域目录的，商事主体不得以禁设区域目录所列的场所作为住所、经营场所。
适用语境与禁止行为
-/
def check_9722add26f57_19 : Rule :=
  ⟨"地级以上市人民政府公布经营场所禁设区域目录的", "商事主体", "", "以禁设区域目录所列的场所作为住所、经营场所", .ban⟩
theorem rule_9722add26f57_19 (e : Evidence) :
    review check_9722add26f57_19 e = outcome check_9722add26f57_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_19.context = .yes ∧ e.party check_9722add26f57_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_19.action = .yes ∧ qualification check_9722add26f57_19 e = .yes :=
  review_iff check_9722add26f57_19 e
example : tests check_9722add26f57_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十六条（节选）　向登记机关备案的公司章程应当记载公司股东认缴的出资额、出资方式以及出资时间。
适用语境与履行义务
-/
def check_9722add26f57_26 : Rule :=
  ⟨"向登记机关备案的公司章程", "向登记机关备案的公司章程", "", "记载公司股东认缴的出资额、出资方式以及出资时间", .duty⟩
theorem rule_9722add26f57_26 (e : Evidence) :
    review check_9722add26f57_26 e = outcome check_9722add26f57_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_26.context = .yes ∧ e.party check_9722add26f57_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_26.action = .yes ∧ qualification check_9722add26f57_26 e = .yes :=
  review_iff check_9722add26f57_26 e
example : tests check_9722add26f57_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十三条（节选）　申请商事登记，申请人应当按规定向登记机关提交申请材料。
适用语境与履行义务
-/
def check_9722add26f57_33 : Rule :=
  ⟨"申请商事登记", "申请人", "", "按规定向登记机关提交申请材料", .duty⟩
theorem rule_9722add26f57_33 (e : Evidence) :
    review check_9722add26f57_33 e = outcome check_9722add26f57_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_33.context = .yes ∧ e.party check_9722add26f57_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_33.action = .yes ∧ qualification check_9722add26f57_33 e = .yes :=
  review_iff check_9722add26f57_33 e
example : tests check_9722add26f57_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十八条（节选）　在名称保留期内，不得转让。
适用语境与禁止行为
-/
def check_9722add26f57_38 : Rule :=
  ⟨"在名称保留期内", "在名称保留期内", "", "转让", .ban⟩
theorem rule_9722add26f57_38 (e : Evidence) :
    review check_9722add26f57_38 e = outcome check_9722add26f57_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_38.context = .yes ∧ e.party check_9722add26f57_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_38.action = .yes ∧ qualification check_9722add26f57_38 e = .yes :=
  review_iff check_9722add26f57_38 e
example : tests check_9722add26f57_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十九条（节选）　设立商事主体，申请人应当向登记机关申请设立登记。
适用语境与履行义务
-/
def check_9722add26f57_39 : Rule :=
  ⟨"设立商事主体", "申请人", "", "向登记机关申请设立登记", .duty⟩
theorem rule_9722add26f57_39 (e : Evidence) :
    review check_9722add26f57_39 e = outcome check_9722add26f57_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_39.context = .yes ∧ e.party check_9722add26f57_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_39.action = .yes ∧ qualification check_9722add26f57_39 e = .yes :=
  review_iff check_9722add26f57_39 e
example : tests check_9722add26f57_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十一条（节选）　申请人可以使用符合法律规定的电子认证服务机构发放的数字证书进行电子签名。
适用语境与选择办理
-/
def check_9722add26f57_51 : Rule :=
  ⟨"申请人", "申请人", "", "使用符合法律规定的电子认证服务机构发放的数字证书进行电子签名", .choice⟩
theorem rule_9722add26f57_51 (e : Evidence) :
    review check_9722add26f57_51 e = outcome check_9722add26f57_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_51.context = .yes ∧ e.party check_9722add26f57_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_51.action = .yes ∧ qualification check_9722add26f57_51 e = .yes :=
  review_iff check_9722add26f57_51 e
example : tests check_9722add26f57_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第六十九条（节选）　大型、重点公共场所和风景区、公园的主要景点应当设立盲文简介和盲人手摸模型。
适用语境与履行义务
-/
def check_effc2d126e0f_69 : Rule :=
  ⟨"大型、重点公共场所和风景区、公园的主要景点", "大型、重点公共场所和风景区、公园的主要景点", "", "设立盲文简介和盲人手摸模型", .duty⟩
theorem rule_effc2d126e0f_69 (e : Evidence) :
    review check_effc2d126e0f_69 e = outcome check_effc2d126e0f_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_effc2d126e0f_69.context = .yes ∧ e.party check_effc2d126e0f_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_effc2d126e0f_69.action = .yes ∧ qualification check_effc2d126e0f_69 e = .yes :=
  review_iff check_effc2d126e0f_69 e
example : tests check_effc2d126e0f_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第七条（节选）　矿长必须经过劳动安全法律、法规和安全生产知识培训，并经县级以上安监部门考核合格取得《矿长安全资格证书》。
适用语境与履行义务
-/
def check_0450a1482a92_7 : Rule :=
  ⟨"矿长", "矿长", "", "经过劳动安全法律、法规和安全生产知识培训，并经县级以上安监部门考核合格取得《矿长安全资格证书》", .duty⟩
theorem rule_0450a1482a92_7 (e : Evidence) :
    review check_0450a1482a92_7 e = outcome check_0450a1482a92_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0450a1482a92_7.context = .yes ∧ e.party check_0450a1482a92_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0450a1482a92_7.action = .yes ∧ qualification check_0450a1482a92_7 e = .yes :=
  review_iff check_0450a1482a92_7 e
example : tests check_0450a1482a92_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第十三条（节选）　县级以上人民政府农业农村行政主管部门应当根据本地贝类质量安全状况，组织贝类生产区域环境质量和贝类质量安全监测，依据监测结果划定贝类生产区域类型，并予以公布。
适用语境与履行义务
-/
def check_60ca16bfb4cf_13 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门", "县级以上人民政府农业农村行政主管部门", "", "根据本地贝类质量安全状况，组织贝类生产区域环境质量和贝类质量安全监测，依据监测结果划定贝类生产区域类型，并予以公布", .duty⟩
theorem rule_60ca16bfb4cf_13 (e : Evidence) :
    review check_60ca16bfb4cf_13 e = outcome check_60ca16bfb4cf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_13.context = .yes ∧ e.party check_60ca16bfb4cf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_13.action = .yes ∧ qualification check_60ca16bfb4cf_13 e = .yes :=
  review_iff check_60ca16bfb4cf_13 e
example : tests check_60ca16bfb4cf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十五条（节选）　在可能出现水产品质量安全问题的高风险时期，或者对存在高风险的水产品种类，县级以上人民政府农业农村行政主管部门、市场监督管理部门等有关部门应当加大监督检查频次。
适用语境与履行义务
-/
def check_60ca16bfb4cf_35 : Rule :=
  ⟨"在可能出现水产品质量安全问题的高风险时期，或者对存在高风险的水产品种类", "县级以上人民政府农业农村行政主管部门、市场监督管理部门等有关部门", "", "加大监督检查频次", .duty⟩
theorem rule_60ca16bfb4cf_35 (e : Evidence) :
    review check_60ca16bfb4cf_35 e = outcome check_60ca16bfb4cf_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_35.context = .yes ∧ e.party check_60ca16bfb4cf_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_35.action = .yes ∧ qualification check_60ca16bfb4cf_35 e = .yes :=
  review_iff check_60ca16bfb4cf_35 e
example : tests check_60ca16bfb4cf_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二条（节选）　在本省水域、滩涂和国家规定由本省实施渔业监督管理的水域从事养殖、捕捞等渔业生产活动以及管理，必须遵守本条例。
适用语境与履行义务
-/
def check_47305c5ca850_2 : Rule :=
  ⟨"在本省水域、滩涂和国家规定由本省实施渔业监督管理的水域从事养殖、捕捞等渔业生产活动以及管理", "在本省水域、滩涂和国家规定由本省实施渔业监督管理的水域从事养殖、捕捞等渔业生产活动以及管理", "", "遵守本条例", .duty⟩
theorem rule_47305c5ca850_2 (e : Evidence) :
    review check_47305c5ca850_2 e = outcome check_47305c5ca850_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_2.context = .yes ∧ e.party check_47305c5ca850_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_2.action = .yes ∧ qualification check_47305c5ca850_2 e = .yes :=
  review_iff check_47305c5ca850_2 e
example : tests check_47305c5ca850_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第十三条（节选）　水域、滩涂养殖使用权可以依法转让。
限定方式与选择办理
-/
def check_47305c5ca850_13 : Rule :=
  ⟨"水域、滩涂养殖使用权", "水域、滩涂养殖使用权", "依法", "转让", .choice⟩
theorem rule_47305c5ca850_13 (e : Evidence) :
    review check_47305c5ca850_13 e = outcome check_47305c5ca850_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_13.context = .yes ∧ e.party check_47305c5ca850_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_13.action = .yes ∧ qualification check_47305c5ca850_13 e = .yes :=
  review_iff check_47305c5ca850_13 e
example : tests check_47305c5ca850_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十七条（节选）　建设项目应当不占用或者少占用湿地。
适用语境与履行义务
-/
def check_282842e0aa2d_27 : Rule :=
  ⟨"建设项目", "建设项目", "", "不占用或者少占用湿地", .duty⟩
theorem rule_282842e0aa2d_27 (e : Evidence) :
    review check_282842e0aa2d_27 e = outcome check_282842e0aa2d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_282842e0aa2d_27.context = .yes ∧ e.party check_282842e0aa2d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282842e0aa2d_27.action = .yes ∧ qualification check_282842e0aa2d_27 e = .yes :=
  review_iff check_282842e0aa2d_27 e
example : tests check_282842e0aa2d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十八条（节选）　县级以上人民政府可以制定守信激励措施清单，并根据工作需要适时更新。
适用语境与选择办理
-/
def check_f33edbcd2fa9_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定守信激励措施清单，并根据工作需要适时更新", .choice⟩
theorem rule_f33edbcd2fa9_28 (e : Evidence) :
    review check_f33edbcd2fa9_28 e = outcome check_f33edbcd2fa9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33edbcd2fa9_28.context = .yes ∧ e.party check_f33edbcd2fa9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33edbcd2fa9_28.action = .yes ∧ qualification check_f33edbcd2fa9_28 e = .yes :=
  review_iff check_f33edbcd2fa9_28 e
example : tests check_f33edbcd2fa9_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十条（节选）　在执行全国失信惩戒措施基础清单的同时，省、地级以上市确因社会治理、市场监管和公共服务的需要，可以依据地方性法规，制定适用于本地的失信惩戒措施补充清单，并根据全国失信惩戒措施基础清单更新情况和工作需要适时更新。
适用语境与选择办理
-/
def check_f33edbcd2fa9_30 : Rule :=
  ⟨"在执行全国失信惩戒措施基础清单的同时，省、地级以上市确因社会治理、市场监管和公共服务的需要", "在执行全国失信惩戒措施基础清单的同时，省、地级以上市确因社会治理、市场监管和公共服务的需要", "", "依据地方性法规，制定适用于本地的失信惩戒措施补充清单，并根据全国失信惩戒措施基础清单更新情况和工作需要适时更新", .choice⟩
theorem rule_f33edbcd2fa9_30 (e : Evidence) :
    review check_f33edbcd2fa9_30 e = outcome check_f33edbcd2fa9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33edbcd2fa9_30.context = .yes ∧ e.party check_f33edbcd2fa9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33edbcd2fa9_30.action = .yes ∧ qualification check_f33edbcd2fa9_30 e = .yes :=
  review_iff check_f33edbcd2fa9_30 e
example : tests check_f33edbcd2fa9_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十九条（节选）　信用主体有权获取自身社会信用信息的归集、采集、公开、共享、查询和应用情况，以及其信用报告载明的信息来源和变动情况。
适用语境与行使权利
-/
def check_f33edbcd2fa9_39 : Rule :=
  ⟨"信用主体", "信用主体", "", "获取自身社会信用信息的归集、采集、公开、共享、查询和应用情况，以及其信用报告载明的信息来源和变动情况", .right⟩
theorem rule_f33edbcd2fa9_39 (e : Evidence) :
    review check_f33edbcd2fa9_39 e = outcome check_f33edbcd2fa9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33edbcd2fa9_39.context = .yes ∧ e.party check_f33edbcd2fa9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33edbcd2fa9_39.action = .yes ∧ qualification check_f33edbcd2fa9_39 e = .yes :=
  review_iff check_f33edbcd2fa9_39 e
example : tests check_f33edbcd2fa9_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第七条（节选）　开发区内的企业事业单位职工有权依法成立工会组织，维护职工合法权益，开展工会活动。
适用语境与行使权利
-/
def check_9c7d64412b9d_7 : Rule :=
  ⟨"开发区内的企业事业单位职工", "开发区内的企业事业单位职工", "", "依法成立工会组织，维护职工合法权益，开展工会活动", .right⟩
theorem rule_9c7d64412b9d_7 (e : Evidence) :
    review check_9c7d64412b9d_7 e = outcome check_9c7d64412b9d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7d64412b9d_7.context = .yes ∧ e.party check_9c7d64412b9d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7d64412b9d_7.action = .yes ∧ qualification check_9c7d64412b9d_7 e = .yes :=
  review_iff check_9c7d64412b9d_7 e
example : tests check_9c7d64412b9d_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
