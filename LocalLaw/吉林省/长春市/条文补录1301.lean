import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十五条（节选）　净月潭风景区内禁止设置户外商业广告。
直接禁止行为
-/
def check_af72032b615f_25 : Rule := ⟨.direct, "净月潭风景区内", "", "设置户外商业广告"⟩
theorem rule_af72032b615f_25 (e : Evidence) :
    review check_af72032b615f_25 e = .conflict ↔ conflictFacts check_af72032b615f_25 e :=
  conflict_iff check_af72032b615f_25 e
example : tests check_af72032b615f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第五条（节选）　专门委员会的组成人员不得担任国家行政机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_0aaffe2a5415_5 : Rule := ⟨.direct, "专门委员会的组成人员", "", "担任国家行政机关、审判机关和检察机关的职务"⟩
theorem rule_0aaffe2a5415_5 (e : Evidence) :
    review check_0aaffe2a5415_5 e = .conflict ↔ conflictFacts check_0aaffe2a5415_5 e :=
  conflict_iff check_0aaffe2a5415_5 e
example : tests check_0aaffe2a5415_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第九条（节选）　不得向其工作人员下达或者变相下达对企业实施罚款、没收财物的指标。
直接禁止行为
-/
def check_b9d7096a1780_9 : Rule := ⟨.direct, "", "", "向其工作人员下达或者变相下达对企业实施罚款、没收财物的指标"⟩
theorem rule_b9d7096a1780_9 (e : Evidence) :
    review check_b9d7096a1780_9 e = .conflict ↔ conflictFacts check_b9d7096a1780_9 e :=
  conflict_iff check_b9d7096a1780_9 e
example : tests check_b9d7096a1780_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十五条（节选）　在伊通河城区段管理范围内，禁止堆放、倾倒、掩埋污染水体的物体和直接排放工业废水及生活污水。
直接禁止行为
-/
def check_e9fe6c53d35b_15 : Rule := ⟨.direct, "在伊通河城区段管理范围内，", "", "堆放、倾倒、掩埋污染水体的物体和直接排放工业废水及生活污水"⟩
theorem rule_e9fe6c53d35b_15 (e : Evidence) :
    review check_e9fe6c53d35b_15 e = .conflict ↔ conflictFacts check_e9fe6c53d35b_15 e :=
  conflict_iff check_e9fe6c53d35b_15 e
example : tests check_e9fe6c53d35b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十八条（节选）　禁止从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_e9fe6c53d35b_18 : Rule := ⟨.direct, "", "", "从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_e9fe6c53d35b_18 (e : Evidence) :
    review check_e9fe6c53d35b_18 e = .conflict ↔ conflictFacts check_e9fe6c53d35b_18 e :=
  conflict_iff check_e9fe6c53d35b_18 e
example : tests check_e9fe6c53d35b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十七条（节选）　大型企业不得利用优势地位拖欠中小企业账款。
直接禁止行为
-/
def check_45549668c7df_17 : Rule := ⟨.direct, "大型企业", "", "利用优势地位拖欠中小企业账款"⟩
theorem rule_45549668c7df_17 (e : Evidence) :
    review check_45549668c7df_17 e = .conflict ↔ conflictFacts check_45549668c7df_17 e :=
  conflict_iff check_45549668c7df_17 e
example : tests check_45549668c7df_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十二条（节选）　禁止将政府部门的核查义务转嫁给经营主体。
直接禁止行为
-/
def check_45549668c7df_22 : Rule := ⟨.direct, "", "", "将政府部门的核查义务转嫁给经营主体"⟩
theorem rule_45549668c7df_22 (e : Evidence) :
    review check_45549668c7df_22 e = .conflict ↔ conflictFacts check_45549668c7df_22 e :=
  conflict_iff check_45549668c7df_22 e
example : tests check_45549668c7df_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十六条（节选）　禁止以非行政许可审批为名变相设定行政许可。
直接禁止行为
-/
def check_45549668c7df_66 : Rule := ⟨.direct, "", "", "以非行政许可审批为名变相设定行政许可"⟩
theorem rule_45549668c7df_66 (e : Evidence) :
    review check_45549668c7df_66 e = .conflict ↔ conflictFacts check_45549668c7df_66 e :=
  conflict_iff check_45549668c7df_66 e
example : tests check_45549668c7df_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十条（节选）　房地产开发企业、房地产中介服务机构在销售住房时不得阻挠、拒绝购房人选择住房公积金贷款。
直接禁止行为
-/
def check_d5befb561a8b_30 : Rule := ⟨.direct, "房地产开发企业、房地产中介服务机构在销售住房时", "", "阻挠、拒绝购房人选择住房公积金贷款"⟩
theorem rule_d5befb561a8b_30 (e : Evidence) :
    review check_d5befb561a8b_30 e = .conflict ↔ conflictFacts check_d5befb561a8b_30 e :=
  conflict_iff check_d5befb561a8b_30 e
