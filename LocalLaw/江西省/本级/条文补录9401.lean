import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十五条（节选）　未经专利权人许可，实施其专利，即侵犯其专利权，引起纠纷的，依照《中华人民共和国专利法》的有关规定处理。
按明文援引核对办理
-/
def check_a0df11f840b3_25 : Rule :=
  ⟨"未经专利权人许可，实施其专利，即侵犯其专利权，引起纠纷的，", "依照", "《中华人民共和国专利法》的有关规定", "处理", .direct⟩
theorem rule_a0df11f840b3_25 (e : Evidence) :
    review check_a0df11f840b3_25 e = success check_a0df11f840b3_25.mode ↔
    e.scope check_a0df11f840b3_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0df11f840b3_25.authority = .yes ∧ e.version check_a0df11f840b3_25.authority = .yes ∧
    route check_a0df11f840b3_25 e = .yes ∧ e.performed check_a0df11f840b3_25.act = .yes ∧
    e.conformity check_a0df11f840b3_25.authority check_a0df11f840b3_25.act = .yes :=
  success_iff check_a0df11f840b3_25 e
example : tests check_a0df11f840b3_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十三条（节选）　依法由省人民代表大会常务委员会任免的人员，必须按照本办法的规定，经省人民代表大会常务委员会通过后对外公布，需要报上级批准的待批准后再公布。
按明文援引核对办理
-/
def check_ee171fc82013_23 : Rule :=
  ⟨"依法由省人民代表大会常务委员会任免的人员，必须", "按照", "本办法的规定", "经省人民代表大会常务委员会通过后对外公布，需要报上级批准的待批准后再公布", .direct⟩
theorem rule_ee171fc82013_23 (e : Evidence) :
    review check_ee171fc82013_23 e = success check_ee171fc82013_23.mode ↔
    e.scope check_ee171fc82013_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ee171fc82013_23.authority = .yes ∧ e.version check_ee171fc82013_23.authority = .yes ∧
    route check_ee171fc82013_23 e = .yes ∧ e.performed check_ee171fc82013_23.act = .yes ∧
    e.conformity check_ee171fc82013_23.authority check_ee171fc82013_23.act = .yes :=
  success_iff check_ee171fc82013_23 e
example : tests check_ee171fc82013_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十四条（节选）　对地方性法规议案的提出和审议，按照《江西省立法条例》的有关规定进行。
按明文援引核对办理
-/
def check_5b9d75f7c1e4_14 : Rule :=
  ⟨"对地方性法规议案的提出和审议，", "按照", "《江西省立法条例》的有关规定", "进行", .direct⟩
theorem rule_5b9d75f7c1e4_14 (e : Evidence) :
    review check_5b9d75f7c1e4_14 e = success check_5b9d75f7c1e4_14.mode ↔
    e.scope check_5b9d75f7c1e4_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5b9d75f7c1e4_14.authority = .yes ∧ e.version check_5b9d75f7c1e4_14.authority = .yes ∧
    route check_5b9d75f7c1e4_14 e = .yes ∧ e.performed check_5b9d75f7c1e4_14.act = .yes ∧
    e.conformity check_5b9d75f7c1e4_14.authority check_5b9d75f7c1e4_14.act = .yes :=
  success_iff check_5b9d75f7c1e4_14 e
example : tests check_5b9d75f7c1e4_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十九条（节选）　预拌砂浆的管理按照本条例有关预拌混凝土的规定执行。
按明文援引核对办理
-/
def check_e9342f51833b_19 : Rule :=
  ⟨"预拌砂浆的管理", "按照", "本条例有关预拌混凝土的规定", "执行", .direct⟩
theorem rule_e9342f51833b_19 (e : Evidence) :
    review check_e9342f51833b_19 e = success check_e9342f51833b_19.mode ↔
    e.scope check_e9342f51833b_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e9342f51833b_19.authority = .yes ∧ e.version check_e9342f51833b_19.authority = .yes ∧
    route check_e9342f51833b_19 e = .yes ∧ e.performed check_e9342f51833b_19.act = .yes ∧
    e.conformity check_e9342f51833b_19.authority check_e9342f51833b_19.act = .yes :=
  success_iff check_e9342f51833b_19 e
example : tests check_e9342f51833b_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第八条（节选）　确需调整或者修改的，依照《中华人民共和国公路法》的有关规定执行。
按明文援引核对办理
-/
def check_831da815302e_8 : Rule :=
  ⟨"确需调整或者修改的，", "依照", "《中华人民共和国公路法》的有关规定", "执行", .direct⟩
theorem rule_831da815302e_8 (e : Evidence) :
    review check_831da815302e_8 e = success check_831da815302e_8.mode ↔
    e.scope check_831da815302e_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_831da815302e_8.authority = .yes ∧ e.version check_831da815302e_8.authority = .yes ∧
    route check_831da815302e_8 e = .yes ∧ e.performed check_831da815302e_8.act = .yes ∧
    e.conformity check_831da815302e_8.authority check_831da815302e_8.act = .yes :=
  success_iff check_831da815302e_8 e
example : tests check_831da815302e_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十九条（节选）　本条规定的批准权限，按照本条例第二十五条的规定执行。
按明文援引核对办理
-/
def check_ce5dd1c93fb7_39 : Rule :=
  ⟨"本条规定的批准权限，", "按照", "本条例第二十五条的规定", "执行", .direct⟩
theorem rule_ce5dd1c93fb7_39 (e : Evidence) :
    review check_ce5dd1c93fb7_39 e = success check_ce5dd1c93fb7_39.mode ↔
    e.scope check_ce5dd1c93fb7_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ce5dd1c93fb7_39.authority = .yes ∧ e.version check_ce5dd1c93fb7_39.authority = .yes ∧
    route check_ce5dd1c93fb7_39 e = .yes ∧ e.performed check_ce5dd1c93fb7_39.act = .yes ∧
    e.conformity check_ce5dd1c93fb7_39.authority check_ce5dd1c93fb7_39.act = .yes :=
  success_iff check_ce5dd1c93fb7_39 e
