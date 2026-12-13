import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十六条（节选）　省、片区所在地设区的市人民政府应当根据片区地理位置、区位优势，加强陆海联运通道建设，加快港口航道、专用铁路等重大综合交通设施建设，提升航运枢纽能级，开辟近远洋航线。
应为事项正反记录核对
-/
def check_3add263d9e0c_36 : Rule :=
  ⟨"省、片区所在地设区的市人民政府", .duty, "根据片区地理位置、区位优势，加强陆海联运通道建设，加快港口航道、专用铁路等重大综合交通设施建设，提升航运枢纽能级，开辟近远洋航线"⟩
theorem rule_3add263d9e0c_36 (e : Evidence) :
    (review check_3add263d9e0c_36 e = present check_3add263d9e0c_36.mode ↔ eligible check_3add263d9e0c_36 e ∧
      e.confirms check_3add263d9e0c_36.conduct = .yes ∧ e.refutes check_3add263d9e0c_36.conduct = .no) ∧
    (review check_3add263d9e0c_36 e = absent check_3add263d9e0c_36.mode ↔ eligible check_3add263d9e0c_36 e ∧
      e.confirms check_3add263d9e0c_36.conduct = .no ∧ e.refutes check_3add263d9e0c_36.conduct = .yes) ∧
    (review check_3add263d9e0c_36 e = .conflict ↔ eligible check_3add263d9e0c_36 e ∧
      e.confirms check_3add263d9e0c_36.conduct = .yes ∧ e.refutes check_3add263d9e0c_36.conduct = .yes) :=
  outcomes check_3add263d9e0c_36 e
example : tests check_3add263d9e0c_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十条（节选）　对个人的非职务发明创造，有关部门和单位应当在专利申请、专利权转让和专利实施等方面给予支持和帮助。
应为事项正反记录核对
-/
def check_7a93a91a588b_20 : Rule :=
  ⟨"对个人的非职务发明创造，有关部门和单位", .duty, "在专利申请、专利权转让和专利实施等方面给予支持和帮助"⟩
theorem rule_7a93a91a588b_20 (e : Evidence) :
    (review check_7a93a91a588b_20 e = present check_7a93a91a588b_20.mode ↔ eligible check_7a93a91a588b_20 e ∧
      e.confirms check_7a93a91a588b_20.conduct = .yes ∧ e.refutes check_7a93a91a588b_20.conduct = .no) ∧
    (review check_7a93a91a588b_20 e = absent check_7a93a91a588b_20.mode ↔ eligible check_7a93a91a588b_20 e ∧
      e.confirms check_7a93a91a588b_20.conduct = .no ∧ e.refutes check_7a93a91a588b_20.conduct = .yes) ∧
    (review check_7a93a91a588b_20 e = .conflict ↔ eligible check_7a93a91a588b_20 e ∧
      e.confirms check_7a93a91a588b_20.conduct = .yes ∧ e.refutes check_7a93a91a588b_20.conduct = .yes) :=
  outcomes check_7a93a91a588b_20 e
example : tests check_7a93a91a588b_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十一条（节选）　申请政府财政资金支持的重大技术研究开发、技术改造、技术引进、成果转化等项目，申请人应当向有关项目主管部门提交相关技术的专利文献检索报告。
应为事项正反记录核对
-/
def check_7a93a91a588b_21 : Rule :=
  ⟨"申请政府财政资金支持的重大技术研究开发、技术改造、技术引进、成果转化等项目，申请人", .duty, "向有关项目主管部门提交相关技术的专利文献检索报告"⟩
theorem rule_7a93a91a588b_21 (e : Evidence) :
    (review check_7a93a91a588b_21 e = present check_7a93a91a588b_21.mode ↔ eligible check_7a93a91a588b_21 e ∧
      e.confirms check_7a93a91a588b_21.conduct = .yes ∧ e.refutes check_7a93a91a588b_21.conduct = .no) ∧
    (review check_7a93a91a588b_21 e = absent check_7a93a91a588b_21.mode ↔ eligible check_7a93a91a588b_21 e ∧
      e.confirms check_7a93a91a588b_21.conduct = .no ∧ e.refutes check_7a93a91a588b_21.conduct = .yes) ∧
    (review check_7a93a91a588b_21 e = .conflict ↔ eligible check_7a93a91a588b_21 e ∧
      e.confirms check_7a93a91a588b_21.conduct = .yes ∧ e.refutes check_7a93a91a588b_21.conduct = .yes) :=
  outcomes check_7a93a91a588b_21 e
example : tests check_7a93a91a588b_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第七条（节选）　遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议。
可选事项正反记录核对
-/
def check_b2708d2804de_7 : Rule :=
  ⟨"遇有特殊情况，乡镇人民代表大会主席团", .choice, "决定适当提前或者推迟召开会议"⟩
theorem rule_b2708d2804de_7 (e : Evidence) :
    (review check_b2708d2804de_7 e = present check_b2708d2804de_7.mode ↔ eligible check_b2708d2804de_7 e ∧
      e.confirms check_b2708d2804de_7.conduct = .yes ∧ e.refutes check_b2708d2804de_7.conduct = .no) ∧
    (review check_b2708d2804de_7 e = absent check_b2708d2804de_7.mode ↔ eligible check_b2708d2804de_7 e ∧
      e.confirms check_b2708d2804de_7.conduct = .no ∧ e.refutes check_b2708d2804de_7.conduct = .yes) ∧
    (review check_b2708d2804de_7 e = .conflict ↔ eligible check_b2708d2804de_7 e ∧
      e.confirms check_b2708d2804de_7.conduct = .yes ∧ e.refutes check_b2708d2804de_7.conduct = .yes) :=
  outcomes check_b2708d2804de_7 e
example : tests check_b2708d2804de_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十三条（节选）　支持省产研院工作人员根据工作需要赴境外开展交流合作，有关部门应当提供便利。
应为事项正反记录核对
-/
def check_ac22b8742974_13 : Rule :=
  ⟨"支持省产研院工作人员根据工作需要赴境外开展交流合作，有关部门", .duty, "提供便利"⟩
theorem rule_ac22b8742974_13 (e : Evidence) :
    (review check_ac22b8742974_13 e = present check_ac22b8742974_13.mode ↔ eligible check_ac22b8742974_13 e ∧
      e.confirms check_ac22b8742974_13.conduct = .yes ∧ e.refutes check_ac22b8742974_13.conduct = .no) ∧
    (review check_ac22b8742974_13 e = absent check_ac22b8742974_13.mode ↔ eligible check_ac22b8742974_13 e ∧
      e.confirms check_ac22b8742974_13.conduct = .no ∧ e.refutes check_ac22b8742974_13.conduct = .yes) ∧
    (review check_ac22b8742974_13 e = .conflict ↔ eligible check_ac22b8742974_13 e ∧
      e.confirms check_ac22b8742974_13.conduct = .yes ∧ e.refutes check_ac22b8742974_13.conduct = .yes) :=
  outcomes check_ac22b8742974_13 e
example : tests check_ac22b8742974_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第八条（节选）　代表联名提出议案，领衔代表应当向参加联名附议的代表提供议案文本或者采取集体讨论等方式，使参加联名附议的代表了解议案内容，取得一致意见。
应为事项正反记录核对
-/
def check_c1245f747905_8 : Rule :=
  ⟨"代表联名提出议案，领衔代表", .duty, "向参加联名附议的代表提供议案文本或者采取集体讨论等方式，使参加联名附议的代表了解议案内容，取得一致意见"⟩
theorem rule_c1245f747905_8 (e : Evidence) :
    (review check_c1245f747905_8 e = present check_c1245f747905_8.mode ↔ eligible check_c1245f747905_8 e ∧
      e.confirms check_c1245f747905_8.conduct = .yes ∧ e.refutes check_c1245f747905_8.conduct = .no) ∧
    (review check_c1245f747905_8 e = absent check_c1245f747905_8.mode ↔ eligible check_c1245f747905_8 e ∧
      e.confirms check_c1245f747905_8.conduct = .no ∧ e.refutes check_c1245f747905_8.conduct = .yes) ∧
    (review check_c1245f747905_8 e = .conflict ↔ eligible check_c1245f747905_8 e ∧
      e.confirms check_c1245f747905_8.conduct = .yes ∧ e.refutes check_c1245f747905_8.conduct = .yes) :=
  outcomes check_c1245f747905_8 e
example : tests check_c1245f747905_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十条（节选）　常务委员会认为必要时，可以对有关报告作出决议。
可选事项正反记录核对
-/
def check_4ed353778875_40 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对有关报告作出决议"⟩
theorem rule_4ed353778875_40 (e : Evidence) :
    (review check_4ed353778875_40 e = present check_4ed353778875_40.mode ↔ eligible check_4ed353778875_40 e ∧
      e.confirms check_4ed353778875_40.conduct = .yes ∧ e.refutes check_4ed353778875_40.conduct = .no) ∧
    (review check_4ed353778875_40 e = absent check_4ed353778875_40.mode ↔ eligible check_4ed353778875_40 e ∧
      e.confirms check_4ed353778875_40.conduct = .no ∧ e.refutes check_4ed353778875_40.conduct = .yes) ∧
    (review check_4ed353778875_40 e = .conflict ↔ eligible check_4ed353778875_40 e ∧
      e.confirms check_4ed353778875_40.conduct = .yes ∧ e.refutes check_4ed353778875_40.conduct = .yes) :=
  outcomes check_4ed353778875_40 e
example : tests check_4ed353778875_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十四条（节选）　人民法院应当依法公正审理涉及市场主体的各类案件，尊重和保护市场主体的意思自治，保护合法交易，平衡各方利益。
应为事项正反记录核对
-/
def check_db1269d466ad_74 : Rule :=
  ⟨"人民法院", .duty, "依法公正审理涉及市场主体的各类案件，尊重和保护市场主体的意思自治，保护合法交易，平衡各方利益"⟩
theorem rule_db1269d466ad_74 (e : Evidence) :
    (review check_db1269d466ad_74 e = present check_db1269d466ad_74.mode ↔ eligible check_db1269d466ad_74 e ∧
      e.confirms check_db1269d466ad_74.conduct = .yes ∧ e.refutes check_db1269d466ad_74.conduct = .no) ∧
    (review check_db1269d466ad_74 e = absent check_db1269d466ad_74.mode ↔ eligible check_db1269d466ad_74 e ∧
      e.confirms check_db1269d466ad_74.conduct = .no ∧ e.refutes check_db1269d466ad_74.conduct = .yes) ∧
    (review check_db1269d466ad_74 e = .conflict ↔ eligible check_db1269d466ad_74 e ∧
      e.confirms check_db1269d466ad_74.conduct = .yes ∧ e.refutes check_db1269d466ad_74.conduct = .yes) :=
  outcomes check_db1269d466ad_74 e
example : tests check_db1269d466ad_74 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第三条（节选）　传统工艺美术保护和发展应当坚定文化自信、坚守工匠精神、坚持守正创新，弘扬社会主义核心价值观，服务人民美好生活。
应为事项正反记录核对
-/
def check_3a6dba065945_3 : Rule :=
  ⟨"传统工艺美术保护和发展", .duty, "坚定文化自信、坚守工匠精神、坚持守正创新，弘扬社会主义核心价值观，服务人民美好生活"⟩
theorem rule_3a6dba065945_3 (e : Evidence) :
    (review check_3a6dba065945_3 e = present check_3a6dba065945_3.mode ↔ eligible check_3a6dba065945_3 e ∧
      e.confirms check_3a6dba065945_3.conduct = .yes ∧ e.refutes check_3a6dba065945_3.conduct = .no) ∧
    (review check_3a6dba065945_3 e = absent check_3a6dba065945_3.mode ↔ eligible check_3a6dba065945_3 e ∧
      e.confirms check_3a6dba065945_3.conduct = .no ∧ e.refutes check_3a6dba065945_3.conduct = .yes) ∧
    (review check_3a6dba065945_3 e = .conflict ↔ eligible check_3a6dba065945_3 e ∧
      e.confirms check_3a6dba065945_3.conduct = .yes ∧ e.refutes check_3a6dba065945_3.conduct = .yes) :=
  outcomes check_3a6dba065945_3 e
example : tests check_3a6dba065945_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十三条（节选）　经依法批准，行政机关可以按照法定程序和要求集中行使其他行政机关的行政许可权。
可选事项正反记录核对
-/
def check_7f9882335c0b_23 : Rule :=
  ⟨"经依法批准，行政机关", .choice, "按照法定程序和要求集中行使其他行政机关的行政许可权"⟩
theorem rule_7f9882335c0b_23 (e : Evidence) :
    (review check_7f9882335c0b_23 e = present check_7f9882335c0b_23.mode ↔ eligible check_7f9882335c0b_23 e ∧
      e.confirms check_7f9882335c0b_23.conduct = .yes ∧ e.refutes check_7f9882335c0b_23.conduct = .no) ∧
    (review check_7f9882335c0b_23 e = absent check_7f9882335c0b_23.mode ↔ eligible check_7f9882335c0b_23 e ∧
      e.confirms check_7f9882335c0b_23.conduct = .no ∧ e.refutes check_7f9882335c0b_23.conduct = .yes) ∧
    (review check_7f9882335c0b_23 e = .conflict ↔ eligible check_7f9882335c0b_23 e ∧
      e.confirms check_7f9882335c0b_23.conduct = .yes ∧ e.refutes check_7f9882335c0b_23.conduct = .yes) :=
  outcomes check_7f9882335c0b_23 e
example : tests check_7f9882335c0b_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十一条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开。
应为事项正反记录核对
-/
def check_7f9882335c0b_41 : Rule :=
  ⟨"中介服务机构", .duty, "明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开"⟩
theorem rule_7f9882335c0b_41 (e : Evidence) :
    (review check_7f9882335c0b_41 e = present check_7f9882335c0b_41.mode ↔ eligible check_7f9882335c0b_41 e ∧
      e.confirms check_7f9882335c0b_41.conduct = .yes ∧ e.refutes check_7f9882335c0b_41.conduct = .no) ∧
    (review check_7f9882335c0b_41 e = absent check_7f9882335c0b_41.mode ↔ eligible check_7f9882335c0b_41 e ∧
      e.confirms check_7f9882335c0b_41.conduct = .no ∧ e.refutes check_7f9882335c0b_41.conduct = .yes) ∧
    (review check_7f9882335c0b_41 e = .conflict ↔ eligible check_7f9882335c0b_41 e ∧
      e.confirms check_7f9882335c0b_41.conduct = .yes ∧ e.refutes check_7f9882335c0b_41.conduct = .yes) :=
  outcomes check_7f9882335c0b_41 e
example : tests check_7f9882335c0b_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三条（节选）　国家机关应当尊重和保障公民、法人和其他组织的信访权利，畅通信访渠道，依法受理、规范办理信访事项，接受人民群众监督。
应为事项正反记录核对
-/
def check_b6b5b679d27a_3 : Rule :=
  ⟨"国家机关", .duty, "尊重和保障公民、法人和其他组织的信访权利，畅通信访渠道，依法受理、规范办理信访事项，接受人民群众监督"⟩