example : tests check_d5befb561a8b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十二条（节选）　禁止无证或者超越资质规定的经营范围承担城市供水工程的设计、施工和监理任务。
直接禁止行为
-/
def check_7b8391d0e3f8_12 : Rule := ⟨.direct, "", "", "无证或者超越资质规定的经营范围承担城市供水工程的设计、施工和监理任务"⟩
theorem rule_7b8391d0e3f8_12 (e : Evidence) :
    review check_7b8391d0e3f8_12 e = .conflict ↔ conflictFacts check_7b8391d0e3f8_12 e :=
  conflict_iff check_7b8391d0e3f8_12 e
example : tests check_7b8391d0e3f8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十三条（节选）　禁止擅自将自建设施供水管网系统与城市公共供水管网系统连接。
擅自行为限制
-/
def check_7b8391d0e3f8_23 : Rule := ⟨.unilateral, "", "擅自", "将自建设施供水管网系统与城市公共供水管网系统连接"⟩
theorem rule_7b8391d0e3f8_23 (e : Evidence) :
    review check_7b8391d0e3f8_23 e = .conflict ↔ conflictFacts check_7b8391d0e3f8_23 e :=
  conflict_iff check_7b8391d0e3f8_23 e
example : tests check_7b8391d0e3f8_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十八条（节选）　二次供水贮水箱（池）的溢流管和排污管不得与排水设施直接连接；
直接禁止行为
-/
def check_7b8391d0e3f8_28 : Rule := ⟨.direct, "二次供水贮水箱（池）的溢流管和排污管", "", "与排水设施直接连接"⟩
theorem rule_7b8391d0e3f8_28 (e : Evidence) :
    review check_7b8391d0e3f8_28 e = .conflict ↔ conflictFacts check_7b8391d0e3f8_28 e :=
  conflict_iff check_7b8391d0e3f8_28 e
example : tests check_7b8391d0e3f8_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十二条（节选）　城市供水企业不得擅自制定或者变更水价。
擅自行为限制
-/
def check_7b8391d0e3f8_42 : Rule := ⟨.unilateral, "城市供水企业", "擅自", "制定或者变更水价"⟩
theorem rule_7b8391d0e3f8_42 (e : Evidence) :
    review check_7b8391d0e3f8_42 e = .conflict ↔ conflictFacts check_7b8391d0e3f8_42 e :=
  conflict_iff check_7b8391d0e3f8_42 e
example : tests check_7b8391d0e3f8_42 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十九条（节选）　物业服务企业或者其他负有管理职责的单位，不得以用户欠交物业管理费用或者其他原因中止对用户的供水。
直接禁止行为
-/
def check_7b8391d0e3f8_49 : Rule := ⟨.direct, "物业服务企业或者其他负有管理职责的单位，", "", "以用户欠交物业管理费用或者其他原因中止对用户的供水"⟩
theorem rule_7b8391d0e3f8_49 (e : Evidence) :
    review check_7b8391d0e3f8_49 e = .conflict ↔ conflictFacts check_7b8391d0e3f8_49 e :=
  conflict_iff check_7b8391d0e3f8_49 e
example : tests check_7b8391d0e3f8_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第九条（节选）　保护老年人的人身自由和人格尊严，禁止歧视、诽谤、谩骂、侮辱、殴打、虐待、遗弃老年人。
直接禁止行为
-/
def check_80470668d3a0_9 : Rule := ⟨.direct, "保护老年人的人身自由和人格尊严，", "", "歧视、诽谤、谩骂、侮辱、殴打、虐待、遗弃老年人"⟩
theorem rule_80470668d3a0_9 (e : Evidence) :
    review check_80470668d3a0_9 e = .conflict ↔ conflictFacts check_80470668d3a0_9 e :=
  conflict_iff check_80470668d3a0_9 e
example : tests check_80470668d3a0_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十四条（节选）　保护老年人的知识产权，任何单位和公民不得剽窃或仿冒老年人的智力成果。
直接禁止行为
-/
def check_80470668d3a0_14 : Rule := ⟨.direct, "保护老年人的知识产权，任何单位和公民", "", "剽窃或仿冒老年人的智力成果"⟩
theorem rule_80470668d3a0_14 (e : Evidence) :
    review check_80470668d3a0_14 e = .conflict ↔ conflictFacts check_80470668d3a0_14 e :=
  conflict_iff check_80470668d3a0_14 e
example : tests check_80470668d3a0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十五条（节选）　保护老年人的政治权利，任何单位和公民不得限制老年人参加政治和社会活动。
直接禁止行为
-/
def check_80470668d3a0_15 : Rule := ⟨.direct, "保护老年人的政治权利，任何单位和公民", "", "限制老年人参加政治和社会活动"⟩
theorem rule_80470668d3a0_15 (e : Evidence) :
    review check_80470668d3a0_15 e = .conflict ↔ conflictFacts check_80470668d3a0_15 e :=
  conflict_iff check_80470668d3a0_15 e
