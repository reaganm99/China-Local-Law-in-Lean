import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十九条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_d3f3ca786257_49 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_d3f3ca786257_49 (e : Evidence) :
    (review check_d3f3ca786257_49 e = present check_d3f3ca786257_49.mode ↔ eligible check_d3f3ca786257_49 e ∧
      e.confirms check_d3f3ca786257_49.conduct = .yes ∧ e.refutes check_d3f3ca786257_49.conduct = .no) ∧
    (review check_d3f3ca786257_49 e = absent check_d3f3ca786257_49.mode ↔ eligible check_d3f3ca786257_49 e ∧
      e.confirms check_d3f3ca786257_49.conduct = .no ∧ e.refutes check_d3f3ca786257_49.conduct = .yes) ∧
    (review check_d3f3ca786257_49 e = .conflict ↔ eligible check_d3f3ca786257_49 e ∧
      e.confirms check_d3f3ca786257_49.conduct = .yes ∧ e.refutes check_d3f3ca786257_49.conduct = .yes) :=
  outcomes check_d3f3ca786257_49 e
example : tests check_d3f3ca786257_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十一条（节选）　报名参加听证陈述的人员应当表明对听证问题所持的观点。
应为事项正反记录核对
-/
def check_159bd244cdb1_11 : Rule :=
  ⟨"报名参加听证陈述的人员", .duty, "表明对听证问题所持的观点"⟩
theorem rule_159bd244cdb1_11 (e : Evidence) :
    (review check_159bd244cdb1_11 e = present check_159bd244cdb1_11.mode ↔ eligible check_159bd244cdb1_11 e ∧
      e.confirms check_159bd244cdb1_11.conduct = .yes ∧ e.refutes check_159bd244cdb1_11.conduct = .no) ∧
    (review check_159bd244cdb1_11 e = absent check_159bd244cdb1_11.mode ↔ eligible check_159bd244cdb1_11 e ∧
      e.confirms check_159bd244cdb1_11.conduct = .no ∧ e.refutes check_159bd244cdb1_11.conduct = .yes) ∧
    (review check_159bd244cdb1_11 e = .conflict ↔ eligible check_159bd244cdb1_11 e ∧
      e.confirms check_159bd244cdb1_11.conduct = .yes ∧ e.refutes check_159bd244cdb1_11.conduct = .yes) :=
  outcomes check_159bd244cdb1_11 e
example : tests check_159bd244cdb1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十七条（节选）　对听证陈述人参加听证会，其所在单位或者组织应当给予支持，提供便利。
应为事项正反记录核对
-/
def check_159bd244cdb1_17 : Rule :=
  ⟨"对听证陈述人参加听证会，其所在单位或者组织", .duty, "给予支持，提供便利"⟩
theorem rule_159bd244cdb1_17 (e : Evidence) :
    (review check_159bd244cdb1_17 e = present check_159bd244cdb1_17.mode ↔ eligible check_159bd244cdb1_17 e ∧
      e.confirms check_159bd244cdb1_17.conduct = .yes ∧ e.refutes check_159bd244cdb1_17.conduct = .no) ∧
    (review check_159bd244cdb1_17 e = absent check_159bd244cdb1_17.mode ↔ eligible check_159bd244cdb1_17 e ∧
      e.confirms check_159bd244cdb1_17.conduct = .no ∧ e.refutes check_159bd244cdb1_17.conduct = .yes) ∧
    (review check_159bd244cdb1_17 e = .conflict ↔ eligible check_159bd244cdb1_17 e ∧
      e.confirms check_159bd244cdb1_17.conduct = .yes ∧ e.refutes check_159bd244cdb1_17.conduct = .yes) :=
  outcomes check_159bd244cdb1_17 e
example : tests check_159bd244cdb1_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第三条（节选）　公路、公路用地和公路设施受国家法律保护，任何单位和个人不得侵占、破坏。
禁止事项正反记录核对
-/
def check_6a80de6dc6a8_3 : Rule :=
  ⟨"公路、公路用地和公路设施受国家法律保护，任何单位和个人", .ban, "侵占、破坏"⟩
