import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十六条（节选）　在工程保护范围内从事农业生产经营活动，不得危害工程安全运行。
直接禁止行为
-/
def check_16a55e2d1ea0_16 : Rule := ⟨.direct, "在工程保护范围内从事农业生产经营活动，", "", "危害工程安全运行"⟩
theorem rule_16a55e2d1ea0_16 (e : Evidence) :
    review check_16a55e2d1ea0_16 e = .conflict ↔ conflictFacts check_16a55e2d1ea0_16 e :=
  conflict_iff check_16a55e2d1ea0_16 e
example : tests check_16a55e2d1ea0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十八条（节选）　禁止在中药材种植过程中超过标准使用农药、化肥等农业投入品。
直接禁止行为
-/
def check_83c1cf6cfbdb_28 : Rule := ⟨.direct, "", "", "在中药材种植过程中超过标准使用农药、化肥等农业投入品"⟩
theorem rule_83c1cf6cfbdb_28 (e : Evidence) :
    review check_83c1cf6cfbdb_28 e = .conflict ↔ conflictFacts check_83c1cf6cfbdb_28 e :=
  conflict_iff check_83c1cf6cfbdb_28 e
example : tests check_83c1cf6cfbdb_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第八条（节选）　接收学校不得以额外招生为由收取接收费用。
直接禁止行为
-/
def check_97cce4475a5f_8 : Rule := ⟨.direct, "接收学校", "", "以额外招生为由收取接收费用"⟩
theorem rule_97cce4475a5f_8 (e : Evidence) :
    review check_97cce4475a5f_8 e = .conflict ↔ conflictFacts check_97cce4475a5f_8 e :=
  conflict_iff check_97cce4475a5f_8 e
example : tests check_97cce4475a5f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十四条（节选）　不得擅自拆迁和占用学校校舍、场地。
擅自行为限制
-/
def check_97cce4475a5f_14 : Rule := ⟨.unilateral, "", "擅自", "拆迁和占用学校校舍、场地"⟩
theorem rule_97cce4475a5f_14 (e : Evidence) :
    review check_97cce4475a5f_14 e = .conflict ↔ conflictFacts check_97cce4475a5f_14 e :=
  conflict_iff check_97cce4475a5f_14 e
example : tests check_97cce4475a5f_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十条（节选）　任何单位不得违反国家规定在户籍、地域、身份等方面设置限制人力资源流动的条件。
直接禁止行为
-/
def check_7dddee3249dd_10 : Rule := ⟨.direct, "任何单位", "", "违反国家规定在户籍、地域、身份等方面设置限制人力资源流动的条件"⟩
theorem rule_7dddee3249dd_10 (e : Evidence) :
    review check_7dddee3249dd_10 e = .conflict ↔ conflictFacts check_7dddee3249dd_10 e :=
  conflict_iff check_7dddee3249dd_10 e
example : tests check_7dddee3249dd_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十五条（节选）　经营性人力资源服务机构不得向个人收取明示服务项目以外的服务费用；
直接禁止行为
-/
def check_7dddee3249dd_35 : Rule := ⟨.direct, "经营性人力资源服务机构", "", "向个人收取明示服务项目以外的服务费用"⟩
theorem rule_7dddee3249dd_35 (e : Evidence) :
    review check_7dddee3249dd_35 e = .conflict ↔ conflictFacts check_7dddee3249dd_35 e :=
  conflict_iff check_7dddee3249dd_35 e
example : tests check_7dddee3249dd_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五条（节选）　地方性法规不得与宪法、法律、行政法规相抵触。
直接禁止行为
-/
def check_98337048664b_5 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规相抵触"⟩
theorem rule_98337048664b_5 (e : Evidence) :
    review check_98337048664b_5 e = .conflict ↔ conflictFacts check_98337048664b_5 e :=
  conflict_iff check_98337048664b_5 e
example : tests check_98337048664b_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十五条（节选）　常务委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_8b1f4985a375_25 : Rule := ⟨.direct, "常务委员会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_8b1f4985a375_25 (e : Evidence) :
    review check_8b1f4985a375_25 e = .conflict ↔ conflictFacts check_8b1f4985a375_25 e :=
  conflict_iff check_8b1f4985a375_25 e
example : tests check_8b1f4985a375_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十一条（节选）　省、市、县人民政府及其有关部门向企业依法作出的政策承诺以及依法订立的合同，不得以政府换届、相关责任人变化或者当地政府政策调整等为由不履行、不兑现。
直接禁止行为
-/
def check_53e4e1419acc_21 : Rule := ⟨.direct, "省、市、县人民政府及其有关部门向企业依法作出的政策承诺以及依法订立的合同，", "", "以政府换届、相关责任人变化或者当地政府政策调整等为由不履行、不兑现"⟩
theorem rule_53e4e1419acc_21 (e : Evidence) :
    review check_53e4e1419acc_21 e = .conflict ↔ conflictFacts check_53e4e1419acc_21 e :=
  conflict_iff check_53e4e1419acc_21 e
example : tests check_53e4e1419acc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十三条（节选）　职工代表依法行使民主管理权利，任何组织和个人不得阻挠和打击报复。
直接禁止行为
-/
def check_4b53a8c74d37_13 : Rule := ⟨.direct, "职工代表依法行使民主管理权利，任何组织和个人", "", "阻挠和打击报复"⟩
theorem rule_4b53a8c74d37_13 (e : Evidence) :
    review check_4b53a8c74d37_13 e = .conflict ↔ conflictFacts check_4b53a8c74d37_13 e :=
  conflict_iff check_4b53a8c74d37_13 e
example : tests check_4b53a8c74d37_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十七条（节选）　财政部门不得以任何形式向作出行政处罚决定的行政执法机关返还罚款、没收的违法所得或者没收非法财物的拍卖款项。
直接禁止行为
-/
def check_40647c718fb4_37 : Rule := ⟨.direct, "财政部门", "", "以任何形式向作出行政处罚决定的行政执法机关返还罚款、没收的违法所得或者没收非法财物的拍卖款项"⟩
theorem rule_40647c718fb4_37 (e : Evidence) :
    review check_40647c718fb4_37 e = .conflict ↔ conflictFacts check_40647c718fb4_37 e :=
  conflict_iff check_40647c718fb4_37 e
example : tests check_40647c718fb4_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第五条（节选）　单位负责人不得兼任会计机构负责人。
直接禁止行为
-/
def check_b2252afcbf85_5 : Rule := ⟨.direct, "单位负责人", "", "兼任会计机构负责人"⟩
theorem rule_b2252afcbf85_5 (e : Evidence) :
    review check_b2252afcbf85_5 e = .conflict ↔ conflictFacts check_b2252afcbf85_5 e :=
  conflict_iff check_b2252afcbf85_5 e
example : tests check_b2252afcbf85_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第六条（节选）　不得授意、指使、强令会计人员违法办理会计事项。
直接禁止行为
-/
def check_b2252afcbf85_6 : Rule := ⟨.direct, "", "", "授意、指使、强令会计人员违法办理会计事项"⟩
theorem rule_b2252afcbf85_6 (e : Evidence) :
    review check_b2252afcbf85_6 e = .conflict ↔ conflictFacts check_b2252afcbf85_6 e :=
  conflict_iff check_b2252afcbf85_6 e
example : tests check_b2252afcbf85_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十条（节选）　没有法律、法规或者国务院决定和命令依据，行政规范性文件不得减损市场主体合法权益或者增加其义务。
直接禁止行为
-/
def check_88c94f584724_10 : Rule := ⟨.direct, "没有法律、法规或者国务院决定和命令依据，行政规范性文件", "", "减损市场主体合法权益或者增加其义务"⟩
theorem rule_88c94f584724_10 (e : Evidence) :
    review check_88c94f584724_10 e = .conflict ↔ conflictFacts check_88c94f584724_10 e :=
  conflict_iff check_88c94f584724_10 e
