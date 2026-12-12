import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十八条（节选）　产品质量检验机构不得向社会推荐生产者的产品；
直接禁止行为
-/
def check_2515c7d45b79_28 : Rule := ⟨.direct, "产品质量检验机构", "", "向社会推荐生产者的产品"⟩
theorem rule_2515c7d45b79_28 (e : Evidence) :
    review check_2515c7d45b79_28 e = .conflict ↔ conflictFacts check_2515c7d45b79_28 e :=
  conflict_iff check_2515c7d45b79_28 e
example : tests check_2515c7d45b79_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十九条（节选）　不得无证收费、超标准收费、扩大范围收费、使用非法票据收费以及从事无服务事实的收费。
直接禁止行为
-/
def check_af5ba4684db7_19 : Rule := ⟨.direct, "", "", "无证收费、超标准收费、扩大范围收费、使用非法票据收费以及从事无服务事实的收费"⟩
theorem rule_af5ba4684db7_19 (e : Evidence) :
    review check_af5ba4684db7_19 e = .conflict ↔ conflictFacts check_af5ba4684db7_19 e :=
  conflict_iff check_af5ba4684db7_19 e
example : tests check_af5ba4684db7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十三条（节选）　经营者不得以不提供购货发票或者服务票据为条件降低价格。
直接禁止行为
-/
def check_af5ba4684db7_23 : Rule := ⟨.direct, "经营者", "", "以不提供购货发票或者服务票据为条件降低价格"⟩
theorem rule_af5ba4684db7_23 (e : Evidence) :
    review check_af5ba4684db7_23 e = .conflict ↔ conflictFacts check_af5ba4684db7_23 e :=
  conflict_iff check_af5ba4684db7_23 e
example : tests check_af5ba4684db7_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十八条（节选）　在行政许可事项清单之外，不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_9f983cac7d49_28 : Rule := ⟨.direct, "在行政许可事项清单之外，", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_9f983cac7d49_28 (e : Evidence) :
    review check_9f983cac7d49_28 e = .conflict ↔ conflictFacts check_9f983cac7d49_28 e :=
  conflict_iff check_9f983cac7d49_28 e
example : tests check_9f983cac7d49_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十七条（节选）　保障性租赁住房不得销售、变相销售。
直接禁止行为
-/
def check_c9246deba8e8_37 : Rule := ⟨.direct, "保障性租赁住房", "", "销售、变相销售"⟩
theorem rule_c9246deba8e8_37 (e : Evidence) :
    review check_c9246deba8e8_37 e = .conflict ↔ conflictFacts check_c9246deba8e8_37 e :=
  conflict_iff check_c9246deba8e8_37 e
example : tests check_c9246deba8e8_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十八条（节选）　在原水引水管渠的保护范围内，禁止从事危及管渠、输水安全和原水水质的活动。
直接禁止行为
-/
def check_40a5d7374c2c_18 : Rule := ⟨.direct, "在原水引水管渠的保护范围内，", "", "从事危及管渠、输水安全和原水水质的活动"⟩
theorem rule_40a5d7374c2c_18 (e : Evidence) :
    review check_40a5d7374c2c_18 e = .conflict ↔ conflictFacts check_40a5d7374c2c_18 e :=
  conflict_iff check_40a5d7374c2c_18 e
example : tests check_40a5d7374c2c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十八条（节选）　禁止将产生或者使用有毒、有害物质单位的生产用水管网系统与公共供水管网系统直接连接。
直接禁止行为
-/
def check_40a5d7374c2c_28 : Rule := ⟨.direct, "", "", "将产生或者使用有毒、有害物质单位的生产用水管网系统与公共供水管网系统直接连接"⟩
theorem rule_40a5d7374c2c_28 (e : Evidence) :
    review check_40a5d7374c2c_28 e = .conflict ↔ conflictFacts check_40a5d7374c2c_28 e :=
  conflict_iff check_40a5d7374c2c_28 e
example : tests check_40a5d7374c2c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十三条（节选）　和解协议、调解协议不得损害国家利益、社会公共利益和他人合法权益。
直接禁止行为
-/
def check_6fc2556db1f8_53 : Rule := ⟨.direct, "和解协议、调解协议", "", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_6fc2556db1f8_53 (e : Evidence) :
    review check_6fc2556db1f8_53 e = .conflict ↔ conflictFacts check_6fc2556db1f8_53 e :=
  conflict_iff check_6fc2556db1f8_53 e
example : tests check_6fc2556db1f8_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十二条（节选）　有关采购人或者采购代理机构不得以市场业绩为由限制其参与资格。
直接禁止行为
-/
def check_b064a02fb8d5_32 : Rule := ⟨.direct, "有关采购人或者采购代理机构", "", "以市场业绩为由限制其参与资格"⟩
theorem rule_b064a02fb8d5_32 (e : Evidence) :
    review check_b064a02fb8d5_32 e = .conflict ↔ conflictFacts check_b064a02fb8d5_32 e :=
  conflict_iff check_b064a02fb8d5_32 e
example : tests check_b064a02fb8d5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第十三条（节选）　信访人依法信访受法律保护，任何组织和个人不得打击报复。
直接禁止行为
-/
def check_aed97cad5d74_13 : Rule := ⟨.direct, "信访人依法信访受法律保护，任何组织和个人", "", "打击报复"⟩
theorem rule_aed97cad5d74_13 (e : Evidence) :
    review check_aed97cad5d74_13 e = .conflict ↔ conflictFacts check_aed97cad5d74_13 e :=
  conflict_iff check_aed97cad5d74_13 e
example : tests check_aed97cad5d74_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十一条（节选）　起讫站设在火车站、客运码头、机场的线路，经营者不得采用无人售票方式营运。
直接禁止行为
-/
def check_af824487afce_21 : Rule := ⟨.direct, "起讫站设在火车站、客运码头、机场的线路，经营者", "", "采用无人售票方式营运"⟩
theorem rule_af824487afce_21 (e : Evidence) :
    review check_af824487afce_21 e = .conflict ↔ conflictFacts check_af824487afce_21 e :=
  conflict_iff check_af824487afce_21 e
example : tests check_af824487afce_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十二条（节选）　本市公园发展规划确定的公园建设用地，任何单位和个人不得擅自改变或者侵占。
擅自行为限制
-/
def check_90f9289fdf52_12 : Rule := ⟨.unilateral, "本市公园发展规划确定的公园建设用地，任何单位和个人", "擅自", "改变或者侵占"⟩
theorem rule_90f9289fdf52_12 (e : Evidence) :
    review check_90f9289fdf52_12 e = .conflict ↔ conflictFacts check_90f9289fdf52_12 e :=
  conflict_iff check_90f9289fdf52_12 e
example : tests check_90f9289fdf52_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十三条（节选）　不得在公路两侧对应建设村镇、开发区等建筑群。
直接禁止行为
-/
def check_a738fb39af4d_13 : Rule := ⟨.direct, "", "", "在公路两侧对应建设村镇、开发区等建筑群"⟩
theorem rule_a738fb39af4d_13 (e : Evidence) :
    review check_a738fb39af4d_13 e = .conflict ↔ conflictFacts check_a738fb39af4d_13 e :=
  conflict_iff check_a738fb39af4d_13 e
example : tests check_a738fb39af4d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十五条（节选）　公路及公路用地范围内的树木不得任意砍伐、迁移。
直接禁止行为
-/
def check_a738fb39af4d_35 : Rule := ⟨.direct, "公路及公路用地范围内的树木", "", "任意砍伐、迁移"⟩
theorem rule_a738fb39af4d_35 (e : Evidence) :
    review check_a738fb39af4d_35 e = .conflict ↔ conflictFacts check_a738fb39af4d_35 e :=
  conflict_iff check_a738fb39af4d_35 e
example : tests check_a738fb39af4d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十七条（节选）　养犬人不得遗弃饲养的犬只。
直接禁止行为
-/
def check_bd4abe27c286_27 : Rule := ⟨.direct, "养犬人", "", "遗弃饲养的犬只"⟩
theorem rule_bd4abe27c286_27 (e : Evidence) :
    review check_bd4abe27c286_27 e = .conflict ↔ conflictFacts check_bd4abe27c286_27 e :=
  conflict_iff check_bd4abe27c286_27 e