example : tests check_ce5dd1c93fb7_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十五条（节选）　残疾抚恤金的具体标准，按照国家有关规定执行。
按明文援引核对办理
-/
def check_4fc0fa2ae057_15 : Rule :=
  ⟨"残疾抚恤金的具体标准，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_4fc0fa2ae057_15 (e : Evidence) :
    review check_4fc0fa2ae057_15 e = success check_4fc0fa2ae057_15.mode ↔
    e.scope check_4fc0fa2ae057_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4fc0fa2ae057_15.authority = .yes ∧ e.version check_4fc0fa2ae057_15.authority = .yes ∧
    route check_4fc0fa2ae057_15 e = .yes ∧ e.performed check_4fc0fa2ae057_15.act = .yes ∧
    e.conformity check_4fc0fa2ae057_15.authority check_4fc0fa2ae057_15.act = .yes :=
  success_iff check_4fc0fa2ae057_15 e
example : tests check_4fc0fa2ae057_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十二条（节选）　农业机械产品的质量监督，由市场监督管理、农业农村主管部门和其他有关部门按照《中华人民共和国产品质量法》和本省有关法规的规定执行。
按明文援引核对办理
-/
def check_da1a1e9ed21e_12 : Rule :=
  ⟨"农业机械产品的质量监督，由市场监督管理、农业农村主管部门和其他有关部门", "按照", "《中华人民共和国产品质量法》和本省有关法规的规定", "执行", .direct⟩
theorem rule_da1a1e9ed21e_12 (e : Evidence) :
    review check_da1a1e9ed21e_12 e = success check_da1a1e9ed21e_12.mode ↔
    e.scope check_da1a1e9ed21e_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_da1a1e9ed21e_12.authority = .yes ∧ e.version check_da1a1e9ed21e_12.authority = .yes ∧
    route check_da1a1e9ed21e_12 e = .yes ∧ e.performed check_da1a1e9ed21e_12.act = .yes ∧
    e.conformity check_da1a1e9ed21e_12.authority check_da1a1e9ed21e_12.act = .yes :=
  success_iff check_da1a1e9ed21e_12 e
example : tests check_da1a1e9ed21e_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十四条（节选）　从境外引进农作物种质资源的，依照国家有关规定办理。
按明文援引核对办理
-/
def check_71ae564d8fc3_14 : Rule :=
  ⟨"从境外引进农作物种质资源的，", "依照", "国家有关规定", "办理", .direct⟩
theorem rule_71ae564d8fc3_14 (e : Evidence) :
    review check_71ae564d8fc3_14 e = success check_71ae564d8fc3_14.mode ↔
    e.scope check_71ae564d8fc3_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_71ae564d8fc3_14.authority = .yes ∧ e.version check_71ae564d8fc3_14.authority = .yes ∧
    route check_71ae564d8fc3_14 e = .yes ∧ e.performed check_71ae564d8fc3_14.act = .yes ∧
    e.conformity check_71ae564d8fc3_14.authority check_71ae564d8fc3_14.act = .yes :=
  success_iff check_71ae564d8fc3_14 e
example : tests check_71ae564d8fc3_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十二条（节选）　农作物种子生产经营许可管理按照国家有关规定执行。
按明文援引核对办理
-/
def check_71ae564d8fc3_22 : Rule :=
  ⟨"农作物种子生产经营许可管理", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_71ae564d8fc3_22 (e : Evidence) :
    review check_71ae564d8fc3_22 e = success check_71ae564d8fc3_22.mode ↔
    e.scope check_71ae564d8fc3_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_71ae564d8fc3_22.authority = .yes ∧ e.version check_71ae564d8fc3_22.authority = .yes ∧
    route check_71ae564d8fc3_22 e = .yes ∧ e.performed check_71ae564d8fc3_22.act = .yes ∧
    e.conformity check_71ae564d8fc3_22.authority check_71ae564d8fc3_22.act = .yes :=
  success_iff check_71ae564d8fc3_22 e
example : tests check_71ae564d8fc3_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十四条（节选）　窃电金额按照本办法第二十三条规定认定的窃电量乘以当时当地执行的电价计算。
按明文援引核对办理
-/
def check_d0bce740ef96_24 : Rule :=
  ⟨"窃电金额", "按照", "本办法第二十三条规定", "认定的窃电量乘以当时当地执行的电价计算", .direct⟩
theorem rule_d0bce740ef96_24 (e : Evidence) :
    review check_d0bce740ef96_24 e = success check_d0bce740ef96_24.mode ↔
    e.scope check_d0bce740ef96_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d0bce740ef96_24.authority = .yes ∧ e.version check_d0bce740ef96_24.authority = .yes ∧
    route check_d0bce740ef96_24 e = .yes ∧ e.performed check_d0bce740ef96_24.act = .yes ∧
    e.conformity check_d0bce740ef96_24.authority check_d0bce740ef96_24.act = .yes :=
  success_iff check_d0bce740ef96_24 e
example : tests check_d0bce740ef96_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十五条（节选）　对补选产生的代表，依照本实施细则第五十条的规定进行代表资格审查。
按明文援引核对办理
-/
def check_a29e12877af3_65 : Rule :=
  ⟨"对补选产生的代表，", "依照", "本实施细则第五十条的规定", "进行代表资格审查", .direct⟩
theorem rule_a29e12877af3_65 (e : Evidence) :
    review check_a29e12877af3_65 e = success check_a29e12877af3_65.mode ↔
    e.scope check_a29e12877af3_65.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a29e12877af3_65.authority = .yes ∧ e.version check_a29e12877af3_65.authority = .yes ∧
    route check_a29e12877af3_65 e = .yes ∧ e.performed check_a29e12877af3_65.act = .yes ∧
    e.conformity check_a29e12877af3_65.authority check_a29e12877af3_65.act = .yes :=
  success_iff check_a29e12877af3_65 e