example : tests check_88c94f584724_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十四条（节选）　禁止在宾馆客房、集体宿舍的寝室、公共浴室、更衣室、卫生间以及针对居民住宅窗口、门口等涉及他人隐私的场所和部位安装、使用具有视（音）频采集功能的技防系统。
直接禁止行为
-/
def check_e126017d3aba_14 : Rule := ⟨.direct, "", "", "在宾馆客房、集体宿舍的寝室、公共浴室、更衣室、卫生间以及针对居民住宅窗口、门口等涉及他人隐私的场所和部位安装、使用具有视（音）频采集功能的技防系统"⟩
theorem rule_e126017d3aba_14 (e : Evidence) :
    review check_e126017d3aba_14 e = .conflict ↔ conflictFacts check_e126017d3aba_14 e :=
  conflict_iff check_e126017d3aba_14 e
example : tests check_e126017d3aba_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第八条（节选）　公安机关各内部机构和基层所（队）不得自行组织招聘辅警。
直接禁止行为
-/
def check_5a79a9060513_8 : Rule := ⟨.direct, "公安机关各内部机构和基层所（队）", "", "自行组织招聘辅警"⟩
theorem rule_5a79a9060513_8 (e : Evidence) :
    review check_5a79a9060513_8 e = .conflict ↔ conflictFacts check_5a79a9060513_8 e :=
  conflict_iff check_5a79a9060513_8 e
example : tests check_5a79a9060513_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十三条（节选）　在未达标前，市、县公安机关暂不得扩大辅警规模。
直接禁止行为
-/
def check_5a79a9060513_23 : Rule := ⟨.direct, "在未达标前，市、县公安机关暂", "", "扩大辅警规模"⟩
theorem rule_5a79a9060513_23 (e : Evidence) :
    review check_5a79a9060513_23 e = .conflict ↔ conflictFacts check_5a79a9060513_23 e :=
  conflict_iff check_5a79a9060513_23 e
example : tests check_5a79a9060513_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四条（节选）　公路受国家保护，任何单位和个人不得破坏、损坏或者非法占用公路、公路用地及公路附属设施。
直接禁止行为
-/
def check_fd7c93069473_4 : Rule := ⟨.direct, "公路受国家保护，任何单位和个人", "", "破坏、损坏或者非法占用公路、公路用地及公路附属设施"⟩
theorem rule_fd7c93069473_4 (e : Evidence) :
    review check_fd7c93069473_4 e = .conflict ↔ conflictFacts check_fd7c93069473_4 e :=
  conflict_iff check_fd7c93069473_4 e
example : tests check_fd7c93069473_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十七条（节选）　禁止在道路两侧和居民区屠宰犬只。
直接禁止行为
-/
def check_484b83c44705_17 : Rule := ⟨.direct, "", "", "在道路两侧和居民区屠宰犬只"⟩
theorem rule_484b83c44705_17 (e : Evidence) :
    review check_484b83c44705_17 e = .conflict ↔ conflictFacts check_484b83c44705_17 e :=
  conflict_iff check_484b83c44705_17 e
example : tests check_484b83c44705_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十四条（节选）　兽医所在单位不得妨碍、拒绝。
直接禁止行为
-/
def check_dd716b4fb974_24 : Rule := ⟨.direct, "兽医所在单位", "", "妨碍、拒绝"⟩
theorem rule_dd716b4fb974_24 (e : Evidence) :
    review check_dd716b4fb974_24 e = .conflict ↔ conflictFacts check_dd716b4fb974_24 e :=
  conflict_iff check_dd716b4fb974_24 e
example : tests check_dd716b4fb974_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十条（节选）　在争议解决之前，争议各方不得改变农业资源利用现状。
直接禁止行为
-/
def check_fab2807a45f4_20 : Rule := ⟨.direct, "在争议解决之前，争议各方", "", "改变农业资源利用现状"⟩
theorem rule_fab2807a45f4_20 (e : Evidence) :
    review check_fab2807a45f4_20 e = .conflict ↔ conflictFacts check_fab2807a45f4_20 e :=
  conflict_iff check_fab2807a45f4_20 e
example : tests check_fab2807a45f4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第四条（节选）　任何一方不得欺诈、胁迫对方。
直接禁止行为
-/
def check_77494c24e603_4 : Rule := ⟨.direct, "任何一方", "", "欺诈、胁迫对方"⟩
theorem rule_77494c24e603_4 (e : Evidence) :
    review check_77494c24e603_4 e = .conflict ↔ conflictFacts check_77494c24e603_4 e :=
  conflict_iff check_77494c24e603_4 e
example : tests check_77494c24e603_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十七条（节选）　各选举工作机构将选民十人以上联名推荐的代表候选人同各政党、各人民团体推荐的代表候选人如实上报，不得增减或者调换。
直接禁止行为
-/
def check_d2e74a1f21c2_27 : Rule := ⟨.direct, "各选举工作机构将选民十人以上联名推荐的代表候选人同各政党、各人民团体推荐的代表候选人如实上报，", "", "增减或者调换"⟩
theorem rule_d2e74a1f21c2_27 (e : Evidence) :
    review check_d2e74a1f21c2_27 e = .conflict ↔ conflictFacts check_d2e74a1f21c2_27 e :=
  conflict_iff check_d2e74a1f21c2_27 e
example : tests check_d2e74a1f21c2_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十九条（节选）　公民参加人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_d2e74a1f21c2_29 : Rule := ⟨.direct, "公民参加人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_d2e74a1f21c2_29 (e : Evidence) :
    review check_d2e74a1f21c2_29 e = .conflict ↔ conflictFacts check_d2e74a1f21c2_29 e :=
  conflict_iff check_d2e74a1f21c2_29 e
example : tests check_d2e74a1f21c2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十七条（节选）　禁止收购、销售重点保护化石。
直接禁止行为
-/
def check_936531c486b1_17 : Rule := ⟨.direct, "", "", "收购、销售重点保护化石"⟩
theorem rule_936531c486b1_17 (e : Evidence) :
    review check_936531c486b1_17 e = .conflict ↔ conflictFacts check_936531c486b1_17 e :=
  conflict_iff check_936531c486b1_17 e
example : tests check_936531c486b1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第二十二条（节选）　委托人不得明示或者暗示鉴定机构、鉴定人按其意图或者特定目的提供鉴定意见。
直接禁止行为
-/
def check_bd4bf52e716e_22 : Rule := ⟨.direct, "委托人", "", "明示或者暗示鉴定机构、鉴定人按其意图或者特定目的提供鉴定意见"⟩
theorem rule_bd4bf52e716e_22 (e : Evidence) :
    review check_bd4bf52e716e_22 e = .conflict ↔ conflictFacts check_bd4bf52e716e_22 e :=
  conflict_iff check_bd4bf52e716e_22 e
example : tests check_bd4bf52e716e_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五十九条（节选）　禁止将危险废物与旅客在同一运输工具上载运。
直接禁止行为
-/
def check_4ccffeecb6d9_59 : Rule := ⟨.direct, "", "", "将危险废物与旅客在同一运输工具上载运"⟩
theorem rule_4ccffeecb6d9_59 (e : Evidence) :
    review check_4ccffeecb6d9_59 e = .conflict ↔ conflictFacts check_4ccffeecb6d9_59 e :=
  conflict_iff check_4ccffeecb6d9_59 e
example : tests check_4ccffeecb6d9_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十二条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_0020b69fd860_22 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_0020b69fd860_22 (e : Evidence) :
    review check_0020b69fd860_22 e = .conflict ↔ conflictFacts check_0020b69fd860_22 e :=
  conflict_iff check_0020b69fd860_22 e
example : tests check_0020b69fd860_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十二条（节选）　工业企业不得通过雨水口、雨水管网等将废水排入市政排水管网。
直接禁止行为
-/
def check_5989b6e871b5_12 : Rule := ⟨.direct, "工业企业", "", "通过雨水口、雨水管网等将废水排入市政排水管网"⟩
theorem rule_5989b6e871b5_12 (e : Evidence) :
    review check_5989b6e871b5_12 e = .conflict ↔ conflictFacts check_5989b6e871b5_12 e :=
  conflict_iff check_5989b6e871b5_12 e
