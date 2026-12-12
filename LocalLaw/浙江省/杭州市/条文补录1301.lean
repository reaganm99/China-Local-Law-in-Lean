import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十七条（节选）　禁止违法占用耕地建房。
直接禁止行为
-/
def check_b5495c42a799_27 : Rule := ⟨.direct, "", "", "违法占用耕地建房"⟩
theorem rule_b5495c42a799_27 (e : Evidence) :
    review check_b5495c42a799_27 e = .conflict ↔ conflictFacts check_b5495c42a799_27 e :=
  conflict_iff check_b5495c42a799_27 e
example : tests check_b5495c42a799_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十一条（节选）　专职质量和安全生产管理人员不得兼任其他职务。
直接禁止行为
-/
def check_80fadcb6927e_11 : Rule := ⟨.direct, "专职质量和安全生产管理人员", "", "兼任其他职务"⟩
theorem rule_80fadcb6927e_11 (e : Evidence) :
    review check_80fadcb6927e_11 e = .conflict ↔ conflictFacts check_80fadcb6927e_11 e :=
  conflict_iff check_80fadcb6927e_11 e
example : tests check_80fadcb6927e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十三条（节选）　开展健身活动，不得影响他人的正常工作和学习、生活。
直接禁止行为
-/
def check_30e8f663053d_13 : Rule := ⟨.direct, "开展健身活动，", "", "影响他人的正常工作和学习、生活"⟩
theorem rule_30e8f663053d_13 (e : Evidence) :
    review check_30e8f663053d_13 e = .conflict ↔ conflictFacts check_30e8f663053d_13 e :=
  conflict_iff check_30e8f663053d_13 e
example : tests check_30e8f663053d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十三条（节选）　经营性健身服务单位不得聘用无职业资格证书的人员从事有偿健身指导服务。
直接禁止行为
-/
def check_30e8f663053d_23 : Rule := ⟨.direct, "经营性健身服务单位", "", "聘用无职业资格证书的人员从事有偿健身指导服务"⟩
theorem rule_30e8f663053d_23 (e : Evidence) :
    review check_30e8f663053d_23 e = .conflict ↔ conflictFacts check_30e8f663053d_23 e :=
  conflict_iff check_30e8f663053d_23 e
example : tests check_30e8f663053d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十四条（节选）　禁止各种形式的烟草促销、赞助活动。
直接禁止行为
-/
def check_7fbaf7880c02_14 : Rule := ⟨.direct, "", "", "各种形式的烟草促销、赞助活动"⟩
theorem rule_7fbaf7880c02_14 (e : Evidence) :
    review check_7fbaf7880c02_14 e = .conflict ↔ conflictFacts check_7fbaf7880c02_14 e :=
  conflict_iff check_7fbaf7880c02_14 e
example : tests check_7fbaf7880c02_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第二十二条（节选）　在各类公务和大型公共活动中不得提供、使用或者赠与烟草制品。
直接禁止行为
-/
def check_7fbaf7880c02_22 : Rule := ⟨.direct, "在各类公务和大型公共活动中", "", "提供、使用或者赠与烟草制品"⟩
theorem rule_7fbaf7880c02_22 (e : Evidence) :
    review check_7fbaf7880c02_22 e = .conflict ↔ conflictFacts check_7fbaf7880c02_22 e :=
  conflict_iff check_7fbaf7880c02_22 e
example : tests check_7fbaf7880c02_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十一条（节选）　禁止向公园或在公园内排放影响公园环境的废水、废气和噪声。
直接禁止行为
-/
def check_f8c0ebd8656b_21 : Rule := ⟨.direct, "", "", "向公园或在公园内排放影响公园环境的废水、废气和噪声"⟩
theorem rule_f8c0ebd8656b_21 (e : Evidence) :
    review check_f8c0ebd8656b_21 e = .conflict ↔ conflictFacts check_f8c0ebd8656b_21 e :=
  conflict_iff check_f8c0ebd8656b_21 e
example : tests check_f8c0ebd8656b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十七条（节选）　禁止在公园内设立为特定群体服务的会所会馆等非公益性场所。
直接禁止行为
-/
def check_f8c0ebd8656b_27 : Rule := ⟨.direct, "", "", "在公园内设立为特定群体服务的会所会馆等非公益性场所"⟩
theorem rule_f8c0ebd8656b_27 (e : Evidence) :
    review check_f8c0ebd8656b_27 e = .conflict ↔ conflictFacts check_f8c0ebd8656b_27 e :=
  conflict_iff check_f8c0ebd8656b_27 e