theorem rule_6a80de6dc6a8_3 (e : Evidence) :
    (review check_6a80de6dc6a8_3 e = present check_6a80de6dc6a8_3.mode ↔ eligible check_6a80de6dc6a8_3 e ∧
      e.confirms check_6a80de6dc6a8_3.conduct = .yes ∧ e.refutes check_6a80de6dc6a8_3.conduct = .no) ∧
    (review check_6a80de6dc6a8_3 e = absent check_6a80de6dc6a8_3.mode ↔ eligible check_6a80de6dc6a8_3 e ∧
      e.confirms check_6a80de6dc6a8_3.conduct = .no ∧ e.refutes check_6a80de6dc6a8_3.conduct = .yes) ∧
    (review check_6a80de6dc6a8_3 e = .conflict ↔ eligible check_6a80de6dc6a8_3 e ∧
      e.confirms check_6a80de6dc6a8_3.conduct = .yes ∧ e.refutes check_6a80de6dc6a8_3.conduct = .yes) :=
  outcomes check_6a80de6dc6a8_3 e
example : tests check_6a80de6dc6a8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十三条（节选）　规划、建设、市政公用、交通、房地产、环境保护、风景名胜、园林等行政主管部门和园区管理机构,在实施建设管理活动中形成的与本条例第七条、第八条相关的、具有永久保存价值的资料应当在两年内移交城市建设档案馆。
应为事项正反记录核对
-/
def check_f9d79e449f34_13 : Rule :=
  ⟨"规划、建设、市政公用、交通、房地产、环境保护、风景名胜、园林等行政主管部门和园区管理机构,在实施建设管理活动中形成的与本条例第七条、第八条相关的、具有永久保存价值的资料", .duty, "在两年内移交城市建设档案馆"⟩
theorem rule_f9d79e449f34_13 (e : Evidence) :
    (review check_f9d79e449f34_13 e = present check_f9d79e449f34_13.mode ↔ eligible check_f9d79e449f34_13 e ∧
      e.confirms check_f9d79e449f34_13.conduct = .yes ∧ e.refutes check_f9d79e449f34_13.conduct = .no) ∧
    (review check_f9d79e449f34_13 e = absent check_f9d79e449f34_13.mode ↔ eligible check_f9d79e449f34_13 e ∧
      e.confirms check_f9d79e449f34_13.conduct = .no ∧ e.refutes check_f9d79e449f34_13.conduct = .yes) ∧
    (review check_f9d79e449f34_13 e = .conflict ↔ eligible check_f9d79e449f34_13 e ∧
      e.confirms check_f9d79e449f34_13.conduct = .yes ∧ e.refutes check_f9d79e449f34_13.conduct = .yes) :=
  outcomes check_f9d79e449f34_13 e
example : tests check_f9d79e449f34_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三十二条（节选）　建设工程施工用水，建设单位应当持《建设工程规划许可证》到城市公共供水企业办理用水手续。
应为事项正反记录核对
-/
def check_d905177eea96_32 : Rule :=
  ⟨"建设工程施工用水，建设单位", .duty, "持《建设工程规划许可证》到城市公共供水企业办理用水手续"⟩
theorem rule_d905177eea96_32 (e : Evidence) :
    (review check_d905177eea96_32 e = present check_d905177eea96_32.mode ↔ eligible check_d905177eea96_32 e ∧
      e.confirms check_d905177eea96_32.conduct = .yes ∧ e.refutes check_d905177eea96_32.conduct = .no) ∧
    (review check_d905177eea96_32 e = absent check_d905177eea96_32.mode ↔ eligible check_d905177eea96_32 e ∧
      e.confirms check_d905177eea96_32.conduct = .no ∧ e.refutes check_d905177eea96_32.conduct = .yes) ∧
    (review check_d905177eea96_32 e = .conflict ↔ eligible check_d905177eea96_32 e ∧
      e.confirms check_d905177eea96_32.conduct = .yes ∧ e.refutes check_d905177eea96_32.conduct = .yes) :=
  outcomes check_d905177eea96_32 e
example : tests check_d905177eea96_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十六条（节选）　新建、改建、扩建的地下管线工程，建设单位应当委托具备相应资质的设计单位编制地下管线综合设计，并听取相关地下管线权属单位的意见。
应为事项正反记录核对
-/
def check_526bc4b7236d_16 : Rule :=
  ⟨"新建、改建、扩建的地下管线工程，建设单位", .duty, "委托具备相应资质的设计单位编制地下管线综合设计，并听取相关地下管线权属单位的意见"⟩