example : tests check_a29e12877af3_65 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十五条（节选）　扩建、迁建宗教活动场所的，由该宗教活动场所按照国务院《宗教事务条例》第十三条的规定报批。
按明文援引核对办理
-/
def check_6d7e5fd787dc_15 : Rule :=
  ⟨"扩建、迁建宗教活动场所的，由该宗教活动场所", "按照", "国务院《宗教事务条例》第十三条的规定", "报批", .direct⟩
theorem rule_6d7e5fd787dc_15 (e : Evidence) :
    review check_6d7e5fd787dc_15 e = success check_6d7e5fd787dc_15.mode ↔
    e.scope check_6d7e5fd787dc_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d7e5fd787dc_15.authority = .yes ∧ e.version check_6d7e5fd787dc_15.authority = .yes ∧
    route check_6d7e5fd787dc_15 e = .yes ∧ e.performed check_6d7e5fd787dc_15.act = .yes ∧
    e.conformity check_6d7e5fd787dc_15.authority check_6d7e5fd787dc_15.act = .yes :=
  success_iff check_6d7e5fd787dc_15 e
example : tests check_6d7e5fd787dc_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十六条（节选）　常务委员会审查和批准本级决算、预算调整方案，监督预算执行情况，对预算执行和其他财政收支的审计工作情况以及审计查出问题整改情况的监督，依照监督法、《中华人民共和国预算法》和《江西省预算审查监督条例》等有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_269aa5382a83_26 : Rule :=
  ⟨"常务委员会审查和批准本级决算、预算调整方案，监督预算执行情况，对预算执行和其他财政收支的审计工作情况以及审计查出问题整改情况的监督，", "依照", "监督法、《中华人民共和国预算法》和《江西省预算审查监督条例》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_269aa5382a83_26 (e : Evidence) :
    review check_269aa5382a83_26 e = success check_269aa5382a83_26.mode ↔
    e.scope check_269aa5382a83_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_269aa5382a83_26.authority = .yes ∧ e.version check_269aa5382a83_26.authority = .yes ∧
    route check_269aa5382a83_26 e = .yes ∧ e.performed check_269aa5382a83_26.act = .yes ∧
    e.conformity check_269aa5382a83_26.authority check_269aa5382a83_26.act = .yes :=
  success_iff check_269aa5382a83_26 e
example : tests check_269aa5382a83_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十九条（节选）　委托执法检查程序参照本章规定执行。
按参照援引核对办理
-/
def check_269aa5382a83_49 : Rule :=
  ⟨"委托执法检查程序", "参照", "本章规定", "执行", .analogous⟩
theorem rule_269aa5382a83_49 (e : Evidence) :
    review check_269aa5382a83_49 e = success check_269aa5382a83_49.mode ↔
    e.scope check_269aa5382a83_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_269aa5382a83_49.authority = .yes ∧ e.version check_269aa5382a83_49.authority = .yes ∧
    route check_269aa5382a83_49 e = .yes ∧ e.performed check_269aa5382a83_49.act = .yes ∧
    e.conformity check_269aa5382a83_49.authority check_269aa5382a83_49.act = .yes :=
  success_iff check_269aa5382a83_49 e
example : tests check_269aa5382a83_49 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十条（节选）　常务委员会开展规范性文件备案审查工作，依照监督法和《江西省各级人民代表大会常务委员会规范性文件备案审查条例》等有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_269aa5382a83_50 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查工作，", "依照", "监督法和《江西省各级人民代表大会常务委员会规范性文件备案审查条例》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_269aa5382a83_50 (e : Evidence) :
    review check_269aa5382a83_50 e = success check_269aa5382a83_50.mode ↔
    e.scope check_269aa5382a83_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_269aa5382a83_50.authority = .yes ∧ e.version check_269aa5382a83_50.authority = .yes ∧
    route check_269aa5382a83_50 e = .yes ∧ e.performed check_269aa5382a83_50.act = .yes ∧
    e.conformity check_269aa5382a83_50.authority check_269aa5382a83_50.act = .yes :=
  success_iff check_269aa5382a83_50 e
example : tests check_269aa5382a83_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十四条（节选）　农业生产中直接用于作物种植和畜禽水产养殖等设施农业用地的管理，按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_a99591739121_24 : Rule :=
  ⟨"农业生产中直接用于作物种植和畜禽水产养殖等设施农业用地的管理，", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_a99591739121_24 (e : Evidence) :
    review check_a99591739121_24 e = success check_a99591739121_24.mode ↔
    e.scope check_a99591739121_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a99591739121_24.authority = .yes ∧ e.version check_a99591739121_24.authority = .yes ∧
    route check_a99591739121_24 e = .yes ∧ e.performed check_a99591739121_24.act = .yes ∧
    e.conformity check_a99591739121_24.authority check_a99591739121_24.act = .yes :=
  success_iff check_a99591739121_24 e
example : tests check_a99591739121_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十九条（节选）　其中，涉及占用农用地的，依照《土地管理法》有关规定办理农用地转用审批手续。
按明文援引核对办理
-/
def check_a99591739121_39 : Rule :=
  ⟨"其中，涉及占用农用地的，", "依照", "《土地管理法》有关规定", "办理农用地转用审批手续", .direct⟩
theorem rule_a99591739121_39 (e : Evidence) :
    review check_a99591739121_39 e = success check_a99591739121_39.mode ↔
    e.scope check_a99591739121_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a99591739121_39.authority = .yes ∧ e.version check_a99591739121_39.authority = .yes ∧
    route check_a99591739121_39 e = .yes ∧ e.performed check_a99591739121_39.act = .yes ∧
    e.conformity check_a99591739121_39.authority check_a99591739121_39.act = .yes :=
  success_iff check_a99591739121_39 e