example : tests check_f8c0ebd8656b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三十条（节选）　不得逃票或使用假票。
直接禁止行为
-/
def check_f8c0ebd8656b_30 : Rule := ⟨.direct, "", "", "逃票或使用假票"⟩
theorem rule_f8c0ebd8656b_30 (e : Evidence) :
    review check_f8c0ebd8656b_30 e = .conflict ↔ conflictFacts check_f8c0ebd8656b_30 e :=
  conflict_iff check_f8c0ebd8656b_30 e
example : tests check_f8c0ebd8656b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第四十一条（节选）　农村公路建设和养护资金实行专项核算、专款专用，任何单位和个人不得截留、挤占或者挪用。
直接禁止行为
-/
def check_70255d153d62_41 : Rule := ⟨.direct, "农村公路建设和养护资金实行专项核算、专款专用，任何单位和个人", "", "截留、挤占或者挪用"⟩
theorem rule_70255d153d62_41 (e : Evidence) :
    review check_70255d153d62_41 e = .conflict ↔ conflictFacts check_70255d153d62_41 e :=
  conflict_iff check_70255d153d62_41 e
example : tests check_70255d153d62_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十条（节选）　未依法进行权属登记的土地使用权，不得转让、出租和抵押。
直接禁止行为
-/
def check_05bb26118c4f_30 : Rule := ⟨.direct, "未依法进行权属登记的土地使用权，", "", "转让、出租和抵押"⟩
theorem rule_05bb26118c4f_30 (e : Evidence) :
    review check_05bb26118c4f_30 e = .conflict ↔ conflictFacts check_05bb26118c4f_30 e :=
  conflict_iff check_05bb26118c4f_30 e
example : tests check_05bb26118c4f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第七条（节选）　门牌号、住宅楼幢号的编排不得无序跳号、同号。
直接禁止行为
-/
def check_de0b118bafec_7 : Rule := ⟨.direct, "门牌号、住宅楼幢号的编排", "", "无序跳号、同号"⟩
theorem rule_de0b118bafec_7 (e : Evidence) :
    review check_de0b118bafec_7 e = .conflict ↔ conflictFacts check_de0b118bafec_7 e :=
  conflict_iff check_de0b118bafec_7 e
example : tests check_de0b118bafec_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十三条（节选）　同一建设用地规划许可的建设项目一般不得分期建设。
直接禁止行为
-/
def check_6e1d1f706004_23 : Rule := ⟨.direct, "同一建设用地规划许可的建设项目一般", "", "分期建设"⟩
theorem rule_6e1d1f706004_23 (e : Evidence) :
    review check_6e1d1f706004_23 e = .conflict ↔ conflictFacts check_6e1d1f706004_23 e :=
  conflict_iff check_6e1d1f706004_23 e
example : tests check_6e1d1f706004_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十二条（节选）　在饮用水水源保护区范围内禁止洗涤污物、投饵养殖水产、垂钓、游泳；
直接禁止行为
-/
def check_0d59ff57251f_12 : Rule := ⟨.direct, "在饮用水水源保护区范围内", "", "洗涤污物、投饵养殖水产、垂钓、游泳"⟩
theorem rule_0d59ff57251f_12 (e : Evidence) :
    review check_0d59ff57251f_12 e = .conflict ↔ conflictFacts check_0d59ff57251f_12 e :=
  conflict_iff check_0d59ff57251f_12 e
example : tests check_0d59ff57251f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十九条（节选）　禁止无证或超越资质证书规定的范围承接城市供水工程的设计、施工、监理业务。
直接禁止行为
-/
def check_0d59ff57251f_19 : Rule := ⟨.direct, "", "", "无证或超越资质证书规定的范围承接城市供水工程的设计、施工、监理业务"⟩
theorem rule_0d59ff57251f_19 (e : Evidence) :
    review check_0d59ff57251f_19 e = .conflict ↔ conflictFacts check_0d59ff57251f_19 e :=
  conflict_iff check_0d59ff57251f_19 e