theorem rule_b6b5b679d27a_3 (e : Evidence) :
    (review check_b6b5b679d27a_3 e = present check_b6b5b679d27a_3.mode ↔ eligible check_b6b5b679d27a_3 e ∧
      e.confirms check_b6b5b679d27a_3.conduct = .yes ∧ e.refutes check_b6b5b679d27a_3.conduct = .no) ∧
    (review check_b6b5b679d27a_3 e = absent check_b6b5b679d27a_3.mode ↔ eligible check_b6b5b679d27a_3 e ∧
      e.confirms check_b6b5b679d27a_3.conduct = .no ∧ e.refutes check_b6b5b679d27a_3.conduct = .yes) ∧
    (review check_b6b5b679d27a_3 e = .conflict ↔ eligible check_b6b5b679d27a_3 e ∧
      e.confirms check_b6b5b679d27a_3.conduct = .yes ∧ e.refutes check_b6b5b679d27a_3.conduct = .yes) :=
  outcomes check_b6b5b679d27a_3 e
example : tests check_b6b5b679d27a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十三条（节选）　对生活不能自理、被弃留在接待场所的人，信访工作机构应当通知其所在单位、监护人或者所在地人民政府将其带回。
应为事项正反记录核对
-/
def check_b6b5b679d27a_63 : Rule :=
  ⟨"对生活不能自理、被弃留在接待场所的人，信访工作机构", .duty, "通知其所在单位、监护人或者所在地人民政府将其带回"⟩
theorem rule_b6b5b679d27a_63 (e : Evidence) :
    (review check_b6b5b679d27a_63 e = present check_b6b5b679d27a_63.mode ↔ eligible check_b6b5b679d27a_63 e ∧
      e.confirms check_b6b5b679d27a_63.conduct = .yes ∧ e.refutes check_b6b5b679d27a_63.conduct = .no) ∧
    (review check_b6b5b679d27a_63 e = absent check_b6b5b679d27a_63.mode ↔ eligible check_b6b5b679d27a_63 e ∧
      e.confirms check_b6b5b679d27a_63.conduct = .no ∧ e.refutes check_b6b5b679d27a_63.conduct = .yes) ∧
    (review check_b6b5b679d27a_63 e = .conflict ↔ eligible check_b6b5b679d27a_63 e ∧
      e.confirms check_b6b5b679d27a_63.conduct = .yes ∧ e.refutes check_b6b5b679d27a_63.conduct = .yes) :=
  outcomes check_b6b5b679d27a_63 e
example : tests check_b6b5b679d27a_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十九条（节选）　省交通运输主管部门应当在经营性收费公路的经营期满前六个月，对公路组织鉴定和验收。
应为事项正反记录核对
-/
def check_e1ae4f51926f_59 : Rule :=
  ⟨"省交通运输主管部门", .duty, "在经营性收费公路的经营期满前六个月，对公路组织鉴定和验收"⟩
theorem rule_e1ae4f51926f_59 (e : Evidence) :
    (review check_e1ae4f51926f_59 e = present check_e1ae4f51926f_59.mode ↔ eligible check_e1ae4f51926f_59 e ∧
      e.confirms check_e1ae4f51926f_59.conduct = .yes ∧ e.refutes check_e1ae4f51926f_59.conduct = .no) ∧
    (review check_e1ae4f51926f_59 e = absent check_e1ae4f51926f_59.mode ↔ eligible check_e1ae4f51926f_59 e ∧
      e.confirms check_e1ae4f51926f_59.conduct = .no ∧ e.refutes check_e1ae4f51926f_59.conduct = .yes) ∧
    (review check_e1ae4f51926f_59 e = .conflict ↔ eligible check_e1ae4f51926f_59 e ∧
      e.confirms check_e1ae4f51926f_59.conduct = .yes ∧ e.refutes check_e1ae4f51926f_59.conduct = .yes) :=
  outcomes check_e1ae4f51926f_59 e
example : tests check_e1ae4f51926f_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十六条（节选）　农村公路建设应当因地制宜，合理确定建设标准。
应为事项正反记录核对
-/
def check_d1053381eeca_16 : Rule :=
  ⟨"农村公路建设", .duty, "因地制宜，合理确定建设标准"⟩
theorem rule_d1053381eeca_16 (e : Evidence) :
    (review check_d1053381eeca_16 e = present check_d1053381eeca_16.mode ↔ eligible check_d1053381eeca_16 e ∧
      e.confirms check_d1053381eeca_16.conduct = .yes ∧ e.refutes check_d1053381eeca_16.conduct = .no) ∧
    (review check_d1053381eeca_16 e = absent check_d1053381eeca_16.mode ↔ eligible check_d1053381eeca_16 e ∧
      e.confirms check_d1053381eeca_16.conduct = .no ∧ e.refutes check_d1053381eeca_16.conduct = .yes) ∧
    (review check_d1053381eeca_16 e = .conflict ↔ eligible check_d1053381eeca_16 e ∧
      e.confirms check_d1053381eeca_16.conduct = .yes ∧ e.refutes check_d1053381eeca_16.conduct = .yes) :=
  outcomes check_d1053381eeca_16 e
example : tests check_d1053381eeca_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十三条（节选）　留用地的使用应当符合城乡规划和土地利用总体规划。
应为事项正反记录核对
-/
def check_59d375b99fa9_53 : Rule :=
  ⟨"留用地的使用", .duty, "符合城乡规划和土地利用总体规划"⟩
theorem rule_59d375b99fa9_53 (e : Evidence) :
    (review check_59d375b99fa9_53 e = present check_59d375b99fa9_53.mode ↔ eligible check_59d375b99fa9_53 e ∧
      e.confirms check_59d375b99fa9_53.conduct = .yes ∧ e.refutes check_59d375b99fa9_53.conduct = .no) ∧
    (review check_59d375b99fa9_53 e = absent check_59d375b99fa9_53.mode ↔ eligible check_59d375b99fa9_53 e ∧
      e.confirms check_59d375b99fa9_53.conduct = .no ∧ e.refutes check_59d375b99fa9_53.conduct = .yes) ∧
    (review check_59d375b99fa9_53 e = .conflict ↔ eligible check_59d375b99fa9_53 e ∧
      e.confirms check_59d375b99fa9_53.conduct = .yes ∧ e.refutes check_59d375b99fa9_53.conduct = .yes) :=
  outcomes check_59d375b99fa9_53 e
example : tests check_59d375b99fa9_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动江苏在高质量发展上走在前列。
应为事项正反记录核对
-/
def check_b6c8d2f959a6_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动江苏在高质量发展上走在前列"⟩
theorem rule_b6c8d2f959a6_4 (e : Evidence) :
    (review check_b6c8d2f959a6_4 e = present check_b6c8d2f959a6_4.mode ↔ eligible check_b6c8d2f959a6_4 e ∧
      e.confirms check_b6c8d2f959a6_4.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_4.conduct = .no) ∧
    (review check_b6c8d2f959a6_4 e = absent check_b6c8d2f959a6_4.mode ↔ eligible check_b6c8d2f959a6_4 e ∧
      e.confirms check_b6c8d2f959a6_4.conduct = .no ∧ e.refutes check_b6c8d2f959a6_4.conduct = .yes) ∧
    (review check_b6c8d2f959a6_4 e = .conflict ↔ eligible check_b6c8d2f959a6_4 e ∧
      e.confirms check_b6c8d2f959a6_4.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_4.conduct = .yes) :=
  outcomes check_b6c8d2f959a6_4 e
example : tests check_b6c8d2f959a6_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七条（节选）　立法应当从本省实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_b6c8d2f959a6_7 : Rule :=
  ⟨"立法", .duty, "从本省实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_b6c8d2f959a6_7 (e : Evidence) :
    (review check_b6c8d2f959a6_7 e = present check_b6c8d2f959a6_7.mode ↔ eligible check_b6c8d2f959a6_7 e ∧
      e.confirms check_b6c8d2f959a6_7.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_7.conduct = .no) ∧
    (review check_b6c8d2f959a6_7 e = absent check_b6c8d2f959a6_7.mode ↔ eligible check_b6c8d2f959a6_7 e ∧
      e.confirms check_b6c8d2f959a6_7.conduct = .no ∧ e.refutes check_b6c8d2f959a6_7.conduct = .yes) ∧
    (review check_b6c8d2f959a6_7 e = .conflict ↔ eligible check_b6c8d2f959a6_7 e ∧
      e.confirms check_b6c8d2f959a6_7.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_7.conduct = .yes) :=
  outcomes check_b6c8d2f959a6_7 e
example : tests check_b6c8d2f959a6_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_b6c8d2f959a6_8 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设"⟩
theorem rule_b6c8d2f959a6_8 (e : Evidence) :
    (review check_b6c8d2f959a6_8 e = present check_b6c8d2f959a6_8.mode ↔ eligible check_b6c8d2f959a6_8 e ∧
      e.confirms check_b6c8d2f959a6_8.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_8.conduct = .no) ∧
    (review check_b6c8d2f959a6_8 e = absent check_b6c8d2f959a6_8.mode ↔ eligible check_b6c8d2f959a6_8 e ∧
      e.confirms check_b6c8d2f959a6_8.conduct = .no ∧ e.refutes check_b6c8d2f959a6_8.conduct = .yes) ∧
    (review check_b6c8d2f959a6_8 e = .conflict ↔ eligible check_b6c8d2f959a6_8 e ∧
      e.confirms check_b6c8d2f959a6_8.conduct = .yes ∧ e.refutes check_b6c8d2f959a6_8.conduct = .yes) :=
  outcomes check_b6c8d2f959a6_8 e
example : tests check_b6c8d2f959a6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十四条（节选）　企业停产放长假人员、未达到法定退休年龄的离岗休养人员以及其他协商保留劳动关系的不在岗人员，同时与新的用人单位建立劳动关系从事全日制劳动的，应当将其与原用人单位保留劳动关系的情况告知新的用人单位。
应为事项正反记录核对
-/
def check_8878110c6bcf_14 : Rule :=
  ⟨"企业停产放长假人员、未达到法定退休年龄的离岗休养人员以及其他协商保留劳动关系的不在岗人员，同时与新的用人单位建立劳动关系从事全日制劳动的，", .duty, "将其与原用人单位保留劳动关系的情况告知新的用人单位"⟩
theorem rule_8878110c6bcf_14 (e : Evidence) :
    (review check_8878110c6bcf_14 e = present check_8878110c6bcf_14.mode ↔ eligible check_8878110c6bcf_14 e ∧
      e.confirms check_8878110c6bcf_14.conduct = .yes ∧ e.refutes check_8878110c6bcf_14.conduct = .no) ∧
    (review check_8878110c6bcf_14 e = absent check_8878110c6bcf_14.mode ↔ eligible check_8878110c6bcf_14 e ∧
      e.confirms check_8878110c6bcf_14.conduct = .no ∧ e.refutes check_8878110c6bcf_14.conduct = .yes) ∧
    (review check_8878110c6bcf_14 e = .conflict ↔ eligible check_8878110c6bcf_14 e ∧
      e.confirms check_8878110c6bcf_14.conduct = .yes ∧ e.refutes check_8878110c6bcf_14.conduct = .yes) :=
  outcomes check_8878110c6bcf_14 e
example : tests check_8878110c6bcf_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十八条（节选）　人民法院应当在鉴定人、参与鉴定的专家出庭作证期间提供必要的人身保护。
应为事项正反记录核对
-/
def check_140d761491b5_48 : Rule :=
  ⟨"人民法院", .duty, "在鉴定人、参与鉴定的专家出庭作证期间提供必要的人身保护"⟩
theorem rule_140d761491b5_48 (e : Evidence) :
    (review check_140d761491b5_48 e = present check_140d761491b5_48.mode ↔ eligible check_140d761491b5_48 e ∧
      e.confirms check_140d761491b5_48.conduct = .yes ∧ e.refutes check_140d761491b5_48.conduct = .no) ∧
    (review check_140d761491b5_48 e = absent check_140d761491b5_48.mode ↔ eligible check_140d761491b5_48 e ∧
      e.confirms check_140d761491b5_48.conduct = .no ∧ e.refutes check_140d761491b5_48.conduct = .yes) ∧
    (review check_140d761491b5_48 e = .conflict ↔ eligible check_140d761491b5_48 e ∧
      e.confirms check_140d761491b5_48.conduct = .yes ∧ e.refutes check_140d761491b5_48.conduct = .yes) :=
  outcomes check_140d761491b5_48 e
example : tests check_140d761491b5_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三十条（节选）　县级以上地方人民政府以及有关部门应当加强对发展规划以及专项规划、区域规划编制实施的监督检查。
应为事项正反记录核对
-/
def check_e55bd150b552_30 : Rule :=
  ⟨"县级以上地方人民政府以及有关部门", .duty, "加强对发展规划以及专项规划、区域规划编制实施的监督检查"⟩
theorem rule_e55bd150b552_30 (e : Evidence) :
    (review check_e55bd150b552_30 e = present check_e55bd150b552_30.mode ↔ eligible check_e55bd150b552_30 e ∧
      e.confirms check_e55bd150b552_30.conduct = .yes ∧ e.refutes check_e55bd150b552_30.conduct = .no) ∧
    (review check_e55bd150b552_30 e = absent check_e55bd150b552_30.mode ↔ eligible check_e55bd150b552_30 e ∧
      e.confirms check_e55bd150b552_30.conduct = .no ∧ e.refutes check_e55bd150b552_30.conduct = .yes) ∧
    (review check_e55bd150b552_30 e = .conflict ↔ eligible check_e55bd150b552_30 e ∧
      e.confirms check_e55bd150b552_30.conduct = .yes ∧ e.refutes check_e55bd150b552_30.conduct = .yes) :=
  outcomes check_e55bd150b552_30 e
example : tests check_e55bd150b552_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十一条（节选）　对具备海关监管条件的，可以申请设立保税工厂。
可选事项正反记录核对
-/
def check_84326c0042c0_31 : Rule :=
  ⟨"对具备海关监管条件的，", .choice, "申请设立保税工厂"⟩
theorem rule_84326c0042c0_31 (e : Evidence) :
    (review check_84326c0042c0_31 e = present check_84326c0042c0_31.mode ↔ eligible check_84326c0042c0_31 e ∧
      e.confirms check_84326c0042c0_31.conduct = .yes ∧ e.refutes check_84326c0042c0_31.conduct = .no) ∧
    (review check_84326c0042c0_31 e = absent check_84326c0042c0_31.mode ↔ eligible check_84326c0042c0_31 e ∧
      e.confirms check_84326c0042c0_31.conduct = .no ∧ e.refutes check_84326c0042c0_31.conduct = .yes) ∧
    (review check_84326c0042c0_31 e = .conflict ↔ eligible check_84326c0042c0_31 e ∧
      e.confirms check_84326c0042c0_31.conduct = .yes ∧ e.refutes check_84326c0042c0_31.conduct = .yes) :=
  outcomes check_84326c0042c0_31 e
example : tests check_84326c0042c0_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十九条（节选）　诉讼活动中对本条例第三条规定的司法鉴定业务范围内的事项有争议，需要司法鉴定的，委托人应当选择鉴定人和鉴定机构名册中的鉴定人和鉴定机构进行鉴定。
应为事项正反记录核对
-/
def check_8fa0cd95c18d_19 : Rule :=
  ⟨"诉讼活动中对本条例第三条规定的司法鉴定业务范围内的事项有争议，需要司法鉴定的，委托人", .duty, "选择鉴定人和鉴定机构名册中的鉴定人和鉴定机构进行鉴定"⟩