example : tests check_bd4abe27c286_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六十四条（节选）　禁止在养老服务机构内建造威胁老年人安全的建筑物和构筑物。
直接禁止行为
-/
def check_47edc0560861_64 : Rule := ⟨.direct, "", "", "在养老服务机构内建造威胁老年人安全的建筑物和构筑物"⟩
theorem rule_47edc0560861_64 (e : Evidence) :
    review check_47edc0560861_64 e = .conflict ↔ conflictFacts check_47edc0560861_64 e :=
  conflict_iff check_47edc0560861_64 e
example : tests check_47edc0560861_64 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第十九条（节选）　中学小学教科书的发行单位不得搭配销售或者强行推销中学小学教辅材料。
直接禁止行为
-/
def check_d51453dc2516_19 : Rule := ⟨.direct, "中学小学教科书的发行单位", "", "搭配销售或者强行推销中学小学教辅材料"⟩
theorem rule_d51453dc2516_19 (e : Evidence) :
    review check_d51453dc2516_19 e = .conflict ↔ conflictFacts check_d51453dc2516_19 e :=
  conflict_iff check_d51453dc2516_19 e
example : tests check_d51453dc2516_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十九条（节选）　续订劳动合同不得约定试用期。
直接禁止行为
-/
def check_0c5515efa38c_19 : Rule := ⟨.direct, "续订劳动合同", "", "约定试用期"⟩
theorem rule_0c5515efa38c_19 (e : Evidence) :
    review check_0c5515efa38c_19 e = .conflict ↔ conflictFacts check_0c5515efa38c_19 e :=
  conflict_iff check_0c5515efa38c_19 e
example : tests check_0c5515efa38c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十四条（节选）　公民参加区和乡镇人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_c4eb1675a11e_34 : Rule := ⟨.direct, "公民参加区和乡镇人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_c4eb1675a11e_34 (e : Evidence) :
    review check_c4eb1675a11e_34 e = .conflict ↔ conflictFacts check_c4eb1675a11e_34 e :=
  conflict_iff check_c4eb1675a11e_34 e
example : tests check_c4eb1675a11e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十二条（节选）　不得通过伪造、变造护理记录、病史记录、账目、电子信息以及虚构服务等方式骗取长期护理保险结算。
直接禁止行为
-/
def check_ce5b2d44e722_22 : Rule := ⟨.direct, "", "", "通过伪造、变造护理记录、病史记录、账目、电子信息以及虚构服务等方式骗取长期护理保险结算"⟩
theorem rule_ce5b2d44e722_22 (e : Evidence) :
    review check_ce5b2d44e722_22 e = .conflict ↔ conflictFacts check_ce5b2d44e722_22 e :=
  conflict_iff check_ce5b2d44e722_22 e
example : tests check_ce5b2d44e722_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十三条（节选）　依法确定的保护对象不得擅自调整或者撤销。
擅自行为限制
-/
def check_2fb566997ab1_13 : Rule := ⟨.unilateral, "依法确定的保护对象", "擅自", "调整或者撤销"⟩
theorem rule_2fb566997ab1_13 (e : Evidence) :
    review check_2fb566997ab1_13 e = .conflict ↔ conflictFacts check_2fb566997ab1_13 e :=
  conflict_iff check_2fb566997ab1_13 e
example : tests check_2fb566997ab1_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十五条（节选）　依法确定的优秀历史建筑不得擅自迁移、拆除。
擅自行为限制
-/
def check_2fb566997ab1_45 : Rule := ⟨.unilateral, "依法确定的优秀历史建筑", "擅自", "迁移、拆除"⟩
theorem rule_2fb566997ab1_45 (e : Evidence) :
    review check_2fb566997ab1_45 e = .conflict ↔ conflictFacts check_2fb566997ab1_45 e :=
  conflict_iff check_2fb566997ab1_45 e
example : tests check_2fb566997ab1_45 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第九条（节选）　经营者不得擅自转让或者出租本企业的名称。
擅自行为限制
-/
def check_e8af45c92c0a_9 : Rule := ⟨.unilateral, "经营者", "擅自", "转让或者出租本企业的名称"⟩
theorem rule_e8af45c92c0a_9 (e : Evidence) :
    review check_e8af45c92c0a_9 e = .conflict ↔ conflictFacts check_e8af45c92c0a_9 e :=
  conflict_iff check_e8af45c92c0a_9 e
example : tests check_e8af45c92c0a_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十七条（节选）　经营者销售商品，不得违背购买者的意愿搭售商品或者附加其他不合理的条件。
直接禁止行为
-/
def check_e8af45c92c0a_17 : Rule := ⟨.direct, "经营者销售商品，", "", "违背购买者的意愿搭售商品或者附加其他不合理的条件"⟩
theorem rule_e8af45c92c0a_17 (e : Evidence) :
    review check_e8af45c92c0a_17 e = .conflict ↔ conflictFacts check_e8af45c92c0a_17 e :=
  conflict_iff check_e8af45c92c0a_17 e
example : tests check_e8af45c92c0a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十条（节选）　鉴定复核人、咨询专家以及未参加鉴定的司法鉴定人不得在司法鉴定意见书上签名。
直接禁止行为
-/
def check_48d2c42b3aa9_30 : Rule := ⟨.direct, "鉴定复核人、咨询专家以及未参加鉴定的司法鉴定人", "", "在司法鉴定意见书上签名"⟩
theorem rule_48d2c42b3aa9_30 (e : Evidence) :
    review check_48d2c42b3aa9_30 e = .conflict ↔ conflictFacts check_48d2c42b3aa9_30 e :=
  conflict_iff check_48d2c42b3aa9_30 e
example : tests check_48d2c42b3aa9_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第六条（节选）　生产者和销售者对商品进行包装，不得违反国家限制商品过度包装标准中的强制性规定（以下简称强制性规定）。
直接禁止行为
-/
def check_53a8a738416f_6 : Rule := ⟨.direct, "生产者和销售者对商品进行包装，", "", "违反国家限制商品过度包装标准中的强制性规定（以下简称强制性规定）"⟩
theorem rule_53a8a738416f_6 (e : Evidence) :
    review check_53a8a738416f_6 e = .conflict ↔ conflictFacts check_53a8a738416f_6 e :=
  conflict_iff check_53a8a738416f_6 e
example : tests check_53a8a738416f_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十八条（节选）　禁止将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦。
直接禁止行为
-/
def check_8b94bdea824c_28 : Rule := ⟨.direct, "", "", "将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦"⟩
theorem rule_8b94bdea824c_28 (e : Evidence) :
    review check_8b94bdea824c_28 e = .conflict ↔ conflictFacts check_8b94bdea824c_28 e :=
  conflict_iff check_8b94bdea824c_28 e
example : tests check_8b94bdea824c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第八条（节选）　村、集镇、乡管河流的名称，在本区、县范围内不得重名或者同音。
直接禁止行为
-/
def check_ca0bdcdcb82c_8 : Rule := ⟨.direct, "村、集镇、乡管河流的名称，在本区、县范围内", "", "重名或者同音"⟩
theorem rule_ca0bdcdcb82c_8 (e : Evidence) :
    review check_ca0bdcdcb82c_8 e = .conflict ↔ conflictFacts check_ca0bdcdcb82c_8 e :=
  conflict_iff check_ca0bdcdcb82c_8 e
example : tests check_ca0bdcdcb82c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第九条（节选）　门弄号的编排不得无序跳号、同号。
直接禁止行为
-/
def check_ca0bdcdcb82c_9 : Rule := ⟨.direct, "门弄号的编排", "", "无序跳号、同号"⟩
theorem rule_ca0bdcdcb82c_9 (e : Evidence) :
    review check_ca0bdcdcb82c_9 e = .conflict ↔ conflictFacts check_ca0bdcdcb82c_9 e :=
  conflict_iff check_ca0bdcdcb82c_9 e