example : tests check_0d59ff57251f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十八条（节选）　禁止将产生或者使用有毒、有害物质单位的生产用水管网系统及设备与城市公共供水管网系统作直接连接。
直接禁止行为
-/
def check_0d59ff57251f_38 : Rule := ⟨.direct, "", "", "将产生或者使用有毒、有害物质单位的生产用水管网系统及设备与城市公共供水管网系统作直接连接"⟩
theorem rule_0d59ff57251f_38 (e : Evidence) :
    review check_0d59ff57251f_38 e = .conflict ↔ conflictFacts check_0d59ff57251f_38 e :=
  conflict_iff check_0d59ff57251f_38 e
example : tests check_0d59ff57251f_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十九条（节选）　供水企业不得向违法建设项目供水。
直接禁止行为
-/
def check_0d59ff57251f_39 : Rule := ⟨.direct, "供水企业", "", "向违法建设项目供水"⟩
theorem rule_0d59ff57251f_39 (e : Evidence) :
    review check_0d59ff57251f_39 e = .conflict ↔ conflictFacts check_0d59ff57251f_39 e :=
  conflict_iff check_0d59ff57251f_39 e
example : tests check_0d59ff57251f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十四条（节选）　不得擅自在用户用水设施的供水管道上直接接泵抽水。
擅自行为限制
-/
def check_0d59ff57251f_44 : Rule := ⟨.unilateral, "", "擅自", "在用户用水设施的供水管道上直接接泵抽水"⟩
theorem rule_0d59ff57251f_44 (e : Evidence) :
    review check_0d59ff57251f_44 e = .conflict ↔ conflictFacts check_0d59ff57251f_44 e :=
  conflict_iff check_0d59ff57251f_44 e
example : tests check_0d59ff57251f_44 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十条（节选）　禁止制定有碍市场开放和公平竞争的政策与规定。
直接禁止行为
-/
def check_b7fbb9fe4361_50 : Rule := ⟨.direct, "", "", "制定有碍市场开放和公平竞争的政策与规定"⟩
theorem rule_b7fbb9fe4361_50 (e : Evidence) :
    review check_b7fbb9fe4361_50 e = .conflict ↔ conflictFacts check_b7fbb9fe4361_50 e :=
  conflict_iff check_b7fbb9fe4361_50 e
example : tests check_b7fbb9fe4361_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十二条（节选）　居民委员会不得将办公用房和有关的公共配套设施移作他用。
直接禁止行为
-/
def check_ce621314ae84_32 : Rule := ⟨.direct, "居民委员会", "", "将办公用房和有关的公共配套设施移作他用"⟩
theorem rule_ce621314ae84_32 (e : Evidence) :
    review check_ce621314ae84_32 e = .conflict ↔ conflictFacts check_ce621314ae84_32 e :=
  conflict_iff check_ce621314ae84_32 e
example : tests check_ce621314ae84_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十八条（节选）　禁止占用人行道设置停车泊位；
直接禁止行为
-/
def check_8afb9d0ad596_18 : Rule := ⟨.direct, "", "", "占用人行道设置停车泊位"⟩
theorem rule_8afb9d0ad596_18 (e : Evidence) :
    review check_8afb9d0ad596_18 e = .conflict ↔ conflictFacts check_8afb9d0ad596_18 e :=
  conflict_iff check_8afb9d0ad596_18 e
example : tests check_8afb9d0ad596_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第六条（节选）　市人民政府及其部门不得违法违规举借债务筹措政府投资资金。
直接禁止行为
-/
def check_97a4c46834ed_6 : Rule := ⟨.direct, "市人民政府及其部门", "", "违法违规举借债务筹措政府投资资金"⟩
theorem rule_97a4c46834ed_6 (e : Evidence) :
    review check_97a4c46834ed_6 e = .conflict ↔ conflictFacts check_97a4c46834ed_6 e :=
  conflict_iff check_97a4c46834ed_6 e
example : tests check_97a4c46834ed_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第九条（节选）　在文物保护单位的保护范围内不得进行与文物保护无关的建设工程。
直接禁止行为
-/
def check_a32a112b6f94_9 : Rule := ⟨.direct, "在文物保护单位的保护范围内", "", "进行与文物保护无关的建设工程"⟩
theorem rule_a32a112b6f94_9 (e : Evidence) :
    review check_a32a112b6f94_9 e = .conflict ↔ conflictFacts check_a32a112b6f94_9 e :=
  conflict_iff check_a32a112b6f94_9 e