example : tests check_80470668d3a0_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第二十一条（节选）　公园内严禁设立与公园功能无关的餐馆、旅馆、茶馆、会所等。
直接禁止行为
-/
def check_5dd8178d2b35_21 : Rule := ⟨.direct, "公园内", "", "设立与公园功能无关的餐馆、旅馆、茶馆、会所等"⟩
theorem rule_5dd8178d2b35_21 (e : Evidence) :
    review check_5dd8178d2b35_21 e = .conflict ↔ conflictFacts check_5dd8178d2b35_21 e :=
  conflict_iff check_5dd8178d2b35_21 e
example : tests check_5dd8178d2b35_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第十九条（节选）　禁止伪造、变造或者转让养犬证、犬只免疫证、电子犬牌。
直接禁止行为
-/
def check_f608e370159b_19 : Rule := ⟨.direct, "", "", "伪造、变造或者转让养犬证、犬只免疫证、电子犬牌"⟩
theorem rule_f608e370159b_19 (e : Evidence) :
    review check_f608e370159b_19 e = .conflict ↔ conflictFacts check_f608e370159b_19 e :=
  conflict_iff check_f608e370159b_19 e
example : tests check_f608e370159b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十四条（节选）　用于农业技术推广的资金，任何单位或个人不得截留和挪用。
直接禁止行为
-/
def check_f2cfa542b52f_24 : Rule := ⟨.direct, "用于农业技术推广的资金，任何单位或个人", "", "截留和挪用"⟩
theorem rule_f2cfa542b52f_24 (e : Evidence) :
    review check_f2cfa542b52f_24 e = .conflict ↔ conflictFacts check_f2cfa542b52f_24 e :=
  conflict_iff check_f2cfa542b52f_24 e
example : tests check_f2cfa542b52f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十八条（节选）　农业机械科学研究、技术推广和教育培训机构的试验基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人不得侵占和破坏。
直接禁止行为
-/
def check_9a302beea501_28 : Rule := ⟨.direct, "农业机械科学研究、技术推广和教育培训机构的试验基地、服务设施、生产资料以及其他资产受法律保护，任何单位和个人", "", "侵占和破坏"⟩
theorem rule_9a302beea501_28 (e : Evidence) :
    review check_9a302beea501_28 e = .conflict ↔ conflictFacts check_9a302beea501_28 e :=
  conflict_iff check_9a302beea501_28 e
example : tests check_9a302beea501_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十一条（节选）　在能够满足用水需求的规模化供水工程覆盖区域内，不得新建抽取地下水的经营性供水工程。
直接禁止行为
-/
def check_6c3174938729_11 : Rule := ⟨.direct, "在能够满足用水需求的规模化供水工程覆盖区域内，", "", "新建抽取地下水的经营性供水工程"⟩
theorem rule_6c3174938729_11 (e : Evidence) :
    review check_6c3174938729_11 e = .conflict ↔ conflictFacts check_6c3174938729_11 e :=
  conflict_iff check_6c3174938729_11 e
example : tests check_6c3174938729_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十三条（节选）　禁止违法露天焚烧秸秆。
直接禁止行为
-/
def check_b66879de6dcf_43 : Rule := ⟨.direct, "", "", "违法露天焚烧秸秆"⟩
theorem rule_b66879de6dcf_43 (e : Evidence) :
    review check_b66879de6dcf_43 e = .conflict ↔ conflictFacts check_b66879de6dcf_43 e :=
  conflict_iff check_b66879de6dcf_43 e
example : tests check_b66879de6dcf_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十一条（节选）　禁止擅自关闭、闲置、拆除危险废物污染环境防治设施、场所；
擅自行为限制
-/
def check_2f418fe841d4_11 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置、拆除危险废物污染环境防治设施、场所"⟩
theorem rule_2f418fe841d4_11 (e : Evidence) :
    review check_2f418fe841d4_11 e = .conflict ↔ conflictFacts check_2f418fe841d4_11 e :=
  conflict_iff check_2f418fe841d4_11 e
example : tests check_2f418fe841d4_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十二条（节选）　禁止无危险废物经营许可证或者未按照危险废物经营许可证规定从事危险废物收集、贮存、利用、处置的经营活动。
直接禁止行为
-/
def check_2f418fe841d4_12 : Rule := ⟨.direct, "", "", "无危险废物经营许可证或者未按照危险废物经营许可证规定从事危险废物收集、贮存、利用、处置的经营活动"⟩
theorem rule_2f418fe841d4_12 (e : Evidence) :
    review check_2f418fe841d4_12 e = .conflict ↔ conflictFacts check_2f418fe841d4_12 e :=
  conflict_iff check_2f418fe841d4_12 e
example : tests check_2f418fe841d4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十八条（节选）　禁止任何单位和个人制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_30883d445a01_18 : Rule := ⟨.direct, "", "", "任何单位和个人制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息"⟩
theorem rule_30883d445a01_18 (e : Evidence) :
    review check_30883d445a01_18 e = .conflict ↔ conflictFacts check_30883d445a01_18 e :=
  conflict_iff check_30883d445a01_18 e