example : tests check_a99591739121_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十二条（节选）　女职工在经期、孕期、产期、哺乳期依法受特殊保护，并依照国家和本省有关规定享受相应的假期、待遇。
按明文援引核对办理
-/
def check_59500a935225_32 : Rule :=
  ⟨"女职工在经期、孕期、产期、哺乳期依法受特殊保护，并", "依照", "国家和本省有关规定", "享受相应的假期、待遇", .direct⟩
theorem rule_59500a935225_32 (e : Evidence) :
    review check_59500a935225_32 e = success check_59500a935225_32.mode ↔
    e.scope check_59500a935225_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_59500a935225_32.authority = .yes ∧ e.version check_59500a935225_32.authority = .yes ∧
    route check_59500a935225_32 e = .yes ∧ e.performed check_59500a935225_32.act = .yes ∧
    e.conformity check_59500a935225_32.authority check_59500a935225_32.act = .yes :=
  success_iff check_59500a935225_32 e
example : tests check_59500a935225_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四条（节选）　工会应当组织和教育职工依照宪法和法律的规定行使民主权利，发挥国家主人翁的作用，参与管理国家事务，管理经济和文化事业，管理社会事务。
按明文援引核对办理
-/
def check_3d0fd4af6e80_4 : Rule :=
  ⟨"工会应当组织和教育职工", "依照", "宪法和法律的规定", "行使民主权利，发挥国家主人翁的作用，参与管理国家事务，管理经济和文化事业，管理社会事务", .direct⟩
theorem rule_3d0fd4af6e80_4 (e : Evidence) :
    review check_3d0fd4af6e80_4 e = success check_3d0fd4af6e80_4.mode ↔
    e.scope check_3d0fd4af6e80_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3d0fd4af6e80_4.authority = .yes ∧ e.version check_3d0fd4af6e80_4.authority = .yes ∧
    route check_3d0fd4af6e80_4 e = .yes ∧ e.performed check_3d0fd4af6e80_4.act = .yes ∧
    e.conformity check_3d0fd4af6e80_4.authority check_3d0fd4af6e80_4.act = .yes :=
  success_iff check_3d0fd4af6e80_4 e
example : tests check_3d0fd4af6e80_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十九条（节选）　串通投标、以他人名义投标或者以其他方式弄虚作假骗取中标的情形，依照招标投标法实施条例第三十九条、第四十条、第四十一条、第四十二条规定认定。
按明文援引核对办理
-/
def check_db8c38cd5f79_29 : Rule :=
  ⟨"串通投标、以他人名义投标或者以其他方式弄虚作假骗取中标的情形，", "依照", "招标投标法实施条例第三十九条、第四十条、第四十一条、第四十二条规定", "认定", .direct⟩
theorem rule_db8c38cd5f79_29 (e : Evidence) :
    review check_db8c38cd5f79_29 e = success check_db8c38cd5f79_29.mode ↔
    e.scope check_db8c38cd5f79_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_db8c38cd5f79_29.authority = .yes ∧ e.version check_db8c38cd5f79_29.authority = .yes ∧
    route check_db8c38cd5f79_29 e = .yes ∧ e.performed check_db8c38cd5f79_29.act = .yes ∧
    e.conformity check_db8c38cd5f79_29.authority check_db8c38cd5f79_29.act = .yes :=
  success_iff check_db8c38cd5f79_29 e
example : tests check_db8c38cd5f79_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十一条（节选）　设区的市、县级人民政府有关部门对招标投标活动监督的职责分工，由本级人民政府参照本条第一款的规定确定。
按参照援引核对办理
-/
def check_db8c38cd5f79_51 : Rule :=
  ⟨"设区的市、县级人民政府有关部门对招标投标活动监督的职责分工，由本级人民政府", "参照", "本条第一款的规定", "确定", .analogous⟩
theorem rule_db8c38cd5f79_51 (e : Evidence) :
    review check_db8c38cd5f79_51 e = success check_db8c38cd5f79_51.mode ↔
    e.scope check_db8c38cd5f79_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_db8c38cd5f79_51.authority = .yes ∧ e.version check_db8c38cd5f79_51.authority = .yes ∧
    route check_db8c38cd5f79_51 e = .yes ∧ e.performed check_db8c38cd5f79_51.act = .yes ∧
    e.conformity check_db8c38cd5f79_51.authority check_db8c38cd5f79_51.act = .yes :=
  success_iff check_db8c38cd5f79_51 e
example : tests check_db8c38cd5f79_51 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十八条（节选）　县级以上人民政府及其教育、劳动、人事等有关部门，应当指定相应的职能机构或者专门人员，按照《教师法》第三十九条的规定接受教师申诉。
按明文援引核对办理
-/
def check_653be1cb680f_28 : Rule :=
  ⟨"县级以上人民政府及其教育、劳动、人事等有关部门，应当指定相应的职能机构或者专门人员，", "按照", "《教师法》第三十九条的规定", "接受教师申诉", .direct⟩
theorem rule_653be1cb680f_28 (e : Evidence) :
    review check_653be1cb680f_28 e = success check_653be1cb680f_28.mode ↔
    e.scope check_653be1cb680f_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_653be1cb680f_28.authority = .yes ∧ e.version check_653be1cb680f_28.authority = .yes ∧
    route check_653be1cb680f_28 e = .yes ∧ e.performed check_653be1cb680f_28.act = .yes ∧
    e.conformity check_653be1cb680f_28.authority check_653be1cb680f_28.act = .yes :=
  success_iff check_653be1cb680f_28 e
example : tests check_653be1cb680f_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三条（节选）　各级人民政府及其各部门的财政收支，地方国有、国有资本占控股地位或者主导地位的企业、金融机构和事业组织的财务收支，以及其他依法应当接受审计的财政收支、财务收支，依照本条例规定接受审计监督。
按明文援引核对办理
-/
def check_b27ad4300a79_3 : Rule :=
  ⟨"各级人民政府及其各部门的财政收支，地方国有、国有资本占控股地位或者主导地位的企业、金融机构和事业组织的财务收支，以及其他依法应当接受审计的财政收支、财务收支，", "依照", "本条例规定", "接受审计监督", .direct⟩