example : tests check_a32a112b6f94_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十九条（节选）　无导游证的人员不得进行导游活动。
直接禁止行为
-/
def check_03816d55ea45_49 : Rule := ⟨.direct, "无导游证的人员", "", "进行导游活动"⟩
theorem rule_03816d55ea45_49 (e : Evidence) :
    review check_03816d55ea45_49 e = .conflict ↔ conflictFacts check_03816d55ea45_49 e :=
  conflict_iff check_03816d55ea45_49 e
example : tests check_03816d55ea45_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五十条（节选）　导游、领队人员不得以不实讲解等手段诱骗、误导旅游者同意减少游览项目、缩短游览时间、参加购物活动或者另行付费旅游项目。
直接禁止行为
-/
def check_03816d55ea45_50 : Rule := ⟨.direct, "导游、领队人员", "", "以不实讲解等手段诱骗、误导旅游者同意减少游览项目、缩短游览时间、参加购物活动或者另行付费旅游项目"⟩
theorem rule_03816d55ea45_50 (e : Evidence) :
    review check_03816d55ea45_50 e = .conflict ↔ conflictFacts check_03816d55ea45_50 e :=
  conflict_iff check_03816d55ea45_50 e
example : tests check_03816d55ea45_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十七条（节选）　交通运输主管部门的工作人员不得参与或者变相参与机动车驾驶员培训经营。
直接禁止行为
-/
def check_fd259e612740_27 : Rule := ⟨.direct, "交通运输主管部门的工作人员", "", "参与或者变相参与机动车驾驶员培训经营"⟩
theorem rule_fd259e612740_27 (e : Evidence) :
    review check_fd259e612740_27 e = .conflict ↔ conflictFacts check_fd259e612740_27 e :=
  conflict_iff check_fd259e612740_27 e
example : tests check_fd259e612740_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十二条（节选）　进入噪声敏感建筑物集中区域的内河通航水域的船舶，禁止使用高音广播喇叭。
直接禁止行为
-/
def check_c5fc6d525c75_22 : Rule := ⟨.direct, "进入噪声敏感建筑物集中区域的内河通航水域的船舶，", "", "使用高音广播喇叭"⟩
theorem rule_c5fc6d525c75_22 (e : Evidence) :
    review check_c5fc6d525c75_22 e = .conflict ↔ conflictFacts check_c5fc6d525c75_22 e :=
  conflict_iff check_c5fc6d525c75_22 e
example : tests check_c5fc6d525c75_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十一条（节选）　在涌潮警报期间，船舶经营者或者所有者不得实施载客过潮、拖带过潮等冒险航行行为；
直接禁止行为
-/
def check_c5fc6d525c75_31 : Rule := ⟨.direct, "在涌潮警报期间，船舶经营者或者所有者", "", "实施载客过潮、拖带过潮等冒险航行行为"⟩
theorem rule_c5fc6d525c75_31 (e : Evidence) :
    review check_c5fc6d525c75_31 e = .conflict ↔ conflictFacts check_c5fc6d525c75_31 e :=
  conflict_iff check_c5fc6d525c75_31 e
example : tests check_c5fc6d525c75_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十四条（节选）　为流动人口办理居住登记、变更登记，不得收取费用。
直接禁止行为
-/
def check_d2bfdacd0b66_14 : Rule := ⟨.direct, "为流动人口办理居住登记、变更登记，", "", "收取费用"⟩
theorem rule_d2bfdacd0b66_14 (e : Evidence) :
    review check_d2bfdacd0b66_14 e = .conflict ↔ conflictFacts check_d2bfdacd0b66_14 e :=
  conflict_iff check_d2bfdacd0b66_14 e
example : tests check_d2bfdacd0b66_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第七条（节选）　燃气设施建设用地未经法定程序批准不得改变其用途。
须事先取得批准
-/
def check_3538b5e4481e_7 : Rule := ⟨.prior .approval, "燃气设施建设用地未经法定程序批准", "未经法定程序批准", "改变其用途"⟩
theorem rule_3538b5e4481e_7 (e : Evidence) :
    review check_3538b5e4481e_7 e = .conflict ↔ conflictFacts check_3538b5e4481e_7 e :=
  conflict_iff check_3538b5e4481e_7 e
example : tests check_3538b5e4481e_7 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第十九条（节选）　业主大会会议不得就未公示议题进行表决。
直接禁止行为
-/
def check_2b7f3803d975_19 : Rule := ⟨.direct, "业主大会会议", "", "就未公示议题进行表决"⟩
theorem rule_2b7f3803d975_19 (e : Evidence) :
    review check_2b7f3803d975_19 e = .conflict ↔ conflictFacts check_2b7f3803d975_19 e :=
  conflict_iff check_2b7f3803d975_19 e