example : tests check_5989b6e871b5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十一条（节选）　预留的燃气设施配套建设用地，任何单位和个人不得擅自改变用途。
擅自行为限制
-/
def check_94644be9d427_11 : Rule := ⟨.unilateral, "预留的燃气设施配套建设用地，任何单位和个人", "擅自", "改变用途"⟩
theorem rule_94644be9d427_11 (e : Evidence) :
    review check_94644be9d427_11 e = .conflict ↔ conflictFacts check_94644be9d427_11 e :=
  conflict_iff check_94644be9d427_11 e
example : tests check_94644be9d427_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第六条（节选）　不得要求基层群众性自治组织重复报送、多头报送、突击报送数据和材料。
直接禁止行为
-/
def check_f2ac13c1d25c_6 : Rule := ⟨.direct, "", "", "要求基层群众性自治组织重复报送、多头报送、突击报送数据和材料"⟩
theorem rule_f2ac13c1d25c_6 (e : Evidence) :
    review check_f2ac13c1d25c_6 e = .conflict ↔ conflictFacts check_f2ac13c1d25c_6 e :=
  conflict_iff check_f2ac13c1d25c_6 e
example : tests check_f2ac13c1d25c_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十三条（节选）　禁止直接排放有毒有害大气污染物。
直接禁止行为
-/
def check_c35d5f74b45e_33 : Rule := ⟨.direct, "", "", "直接排放有毒有害大气污染物"⟩
theorem rule_c35d5f74b45e_33 (e : Evidence) :
    review check_c35d5f74b45e_33 e = .conflict ↔ conflictFacts check_c35d5f74b45e_33 e :=
  conflict_iff check_c35d5f74b45e_33 e
example : tests check_c35d5f74b45e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十条（节选）　禁止载运危险货物的机动船舶在城市航道、通航密集区、渡区、船闸、大型桥梁周围等内河水域进行清舱或者驱气作业。
直接禁止行为
-/
def check_c35d5f74b45e_40 : Rule := ⟨.direct, "", "", "载运危险货物的机动船舶在城市航道、通航密集区、渡区、船闸、大型桥梁周围等内河水域进行清舱或者驱气作业"⟩
theorem rule_c35d5f74b45e_40 (e : Evidence) :
    review check_c35d5f74b45e_40 e = .conflict ↔ conflictFacts check_c35d5f74b45e_40 e :=
  conflict_iff check_c35d5f74b45e_40 e
example : tests check_c35d5f74b45e_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十条（节选）　非因法定事由，不得解除劳动（聘用）合同。
直接禁止行为
-/
def check_d780a4c143d3_20 : Rule := ⟨.direct, "非因法定事由，", "", "解除劳动（聘用）合同"⟩
theorem rule_d780a4c143d3_20 (e : Evidence) :
    review check_d780a4c143d3_20 e = .conflict ↔ conflictFacts check_d780a4c143d3_20 e :=
  conflict_iff check_d780a4c143d3_20 e
example : tests check_d780a4c143d3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第八条（节选）　禁止利用电子游戏机进行赌博和传播淫秽音像。
直接禁止行为
-/
def check_444a3ba97230_8 : Rule := ⟨.direct, "", "", "利用电子游戏机进行赌博和传播淫秽音像"⟩
theorem rule_444a3ba97230_8 (e : Evidence) :
    review check_444a3ba97230_8 e = .conflict ↔ conflictFacts check_444a3ba97230_8 e :=
  conflict_iff check_444a3ba97230_8 e
example : tests check_444a3ba97230_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十九条（节选）　幼儿园不得将儿童交与家长和受托人以外的无关人员。
直接禁止行为
-/
def check_c9f258317277_29 : Rule := ⟨.direct, "幼儿园", "", "将儿童交与家长和受托人以外的无关人员"⟩
theorem rule_c9f258317277_29 (e : Evidence) :
    review check_c9f258317277_29 e = .conflict ↔ conflictFacts check_c9f258317277_29 e :=
  conflict_iff check_c9f258317277_29 e
example : tests check_c9f258317277_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十八条（节选）　禁止在宗教团体、宗教院校、宗教活动场所以外的公共场所散发宗教宣传品。
直接禁止行为
-/
def check_882c7199b59d_28 : Rule := ⟨.direct, "", "", "在宗教团体、宗教院校、宗教活动场所以外的公共场所散发宗教宣传品"⟩
theorem rule_882c7199b59d_28 (e : Evidence) :
    review check_882c7199b59d_28 e = .conflict ↔ conflictFacts check_882c7199b59d_28 e :=
  conflict_iff check_882c7199b59d_28 e
example : tests check_882c7199b59d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十九条（节选）　禁止在宗教院校以外的学校以及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_882c7199b59d_29 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校以及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_882c7199b59d_29 (e : Evidence) :
    review check_882c7199b59d_29 e = .conflict ↔ conflictFacts check_882c7199b59d_29 e :=
  conflict_iff check_882c7199b59d_29 e
example : tests check_882c7199b59d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十四条（节选）　不得将宗教团体、宗教院校、宗教活动场所公共资金存入其他组织银行结算账户或者个人银行账户。
直接禁止行为
-/
def check_882c7199b59d_34 : Rule := ⟨.direct, "", "", "将宗教团体、宗教院校、宗教活动场所公共资金存入其他组织银行结算账户或者个人银行账户"⟩
theorem rule_882c7199b59d_34 (e : Evidence) :
    review check_882c7199b59d_34 e = .conflict ↔ conflictFacts check_882c7199b59d_34 e :=
  conflict_iff check_882c7199b59d_34 e
example : tests check_882c7199b59d_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第五条（节选）　科研人员承担横向委托项目，不得影响其履行岗位职责和完成本职工作。
直接禁止行为
-/
def check_41c39ffe8a20_5 : Rule := ⟨.direct, "科研人员承担横向委托项目，", "", "影响其履行岗位职责和完成本职工作"⟩
theorem rule_41c39ffe8a20_5 (e : Evidence) :
    review check_41c39ffe8a20_5 e = .conflict ↔ conflictFacts check_41c39ffe8a20_5 e :=
  conflict_iff check_41c39ffe8a20_5 e
example : tests check_41c39ffe8a20_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十四条（节选）　任何单位和个人，不得随意抽调农业技术推广机构的技术人员从事与本职无关的工作；
直接禁止行为
-/
def check_32defba479e6_24 : Rule := ⟨.direct, "任何单位和个人，", "", "随意抽调农业技术推广机构的技术人员从事与本职无关的工作"⟩
theorem rule_32defba479e6_24 (e : Evidence) :
    review check_32defba479e6_24 e = .conflict ↔ conflictFacts check_32defba479e6_24 e :=
  conflict_iff check_32defba479e6_24 e
example : tests check_32defba479e6_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十八条（节选）　农业技术推广机构及其所属的经营服务单位的财产、资金和取得的合法收入受法律保护，其他任何单位和个人不得平调、挪用和侵占。
直接禁止行为
-/
def check_32defba479e6_28 : Rule := ⟨.direct, "农业技术推广机构及其所属的经营服务单位的财产、资金和取得的合法收入受法律保护，其他任何单位和个人", "", "平调、挪用和侵占"⟩
theorem rule_32defba479e6_28 (e : Evidence) :
    review check_32defba479e6_28 e = .conflict ↔ conflictFacts check_32defba479e6_28 e :=
  conflict_iff check_32defba479e6_28 e
example : tests check_32defba479e6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第九条（节选）　在广告中不得利用同音字、谐音字篡改成语的原意。
直接禁止行为
-/
def check_0473f72108c5_9 : Rule := ⟨.direct, "在广告中", "", "利用同音字、谐音字篡改成语的原意"⟩
theorem rule_0473f72108c5_9 (e : Evidence) :
    review check_0473f72108c5_9 e = .conflict ↔ conflictFacts check_0473f72108c5_9 e :=
  conflict_iff check_0473f72108c5_9 e