example : tests check_ca0bdcdcb82c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十三条（节选）　已由市和区城管执法部门以及街道办事处、乡镇人民政府依法行使的城市管理相对集中行政处罚权及相关的行政检查权和行政强制权，有关行政管理部门不得再行使；
直接禁止行为
-/
def check_36f69333fd7f_13 : Rule := ⟨.direct, "已由市和区城管执法部门以及街道办事处、乡镇人民政府依法行使的城市管理相对集中行政处罚权及相关的行政检查权和行政强制权，有关行政管理部门", "", "再行使"⟩
theorem rule_36f69333fd7f_13 (e : Evidence) :
    review check_36f69333fd7f_13 e = .conflict ↔ conflictFacts check_36f69333fd7f_13 e :=
  conflict_iff check_36f69333fd7f_13 e
example : tests check_36f69333fd7f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四条（节选）　在外商投资准入负面清单之外的领域，本市各级人民政府及其部门不得针对外商投资设置准入限制。
直接禁止行为
-/
def check_c9d2e14e3855_4 : Rule := ⟨.direct, "在外商投资准入负面清单之外的领域，本市各级人民政府及其部门", "", "针对外商投资设置准入限制"⟩
theorem rule_c9d2e14e3855_4 (e : Evidence) :
    review check_c9d2e14e3855_4 e = .conflict ↔ conflictFacts check_c9d2e14e3855_4 e :=
  conflict_iff check_c9d2e14e3855_4 e
example : tests check_c9d2e14e3855_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三十七条（节选）　禁止锅炉、窑炉、单位使用的或者经营性的炉灶等设施排放明显可见的黑烟。
直接禁止行为
-/
def check_8cf39f0bccc5_37 : Rule := ⟨.direct, "", "", "锅炉、窑炉、单位使用的或者经营性的炉灶等设施排放明显可见的黑烟"⟩
theorem rule_8cf39f0bccc5_37 (e : Evidence) :
    review check_8cf39f0bccc5_37 e = .conflict ↔ conflictFacts check_8cf39f0bccc5_37 e :=
  conflict_iff check_8cf39f0bccc5_37 e
example : tests check_8cf39f0bccc5_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三十九条（节选）　在本市行驶的机动车船不得排放明显可见的黑烟。
直接禁止行为
-/
def check_8cf39f0bccc5_39 : Rule := ⟨.direct, "在本市行驶的机动车船", "", "排放明显可见的黑烟"⟩
theorem rule_8cf39f0bccc5_39 (e : Evidence) :
    review check_8cf39f0bccc5_39 e = .conflict ↔ conflictFacts check_8cf39f0bccc5_39 e :=
  conflict_iff check_8cf39f0bccc5_39 e
example : tests check_8cf39f0bccc5_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十一条（节选）　在本市使用的非道路移动机械不得排放明显可见的黑烟。
直接禁止行为
-/
def check_8cf39f0bccc5_41 : Rule := ⟨.direct, "在本市使用的非道路移动机械", "", "排放明显可见的黑烟"⟩
theorem rule_8cf39f0bccc5_41 (e : Evidence) :
    review check_8cf39f0bccc5_41 e = .conflict ↔ conflictFacts check_8cf39f0bccc5_41 e :=
  conflict_iff check_8cf39f0bccc5_41 e
example : tests check_8cf39f0bccc5_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十五条（节选）　高污染的道路运输车辆不得在本市从事道路运输经营。
直接禁止行为
-/
def check_8cf39f0bccc5_45 : Rule := ⟨.direct, "高污染的道路运输车辆", "", "在本市从事道路运输经营"⟩
theorem rule_8cf39f0bccc5_45 (e : Evidence) :
    review check_8cf39f0bccc5_45 e = .conflict ↔ conflictFacts check_8cf39f0bccc5_45 e :=
  conflict_iff check_8cf39f0bccc5_45 e
example : tests check_8cf39f0bccc5_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十一条（节选）　本市医院、学校及幼托机构等环境敏感区域内禁止使用高挥发性有机物含量的产品。
直接禁止行为
-/
def check_8cf39f0bccc5_51 : Rule := ⟨.direct, "本市医院、学校及幼托机构等环境敏感区域内", "", "使用高挥发性有机物含量的产品"⟩
theorem rule_8cf39f0bccc5_51 (e : Evidence) :
    review check_8cf39f0bccc5_51 e = .conflict ↔ conflictFacts check_8cf39f0bccc5_51 e :=
  conflict_iff check_8cf39f0bccc5_51 e
example : tests check_8cf39f0bccc5_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十七条（节选）　宗教财产受法律保护，任何组织和个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分。
直接禁止行为
-/
def check_d24e8c610dab_37 : Rule := ⟨.direct, "宗教财产受法律保护，任何组织和个人", "", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分"⟩
theorem rule_d24e8c610dab_37 (e : Evidence) :
    review check_d24e8c610dab_37 e = .conflict ↔ conflictFacts check_d24e8c610dab_37 e :=
  conflict_iff check_d24e8c610dab_37 e
example : tests check_d24e8c610dab_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十二条（节选）　宗教团体、宗教院校和宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，不得转让、抵押或者作为实物投资。
直接禁止行为
-/
def check_d24e8c610dab_42 : Rule := ⟨.direct, "宗教团体、宗教院校和宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，", "", "转让、抵押或者作为实物投资"⟩
theorem rule_d24e8c610dab_42 (e : Evidence) :
    review check_d24e8c610dab_42 e = .conflict ↔ conflictFacts check_d24e8c610dab_42 e :=
  conflict_iff check_d24e8c610dab_42 e
example : tests check_d24e8c610dab_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十一条（节选）　不得在中国公民中发展教徒、委任宗教教职人员、散发宗教宣传品以及进行其他传教活动。
直接禁止行为
-/
def check_d24e8c610dab_51 : Rule := ⟨.direct, "", "", "在中国公民中发展教徒、委任宗教教职人员、散发宗教宣传品以及进行其他传教活动"⟩
theorem rule_d24e8c610dab_51 (e : Evidence) :
    review check_d24e8c610dab_51 e = .conflict ↔ conflictFacts check_d24e8c610dab_51 e :=
  conflict_iff check_d24e8c610dab_51 e
example : tests check_d24e8c610dab_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第四十一条（节选）　教师不得利用课余时间强制或者变相强制学生参加有偿补课等活动。
直接禁止行为
-/
def check_3cfef4b3db1f_41 : Rule := ⟨.direct, "教师", "", "利用课余时间强制或者变相强制学生参加有偿补课等活动"⟩
theorem rule_3cfef4b3db1f_41 (e : Evidence) :
    review check_3cfef4b3db1f_41 e = .conflict ↔ conflictFacts check_3cfef4b3db1f_41 e :=
  conflict_iff check_3cfef4b3db1f_41 e
example : tests check_3cfef4b3db1f_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十条（节选）　禁止向农业劳动者和农业生产经营组织推广未在推广地区经过试验证明具有先进性、适用性的农业技术。
直接禁止行为
-/
def check_ddc7d9b8d56c_20 : Rule := ⟨.direct, "", "", "向农业劳动者和农业生产经营组织推广未在推广地区经过试验证明具有先进性、适用性的农业技术"⟩
theorem rule_ddc7d9b8d56c_20 (e : Evidence) :
    review check_ddc7d9b8d56c_20 e = .conflict ↔ conflictFacts check_ddc7d9b8d56c_20 e :=
  conflict_iff check_ddc7d9b8d56c_20 e
example : tests check_ddc7d9b8d56c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十六条（节选）　用人单位在职工招用、转正、晋级、职称评定、培训进修、劳动报酬、生活福利、休息休假、社会保险等方面，不得歧视残疾人。
直接禁止行为
-/
def check_017a46b6a220_36 : Rule := ⟨.direct, "用人单位在职工招用、转正、晋级、职称评定、培训进修、劳动报酬、生活福利、休息休假、社会保险等方面，", "", "歧视残疾人"⟩
theorem rule_017a46b6a220_36 (e : Evidence) :
    review check_017a46b6a220_36 e = .conflict ↔ conflictFacts check_017a46b6a220_36 e :=
  conflict_iff check_017a46b6a220_36 e
example : tests check_017a46b6a220_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十八条（节选）　承担突发事件处置的领导和指挥责任人员不得擅离职守。
直接禁止行为
-/
def check_65cd11a7a5ee_28 : Rule := ⟨.direct, "承担突发事件处置的领导和指挥责任人员", "", "擅离职守"⟩
theorem rule_65cd11a7a5ee_28 (e : Evidence) :
    review check_65cd11a7a5ee_28 e = .conflict ↔ conflictFacts check_65cd11a7a5ee_28 e :=
  conflict_iff check_65cd11a7a5ee_28 e