theorem rule_b27ad4300a79_3 (e : Evidence) :
    review check_b27ad4300a79_3 e = success check_b27ad4300a79_3.mode ↔
    e.scope check_b27ad4300a79_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b27ad4300a79_3.authority = .yes ∧ e.version check_b27ad4300a79_3.authority = .yes ∧
    route check_b27ad4300a79_3 e = .yes ∧ e.performed check_b27ad4300a79_3.act = .yes ∧
    e.conformity check_b27ad4300a79_3.authority check_b27ad4300a79_3.act = .yes :=
  success_iff check_b27ad4300a79_3 e
example : tests check_b27ad4300a79_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第八条（节选）　建制镇总体规划和详细规划的编制，依照《中华人民共和国城乡规划法》和《江西省城乡规划条例》的规定执行。
按明文援引核对办理
-/
def check_c1bc5351dba3_8 : Rule :=
  ⟨"建制镇总体规划和详细规划的编制，", "依照", "《中华人民共和国城乡规划法》和《江西省城乡规划条例》的规定", "执行", .direct⟩
theorem rule_c1bc5351dba3_8 (e : Evidence) :
    review check_c1bc5351dba3_8 e = success check_c1bc5351dba3_8.mode ↔
    e.scope check_c1bc5351dba3_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1bc5351dba3_8.authority = .yes ∧ e.version check_c1bc5351dba3_8.authority = .yes ∧
    route check_c1bc5351dba3_8 e = .yes ∧ e.performed check_c1bc5351dba3_8.act = .yes ∧
    e.conformity check_c1bc5351dba3_8.authority check_c1bc5351dba3_8.act = .yes :=
  success_iff check_c1bc5351dba3_8 e
example : tests check_c1bc5351dba3_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十七条（节选）　开发区、新区、风景名胜区管理委员会所属单位档案的移交按照国家有关规定执行。
按明文援引核对办理
-/
def check_df63097d177b_17 : Rule :=
  ⟨"开发区、新区、风景名胜区管理委员会所属单位档案的移交", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_df63097d177b_17 (e : Evidence) :
    review check_df63097d177b_17 e = success check_df63097d177b_17.mode ↔
    e.scope check_df63097d177b_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_df63097d177b_17.authority = .yes ∧ e.version check_df63097d177b_17.authority = .yes ∧
    route check_df63097d177b_17 e = .yes ∧ e.performed check_df63097d177b_17.act = .yes ∧
    e.conformity check_df63097d177b_17.authority check_df63097d177b_17.act = .yes :=
  success_iff check_df63097d177b_17 e
example : tests check_df63097d177b_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十八条（节选）　以拍卖和招标方式转让森林资源的，按照有关拍卖、招标投标的法律、法规的规定进行。
按明文援引核对办理
-/
def check_9b197cccc512_18 : Rule :=
  ⟨"以拍卖和招标方式转让森林资源的，", "按照", "有关拍卖、招标投标的法律、法规的规定", "进行", .direct⟩
theorem rule_9b197cccc512_18 (e : Evidence) :
    review check_9b197cccc512_18 e = success check_9b197cccc512_18.mode ↔
    e.scope check_9b197cccc512_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9b197cccc512_18.authority = .yes ∧ e.version check_9b197cccc512_18.authority = .yes ∧
    route check_9b197cccc512_18 e = .yes ∧ e.performed check_9b197cccc512_18.act = .yes ∧
    e.conformity check_9b197cccc512_18.authority check_9b197cccc512_18.act = .yes :=
  success_iff check_9b197cccc512_18 e
example : tests check_9b197cccc512_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第九条（节选）　对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_2d81521eaaf1_9 : Rule :=
  ⟨"对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_2d81521eaaf1_9 (e : Evidence) :
    review check_2d81521eaaf1_9 e = success check_2d81521eaaf1_9.mode ↔
    e.scope check_2d81521eaaf1_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2d81521eaaf1_9.authority = .yes ∧ e.version check_2d81521eaaf1_9.authority = .yes ∧
    route check_2d81521eaaf1_9 e = .yes ∧ e.performed check_2d81521eaaf1_9.act = .yes ∧
    e.conformity check_2d81521eaaf1_9.authority check_2d81521eaaf1_9.act = .yes :=
  success_iff check_2d81521eaaf1_9 e
example : tests check_2d81521eaaf1_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十四条（节选）　捐资举办的民办学校和出资人不要求取得合理回报的民办学校提供技术咨询、技术培训服务以及转让技术等技术性服务方面取得的收入，按照国家有关规定，享受与公办学校同等的税收优惠政策。
按明文援引核对办理
-/
def check_f367c1328ca0_34 : Rule :=
  ⟨"捐资举办的民办学校和出资人不要求取得合理回报的民办学校提供技术咨询、技术培训服务以及转让技术等技术性服务方面取得的收入，", "按照", "国家有关规定", "享受与公办学校同等的税收优惠政策", .direct⟩
theorem rule_f367c1328ca0_34 (e : Evidence) :
    review check_f367c1328ca0_34 e = success check_f367c1328ca0_34.mode ↔
    e.scope check_f367c1328ca0_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f367c1328ca0_34.authority = .yes ∧ e.version check_f367c1328ca0_34.authority = .yes ∧
    route check_f367c1328ca0_34 e = .yes ∧ e.performed check_f367c1328ca0_34.act = .yes ∧
    e.conformity check_f367c1328ca0_34.authority check_f367c1328ca0_34.act = .yes :=
  success_iff check_f367c1328ca0_34 e
example : tests check_f367c1328ca0_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十三条（节选）　在政府采购活动中，采购人应当依法加强采购需求管理，按照规定落实对中小企业预留采购份额、价格评审优惠、优先采购等政策措施，提高中小民营经济组织的合同份额。
按明文援引核对办理
-/
def check_5d38638ae8f6_13 : Rule :=
  ⟨"在政府采购活动中，采购人应当依法加强采购需求管理，", "按照", "规定", "落实对中小企业预留采购份额、价格评审优惠、优先采购等政策措施，提高中小民营经济组织的合同份额", .direct⟩