theorem rule_8fa0cd95c18d_19 (e : Evidence) :
    (review check_8fa0cd95c18d_19 e = present check_8fa0cd95c18d_19.mode ↔ eligible check_8fa0cd95c18d_19 e ∧
      e.confirms check_8fa0cd95c18d_19.conduct = .yes ∧ e.refutes check_8fa0cd95c18d_19.conduct = .no) ∧
    (review check_8fa0cd95c18d_19 e = absent check_8fa0cd95c18d_19.mode ↔ eligible check_8fa0cd95c18d_19 e ∧
      e.confirms check_8fa0cd95c18d_19.conduct = .no ∧ e.refutes check_8fa0cd95c18d_19.conduct = .yes) ∧
    (review check_8fa0cd95c18d_19 e = .conflict ↔ eligible check_8fa0cd95c18d_19 e ∧
      e.confirms check_8fa0cd95c18d_19.conduct = .yes ∧ e.refutes check_8fa0cd95c18d_19.conduct = .yes) :=
  outcomes check_8fa0cd95c18d_19 e
example : tests check_8fa0cd95c18d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第四十条（节选）　人大常委会受理公民、法人和其他组织对其任命的国家机关工作人员的检举和控告，交有关部门调查处理，有关部门应当将调查处理情况报告人大常委会。
应为事项正反记录核对
-/
def check_b945cfbd49e3_40 : Rule :=
  ⟨"人大常委会受理公民、法人和其他组织对其任命的国家机关工作人员的检举和控告，交有关部门调查处理，有关部门", .duty, "将调查处理情况报告人大常委会"⟩
theorem rule_b945cfbd49e3_40 (e : Evidence) :
    (review check_b945cfbd49e3_40 e = present check_b945cfbd49e3_40.mode ↔ eligible check_b945cfbd49e3_40 e ∧
      e.confirms check_b945cfbd49e3_40.conduct = .yes ∧ e.refutes check_b945cfbd49e3_40.conduct = .no) ∧
    (review check_b945cfbd49e3_40 e = absent check_b945cfbd49e3_40.mode ↔ eligible check_b945cfbd49e3_40 e ∧
      e.confirms check_b945cfbd49e3_40.conduct = .no ∧ e.refutes check_b945cfbd49e3_40.conduct = .yes) ∧
    (review check_b945cfbd49e3_40 e = .conflict ↔ eligible check_b945cfbd49e3_40 e ∧
      e.confirms check_b945cfbd49e3_40.conduct = .yes ∧ e.refutes check_b945cfbd49e3_40.conduct = .yes) :=
  outcomes check_b945cfbd49e3_40 e
example : tests check_b945cfbd49e3_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十二条（节选）　在选举日以前，选举委员会应当运用多种形式，向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_85a0262c198f_42 : Rule :=
  ⟨"在选举日以前，选举委员会", .duty, "运用多种形式，向选民介绍代表候选人的情况"⟩
theorem rule_85a0262c198f_42 (e : Evidence) :
    (review check_85a0262c198f_42 e = present check_85a0262c198f_42.mode ↔ eligible check_85a0262c198f_42 e ∧
      e.confirms check_85a0262c198f_42.conduct = .yes ∧ e.refutes check_85a0262c198f_42.conduct = .no) ∧
    (review check_85a0262c198f_42 e = absent check_85a0262c198f_42.mode ↔ eligible check_85a0262c198f_42 e ∧
      e.confirms check_85a0262c198f_42.conduct = .no ∧ e.refutes check_85a0262c198f_42.conduct = .yes) ∧
    (review check_85a0262c198f_42 e = .conflict ↔ eligible check_85a0262c198f_42 e ∧
      e.confirms check_85a0262c198f_42.conduct = .yes ∧ e.refutes check_85a0262c198f_42.conduct = .yes) :=
  outcomes check_85a0262c198f_42 e
example : tests check_85a0262c198f_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五十四条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_85a0262c198f_54 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_85a0262c198f_54 (e : Evidence) :
    (review check_85a0262c198f_54 e = present check_85a0262c198f_54.mode ↔ eligible check_85a0262c198f_54 e ∧
      e.confirms check_85a0262c198f_54.conduct = .yes ∧ e.refutes check_85a0262c198f_54.conduct = .no) ∧
    (review check_85a0262c198f_54 e = absent check_85a0262c198f_54.mode ↔ eligible check_85a0262c198f_54 e ∧
      e.confirms check_85a0262c198f_54.conduct = .no ∧ e.refutes check_85a0262c198f_54.conduct = .yes) ∧
    (review check_85a0262c198f_54 e = .conflict ↔ eligible check_85a0262c198f_54 e ∧
      e.confirms check_85a0262c198f_54.conduct = .yes ∧ e.refutes check_85a0262c198f_54.conduct = .yes) :=
  outcomes check_85a0262c198f_54 e
example : tests check_85a0262c198f_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，应当采取招标、拍卖、挂牌的方式出让。
应为事项正反记录核对
-/
def check_9ab3ca9b6267_50 : Rule :=
  ⟨"工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，", .duty, "采取招标、拍卖、挂牌的方式出让"⟩
theorem rule_9ab3ca9b6267_50 (e : Evidence) :
    (review check_9ab3ca9b6267_50 e = present check_9ab3ca9b6267_50.mode ↔ eligible check_9ab3ca9b6267_50 e ∧
      e.confirms check_9ab3ca9b6267_50.conduct = .yes ∧ e.refutes check_9ab3ca9b6267_50.conduct = .no) ∧
    (review check_9ab3ca9b6267_50 e = absent check_9ab3ca9b6267_50.mode ↔ eligible check_9ab3ca9b6267_50 e ∧
      e.confirms check_9ab3ca9b6267_50.conduct = .no ∧ e.refutes check_9ab3ca9b6267_50.conduct = .yes) ∧
    (review check_9ab3ca9b6267_50 e = .conflict ↔ eligible check_9ab3ca9b6267_50 e ∧
      e.confirms check_9ab3ca9b6267_50.conduct = .yes ∧ e.refutes check_9ab3ca9b6267_50.conduct = .yes) :=
  outcomes check_9ab3ca9b6267_50 e
example : tests check_9ab3ca9b6267_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第十五条（节选）　地名的使用应当标准、规范。
应为事项正反记录核对
-/
def check_fb58d434371f_15 : Rule :=
  ⟨"地名的使用", .duty, "标准、规范"⟩
theorem rule_fb58d434371f_15 (e : Evidence) :
    (review check_fb58d434371f_15 e = present check_fb58d434371f_15.mode ↔ eligible check_fb58d434371f_15 e ∧
      e.confirms check_fb58d434371f_15.conduct = .yes ∧ e.refutes check_fb58d434371f_15.conduct = .no) ∧
    (review check_fb58d434371f_15 e = absent check_fb58d434371f_15.mode ↔ eligible check_fb58d434371f_15 e ∧
      e.confirms check_fb58d434371f_15.conduct = .no ∧ e.refutes check_fb58d434371f_15.conduct = .yes) ∧
    (review check_fb58d434371f_15 e = .conflict ↔ eligible check_fb58d434371f_15 e ∧
      e.confirms check_fb58d434371f_15.conduct = .yes ∧ e.refutes check_fb58d434371f_15.conduct = .yes) :=
  outcomes check_fb58d434371f_15 e
example : tests check_fb58d434371f_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第三十条（节选）　供水单位应当分区域设置一定数量的指定消火栓，并设置显著标志。
应为事项正反记录核对
-/
def check_447d787a3cf1_30 : Rule :=
  ⟨"供水单位", .duty, "分区域设置一定数量的指定消火栓，并设置显著标志"⟩
theorem rule_447d787a3cf1_30 (e : Evidence) :
    (review check_447d787a3cf1_30 e = present check_447d787a3cf1_30.mode ↔ eligible check_447d787a3cf1_30 e ∧
      e.confirms check_447d787a3cf1_30.conduct = .yes ∧ e.refutes check_447d787a3cf1_30.conduct = .no) ∧
    (review check_447d787a3cf1_30 e = absent check_447d787a3cf1_30.mode ↔ eligible check_447d787a3cf1_30 e ∧
      e.confirms check_447d787a3cf1_30.conduct = .no ∧ e.refutes check_447d787a3cf1_30.conduct = .yes) ∧
    (review check_447d787a3cf1_30 e = .conflict ↔ eligible check_447d787a3cf1_30 e ∧
      e.confirms check_447d787a3cf1_30.conduct = .yes ∧ e.refutes check_447d787a3cf1_30.conduct = .yes) :=
  outcomes check_447d787a3cf1_30 e
example : tests check_447d787a3cf1_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十三条（节选）　户外广告设施应当按照相关专项规划和规定的要求、期限设置，保持安全、整洁、完好。
应为事项正反记录核对
-/
def check_1761c1f1f33c_23 : Rule :=
  ⟨"户外广告设施", .duty, "按照相关专项规划和规定的要求、期限设置，保持安全、整洁、完好"⟩
theorem rule_1761c1f1f33c_23 (e : Evidence) :
    (review check_1761c1f1f33c_23 e = present check_1761c1f1f33c_23.mode ↔ eligible check_1761c1f1f33c_23 e ∧
      e.confirms check_1761c1f1f33c_23.conduct = .yes ∧ e.refutes check_1761c1f1f33c_23.conduct = .no) ∧
    (review check_1761c1f1f33c_23 e = absent check_1761c1f1f33c_23.mode ↔ eligible check_1761c1f1f33c_23 e ∧
      e.confirms check_1761c1f1f33c_23.conduct = .no ∧ e.refutes check_1761c1f1f33c_23.conduct = .yes) ∧
    (review check_1761c1f1f33c_23 e = .conflict ↔ eligible check_1761c1f1f33c_23 e ∧
      e.confirms check_1761c1f1f33c_23.conduct = .yes ∧ e.refutes check_1761c1f1f33c_23.conduct = .yes) :=
  outcomes check_1761c1f1f33c_23 e
example : tests check_1761c1f1f33c_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十八条（节选）　配套建设的环境卫生设施应当经验收合格后交付使用。
应为事项正反记录核对
-/
def check_1761c1f1f33c_28 : Rule :=
  ⟨"配套建设的环境卫生设施", .duty, "经验收合格后交付使用"⟩
theorem rule_1761c1f1f33c_28 (e : Evidence) :
    (review check_1761c1f1f33c_28 e = present check_1761c1f1f33c_28.mode ↔ eligible check_1761c1f1f33c_28 e ∧
      e.confirms check_1761c1f1f33c_28.conduct = .yes ∧ e.refutes check_1761c1f1f33c_28.conduct = .no) ∧
    (review check_1761c1f1f33c_28 e = absent check_1761c1f1f33c_28.mode ↔ eligible check_1761c1f1f33c_28 e ∧
      e.confirms check_1761c1f1f33c_28.conduct = .no ∧ e.refutes check_1761c1f1f33c_28.conduct = .yes) ∧
    (review check_1761c1f1f33c_28 e = .conflict ↔ eligible check_1761c1f1f33c_28 e ∧
      e.confirms check_1761c1f1f33c_28.conduct = .yes ∧ e.refutes check_1761c1f1f33c_28.conduct = .yes) :=
  outcomes check_1761c1f1f33c_28 e
example : tests check_1761c1f1f33c_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第八条（节选）　城市绿地系统规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。
应为事项正反记录核对
-/
def check_bb839f39828d_8 : Rule :=
  ⟨"城市绿地系统规划", .duty, "安排与城市性质、规模和发展需要相适应的绿化用地面积"⟩
theorem rule_bb839f39828d_8 (e : Evidence) :
    (review check_bb839f39828d_8 e = present check_bb839f39828d_8.mode ↔ eligible check_bb839f39828d_8 e ∧
      e.confirms check_bb839f39828d_8.conduct = .yes ∧ e.refutes check_bb839f39828d_8.conduct = .no) ∧
    (review check_bb839f39828d_8 e = absent check_bb839f39828d_8.mode ↔ eligible check_bb839f39828d_8 e ∧
      e.confirms check_bb839f39828d_8.conduct = .no ∧ e.refutes check_bb839f39828d_8.conduct = .yes) ∧
    (review check_bb839f39828d_8 e = .conflict ↔ eligible check_bb839f39828d_8 e ∧
      e.confirms check_bb839f39828d_8.conduct = .yes ∧ e.refutes check_bb839f39828d_8.conduct = .yes) :=
  outcomes check_bb839f39828d_8 e
example : tests check_bb839f39828d_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十条（节选）　该幅土地原为农民集体所有的，应当交由原农村集体经济组织恢复耕种，重新划入基本农田保护区。
应为事项正反记录核对
-/
def check_34af40edb745_30 : Rule :=
  ⟨"该幅土地原为农民集体所有的，", .duty, "交由原农村集体经济组织恢复耕种，重新划入基本农田保护区"⟩
theorem rule_34af40edb745_30 (e : Evidence) :
    (review check_34af40edb745_30 e = present check_34af40edb745_30.mode ↔ eligible check_34af40edb745_30 e ∧
      e.confirms check_34af40edb745_30.conduct = .yes ∧ e.refutes check_34af40edb745_30.conduct = .no) ∧
    (review check_34af40edb745_30 e = absent check_34af40edb745_30.mode ↔ eligible check_34af40edb745_30 e ∧
      e.confirms check_34af40edb745_30.conduct = .no ∧ e.refutes check_34af40edb745_30.conduct = .yes) ∧
    (review check_34af40edb745_30 e = .conflict ↔ eligible check_34af40edb745_30 e ∧
      e.confirms check_34af40edb745_30.conduct = .yes ∧ e.refutes check_34af40edb745_30.conduct = .yes) :=
  outcomes check_34af40edb745_30 e
example : tests check_34af40edb745_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十八条（节选）　从事服装干洗和机动车维修等服务活动的经营者，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_30fd59594ff7_58 : Rule :=
  ⟨"从事服装干洗和机动车维修等服务活动的经营者，", .duty, "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_30fd59594ff7_58 (e : Evidence) :
    (review check_30fd59594ff7_58 e = present check_30fd59594ff7_58.mode ↔ eligible check_30fd59594ff7_58 e ∧
      e.confirms check_30fd59594ff7_58.conduct = .yes ∧ e.refutes check_30fd59594ff7_58.conduct = .no) ∧
    (review check_30fd59594ff7_58 e = absent check_30fd59594ff7_58.mode ↔ eligible check_30fd59594ff7_58 e ∧
      e.confirms check_30fd59594ff7_58.conduct = .no ∧ e.refutes check_30fd59594ff7_58.conduct = .yes) ∧
    (review check_30fd59594ff7_58 e = .conflict ↔ eligible check_30fd59594ff7_58 e ∧
      e.confirms check_30fd59594ff7_58.conduct = .yes ∧ e.refutes check_30fd59594ff7_58.conduct = .yes) :=
  outcomes check_30fd59594ff7_58 e
example : tests check_30fd59594ff7_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十六条（节选）　太湖流域县级以上地方人民政府应当将减量完成情况作为向本级人民代表大会常务委员会报告水污染防治工作的内容。
应为事项正反记录核对
-/
def check_f5c26ac4078e_46 : Rule :=
  ⟨"太湖流域县级以上地方人民政府", .duty, "将减量完成情况作为向本级人民代表大会常务委员会报告水污染防治工作的内容"⟩