example : tests check_65cd11a7a5ee_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第十七条（节选）　禁止任何单位或者个人在邮政营业场所、邮件处理场所的出入口处以及邮筒（箱）周围设摊、堆物或者从事其他影响邮政设施正常使用的行为。
直接禁止行为
-/
def check_363926a23f66_17 : Rule := ⟨.direct, "", "", "任何单位或者个人在邮政营业场所、邮件处理场所的出入口处以及邮筒（箱）周围设摊、堆物或者从事其他影响邮政设施正常使用的行为"⟩
theorem rule_363926a23f66_17 (e : Evidence) :
    review check_363926a23f66_17 e = .conflict ↔ conflictFacts check_363926a23f66_17 e :=
  conflict_iff check_363926a23f66_17 e
example : tests check_363926a23f66_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十四条（节选）　非本市常住户口或者寄住户口的公民，不得在本市发动、组织、参加本市公民的集会、游行、示威。
直接禁止行为
-/
def check_eb353d980f9d_14 : Rule := ⟨.direct, "非本市常住户口或者寄住户口的公民，", "", "在本市发动、组织、参加本市公民的集会、游行、示威"⟩
theorem rule_eb353d980f9d_14 (e : Evidence) :
    review check_eb353d980f9d_14 e = .conflict ↔ conflictFacts check_eb353d980f9d_14 e :=
  conflict_iff check_eb353d980f9d_14 e
example : tests check_eb353d980f9d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十八条（节选）　依法举行的集会、游行、示威，任何人不得以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏。
直接禁止行为
-/
def check_eb353d980f9d_18 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏"⟩
theorem rule_eb353d980f9d_18 (e : Evidence) :
    review check_eb353d980f9d_18 e = .conflict ↔ conflictFacts check_eb353d980f9d_18 e :=
  conflict_iff check_eb353d980f9d_18 e
example : tests check_eb353d980f9d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十四条（节选）　外国人未经主管机关批准不得参加本市公民举行的集会、游行、示威。
须事先取得批准
-/
def check_eb353d980f9d_24 : Rule := ⟨.prior .approval, "外国人未经主管机关批准", "未经主管机关批准", "参加本市公民举行的集会、游行、示威"⟩
theorem rule_eb353d980f9d_24 (e : Evidence) :
    review check_eb353d980f9d_24 e = .conflict ↔ conflictFacts check_eb353d980f9d_24 e :=
  conflict_iff check_eb353d980f9d_24 e
example : tests check_eb353d980f9d_24 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十五条（节选）　宾馆、旅社、招待所和公共场所等不得以生活习俗和语言不同为理由拒绝接待少数民族公民。
直接禁止行为
-/
def check_6ff44c957235_25 : Rule := ⟨.direct, "宾馆、旅社、招待所和公共场所等", "", "以生活习俗和语言不同为理由拒绝接待少数民族公民"⟩
theorem rule_6ff44c957235_25 (e : Evidence) :
    review check_6ff44c957235_25 e = .conflict ↔ conflictFacts check_6ff44c957235_25 e :=
  conflict_iff check_6ff44c957235_25 e
example : tests check_6ff44c957235_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十九条（节选）　用人单位招用人员，不得歧视残疾人。
直接禁止行为
-/
def check_cec54cbf2876_29 : Rule := ⟨.direct, "用人单位招用人员，", "", "歧视残疾人"⟩
theorem rule_cec54cbf2876_29 (e : Evidence) :
    review check_cec54cbf2876_29 e = .conflict ↔ conflictFacts check_cec54cbf2876_29 e :=
  conflict_iff check_cec54cbf2876_29 e
example : tests check_cec54cbf2876_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十三条（节选）　工会的经费、财产和国家及用人单位拨给工会使用的不动产，任何单位和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_104aa92e6ec7_43 : Rule := ⟨.direct, "工会的经费、财产和国家及用人单位拨给工会使用的不动产，任何单位和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_104aa92e6ec7_43 (e : Evidence) :
    review check_104aa92e6ec7_43 e = .conflict ↔ conflictFacts check_104aa92e6ec7_43 e :=
  conflict_iff check_104aa92e6ec7_43 e
example : tests check_104aa92e6ec7_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第四十一条（节选）　环境卫生作业服务单位不得将作业服务项目交由第三方承接。
直接禁止行为
-/
def check_99d08ad3a950_41 : Rule := ⟨.direct, "环境卫生作业服务单位", "", "将作业服务项目交由第三方承接"⟩
theorem rule_99d08ad3a950_41 (e : Evidence) :
    review check_99d08ad3a950_41 e = .conflict ↔ conflictFacts check_99d08ad3a950_41 e :=
  conflict_iff check_99d08ad3a950_41 e
example : tests check_99d08ad3a950_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十条（节选）　检测单位在同一建设工程项目或者标段中不得同时接受建设、施工或者监理单位等多方的检测委托。
直接禁止行为
-/
def check_d7062fcb715b_50 : Rule := ⟨.direct, "检测单位在同一建设工程项目或者标段中", "", "同时接受建设、施工或者监理单位等多方的检测委托"⟩
theorem rule_d7062fcb715b_50 (e : Evidence) :
    review check_d7062fcb715b_50 e = .conflict ↔ conflictFacts check_d7062fcb715b_50 e :=
  conflict_iff check_d7062fcb715b_50 e
example : tests check_d7062fcb715b_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十八条（节选）　对建设工程实体的监督检测，建设行政管理部门或者其他有关部门不得委托对该工程实体已实施过检测的检测单位。
直接禁止行为
-/
def check_d7062fcb715b_58 : Rule := ⟨.direct, "对建设工程实体的监督检测，建设行政管理部门或者其他有关部门", "", "委托对该工程实体已实施过检测的检测单位"⟩
theorem rule_d7062fcb715b_58 (e : Evidence) :
    review check_d7062fcb715b_58 e = .conflict ↔ conflictFacts check_d7062fcb715b_58 e :=
  conflict_iff check_d7062fcb715b_58 e
example : tests check_d7062fcb715b_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第三十六条（节选）　院内急救机构实行首诊负责制，不得拒绝或者推诿急诊患者；
直接禁止行为
-/
def check_28c4a859cadc_36 : Rule := ⟨.direct, "院内急救机构实行首诊负责制，", "", "拒绝或者推诿急诊患者"⟩
theorem rule_28c4a859cadc_36 (e : Evidence) :
    review check_28c4a859cadc_36 e = .conflict ↔ conflictFacts check_28c4a859cadc_36 e :=
  conflict_iff check_28c4a859cadc_36 e
example : tests check_28c4a859cadc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十五条（节选）　开展定向募捐，不得采取或者变相采取公开募捐的方式。
直接禁止行为
-/
def check_c72788648042_25 : Rule := ⟨.direct, "开展定向募捐，", "", "采取或者变相采取公开募捐的方式"⟩
theorem rule_c72788648042_25 (e : Evidence) :
    review check_c72788648042_25 e = .conflict ↔ conflictFacts check_c72788648042_25 e :=
  conflict_iff check_c72788648042_25 e
example : tests check_c72788648042_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第四条（节选）　禁止从事有损国家利益和社会公共利益的文化娱乐活动。
直接禁止行为
-/
def check_108575d75441_4 : Rule := ⟨.direct, "", "", "从事有损国家利益和社会公共利益的文化娱乐活动"⟩
theorem rule_108575d75441_4 (e : Evidence) :
    review check_108575d75441_4 e = .conflict ↔ conflictFacts check_108575d75441_4 e :=
  conflict_iff check_108575d75441_4 e
example : tests check_108575d75441_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第十八条（节选）　营业性文化娱乐场所不得聘用无《演出许可证》的演出队从事演出。
直接禁止行为
-/
def check_108575d75441_18 : Rule := ⟨.direct, "营业性文化娱乐场所", "", "聘用无《演出许可证》的演出队从事演出"⟩
theorem rule_108575d75441_18 (e : Evidence) :
    review check_108575d75441_18 e = .conflict ↔ conflictFacts check_108575d75441_18 e :=
  conflict_iff check_108575d75441_18 e