theorem rule_5d38638ae8f6_13 (e : Evidence) :
    review check_5d38638ae8f6_13 e = success check_5d38638ae8f6_13.mode ↔
    e.scope check_5d38638ae8f6_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d38638ae8f6_13.authority = .yes ∧ e.version check_5d38638ae8f6_13.authority = .yes ∧
    route check_5d38638ae8f6_13 e = .yes ∧ e.performed check_5d38638ae8f6_13.act = .yes ∧
    e.conformity check_5d38638ae8f6_13.authority check_5d38638ae8f6_13.act = .yes :=
  success_iff check_5d38638ae8f6_13 e
example : tests check_5d38638ae8f6_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第四条（节选）　乡镇人民政府依照本条例的规定，负责本行政区域内除县级以上人民政府水行政主管部门直接管理以外的小型农村水利工程的管理工作。
按明文援引核对办理
-/
def check_1719c6a94816_4 : Rule :=
  ⟨"乡镇人民政府", "依照", "本条例的规定", "负责本行政区域内除县级以上人民政府水行政主管部门直接管理以外的小型农村水利工程的管理工作", .direct⟩
theorem rule_1719c6a94816_4 (e : Evidence) :
    review check_1719c6a94816_4 e = success check_1719c6a94816_4.mode ↔
    e.scope check_1719c6a94816_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1719c6a94816_4.authority = .yes ∧ e.version check_1719c6a94816_4.authority = .yes ∧
    route check_1719c6a94816_4 e = .yes ∧ e.performed check_1719c6a94816_4.act = .yes ∧
    e.conformity check_1719c6a94816_4.authority check_1719c6a94816_4.act = .yes :=
  success_iff check_1719c6a94816_4 e
example : tests check_1719c6a94816_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十一条（节选）　其中，防洪规划、水污染防治规划和水土保持规划的编制、批准，依照防洪法、水污染防治法和水土保持法的有关规定执行。
按明文援引核对办理
-/
def check_a0bbe7789089_11 : Rule :=
  ⟨"其中，防洪规划、水污染防治规划和水土保持规划的编制、批准，", "依照", "防洪法、水污染防治法和水土保持法的有关规定", "执行", .direct⟩
theorem rule_a0bbe7789089_11 (e : Evidence) :
    review check_a0bbe7789089_11 e = success check_a0bbe7789089_11.mode ↔
    e.scope check_a0bbe7789089_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0bbe7789089_11.authority = .yes ∧ e.version check_a0bbe7789089_11.authority = .yes ∧
    route check_a0bbe7789089_11 e = .yes ∧ e.performed check_a0bbe7789089_11.act = .yes ∧
    e.conformity check_a0bbe7789089_11.authority check_a0bbe7789089_11.act = .yes :=
  success_iff check_a0bbe7789089_11 e
example : tests check_a0bbe7789089_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十五条（节选）　取水许可、水资源费征收管理按照国务院《取水许可和水资源费征收管理条例》及省人民政府有关规定执行。
按明文援引核对办理
-/
def check_a0bbe7789089_35 : Rule :=
  ⟨"取水许可、水资源费征收管理", "按照", "国务院《取水许可和水资源费征收管理条例》及省人民政府有关规定", "执行", .direct⟩
theorem rule_a0bbe7789089_35 (e : Evidence) :
    review check_a0bbe7789089_35 e = success check_a0bbe7789089_35.mode ↔
    e.scope check_a0bbe7789089_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0bbe7789089_35.authority = .yes ∧ e.version check_a0bbe7789089_35.authority = .yes ∧
    route check_a0bbe7789089_35 e = .yes ∧ e.performed check_a0bbe7789089_35.act = .yes ∧
    e.conformity check_a0bbe7789089_35.authority check_a0bbe7789089_35.act = .yes :=
  success_iff check_a0bbe7789089_35 e
example : tests check_a0bbe7789089_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十九条（节选）　船舶通过桥区水域，应当按照国家有关规定采取相应措施确保安全通过。
按明文援引核对办理
-/
def check_44737141bb83_39 : Rule :=
  ⟨"船舶通过桥区水域，应当", "按照", "国家有关规定", "采取相应措施确保安全通过", .direct⟩
theorem rule_44737141bb83_39 (e : Evidence) :
    review check_44737141bb83_39 e = success check_44737141bb83_39.mode ↔
    e.scope check_44737141bb83_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_44737141bb83_39.authority = .yes ∧ e.version check_44737141bb83_39.authority = .yes ∧
    route check_44737141bb83_39 e = .yes ∧ e.performed check_44737141bb83_39.act = .yes ∧
    e.conformity check_44737141bb83_39.authority check_44737141bb83_39.act = .yes :=
  success_iff check_44737141bb83_39 e
example : tests check_44737141bb83_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十七条（节选）　因防洪吹填加固堤防和疏浚、整治河道采砂的，不需要办理河道采砂许可证，但应当按照有关河道管理的法律、法规的规定办理相关手续。
按明文援引核对办理
-/
def check_7414f8ad09ff_17 : Rule :=
  ⟨"因防洪吹填加固堤防和疏浚、整治河道采砂的，不需要办理河道采砂许可证，但应当", "按照", "有关河道管理的法律、法规的规定", "办理相关手续", .direct⟩
theorem rule_7414f8ad09ff_17 (e : Evidence) :
    review check_7414f8ad09ff_17 e = success check_7414f8ad09ff_17.mode ↔
    e.scope check_7414f8ad09ff_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7414f8ad09ff_17.authority = .yes ∧ e.version check_7414f8ad09ff_17.authority = .yes ∧
    route check_7414f8ad09ff_17 e = .yes ∧ e.performed check_7414f8ad09ff_17.act = .yes ∧
    e.conformity check_7414f8ad09ff_17.authority check_7414f8ad09ff_17.act = .yes :=
  success_iff check_7414f8ad09ff_17 e