example : tests check_0473f72108c5_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十三条（节选）　归侨、侨眷接受境外亲友捐赠的款物受法律保护，任何单位和个人不得截留、挪用。
直接禁止行为
-/
def check_81124c499603_23 : Rule := ⟨.direct, "归侨、侨眷接受境外亲友捐赠的款物受法律保护，任何单位和个人", "", "截留、挪用"⟩
theorem rule_81124c499603_23 (e : Evidence) :
    review check_81124c499603_23 e = .conflict ↔ conflictFacts check_81124c499603_23 e :=
  conflict_iff check_81124c499603_23 e
example : tests check_81124c499603_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第五条（节选）　禁止对未成年人实施家庭暴力。
直接禁止行为
-/
def check_af323d6bc0c2_5 : Rule := ⟨.direct, "", "", "对未成年人实施家庭暴力"⟩
theorem rule_af323d6bc0c2_5 (e : Evidence) :
    review check_af323d6bc0c2_5 e = .conflict ↔ conflictFacts check_af323d6bc0c2_5 e :=
  conflict_iff check_af323d6bc0c2_5 e
example : tests check_af323d6bc0c2_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第八条（节选）　学校不得违反法律和国家规定强制或者变相强制未成年学生停学、转学、退学。
直接禁止行为
-/
def check_af323d6bc0c2_8 : Rule := ⟨.direct, "学校", "", "违反法律和国家规定强制或者变相强制未成年学生停学、转学、退学"⟩
theorem rule_af323d6bc0c2_8 (e : Evidence) :
    review check_af323d6bc0c2_8 e = .conflict ↔ conflictFacts check_af323d6bc0c2_8 e :=
  conflict_iff check_af323d6bc0c2_8 e
example : tests check_af323d6bc0c2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十六条（节选）　禁止在中小学校、幼儿园、托儿所的教室、寝室、活动室、阅览室和未成年人集中活动的其他室内场所吸烟、饮酒。
直接禁止行为
-/
def check_af323d6bc0c2_26 : Rule := ⟨.direct, "", "", "在中小学校、幼儿园、托儿所的教室、寝室、活动室、阅览室和未成年人集中活动的其他室内场所吸烟、饮酒"⟩
theorem rule_af323d6bc0c2_26 (e : Evidence) :
    review check_af323d6bc0c2_26 e = .conflict ↔ conflictFacts check_af323d6bc0c2_26 e :=
  conflict_iff check_af323d6bc0c2_26 e
example : tests check_af323d6bc0c2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十四条（节选）　选举、罢免村民委员会成员的职权不得授权村民代表会议行使。
直接禁止行为
-/
def check_c28e43681fd5_14 : Rule := ⟨.direct, "选举、罢免村民委员会成员的职权", "", "授权村民代表会议行使"⟩
theorem rule_c28e43681fd5_14 (e : Evidence) :
    review check_c28e43681fd5_14 e = .conflict ↔ conflictFacts check_c28e43681fd5_14 e :=
  conflict_iff check_c28e43681fd5_14 e
example : tests check_c28e43681fd5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第六条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_2bc7a145b9b5_6 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_2bc7a145b9b5_6 (e : Evidence) :
    review check_2bc7a145b9b5_6 e = .conflict ↔ conflictFacts check_2bc7a145b9b5_6 e :=
  conflict_iff check_2bc7a145b9b5_6 e
example : tests check_2bc7a145b9b5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十八条（节选）　任何单位在人员录用中不得拒绝接收符合条件的残疾人。
直接禁止行为
-/
def check_2bc7a145b9b5_18 : Rule := ⟨.direct, "任何单位在人员录用中", "", "拒绝接收符合条件的残疾人"⟩
theorem rule_2bc7a145b9b5_18 (e : Evidence) :
    review check_2bc7a145b9b5_18 e = .conflict ↔ conflictFacts check_2bc7a145b9b5_18 e :=
  conflict_iff check_2bc7a145b9b5_18 e
example : tests check_2bc7a145b9b5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十一条（节选）　禁止其他组织和个人向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_65e28550e7d9_11 : Rule := ⟨.direct, "", "", "其他组织和个人向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_65e28550e7d9_11 (e : Evidence) :
    review check_65e28550e7d9_11 e = .conflict ↔ conflictFacts check_65e28550e7d9_11 e :=
  conflict_iff check_65e28550e7d9_11 e
example : tests check_65e28550e7d9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十八条（节选）　在水工程及设施的管理和保护范围内不得修建影响工程运行、行洪和危害工程安全的建筑物。
直接禁止行为
-/
def check_4f3523a4c652_18 : Rule := ⟨.direct, "在水工程及设施的管理和保护范围内", "", "修建影响工程运行、行洪和危害工程安全的建筑物"⟩
theorem rule_4f3523a4c652_18 (e : Evidence) :
    review check_4f3523a4c652_18 e = .conflict ↔ conflictFacts check_4f3523a4c652_18 e :=
  conflict_iff check_4f3523a4c652_18 e
example : tests check_4f3523a4c652_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十条（节选）　禁止冒用、借用、租用他人献血证件。
直接禁止行为
-/
def check_cb6714bc0a13_10 : Rule := ⟨.direct, "", "", "冒用、借用、租用他人献血证件"⟩
theorem rule_cb6714bc0a13_10 (e : Evidence) :
    review check_cb6714bc0a13_10 e = .conflict ↔ conflictFacts check_cb6714bc0a13_10 e :=
  conflict_iff check_cb6714bc0a13_10 e
example : tests check_cb6714bc0a13_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十二条（节选）　采剥、排土及其他作业，不得给深部和邻近矿山造成危害。
直接禁止行为
-/
def check_8b7aaf407bf8_22 : Rule := ⟨.direct, "采剥、排土及其他作业，", "", "给深部和邻近矿山造成危害"⟩
theorem rule_8b7aaf407bf8_22 (e : Evidence) :
    review check_8b7aaf407bf8_22 e = .conflict ↔ conflictFacts check_8b7aaf407bf8_22 e :=
  conflict_iff check_8b7aaf407bf8_22 e
example : tests check_8b7aaf407bf8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十二条（节选）　防洪规划保留区内不得建设与防洪无关的设施；
直接禁止行为
-/
def check_74cae7631d21_12 : Rule := ⟨.direct, "防洪规划保留区内", "", "建设与防洪无关的设施"⟩
theorem rule_74cae7631d21_12 (e : Evidence) :
    review check_74cae7631d21_12 e = .conflict ↔ conflictFacts check_74cae7631d21_12 e :=
  conflict_iff check_74cae7631d21_12 e
example : tests check_74cae7631d21_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第二十一条（节选）　护堤护岸林由河道管理机构组织营造和管理，其他单位和个人不得侵占、破坏或者非法砍伐。
直接禁止行为
-/
def check_74cae7631d21_21 : Rule := ⟨.direct, "护堤护岸林由河道管理机构组织营造和管理，其他单位和个人", "", "侵占、破坏或者非法砍伐"⟩
theorem rule_74cae7631d21_21 (e : Evidence) :
    review check_74cae7631d21_21 e = .conflict ↔ conflictFacts check_74cae7631d21_21 e :=
  conflict_iff check_74cae7631d21_21 e
example : tests check_74cae7631d21_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第十一条（节选）　新增巡游车经营权不得变更经营主体。
直接禁止行为
-/
def check_88b55be550a7_11 : Rule := ⟨.direct, "新增巡游车经营权", "", "变更经营主体"⟩
theorem rule_88b55be550a7_11 (e : Evidence) :
    review check_88b55be550a7_11 e = .conflict ↔ conflictFacts check_88b55be550a7_11 e :=
  conflict_iff check_88b55be550a7_11 e
example : tests check_88b55be550a7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十七条（节选）　建设工程不得进行转包。
直接禁止行为
-/
def check_9b8b0c46fd08_17 : Rule := ⟨.direct, "建设工程", "", "进行转包"⟩
theorem rule_9b8b0c46fd08_17 (e : Evidence) :
    review check_9b8b0c46fd08_17 e = .conflict ↔ conflictFacts check_9b8b0c46fd08_17 e :=
  conflict_iff check_9b8b0c46fd08_17 e