example : tests check_2b7f3803d975_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十七条（节选）　禁止消防、救护、警用、工程抢险等特种车辆在非执行紧急任务时使用警报器。
直接禁止行为
-/
def check_3c3f403e91cb_17 : Rule := ⟨.direct, "", "", "消防、救护、警用、工程抢险等特种车辆在非执行紧急任务时使用警报器"⟩
theorem rule_3c3f403e91cb_17 (e : Evidence) :
    review check_3c3f403e91cb_17 e = .conflict ↔ conflictFacts check_3c3f403e91cb_17 e :=
  conflict_iff check_3c3f403e91cb_17 e
example : tests check_3c3f403e91cb_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十六条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采取其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_3c3f403e91cb_26 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采取其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_3c3f403e91cb_26 (e : Evidence) :
    review check_3c3f403e91cb_26 e = .conflict ↔ conflictFacts check_3c3f403e91cb_26 e :=
  conflict_iff check_3c3f403e91cb_26 e
example : tests check_3c3f403e91cb_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十五条（节选）　园林绿化养护过程中产生的枝条、树叶、枯树等绿化垃圾，不得混入生活垃圾投放。
直接禁止行为
-/
def check_29d522835563_35 : Rule := ⟨.direct, "园林绿化养护过程中产生的枝条、树叶、枯树等绿化垃圾，", "", "混入生活垃圾投放"⟩
theorem rule_29d522835563_35 (e : Evidence) :
    review check_29d522835563_35 e = .conflict ↔ conflictFacts check_29d522835563_35 e :=
  conflict_iff check_29d522835563_35 e
example : tests check_29d522835563_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十四条（节选）　禁止在饮用水源保护区内利用渗坑、渗井、裂隙、溶洞以及其他不正当方式排放污染物。
直接禁止行为
-/
def check_12a0eb08ee46_14 : Rule := ⟨.direct, "", "", "在饮用水源保护区内利用渗坑、渗井、裂隙、溶洞以及其他不正当方式排放污染物"⟩
theorem rule_12a0eb08ee46_14 (e : Evidence) :
    review check_12a0eb08ee46_14 e = .conflict ↔ conflictFacts check_12a0eb08ee46_14 e :=
  conflict_iff check_12a0eb08ee46_14 e
example : tests check_12a0eb08ee46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十四条（节选）　受托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
直接禁止行为
-/
def check_def53be66664_14 : Rule := ⟨.direct, "受托单位", "", "转委托或者变相转委托电梯安装、改造、修理业务"⟩
theorem rule_def53be66664_14 (e : Evidence) :
    review check_def53be66664_14 e = .conflict ↔ conflictFacts check_def53be66664_14 e :=
  conflict_iff check_def53be66664_14 e
example : tests check_def53be66664_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十四条（节选）　禁止在法律、法规或者国家有关规定外增设惩戒措施、实施联合惩戒或者加重惩戒。
直接禁止行为
-/
def check_0c87d3256e78_24 : Rule := ⟨.direct, "", "", "在法律、法规或者国家有关规定外增设惩戒措施、实施联合惩戒或者加重惩戒"⟩
theorem rule_0c87d3256e78_24 (e : Evidence) :
    review check_0c87d3256e78_24 e = .conflict ↔ conflictFacts check_0c87d3256e78_24 e :=
  conflict_iff check_0c87d3256e78_24 e
example : tests check_0c87d3256e78_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十三条（节选）　任何单位和个人不得伪造、篡改、违规屏蔽或者删除社会信用信息；
直接禁止行为
-/
def check_0c87d3256e78_33 : Rule := ⟨.direct, "任何单位和个人", "", "伪造、篡改、违规屏蔽或者删除社会信用信息"⟩
theorem rule_0c87d3256e78_33 (e : Evidence) :
    review check_0c87d3256e78_33 e = .conflict ↔ conflictFacts check_0c87d3256e78_33 e :=
  conflict_iff check_0c87d3256e78_33 e