example : tests check_30883d445a01_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第七条（节选）　禁止地震安全性评价单位以其他地震安全性评价单位的名义承揽地震安全性评价业务。
直接禁止行为
-/
def check_2a6b89065aaa_7 : Rule := ⟨.direct, "", "", "地震安全性评价单位以其他地震安全性评价单位的名义承揽地震安全性评价业务"⟩
theorem rule_2a6b89065aaa_7 (e : Evidence) :
    review check_2a6b89065aaa_7 e = .conflict ↔ conflictFacts check_2a6b89065aaa_7 e :=
  conflict_iff check_2a6b89065aaa_7 e
example : tests check_2a6b89065aaa_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十一条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_5152916e18a2_31 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_5152916e18a2_31 (e : Evidence) :
    review check_5152916e18a2_31 e = .conflict ↔ conflictFacts check_5152916e18a2_31 e :=
  conflict_iff check_5152916e18a2_31 e
example : tests check_5152916e18a2_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十条（节选）　城市新区开发、旧城改造、道路建设等不得占用规划预留的城市供热设施用地。
直接禁止行为
-/
def check_50454684dd2d_10 : Rule := ⟨.direct, "城市新区开发、旧城改造、道路建设等", "", "占用规划预留的城市供热设施用地"⟩
theorem rule_50454684dd2d_10 (e : Evidence) :
    review check_50454684dd2d_10 e = .conflict ↔ conflictFacts check_50454684dd2d_10 e :=
  conflict_iff check_50454684dd2d_10 e
example : tests check_50454684dd2d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十四条（节选）　新建、扩建、改建工程，不得影响供热设施安全。
直接禁止行为
-/
def check_50454684dd2d_44 : Rule := ⟨.direct, "新建、扩建、改建工程，", "", "影响供热设施安全"⟩
theorem rule_50454684dd2d_44 (e : Evidence) :
    review check_50454684dd2d_44 e = .conflict ↔ conflictFacts check_50454684dd2d_44 e :=
  conflict_iff check_50454684dd2d_44 e
example : tests check_50454684dd2d_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十一条（节选）　不得要求对同一项目进行重复检测。
直接禁止行为
-/
def check_73c706626289_31 : Rule := ⟨.direct, "", "", "要求对同一项目进行重复检测"⟩
theorem rule_73c706626289_31 (e : Evidence) :
    review check_73c706626289_31 e = .conflict ↔ conflictFacts check_73c706626289_31 e :=
  conflict_iff check_73c706626289_31 e
example : tests check_73c706626289_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第八条（节选）　出租汽车经营者和从业人员的权益受法律保护，任何单位和个人不得向经营者及其从业人员乱收费、乱摊派、乱罚款或者越权处罚。
直接禁止行为
-/
def check_8fad988accee_8 : Rule := ⟨.direct, "出租汽车经营者和从业人员的权益受法律保护，任何单位和个人", "", "向经营者及其从业人员乱收费、乱摊派、乱罚款或者越权处罚"⟩
theorem rule_8fad988accee_8 (e : Evidence) :
    review check_8fad988accee_8 e = .conflict ↔ conflictFacts check_8fad988accee_8 e :=
  conflict_iff check_8fad988accee_8 e
example : tests check_8fad988accee_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第十六条（节选）　出租汽车经营权号牌、经营资格证书、车辆营运证和驾驶员客运资格证件，不得转借、涂改和伪造。
直接禁止行为
-/
def check_8fad988accee_16 : Rule := ⟨.direct, "出租汽车经营权号牌、经营资格证书、车辆营运证和驾驶员客运资格证件，", "", "转借、涂改和伪造"⟩
theorem rule_8fad988accee_16 (e : Evidence) :
    review check_8fad988accee_16 e = .conflict ↔ conflictFacts check_8fad988accee_16 e :=
  conflict_iff check_8fad988accee_16 e
example : tests check_8fad988accee_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十一条（节选）　租赁车辆不得张贴运价标签、悬挂顶灯、安装计价器和喷涂门徽。
直接禁止行为
-/
def check_8fad988accee_21 : Rule := ⟨.direct, "租赁车辆", "", "张贴运价标签、悬挂顶灯、安装计价器和喷涂门徽"⟩
theorem rule_8fad988accee_21 (e : Evidence) :
    review check_8fad988accee_21 e = .conflict ↔ conflictFacts check_8fad988accee_21 e :=
  conflict_iff check_8fad988accee_21 e
example : tests check_8fad988accee_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十六条（节选）　外地出租汽车不得从事起、讫点和驻点均在本市的客运经营活动。
直接禁止行为
-/
def check_8fad988accee_26 : Rule := ⟨.direct, "外地出租汽车", "", "从事起、讫点和驻点均在本市的客运经营活动"⟩
theorem rule_8fad988accee_26 (e : Evidence) :
    review check_8fad988accee_26 e = .conflict ↔ conflictFacts check_8fad988accee_26 e :=
  conflict_iff check_8fad988accee_26 e