example : tests check_108575d75441_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第十九条（节选）　《文化经营许可证》、《演出许可证》不得出借、出租、涂改或者伪造。
直接禁止行为
-/
def check_108575d75441_19 : Rule := ⟨.direct, "《文化经营许可证》、《演出许可证》", "", "出借、出租、涂改或者伪造"⟩
theorem rule_108575d75441_19 (e : Evidence) :
    review check_108575d75441_19 e = .conflict ↔ conflictFacts check_108575d75441_19 e :=
  conflict_iff check_108575d75441_19 e
example : tests check_108575d75441_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十条（节选）　不得在公共图书馆、博物馆、中小学校、少年儿童活动场所以及本市规定的其他场所内举办营业性文化娱乐活动。
直接禁止行为
-/
def check_108575d75441_30 : Rule := ⟨.direct, "", "", "在公共图书馆、博物馆、中小学校、少年儿童活动场所以及本市规定的其他场所内举办营业性文化娱乐活动"⟩
theorem rule_108575d75441_30 (e : Evidence) :
    review check_108575d75441_30 e = .conflict ↔ conflictFacts check_108575d75441_30 e :=
  conflict_iff check_108575d75441_30 e
example : tests check_108575d75441_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十六条（节选）　风景名胜区以及由规划确定的其外围保护地带内的各项建设项目，不得破坏景观、污染环境、妨碍游览。
直接禁止行为
-/
def check_e522a675232f_36 : Rule := ⟨.direct, "风景名胜区以及由规划确定的其外围保护地带内的各项建设项目，", "", "破坏景观、污染环境、妨碍游览"⟩
theorem rule_e522a675232f_36 (e : Evidence) :
    review check_e522a675232f_36 e = .conflict ↔ conflictFacts check_e522a675232f_36 e :=
  conflict_iff check_e522a675232f_36 e
example : tests check_e522a675232f_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十六条（节选）　旅游经营者之间发生业务往来，不得账外给予或者收受佣金。
直接禁止行为
-/
def check_e522a675232f_46 : Rule := ⟨.direct, "旅游经营者之间发生业务往来，", "", "账外给予或者收受佣金"⟩
theorem rule_e522a675232f_46 (e : Evidence) :
    review check_e522a675232f_46 e = .conflict ↔ conflictFacts check_e522a675232f_46 e :=
  conflict_iff check_e522a675232f_46 e
example : tests check_e522a675232f_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十五条（节选）　禁止向未成年人销售烟、酒、彩票或者兑付彩票奖金。
直接禁止行为
-/
def check_c997d5bb5253_45 : Rule := ⟨.direct, "", "", "向未成年人销售烟、酒、彩票或者兑付彩票奖金"⟩
theorem rule_c997d5bb5253_45 (e : Evidence) :
    review check_c997d5bb5253_45 e = .conflict ↔ conflictFacts check_c997d5bb5253_45 e :=
  conflict_iff check_c997d5bb5253_45 e
example : tests check_c997d5bb5253_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十三条（节选）　严禁未成年人参与网络低俗表演、网络不良社交等活动。
直接禁止行为
-/
def check_c997d5bb5253_53 : Rule := ⟨.direct, "", "", "未成年人参与网络低俗表演、网络不良社交等活动"⟩
theorem rule_c997d5bb5253_53 (e : Evidence) :
    review check_c997d5bb5253_53 e = .conflict ↔ conflictFacts check_c997d5bb5253_53 e :=
  conflict_iff check_c997d5bb5253_53 e
example : tests check_c997d5bb5253_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文节选
第二条（节选）　禁止利用摩托车、三轮车、电力助动车等车辆从事经营性客运活动。
直接禁止行为
-/
def check_eed2b0ea80db_2 : Rule := ⟨.direct, "", "", "利用摩托车、三轮车、电力助动车等车辆从事经营性客运活动"⟩
theorem rule_eed2b0ea80db_2 (e : Evidence) :
    review check_eed2b0ea80db_2 e = .conflict ↔ conflictFacts check_eed2b0ea80db_2 e :=
  conflict_iff check_eed2b0ea80db_2 e
example : tests check_eed2b0ea80db_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十九条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_d4b3f4024383_19 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_d4b3f4024383_19 (e : Evidence) :
    review check_d4b3f4024383_19 e = .conflict ↔ conflictFacts check_d4b3f4024383_19 e :=
  conflict_iff check_d4b3f4024383_19 e
example : tests check_d4b3f4024383_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十七条（节选）　禁止擅自销毁档案。
擅自行为限制
-/
def check_d5645e67f5b6_27 : Rule := ⟨.unilateral, "", "擅自", "销毁档案"⟩
theorem rule_d5645e67f5b6_27 (e : Evidence) :
    review check_d5645e67f5b6_27 e = .conflict ↔ conflictFacts check_d5645e67f5b6_27 e :=
  conflict_iff check_d5645e67f5b6_27 e
example : tests check_d5645e67f5b6_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十九条（节选）　禁止在墓穴内埋葬遗体、遗骸；
直接禁止行为
-/
def check_39929d89fc2b_29 : Rule := ⟨.direct, "", "", "在墓穴内埋葬遗体、遗骸"⟩
theorem rule_39929d89fc2b_29 (e : Evidence) :
    review check_39929d89fc2b_29 e = .conflict ↔ conflictFacts check_39929d89fc2b_29 e :=
  conflict_iff check_39929d89fc2b_29 e
example : tests check_39929d89fc2b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第三十条（节选）　禁止制造、销售不符合国家技术标准的殡葬设备。
直接禁止行为
-/
def check_39929d89fc2b_30 : Rule := ⟨.direct, "", "", "制造、销售不符合国家技术标准的殡葬设备"⟩
theorem rule_39929d89fc2b_30 (e : Evidence) :
    review check_39929d89fc2b_30 e = .conflict ↔ conflictFacts check_39929d89fc2b_30 e :=
  conflict_iff check_39929d89fc2b_30 e
example : tests check_39929d89fc2b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第三十一条（节选）　禁止制造、销售封建迷信殡葬用品。
直接禁止行为
-/
def check_39929d89fc2b_31 : Rule := ⟨.direct, "", "", "制造、销售封建迷信殡葬用品"⟩
theorem rule_39929d89fc2b_31 (e : Evidence) :
    review check_39929d89fc2b_31 e = .conflict ↔ conflictFacts check_39929d89fc2b_31 e :=
  conflict_iff check_39929d89fc2b_31 e
example : tests check_39929d89fc2b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十二条（节选）　任何单位和个人不得强制或者变相强制民营经济组织及其经营者购买产品、接受指定服务、赞助捐赠、摊派财物；
直接禁止行为
-/
def check_c452535b2b0c_72 : Rule := ⟨.direct, "任何单位和个人", "", "强制或者变相强制民营经济组织及其经营者购买产品、接受指定服务、赞助捐赠、摊派财物"⟩
theorem rule_c452535b2b0c_72 (e : Evidence) :
    review check_c452535b2b0c_72 e = .conflict ↔ conflictFacts check_c452535b2b0c_72 e :=
  conflict_iff check_c452535b2b0c_72 e
example : tests check_c452535b2b0c_72 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十六条（节选）　用于民防通信的专用频率和防空警报音响信号，任何单位或者个人不得占用、混同。
直接禁止行为
-/
def check_aca421d320bd_16 : Rule := ⟨.direct, "用于民防通信的专用频率和防空警报音响信号，任何单位或者个人", "", "占用、混同"⟩
theorem rule_aca421d320bd_16 (e : Evidence) :
    review check_aca421d320bd_16 e = .conflict ↔ conflictFacts check_aca421d320bd_16 e :=
  conflict_iff check_aca421d320bd_16 e
example : tests check_aca421d320bd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第九条（节选）　禁止任何人在划定的渔业水域偷、抢水产品。
直接禁止行为
-/
def check_9902f1bb7bab_9 : Rule := ⟨.direct, "", "", "任何人在划定的渔业水域偷、抢水产品"⟩
theorem rule_9902f1bb7bab_9 (e : Evidence) :
    review check_9902f1bb7bab_9 e = .conflict ↔ conflictFacts check_9902f1bb7bab_9 e :=
  conflict_iff check_9902f1bb7bab_9 e