example : tests check_0c87d3256e78_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十一条（节选）　对政府投资建设的科普场馆、设施不得擅自拆除或者改变用途；
擅自行为限制
-/
def check_beb278225c00_31 : Rule := ⟨.unilateral, "对政府投资建设的科普场馆、设施", "擅自", "拆除或者改变用途"⟩
theorem rule_beb278225c00_31 (e : Evidence) :
    review check_beb278225c00_31 e = .conflict ↔ conflictFacts check_beb278225c00_31 e :=
  conflict_iff check_beb278225c00_31 e
example : tests check_beb278225c00_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第八条（节选）　禁止向西湖水域任意排放污水。
直接禁止行为
-/
def check_e397102dc86f_8 : Rule := ⟨.direct, "", "", "向西湖水域任意排放污水"⟩
theorem rule_e397102dc86f_8 (e : Evidence) :
    review check_e397102dc86f_8 e = .conflict ↔ conflictFacts check_e397102dc86f_8 e :=
  conflict_iff check_e397102dc86f_8 e
example : tests check_e397102dc86f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十一条（节选）　禁止向西湖内吐痰、丢抛烟蒂、瓜皮、果壳、纸屑和其他废弃物。
直接禁止行为
-/
def check_e397102dc86f_11 : Rule := ⟨.direct, "", "", "向西湖内吐痰、丢抛烟蒂、瓜皮、果壳、纸屑和其他废弃物"⟩
theorem rule_e397102dc86f_11 (e : Evidence) :
    review check_e397102dc86f_11 e = .conflict ↔ conflictFacts check_e397102dc86f_11 e :=
  conflict_iff check_e397102dc86f_11 e
example : tests check_e397102dc86f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十九条（节选）　禁止非经营性船舶从事或变相从事经营活动。
直接禁止行为
-/
def check_e397102dc86f_19 : Rule := ⟨.direct, "", "", "非经营性船舶从事或变相从事经营活动"⟩
theorem rule_e397102dc86f_19 (e : Evidence) :
    review check_e397102dc86f_19 e = .conflict ↔ conflictFacts check_e397102dc86f_19 e :=
  conflict_iff check_e397102dc86f_19 e
example : tests check_e397102dc86f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十四条（节选）　禁止在西湖内从事经营性养殖活动。
直接禁止行为
-/
def check_e397102dc86f_24 : Rule := ⟨.direct, "", "", "在西湖内从事经营性养殖活动"⟩
theorem rule_e397102dc86f_24 (e : Evidence) :
    review check_e397102dc86f_24 e = .conflict ↔ conflictFacts check_e397102dc86f_24 e :=
  conflict_iff check_e397102dc86f_24 e
example : tests check_e397102dc86f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十二条（节选）　禁止破坏古茶树及其生存的自然环境。
直接禁止行为
-/
def check_102a912afffd_22 : Rule := ⟨.direct, "", "", "破坏古茶树及其生存的自然环境"⟩
theorem rule_102a912afffd_22 (e : Evidence) :
    review check_102a912afffd_22 e = .conflict ↔ conflictFacts check_102a912afffd_22 e :=
  conflict_iff check_102a912afffd_22 e
example : tests check_102a912afffd_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十五条（节选）　西湖龙井茶产区范围内禁止违法开垦林地种茶等行为。
直接禁止行为
-/
def check_102a912afffd_25 : Rule := ⟨.direct, "西湖龙井茶产区范围内", "", "违法开垦林地种茶等行为"⟩
theorem rule_102a912afffd_25 (e : Evidence) :
    review check_102a912afffd_25 e = .conflict ↔ conflictFacts check_102a912afffd_25 e :=
  conflict_iff check_102a912afffd_25 e
example : tests check_102a912afffd_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十二条（节选）　禁止任何单位和个人闲置、荒芜西湖龙井茶基地。
直接禁止行为
-/
def check_175d35d3724c_12 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜西湖龙井茶基地"⟩
theorem rule_175d35d3724c_12 (e : Evidence) :
    review check_175d35d3724c_12 e = .conflict ↔ conflictFacts check_175d35d3724c_12 e :=
  conflict_iff check_175d35d3724c_12 e
example : tests check_175d35d3724c_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十六条（节选）　被检查的单位和个人应如实提供有关情况和资料，不得隐瞒和拒绝。
直接禁止行为
-/
def check_175d35d3724c_16 : Rule := ⟨.direct, "被检查的单位和个人应如实提供有关情况和资料，", "", "隐瞒和拒绝"⟩
theorem rule_175d35d3724c_16 (e : Evidence) :
    review check_175d35d3724c_16 e = .conflict ↔ conflictFacts check_175d35d3724c_16 e :=
  conflict_iff check_175d35d3724c_16 e