example : tests check_8fad988accee_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十七条（节选）　厨房、卫生间、阳台、过道、地下储藏室、车库等非居住空间，不得单独出租用于居住。
直接禁止行为
-/
def check_264a0976f5e9_27 : Rule := ⟨.direct, "厨房、卫生间、阳台、过道、地下储藏室、车库等非居住空间，", "", "单独出租用于居住"⟩
theorem rule_264a0976f5e9_27 (e : Evidence) :
    review check_264a0976f5e9_27 e = .conflict ↔ conflictFacts check_264a0976f5e9_27 e :=
  conflict_iff check_264a0976f5e9_27 e
example : tests check_264a0976f5e9_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十条（节选）　项目资本金实行专款专用，不得挪作他用。
直接禁止行为
-/
def check_f1305c0c50b3_20 : Rule := ⟨.direct, "项目资本金实行专款专用，", "", "挪作他用"⟩
theorem rule_f1305c0c50b3_20 (e : Evidence) :
    review check_f1305c0c50b3_20 e = .conflict ↔ conflictFacts check_f1305c0c50b3_20 e :=
  conflict_iff check_f1305c0c50b3_20 e
example : tests check_f1305c0c50b3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十四条（节选）　房屋安全鉴定机构不得出具虚假报告。
直接禁止行为
-/
def check_f9676546c285_14 : Rule := ⟨.direct, "房屋安全鉴定机构", "", "出具虚假报告"⟩
theorem rule_f9676546c285_14 (e : Evidence) :
    review check_f9676546c285_14 e = .conflict ↔ conflictFacts check_f9676546c285_14 e :=
  conflict_iff check_f9676546c285_14 e
example : tests check_f9676546c285_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十三条（节选）　严禁常流水。
直接禁止行为
-/
def check_fcab172d4a99_23 : Rule := ⟨.direct, "", "", "常流水"⟩
theorem rule_fcab172d4a99_23 (e : Evidence) :
    review check_fcab172d4a99_23 e = .conflict ↔ conflictFacts check_fcab172d4a99_23 e :=
  conflict_iff check_fcab172d4a99_23 e
example : tests check_fcab172d4a99_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十六条（节选）　任何单位和个人未经批准不得使用市政供水浇灌菜地、苗圃、果园和农田。
须事先取得批准
-/
def check_fcab172d4a99_26 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "使用市政供水浇灌菜地、苗圃、果园和农田"⟩
theorem rule_fcab172d4a99_26 (e : Evidence) :
    review check_fcab172d4a99_26 e = .conflict ↔ conflictFacts check_fcab172d4a99_26 e :=
  conflict_iff check_fcab172d4a99_26 e
example : tests check_fcab172d4a99_26 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十五条（节选）　幼儿园及其他教育、培训机构不得以任何形式对学龄前儿童教授小学教材内容、布置家庭作业。
直接禁止行为
-/
def check_d9106782bc39_25 : Rule := ⟨.direct, "幼儿园及其他教育、培训机构", "", "以任何形式对学龄前儿童教授小学教材内容、布置家庭作业"⟩
theorem rule_d9106782bc39_25 (e : Evidence) :
    review check_d9106782bc39_25 e = .conflict ↔ conflictFacts check_d9106782bc39_25 e :=
  conflict_iff check_d9106782bc39_25 e
example : tests check_d9106782bc39_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第二十七条（节选）　出租汽车经营许可证件、车辆运营许可证件、驾驶员从业资格证，不得伪造、变造和转借。
直接禁止行为
-/
def check_b03e8c085231_27 : Rule := ⟨.direct, "出租汽车经营许可证件、车辆运营许可证件、驾驶员从业资格证，", "", "伪造、变造和转借"⟩
theorem rule_b03e8c085231_27 (e : Evidence) :
    review check_b03e8c085231_27 e = .conflict ↔ conflictFacts check_b03e8c085231_27 e :=
  conflict_iff check_b03e8c085231_27 e
example : tests check_b03e8c085231_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第三十九条（节选）　禁止出租汽车从事道路旅客班线运输经营。
直接禁止行为
-/
def check_b03e8c085231_39 : Rule := ⟨.direct, "", "", "出租汽车从事道路旅客班线运输经营"⟩
theorem rule_b03e8c085231_39 (e : Evidence) :
    review check_b03e8c085231_39 e = .conflict ↔ conflictFacts check_b03e8c085231_39 e :=
  conflict_iff check_b03e8c085231_39 e
example : tests check_b03e8c085231_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十五条（节选）　禁止在道路两侧及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者悬挂物品。
直接禁止行为
-/
def check_19bd959a2791_25 : Rule := ⟨.direct, "", "", "在道路两侧及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者悬挂物品"⟩
theorem rule_19bd959a2791_25 (e : Evidence) :
    review check_19bd959a2791_25 e = .conflict ↔ conflictFacts check_19bd959a2791_25 e :=
  conflict_iff check_19bd959a2791_25 e