example : tests check_9902f1bb7bab_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十一条（节选）　无捕捞许可证的，一律不得从事捕捞作业。
直接禁止行为
-/
def check_9902f1bb7bab_11 : Rule := ⟨.direct, "无捕捞许可证的，一律", "", "从事捕捞作业"⟩
theorem rule_9902f1bb7bab_11 (e : Evidence) :
    review check_9902f1bb7bab_11 e = .conflict ↔ conflictFacts check_9902f1bb7bab_11 e :=
  conflict_iff check_9902f1bb7bab_11 e
example : tests check_9902f1bb7bab_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十四条（节选）　禁止捕杀鱼类、虾蟹类、贝类等的苗种、幼体和繁殖期的亲体。
直接禁止行为
-/
def check_9902f1bb7bab_14 : Rule := ⟨.direct, "", "", "捕杀鱼类、虾蟹类、贝类等的苗种、幼体和繁殖期的亲体"⟩
theorem rule_9902f1bb7bab_14 (e : Evidence) :
    review check_9902f1bb7bab_14 e = .conflict ↔ conflictFacts check_9902f1bb7bab_14 e :=
  conflict_iff check_9902f1bb7bab_14 e
example : tests check_9902f1bb7bab_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十七条（节选）　捕捞作业不得破坏水产资源。
直接禁止行为
-/
def check_9902f1bb7bab_17 : Rule := ⟨.direct, "捕捞作业", "", "破坏水产资源"⟩
theorem rule_9902f1bb7bab_17 (e : Evidence) :
    review check_9902f1bb7bab_17 e = .conflict ↔ conflictFacts check_9902f1bb7bab_17 e :=
  conflict_iff check_9902f1bb7bab_17 e
example : tests check_9902f1bb7bab_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十八条（节选）　禁止购置超龄、报废船舶作为新增和更新运力。
直接禁止行为
-/
def check_8e8be50d9280_18 : Rule := ⟨.direct, "", "", "购置超龄、报废船舶作为新增和更新运力"⟩
theorem rule_8e8be50d9280_18 (e : Evidence) :
    review check_8e8be50d9280_18 e = .conflict ↔ conflictFacts check_8e8be50d9280_18 e :=
  conflict_iff check_8e8be50d9280_18 e
example : tests check_8e8be50d9280_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十七条（节选）　河道管理范围内不得设置阻水障碍物。
直接禁止行为
-/
def check_b15b03ef2e8b_27 : Rule := ⟨.direct, "河道管理范围内", "", "设置阻水障碍物"⟩
theorem rule_b15b03ef2e8b_27 (e : Evidence) :
    review check_b15b03ef2e8b_27 e = .conflict ↔ conflictFacts check_b15b03ef2e8b_27 e :=
  conflict_iff check_b15b03ef2e8b_27 e
example : tests check_b15b03ef2e8b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十六条（节选）　《测绘资格证书》不得涂改、转让、转借和出租。
直接禁止行为
-/
def check_8babb139263a_16 : Rule := ⟨.direct, "《测绘资格证书》", "", "涂改、转让、转借和出租"⟩
theorem rule_8babb139263a_16 (e : Evidence) :
    review check_8babb139263a_16 e = .conflict ↔ conflictFacts check_8babb139263a_16 e :=
  conflict_iff check_8babb139263a_16 e
example : tests check_8babb139263a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十六条（节选）　测绘单位不得提供质量不合格的测绘成果。
直接禁止行为
-/
def check_8babb139263a_26 : Rule := ⟨.direct, "测绘单位", "", "提供质量不合格的测绘成果"⟩
theorem rule_8babb139263a_26 (e : Evidence) :
    review check_8babb139263a_26 e = .conflict ↔ conflictFacts check_8babb139263a_26 e :=
  conflict_iff check_8babb139263a_26 e
example : tests check_8babb139263a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十条（节选）　禁止伪造、转让、租借或者买卖清真标志牌。
直接禁止行为
-/
def check_75d74e810280_10 : Rule := ⟨.direct, "", "", "伪造、转让、租借或者买卖清真标志牌"⟩
theorem rule_75d74e810280_10 (e : Evidence) :
    review check_75d74e810280_10 e = .conflict ↔ conflictFacts check_75d74e810280_10 e :=
  conflict_iff check_75d74e810280_10 e
example : tests check_75d74e810280_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十八条（节选）　新建、改建、扩建建设工程，不得影响燃气设施安全。
直接禁止行为
-/
def check_177d5a71248a_38 : Rule := ⟨.direct, "新建、改建、扩建建设工程，", "", "影响燃气设施安全"⟩
theorem rule_177d5a71248a_38 (e : Evidence) :
    review check_177d5a71248a_38 e = .conflict ↔ conflictFacts check_177d5a71248a_38 e :=
  conflict_iff check_177d5a71248a_38 e
example : tests check_177d5a71248a_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第十九条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_467b73f31d73_19 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_467b73f31d73_19 (e : Evidence) :
    review check_467b73f31d73_19 e = .conflict ↔ conflictFacts check_467b73f31d73_19 e :=
  conflict_iff check_467b73f31d73_19 e
example : tests check_467b73f31d73_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十二条（节选）　餐饮服务提供者和餐饮配送服务提供者不得主动向消费者提供一次性筷子、调羹等餐具。
直接禁止行为
-/
def check_247de5fb2342_22 : Rule := ⟨.direct, "餐饮服务提供者和餐饮配送服务提供者", "", "主动向消费者提供一次性筷子、调羹等餐具"⟩
theorem rule_247de5fb2342_22 (e : Evidence) :
    review check_247de5fb2342_22 e = .conflict ↔ conflictFacts check_247de5fb2342_22 e :=
  conflict_iff check_247de5fb2342_22 e
example : tests check_247de5fb2342_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十九条（节选）　能够通过部门共享的信息和数据，不得重复采集。
直接禁止行为
-/
def check_65323869b786_19 : Rule := ⟨.direct, "能够通过部门共享的信息和数据，", "", "重复采集"⟩
theorem rule_65323869b786_19 (e : Evidence) :
    review check_65323869b786_19 e = .conflict ↔ conflictFacts check_65323869b786_19 e :=
  conflict_iff check_65323869b786_19 e
example : tests check_65323869b786_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十条（节选）　从事粮食收购的经营者不得采取欺诈、囤积居奇等非法手段操纵粮食价格；
直接禁止行为
-/
def check_184b7bdb6999_30 : Rule := ⟨.direct, "从事粮食收购的经营者", "", "采取欺诈、囤积居奇等非法手段操纵粮食价格"⟩
theorem rule_184b7bdb6999_30 (e : Evidence) :
    review check_184b7bdb6999_30 e = .conflict ↔ conflictFacts check_184b7bdb6999_30 e :=
  conflict_iff check_184b7bdb6999_30 e
example : tests check_184b7bdb6999_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十五条（节选）　与精神障碍患者有利害关系的精神科执业医师不得为该精神障碍患者进行诊断和出具医学诊断证明。
直接禁止行为
-/
def check_fa1fa3a5574d_45 : Rule := ⟨.direct, "与精神障碍患者有利害关系的精神科执业医师", "", "为该精神障碍患者进行诊断和出具医学诊断证明"⟩
theorem rule_fa1fa3a5574d_45 (e : Evidence) :
    review check_fa1fa3a5574d_45 e = .conflict ↔ conflictFacts check_fa1fa3a5574d_45 e :=
  conflict_iff check_fa1fa3a5574d_45 e
example : tests check_fa1fa3a5574d_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第八条（节选）　任何单位和个人都有依法保护红色资源的义务，不得破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源。
直接禁止行为
-/
def check_37432314a98e_8 : Rule := ⟨.direct, "任何单位和个人都有依法保护红色资源的义务，", "", "破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源"⟩
theorem rule_37432314a98e_8 (e : Evidence) :
    review check_37432314a98e_8 e = .conflict ↔ conflictFacts check_37432314a98e_8 e :=
  conflict_iff check_37432314a98e_8 e