example : tests check_175d35d3724c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十一条（节选）　本市范围内禁止燃油助力车通行。
直接禁止行为
-/
def check_77762c64847f_31 : Rule := ⟨.direct, "本市范围内", "", "燃油助力车通行"⟩
theorem rule_77762c64847f_31 (e : Evidence) :
    review check_77762c64847f_31 e = .conflict ↔ conflictFacts check_77762c64847f_31 e :=
  conflict_iff check_77762c64847f_31 e
example : tests check_77762c64847f_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第十六条（节选）　禁止违法利用、占用钱塘江及两岸区域岸线。
直接禁止行为
-/
def check_151e28daca59_16 : Rule := ⟨.direct, "", "", "违法利用、占用钱塘江及两岸区域岸线"⟩
theorem rule_151e28daca59_16 (e : Evidence) :
    review check_151e28daca59_16 e = .conflict ↔ conflictFacts check_151e28daca59_16 e :=
  conflict_iff check_151e28daca59_16 e
example : tests check_151e28daca59_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第十八条（节选）　禁止在钱塘江及两岸区域内的开放水域养殖、投放外来物种或者其他非本地物种种质资源。
直接禁止行为
-/
def check_151e28daca59_18 : Rule := ⟨.direct, "", "", "在钱塘江及两岸区域内的开放水域养殖、投放外来物种或者其他非本地物种种质资源"⟩
theorem rule_151e28daca59_18 (e : Evidence) :
    review check_151e28daca59_18 e = .conflict ↔ conflictFacts check_151e28daca59_18 e :=
  conflict_iff check_151e28daca59_18 e
example : tests check_151e28daca59_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十六条（节选）　急救中心实行二十四小时院前医疗急救服务，不得以任何理由拒绝、推诿或者延误受理呼救服务。
直接禁止行为
-/
def check_599f0ad5879f_16 : Rule := ⟨.direct, "急救中心实行二十四小时院前医疗急救服务，", "", "以任何理由拒绝、推诿或者延误受理呼救服务"⟩
theorem rule_599f0ad5879f_16 (e : Evidence) :
    review check_599f0ad5879f_16 e = .conflict ↔ conflictFacts check_599f0ad5879f_16 e :=
  conflict_iff check_599f0ad5879f_16 e
example : tests check_599f0ad5879f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十四条（节选）　医疗机构不得因费用问题拒绝或者延误院前医疗急救服务。
直接禁止行为
-/
def check_599f0ad5879f_24 : Rule := ⟨.direct, "医疗机构", "", "因费用问题拒绝或者延误院前医疗急救服务"⟩
theorem rule_599f0ad5879f_24 (e : Evidence) :
    review check_599f0ad5879f_24 e = .conflict ↔ conflictFacts check_599f0ad5879f_24 e :=
  conflict_iff check_599f0ad5879f_24 e
example : tests check_599f0ad5879f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十三条（节选）　禁止使用不符合排放标准或者排放明显可见黑烟的非道路移动机械及其发动机。
直接禁止行为
-/
def check_3e7d1a287ad5_13 : Rule := ⟨.direct, "", "", "使用不符合排放标准或者排放明显可见黑烟的非道路移动机械及其发动机"⟩
theorem rule_3e7d1a287ad5_13 (e : Evidence) :
    review check_3e7d1a287ad5_13 e = .conflict ↔ conflictFacts check_3e7d1a287ad5_13 e :=
  conflict_iff check_3e7d1a287ad5_13 e
example : tests check_3e7d1a287ad5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十四条（节选）　禁止生产、进口、销售、使用不符合标准的非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂。
直接禁止行为
-/
def check_3e7d1a287ad5_14 : Rule := ⟨.direct, "", "", "生产、进口、销售、使用不符合标准的非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂"⟩
theorem rule_3e7d1a287ad5_14 (e : Evidence) :
    review check_3e7d1a287ad5_14 e = .conflict ↔ conflictFacts check_3e7d1a287ad5_14 e :=
  conflict_iff check_3e7d1a287ad5_14 e
example : tests check_3e7d1a287ad5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第四条（节选）　禁止家庭暴力。
直接禁止行为
-/
def check_2b9df8162897_4 : Rule := ⟨.direct, "", "", "家庭暴力"⟩
theorem rule_2b9df8162897_4 (e : Evidence) :
    review check_2b9df8162897_4 e = .conflict ↔ conflictFacts check_2b9df8162897_4 e :=
  conflict_iff check_2b9df8162897_4 e