theorem rule_526bc4b7236d_16 (e : Evidence) :
    (review check_526bc4b7236d_16 e = present check_526bc4b7236d_16.mode ↔ eligible check_526bc4b7236d_16 e ∧
      e.confirms check_526bc4b7236d_16.conduct = .yes ∧ e.refutes check_526bc4b7236d_16.conduct = .no) ∧
    (review check_526bc4b7236d_16 e = absent check_526bc4b7236d_16.mode ↔ eligible check_526bc4b7236d_16 e ∧
      e.confirms check_526bc4b7236d_16.conduct = .no ∧ e.refutes check_526bc4b7236d_16.conduct = .yes) ∧
    (review check_526bc4b7236d_16 e = .conflict ↔ eligible check_526bc4b7236d_16 e ∧
      e.confirms check_526bc4b7236d_16.conduct = .yes ∧ e.refutes check_526bc4b7236d_16.conduct = .yes) :=
  outcomes check_526bc4b7236d_16 e
example : tests check_526bc4b7236d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三条（节选）　城市管理应当以人为本，坚持统一领导、分级负责、部门联动、公众参与、综合管理的原则。
应为事项正反记录核对
-/
def check_936d43f730bf_3 : Rule :=
  ⟨"城市管理", .duty, "以人为本，坚持统一领导、分级负责、部门联动、公众参与、综合管理的原则"⟩
theorem rule_936d43f730bf_3 (e : Evidence) :
    (review check_936d43f730bf_3 e = present check_936d43f730bf_3.mode ↔ eligible check_936d43f730bf_3 e ∧
      e.confirms check_936d43f730bf_3.conduct = .yes ∧ e.refutes check_936d43f730bf_3.conduct = .no) ∧
    (review check_936d43f730bf_3 e = absent check_936d43f730bf_3.mode ↔ eligible check_936d43f730bf_3 e ∧
      e.confirms check_936d43f730bf_3.conduct = .no ∧ e.refutes check_936d43f730bf_3.conduct = .yes) ∧
    (review check_936d43f730bf_3 e = .conflict ↔ eligible check_936d43f730bf_3 e ∧
      e.confirms check_936d43f730bf_3.conduct = .yes ∧ e.refutes check_936d43f730bf_3.conduct = .yes) :=
  outcomes check_936d43f730bf_3 e
example : tests check_936d43f730bf_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十九条（节选）　公共文化体育场馆、公园、车站、机场、码头等公共场所应当为开展慈善活动提供场地、用水、用电等方面的便利。
应为事项正反记录核对
-/
def check_34afc8529bbb_19 : Rule :=
  ⟨"公共文化体育场馆、公园、车站、机场、码头等公共场所", .duty, "为开展慈善活动提供场地、用水、用电等方面的便利"⟩
theorem rule_34afc8529bbb_19 (e : Evidence) :
    (review check_34afc8529bbb_19 e = present check_34afc8529bbb_19.mode ↔ eligible check_34afc8529bbb_19 e ∧
      e.confirms check_34afc8529bbb_19.conduct = .yes ∧ e.refutes check_34afc8529bbb_19.conduct = .no) ∧
    (review check_34afc8529bbb_19 e = absent check_34afc8529bbb_19.mode ↔ eligible check_34afc8529bbb_19 e ∧
      e.confirms check_34afc8529bbb_19.conduct = .no ∧ e.refutes check_34afc8529bbb_19.conduct = .yes) ∧
    (review check_34afc8529bbb_19 e = .conflict ↔ eligible check_34afc8529bbb_19 e ∧
      e.confirms check_34afc8529bbb_19.conduct = .yes ∧ e.refutes check_34afc8529bbb_19.conduct = .yes) :=
  outcomes check_34afc8529bbb_19 e
example : tests check_34afc8529bbb_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十条（节选）　公益性社会团体和公益性非营利的事业单位应当在慈善日积极开展宣传活动。
应为事项正反记录核对
-/
def check_34afc8529bbb_20 : Rule :=
  ⟨"公益性社会团体和公益性非营利的事业单位", .duty, "在慈善日积极开展宣传活动"⟩