example : tests check_7414f8ad09ff_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十一条（节选）　经营烟草制品批发业务的企业、经营烟草制品零售业务的单位或者个人应当按照《中华人民共和国烟草专卖法》的有关规定申领烟草专卖批发企业许可证、烟草专卖零售许可证。
按明文援引核对办理
-/
def check_e30e448815a4_11 : Rule :=
  ⟨"经营烟草制品批发业务的企业、经营烟草制品零售业务的单位或者个人应当", "按照", "《中华人民共和国烟草专卖法》的有关规定", "申领烟草专卖批发企业许可证、烟草专卖零售许可证", .direct⟩
theorem rule_e30e448815a4_11 (e : Evidence) :
    review check_e30e448815a4_11 e = success check_e30e448815a4_11.mode ↔
    e.scope check_e30e448815a4_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e30e448815a4_11.authority = .yes ∧ e.version check_e30e448815a4_11.authority = .yes ∧
    route check_e30e448815a4_11 e = .yes ∧ e.performed check_e30e448815a4_11.act = .yes ∧
    e.conformity check_e30e448815a4_11.authority check_e30e448815a4_11.act = .yes :=
  success_iff check_e30e448815a4_11 e
example : tests check_e30e448815a4_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第二十三条（节选）　电子烟等新型烟草制品参照本条例卷烟的有关规定执行。
按参照援引核对办理
-/
def check_e30e448815a4_23 : Rule :=
  ⟨"电子烟等新型烟草制品", "参照", "本条例卷烟的有关规定", "执行", .analogous⟩
theorem rule_e30e448815a4_23 (e : Evidence) :
    review check_e30e448815a4_23 e = success check_e30e448815a4_23.mode ↔
    e.scope check_e30e448815a4_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e30e448815a4_23.authority = .yes ∧ e.version check_e30e448815a4_23.authority = .yes ∧
    route check_e30e448815a4_23 e = .yes ∧ e.performed check_e30e448815a4_23.act = .yes ∧
    e.conformity check_e30e448815a4_23.authority check_e30e448815a4_23.act = .yes :=
  success_iff check_e30e448815a4_23 e
example : tests check_e30e448815a4_23 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十一条（节选）　县级以上人民政府引导企业加大基础研究投入，鼓励社会力量通过捐赠、设立基金等方式多渠道投入基础研究，按照规定给予财政、金融、税收等政策支持。
按明文援引核对办理
-/
def check_c0971a342a03_11 : Rule :=
  ⟨"县级以上人民政府引导企业加大基础研究投入，鼓励社会力量通过捐赠、设立基金等方式多渠道投入基础研究，", "按照", "规定", "给予财政、金融、税收等政策支持", .direct⟩
theorem rule_c0971a342a03_11 (e : Evidence) :
    review check_c0971a342a03_11 e = success check_c0971a342a03_11.mode ↔
    e.scope check_c0971a342a03_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c0971a342a03_11.authority = .yes ∧ e.version check_c0971a342a03_11.authority = .yes ∧
    route check_c0971a342a03_11 e = .yes ∧ e.performed check_c0971a342a03_11.act = .yes ∧
    e.conformity check_c0971a342a03_11.authority check_c0971a342a03_11.act = .yes :=
  success_iff check_c0971a342a03_11 e
example : tests check_c0971a342a03_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四十五条（节选）　未经劳动保障行政部门许可从事考核鉴定的，依照国务院《劳动保障监察条例》第二十八条第二款的规定处理。
按明文援引核对办理
-/
def check_1ca409835cf5_45 : Rule :=
  ⟨"未经劳动保障行政部门许可从事考核鉴定的，", "依照", "国务院《劳动保障监察条例》第二十八条第二款的规定", "处理", .direct⟩
theorem rule_1ca409835cf5_45 (e : Evidence) :
    review check_1ca409835cf5_45 e = success check_1ca409835cf5_45.mode ↔
    e.scope check_1ca409835cf5_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ca409835cf5_45.authority = .yes ∧ e.version check_1ca409835cf5_45.authority = .yes ∧
    route check_1ca409835cf5_45 e = .yes ∧ e.performed check_1ca409835cf5_45.act = .yes ∧
    e.conformity check_1ca409835cf5_45.authority check_1ca409835cf5_45.act = .yes :=
  success_iff check_1ca409835cf5_45 e
example : tests check_1ca409835cf5_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十二条（节选）　本条例第八条至第十一条规定以外的其他组织，其职工代表大会职权，参照本条例规定由职工代表大会确定。
按参照援引核对办理
-/
def check_e4717c4274ad_12 : Rule :=
  ⟨"本条例第八条至第十一条规定以外的其他组织，其职工代表大会职权，", "参照", "本条例规定", "由职工代表大会确定", .analogous⟩
theorem rule_e4717c4274ad_12 (e : Evidence) :
    review check_e4717c4274ad_12 e = success check_e4717c4274ad_12.mode ↔
    e.scope check_e4717c4274ad_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e4717c4274ad_12.authority = .yes ∧ e.version check_e4717c4274ad_12.authority = .yes ∧
    route check_e4717c4274ad_12 e = .yes ∧ e.performed check_e4717c4274ad_12.act = .yes ∧
    e.conformity check_e4717c4274ad_12.authority check_e4717c4274ad_12.act = .yes :=
  success_iff check_e4717c4274ad_12 e