example : tests check_9b8b0c46fd08_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第四条（节选）　禁止淫秽、色情、有损国家利益、社会公共利益、公共道德的精神产品和文化娱乐活动；
直接禁止行为
-/
def check_808fd3eea8c1_4 : Rule := ⟨.direct, "", "", "淫秽、色情、有损国家利益、社会公共利益、公共道德的精神产品和文化娱乐活动"⟩
theorem rule_808fd3eea8c1_4 (e : Evidence) :
    review check_808fd3eea8c1_4 e = .conflict ↔ conflictFacts check_808fd3eea8c1_4 e :=
  conflict_iff check_808fd3eea8c1_4 e
example : tests check_808fd3eea8c1_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十六条（节选）　禁止任何单位和个人限制、阻碍其他区域的旅行社、导游和旅游服务车辆在本地的合法旅游经营活动。
直接禁止行为
-/
def check_590508e1bd80_26 : Rule := ⟨.direct, "", "", "任何单位和个人限制、阻碍其他区域的旅行社、导游和旅游服务车辆在本地的合法旅游经营活动"⟩
theorem rule_590508e1bd80_26 (e : Evidence) :
    review check_590508e1bd80_26 e = .conflict ↔ conflictFacts check_590508e1bd80_26 e :=
  conflict_iff check_590508e1bd80_26 e
example : tests check_590508e1bd80_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十二条（节选）　公安机关应依法履行指导、监督权限，不得干预单位正常生产经营活动。
直接禁止行为
-/
def check_6d71afaefa2a_12 : Rule := ⟨.direct, "公安机关应依法履行指导、监督权限，", "", "干预单位正常生产经营活动"⟩
theorem rule_6d71afaefa2a_12 (e : Evidence) :
    review check_6d71afaefa2a_12 e = .conflict ↔ conflictFacts check_6d71afaefa2a_12 e :=
  conflict_iff check_6d71afaefa2a_12 e
example : tests check_6d71afaefa2a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十条（节选）　禁止生产、进口或者销售污染物排放超过规定排放标准的机动车。
直接禁止行为
-/
def check_0d77b392756f_10 : Rule := ⟨.direct, "", "", "生产、进口或者销售污染物排放超过规定排放标准的机动车"⟩
theorem rule_0d77b392756f_10 (e : Evidence) :
    review check_0d77b392756f_10 e = .conflict ↔ conflictFacts check_0d77b392756f_10 e :=
  conflict_iff check_0d77b392756f_10 e
example : tests check_0d77b392756f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十六条（节选）　村民委员会成员候选人及其近亲属不得担任选举工作人员。
直接禁止行为
-/
def check_444f7ceef8f3_26 : Rule := ⟨.direct, "村民委员会成员候选人及其近亲属", "", "担任选举工作人员"⟩
theorem rule_444f7ceef8f3_26 (e : Evidence) :
    review check_444f7ceef8f3_26 e = .conflict ↔ conflictFacts check_444f7ceef8f3_26 e :=
  conflict_iff check_444f7ceef8f3_26 e
example : tests check_444f7ceef8f3_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十七条（节选）　任何人不得干扰、影响选民填写选票。
直接禁止行为
-/
def check_444f7ceef8f3_27 : Rule := ⟨.direct, "任何人", "", "干扰、影响选民填写选票"⟩
theorem rule_444f7ceef8f3_27 (e : Evidence) :
    review check_444f7ceef8f3_27 e = .conflict ↔ conflictFacts check_444f7ceef8f3_27 e :=
  conflict_iff check_444f7ceef8f3_27 e
example : tests check_444f7ceef8f3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十四条（节选）　禁止擅自从松材线虫病疫区调运松科植物及其制品。
擅自行为限制
-/
def check_a57b32c2d1d4_24 : Rule := ⟨.unilateral, "", "擅自", "从松材线虫病疫区调运松科植物及其制品"⟩
theorem rule_a57b32c2d1d4_24 (e : Evidence) :
    review check_a57b32c2d1d4_24 e = .conflict ↔ conflictFacts check_a57b32c2d1d4_24 e :=
  conflict_iff check_a57b32c2d1d4_24 e
example : tests check_a57b32c2d1d4_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十四条（节选）　任何单位或者个人，不得擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物。
擅自行为限制
-/
def check_a57b32c2d1d4_34 : Rule := ⟨.unilateral, "任何单位或者个人，", "擅自", "捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物"⟩
theorem rule_a57b32c2d1d4_34 (e : Evidence) :
    review check_a57b32c2d1d4_34 e = .conflict ↔ conflictFacts check_a57b32c2d1d4_34 e :=
  conflict_iff check_a57b32c2d1d4_34 e
example : tests check_a57b32c2d1d4_34 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十八条（节选）　城市（不含县级人民政府所在地以外的建制镇）不得设立助产接生站或个体接生诊所。
直接禁止行为
-/
def check_e4c371b8f299_18 : Rule := ⟨.direct, "城市（不含县级人民政府所在地以外的建制镇）", "", "设立助产接生站或个体接生诊所"⟩
theorem rule_e4c371b8f299_18 (e : Evidence) :
    review check_e4c371b8f299_18 e = .conflict ↔ conflictFacts check_e4c371b8f299_18 e :=
  conflict_iff check_e4c371b8f299_18 e
example : tests check_e4c371b8f299_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十九条（节选）　其他任何组织和个人不得擅自向社会发布灾害性天气预报和气象灾害预警信号。
擅自行为限制
-/
def check_bb2b6795256d_19 : Rule := ⟨.unilateral, "其他任何组织和个人", "擅自", "向社会发布灾害性天气预报和气象灾害预警信号"⟩
theorem rule_bb2b6795256d_19 (e : Evidence) :
    review check_bb2b6795256d_19 e = .conflict ↔ conflictFacts check_bb2b6795256d_19 e :=
  conflict_iff check_bb2b6795256d_19 e
example : tests check_bb2b6795256d_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第十二条（节选）　对可育的水产杂交种不得用作亲本繁育。
直接禁止行为
-/
def check_24cfc3f36006_12 : Rule := ⟨.direct, "对可育的水产杂交种", "", "用作亲本繁育"⟩
theorem rule_24cfc3f36006_12 (e : Evidence) :
    review check_24cfc3f36006_12 e = .conflict ↔ conflictFacts check_24cfc3f36006_12 e :=
  conflict_iff check_24cfc3f36006_12 e
example : tests check_24cfc3f36006_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三十五条（节选）　对防洪、抗旱、供水以及公共安全有重要影响的水库、堤防不得出租、出借或者发包。
直接禁止行为
-/
def check_9e757a629462_35 : Rule := ⟨.direct, "对防洪、抗旱、供水以及公共安全有重要影响的水库、堤防", "", "出租、出借或者发包"⟩
theorem rule_9e757a629462_35 (e : Evidence) :
    review check_9e757a629462_35 e = .conflict ↔ conflictFacts check_9e757a629462_35 e :=
  conflict_iff check_9e757a629462_35 e
example : tests check_9e757a629462_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十六条（节选）　水土保持补偿费专项用于水土流失预防和治理，任何单位和个人不得截留、挤占和挪用。
直接禁止行为
-/
def check_f7223c0aa50d_26 : Rule := ⟨.direct, "水土保持补偿费专项用于水土流失预防和治理，任何单位和个人", "", "截留、挤占和挪用"⟩
theorem rule_f7223c0aa50d_26 (e : Evidence) :
    review check_f7223c0aa50d_26 e = .conflict ↔ conflictFacts check_f7223c0aa50d_26 e :=
  conflict_iff check_f7223c0aa50d_26 e
example : tests check_f7223c0aa50d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十五条（节选）　从事水土保持方案的编制、监理、监测以及水土流失鉴定的单位，不得伪造、篡改、虚报、瞒报有关数据。
直接禁止行为
-/
def check_f7223c0aa50d_35 : Rule := ⟨.direct, "从事水土保持方案的编制、监理、监测以及水土流失鉴定的单位，", "", "伪造、篡改、虚报、瞒报有关数据"⟩
theorem rule_f7223c0aa50d_35 (e : Evidence) :
    review check_f7223c0aa50d_35 e = .conflict ↔ conflictFacts check_f7223c0aa50d_35 e :=
  conflict_iff check_f7223c0aa50d_35 e