theorem rule_f5c26ac4078e_46 (e : Evidence) :
    (review check_f5c26ac4078e_46 e = present check_f5c26ac4078e_46.mode ↔ eligible check_f5c26ac4078e_46 e ∧
      e.confirms check_f5c26ac4078e_46.conduct = .yes ∧ e.refutes check_f5c26ac4078e_46.conduct = .no) ∧
    (review check_f5c26ac4078e_46 e = absent check_f5c26ac4078e_46.mode ↔ eligible check_f5c26ac4078e_46 e ∧
      e.confirms check_f5c26ac4078e_46.conduct = .no ∧ e.refutes check_f5c26ac4078e_46.conduct = .yes) ∧
    (review check_f5c26ac4078e_46 e = .conflict ↔ eligible check_f5c26ac4078e_46 e ∧
      e.confirms check_f5c26ac4078e_46.conduct = .yes ∧ e.refutes check_f5c26ac4078e_46.conduct = .yes) :=
  outcomes check_f5c26ac4078e_46 e
example : tests check_f5c26ac4078e_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十条（节选）　担任宗教团体、宗教院校、宗教活动场所负责人的宗教教职人员以及其他人员，应当爱国爱教、遵纪守法、诚实守信、公道正派，具备必要的宗教学识、管理能力以及全国性宗教团体规定的其他条件。
应为事项正反记录核对
-/
def check_35d9f85b351c_30 : Rule :=
  ⟨"担任宗教团体、宗教院校、宗教活动场所负责人的宗教教职人员以及其他人员，", .duty, "爱国爱教、遵纪守法、诚实守信、公道正派，具备必要的宗教学识、管理能力以及全国性宗教团体规定的其他条件"⟩
theorem rule_35d9f85b351c_30 (e : Evidence) :
    (review check_35d9f85b351c_30 e = present check_35d9f85b351c_30.mode ↔ eligible check_35d9f85b351c_30 e ∧
      e.confirms check_35d9f85b351c_30.conduct = .yes ∧ e.refutes check_35d9f85b351c_30.conduct = .no) ∧
    (review check_35d9f85b351c_30 e = absent check_35d9f85b351c_30.mode ↔ eligible check_35d9f85b351c_30 e ∧
      e.confirms check_35d9f85b351c_30.conduct = .no ∧ e.refutes check_35d9f85b351c_30.conduct = .yes) ∧
    (review check_35d9f85b351c_30 e = .conflict ↔ eligible check_35d9f85b351c_30 e ∧
      e.confirms check_35d9f85b351c_30.conduct = .yes ∧ e.refutes check_35d9f85b351c_30.conduct = .yes) :=
  outcomes check_35d9f85b351c_30 e
example : tests check_35d9f85b351c_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十二条（节选）　外国人集体进行宗教活动应当在宗教事务部门认可的经依法登记的寺观教堂举行，或者在由省宗教事务部门指定的外国人集体宗教活动临时地点举行。
应为事项正反记录核对
-/
def check_35d9f85b351c_52 : Rule :=
  ⟨"外国人集体进行宗教活动", .duty, "在宗教事务部门认可的经依法登记的寺观教堂举行，或者在由省宗教事务部门指定的外国人集体宗教活动临时地点举行"⟩
theorem rule_35d9f85b351c_52 (e : Evidence) :
    (review check_35d9f85b351c_52 e = present check_35d9f85b351c_52.mode ↔ eligible check_35d9f85b351c_52 e ∧
      e.confirms check_35d9f85b351c_52.conduct = .yes ∧ e.refutes check_35d9f85b351c_52.conduct = .no) ∧
    (review check_35d9f85b351c_52 e = absent check_35d9f85b351c_52.mode ↔ eligible check_35d9f85b351c_52 e ∧
      e.confirms check_35d9f85b351c_52.conduct = .no ∧ e.refutes check_35d9f85b351c_52.conduct = .yes) ∧
    (review check_35d9f85b351c_52 e = .conflict ↔ eligible check_35d9f85b351c_52 e ∧
      e.confirms check_35d9f85b351c_52.conduct = .yes ∧ e.refutes check_35d9f85b351c_52.conduct = .yes) :=
  outcomes check_35d9f85b351c_52 e
example : tests check_35d9f85b351c_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十条（节选）　县级人民政府委托民办学校承担义务教育任务的，应当根据其接收学生的数量和当地的生均教育经费标准，拨付相应的经费。
应为事项正反记录核对
-/
def check_d8eb20f487d2_40 : Rule :=
  ⟨"县级人民政府委托民办学校承担义务教育任务的，", .duty, "根据其接收学生的数量和当地的生均教育经费标准，拨付相应的经费"⟩
theorem rule_d8eb20f487d2_40 (e : Evidence) :
    (review check_d8eb20f487d2_40 e = present check_d8eb20f487d2_40.mode ↔ eligible check_d8eb20f487d2_40 e ∧
      e.confirms check_d8eb20f487d2_40.conduct = .yes ∧ e.refutes check_d8eb20f487d2_40.conduct = .no) ∧
    (review check_d8eb20f487d2_40 e = absent check_d8eb20f487d2_40.mode ↔ eligible check_d8eb20f487d2_40 e ∧
      e.confirms check_d8eb20f487d2_40.conduct = .no ∧ e.refutes check_d8eb20f487d2_40.conduct = .yes) ∧
    (review check_d8eb20f487d2_40 e = .conflict ↔ eligible check_d8eb20f487d2_40 e ∧
      e.confirms check_d8eb20f487d2_40.conduct = .yes ∧ e.refutes check_d8eb20f487d2_40.conduct = .yes) :=
  outcomes check_d8eb20f487d2_40 e
example : tests check_d8eb20f487d2_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第九条（节选）　地方各级人民政府对归侨、侨眷投资兴办的高新技术企业，以及为安置贫困归侨、侨眷兴办的企业，应当在同等条件下给予优先扶持和帮助。
应为事项正反记录核对
-/
def check_1b8f62231854_9 : Rule :=
  ⟨"地方各级人民政府对归侨、侨眷投资兴办的高新技术企业，以及为安置贫困归侨、侨眷兴办的企业，", .duty, "在同等条件下给予优先扶持和帮助"⟩
theorem rule_1b8f62231854_9 (e : Evidence) :
    (review check_1b8f62231854_9 e = present check_1b8f62231854_9.mode ↔ eligible check_1b8f62231854_9 e ∧
      e.confirms check_1b8f62231854_9.conduct = .yes ∧ e.refutes check_1b8f62231854_9.conduct = .no) ∧
    (review check_1b8f62231854_9 e = absent check_1b8f62231854_9.mode ↔ eligible check_1b8f62231854_9 e ∧
      e.confirms check_1b8f62231854_9.conduct = .no ∧ e.refutes check_1b8f62231854_9.conduct = .yes) ∧
    (review check_1b8f62231854_9 e = .conflict ↔ eligible check_1b8f62231854_9 e ∧
      e.confirms check_1b8f62231854_9.conduct = .yes ∧ e.refutes check_1b8f62231854_9.conduct = .yes) :=
  outcomes check_1b8f62231854_9 e
example : tests check_1b8f62231854_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十四条（节选）　命令解散后，参加集会、游行、示威的人员应当在规定时间内有秩序地离开现场。
应为事项正反记录核对
-/
def check_222e627e9f62_24 : Rule :=
  ⟨"命令解散后，参加集会、游行、示威的人员", .duty, "在规定时间内有秩序地离开现场"⟩
theorem rule_222e627e9f62_24 (e : Evidence) :
    (review check_222e627e9f62_24 e = present check_222e627e9f62_24.mode ↔ eligible check_222e627e9f62_24 e ∧
      e.confirms check_222e627e9f62_24.conduct = .yes ∧ e.refutes check_222e627e9f62_24.conduct = .no) ∧
    (review check_222e627e9f62_24 e = absent check_222e627e9f62_24.mode ↔ eligible check_222e627e9f62_24 e ∧
      e.confirms check_222e627e9f62_24.conduct = .no ∧ e.refutes check_222e627e9f62_24.conduct = .yes) ∧
    (review check_222e627e9f62_24 e = .conflict ↔ eligible check_222e627e9f62_24 e ∧
      e.confirms check_222e627e9f62_24.conduct = .yes ∧ e.refutes check_222e627e9f62_24.conduct = .yes) :=
  outcomes check_222e627e9f62_24 e
example : tests check_222e627e9f62_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第十三条（节选）　具体补偿办法可以在土地经营权流转合同中约定或者由双方协商确定。
可选事项正反记录核对
-/
def check_6974c5038d16_13 : Rule :=
  ⟨"具体补偿办法", .choice, "在土地经营权流转合同中约定或者由双方协商确定"⟩
theorem rule_6974c5038d16_13 (e : Evidence) :
    (review check_6974c5038d16_13 e = present check_6974c5038d16_13.mode ↔ eligible check_6974c5038d16_13 e ∧
      e.confirms check_6974c5038d16_13.conduct = .yes ∧ e.refutes check_6974c5038d16_13.conduct = .no) ∧
    (review check_6974c5038d16_13 e = absent check_6974c5038d16_13.mode ↔ eligible check_6974c5038d16_13 e ∧
      e.confirms check_6974c5038d16_13.conduct = .no ∧ e.refutes check_6974c5038d16_13.conduct = .yes) ∧
    (review check_6974c5038d16_13 e = .conflict ↔ eligible check_6974c5038d16_13 e ∧
      e.confirms check_6974c5038d16_13.conduct = .yes ∧ e.refutes check_6974c5038d16_13.conduct = .yes) :=
  outcomes check_6974c5038d16_13 e
example : tests check_6974c5038d16_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十条（节选）　父母或者其他监护人应当针对未成年人不同年龄段的身心发展规律和特点，适时开展理想信念、爱国主义、社会责任，道德修养、行为规范、文明礼仪，生命安全、身心健康、生活技能等方面的教育，引导未成年人养成优良品德、健全人格、劳动精神和良好行为习惯。
应为事项正反记录核对
-/
def check_fe8beeab724c_10 : Rule :=
  ⟨"父母或者其他监护人", .duty, "针对未成年人不同年龄段的身心发展规律和特点，适时开展理想信念、爱国主义、社会责任，道德修养、行为规范、文明礼仪，生命安全、身心健康、生活技能等方面的教育，引导未成年人养成优良品德、健全人格、劳动精神和良好行为习惯"⟩
theorem rule_fe8beeab724c_10 (e : Evidence) :
    (review check_fe8beeab724c_10 e = present check_fe8beeab724c_10.mode ↔ eligible check_fe8beeab724c_10 e ∧
      e.confirms check_fe8beeab724c_10.conduct = .yes ∧ e.refutes check_fe8beeab724c_10.conduct = .no) ∧
    (review check_fe8beeab724c_10 e = absent check_fe8beeab724c_10.mode ↔ eligible check_fe8beeab724c_10 e ∧
      e.confirms check_fe8beeab724c_10.conduct = .no ∧ e.refutes check_fe8beeab724c_10.conduct = .yes) ∧
    (review check_fe8beeab724c_10 e = .conflict ↔ eligible check_fe8beeab724c_10 e ∧
      e.confirms check_fe8beeab724c_10.conduct = .yes ∧ e.refutes check_fe8beeab724c_10.conduct = .yes) :=
  outcomes check_fe8beeab724c_10 e
example : tests check_fe8beeab724c_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十四条（节选）　用人单位招用人员，应当依法对少数民族劳动者给予适当照顾。
应为事项正反记录核对
-/
def check_496d2491ef89_44 : Rule :=
  ⟨"用人单位招用人员，", .duty, "依法对少数民族劳动者给予适当照顾"⟩
theorem rule_496d2491ef89_44 (e : Evidence) :
    (review check_496d2491ef89_44 e = present check_496d2491ef89_44.mode ↔ eligible check_496d2491ef89_44 e ∧
      e.confirms check_496d2491ef89_44.conduct = .yes ∧ e.refutes check_496d2491ef89_44.conduct = .no) ∧
    (review check_496d2491ef89_44 e = absent check_496d2491ef89_44.mode ↔ eligible check_496d2491ef89_44 e ∧
      e.confirms check_496d2491ef89_44.conduct = .no ∧ e.refutes check_496d2491ef89_44.conduct = .yes) ∧
    (review check_496d2491ef89_44 e = .conflict ↔ eligible check_496d2491ef89_44 e ∧
      e.confirms check_496d2491ef89_44.conduct = .yes ∧ e.refutes check_496d2491ef89_44.conduct = .yes) :=
  outcomes check_496d2491ef89_44 e
example : tests check_496d2491ef89_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十五条（节选）　工会应当对接受劳务派遣的用工单位遵守劳动法律法规、保障劳务派遣人员合法权益的情况进行监督。
应为事项正反记录核对
-/
def check_9ceba6c05c3d_15 : Rule :=
  ⟨"工会", .duty, "对接受劳务派遣的用工单位遵守劳动法律法规、保障劳务派遣人员合法权益的情况进行监督"⟩
theorem rule_9ceba6c05c3d_15 (e : Evidence) :
    (review check_9ceba6c05c3d_15 e = present check_9ceba6c05c3d_15.mode ↔ eligible check_9ceba6c05c3d_15 e ∧
      e.confirms check_9ceba6c05c3d_15.conduct = .yes ∧ e.refutes check_9ceba6c05c3d_15.conduct = .no) ∧
    (review check_9ceba6c05c3d_15 e = absent check_9ceba6c05c3d_15.mode ↔ eligible check_9ceba6c05c3d_15 e ∧
      e.confirms check_9ceba6c05c3d_15.conduct = .no ∧ e.refutes check_9ceba6c05c3d_15.conduct = .yes) ∧
    (review check_9ceba6c05c3d_15 e = .conflict ↔ eligible check_9ceba6c05c3d_15 e ∧
      e.confirms check_9ceba6c05c3d_15.conduct = .yes ∧ e.refutes check_9ceba6c05c3d_15.conduct = .yes) :=
  outcomes check_9ceba6c05c3d_15 e
example : tests check_9ceba6c05c3d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第十二条（节选）　劳动者提供了正常劳动，用人单位应当按照劳动合同约定的工资标准支付劳动者工资。
应为事项正反记录核对
-/
def check_3a48a7636af6_12 : Rule :=
  ⟨"劳动者提供了正常劳动，用人单位", .duty, "按照劳动合同约定的工资标准支付劳动者工资"⟩
theorem rule_3a48a7636af6_12 (e : Evidence) :
    (review check_3a48a7636af6_12 e = present check_3a48a7636af6_12.mode ↔ eligible check_3a48a7636af6_12 e ∧
      e.confirms check_3a48a7636af6_12.conduct = .yes ∧ e.refutes check_3a48a7636af6_12.conduct = .no) ∧
    (review check_3a48a7636af6_12 e = absent check_3a48a7636af6_12.mode ↔ eligible check_3a48a7636af6_12 e ∧
      e.confirms check_3a48a7636af6_12.conduct = .no ∧ e.refutes check_3a48a7636af6_12.conduct = .yes) ∧
    (review check_3a48a7636af6_12 e = .conflict ↔ eligible check_3a48a7636af6_12 e ∧
      e.confirms check_3a48a7636af6_12.conduct = .yes ∧ e.refutes check_3a48a7636af6_12.conduct = .yes) :=
  outcomes check_3a48a7636af6_12 e