example : tests check_19bd959a2791_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十四条（节选）　城市地下管线上方，任何单位和个人不得擅自建设临时或者永久的建筑物、构筑物。
擅自行为限制
-/
def check_232aed0c9b24_14 : Rule := ⟨.unilateral, "城市地下管线上方，任何单位和个人", "擅自", "建设临时或者永久的建筑物、构筑物"⟩
theorem rule_232aed0c9b24_14 (e : Evidence) :
    review check_232aed0c9b24_14 e = .conflict ↔ conflictFacts check_232aed0c9b24_14 e :=
  conflict_iff check_232aed0c9b24_14 e
example : tests check_232aed0c9b24_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十四条（节选）　在市区内，禁止在施工现场搅拌混凝土和砂浆。
直接禁止行为
-/
def check_5123af847c24_14 : Rule := ⟨.direct, "在市区内，", "", "在施工现场搅拌混凝土和砂浆"⟩
theorem rule_5123af847c24_14 (e : Evidence) :
    review check_5123af847c24_14 e = .conflict ↔ conflictFacts check_5123af847c24_14 e :=
  conflict_iff check_5123af847c24_14 e
example : tests check_5123af847c24_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十二条（节选）　已向公众开放的博物馆、参观游览场所等不可移动文物，不得擅自改变其用途；
擅自行为限制
-/
def check_5308d29a92f2_22 : Rule := ⟨.unilateral, "已向公众开放的博物馆、参观游览场所等不可移动文物，", "擅自", "改变其用途"⟩
theorem rule_5308d29a92f2_22 (e : Evidence) :
    review check_5308d29a92f2_22 e = .conflict ↔ conflictFacts check_5308d29a92f2_22 e :=
  conflict_iff check_5308d29a92f2_22 e
example : tests check_5308d29a92f2_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十五条（节选）　档案库房不得靠近污染源和存有易燃、易爆物品的场所。
直接禁止行为
-/
def check_9ee2f44c6a15_15 : Rule := ⟨.direct, "档案库房", "", "靠近污染源和存有易燃、易爆物品的场所"⟩
theorem rule_9ee2f44c6a15_15 (e : Evidence) :
    review check_9ee2f44c6a15_15 e = .conflict ↔ conflictFacts check_9ee2f44c6a15_15 e :=
  conflict_iff check_9ee2f44c6a15_15 e
example : tests check_9ee2f44c6a15_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十五条（节选）　任何人不得损毁、窃取、涂改、伪造档案。
直接禁止行为
-/
def check_9ee2f44c6a15_35 : Rule := ⟨.direct, "任何人", "", "损毁、窃取、涂改、伪造档案"⟩
theorem rule_9ee2f44c6a15_35 (e : Evidence) :
    review check_9ee2f44c6a15_35 e = .conflict ↔ conflictFacts check_9ee2f44c6a15_35 e :=
  conflict_iff check_9ee2f44c6a15_35 e
example : tests check_9ee2f44c6a15_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十一条（节选）　严禁滥砍、盗伐及哄抢林木。
直接禁止行为
-/
def check_08b28a7c83e7_21 : Rule := ⟨.direct, "", "", "滥砍、盗伐及哄抢林木"⟩
theorem rule_08b28a7c83e7_21 (e : Evidence) :
    review check_08b28a7c83e7_21 e = .conflict ↔ conflictFacts check_08b28a7c83e7_21 e :=
  conflict_iff check_08b28a7c83e7_21 e
example : tests check_08b28a7c83e7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十六条（节选）　禁止擅自在林地内开垦、采石、采砂、采土、采矿等破坏林地行为。
擅自行为限制
-/
def check_08b28a7c83e7_26 : Rule := ⟨.unilateral, "", "擅自", "在林地内开垦、采石、采砂、采土、采矿等破坏林地行为"⟩
theorem rule_08b28a7c83e7_26 (e : Evidence) :
    review check_08b28a7c83e7_26 e = .conflict ↔ conflictFacts check_08b28a7c83e7_26 e :=
  conflict_iff check_08b28a7c83e7_26 e
example : tests check_08b28a7c83e7_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第三十三条（节选）　森林公园、防护林、母树林、林木种子园各林业科研用地，不得占用、征用。
直接禁止行为
-/
def check_08b28a7c83e7_33 : Rule := ⟨.direct, "森林公园、防护林、母树林、林木种子园各林业科研用地，", "", "占用、征用"⟩
theorem rule_08b28a7c83e7_33 (e : Evidence) :
    review check_08b28a7c83e7_33 e = .conflict ↔ conflictFacts check_08b28a7c83e7_33 e :=
  conflict_iff check_08b28a7c83e7_33 e