example : tests check_f7223c0aa50d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十五条（节选）　禁止其他单位和个人向社会发布水文情报预报。
直接禁止行为
-/
def check_5448d1d67fce_15 : Rule := ⟨.direct, "", "", "其他单位和个人向社会发布水文情报预报"⟩
theorem rule_5448d1d67fce_15 (e : Evidence) :
    review check_5448d1d67fce_15 e = .conflict ↔ conflictFacts check_5448d1d67fce_15 e :=
  conflict_iff check_5448d1d67fce_15 e
example : tests check_5448d1d67fce_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十二条（节选）　在河道管理范围内，禁止堆放、倾倒、掩埋、排放污染水体的物体。
直接禁止行为
-/
def check_5f86fcfe0080_12 : Rule := ⟨.direct, "在河道管理范围内，", "", "堆放、倾倒、掩埋、排放污染水体的物体"⟩
theorem rule_5f86fcfe0080_12 (e : Evidence) :
    review check_5f86fcfe0080_12 e = .conflict ↔ conflictFacts check_5f86fcfe0080_12 e :=
  conflict_iff check_5f86fcfe0080_12 e
example : tests check_5f86fcfe0080_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十三条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
直接禁止行为
-/
def check_5f86fcfe0080_13 : Rule := ⟨.direct, "在堤防和护堤地，", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动"⟩
theorem rule_5f86fcfe0080_13 (e : Evidence) :
    review check_5f86fcfe0080_13 e = .conflict ↔ conflictFacts check_5f86fcfe0080_13 e :=
  conflict_iff check_5f86fcfe0080_13 e
example : tests check_5f86fcfe0080_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十五条（节选）　河道管理范围内不得新增林地和永久基本农田。
直接禁止行为
-/
def check_5f86fcfe0080_15 : Rule := ⟨.direct, "河道管理范围内", "", "新增林地和永久基本农田"⟩
theorem rule_5f86fcfe0080_15 (e : Evidence) :
    review check_5f86fcfe0080_15 e = .conflict ↔ conflictFacts check_5f86fcfe0080_15 e :=
  conflict_iff check_5f86fcfe0080_15 e
example : tests check_5f86fcfe0080_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十一条（节选）　上述活动产生的砂石，不得自行销售；
直接禁止行为
-/
def check_5f86fcfe0080_31 : Rule := ⟨.direct, "上述活动产生的砂石，", "", "自行销售"⟩
theorem rule_5f86fcfe0080_31 (e : Evidence) :
    review check_5f86fcfe0080_31 e = .conflict ↔ conflictFacts check_5f86fcfe0080_31 e :=
  conflict_iff check_5f86fcfe0080_31 e
example : tests check_5f86fcfe0080_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十六条（节选）　不得有在消防车通道和消防车登高操作场地设置停车场（位）、停放车辆、放置障碍物或者乱搭乱建等影响消防车通行和灭火救援的行为。
直接禁止行为
-/
def check_7de84bb45287_26 : Rule := ⟨.direct, "", "", "有在消防车通道和消防车登高操作场地设置停车场（位）、停放车辆、放置障碍物或者乱搭乱建等影响消防车通行和灭火救援的行为"⟩
theorem rule_7de84bb45287_26 (e : Evidence) :
    review check_7de84bb45287_26 e = .conflict ↔ conflictFacts check_7de84bb45287_26 e :=
  conflict_iff check_7de84bb45287_26 e
example : tests check_7de84bb45287_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十七条（节选）　人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_7de84bb45287_27 : Rule := ⟨.direct, "人员密集场所的门窗", "", "设置影响逃生和灭火救援的障碍物"⟩
theorem rule_7de84bb45287_27 (e : Evidence) :
    review check_7de84bb45287_27 e = .conflict ↔ conflictFacts check_7de84bb45287_27 e :=
  conflict_iff check_7de84bb45287_27 e
example : tests check_7de84bb45287_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十六条（节选）　禁止在民用建筑疏散通道、安全出口和消防车通道停放电动自行车、电动摩托车或者为电动自行车、电动摩托车充电。
直接禁止行为
-/
def check_7de84bb45287_36 : Rule := ⟨.direct, "", "", "在民用建筑疏散通道、安全出口和消防车通道停放电动自行车、电动摩托车或者为电动自行车、电动摩托车充电"⟩
theorem rule_7de84bb45287_36 (e : Evidence) :
    review check_7de84bb45287_36 e = .conflict ↔ conflictFacts check_7de84bb45287_36 e :=
  conflict_iff check_7de84bb45287_36 e
example : tests check_7de84bb45287_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十二条（节选）　清真食品生产经营单位和个人，不得生产经营民族禁忌的食品、调料和伪劣清真食品。
直接禁止行为
-/
def check_1fad915e71b0_12 : Rule := ⟨.direct, "清真食品生产经营单位和个人，", "", "生产经营民族禁忌的食品、调料和伪劣清真食品"⟩
theorem rule_1fad915e71b0_12 (e : Evidence) :
    review check_1fad915e71b0_12 e = .conflict ↔ conflictFacts check_1fad915e71b0_12 e :=
  conflict_iff check_1fad915e71b0_12 e
example : tests check_1fad915e71b0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十六条（节选）　非清真屠宰厂（场）生产的肉类产品及其衍生品不得提供给清真食品生产经营者。
直接禁止行为
-/
def check_1fad915e71b0_16 : Rule := ⟨.direct, "非清真屠宰厂（场）生产的肉类产品及其衍生品", "", "提供给清真食品生产经营者"⟩
theorem rule_1fad915e71b0_16 (e : Evidence) :
    review check_1fad915e71b0_16 e = .conflict ↔ conflictFacts check_1fad915e71b0_16 e :=
  conflict_iff check_1fad915e71b0_16 e
example : tests check_1fad915e71b0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十三条（节选）　禁止在渔港水域从事有碍海上交通安全的捕捞作业和养殖生产。
直接禁止行为
-/
def check_6749f98a0a72_13 : Rule := ⟨.direct, "", "", "在渔港水域从事有碍海上交通安全的捕捞作业和养殖生产"⟩
theorem rule_6749f98a0a72_13 (e : Evidence) :
    review check_6749f98a0a72_13 e = .conflict ↔ conflictFacts check_6749f98a0a72_13 e :=
  conflict_iff check_6749f98a0a72_13 e
example : tests check_6749f98a0a72_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十四条（节选）　禁止向渔港水域内排放油类、油类混合物、回填物、废弃物和其他有毒有害物质。
直接禁止行为
-/
def check_6749f98a0a72_14 : Rule := ⟨.direct, "", "", "向渔港水域内排放油类、油类混合物、回填物、废弃物和其他有毒有害物质"⟩
theorem rule_6749f98a0a72_14 (e : Evidence) :
    review check_6749f98a0a72_14 e = .conflict ↔ conflictFacts check_6749f98a0a72_14 e :=
  conflict_iff check_6749f98a0a72_14 e
example : tests check_6749f98a0a72_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十条（节选）　禁止违法占用耕地等建设人工湿地。
直接禁止行为
-/
def check_bf7631348d3d_30 : Rule := ⟨.direct, "", "", "违法占用耕地等建设人工湿地"⟩
theorem rule_bf7631348d3d_30 (e : Evidence) :
    review check_bf7631348d3d_30 e = .conflict ↔ conflictFacts check_bf7631348d3d_30 e :=
  conflict_iff check_bf7631348d3d_30 e
example : tests check_bf7631348d3d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十九条（节选）　对同一违法行为不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_80cae21d12f7_39 : Rule := ⟨.direct, "对同一违法行为", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_80cae21d12f7_39 (e : Evidence) :
    review check_80cae21d12f7_39 e = .conflict ↔ conflictFacts check_80cae21d12f7_39 e :=
  conflict_iff check_80cae21d12f7_39 e