example : tests check_3a48a7636af6_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十一条（节选）　国有资金投资或者国家融资的建设项目、服务项目以及政府采购项目的招标人，应当限制已实施工资支付重点监察，且经人力资源社会保障行政部门认定属于恶意拖欠劳动者工资的用人单位投标。
应为事项正反记录核对
-/
def check_3a48a7636af6_41 : Rule :=
  ⟨"国有资金投资或者国家融资的建设项目、服务项目以及政府采购项目的招标人，", .duty, "限制已实施工资支付重点监察，且经人力资源社会保障行政部门认定属于恶意拖欠劳动者工资的用人单位投标"⟩
theorem rule_3a48a7636af6_41 (e : Evidence) :
    (review check_3a48a7636af6_41 e = present check_3a48a7636af6_41.mode ↔ eligible check_3a48a7636af6_41 e ∧
      e.confirms check_3a48a7636af6_41.conduct = .yes ∧ e.refutes check_3a48a7636af6_41.conduct = .no) ∧
    (review check_3a48a7636af6_41 e = absent check_3a48a7636af6_41.mode ↔ eligible check_3a48a7636af6_41 e ∧
      e.confirms check_3a48a7636af6_41.conduct = .no ∧ e.refutes check_3a48a7636af6_41.conduct = .yes) ∧
    (review check_3a48a7636af6_41 e = .conflict ↔ eligible check_3a48a7636af6_41 e ∧
      e.confirms check_3a48a7636af6_41.conduct = .yes ∧ e.refutes check_3a48a7636af6_41.conduct = .yes) :=
  outcomes check_3a48a7636af6_41 e
example : tests check_3a48a7636af6_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五十条（节选）　用人单位拒绝提供或者在规定时间内不能提供有关工资支付凭证等证据材料的，人力资源社会保障行政部门、劳动人事争议仲裁委员会和人民法院可以按照劳动者提供的工资数额及其他有关证据直接作出认定。
可选事项正反记录核对
-/
def check_3a48a7636af6_50 : Rule :=
  ⟨"用人单位拒绝提供或者在规定时间内不能提供有关工资支付凭证等证据材料的，人力资源社会保障行政部门、劳动人事争议仲裁委员会和人民法院", .choice, "按照劳动者提供的工资数额及其他有关证据直接作出认定"⟩
theorem rule_3a48a7636af6_50 (e : Evidence) :
    (review check_3a48a7636af6_50 e = present check_3a48a7636af6_50.mode ↔ eligible check_3a48a7636af6_50 e ∧
      e.confirms check_3a48a7636af6_50.conduct = .yes ∧ e.refutes check_3a48a7636af6_50.conduct = .no) ∧
    (review check_3a48a7636af6_50 e = absent check_3a48a7636af6_50.mode ↔ eligible check_3a48a7636af6_50 e ∧
      e.confirms check_3a48a7636af6_50.conduct = .no ∧ e.refutes check_3a48a7636af6_50.conduct = .yes) ∧
    (review check_3a48a7636af6_50 e = .conflict ↔ eligible check_3a48a7636af6_50 e ∧
      e.confirms check_3a48a7636af6_50.conduct = .yes ∧ e.refutes check_3a48a7636af6_50.conduct = .yes) :=
  outcomes check_3a48a7636af6_50 e
example : tests check_3a48a7636af6_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第二条（节选）　常务委员会应当根据年度工作计划，结合街道实际情况，对人大街道工委的工作作出统筹安排。
应为事项正反记录核对
-/
def check_123c48696ff8_2 : Rule :=
  ⟨"常务委员会", .duty, "根据年度工作计划，结合街道实际情况，对人大街道工委的工作作出统筹安排"⟩
theorem rule_123c48696ff8_2 (e : Evidence) :
    (review check_123c48696ff8_2 e = present check_123c48696ff8_2.mode ↔ eligible check_123c48696ff8_2 e ∧
      e.confirms check_123c48696ff8_2.conduct = .yes ∧ e.refutes check_123c48696ff8_2.conduct = .no) ∧
    (review check_123c48696ff8_2 e = absent check_123c48696ff8_2.mode ↔ eligible check_123c48696ff8_2 e ∧
      e.confirms check_123c48696ff8_2.conduct = .no ∧ e.refutes check_123c48696ff8_2.conduct = .yes) ∧
    (review check_123c48696ff8_2 e = .conflict ↔ eligible check_123c48696ff8_2 e ∧
      e.confirms check_123c48696ff8_2.conduct = .yes ∧ e.refutes check_123c48696ff8_2.conduct = .yes) :=
  outcomes check_123c48696ff8_2 e
example : tests check_123c48696ff8_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十一条（节选）　广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位不得播放非法制作的广播电视节目或者未取得发行许可的电影、电视剧、动画片等。
禁止事项正反记录核对
-/
def check_5d84512d94fc_31 : Rule :=
  ⟨"广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位", .ban, "播放非法制作的广播电视节目或者未取得发行许可的电影、电视剧、动画片等"⟩
theorem rule_5d84512d94fc_31 (e : Evidence) :
    (review check_5d84512d94fc_31 e = present check_5d84512d94fc_31.mode ↔ eligible check_5d84512d94fc_31 e ∧
      e.confirms check_5d84512d94fc_31.conduct = .yes ∧ e.refutes check_5d84512d94fc_31.conduct = .no) ∧
    (review check_5d84512d94fc_31 e = absent check_5d84512d94fc_31.mode ↔ eligible check_5d84512d94fc_31 e ∧
      e.confirms check_5d84512d94fc_31.conduct = .no ∧ e.refutes check_5d84512d94fc_31.conduct = .yes) ∧
    (review check_5d84512d94fc_31 e = .conflict ↔ eligible check_5d84512d94fc_31 e ∧
      e.confirms check_5d84512d94fc_31.conduct = .yes ∧ e.refutes check_5d84512d94fc_31.conduct = .yes) :=
  outcomes check_5d84512d94fc_31 e
example : tests check_5d84512d94fc_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十一条（节选）　发包人将设计业务分别发包给几个设计承包人的，必须选定一个设计承包人作为主承包人，负责整个工程项目设计的总体协调。
应为事项正反记录核对
-/
def check_1c8035c2d78a_11 : Rule :=
  ⟨"发包人将设计业务分别发包给几个设计承包人的，", .duty, "选定一个设计承包人作为主承包人，负责整个工程项目设计的总体协调"⟩
theorem rule_1c8035c2d78a_11 (e : Evidence) :
    (review check_1c8035c2d78a_11 e = present check_1c8035c2d78a_11.mode ↔ eligible check_1c8035c2d78a_11 e ∧
      e.confirms check_1c8035c2d78a_11.conduct = .yes ∧ e.refutes check_1c8035c2d78a_11.conduct = .no) ∧
    (review check_1c8035c2d78a_11 e = absent check_1c8035c2d78a_11.mode ↔ eligible check_1c8035c2d78a_11 e ∧
      e.confirms check_1c8035c2d78a_11.conduct = .no ∧ e.refutes check_1c8035c2d78a_11.conduct = .yes) ∧
    (review check_1c8035c2d78a_11 e = .conflict ↔ eligible check_1c8035c2d78a_11 e ∧
      e.confirms check_1c8035c2d78a_11.conduct = .yes ∧ e.refutes check_1c8035c2d78a_11.conduct = .yes) :=
  outcomes check_1c8035c2d78a_11 e
example : tests check_1c8035c2d78a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十五条（节选）　经与非国有不可移动文物的所有人协商一致，县级以上地方人民政府可以置换或者购买该不可移动文物。
可选事项正反记录核对
-/
def check_42e7901bd425_15 : Rule :=
  ⟨"经与非国有不可移动文物的所有人协商一致，县级以上地方人民政府", .choice, "置换或者购买该不可移动文物"⟩
theorem rule_42e7901bd425_15 (e : Evidence) :
    (review check_42e7901bd425_15 e = present check_42e7901bd425_15.mode ↔ eligible check_42e7901bd425_15 e ∧
      e.confirms check_42e7901bd425_15.conduct = .yes ∧ e.refutes check_42e7901bd425_15.conduct = .no) ∧
    (review check_42e7901bd425_15 e = absent check_42e7901bd425_15.mode ↔ eligible check_42e7901bd425_15 e ∧
      e.confirms check_42e7901bd425_15.conduct = .no ∧ e.refutes check_42e7901bd425_15.conduct = .yes) ∧
    (review check_42e7901bd425_15 e = .conflict ↔ eligible check_42e7901bd425_15 e ∧
      e.confirms check_42e7901bd425_15.conduct = .yes ∧ e.refutes check_42e7901bd425_15.conduct = .yes) :=
  outcomes check_42e7901bd425_15 e
example : tests check_42e7901bd425_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十一条（节选）　文物销售单位应当取得省文物行政部门或者其委托的设区的市文物行政部门颁发的文物销售许可证。
应为事项正反记录核对
-/
def check_42e7901bd425_31 : Rule :=
  ⟨"文物销售单位", .duty, "取得省文物行政部门或者其委托的设区的市文物行政部门颁发的文物销售许可证"⟩
theorem rule_42e7901bd425_31 (e : Evidence) :
    (review check_42e7901bd425_31 e = present check_42e7901bd425_31.mode ↔ eligible check_42e7901bd425_31 e ∧
      e.confirms check_42e7901bd425_31.conduct = .yes ∧ e.refutes check_42e7901bd425_31.conduct = .no) ∧
    (review check_42e7901bd425_31 e = absent check_42e7901bd425_31.mode ↔ eligible check_42e7901bd425_31 e ∧
      e.confirms check_42e7901bd425_31.conduct = .no ∧ e.refutes check_42e7901bd425_31.conduct = .yes) ∧
    (review check_42e7901bd425_31 e = .conflict ↔ eligible check_42e7901bd425_31 e ∧
      e.confirms check_42e7901bd425_31.conduct = .yes ∧ e.refutes check_42e7901bd425_31.conduct = .yes) :=
  outcomes check_42e7901bd425_31 e
example : tests check_42e7901bd425_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十二条（节选）　旅行社临时聘用导游、领队为旅游者提供服务的，应当与导游、领队订立临时聘用合同，约定双方的权利义务，并及时支付包价旅游服务合同中载明的服务费用。
应为事项正反记录核对
-/
def check_744ed1c0d3b9_42 : Rule :=
  ⟨"旅行社临时聘用导游、领队为旅游者提供服务的，", .duty, "与导游、领队订立临时聘用合同，约定双方的权利义务，并及时支付包价旅游服务合同中载明的服务费用"⟩
theorem rule_744ed1c0d3b9_42 (e : Evidence) :
    (review check_744ed1c0d3b9_42 e = present check_744ed1c0d3b9_42.mode ↔ eligible check_744ed1c0d3b9_42 e ∧
      e.confirms check_744ed1c0d3b9_42.conduct = .yes ∧ e.refutes check_744ed1c0d3b9_42.conduct = .no) ∧
    (review check_744ed1c0d3b9_42 e = absent check_744ed1c0d3b9_42.mode ↔ eligible check_744ed1c0d3b9_42 e ∧
      e.confirms check_744ed1c0d3b9_42.conduct = .no ∧ e.refutes check_744ed1c0d3b9_42.conduct = .yes) ∧
    (review check_744ed1c0d3b9_42 e = .conflict ↔ eligible check_744ed1c0d3b9_42 e ∧
      e.confirms check_744ed1c0d3b9_42.conduct = .yes ∧ e.refutes check_744ed1c0d3b9_42.conduct = .yes) :=
  outcomes check_744ed1c0d3b9_42 e
example : tests check_744ed1c0d3b9_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第八条（节选）　相互之间有近亲属关系的村民，不得同时担任村民选举委员会成员。
禁止事项正反记录核对
-/
def check_64d5cea611c1_8 : Rule :=
  ⟨"相互之间有近亲属关系的村民，", .ban, "同时担任村民选举委员会成员"⟩
theorem rule_64d5cea611c1_8 (e : Evidence) :
    (review check_64d5cea611c1_8 e = present check_64d5cea611c1_8.mode ↔ eligible check_64d5cea611c1_8 e ∧
      e.confirms check_64d5cea611c1_8.conduct = .yes ∧ e.refutes check_64d5cea611c1_8.conduct = .no) ∧
    (review check_64d5cea611c1_8 e = absent check_64d5cea611c1_8.mode ↔ eligible check_64d5cea611c1_8 e ∧
      e.confirms check_64d5cea611c1_8.conduct = .no ∧ e.refutes check_64d5cea611c1_8.conduct = .yes) ∧
    (review check_64d5cea611c1_8 e = .conflict ↔ eligible check_64d5cea611c1_8 e ∧
      e.confirms check_64d5cea611c1_8.conduct = .yes ∧ e.refutes check_64d5cea611c1_8.conduct = .yes) :=
  outcomes check_64d5cea611c1_8 e
example : tests check_64d5cea611c1_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十九条（节选）　各单位应当按照有关规定的要求，向档案馆报送各种地方政策、法规汇编，年鉴，志书，大事记等反映地方特色的出版物。
应为事项正反记录核对
-/
def check_65364a9ef3d4_19 : Rule :=
  ⟨"各单位", .duty, "按照有关规定的要求，向档案馆报送各种地方政策、法规汇编，年鉴，志书，大事记等反映地方特色的出版物"⟩
theorem rule_65364a9ef3d4_19 (e : Evidence) :
    (review check_65364a9ef3d4_19 e = present check_65364a9ef3d4_19.mode ↔ eligible check_65364a9ef3d4_19 e ∧
      e.confirms check_65364a9ef3d4_19.conduct = .yes ∧ e.refutes check_65364a9ef3d4_19.conduct = .no) ∧
    (review check_65364a9ef3d4_19 e = absent check_65364a9ef3d4_19.mode ↔ eligible check_65364a9ef3d4_19 e ∧
      e.confirms check_65364a9ef3d4_19.conduct = .no ∧ e.refutes check_65364a9ef3d4_19.conduct = .yes) ∧
    (review check_65364a9ef3d4_19 e = .conflict ↔ eligible check_65364a9ef3d4_19 e ∧
      e.confirms check_65364a9ef3d4_19.conduct = .yes ∧ e.refutes check_65364a9ef3d4_19.conduct = .yes) :=
  outcomes check_65364a9ef3d4_19 e
example : tests check_65364a9ef3d4_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十五条（节选）　知识产权部门应当会同有关部门为民营经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助以及海外知识产权纠纷应对指导和风险预警等服务。
应为事项正反记录核对
-/
def check_4db926376db4_45 : Rule :=
  ⟨"知识产权部门", .duty, "会同有关部门为民营经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助以及海外知识产权纠纷应对指导和风险预警等服务"⟩
theorem rule_4db926376db4_45 (e : Evidence) :
    (review check_4db926376db4_45 e = present check_4db926376db4_45.mode ↔ eligible check_4db926376db4_45 e ∧
      e.confirms check_4db926376db4_45.conduct = .yes ∧ e.refutes check_4db926376db4_45.conduct = .no) ∧
    (review check_4db926376db4_45 e = absent check_4db926376db4_45.mode ↔ eligible check_4db926376db4_45 e ∧
      e.confirms check_4db926376db4_45.conduct = .no ∧ e.refutes check_4db926376db4_45.conduct = .yes) ∧
    (review check_4db926376db4_45 e = .conflict ↔ eligible check_4db926376db4_45 e ∧
      e.confirms check_4db926376db4_45.conduct = .yes ∧ e.refutes check_4db926376db4_45.conduct = .yes) :=
  outcomes check_4db926376db4_45 e