theorem rule_34afc8529bbb_20 (e : Evidence) :
    (review check_34afc8529bbb_20 e = present check_34afc8529bbb_20.mode ↔ eligible check_34afc8529bbb_20 e ∧
      e.confirms check_34afc8529bbb_20.conduct = .yes ∧ e.refutes check_34afc8529bbb_20.conduct = .no) ∧
    (review check_34afc8529bbb_20 e = absent check_34afc8529bbb_20.mode ↔ eligible check_34afc8529bbb_20 e ∧
      e.confirms check_34afc8529bbb_20.conduct = .no ∧ e.refutes check_34afc8529bbb_20.conduct = .yes) ∧
    (review check_34afc8529bbb_20 e = .conflict ↔ eligible check_34afc8529bbb_20 e ∧
      e.confirms check_34afc8529bbb_20.conduct = .yes ∧ e.refutes check_34afc8529bbb_20.conduct = .yes) :=
  outcomes check_34afc8529bbb_20 e
example : tests check_34afc8529bbb_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十八条（节选）　取水单位或者个人应当依据国家技术标准安装取水计量设施，保证取水计量设施的正常运行，并按规定提供取水数据等有关资料。
应为事项正反记录核对
-/
def check_93c037c72ffe_18 : Rule :=
  ⟨"取水单位或者个人", .duty, "依据国家技术标准安装取水计量设施，保证取水计量设施的正常运行，并按规定提供取水数据等有关资料"⟩
theorem rule_93c037c72ffe_18 (e : Evidence) :
    (review check_93c037c72ffe_18 e = present check_93c037c72ffe_18.mode ↔ eligible check_93c037c72ffe_18 e ∧
      e.confirms check_93c037c72ffe_18.conduct = .yes ∧ e.refutes check_93c037c72ffe_18.conduct = .no) ∧
    (review check_93c037c72ffe_18 e = absent check_93c037c72ffe_18.mode ↔ eligible check_93c037c72ffe_18 e ∧
      e.confirms check_93c037c72ffe_18.conduct = .no ∧ e.refutes check_93c037c72ffe_18.conduct = .yes) ∧
    (review check_93c037c72ffe_18 e = .conflict ↔ eligible check_93c037c72ffe_18 e ∧
      e.confirms check_93c037c72ffe_18.conduct = .yes ∧ e.refutes check_93c037c72ffe_18.conduct = .yes) :=
  outcomes check_93c037c72ffe_18 e
example : tests check_93c037c72ffe_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十八条（节选）　在暂未划定水功能区的水域进行开发利用活动的，不得影响相邻水域已划定水功能区的水域使用功能。
禁止事项正反记录核对
-/
def check_93c037c72ffe_28 : Rule :=
  ⟨"在暂未划定水功能区的水域进行开发利用活动的，", .ban, "影响相邻水域已划定水功能区的水域使用功能"⟩
theorem rule_93c037c72ffe_28 (e : Evidence) :
    (review check_93c037c72ffe_28 e = present check_93c037c72ffe_28.mode ↔ eligible check_93c037c72ffe_28 e ∧
      e.confirms check_93c037c72ffe_28.conduct = .yes ∧ e.refutes check_93c037c72ffe_28.conduct = .no) ∧
    (review check_93c037c72ffe_28 e = absent check_93c037c72ffe_28.mode ↔ eligible check_93c037c72ffe_28 e ∧
      e.confirms check_93c037c72ffe_28.conduct = .no ∧ e.refutes check_93c037c72ffe_28.conduct = .yes) ∧
    (review check_93c037c72ffe_28 e = .conflict ↔ eligible check_93c037c72ffe_28 e ∧
      e.confirms check_93c037c72ffe_28.conduct = .yes ∧ e.refutes check_93c037c72ffe_28.conduct = .yes) :=
  outcomes check_93c037c72ffe_28 e
example : tests check_93c037c72ffe_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十八条（节选）　建立湿地数据共享制度，林业、生态环境、水行政、农业农村、自然资源和规划、发展改革、住建、财政等管理部门应当将履行湿地保护相关职责过程中产生的信息及时录入市人民政府建立的信息平台。
应为事项正反记录核对
-/
def check_b8f0e46ee953_18 : Rule :=
  ⟨"建立湿地数据共享制度，林业、生态环境、水行政、农业农村、自然资源和规划、发展改革、住建、财政等管理部门", .duty, "将履行湿地保护相关职责过程中产生的信息及时录入市人民政府建立的信息平台"⟩