example : tests check_e4717c4274ad_12 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二条（节选）　县级以上人民政府部门对本部门所属机构、派出机构行政执法工作的监督检查，实行垂直管理的部门或者实行双重领导并且以上级部门领导为主的部门对所属机构、下级部门行政执法工作的监督检查，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_a6f93a69e05a_2 : Rule :=
  ⟨"县级以上人民政府部门对本部门所属机构、派出机构行政执法工作的监督检查，实行垂直管理的部门或者实行双重领导并且以上级部门领导为主的部门对所属机构、下级部门行政执法工作的监督检查，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_a6f93a69e05a_2 (e : Evidence) :
    review check_a6f93a69e05a_2 e = success check_a6f93a69e05a_2.mode ↔
    e.scope check_a6f93a69e05a_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a6f93a69e05a_2.authority = .yes ∧ e.version check_a6f93a69e05a_2.authority = .yes ∧
    route check_a6f93a69e05a_2 e = .yes ∧ e.performed check_a6f93a69e05a_2.act = .yes ∧
    e.conformity check_a6f93a69e05a_2.authority check_a6f93a69e05a_2.act = .yes :=
  success_iff check_a6f93a69e05a_2 e
example : tests check_a6f93a69e05a_2 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第十三条（节选）　邮政企业依法设置邮政设施或者开展流动服务时，有关单位和个人应当予以配合，按照国家和省有关规定减免城市道路占用费和其他相关费用。
按明文援引核对办理
-/
def check_16f0dc247c9c_13 : Rule :=
  ⟨"邮政企业依法设置邮政设施或者开展流动服务时，有关单位和个人应当予以配合，", "按照", "国家和省有关规定", "减免城市道路占用费和其他相关费用", .direct⟩
theorem rule_16f0dc247c9c_13 (e : Evidence) :
    review check_16f0dc247c9c_13 e = success check_16f0dc247c9c_13.mode ↔
    e.scope check_16f0dc247c9c_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_16f0dc247c9c_13.authority = .yes ∧ e.version check_16f0dc247c9c_13.authority = .yes ∧
    route check_16f0dc247c9c_13 e = .yes ∧ e.performed check_16f0dc247c9c_13.act = .yes ∧
    e.conformity check_16f0dc247c9c_13.authority check_16f0dc247c9c_13.act = .yes :=
  success_iff check_16f0dc247c9c_13 e
example : tests check_16f0dc247c9c_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第八条（节选）　开办采石取土企业的，应当依照《江西省矿产资源管理条例》的规定向自然资源主管部门申请登记，办理采矿登记手续，领取采矿许可证，取得采矿权。
按明文援引核对办理
-/
def check_def7f30fb3e0_8 : Rule :=
  ⟨"开办采石取土企业的，应当", "依照", "《江西省矿产资源管理条例》的规定", "向自然资源主管部门申请登记，办理采矿登记手续，领取采矿许可证，取得采矿权", .direct⟩
theorem rule_def7f30fb3e0_8 (e : Evidence) :
    review check_def7f30fb3e0_8 e = success check_def7f30fb3e0_8.mode ↔
    e.scope check_def7f30fb3e0_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_def7f30fb3e0_8.authority = .yes ∧ e.version check_def7f30fb3e0_8.authority = .yes ∧
    route check_def7f30fb3e0_8 e = .yes ∧ e.performed check_def7f30fb3e0_8.act = .yes ∧
    e.conformity check_def7f30fb3e0_8.authority check_def7f30fb3e0_8.act = .yes :=
  success_iff check_def7f30fb3e0_8 e
example : tests check_def7f30fb3e0_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十一条（节选）　采矿权的招标拍卖挂牌由县级以上人民政府自然资源主管部门依照国家有关规定组织实施。
按明文援引核对办理
-/
def check_def7f30fb3e0_11 : Rule :=
  ⟨"采矿权的招标拍卖挂牌由县级以上人民政府自然资源主管部门", "依照", "国家有关规定", "组织实施", .direct⟩
theorem rule_def7f30fb3e0_11 (e : Evidence) :
    review check_def7f30fb3e0_11 e = success check_def7f30fb3e0_11.mode ↔
    e.scope check_def7f30fb3e0_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_def7f30fb3e0_11.authority = .yes ∧ e.version check_def7f30fb3e0_11.authority = .yes ∧
    route check_def7f30fb3e0_11 e = .yes ∧ e.performed check_def7f30fb3e0_11.act = .yes ∧
    e.conformity check_def7f30fb3e0_11.authority check_def7f30fb3e0_11.act = .yes :=
  success_iff check_def7f30fb3e0_11 e
example : tests check_def7f30fb3e0_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十一条（节选）　船舶修造、拆解单位应当按照规定落实防污染措施。
按明文援引核对办理
-/
def check_9105903affcf_21 : Rule :=
  ⟨"船舶修造、拆解单位应当", "按照", "规定", "落实防污染措施", .direct⟩
theorem rule_9105903affcf_21 (e : Evidence) :
    review check_9105903affcf_21 e = success check_9105903affcf_21.mode ↔
    e.scope check_9105903affcf_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9105903affcf_21.authority = .yes ∧ e.version check_9105903affcf_21.authority = .yes ∧
    route check_9105903affcf_21 e = .yes ∧ e.performed check_9105903affcf_21.act = .yes ∧
    e.conformity check_9105903affcf_21.authority check_9105903affcf_21.act = .yes :=
  success_iff check_9105903affcf_21 e
example : tests check_9105903affcf_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第二十九条（节选）　县级以上人民政府文化主管部门认定代表性传承人，应当参照本条例有关非物质文化遗产代表性项目评审的规定执行。
按参照援引核对办理
-/
def check_116bace29055_29 : Rule :=
  ⟨"县级以上人民政府文化主管部门认定代表性传承人，应当", "参照", "本条例有关非物质文化遗产代表性项目评审的规定", "执行", .analogous⟩
theorem rule_116bace29055_29 (e : Evidence) :
    review check_116bace29055_29 e = success check_116bace29055_29.mode ↔
    e.scope check_116bace29055_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_116bace29055_29.authority = .yes ∧ e.version check_116bace29055_29.authority = .yes ∧
    route check_116bace29055_29 e = .yes ∧ e.performed check_116bace29055_29.act = .yes ∧
    e.conformity check_116bace29055_29.authority check_116bace29055_29.act = .yes :=
  success_iff check_116bace29055_29 e
example : tests check_116bace29055_29 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