example : tests check_37432314a98e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十条（节选）　地方统计调查项目不得与国家统计调查项目、国务院部门统计调查项目和其他地方统计调查项目重复。
直接禁止行为
-/
def check_09241ef1afe9_20 : Rule := ⟨.direct, "地方统计调查项目", "", "与国家统计调查项目、国务院部门统计调查项目和其他地方统计调查项目重复"⟩
theorem rule_09241ef1afe9_20 (e : Evidence) :
    review check_09241ef1afe9_20 e = .conflict ↔ conflictFacts check_09241ef1afe9_20 e :=
  conflict_iff check_09241ef1afe9_20 e
example : tests check_09241ef1afe9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十八条（节选）　建设单位不得明示或者暗示建设工程设计、施工、监理单位违反绿色建筑要求进行设计、施工、监理。
直接禁止行为
-/
def check_83b95ecc25f1_18 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示建设工程设计、施工、监理单位违反绿色建筑要求进行设计、施工、监理"⟩
theorem rule_83b95ecc25f1_18 (e : Evidence) :
    review check_83b95ecc25f1_18 e = .conflict ↔ conflictFacts check_83b95ecc25f1_18 e :=
  conflict_iff check_83b95ecc25f1_18 e
example : tests check_83b95ecc25f1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十条（节选）　实习单位不得安排学生到酒吧、歌厅等营业性娱乐场所实习；
直接禁止行为
-/
def check_e2b9ecad8a81_50 : Rule := ⟨.direct, "实习单位", "", "安排学生到酒吧、歌厅等营业性娱乐场所实习"⟩
theorem rule_e2b9ecad8a81_50 (e : Evidence) :
    review check_e2b9ecad8a81_50 e = .conflict ↔ conflictFacts check_e2b9ecad8a81_50 e :=
  conflict_iff check_e2b9ecad8a81_50 e
example : tests check_e2b9ecad8a81_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十二条（节选）　抽查测定不得收取费用。
直接禁止行为
-/
def check_7e65e32e17f3_22 : Rule := ⟨.direct, "抽查测定", "", "收取费用"⟩
theorem rule_7e65e32e17f3_22 (e : Evidence) :
    review check_7e65e32e17f3_22 e = .conflict ↔ conflictFacts check_7e65e32e17f3_22 e :=
  conflict_iff check_7e65e32e17f3_22 e
example : tests check_7e65e32e17f3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十条（节选）　职工代表依法行使权利，任何组织和个人不得压制、阻挠和打击报复。
直接禁止行为
-/
def check_2e3e8cbd58a1_20 : Rule := ⟨.direct, "职工代表依法行使权利，任何组织和个人", "", "压制、阻挠和打击报复"⟩
theorem rule_2e3e8cbd58a1_20 (e : Evidence) :
    review check_2e3e8cbd58a1_20 e = .conflict ↔ conflictFacts check_2e3e8cbd58a1_20 e :=
  conflict_iff check_2e3e8cbd58a1_20 e
example : tests check_2e3e8cbd58a1_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第八条（节选）　航道受法律保护，任何单位和个人不得侵占或者破坏。
直接禁止行为
-/
def check_3b2b686147cd_8 : Rule := ⟨.direct, "航道受法律保护，任何单位和个人", "", "侵占或者破坏"⟩
theorem rule_3b2b686147cd_8 (e : Evidence) :
    review check_3b2b686147cd_8 e = .conflict ↔ conflictFacts check_3b2b686147cd_8 e :=
  conflict_iff check_3b2b686147cd_8 e
example : tests check_3b2b686147cd_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十六条（节选）　禁止将接收、转运的水污染物排入水中。
直接禁止行为
-/
def check_9a97b3fe4cc8_16 : Rule := ⟨.direct, "", "", "将接收、转运的水污染物排入水中"⟩
theorem rule_9a97b3fe4cc8_16 (e : Evidence) :
    review check_9a97b3fe4cc8_16 e = .conflict ↔ conflictFacts check_9a97b3fe4cc8_16 e :=
  conflict_iff check_9a97b3fe4cc8_16 e
example : tests check_9a97b3fe4cc8_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十四条（节选）　禁止船舶在管理水域使用焚烧炉。
直接禁止行为
-/
def check_9a97b3fe4cc8_24 : Rule := ⟨.direct, "", "", "船舶在管理水域使用焚烧炉"⟩
theorem rule_9a97b3fe4cc8_24 (e : Evidence) :
    review check_9a97b3fe4cc8_24 e = .conflict ↔ conflictFacts check_9a97b3fe4cc8_24 e :=
  conflict_iff check_9a97b3fe4cc8_24 e
example : tests check_9a97b3fe4cc8_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十条（节选）　超出供水管网设施漏损控制国家标准的漏水损失，不得计入公共供水企业定价成本。
直接禁止行为
-/
def check_00e95d6e8d64_20 : Rule := ⟨.direct, "超出供水管网设施漏损控制国家标准的漏水损失，", "", "计入公共供水企业定价成本"⟩
theorem rule_00e95d6e8d64_20 (e : Evidence) :
    review check_00e95d6e8d64_20 e = .conflict ↔ conflictFacts check_00e95d6e8d64_20 e :=
  conflict_iff check_00e95d6e8d64_20 e
example : tests check_00e95d6e8d64_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十五条（节选）　不得在分支机构、代表机构下再设立分支机构、代表机构。
直接禁止行为
-/
def check_3795c534d58a_15 : Rule := ⟨.direct, "", "", "在分支机构、代表机构下再设立分支机构、代表机构"⟩
theorem rule_3795c534d58a_15 (e : Evidence) :
    review check_3795c534d58a_15 e = .conflict ↔ conflictFacts check_3795c534d58a_15 e :=
  conflict_iff check_3795c534d58a_15 e
example : tests check_3795c534d58a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十六条（节选）　异地商会不得吸收个体工商户以外的个人会员。
直接禁止行为
-/
def check_3795c534d58a_16 : Rule := ⟨.direct, "异地商会", "", "吸收个体工商户以外的个人会员"⟩
theorem rule_3795c534d58a_16 (e : Evidence) :
    review check_3795c534d58a_16 e = .conflict ↔ conflictFacts check_3795c534d58a_16 e :=
  conflict_iff check_3795c534d58a_16 e
example : tests check_3795c534d58a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十一条（节选）　经营者不得销售未标明净含量的定量包装商品。
直接禁止行为
-/
def check_65e3201e740e_21 : Rule := ⟨.direct, "经营者", "", "销售未标明净含量的定量包装商品"⟩
theorem rule_65e3201e740e_21 (e : Evidence) :
    review check_65e3201e740e_21 e = .conflict ↔ conflictFacts check_65e3201e740e_21 e :=
  conflict_iff check_65e3201e740e_21 e
example : tests check_65e3201e740e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十八条（节选）　从事计量器具校准、计量鉴证等活动的社会中介服务机构，不得与行政机关存在隶属关系或者其他利益关系。
直接禁止行为
-/
def check_65e3201e740e_28 : Rule := ⟨.direct, "从事计量器具校准、计量鉴证等活动的社会中介服务机构，", "", "与行政机关存在隶属关系或者其他利益关系"⟩
theorem rule_65e3201e740e_28 (e : Evidence) :
    review check_65e3201e740e_28 e = .conflict ↔ conflictFacts check_65e3201e740e_28 e :=
  conflict_iff check_65e3201e740e_28 e
example : tests check_65e3201e740e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第九条（节选）　轨道交通规划控制区内不得擅自新建、改建、扩建建筑物、构筑物。
擅自行为限制
-/
def check_a0188ff8101d_9 : Rule := ⟨.unilateral, "轨道交通规划控制区内", "擅自", "新建、改建、扩建建筑物、构筑物"⟩
theorem rule_a0188ff8101d_9 (e : Evidence) :
    review check_a0188ff8101d_9 e = .conflict ↔ conflictFacts check_a0188ff8101d_9 e :=
  conflict_iff check_a0188ff8101d_9 e