example : tests check_08b28a7c83e7_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第三十五条（节选）　采伐限额只限当年使用，不得结转下年。
直接禁止行为
-/
def check_08b28a7c83e7_35 : Rule := ⟨.direct, "采伐限额只限当年使用，", "", "结转下年"⟩
theorem rule_08b28a7c83e7_35 (e : Evidence) :
    review check_08b28a7c83e7_35 e = .conflict ↔ conflictFacts check_08b28a7c83e7_35 e :=
  conflict_iff check_08b28a7c83e7_35 e
example : tests check_08b28a7c83e7_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十五条（节选）　严禁擅自拆除、更换量水设施。
擅自行为限制
-/
def check_16ca5008cc00_25 : Rule := ⟨.unilateral, "", "擅自", "拆除、更换量水设施"⟩
theorem rule_16ca5008cc00_25 (e : Evidence) :
    review check_16ca5008cc00_25 e = .conflict ↔ conflictFacts check_16ca5008cc00_25 e :=
  conflict_iff check_16ca5008cc00_25 e
example : tests check_16ca5008cc00_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十条（节选）　禁止任何单位和个人闲置、荒芜永久基本农田。
直接禁止行为
-/
def check_ed6aa9107147_20 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜永久基本农田"⟩
theorem rule_ed6aa9107147_20 (e : Evidence) :
    review check_ed6aa9107147_20 e = .conflict ↔ conflictFacts check_ed6aa9107147_20 e :=
  conflict_iff check_ed6aa9107147_20 e
example : tests check_ed6aa9107147_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十八条（节选）　实行生活垃圾分类管理的区域，禁止将厨余垃圾运输至生活垃圾焚烧发电厂或者生活垃圾填埋场处置。
直接禁止行为
-/
def check_37a5d2476fb6_28 : Rule := ⟨.direct, "实行生活垃圾分类管理的区域，", "", "将厨余垃圾运输至生活垃圾焚烧发电厂或者生活垃圾填埋场处置"⟩
theorem rule_37a5d2476fb6_28 (e : Evidence) :
    review check_37a5d2476fb6_28 e = .conflict ↔ conflictFacts check_37a5d2476fb6_28 e :=
  conflict_iff check_37a5d2476fb6_28 e
example : tests check_37a5d2476fb6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十五条（节选）　从事心理治疗的人员不得在医疗机构以外开展心理治疗活动；
直接禁止行为
-/
def check_8107e6000256_25 : Rule := ⟨.direct, "从事心理治疗的人员", "", "在医疗机构以外开展心理治疗活动"⟩
theorem rule_8107e6000256_25 (e : Evidence) :
    review check_8107e6000256_25 e = .conflict ↔ conflictFacts check_8107e6000256_25 e :=
  conflict_iff check_8107e6000256_25 e
example : tests check_8107e6000256_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十八条（节选）　下级地方统计调查项目的主要内容不得与上级地方统计调查项目的内容重复、矛盾。
直接禁止行为
-/
def check_b878de13e74a_18 : Rule := ⟨.direct, "下级地方统计调查项目的主要内容", "", "与上级地方统计调查项目的内容重复、矛盾"⟩
theorem rule_b878de13e74a_18 (e : Evidence) :
    review check_b878de13e74a_18 e = .conflict ↔ conflictFacts check_b878de13e74a_18 e :=
  conflict_iff check_b878de13e74a_18 e
example : tests check_b878de13e74a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十三条（节选）　子女以及其他亲属不得干涉老年人离婚、再婚及其婚后的生活。
直接禁止行为
-/
def check_9463d9cc8fa7_13 : Rule := ⟨.direct, "子女以及其他亲属", "", "干涉老年人离婚、再婚及其婚后的生活"⟩
theorem rule_9463d9cc8fa7_13 (e : Evidence) :
    review check_9463d9cc8fa7_13 e = .conflict ↔ conflictFacts check_9463d9cc8fa7_13 e :=
  conflict_iff check_9463d9cc8fa7_13 e
example : tests check_9463d9cc8fa7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十五条（节选）　赡养人不得以任何方式侵犯老年人的土地承包经营权。
直接禁止行为
-/
def check_9463d9cc8fa7_15 : Rule := ⟨.direct, "赡养人", "", "以任何方式侵犯老年人的土地承包经营权"⟩
theorem rule_9463d9cc8fa7_15 (e : Evidence) :
    review check_9463d9cc8fa7_15 e = .conflict ↔ conflictFacts check_9463d9cc8fa7_15 e :=
  conflict_iff check_9463d9cc8fa7_15 e
example : tests check_9463d9cc8fa7_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十一条（节选）　畜禽屠宰厂(场)的急宰间、屠宰间、分割间、贮肉间，禁止存放与屠宰活动无关的物品。
直接禁止行为
-/
def check_d77b6c85b624_11 : Rule := ⟨.direct, "畜禽屠宰厂(场)的急宰间、屠宰间、分割间、贮肉间，", "", "存放与屠宰活动无关的物品"⟩
theorem rule_d77b6c85b624_11 (e : Evidence) :
    review check_d77b6c85b624_11 e = .conflict ↔ conflictFacts check_d77b6c85b624_11 e :=
  conflict_iff check_d77b6c85b624_11 e