theorem rule_b8f0e46ee953_18 (e : Evidence) :
    (review check_b8f0e46ee953_18 e = present check_b8f0e46ee953_18.mode ↔ eligible check_b8f0e46ee953_18 e ∧
      e.confirms check_b8f0e46ee953_18.conduct = .yes ∧ e.refutes check_b8f0e46ee953_18.conduct = .no) ∧
    (review check_b8f0e46ee953_18 e = absent check_b8f0e46ee953_18.mode ↔ eligible check_b8f0e46ee953_18 e ∧
      e.confirms check_b8f0e46ee953_18.conduct = .no ∧ e.refutes check_b8f0e46ee953_18.conduct = .yes) ∧
    (review check_b8f0e46ee953_18 e = .conflict ↔ eligible check_b8f0e46ee953_18 e ∧
      e.confirms check_b8f0e46ee953_18.conduct = .yes ∧ e.refutes check_b8f0e46ee953_18.conduct = .yes) :=
  outcomes check_b8f0e46ee953_18 e
example : tests check_b8f0e46ee953_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二十六条（节选）　灰汤地热资源经营者使用地热资源应当装表计量。
应为事项正反记录核对
-/
def check_6e79316bbad8_26 : Rule :=
  ⟨"灰汤地热资源经营者使用地热资源", .duty, "装表计量"⟩
theorem rule_6e79316bbad8_26 (e : Evidence) :
    (review check_6e79316bbad8_26 e = present check_6e79316bbad8_26.mode ↔ eligible check_6e79316bbad8_26 e ∧
      e.confirms check_6e79316bbad8_26.conduct = .yes ∧ e.refutes check_6e79316bbad8_26.conduct = .no) ∧
    (review check_6e79316bbad8_26 e = absent check_6e79316bbad8_26.mode ↔ eligible check_6e79316bbad8_26 e ∧
      e.confirms check_6e79316bbad8_26.conduct = .no ∧ e.refutes check_6e79316bbad8_26.conduct = .yes) ∧
    (review check_6e79316bbad8_26 e = .conflict ↔ eligible check_6e79316bbad8_26 e ∧
      e.confirms check_6e79316bbad8_26.conduct = .yes ∧ e.refutes check_6e79316bbad8_26.conduct = .yes) :=
  outcomes check_6e79316bbad8_26 e
example : tests check_6e79316bbad8_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第十四条（节选）　文化、自然资源和规划、住房和城乡建设、水行政、生态环境等行政管理部门和沩山风景名胜区管理机构应当在职责范围内，按照炭河里遗址保护总体规划及专项保护方案，加强对与炭河里遗址保护有关的建设工程的监督和对违法行为的查处。
应为事项正反记录核对
-/
def check_fe561022b93d_14 : Rule :=
  ⟨"文化、自然资源和规划、住房和城乡建设、水行政、生态环境等行政管理部门和沩山风景名胜区管理机构", .duty, "在职责范围内，按照炭河里遗址保护总体规划及专项保护方案，加强对与炭河里遗址保护有关的建设工程的监督和对违法行为的查处"⟩
theorem rule_fe561022b93d_14 (e : Evidence) :
    (review check_fe561022b93d_14 e = present check_fe561022b93d_14.mode ↔ eligible check_fe561022b93d_14 e ∧
      e.confirms check_fe561022b93d_14.conduct = .yes ∧ e.refutes check_fe561022b93d_14.conduct = .no) ∧
    (review check_fe561022b93d_14 e = absent check_fe561022b93d_14.mode ↔ eligible check_fe561022b93d_14 e ∧
      e.confirms check_fe561022b93d_14.conduct = .no ∧ e.refutes check_fe561022b93d_14.conduct = .yes) ∧
    (review check_fe561022b93d_14 e = .conflict ↔ eligible check_fe561022b93d_14 e ∧
      e.confirms check_fe561022b93d_14.conduct = .yes ∧ e.refutes check_fe561022b93d_14.conduct = .yes) :=
  outcomes check_fe561022b93d_14 e
example : tests check_fe561022b93d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