example : tests check_a0188ff8101d_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十条（节选）　乘客不得冒用他人证件、使用伪造证件乘车。
直接禁止行为
-/
def check_a0188ff8101d_30 : Rule := ⟨.direct, "乘客", "", "冒用他人证件、使用伪造证件乘车"⟩
theorem rule_a0188ff8101d_30 (e : Evidence) :
    review check_a0188ff8101d_30 e = .conflict ↔ conflictFacts check_a0188ff8101d_30 e :=
  conflict_iff check_a0188ff8101d_30 e
example : tests check_a0188ff8101d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十条（节选）　禁止向轨道交通轨道、高架或者隧道内抛掷杂物。
直接禁止行为
-/
def check_a0188ff8101d_40 : Rule := ⟨.direct, "", "", "向轨道交通轨道、高架或者隧道内抛掷杂物"⟩
theorem rule_a0188ff8101d_40 (e : Evidence) :
    review check_a0188ff8101d_40 e = .conflict ↔ conflictFacts check_a0188ff8101d_40 e :=
  conflict_iff check_a0188ff8101d_40 e
example : tests check_a0188ff8101d_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十三条（节选）　禁止生产、销售不符合国家和本市要求的电动自行车、残疾人机动（电动）轮椅车。
直接禁止行为
-/
def check_6554fedcb342_23 : Rule := ⟨.direct, "", "", "生产、销售不符合国家和本市要求的电动自行车、残疾人机动（电动）轮椅车"⟩
theorem rule_6554fedcb342_23 (e : Evidence) :
    review check_6554fedcb342_23 e = .conflict ↔ conflictFacts check_6554fedcb342_23 e :=
  conflict_iff check_6554fedcb342_23 e
example : tests check_6554fedcb342_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十四条（节选）　禁止教练员酒后教练机动车。
直接禁止行为
-/
def check_6554fedcb342_24 : Rule := ⟨.direct, "", "", "教练员酒后教练机动车"⟩
theorem rule_6554fedcb342_24 (e : Evidence) :
    review check_6554fedcb342_24 e = .conflict ↔ conflictFacts check_6554fedcb342_24 e :=
  conflict_iff check_6554fedcb342_24 e
example : tests check_6554fedcb342_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十一条（节选）　禁止货运机动车在城市快速路、高速公路客车专用道行驶。
直接禁止行为
-/
def check_6554fedcb342_31 : Rule := ⟨.direct, "", "", "货运机动车在城市快速路、高速公路客车专用道行驶"⟩
theorem rule_6554fedcb342_31 (e : Evidence) :
    review check_6554fedcb342_31 e = .conflict ↔ conflictFacts check_6554fedcb342_31 e :=
  conflict_iff check_6554fedcb342_31 e
example : tests check_6554fedcb342_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十九条（节选）　不得以罚款数额作为行政机关绩效考核指标。
直接禁止行为
-/
def check_6554fedcb342_69 : Rule := ⟨.direct, "", "", "以罚款数额作为行政机关绩效考核指标"⟩
theorem rule_6554fedcb342_69 (e : Evidence) :
    review check_6554fedcb342_69 e = .conflict ↔ conflictFacts check_6554fedcb342_69 e :=
  conflict_iff check_6554fedcb342_69 e
example : tests check_6554fedcb342_69 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第八条（节选）　考试发证机构不得组织强制性考前培训或者指定培训点。
直接禁止行为
-/
def check_2306ce51d710_8 : Rule := ⟨.direct, "考试发证机构", "", "组织强制性考前培训或者指定培训点"⟩
theorem rule_2306ce51d710_8 (e : Evidence) :
    review check_2306ce51d710_8 e = .conflict ↔ conflictFacts check_2306ce51d710_8 e :=
  conflict_iff check_2306ce51d710_8 e
example : tests check_2306ce51d710_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十七条（节选）　在市野生动物栖息地内，禁止开挖取土、阻断水源等破坏野生动物栖息地的行为；
直接禁止行为
-/
def check_60f84f94d5f0_17 : Rule := ⟨.direct, "在市野生动物栖息地内，", "", "开挖取土、阻断水源等破坏野生动物栖息地的行为"⟩
theorem rule_60f84f94d5f0_17 (e : Evidence) :
    review check_60f84f94d5f0_17 e = .conflict ↔ conflictFacts check_60f84f94d5f0_17 e :=
  conflict_iff check_60f84f94d5f0_17 e
example : tests check_60f84f94d5f0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十六条（节选）　禁止投喂野外环境自然生长繁殖的野生动物。
直接禁止行为
-/
def check_60f84f94d5f0_26 : Rule := ⟨.direct, "", "", "投喂野外环境自然生长繁殖的野生动物"⟩
theorem rule_60f84f94d5f0_26 (e : Evidence) :
    review check_60f84f94d5f0_26 e = .conflict ↔ conflictFacts check_60f84f94d5f0_26 e :=
  conflict_iff check_60f84f94d5f0_26 e
example : tests check_60f84f94d5f0_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十条（节选）　在铁路电力线路导线两侧各五百米的范围内，禁止升放风筝、气球、孔明灯等低空飘浮物体。
直接禁止行为
-/
def check_3e5067337c17_20 : Rule := ⟨.direct, "在铁路电力线路导线两侧各五百米的范围内，", "", "升放风筝、气球、孔明灯等低空飘浮物体"⟩
theorem rule_3e5067337c17_20 (e : Evidence) :
    review check_3e5067337c17_20 e = .conflict ↔ conflictFacts check_3e5067337c17_20 e :=
  conflict_iff check_3e5067337c17_20 e
example : tests check_3e5067337c17_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十二条（节选）　音像制品经营许可证不得伪造、涂改、出借、出租或者转让。
直接禁止行为
-/
def check_1b77d9107148_12 : Rule := ⟨.direct, "音像制品经营许可证", "", "伪造、涂改、出借、出租或者转让"⟩
theorem rule_1b77d9107148_12 (e : Evidence) :
    review check_1b77d9107148_12 e = .conflict ↔ conflictFacts check_1b77d9107148_12 e :=
  conflict_iff check_1b77d9107148_12 e
example : tests check_1b77d9107148_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十二条（节选）　不得从事音像制品的销售业务。
直接禁止行为
-/
def check_1b77d9107148_22 : Rule := ⟨.direct, "", "", "从事音像制品的销售业务"⟩
theorem rule_1b77d9107148_22 (e : Evidence) :
    review check_1b77d9107148_22 e = .conflict ↔ conflictFacts check_1b77d9107148_22 e :=
  conflict_iff check_1b77d9107148_22 e
example : tests check_1b77d9107148_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十六条（节选）　供研究、教学参考的进口音像制品，不得用于复制、批发、零售、出租或者放映等经营活动。
直接禁止行为
-/
def check_1b77d9107148_26 : Rule := ⟨.direct, "供研究、教学参考的进口音像制品，", "", "用于复制、批发、零售、出租或者放映等经营活动"⟩
theorem rule_1b77d9107148_26 (e : Evidence) :
    review check_1b77d9107148_26 e = .conflict ↔ conflictFacts check_1b77d9107148_26 e :=
  conflict_iff check_1b77d9107148_26 e
example : tests check_1b77d9107148_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十八条（节选）　饮用水水源二级保护区和饮用水水源准保护区内，禁止新建、改建、扩建危险品装卸码头。
直接禁止行为
-/
def check_7cffcf441d6c_18 : Rule := ⟨.direct, "饮用水水源二级保护区和饮用水水源准保护区内，", "", "新建、改建、扩建危险品装卸码头"⟩
theorem rule_7cffcf441d6c_18 (e : Evidence) :
    review check_7cffcf441d6c_18 e = .conflict ↔ conflictFacts check_7cffcf441d6c_18 e :=
  conflict_iff check_7cffcf441d6c_18 e
example : tests check_7cffcf441d6c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十二条（节选）　港口经营人从事港口危险货物作业不得超越经认定的作业资质范围。
直接禁止行为
-/
def check_f3a39d0f87f2_32 : Rule := ⟨.direct, "港口经营人从事港口危险货物作业", "", "超越经认定的作业资质范围"⟩
theorem rule_f3a39d0f87f2_32 (e : Evidence) :
    review check_f3a39d0f87f2_32 e = .conflict ↔ conflictFacts check_f3a39d0f87f2_32 e :=
  conflict_iff check_f3a39d0f87f2_32 e
example : tests check_f3a39d0f87f2_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