example : tests check_4db926376db4_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第十八条（节选）　从事气候可行性论证的机构，应当对所论证项目的气候适应性、气候资源影响做出科学评价，提出预防或者减轻不良影响的对策和措施，并对气候可行性论证报告的真实性、准确性负责。
应为事项正反记录核对
-/
def check_e79c9ce463b2_18 : Rule :=
  ⟨"从事气候可行性论证的机构，", .duty, "对所论证项目的气候适应性、气候资源影响做出科学评价，提出预防或者减轻不良影响的对策和措施，并对气候可行性论证报告的真实性、准确性负责"⟩
theorem rule_e79c9ce463b2_18 (e : Evidence) :
    (review check_e79c9ce463b2_18 e = present check_e79c9ce463b2_18.mode ↔ eligible check_e79c9ce463b2_18 e ∧
      e.confirms check_e79c9ce463b2_18.conduct = .yes ∧ e.refutes check_e79c9ce463b2_18.conduct = .no) ∧
    (review check_e79c9ce463b2_18 e = absent check_e79c9ce463b2_18.mode ↔ eligible check_e79c9ce463b2_18 e ∧
      e.confirms check_e79c9ce463b2_18.conduct = .no ∧ e.refutes check_e79c9ce463b2_18.conduct = .yes) ∧
    (review check_e79c9ce463b2_18 e = .conflict ↔ eligible check_e79c9ce463b2_18 e ∧
      e.confirms check_e79c9ce463b2_18.conduct = .yes ∧ e.refutes check_e79c9ce463b2_18.conduct = .yes) :=
  outcomes check_e79c9ce463b2_18 e
example : tests check_e79c9ce463b2_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十八条（节选）　城市规划和建设应当利用大气风力的自净能力，合理设置、调整风通道，避免和减轻大气污染物的滞留。
应为事项正反记录核对
-/
def check_e79c9ce463b2_28 : Rule :=
  ⟨"城市规划和建设", .duty, "利用大气风力的自净能力，合理设置、调整风通道，避免和减轻大气污染物的滞留"⟩
theorem rule_e79c9ce463b2_28 (e : Evidence) :
    (review check_e79c9ce463b2_28 e = present check_e79c9ce463b2_28.mode ↔ eligible check_e79c9ce463b2_28 e ∧
      e.confirms check_e79c9ce463b2_28.conduct = .yes ∧ e.refutes check_e79c9ce463b2_28.conduct = .no) ∧
    (review check_e79c9ce463b2_28 e = absent check_e79c9ce463b2_28.mode ↔ eligible check_e79c9ce463b2_28 e ∧
      e.confirms check_e79c9ce463b2_28.conduct = .no ∧ e.refutes check_e79c9ce463b2_28.conduct = .yes) ∧
    (review check_e79c9ce463b2_28 e = .conflict ↔ eligible check_e79c9ce463b2_28 e ∧
      e.confirms check_e79c9ce463b2_28.conduct = .yes ∧ e.refutes check_e79c9ce463b2_28.conduct = .yes) :=
  outcomes check_e79c9ce463b2_28 e
example : tests check_e79c9ce463b2_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第三十一条（节选）　经过气候可行性论证的气候资源开发利用项目，建设单位应当根据气候可行性论证报告，采取对策和措施，预防项目风险，减轻不良影响，提高气候资源利用效率。
应为事项正反记录核对
-/
def check_e79c9ce463b2_31 : Rule :=
  ⟨"经过气候可行性论证的气候资源开发利用项目，建设单位", .duty, "根据气候可行性论证报告，采取对策和措施，预防项目风险，减轻不良影响，提高气候资源利用效率"⟩
theorem rule_e79c9ce463b2_31 (e : Evidence) :
    (review check_e79c9ce463b2_31 e = present check_e79c9ce463b2_31.mode ↔ eligible check_e79c9ce463b2_31 e ∧
      e.confirms check_e79c9ce463b2_31.conduct = .yes ∧ e.refutes check_e79c9ce463b2_31.conduct = .no) ∧
    (review check_e79c9ce463b2_31 e = absent check_e79c9ce463b2_31.mode ↔ eligible check_e79c9ce463b2_31 e ∧
      e.confirms check_e79c9ce463b2_31.conduct = .no ∧ e.refutes check_e79c9ce463b2_31.conduct = .yes) ∧
    (review check_e79c9ce463b2_31 e = .conflict ↔ eligible check_e79c9ce463b2_31 e ∧
      e.confirms check_e79c9ce463b2_31.conduct = .yes ∧ e.refutes check_e79c9ce463b2_31.conduct = .yes) :=
  outcomes check_e79c9ce463b2_31 e
example : tests check_e79c9ce463b2_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五十六条（节选）　县级以上地方人民政府开发、利用和调节、调度水资源时，应当统筹兼顾，维持江河的合理流量和湖泊、水库以及地下水体的合理水位，保障基本生态用水，维护水体的生态功能。
应为事项正反记录核对
-/
def check_68c7c935e7ba_56 : Rule :=
  ⟨"县级以上地方人民政府开发、利用和调节、调度水资源时，", .duty, "统筹兼顾，维持江河的合理流量和湖泊、水库以及地下水体的合理水位，保障基本生态用水，维护水体的生态功能"⟩
theorem rule_68c7c935e7ba_56 (e : Evidence) :
    (review check_68c7c935e7ba_56 e = present check_68c7c935e7ba_56.mode ↔ eligible check_68c7c935e7ba_56 e ∧
      e.confirms check_68c7c935e7ba_56.conduct = .yes ∧ e.refutes check_68c7c935e7ba_56.conduct = .no) ∧
    (review check_68c7c935e7ba_56 e = absent check_68c7c935e7ba_56.mode ↔ eligible check_68c7c935e7ba_56 e ∧
      e.confirms check_68c7c935e7ba_56.conduct = .no ∧ e.refutes check_68c7c935e7ba_56.conduct = .yes) ∧
    (review check_68c7c935e7ba_56 e = .conflict ↔ eligible check_68c7c935e7ba_56 e ∧
      e.confirms check_68c7c935e7ba_56.conduct = .yes ∧ e.refutes check_68c7c935e7ba_56.conduct = .yes) :=
  outcomes check_68c7c935e7ba_56 e
example : tests check_68c7c935e7ba_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第七条（节选）　编制水资源规划应当在对水资源科学考察、调查评价和分析的基础上，按照水资源和水环境承载能力，合理安排生活、生产经营和生态环境用水。
应为事项正反记录核对
-/
def check_2ec49ccdef84_7 : Rule :=
  ⟨"编制水资源规划", .duty, "在对水资源科学考察、调查评价和分析的基础上，按照水资源和水环境承载能力，合理安排生活、生产经营和生态环境用水"⟩
theorem rule_2ec49ccdef84_7 (e : Evidence) :
    (review check_2ec49ccdef84_7 e = present check_2ec49ccdef84_7.mode ↔ eligible check_2ec49ccdef84_7 e ∧
      e.confirms check_2ec49ccdef84_7.conduct = .yes ∧ e.refutes check_2ec49ccdef84_7.conduct = .no) ∧
    (review check_2ec49ccdef84_7 e = absent check_2ec49ccdef84_7.mode ↔ eligible check_2ec49ccdef84_7 e ∧
      e.confirms check_2ec49ccdef84_7.conduct = .no ∧ e.refutes check_2ec49ccdef84_7.conduct = .yes) ∧
    (review check_2ec49ccdef84_7 e = .conflict ↔ eligible check_2ec49ccdef84_7 e ∧
      e.confirms check_2ec49ccdef84_7.conduct = .yes ∧ e.refutes check_2ec49ccdef84_7.conduct = .yes) :=
  outcomes check_2ec49ccdef84_7 e
example : tests check_2ec49ccdef84_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三条（节选）　海洋生态环境保护应当统筹规划，海陆兼顾，坚持预防为主，污染防治与生态建设并重。
应为事项正反记录核对
-/
def check_aed9ba28e3b9_3 : Rule :=
  ⟨"海洋生态环境保护", .duty, "统筹规划，海陆兼顾，坚持预防为主，污染防治与生态建设并重"⟩
theorem rule_aed9ba28e3b9_3 (e : Evidence) :
    (review check_aed9ba28e3b9_3 e = present check_aed9ba28e3b9_3.mode ↔ eligible check_aed9ba28e3b9_3 e ∧
      e.confirms check_aed9ba28e3b9_3.conduct = .yes ∧ e.refutes check_aed9ba28e3b9_3.conduct = .no) ∧
    (review check_aed9ba28e3b9_3 e = absent check_aed9ba28e3b9_3.mode ↔ eligible check_aed9ba28e3b9_3 e ∧
      e.confirms check_aed9ba28e3b9_3.conduct = .no ∧ e.refutes check_aed9ba28e3b9_3.conduct = .yes) ∧
    (review check_aed9ba28e3b9_3 e = .conflict ↔ eligible check_aed9ba28e3b9_3 e ∧
      e.confirms check_aed9ba28e3b9_3.conduct = .yes ∧ e.refutes check_aed9ba28e3b9_3.conduct = .yes) :=
  outcomes check_aed9ba28e3b9_3 e
example : tests check_aed9ba28e3b9_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十条（节选）　经营者应当在经营场所的显著位置标明其真实名称和标记。
应为事项正反记录核对
-/
def check_5105daa0642a_10 : Rule :=
  ⟨"经营者", .duty, "在经营场所的显著位置标明其真实名称和标记"⟩
theorem rule_5105daa0642a_10 (e : Evidence) :
    (review check_5105daa0642a_10 e = present check_5105daa0642a_10.mode ↔ eligible check_5105daa0642a_10 e ∧
      e.confirms check_5105daa0642a_10.conduct = .yes ∧ e.refutes check_5105daa0642a_10.conduct = .no) ∧
    (review check_5105daa0642a_10 e = absent check_5105daa0642a_10.mode ↔ eligible check_5105daa0642a_10 e ∧
      e.confirms check_5105daa0642a_10.conduct = .no ∧ e.refutes check_5105daa0642a_10.conduct = .yes) ∧
    (review check_5105daa0642a_10 e = .conflict ↔ eligible check_5105daa0642a_10 e ∧
      e.confirms check_5105daa0642a_10.conduct = .yes ∧ e.refutes check_5105daa0642a_10.conduct = .yes) :=
  outcomes check_5105daa0642a_10 e
example : tests check_5105daa0642a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二十一条（节选）　经营者因提供的商品或者服务不符合质量要求履行更换义务的，应当免费调换同型号、同规格的商品，并向消费者出具更换凭证，商品的修理、更换、退货期限重新计算。
应为事项正反记录核对
-/
def check_5105daa0642a_21 : Rule :=
  ⟨"经营者因提供的商品或者服务不符合质量要求履行更换义务的，", .duty, "免费调换同型号、同规格的商品，并向消费者出具更换凭证，商品的修理、更换、退货期限重新计算"⟩
theorem rule_5105daa0642a_21 (e : Evidence) :
    (review check_5105daa0642a_21 e = present check_5105daa0642a_21.mode ↔ eligible check_5105daa0642a_21 e ∧
      e.confirms check_5105daa0642a_21.conduct = .yes ∧ e.refutes check_5105daa0642a_21.conduct = .no) ∧
    (review check_5105daa0642a_21 e = absent check_5105daa0642a_21.mode ↔ eligible check_5105daa0642a_21 e ∧
      e.confirms check_5105daa0642a_21.conduct = .no ∧ e.refutes check_5105daa0642a_21.conduct = .yes) ∧
    (review check_5105daa0642a_21 e = .conflict ↔ eligible check_5105daa0642a_21 e ∧
      e.confirms check_5105daa0642a_21.conduct = .yes ∧ e.refutes check_5105daa0642a_21.conduct = .yes) :=
  outcomes check_5105daa0642a_21 e
example : tests check_5105daa0642a_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三十八条（节选）　从事开发建设商品房的经营者，应当向消费者书面明示商品房的准确地址、建筑面积、套内建筑面积、建筑和装饰装修标准、质保期限、配套设施、交房日期、单价、总价、产权办理、前期物业管理等事项。
应为事项正反记录核对
-/
def check_5105daa0642a_38 : Rule :=
  ⟨"从事开发建设商品房的经营者，", .duty, "向消费者书面明示商品房的准确地址、建筑面积、套内建筑面积、建筑和装饰装修标准、质保期限、配套设施、交房日期、单价、总价、产权办理、前期物业管理等事项"⟩
theorem rule_5105daa0642a_38 (e : Evidence) :
    (review check_5105daa0642a_38 e = present check_5105daa0642a_38.mode ↔ eligible check_5105daa0642a_38 e ∧
      e.confirms check_5105daa0642a_38.conduct = .yes ∧ e.refutes check_5105daa0642a_38.conduct = .no) ∧
    (review check_5105daa0642a_38 e = absent check_5105daa0642a_38.mode ↔ eligible check_5105daa0642a_38 e ∧
      e.confirms check_5105daa0642a_38.conduct = .no ∧ e.refutes check_5105daa0642a_38.conduct = .yes) ∧
    (review check_5105daa0642a_38 e = .conflict ↔ eligible check_5105daa0642a_38 e ∧
      e.confirms check_5105daa0642a_38.conduct = .yes ∧ e.refutes check_5105daa0642a_38.conduct = .yes) :=
  outcomes check_5105daa0642a_38 e
example : tests check_5105daa0642a_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十五条（节选）　渔政渔港监督管理机构批准后，应当在施工作业前发布航行通告。
应为事项正反记录核对
-/
def check_8b440ac3f355_15 : Rule :=
  ⟨"渔政渔港监督管理机构批准后，", .duty, "在施工作业前发布航行通告"⟩
theorem rule_8b440ac3f355_15 (e : Evidence) :
    (review check_8b440ac3f355_15 e = present check_8b440ac3f355_15.mode ↔ eligible check_8b440ac3f355_15 e ∧
      e.confirms check_8b440ac3f355_15.conduct = .yes ∧ e.refutes check_8b440ac3f355_15.conduct = .no) ∧
    (review check_8b440ac3f355_15 e = absent check_8b440ac3f355_15.mode ↔ eligible check_8b440ac3f355_15 e ∧
      e.confirms check_8b440ac3f355_15.conduct = .no ∧ e.refutes check_8b440ac3f355_15.conduct = .yes) ∧
    (review check_8b440ac3f355_15 e = .conflict ↔ eligible check_8b440ac3f355_15 e ∧
      e.confirms check_8b440ac3f355_15.conduct = .yes ∧ e.refutes check_8b440ac3f355_15.conduct = .yes) :=
  outcomes check_8b440ac3f355_15 e
example : tests check_8b440ac3f355_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十二条（节选）　从事捕捞业的单位和个人，应当向县级以上地方人民政府渔业渔政主管部门申领捕捞许可证。
应为事项正反记录核对
-/
def check_9467bd115ba2_22 : Rule :=
  ⟨"从事捕捞业的单位和个人，", .duty, "向县级以上地方人民政府渔业渔政主管部门申领捕捞许可证"⟩
theorem rule_9467bd115ba2_22 (e : Evidence) :
    (review check_9467bd115ba2_22 e = present check_9467bd115ba2_22.mode ↔ eligible check_9467bd115ba2_22 e ∧
      e.confirms check_9467bd115ba2_22.conduct = .yes ∧ e.refutes check_9467bd115ba2_22.conduct = .no) ∧
    (review check_9467bd115ba2_22 e = absent check_9467bd115ba2_22.mode ↔ eligible check_9467bd115ba2_22 e ∧
      e.confirms check_9467bd115ba2_22.conduct = .no ∧ e.refutes check_9467bd115ba2_22.conduct = .yes) ∧
    (review check_9467bd115ba2_22 e = .conflict ↔ eligible check_9467bd115ba2_22 e ∧
      e.confirms check_9467bd115ba2_22.conduct = .yes ∧ e.refutes check_9467bd115ba2_22.conduct = .yes) :=
  outcomes check_9467bd115ba2_22 e