example : tests check_d77b6c85b624_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十九条（节选）　收取的超计划加价水费，任何单位和个人不得截留、挪用。
直接禁止行为
-/
def check_3cc866b87cd9_19 : Rule := ⟨.direct, "收取的超计划加价水费，任何单位和个人", "", "截留、挪用"⟩
theorem rule_3cc866b87cd9_19 (e : Evidence) :
    review check_3cc866b87cd9_19 e = .conflict ↔ conflictFacts check_3cc866b87cd9_19 e :=
  conflict_iff check_3cc866b87cd9_19 e
example : tests check_3cc866b87cd9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十条（节选）　禁止生产、进口、销售、使用国家明令淘汰或者不符合强制性用水效率标准的用水产品、设备；
直接禁止行为
-/
def check_3cc866b87cd9_30 : Rule := ⟨.direct, "", "", "生产、进口、销售、使用国家明令淘汰或者不符合强制性用水效率标准的用水产品、设备"⟩
theorem rule_3cc866b87cd9_30 (e : Evidence) :
    review check_3cc866b87cd9_30 e = .conflict ↔ conflictFacts check_3cc866b87cd9_30 e :=
  conflict_iff check_3cc866b87cd9_30 e
example : tests check_3cc866b87cd9_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十四条（节选）　流域非规模化畜禽养殖经营者不得倾倒、堆放、丢弃、遗撒畜禽养殖废弃物；
直接禁止行为
-/
def check_a5f58f2ad871_14 : Rule := ⟨.direct, "流域非规模化畜禽养殖经营者", "", "倾倒、堆放、丢弃、遗撒畜禽养殖废弃物"⟩
theorem rule_a5f58f2ad871_14 (e : Evidence) :
    review check_a5f58f2ad871_14 e = .conflict ↔ conflictFacts check_a5f58f2ad871_14 e :=
  conflict_iff check_a5f58f2ad871_14 e
example : tests check_a5f58f2ad871_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十五条（节选）　邮政企业不得利用邮政专用车辆从事邮件运递以外的经营性活动。
直接禁止行为
-/
def check_ecc38452e79c_25 : Rule := ⟨.direct, "邮政企业", "", "利用邮政专用车辆从事邮件运递以外的经营性活动"⟩
theorem rule_ecc38452e79c_25 (e : Evidence) :
    review check_ecc38452e79c_25 e = .conflict ↔ conflictFacts check_ecc38452e79c_25 e :=
  conflict_iff check_ecc38452e79c_25 e
example : tests check_ecc38452e79c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第二十条（节选）　禁止以食用家畜家禽的名义食用野生动物。
直接禁止行为
-/
def check_0c94c44f86b9_20 : Rule := ⟨.direct, "", "", "以食用家畜家禽的名义食用野生动物"⟩
theorem rule_0c94c44f86b9_20 (e : Evidence) :
    review check_0c94c44f86b9_20 e = .conflict ↔ conflictFacts check_0c94c44f86b9_20 e :=
  conflict_iff check_0c94c44f86b9_20 e
example : tests check_0c94c44f86b9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十五条（节选）　在饮用水水源保护区内，任何单位和个人不得从事破坏和污染饮用水水源保护区生态环境的活动。
直接禁止行为
-/
def check_1be11c7ab170_15 : Rule := ⟨.direct, "在饮用水水源保护区内，任何单位和个人", "", "从事破坏和污染饮用水水源保护区生态环境的活动"⟩
theorem rule_1be11c7ab170_15 (e : Evidence) :
    review check_1be11c7ab170_15 e = .conflict ↔ conflictFacts check_1be11c7ab170_15 e :=
  conflict_iff check_1be11c7ab170_15 e
example : tests check_1be11c7ab170_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十八条（节选）　高新区内企业和其他市场主体的商业秘密受法律保护，任何组织和个人不得以任何方式侵犯他人的商业秘密。
直接禁止行为
-/
def check_4604e8b75234_18 : Rule := ⟨.direct, "高新区内企业和其他市场主体的商业秘密受法律保护，任何组织和个人", "", "以任何方式侵犯他人的商业秘密"⟩
theorem rule_4604e8b75234_18 (e : Evidence) :
    review check_4604e8b75234_18 e = .conflict ↔ conflictFacts check_4604e8b75234_18 e :=
  conflict_iff check_4604e8b75234_18 e
example : tests check_4604e8b75234_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十九条（节选）　禁止在高新区内设立污染环境以及其他有碍可持续发展的企业和建设项目。
直接禁止行为
-/
def check_4604e8b75234_49 : Rule := ⟨.direct, "", "", "在高新区内设立污染环境以及其他有碍可持续发展的企业和建设项目"⟩
theorem rule_4604e8b75234_49 (e : Evidence) :
    review check_4604e8b75234_49 e = .conflict ↔ conflictFacts check_4604e8b75234_49 e :=
  conflict_iff check_4604e8b75234_49 e
example : tests check_4604e8b75234_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