example : tests check_80cae21d12f7_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十二条（节选）　不得转让他人名下的移动电话卡、无线上网卡。
直接禁止行为
-/
def check_d7c453eee350_32 : Rule := ⟨.direct, "", "", "转让他人名下的移动电话卡、无线上网卡"⟩
theorem rule_d7c453eee350_32 (e : Evidence) :
    review check_d7c453eee350_32 e = .conflict ↔ conflictFacts check_d7c453eee350_32 e :=
  conflict_iff check_d7c453eee350_32 e
example : tests check_d7c453eee350_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十二条（节选）　通信、广播电视等线路设施与电力线路设施之间不得相互搭挂。
直接禁止行为
-/
def check_28c7987d7db7_32 : Rule := ⟨.direct, "通信、广播电视等线路设施与电力线路设施之间", "", "相互搭挂"⟩
theorem rule_28c7987d7db7_32 (e : Evidence) :
    review check_28c7987d7db7_32 e = .conflict ↔ conflictFacts check_28c7987d7db7_32 e :=
  conflict_iff check_28c7987d7db7_32 e
example : tests check_28c7987d7db7_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十二条（节选）　电梯检验、检测机构不得在同一市同时承担电梯检验任务和电梯检测服务。
直接禁止行为
-/
def check_e5f1bc90fe6c_32 : Rule := ⟨.direct, "电梯检验、检测机构", "", "在同一市同时承担电梯检验任务和电梯检测服务"⟩
theorem rule_e5f1bc90fe6c_32 (e : Evidence) :
    review check_e5f1bc90fe6c_32 e = .conflict ↔ conflictFacts check_e5f1bc90fe6c_32 e :=
  conflict_iff check_e5f1bc90fe6c_32 e
example : tests check_e5f1bc90fe6c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十条（节选）　畜禽屠宰厂（点）不得出厂（点）未按照规定进行质量安全检验或者检验不合格的畜禽产品。
直接禁止行为
-/
def check_95a90ad40c50_20 : Rule := ⟨.direct, "畜禽屠宰厂（点）", "", "出厂（点）未按照规定进行质量安全检验或者检验不合格的畜禽产品"⟩
theorem rule_95a90ad40c50_20 (e : Evidence) :
    review check_95a90ad40c50_20 e = .conflict ↔ conflictFacts check_95a90ad40c50_20 e :=
  conflict_iff check_95a90ad40c50_20 e
example : tests check_95a90ad40c50_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十三条（节选）　畜禽定点屠宰厂、点以及其他任何单位和个人不得对畜禽或者畜禽产品注水或者注入其他物质。
直接禁止行为
-/
def check_c7178334f4ab_23 : Rule := ⟨.direct, "畜禽定点屠宰厂、点以及其他任何单位和个人", "", "对畜禽或者畜禽产品注水或者注入其他物质"⟩
theorem rule_c7178334f4ab_23 (e : Evidence) :
    review check_c7178334f4ab_23 e = .conflict ↔ conflictFacts check_c7178334f4ab_23 e :=
  conflict_iff check_c7178334f4ab_23 e
example : tests check_c7178334f4ab_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十五条（节选）　禁止在法律、法规和国家规定外增设失信惩戒措施或者加重惩戒。
直接禁止行为
-/
def check_3605e77d032a_25 : Rule := ⟨.direct, "", "", "在法律、法规和国家规定外增设失信惩戒措施或者加重惩戒"⟩
theorem rule_3605e77d032a_25 (e : Evidence) :
    review check_3605e77d032a_25 e = .conflict ↔ conflictFacts check_3605e77d032a_25 e :=
  conflict_iff check_3605e77d032a_25 e
example : tests check_3605e77d032a_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十一条（节选）　科协的经费、资产和各级人民政府拨给科协的不动产受法律保护，任何单位和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_a273af02f0cb_31 : Rule := ⟨.direct, "科协的经费、资产和各级人民政府拨给科协的不动产受法律保护，任何单位和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_a273af02f0cb_31 (e : Evidence) :
    review check_a273af02f0cb_31 e = .conflict ↔ conflictFacts check_a273af02f0cb_31 e :=
  conflict_iff check_a273af02f0cb_31 e
example : tests check_a273af02f0cb_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第十四条（节选）　不符合绿色建筑标准的施工图设计文件，不得出具审查合格证书。
直接禁止行为
-/
def check_bed2fa4b6c06_14 : Rule := ⟨.direct, "不符合绿色建筑标准的施工图设计文件，", "", "出具审查合格证书"⟩
theorem rule_bed2fa4b6c06_14 (e : Evidence) :
    review check_bed2fa4b6c06_14 e = .conflict ↔ conflictFacts check_bed2fa4b6c06_14 e :=
  conflict_iff check_bed2fa4b6c06_14 e
example : tests check_bed2fa4b6c06_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_02b3454c6206_4 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_02b3454c6206_4 (e : Evidence) :
    review check_02b3454c6206_4 e = .conflict ↔ conflictFacts check_02b3454c6206_4 e :=
  conflict_iff check_02b3454c6206_4 e
example : tests check_02b3454c6206_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十四条（节选）　用人单位不得设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件。
直接禁止行为
-/
def check_b0b24fbeb586_34 : Rule := ⟨.direct, "用人单位", "", "设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件"⟩
theorem rule_b0b24fbeb586_34 (e : Evidence) :
    review check_b0b24fbeb586_34 e = .conflict ↔ conflictFacts check_b0b24fbeb586_34 e :=
  conflict_iff check_b0b24fbeb586_34 e
example : tests check_b0b24fbeb586_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十九条（节选）　不得以学费、社会服务收入冲抵生均拨款。
直接禁止行为
-/
def check_b0b24fbeb586_49 : Rule := ⟨.direct, "", "", "以学费、社会服务收入冲抵生均拨款"⟩
theorem rule_b0b24fbeb586_49 (e : Evidence) :
    review check_b0b24fbeb586_49 e = .conflict ↔ conflictFacts check_b0b24fbeb586_49 e :=
  conflict_iff check_b0b24fbeb586_49 e
example : tests check_b0b24fbeb586_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十六条（节选）　逾期未处理的，不得再追究其责任。
直接禁止行为
-/
def check_8c9a21e0286c_26 : Rule := ⟨.direct, "逾期未处理的，", "", "再追究其责任"⟩
theorem rule_8c9a21e0286c_26 (e : Evidence) :
    review check_8c9a21e0286c_26 e = .conflict ↔ conflictFacts check_8c9a21e0286c_26 e :=
  conflict_iff check_8c9a21e0286c_26 e
example : tests check_8c9a21e0286c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十八条（节选）　公共供水管网、地表水能够满足供水需求的地区，禁止取用地下水。
直接禁止行为
-/
def check_cb89febb3c18_28 : Rule := ⟨.direct, "公共供水管网、地表水能够满足供水需求的地区，", "", "取用地下水"⟩
theorem rule_cb89febb3c18_28 (e : Evidence) :
    review check_cb89febb3c18_28 e = .conflict ↔ conflictFacts check_cb89febb3c18_28 e :=
  conflict_iff check_cb89febb3c18_28 e
example : tests check_cb89febb3c18_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十四条（节选）　被检测单位不得拒绝检测。
直接禁止行为
-/
def check_4aae65160395_14 : Rule := ⟨.direct, "被检测单位", "", "拒绝检测"⟩
theorem rule_4aae65160395_14 (e : Evidence) :
    review check_4aae65160395_14 e = .conflict ↔ conflictFacts check_4aae65160395_14 e :=
  conflict_iff check_4aae65160395_14 e
example : tests check_4aae65160395_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十七条（节选）　禁止任何单位和个人超期限生产、销售国家明令淘汰或者达不到国家强制性能效标准的用能产品。
直接禁止行为
-/
def check_4aae65160395_17 : Rule := ⟨.direct, "", "", "任何单位和个人超期限生产、销售国家明令淘汰或者达不到国家强制性能效标准的用能产品"⟩
theorem rule_4aae65160395_17 (e : Evidence) :
    review check_4aae65160395_17 e = .conflict ↔ conflictFacts check_4aae65160395_17 e :=
  conflict_iff check_4aae65160395_17 e