example : tests check_9467bd115ba2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十条（节选）　公共场所应当通过设置健康教育宣传栏、电子显示装置，建设健康步道、健康主题公园、健康场馆等形式，开展健康教育与促进。
应为事项正反记录核对
-/
def check_2229c3ad0e74_30 : Rule :=
  ⟨"公共场所", .duty, "通过设置健康教育宣传栏、电子显示装置，建设健康步道、健康主题公园、健康场馆等形式，开展健康教育与促进"⟩
theorem rule_2229c3ad0e74_30 (e : Evidence) :
    (review check_2229c3ad0e74_30 e = present check_2229c3ad0e74_30.mode ↔ eligible check_2229c3ad0e74_30 e ∧
      e.confirms check_2229c3ad0e74_30.conduct = .yes ∧ e.refutes check_2229c3ad0e74_30.conduct = .no) ∧
    (review check_2229c3ad0e74_30 e = absent check_2229c3ad0e74_30.mode ↔ eligible check_2229c3ad0e74_30 e ∧
      e.confirms check_2229c3ad0e74_30.conduct = .no ∧ e.refutes check_2229c3ad0e74_30.conduct = .yes) ∧
    (review check_2229c3ad0e74_30 e = .conflict ↔ eligible check_2229c3ad0e74_30 e ∧
      e.confirms check_2229c3ad0e74_30.conduct = .yes ∧ e.refutes check_2229c3ad0e74_30.conduct = .yes) :=
  outcomes check_2229c3ad0e74_30 e
example : tests check_2229c3ad0e74_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十条（节选）　业主应当依照法律、法规和管理规约行使权利，自觉履行法定和约定的义务。
应为事项正反记录核对
-/
def check_4ba1afce5484_10 : Rule :=
  ⟨"业主", .duty, "依照法律、法规和管理规约行使权利，自觉履行法定和约定的义务"⟩
theorem rule_4ba1afce5484_10 (e : Evidence) :
    (review check_4ba1afce5484_10 e = present check_4ba1afce5484_10.mode ↔ eligible check_4ba1afce5484_10 e ∧
      e.confirms check_4ba1afce5484_10.conduct = .yes ∧ e.refutes check_4ba1afce5484_10.conduct = .no) ∧
    (review check_4ba1afce5484_10 e = absent check_4ba1afce5484_10.mode ↔ eligible check_4ba1afce5484_10 e ∧
      e.confirms check_4ba1afce5484_10.conduct = .no ∧ e.refutes check_4ba1afce5484_10.conduct = .yes) ∧
    (review check_4ba1afce5484_10 e = .conflict ↔ eligible check_4ba1afce5484_10 e ∧
      e.confirms check_4ba1afce5484_10.conduct = .yes ∧ e.refutes check_4ba1afce5484_10.conduct = .yes) :=
  outcomes check_4ba1afce5484_10 e
example : tests check_4ba1afce5484_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十三条（节选）　建设单位与物业买受人签订的买卖合同应当包含前期物业服务合同约定的内容，或者同时签订前期物业服务委托协议，对前期物业服务的内容予以约定。
应为事项正反记录核对
-/
def check_4ba1afce5484_33 : Rule :=
  ⟨"建设单位与物业买受人签订的买卖合同", .duty, "包含前期物业服务合同约定的内容，或者同时签订前期物业服务委托协议，对前期物业服务的内容予以约定"⟩
theorem rule_4ba1afce5484_33 (e : Evidence) :
    (review check_4ba1afce5484_33 e = present check_4ba1afce5484_33.mode ↔ eligible check_4ba1afce5484_33 e ∧
      e.confirms check_4ba1afce5484_33.conduct = .yes ∧ e.refutes check_4ba1afce5484_33.conduct = .no) ∧
    (review check_4ba1afce5484_33 e = absent check_4ba1afce5484_33.mode ↔ eligible check_4ba1afce5484_33 e ∧
      e.confirms check_4ba1afce5484_33.conduct = .no ∧ e.refutes check_4ba1afce5484_33.conduct = .yes) ∧
    (review check_4ba1afce5484_33 e = .conflict ↔ eligible check_4ba1afce5484_33 e ∧
      e.confirms check_4ba1afce5484_33.conduct = .yes ∧ e.refutes check_4ba1afce5484_33.conduct = .yes) :=
  outcomes check_4ba1afce5484_33 e
example : tests check_4ba1afce5484_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十一条（节选）　起重机械、大型游乐设施、客运索道使用单位应当对主要受力结构件、安全附件、安全保护装置、运行机构、控制系统等进行日常维护保养，保证安全使用，并进行记录。
应为事项正反记录核对
-/
def check_0f7841316b79_21 : Rule :=
  ⟨"起重机械、大型游乐设施、客运索道使用单位", .duty, "对主要受力结构件、安全附件、安全保护装置、运行机构、控制系统等进行日常维护保养，保证安全使用，并进行记录"⟩
theorem rule_0f7841316b79_21 (e : Evidence) :
    (review check_0f7841316b79_21 e = present check_0f7841316b79_21.mode ↔ eligible check_0f7841316b79_21 e ∧
      e.confirms check_0f7841316b79_21.conduct = .yes ∧ e.refutes check_0f7841316b79_21.conduct = .no) ∧
    (review check_0f7841316b79_21 e = absent check_0f7841316b79_21.mode ↔ eligible check_0f7841316b79_21 e ∧
      e.confirms check_0f7841316b79_21.conduct = .no ∧ e.refutes check_0f7841316b79_21.conduct = .yes) ∧
    (review check_0f7841316b79_21 e = .conflict ↔ eligible check_0f7841316b79_21 e ∧
      e.confirms check_0f7841316b79_21.conduct = .yes ∧ e.refutes check_0f7841316b79_21.conduct = .yes) :=
  outcomes check_0f7841316b79_21 e
example : tests check_0f7841316b79_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十五条（节选）　省林业行政主管部门应当组织专家对开发利用活动可能造成的森林生态功能影响进行评估，并根据专家评估的结果出具意见。
应为事项正反记录核对
-/
def check_d0f5e6a79d4f_25 : Rule :=
  ⟨"省林业行政主管部门", .duty, "组织专家对开发利用活动可能造成的森林生态功能影响进行评估，并根据专家评估的结果出具意见"⟩
theorem rule_d0f5e6a79d4f_25 (e : Evidence) :
    (review check_d0f5e6a79d4f_25 e = present check_d0f5e6a79d4f_25.mode ↔ eligible check_d0f5e6a79d4f_25 e ∧
      e.confirms check_d0f5e6a79d4f_25.conduct = .yes ∧ e.refutes check_d0f5e6a79d4f_25.conduct = .no) ∧
    (review check_d0f5e6a79d4f_25 e = absent check_d0f5e6a79d4f_25.mode ↔ eligible check_d0f5e6a79d4f_25 e ∧
      e.confirms check_d0f5e6a79d4f_25.conduct = .no ∧ e.refutes check_d0f5e6a79d4f_25.conduct = .yes) ∧
    (review check_d0f5e6a79d4f_25 e = .conflict ↔ eligible check_d0f5e6a79d4f_25 e ∧
      e.confirms check_d0f5e6a79d4f_25.conduct = .yes ∧ e.refutes check_d0f5e6a79d4f_25.conduct = .yes) :=
  outcomes check_d0f5e6a79d4f_25 e
example : tests check_d0f5e6a79d4f_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第四条（节选）　集中式供水单位、二次供水设施管理单位、现制现售饮用水经营者、涉水产品生产经营者应当依照法律、法规和相关卫生标准、卫生规范的要求从事生产经营活动，及时公布生活饮用水卫生相关信息，对公众负责，接受社会监督。
应为事项正反记录核对
-/
def check_9ee561c83228_4 : Rule :=
  ⟨"集中式供水单位、二次供水设施管理单位、现制现售饮用水经营者、涉水产品生产经营者", .duty, "依照法律、法规和相关卫生标准、卫生规范的要求从事生产经营活动，及时公布生活饮用水卫生相关信息，对公众负责，接受社会监督"⟩
theorem rule_9ee561c83228_4 (e : Evidence) :
    (review check_9ee561c83228_4 e = present check_9ee561c83228_4.mode ↔ eligible check_9ee561c83228_4 e ∧
      e.confirms check_9ee561c83228_4.conduct = .yes ∧ e.refutes check_9ee561c83228_4.conduct = .no) ∧
    (review check_9ee561c83228_4 e = absent check_9ee561c83228_4.mode ↔ eligible check_9ee561c83228_4 e ∧
      e.confirms check_9ee561c83228_4.conduct = .no ∧ e.refutes check_9ee561c83228_4.conduct = .yes) ∧
    (review check_9ee561c83228_4 e = .conflict ↔ eligible check_9ee561c83228_4 e ∧
      e.confirms check_9ee561c83228_4.conduct = .yes ∧ e.refutes check_9ee561c83228_4.conduct = .yes) :=
  outcomes check_9ee561c83228_4 e
example : tests check_9ee561c83228_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十条（节选）　新建、改建、扩建生活饮用水供水工程项目应当符合卫生要求。
应为事项正反记录核对
-/
def check_9ee561c83228_10 : Rule :=
  ⟨"新建、改建、扩建生活饮用水供水工程项目", .duty, "符合卫生要求"⟩
theorem rule_9ee561c83228_10 (e : Evidence) :
    (review check_9ee561c83228_10 e = present check_9ee561c83228_10.mode ↔ eligible check_9ee561c83228_10 e ∧
      e.confirms check_9ee561c83228_10.conduct = .yes ∧ e.refutes check_9ee561c83228_10.conduct = .no) ∧
    (review check_9ee561c83228_10 e = absent check_9ee561c83228_10.mode ↔ eligible check_9ee561c83228_10 e ∧
      e.confirms check_9ee561c83228_10.conduct = .no ∧ e.refutes check_9ee561c83228_10.conduct = .yes) ∧
    (review check_9ee561c83228_10 e = .conflict ↔ eligible check_9ee561c83228_10 e ∧
      e.confirms check_9ee561c83228_10.conduct = .yes ∧ e.refutes check_9ee561c83228_10.conduct = .yes) :=
  outcomes check_9ee561c83228_10 e
example : tests check_9ee561c83228_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三条（节选）　社会保险基金专款专用，任何组织和个人不得侵占、挪用或者相互挤占、调剂使用。
禁止事项正反记录核对
-/
def check_c4ffbea6240c_3 : Rule :=
  ⟨"社会保险基金专款专用，任何组织和个人", .ban, "侵占、挪用或者相互挤占、调剂使用"⟩
theorem rule_c4ffbea6240c_3 (e : Evidence) :
    (review check_c4ffbea6240c_3 e = present check_c4ffbea6240c_3.mode ↔ eligible check_c4ffbea6240c_3 e ∧
      e.confirms check_c4ffbea6240c_3.conduct = .yes ∧ e.refutes check_c4ffbea6240c_3.conduct = .no) ∧
    (review check_c4ffbea6240c_3 e = absent check_c4ffbea6240c_3.mode ↔ eligible check_c4ffbea6240c_3 e ∧
      e.confirms check_c4ffbea6240c_3.conduct = .no ∧ e.refutes check_c4ffbea6240c_3.conduct = .yes) ∧
    (review check_c4ffbea6240c_3 e = .conflict ↔ eligible check_c4ffbea6240c_3 e ∧
      e.confirms check_c4ffbea6240c_3.conduct = .yes ∧ e.refutes check_c4ffbea6240c_3.conduct = .yes) :=
  outcomes check_c4ffbea6240c_3 e
example : tests check_c4ffbea6240c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第五条（节选）　征缴的社会保险费分别纳入相关的社会保险基金财政专户管理，专款专用，任何单位和个人不得截留、挤占、挪用。
禁止事项正反记录核对
-/
def check_5503d16dbad6_5 : Rule :=
  ⟨"征缴的社会保险费分别纳入相关的社会保险基金财政专户管理，专款专用，任何单位和个人", .ban, "截留、挤占、挪用"⟩
theorem rule_5503d16dbad6_5 (e : Evidence) :
    (review check_5503d16dbad6_5 e = present check_5503d16dbad6_5.mode ↔ eligible check_5503d16dbad6_5 e ∧
      e.confirms check_5503d16dbad6_5.conduct = .yes ∧ e.refutes check_5503d16dbad6_5.conduct = .no) ∧
    (review check_5503d16dbad6_5 e = absent check_5503d16dbad6_5.mode ↔ eligible check_5503d16dbad6_5 e ∧
      e.confirms check_5503d16dbad6_5.conduct = .no ∧ e.refutes check_5503d16dbad6_5.conduct = .yes) ∧
    (review check_5503d16dbad6_5 e = .conflict ↔ eligible check_5503d16dbad6_5 e ∧
      e.confirms check_5503d16dbad6_5.conduct = .yes ∧ e.refutes check_5503d16dbad6_5.conduct = .yes) :=
  outcomes check_5503d16dbad6_5 e
example : tests check_5503d16dbad6_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十一条（节选）　工会、共青团、妇联等群众团体和其他学术组织，应当充分利用自身优势，有计划地开展各种群众性的科普教育活动。
应为事项正反记录核对
-/
def check_612dcd9a0340_11 : Rule :=
  ⟨"工会、共青团、妇联等群众团体和其他学术组织，", .duty, "充分利用自身优势，有计划地开展各种群众性的科普教育活动"⟩
theorem rule_612dcd9a0340_11 (e : Evidence) :
    (review check_612dcd9a0340_11 e = present check_612dcd9a0340_11.mode ↔ eligible check_612dcd9a0340_11 e ∧
      e.confirms check_612dcd9a0340_11.conduct = .yes ∧ e.refutes check_612dcd9a0340_11.conduct = .no) ∧
    (review check_612dcd9a0340_11 e = absent check_612dcd9a0340_11.mode ↔ eligible check_612dcd9a0340_11 e ∧
      e.confirms check_612dcd9a0340_11.conduct = .no ∧ e.refutes check_612dcd9a0340_11.conduct = .yes) ∧
    (review check_612dcd9a0340_11 e = .conflict ↔ eligible check_612dcd9a0340_11 e ∧
      e.confirms check_612dcd9a0340_11.conduct = .yes ∧ e.refutes check_612dcd9a0340_11.conduct = .yes) :=
  outcomes check_612dcd9a0340_11 e
example : tests check_612dcd9a0340_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十七条（节选）　鼓励支持公众参与红色资源保护利用相关志愿服务活动，红色资源管理单位应当为志愿服务活动提供指导和便利。
应为事项正反记录核对
-/
def check_0b778cd6cc46_47 : Rule :=
  ⟨"鼓励支持公众参与红色资源保护利用相关志愿服务活动，红色资源管理单位", .duty, "为志愿服务活动提供指导和便利"⟩