example : tests check_2b9df8162897_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十六条（节选）　禁止以任何名义和方式侵占、出让或变相出让风景名胜资源和风景区土地。
直接禁止行为
-/
def check_c7039608f55f_16 : Rule := ⟨.direct, "", "", "以任何名义和方式侵占、出让或变相出让风景名胜资源和风景区土地"⟩
theorem rule_c7039608f55f_16 (e : Evidence) :
    review check_c7039608f55f_16 e = .conflict ↔ conflictFacts check_c7039608f55f_16 e :=
  conflict_iff check_c7039608f55f_16 e
example : tests check_c7039608f55f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十一条（节选）　禁止在风景区内新建、改建、扩建索道、缆车、大型体育设施和游乐设施、标志性建筑。
直接禁止行为
-/
def check_c7039608f55f_31 : Rule := ⟨.direct, "", "", "在风景区内新建、改建、扩建索道、缆车、大型体育设施和游乐设施、标志性建筑"⟩
theorem rule_c7039608f55f_31 (e : Evidence) :
    review check_c7039608f55f_31 e = .conflict ↔ conflictFacts check_c7039608f55f_31 e :=
  conflict_iff check_c7039608f55f_31 e
example : tests check_c7039608f55f_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十九条（节选）　风景区内暂时保留的建（构）筑物，不得扩建、改建和翻修。
直接禁止行为
-/
def check_c7039608f55f_39 : Rule := ⟨.direct, "风景区内暂时保留的建（构）筑物，", "", "扩建、改建和翻修"⟩
theorem rule_c7039608f55f_39 (e : Evidence) :
    review check_c7039608f55f_39 e = .conflict ↔ conflictFacts check_c7039608f55f_39 e :=
  conflict_iff check_c7039608f55f_39 e
example : tests check_c7039608f55f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十八条（节选）　风景区内建（构）筑物的外墙、屋顶、平台、阳台等处不得设置、堆放、吊挂破坏景观、有碍观瞻的物品。
直接禁止行为
-/
def check_c7039608f55f_48 : Rule := ⟨.direct, "风景区内建（构）筑物的外墙、屋顶、平台、阳台等处", "", "设置、堆放、吊挂破坏景观、有碍观瞻的物品"⟩
theorem rule_c7039608f55f_48 (e : Evidence) :
    review check_c7039608f55f_48 e = .conflict ↔ conflictFacts check_c7039608f55f_48 e :=
  conflict_iff check_c7039608f55f_48 e
example : tests check_c7039608f55f_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十一条（节选）　禁止向湿地公园排放废水、污水以及污水处理尾水。
直接禁止行为
-/
def check_4a4ad3f009f2_21 : Rule := ⟨.direct, "", "", "向湿地公园排放废水、污水以及污水处理尾水"⟩
theorem rule_4a4ad3f009f2_21 (e : Evidence) :
    review check_4a4ad3f009f2_21 e = .conflict ↔ conflictFacts check_4a4ad3f009f2_21 e :=
  conflict_iff check_4a4ad3f009f2_21 e
example : tests check_4a4ad3f009f2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第四十一条（节选）　禁止擅自搭棚、设摊、设点、扩大经营面积等行为。
擅自行为限制
-/
def check_4a4ad3f009f2_41 : Rule := ⟨.unilateral, "", "擅自", "搭棚、设摊、设点、扩大经营面积等行为"⟩
theorem rule_4a4ad3f009f2_41 (e : Evidence) :
    review check_4a4ad3f009f2_41 e = .conflict ↔ conflictFacts check_4a4ad3f009f2_41 e :=
  conflict_iff check_4a4ad3f009f2_41 e
example : tests check_4a4ad3f009f2_41 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第十九条（节选）　天目山保护区内禁止一切野外用火。
直接禁止行为
-/
def check_8ae7a8bb0dd5_19 : Rule := ⟨.direct, "天目山保护区内", "", "一切野外用火"⟩
theorem rule_8ae7a8bb0dd5_19 (e : Evidence) :
    review check_8ae7a8bb0dd5_19 e = .conflict ↔ conflictFacts check_8ae7a8bb0dd5_19 e :=
  conflict_iff check_8ae7a8bb0dd5_19 e
example : tests check_8ae7a8bb0dd5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