example : tests check_4aae65160395_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十四条（节选）　货运车辆驾驶人不得驾驶违法超限超载货运车辆。
直接禁止行为
-/
def check_1d06e046d1dc_14 : Rule := ⟨.direct, "货运车辆驾驶人", "", "驾驶违法超限超载货运车辆"⟩
theorem rule_1d06e046d1dc_14 (e : Evidence) :
    review check_1d06e046d1dc_14 e = .conflict ↔ conflictFacts check_1d06e046d1dc_14 e :=
  conflict_iff check_1d06e046d1dc_14 e
example : tests check_1d06e046d1dc_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十一条（节选）　任何单位或者个人未经空中交通管理机构批准不得在陆地国界管制空域操控无人驾驶航空器飞行。
须事先取得批准
-/
def check_3f707828146f_11 : Rule := ⟨.prior .approval, "任何单位或者个人未经空中交通管理机构批准", "未经空中交通管理机构批准", "在陆地国界管制空域操控无人驾驶航空器飞行"⟩
theorem rule_3f707828146f_11 (e : Evidence) :
    review check_3f707828146f_11 e = .conflict ↔ conflictFacts check_3f707828146f_11 e :=
  conflict_iff check_3f707828146f_11 e
example : tests check_3f707828146f_11 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第六条（节选）　任何单位不得给公安机关交通管理部门下达或者变相下达罚款指标；
直接禁止行为
-/
def check_f9cae2df8ec3_6 : Rule := ⟨.direct, "任何单位", "", "给公安机关交通管理部门下达或者变相下达罚款指标"⟩
theorem rule_f9cae2df8ec3_6 (e : Evidence) :
    review check_f9cae2df8ec3_6 e = .conflict ↔ conflictFacts check_f9cae2df8ec3_6 e :=
  conflict_iff check_f9cae2df8ec3_6 e
example : tests check_f9cae2df8ec3_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十二条（节选）　禁止使用无效道路运输证从事道路运输。
直接禁止行为
-/
def check_6d5bdf5144eb_12 : Rule := ⟨.direct, "", "", "使用无效道路运输证从事道路运输"⟩
theorem rule_6d5bdf5144eb_12 (e : Evidence) :
    review check_6d5bdf5144eb_12 e = .conflict ↔ conflictFacts check_6d5bdf5144eb_12 e :=
  conflict_iff check_6d5bdf5144eb_12 e
example : tests check_6d5bdf5144eb_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十三条（节选）　客运营运线路经由的地区不得设卡刁难客运经营者；
直接禁止行为
-/
def check_6d5bdf5144eb_23 : Rule := ⟨.direct, "客运营运线路经由的地区", "", "设卡刁难客运经营者"⟩
theorem rule_6d5bdf5144eb_23 (e : Evidence) :
    review check_6d5bdf5144eb_23 e = .conflict ↔ conflictFacts check_6d5bdf5144eb_23 e :=
  conflict_iff check_6d5bdf5144eb_23 e
example : tests check_6d5bdf5144eb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十五条（节选）　电气化铁路接触网及其支柱不得违反规定附挂通信、有线电视电缆等设施设备。
直接禁止行为
-/
def check_6c13638bc8ac_25 : Rule := ⟨.direct, "电气化铁路接触网及其支柱", "", "违反规定附挂通信、有线电视电缆等设施设备"⟩
theorem rule_6c13638bc8ac_25 (e : Evidence) :
    review check_6c13638bc8ac_25 e = .conflict ↔ conflictFacts check_6c13638bc8ac_25 e :=
  conflict_iff check_6c13638bc8ac_25 e
example : tests check_6c13638bc8ac_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第十五条（节选）　在适度利用区内禁止砍挖灌木、野生药材及其他固沙植物。
直接禁止行为
-/
def check_d260a09f575a_15 : Rule := ⟨.direct, "在适度利用区内", "", "砍挖灌木、野生药材及其他固沙植物"⟩
theorem rule_d260a09f575a_15 (e : Evidence) :
    review check_d260a09f575a_15 e = .conflict ↔ conflictFacts check_d260a09f575a_15 e :=
  conflict_iff check_d260a09f575a_15 e
example : tests check_d260a09f575a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十条（节选）　禁止非法改变林地、草地用途。
直接禁止行为
-/
def check_d260a09f575a_20 : Rule := ⟨.direct, "", "", "非法改变林地、草地用途"⟩
theorem rule_d260a09f575a_20 (e : Evidence) :
    review check_d260a09f575a_20 e = .conflict ↔ conflictFacts check_d260a09f575a_20 e :=
  conflict_iff check_d260a09f575a_20 e
example : tests check_d260a09f575a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第六条（节选）　严禁在风景名胜区内毁林、垦荒、狩猎、放牧、挖土、埋坟、凿石、取砂以及其他伤损植被的行为和污染环境；
直接禁止行为
-/
def check_0fb4fa168b77_6 : Rule := ⟨.direct, "", "", "在风景名胜区内毁林、垦荒、狩猎、放牧、挖土、埋坟、凿石、取砂以及其他伤损植被的行为和污染环境"⟩
theorem rule_0fb4fa168b77_6 (e : Evidence) :
    review check_0fb4fa168b77_6 e = .conflict ↔ conflictFacts check_0fb4fa168b77_6 e :=
  conflict_iff check_0fb4fa168b77_6 e
example : tests check_0fb4fa168b77_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第八条（节选）　严禁刻画、涂写、坐骑、占用、拆迁和其他破坏行为。
直接禁止行为
-/
def check_0fb4fa168b77_8 : Rule := ⟨.direct, "", "", "刻画、涂写、坐骑、占用、拆迁和其他破坏行为"⟩
theorem rule_0fb4fa168b77_8 (e : Evidence) :
    review check_0fb4fa168b77_8 e = .conflict ↔ conflictFacts check_0fb4fa168b77_8 e :=
  conflict_iff check_0fb4fa168b77_8 e
example : tests check_0fb4fa168b77_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十三条（节选）　食品小作坊不得从事委托生产活动或者分装生产。
直接禁止行为
-/
def check_7eb974fe22eb_43 : Rule := ⟨.direct, "食品小作坊", "", "从事委托生产活动或者分装生产"⟩
theorem rule_7eb974fe22eb_43 (e : Evidence) :
    review check_7eb974fe22eb_43 e = .conflict ↔ conflictFacts check_7eb974fe22eb_43 e :=
  conflict_iff check_7eb974fe22eb_43 e
example : tests check_7eb974fe22eb_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十二条（节选）　禁止在高速公路建筑控制区内构筑永久性工程设施。
直接禁止行为
-/
def check_8f1a263e830b_12 : Rule := ⟨.direct, "", "", "在高速公路建筑控制区内构筑永久性工程设施"⟩
theorem rule_8f1a263e830b_12 (e : Evidence) :
    review check_8f1a263e830b_12 e = .conflict ↔ conflictFacts check_8f1a263e830b_12 e :=
  conflict_iff check_8f1a263e830b_12 e
example : tests check_8f1a263e830b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十八条（节选）　收取的车辆通行费实行专款专用，任何单位和个人不得截留、挪用和平调。
直接禁止行为
-/
def check_8f1a263e830b_28 : Rule := ⟨.direct, "收取的车辆通行费实行专款专用，任何单位和个人", "", "截留、挪用和平调"⟩
theorem rule_8f1a263e830b_28 (e : Evidence) :
    review check_8f1a263e830b_28 e = .conflict ↔ conflictFacts check_8f1a263e830b_28 e :=
  conflict_iff check_8f1a263e830b_28 e
example : tests check_8f1a263e830b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十九条（节选）　禁止在收费站随意拦截车辆和从事其他与高速公路管理无关的活动。
直接禁止行为
-/
def check_8f1a263e830b_29 : Rule := ⟨.direct, "", "", "在收费站随意拦截车辆和从事其他与高速公路管理无关的活动"⟩
theorem rule_8f1a263e830b_29 (e : Evidence) :
    review check_8f1a263e830b_29 e = .conflict ↔ conflictFacts check_8f1a263e830b_29 e :=
  conflict_iff check_8f1a263e830b_29 e
example : tests check_8f1a263e830b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