theorem rule_0b778cd6cc46_47 (e : Evidence) :
    (review check_0b778cd6cc46_47 e = present check_0b778cd6cc46_47.mode ↔ eligible check_0b778cd6cc46_47 e ∧
      e.confirms check_0b778cd6cc46_47.conduct = .yes ∧ e.refutes check_0b778cd6cc46_47.conduct = .no) ∧
    (review check_0b778cd6cc46_47 e = absent check_0b778cd6cc46_47.mode ↔ eligible check_0b778cd6cc46_47 e ∧
      e.confirms check_0b778cd6cc46_47.conduct = .no ∧ e.refutes check_0b778cd6cc46_47.conduct = .yes) ∧
    (review check_0b778cd6cc46_47 e = .conflict ↔ eligible check_0b778cd6cc46_47 e ∧
      e.confirms check_0b778cd6cc46_47.conduct = .yes ∧ e.refutes check_0b778cd6cc46_47.conduct = .yes) :=
  outcomes check_0b778cd6cc46_47 e
example : tests check_0b778cd6cc46_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织，应当配备与统计任务相适应的统计信息技术设备，按照统计调查制度规定的使用计算机网络报送等方式报送统计资料。
应为事项正反记录核对
-/
def check_b2af5621c42d_14 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织，", .duty, "配备与统计任务相适应的统计信息技术设备，按照统计调查制度规定的使用计算机网络报送等方式报送统计资料"⟩
theorem rule_b2af5621c42d_14 (e : Evidence) :
    (review check_b2af5621c42d_14 e = present check_b2af5621c42d_14.mode ↔ eligible check_b2af5621c42d_14 e ∧
      e.confirms check_b2af5621c42d_14.conduct = .yes ∧ e.refutes check_b2af5621c42d_14.conduct = .no) ∧
    (review check_b2af5621c42d_14 e = absent check_b2af5621c42d_14.mode ↔ eligible check_b2af5621c42d_14 e ∧
      e.confirms check_b2af5621c42d_14.conduct = .no ∧ e.refutes check_b2af5621c42d_14.conduct = .yes) ∧
    (review check_b2af5621c42d_14 e = .conflict ↔ eligible check_b2af5621c42d_14 e ∧
      e.confirms check_b2af5621c42d_14.conduct = .yes ∧ e.refutes check_b2af5621c42d_14.conduct = .yes) :=
  outcomes check_b2af5621c42d_14 e
example : tests check_b2af5621c42d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十五条（节选）　用人单位应当优先采用有利于防治职业病和保护劳动者健康的新技术、新工艺、新设备、新材料。
应为事项正反记录核对
-/
def check_c8722aaca1a0_15 : Rule :=
  ⟨"用人单位", .duty, "优先采用有利于防治职业病和保护劳动者健康的新技术、新工艺、新设备、新材料"⟩
theorem rule_c8722aaca1a0_15 (e : Evidence) :
    (review check_c8722aaca1a0_15 e = present check_c8722aaca1a0_15.mode ↔ eligible check_c8722aaca1a0_15 e ∧
      e.confirms check_c8722aaca1a0_15.conduct = .yes ∧ e.refutes check_c8722aaca1a0_15.conduct = .no) ∧
    (review check_c8722aaca1a0_15 e = absent check_c8722aaca1a0_15.mode ↔ eligible check_c8722aaca1a0_15 e ∧
      e.confirms check_c8722aaca1a0_15.conduct = .no ∧ e.refutes check_c8722aaca1a0_15.conduct = .yes) ∧
    (review check_c8722aaca1a0_15 e = .conflict ↔ eligible check_c8722aaca1a0_15 e ∧
      e.confirms check_c8722aaca1a0_15.conduct = .yes ∧ e.refutes check_c8722aaca1a0_15.conduct = .yes) :=
  outcomes check_c8722aaca1a0_15 e
example : tests check_c8722aaca1a0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十三条（节选）　行政机关应当依照法定程序制定行政规划。
应为事项正反记录核对
-/
def check_9058c6e11002_73 : Rule :=
  ⟨"行政机关", .duty, "依照法定程序制定行政规划"⟩
theorem rule_9058c6e11002_73 (e : Evidence) :
    (review check_9058c6e11002_73 e = present check_9058c6e11002_73.mode ↔ eligible check_9058c6e11002_73 e ∧
      e.confirms check_9058c6e11002_73.conduct = .yes ∧ e.refutes check_9058c6e11002_73.conduct = .no) ∧
    (review check_9058c6e11002_73 e = absent check_9058c6e11002_73.mode ↔ eligible check_9058c6e11002_73 e ∧
      e.confirms check_9058c6e11002_73.conduct = .no ∧ e.refutes check_9058c6e11002_73.conduct = .yes) ∧
    (review check_9058c6e11002_73 e = .conflict ↔ eligible check_9058c6e11002_73 e ∧
      e.confirms check_9058c6e11002_73.conduct = .yes ∧ e.refutes check_9058c6e11002_73.conduct = .yes) :=
  outcomes check_9058c6e11002_73 e
example : tests check_9058c6e11002_73 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十条（节选）　当事人要求现场办理的，行政机关应当现场办理。
应为事项正反记录核对
-/
def check_9058c6e11002_80 : Rule :=
  ⟨"当事人要求现场办理的，行政机关", .duty, "现场办理"⟩
theorem rule_9058c6e11002_80 (e : Evidence) :
    (review check_9058c6e11002_80 e = present check_9058c6e11002_80.mode ↔ eligible check_9058c6e11002_80 e ∧
      e.confirms check_9058c6e11002_80.conduct = .yes ∧ e.refutes check_9058c6e11002_80.conduct = .no) ∧
    (review check_9058c6e11002_80 e = absent check_9058c6e11002_80.mode ↔ eligible check_9058c6e11002_80 e ∧
      e.confirms check_9058c6e11002_80.conduct = .no ∧ e.refutes check_9058c6e11002_80.conduct = .yes) ∧
    (review check_9058c6e11002_80 e = .conflict ↔ eligible check_9058c6e11002_80 e ∧
      e.confirms check_9058c6e11002_80.conduct = .yes ∧ e.refutes check_9058c6e11002_80.conduct = .yes) :=
  outcomes check_9058c6e11002_80 e
example : tests check_9058c6e11002_80 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十二条（节选）　口头申请的，行政机关应当当场记录申请人和被申请人的基本情况、行政裁决请求、申请行政裁决的主要事实、理由。
应为事项正反记录核对
-/
def check_9058c6e11002_142 : Rule :=
  ⟨"口头申请的，行政机关", .duty, "当场记录申请人和被申请人的基本情况、行政裁决请求、申请行政裁决的主要事实、理由"⟩
theorem rule_9058c6e11002_142 (e : Evidence) :
    (review check_9058c6e11002_142 e = present check_9058c6e11002_142.mode ↔ eligible check_9058c6e11002_142 e ∧
      e.confirms check_9058c6e11002_142.conduct = .yes ∧ e.refutes check_9058c6e11002_142.conduct = .no) ∧
    (review check_9058c6e11002_142 e = absent check_9058c6e11002_142.mode ↔ eligible check_9058c6e11002_142 e ∧
      e.confirms check_9058c6e11002_142.conduct = .no ∧ e.refutes check_9058c6e11002_142.conduct = .yes) ∧
    (review check_9058c6e11002_142 e = .conflict ↔ eligible check_9058c6e11002_142 e ∧
      e.confirms check_9058c6e11002_142.conduct = .yes ∧ e.refutes check_9058c6e11002_142.conduct = .yes) :=
  outcomes check_9058c6e11002_142 e
example : tests check_9058c6e11002_142 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十条（节选）　船舶拟装载的货物与卸载的货物相容的，应当取得拟装载货物所有人对船舶免洗舱的书面同意。
应为事项正反记录核对
-/
def check_f7c43b52ef60_40 : Rule :=
  ⟨"船舶拟装载的货物与卸载的货物相容的，", .duty, "取得拟装载货物所有人对船舶免洗舱的书面同意"⟩
theorem rule_f7c43b52ef60_40 (e : Evidence) :
    (review check_f7c43b52ef60_40 e = present check_f7c43b52ef60_40.mode ↔ eligible check_f7c43b52ef60_40 e ∧
      e.confirms check_f7c43b52ef60_40.conduct = .yes ∧ e.refutes check_f7c43b52ef60_40.conduct = .no) ∧
    (review check_f7c43b52ef60_40 e = absent check_f7c43b52ef60_40.mode ↔ eligible check_f7c43b52ef60_40 e ∧
      e.confirms check_f7c43b52ef60_40.conduct = .no ∧ e.refutes check_f7c43b52ef60_40.conduct = .yes) ∧
    (review check_f7c43b52ef60_40 e = .conflict ↔ eligible check_f7c43b52ef60_40 e ∧
      e.confirms check_f7c43b52ef60_40.conduct = .yes ∧ e.refutes check_f7c43b52ef60_40.conduct = .yes) :=
  outcomes check_f7c43b52ef60_40 e
example : tests check_f7c43b52ef60_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十六条（节选）　在长江、淮河、太湖集水区域范围内，应当保护和扩大森林植被，涵养水源，加强流域性水土保持的综合治理。
应为事项正反记录核对
-/
def check_3744af96fb70_16 : Rule :=
  ⟨"在长江、淮河、太湖集水区域范围内，", .duty, "保护和扩大森林植被，涵养水源，加强流域性水土保持的综合治理"⟩
theorem rule_3744af96fb70_16 (e : Evidence) :
    (review check_3744af96fb70_16 e = present check_3744af96fb70_16.mode ↔ eligible check_3744af96fb70_16 e ∧
      e.confirms check_3744af96fb70_16.conduct = .yes ∧ e.refutes check_3744af96fb70_16.conduct = .no) ∧
    (review check_3744af96fb70_16 e = absent check_3744af96fb70_16.mode ↔ eligible check_3744af96fb70_16 e ∧
      e.confirms check_3744af96fb70_16.conduct = .no ∧ e.refutes check_3744af96fb70_16.conduct = .yes) ∧
    (review check_3744af96fb70_16 e = .conflict ↔ eligible check_3744af96fb70_16 e ∧
      e.confirms check_3744af96fb70_16.conduct = .yes ∧ e.refutes check_3744af96fb70_16.conduct = .yes) :=
  outcomes check_3744af96fb70_16 e
example : tests check_3744af96fb70_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十八条（节选）　事业单位和与之形成聘用关系的工作人员，可以参照本条例开展集体协商。
可选事项正反记录核对
-/
def check_7456336c1af2_58 : Rule :=
  ⟨"事业单位和与之形成聘用关系的工作人员，", .choice, "参照本条例开展集体协商"⟩
theorem rule_7456336c1af2_58 (e : Evidence) :
    (review check_7456336c1af2_58 e = present check_7456336c1af2_58.mode ↔ eligible check_7456336c1af2_58 e ∧
      e.confirms check_7456336c1af2_58.conduct = .yes ∧ e.refutes check_7456336c1af2_58.conduct = .no) ∧
    (review check_7456336c1af2_58 e = absent check_7456336c1af2_58.mode ↔ eligible check_7456336c1af2_58 e ∧
      e.confirms check_7456336c1af2_58.conduct = .no ∧ e.refutes check_7456336c1af2_58.conduct = .yes) ∧
    (review check_7456336c1af2_58 e = .conflict ↔ eligible check_7456336c1af2_58 e ∧
      e.confirms check_7456336c1af2_58.conduct = .yes ∧ e.refutes check_7456336c1af2_58.conduct = .yes) :=
  outcomes check_7456336c1af2_58 e
example : tests check_7456336c1af2_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第十三条（节选）　财政部门和执收单位应当采取措施改进执收方式，提高执收效率，为缴款人缴款提供便利。
应为事项正反记录核对
-/
def check_77baf3d05e85_13 : Rule :=
  ⟨"财政部门和执收单位", .duty, "采取措施改进执收方式，提高执收效率，为缴款人缴款提供便利"⟩
theorem rule_77baf3d05e85_13 (e : Evidence) :
    (review check_77baf3d05e85_13 e = present check_77baf3d05e85_13.mode ↔ eligible check_77baf3d05e85_13 e ∧
      e.confirms check_77baf3d05e85_13.conduct = .yes ∧ e.refutes check_77baf3d05e85_13.conduct = .no) ∧
    (review check_77baf3d05e85_13 e = absent check_77baf3d05e85_13.mode ↔ eligible check_77baf3d05e85_13 e ∧
      e.confirms check_77baf3d05e85_13.conduct = .no ∧ e.refutes check_77baf3d05e85_13.conduct = .yes) ∧
    (review check_77baf3d05e85_13 e = .conflict ↔ eligible check_77baf3d05e85_13 e ∧
      e.confirms check_77baf3d05e85_13.conduct = .yes ∧ e.refutes check_77baf3d05e85_13.conduct = .yes) :=
  outcomes check_77baf3d05e85_13 e
example : tests check_77baf3d05e85_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十二条（节选）　在高速公路收费站区、互通区和服务区内设置广告设施的，应当经省高速公路管理机构批准，并依法办理其他审批手续。
应为事项正反记录核对
-/
def check_c88e4faede7c_22 : Rule :=
  ⟨"在高速公路收费站区、互通区和服务区内设置广告设施的，", .duty, "经省高速公路管理机构批准，并依法办理其他审批手续"⟩
theorem rule_c88e4faede7c_22 (e : Evidence) :
    (review check_c88e4faede7c_22 e = present check_c88e4faede7c_22.mode ↔ eligible check_c88e4faede7c_22 e ∧
      e.confirms check_c88e4faede7c_22.conduct = .yes ∧ e.refutes check_c88e4faede7c_22.conduct = .no) ∧
    (review check_c88e4faede7c_22 e = absent check_c88e4faede7c_22.mode ↔ eligible check_c88e4faede7c_22 e ∧
      e.confirms check_c88e4faede7c_22.conduct = .no ∧ e.refutes check_c88e4faede7c_22.conduct = .yes) ∧
    (review check_c88e4faede7c_22 e = .conflict ↔ eligible check_c88e4faede7c_22 e ∧
      e.confirms check_c88e4faede7c_22.conduct = .yes ∧ e.refutes check_c88e4faede7c_22.conduct = .yes) :=
  outcomes check_c88e4faede7c_22 e
example : tests check_c88e4faede7c_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十四条（节选）　已建成的高速公路的标志、标线确需变更的，应当报省高速公路管理机构批准。
应为事项正反记录核对
-/
def check_c88e4faede7c_24 : Rule :=
  ⟨"已建成的高速公路的标志、标线确需变更的，", .duty, "报省高速公路管理机构批准"⟩
theorem rule_c88e4faede7c_24 (e : Evidence) :
    (review check_c88e4faede7c_24 e = present check_c88e4faede7c_24.mode ↔ eligible check_c88e4faede7c_24 e ∧
      e.confirms check_c88e4faede7c_24.conduct = .yes ∧ e.refutes check_c88e4faede7c_24.conduct = .no) ∧
    (review check_c88e4faede7c_24 e = absent check_c88e4faede7c_24.mode ↔ eligible check_c88e4faede7c_24 e ∧
      e.confirms check_c88e4faede7c_24.conduct = .no ∧ e.refutes check_c88e4faede7c_24.conduct = .yes) ∧
    (review check_c88e4faede7c_24 e = .conflict ↔ eligible check_c88e4faede7c_24 e ∧
      e.confirms check_c88e4faede7c_24.conduct = .yes ∧ e.refutes check_c88e4faede7c_24.conduct = .yes) :=
  outcomes check_c88e4faede7c_24 e
example : tests check_c88e4faede7c_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
