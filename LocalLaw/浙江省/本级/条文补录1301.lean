import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第三条（节选）　实施义务教育，不得收取学费、杂费、借读费、教科书费、作业本费。
直接禁止行为
-/
def check_741d521c1464_3 : Rule := ⟨.direct, "实施义务教育，", "", "收取学费、杂费、借读费、教科书费、作业本费"⟩
theorem rule_741d521c1464_3 (e : Evidence) :
    review check_741d521c1464_3 e = .conflict ↔ conflictFacts check_741d521c1464_3 e :=
  conflict_iff check_741d521c1464_3 e
example : tests check_741d521c1464_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十一条（节选）　承担义务教育任务的学校不得违反县级人民政府教育主管部门的规定招生。
直接禁止行为
-/
def check_741d521c1464_11 : Rule := ⟨.direct, "承担义务教育任务的学校", "", "违反县级人民政府教育主管部门的规定招生"⟩
theorem rule_741d521c1464_11 (e : Evidence) :
    review check_741d521c1464_11 e = .conflict ↔ conflictFacts check_741d521c1464_11 e :=
  conflict_iff check_741d521c1464_11 e
example : tests check_741d521c1464_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第八条（节选）　禁止开发建设破坏乌溪江水资源与环境保护的项目和设施。
直接禁止行为
-/
def check_dd9aa989e981_8 : Rule := ⟨.direct, "", "", "开发建设破坏乌溪江水资源与环境保护的项目和设施"⟩
theorem rule_dd9aa989e981_8 (e : Evidence) :
    review check_dd9aa989e981_8 e = .conflict ↔ conflictFacts check_dd9aa989e981_8 e :=
  conflict_iff check_dd9aa989e981_8 e
example : tests check_dd9aa989e981_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十八条（节选）　主席团成员不得担任国家行政机关的职务；
直接禁止行为
-/
def check_9b4fa6d2f573_38 : Rule := ⟨.direct, "主席团成员", "", "担任国家行政机关的职务"⟩
theorem rule_9b4fa6d2f573_38 (e : Evidence) :
    review check_9b4fa6d2f573_38 e = .conflict ↔ conflictFacts check_9b4fa6d2f573_38 e :=
  conflict_iff check_9b4fa6d2f573_38 e
example : tests check_9b4fa6d2f573_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十条（节选）　禁止从业单位允许其他单位或者个人以本单位名义承揽工程。
直接禁止行为
-/
def check_a0174035763a_10 : Rule := ⟨.direct, "", "", "从业单位允许其他单位或者个人以本单位名义承揽工程"⟩
theorem rule_a0174035763a_10 (e : Evidence) :
    review check_a0174035763a_10 e = .conflict ↔ conflictFacts check_a0174035763a_10 e :=
  conflict_iff check_a0174035763a_10 e
example : tests check_a0174035763a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十一条（节选）　不得在已发现有山体崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患的危险区域设置办公区、生活区、作业区。
直接禁止行为
-/
def check_a0174035763a_21 : Rule := ⟨.direct, "", "", "在已发现有山体崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患的危险区域设置办公区、生活区、作业区"⟩
theorem rule_a0174035763a_21 (e : Evidence) :
    review check_a0174035763a_21 e = .conflict ↔ conflictFacts check_a0174035763a_21 e :=
  conflict_iff check_a0174035763a_21 e
example : tests check_a0174035763a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十八条（节选）　常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_17a953c60732_18 : Rule := ⟨.direct, "常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_17a953c60732_18 (e : Evidence) :
    review check_17a953c60732_18 e = .conflict ↔ conflictFacts check_17a953c60732_18 e :=
  conflict_iff check_17a953c60732_18 e
example : tests check_17a953c60732_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十一条（节选）　在招商引资过程中不得违反法律、法规、规章和国家政策规定承诺优惠条件。
直接禁止行为
-/
def check_fd3f4ddfd8a6_11 : Rule := ⟨.direct, "在招商引资过程中", "", "违反法律、法规、规章和国家政策规定承诺优惠条件"⟩
theorem rule_fd3f4ddfd8a6_11 (e : Evidence) :
    review check_fd3f4ddfd8a6_11 e = .conflict ↔ conflictFacts check_fd3f4ddfd8a6_11 e :=
  conflict_iff check_fd3f4ddfd8a6_11 e
example : tests check_fd3f4ddfd8a6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第二十八条（节选）　没有法律、法规或者国务院决定依据，有关部门、政务服务机构、公共服务运营单位不得索要证明。
直接禁止行为
-/
def check_fd3f4ddfd8a6_28 : Rule := ⟨.direct, "没有法律、法规或者国务院决定依据，有关部门、政务服务机构、公共服务运营单位", "", "索要证明"⟩
theorem rule_fd3f4ddfd8a6_28 (e : Evidence) :
    review check_fd3f4ddfd8a6_28 e = .conflict ↔ conflictFacts check_fd3f4ddfd8a6_28 e :=
  conflict_iff check_fd3f4ddfd8a6_28 e
example : tests check_fd3f4ddfd8a6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十条（节选）　提供代办服务不得收取费用。
直接禁止行为
-/
def check_75335300d542_30 : Rule := ⟨.direct, "提供代办服务", "", "收取费用"⟩
theorem rule_75335300d542_30 (e : Evidence) :
    review check_75335300d542_30 e = .conflict ↔ conflictFacts check_75335300d542_30 e :=
  conflict_iff check_75335300d542_30 e
example : tests check_75335300d542_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十六条（节选）　禁止利用全民健身活动从事迷信、赌博等违法活动。
直接禁止行为
-/
def check_b7d210d21da6_16 : Rule := ⟨.direct, "", "", "利用全民健身活动从事迷信、赌博等违法活动"⟩
theorem rule_b7d210d21da6_16 (e : Evidence) :
    review check_b7d210d21da6_16 e = .conflict ↔ conflictFacts check_b7d210d21da6_16 e :=
  conflict_iff check_b7d210d21da6_16 e
example : tests check_b7d210d21da6_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十一条（节选）　收集的数据不得用于与应对突发事件无关的事项；
直接禁止行为
-/
def check_45e0a4ea979f_21 : Rule := ⟨.direct, "收集的数据", "", "用于与应对突发事件无关的事项"⟩
theorem rule_45e0a4ea979f_21 (e : Evidence) :
    review check_45e0a4ea979f_21 e = .conflict ↔ conflictFacts check_45e0a4ea979f_21 e :=
  conflict_iff check_45e0a4ea979f_21 e
example : tests check_45e0a4ea979f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十四条（节选）　农产品生产经营中不得超范围、超标准使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品；
直接禁止行为
-/
def check_4523d33a27a3_14 : Rule := ⟨.direct, "农产品生产经营中", "", "超范围、超标准使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品"⟩
theorem rule_4523d33a27a3_14 (e : Evidence) :
    review check_4523d33a27a3_14 e = .conflict ↔ conflictFacts check_4523d33a27a3_14 e :=
  conflict_iff check_4523d33a27a3_14 e
example : tests check_4523d33a27a3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第四十七条（节选）　定点医药机构不得从事违反法律、法规和国家、省有关基本医疗保险管理规定的行为。
直接禁止行为
-/
def check_52971fd3a364_47 : Rule := ⟨.direct, "定点医药机构", "", "从事违反法律、法规和国家、省有关基本医疗保险管理规定的行为"⟩
theorem rule_52971fd3a364_47 (e : Evidence) :
    review check_52971fd3a364_47 e = .conflict ↔ conflictFacts check_52971fd3a364_47 e :=
  conflict_iff check_52971fd3a364_47 e
example : tests check_52971fd3a364_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第四条（节选）　华侨捐赠的财产受法律保护，任何单位和个人不得侵占、贪污、挪用、损毁。
直接禁止行为
-/
def check_2e8ccd247d08_4 : Rule := ⟨.direct, "华侨捐赠的财产受法律保护，任何单位和个人", "", "侵占、贪污、挪用、损毁"⟩
theorem rule_2e8ccd247d08_4 (e : Evidence) :
    review check_2e8ccd247d08_4 e = .conflict ↔ conflictFacts check_2e8ccd247d08_4 e :=
  conflict_iff check_2e8ccd247d08_4 e
example : tests check_2e8ccd247d08_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十七条（节选）　受赠人不得擅自改变工程项目的规模和标准。
擅自行为限制
-/
def check_2e8ccd247d08_17 : Rule := ⟨.unilateral, "受赠人", "擅自", "改变工程项目的规模和标准"⟩
theorem rule_2e8ccd247d08_17 (e : Evidence) :
    review check_2e8ccd247d08_17 e = .conflict ↔ conflictFacts check_2e8ccd247d08_17 e :=
  conflict_iff check_2e8ccd247d08_17 e
example : tests check_2e8ccd247d08_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第九条（节选）　任何单位和个人，不得擅自移动或者破坏保护区的界碑、标志物和保护设施。
擅自行为限制
-/
def check_c28bcea0a3d9_9 : Rule := ⟨.unilateral, "任何单位和个人，", "擅自", "移动或者破坏保护区的界碑、标志物和保护设施"⟩
theorem rule_c28bcea0a3d9_9 (e : Evidence) :
    review check_c28bcea0a3d9_9 e = .conflict ↔ conflictFacts check_c28bcea0a3d9_9 e :=
  conflict_iff check_c28bcea0a3d9_9 e
example : tests check_c28bcea0a3d9_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十条（节选）　核心区实行封闭式保护，禁止任何单位和个人进入。
直接禁止行为
-/
def check_c28bcea0a3d9_10 : Rule := ⟨.direct, "核心区实行封闭式保护，", "", "任何单位和个人进入"⟩
theorem rule_c28bcea0a3d9_10 (e : Evidence) :
    review check_c28bcea0a3d9_10 e = .conflict ↔ conflictFacts check_c28bcea0a3d9_10 e :=
  conflict_iff check_c28bcea0a3d9_10 e
example : tests check_c28bcea0a3d9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十一条（节选）　核心区外围的缓冲区只准进入从事科学研究观测活动，禁止开展旅游和生产经营活动。
直接禁止行为
-/
def check_c28bcea0a3d9_11 : Rule := ⟨.direct, "核心区外围的缓冲区只准进入从事科学研究观测活动，", "", "开展旅游和生产经营活动"⟩
theorem rule_c28bcea0a3d9_11 (e : Evidence) :
    review check_c28bcea0a3d9_11 e = .conflict ↔ conflictFacts check_c28bcea0a3d9_11 e :=
  conflict_iff check_c28bcea0a3d9_11 e
example : tests check_c28bcea0a3d9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十二条（节选）　严禁开设与保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_c28bcea0a3d9_12 : Rule := ⟨.direct, "", "", "开设与保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_c28bcea0a3d9_12 (e : Evidence) :
    review check_c28bcea0a3d9_12 e = .conflict ↔ conflictFacts check_c28bcea0a3d9_12 e :=
  conflict_iff check_c28bcea0a3d9_12 e
example : tests check_c28bcea0a3d9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十八条（节选）　在保护区内航行、停泊和作业的船舶，不得违反海洋环境保护法律、法规规定排放油类、油性混合物和其他有害物质。
直接禁止行为
-/
def check_c28bcea0a3d9_18 : Rule := ⟨.direct, "在保护区内航行、停泊和作业的船舶，", "", "违反海洋环境保护法律、法规规定排放油类、油性混合物和其他有害物质"⟩
theorem rule_c28bcea0a3d9_18 (e : Evidence) :
    review check_c28bcea0a3d9_18 e = .conflict ↔ conflictFacts check_c28bcea0a3d9_18 e :=
  conflict_iff check_c28bcea0a3d9_18 e
example : tests check_c28bcea0a3d9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十八条（节选）　公民参加县、乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_9ec180083ac7_38 : Rule := ⟨.direct, "公民参加县、乡两级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_9ec180083ac7_38 (e : Evidence) :
    review check_9ec180083ac7_38 e = .conflict ↔ conflictFacts check_9ec180083ac7_38 e :=
  conflict_iff check_9ec180083ac7_38 e
example : tests check_9ec180083ac7_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十三条（节选）　监督检查部门及其工作人员对调查中知悉的个人信息和商业秘密负有保密义务，不得泄露或者非法向他人提供。
直接禁止行为
-/
def check_72fef06329bb_23 : Rule := ⟨.direct, "监督检查部门及其工作人员对调查中知悉的个人信息和商业秘密负有保密义务，", "", "泄露或者非法向他人提供"⟩
theorem rule_72fef06329bb_23 (e : Evidence) :
    review check_72fef06329bb_23 e = .conflict ↔ conflictFacts check_72fef06329bb_23 e :=
  conflict_iff check_72fef06329bb_23 e
example : tests check_72fef06329bb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三条（节选）　禁止对可再生能源进行破坏性开发利用。
直接禁止行为
-/
def check_b1a3141355f3_3 : Rule := ⟨.direct, "", "", "对可再生能源进行破坏性开发利用"⟩
theorem rule_b1a3141355f3_3 (e : Evidence) :
    review check_b1a3141355f3_3 e = .conflict ↔ conflictFacts check_b1a3141355f3_3 e :=
  conflict_iff check_b1a3141355f3_3 e
example : tests check_b1a3141355f3_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三十一条（节选）　司法鉴定人不得私自接受鉴定委托。
直接禁止行为
-/
def check_e4ea9ff0f7c0_31 : Rule := ⟨.direct, "司法鉴定人", "", "私自接受鉴定委托"⟩
theorem rule_e4ea9ff0f7c0_31 (e : Evidence) :
    review check_e4ea9ff0f7c0_31 e = .conflict ↔ conflictFacts check_e4ea9ff0f7c0_31 e :=
  conflict_iff check_e4ea9ff0f7c0_31 e
example : tests check_e4ea9ff0f7c0_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十三条（节选）　开发建设活动不得破坏历史文化遗产的遗产本体、传统格局、整体风貌、历史文脉。
直接禁止行为
-/
def check_60cad60d0f0b_33 : Rule := ⟨.direct, "开发建设活动", "", "破坏历史文化遗产的遗产本体、传统格局、整体风貌、历史文脉"⟩
theorem rule_60cad60d0f0b_33 (e : Evidence) :
    review check_60cad60d0f0b_33 e = .conflict ↔ conflictFacts check_60cad60d0f0b_33 e :=
  conflict_iff check_60cad60d0f0b_33 e
example : tests check_60cad60d0f0b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十六条（节选）　未确定规划条件的地块，不得出让国有建设用地使用权。
直接禁止行为
-/
def check_60cad60d0f0b_46 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有建设用地使用权"⟩
theorem rule_60cad60d0f0b_46 (e : Evidence) :
    review check_60cad60d0f0b_46 e = .conflict ↔ conflictFacts check_60cad60d0f0b_46 e :=
  conflict_iff check_60cad60d0f0b_46 e
example : tests check_60cad60d0f0b_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第九条（节选）　国土空间规划体系之外不得另设其他空间规划。
直接禁止行为
-/
def check_e17812b3f9ad_9 : Rule := ⟨.direct, "国土空间规划体系之外", "", "另设其他空间规划"⟩
theorem rule_e17812b3f9ad_9 (e : Evidence) :
    review check_e17812b3f9ad_9 e = .conflict ↔ conflictFacts check_e17812b3f9ad_9 e :=
  conflict_iff check_e17812b3f9ad_9 e
example : tests check_e17812b3f9ad_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十三条（节选）　禁止占用永久基本农田发展林果业和挖塘养鱼。
直接禁止行为
-/
def check_e17812b3f9ad_23 : Rule := ⟨.direct, "", "", "占用永久基本农田发展林果业和挖塘养鱼"⟩
theorem rule_e17812b3f9ad_23 (e : Evidence) :
    review check_e17812b3f9ad_23 e = .conflict ↔ conflictFacts check_e17812b3f9ad_23 e :=
  conflict_iff check_e17812b3f9ad_23 e
example : tests check_e17812b3f9ad_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十二条（节选）　非公开募集资金，不得以广告、公开劝诱等方式开展资金募集宣传。
直接禁止行为
-/
def check_2aa226d2ee0f_32 : Rule := ⟨.direct, "非公开募集资金，", "", "以广告、公开劝诱等方式开展资金募集宣传"⟩
theorem rule_2aa226d2ee0f_32 (e : Evidence) :
    review check_2aa226d2ee0f_32 e = .conflict ↔ conflictFacts check_2aa226d2ee0f_32 e :=
  conflict_iff check_2aa226d2ee0f_32 e
example : tests check_2aa226d2ee0f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十一条（节选）　禁止新建、扩建列入淘汰类目录的高污染工业项目；
直接禁止行为
-/
def check_54f0da2e9810_31 : Rule := ⟨.direct, "", "", "新建、扩建列入淘汰类目录的高污染工业项目"⟩
theorem rule_54f0da2e9810_31 (e : Evidence) :
    review check_54f0da2e9810_31 e = .conflict ↔ conflictFacts check_54f0da2e9810_31 e :=
  conflict_iff check_54f0da2e9810_31 e
example : tests check_54f0da2e9810_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第十一条（节选）　禁止利用体育活动从事邪教、迷信、帮会、赌博、色情以及其他违法或者危害人民群众身心健康的活动。
直接禁止行为
-/
def check_f0cabe18ee21_11 : Rule := ⟨.direct, "", "", "利用体育活动从事邪教、迷信、帮会、赌博、色情以及其他违法或者危害人民群众身心健康的活动"⟩
theorem rule_f0cabe18ee21_11 (e : Evidence) :
    review check_f0cabe18ee21_11 e = .conflict ↔ conflictFacts check_f0cabe18ee21_11 e :=
  conflict_iff check_f0cabe18ee21_11 e
example : tests check_f0cabe18ee21_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十三条（节选）　农业劳动者和农业生产经营组织根据自愿原则应用农业技术，任何组织和个人不得强制农业劳动者应用农业技术。
直接禁止行为
-/
def check_f05d2daff2d5_23 : Rule := ⟨.direct, "农业劳动者和农业生产经营组织根据自愿原则应用农业技术，任何组织和个人", "", "强制农业劳动者应用农业技术"⟩
theorem rule_f05d2daff2d5_23 (e : Evidence) :
    review check_f05d2daff2d5_23 e = .conflict ↔ conflictFacts check_f05d2daff2d5_23 e :=
  conflict_iff check_f05d2daff2d5_23 e
example : tests check_f05d2daff2d5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十二条（节选）　承包方享有土地承包经营权流转的自主权，任何组织和个人不得强迫或者阻碍承包方依法流转其承包土地。
直接禁止行为
-/
def check_368ae3638870_22 : Rule := ⟨.direct, "承包方享有土地承包经营权流转的自主权，任何组织和个人", "", "强迫或者阻碍承包方依法流转其承包土地"⟩
theorem rule_368ae3638870_22 (e : Evidence) :
    review check_368ae3638870_22 e = .conflict ↔ conflictFacts check_368ae3638870_22 e :=
  conflict_iff check_368ae3638870_22 e
example : tests check_368ae3638870_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十五条（节选）　土地承包经营权流转收益归承包方所有，任何组织和个人不得侵占、截留、扣缴。
直接禁止行为
-/
def check_368ae3638870_25 : Rule := ⟨.direct, "土地承包经营权流转收益归承包方所有，任何组织和个人", "", "侵占、截留、扣缴"⟩
theorem rule_368ae3638870_25 (e : Evidence) :
    review check_368ae3638870_25 e = .conflict ↔ conflictFacts check_368ae3638870_25 e :=
  conflict_iff check_368ae3638870_25 e
example : tests check_368ae3638870_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十一条（节选）　任何组织和个人无权扣留、强制代保管土地承包经营权证，不得擅自更改土地承包经营权证的内容。
擅自行为限制
-/
def check_368ae3638870_31 : Rule := ⟨.unilateral, "任何组织和个人无权扣留、强制代保管土地承包经营权证，", "擅自", "更改土地承包经营权证的内容"⟩
theorem rule_368ae3638870_31 (e : Evidence) :
    review check_368ae3638870_31 e = .conflict ↔ conflictFacts check_368ae3638870_31 e :=
  conflict_iff check_368ae3638870_31 e
example : tests check_368ae3638870_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第七条（节选）　教师不得体罚、变相体罚或者侮辱学生；
直接禁止行为
-/
def check_8862429a8bcc_7 : Rule := ⟨.direct, "教师", "", "体罚、变相体罚或者侮辱学生"⟩
theorem rule_8862429a8bcc_7 (e : Evidence) :
    review check_8862429a8bcc_7 e = .conflict ↔ conflictFacts check_8862429a8bcc_7 e :=
  conflict_iff check_8862429a8bcc_7 e
example : tests check_8862429a8bcc_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第八条（节选）　不得单纯以升学率、学生成绩作为对教师晋升工资和职务、实施奖惩的依据。
直接禁止行为
-/
def check_8862429a8bcc_8 : Rule := ⟨.direct, "", "", "单纯以升学率、学生成绩作为对教师晋升工资和职务、实施奖惩的依据"⟩
theorem rule_8862429a8bcc_8 (e : Evidence) :
    review check_8862429a8bcc_8 e = .conflict ↔ conflictFacts check_8862429a8bcc_8 e :=
  conflict_iff check_8862429a8bcc_8 e
example : tests check_8862429a8bcc_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第二十四条（节选）　村民会议或者村民代表会议依法形成的决定不得随意更改。
直接禁止行为
-/
def check_d911870738d1_24 : Rule := ⟨.direct, "村民会议或者村民代表会议依法形成的决定", "", "随意更改"⟩
theorem rule_d911870738d1_24 (e : Evidence) :
    review check_d911870738d1_24 e = .conflict ↔ conflictFacts check_d911870738d1_24 e :=
  conflict_iff check_d911870738d1_24 e
example : tests check_d911870738d1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十条（节选）　村民委员会成员及其配偶、父母子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女，以及村文书、村报账员不得担任村务监督委员会成员。
直接禁止行为
-/
def check_d911870738d1_30 : Rule := ⟨.direct, "村民委员会成员及其配偶、父母子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女，以及村文书、村报账员", "", "担任村务监督委员会成员"⟩
theorem rule_d911870738d1_30 (e : Evidence) :
    review check_d911870738d1_30 e = .conflict ↔ conflictFacts check_d911870738d1_30 e :=
  conflict_iff check_d911870738d1_30 e
example : tests check_d911870738d1_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第十六条（节选）　经营者不得自行保留消费者的照片和底片。
直接禁止行为
-/
def check_6e24f15f4f76_16 : Rule := ⟨.direct, "经营者", "", "自行保留消费者的照片和底片"⟩
theorem rule_6e24f15f4f76_16 (e : Evidence) :
    review check_6e24f15f4f76_16 e = .conflict ↔ conflictFacts check_6e24f15f4f76_16 e :=
  conflict_iff check_6e24f15f4f76_16 e
example : tests check_6e24f15f4f76_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十一条（节选）　科学、合理制定临床用血计划，不得浪费和滥用血液。
直接禁止行为
-/
def check_652dc64df345_21 : Rule := ⟨.direct, "科学、合理制定临床用血计划，", "", "浪费和滥用血液"⟩
theorem rule_652dc64df345_21 (e : Evidence) :
    review check_652dc64df345_21 e = .conflict ↔ conflictFacts check_652dc64df345_21 e :=
  conflict_iff check_652dc64df345_21 e
example : tests check_652dc64df345_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十七条（节选）　采剥、排土及其他作业不得给矿山深部和邻近矿山造成危害。
直接禁止行为
-/
def check_faaa796157c7_17 : Rule := ⟨.direct, "采剥、排土及其他作业", "", "给矿山深部和邻近矿山造成危害"⟩
theorem rule_faaa796157c7_17 (e : Evidence) :
    review check_faaa796157c7_17 e = .conflict ↔ conflictFacts check_faaa796157c7_17 e :=
  conflict_iff check_faaa796157c7_17 e
example : tests check_faaa796157c7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十六条（节选）　子女、其他亲属及任何单位和个人不得干涉老年人依法离婚、再婚及婚后生活。
直接禁止行为
-/
def check_a606f180ae58_16 : Rule := ⟨.direct, "子女、其他亲属及任何单位和个人", "", "干涉老年人依法离婚、再婚及婚后生活"⟩
theorem rule_a606f180ae58_16 (e : Evidence) :
    review check_a606f180ae58_16 e = .conflict ↔ conflictFacts check_a606f180ae58_16 e :=
  conflict_iff check_a606f180ae58_16 e
example : tests check_a606f180ae58_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十六条（节选）　禁止在机动车上安装和使用接收交通技术监控设备信号或者影响交通技术监控设备正常使用的装置。
直接禁止行为
-/
def check_8466f6c8c5a3_16 : Rule := ⟨.direct, "", "", "在机动车上安装和使用接收交通技术监控设备信号或者影响交通技术监控设备正常使用的装置"⟩
theorem rule_8466f6c8c5a3_16 (e : Evidence) :
    review check_8466f6c8c5a3_16 e = .conflict ↔ conflictFacts check_8466f6c8c5a3_16 e :=
  conflict_iff check_8466f6c8c5a3_16 e
example : tests check_8466f6c8c5a3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二条（节选）　禁止民族歧视和破坏民族团结、损害民族关系的行为。
直接禁止行为
-/
def check_adda88e9c657_2 : Rule := ⟨.direct, "", "", "民族歧视和破坏民族团结、损害民族关系的行为"⟩
theorem rule_adda88e9c657_2 (e : Evidence) :
    review check_adda88e9c657_2 e = .conflict ↔ conflictFacts check_adda88e9c657_2 e :=
  conflict_iff check_adda88e9c657_2 e
example : tests check_adda88e9c657_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第五十九条（节选）　不得以任何形式歧视或者变相歧视残疾人。
直接禁止行为
-/
def check_14fe127ce9b8_59 : Rule := ⟨.direct, "", "", "以任何形式歧视或者变相歧视残疾人"⟩
theorem rule_14fe127ce9b8_59 (e : Evidence) :
    review check_14fe127ce9b8_59 e = .conflict ↔ conflictFacts check_14fe127ce9b8_59 e :=
  conflict_iff check_14fe127ce9b8_59 e
example : tests check_14fe127ce9b8_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十一条（节选）　化妆品广告、美容广告不得含有表示功效、安全性的断言或者保证的内容。
直接禁止行为
-/
def check_f88a3c505d39_11 : Rule := ⟨.direct, "化妆品广告、美容广告", "", "含有表示功效、安全性的断言或者保证的内容"⟩
theorem rule_f88a3c505d39_11 (e : Evidence) :
    review check_f88a3c505d39_11 e = .conflict ↔ conflictFacts check_f88a3c505d39_11 e :=
  conflict_iff check_f88a3c505d39_11 e
example : tests check_f88a3c505d39_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十五条（节选）　游戏广告不得含有不利于未成年人身心健康的内容。
直接禁止行为
-/
def check_f88a3c505d39_15 : Rule := ⟨.direct, "游戏广告", "", "含有不利于未成年人身心健康的内容"⟩
theorem rule_f88a3c505d39_15 (e : Evidence) :
    review check_f88a3c505d39_15 e = .conflict ↔ conflictFacts check_f88a3c505d39_15 e :=
  conflict_iff check_f88a3c505d39_15 e
example : tests check_f88a3c505d39_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十九条（节选）　利用电视、互联网发布或者发送广告，不得影响用户正常使用电视、互联网。
直接禁止行为
-/
def check_f88a3c505d39_19 : Rule := ⟨.direct, "利用电视、互联网发布或者发送广告，", "", "影响用户正常使用电视、互联网"⟩
theorem rule_f88a3c505d39_19 (e : Evidence) :
    review check_f88a3c505d39_19 e = .conflict ↔ conflictFacts check_f88a3c505d39_19 e :=
  conflict_iff check_f88a3c505d39_19 e
example : tests check_f88a3c505d39_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十一条（节选）　设区的市、县（市）不得开办或者联合开办跨地区的广播电视台；
直接禁止行为
-/
def check_572cf33c114c_11 : Rule := ⟨.direct, "设区的市、县（市）", "", "开办或者联合开办跨地区的广播电视台"⟩
theorem rule_572cf33c114c_11 (e : Evidence) :
    review check_572cf33c114c_11 e = .conflict ↔ conflictFacts check_572cf33c114c_11 e :=
  conflict_iff check_572cf33c114c_11 e
example : tests check_572cf33c114c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十二条（节选）　境外影视剧播出的比例不得超出国家有关规定。
直接禁止行为
-/
def check_572cf33c114c_22 : Rule := ⟨.direct, "境外影视剧播出的比例", "", "超出国家有关规定"⟩
theorem rule_572cf33c114c_22 (e : Evidence) :
    review check_572cf33c114c_22 e = .conflict ↔ conflictFacts check_572cf33c114c_22 e :=
  conflict_iff check_572cf33c114c_22 e
example : tests check_572cf33c114c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十一条（节选）　广播电视工程和设施受法律保护，任何单位和个人不得侵占、干扰、哄抢、偷盗或者以其他形式进行破坏。
直接禁止行为
-/
def check_572cf33c114c_31 : Rule := ⟨.direct, "广播电视工程和设施受法律保护，任何单位和个人", "", "侵占、干扰、哄抢、偷盗或者以其他形式进行破坏"⟩
theorem rule_572cf33c114c_31 (e : Evidence) :
    review check_572cf33c114c_31 e = .conflict ↔ conflictFacts check_572cf33c114c_31 e :=
  conflict_iff check_572cf33c114c_31 e
example : tests check_572cf33c114c_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十二条（节选）　勘察、设计承包商不得在设计文件中指定使用特定生产经营单位提供的建筑材料和设备。
直接禁止行为
-/
def check_f1f575bc8621_22 : Rule := ⟨.direct, "勘察、设计承包商", "", "在设计文件中指定使用特定生产经营单位提供的建筑材料和设备"⟩
theorem rule_f1f575bc8621_22 (e : Evidence) :
    review check_f1f575bc8621_22 e = .conflict ↔ conflictFacts check_f1f575bc8621_22 e :=
  conflict_iff check_f1f575bc8621_22 e
example : tests check_f1f575bc8621_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第十七条（节选）　工程勘察设计单位不得以任何形式将其承接的工程勘察设计业务转包给其他工程勘察设计单位。
直接禁止行为
-/
def check_9a4dde59e5ff_17 : Rule := ⟨.direct, "工程勘察设计单位", "", "以任何形式将其承接的工程勘察设计业务转包给其他工程勘察设计单位"⟩
theorem rule_9a4dde59e5ff_17 (e : Evidence) :
    review check_9a4dde59e5ff_17 e = .conflict ↔ conflictFacts check_9a4dde59e5ff_17 e :=
  conflict_iff check_9a4dde59e5ff_17 e
example : tests check_9a4dde59e5ff_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十三条（节选）　工程勘察设计单位不得在设计文件中指定使用特定生产经营单位的材料、设备。
直接禁止行为
-/
def check_9a4dde59e5ff_23 : Rule := ⟨.direct, "工程勘察设计单位", "", "在设计文件中指定使用特定生产经营单位的材料、设备"⟩
theorem rule_9a4dde59e5ff_23 (e : Evidence) :
    review check_9a4dde59e5ff_23 e = .conflict ↔ conflictFacts check_9a4dde59e5ff_23 e :=
  conflict_iff check_9a4dde59e5ff_23 e
example : tests check_9a4dde59e5ff_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第六条（节选）　业主应对单位工程实行总包，不得肢解发包。
直接禁止行为
-/
def check_8ef5f872e704_6 : Rule := ⟨.direct, "业主应对单位工程实行总包，", "", "肢解发包"⟩
theorem rule_8ef5f872e704_6 (e : Evidence) :
    review check_8ef5f872e704_6 e = .conflict ↔ conflictFacts check_8ef5f872e704_6 e :=
  conflict_iff check_8ef5f872e704_6 e
example : tests check_8ef5f872e704_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十五条（节选）　勘察设计承包商应按合同确定的勘察设计周期进行勘察设计，不得擅自推迟提交勘察设计文件。
擅自行为限制
-/
def check_8ef5f872e704_15 : Rule := ⟨.unilateral, "勘察设计承包商应按合同确定的勘察设计周期进行勘察设计，", "擅自", "推迟提交勘察设计文件"⟩
theorem rule_8ef5f872e704_15 (e : Evidence) :
    review check_8ef5f872e704_15 e = .conflict ↔ conflictFacts check_8ef5f872e704_15 e :=
  conflict_iff check_8ef5f872e704_15 e
example : tests check_8ef5f872e704_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十四条（节选）　禁止任何机关、公用企业或其他依法具有独占地位的单位限定他人购买其指定的经营者的建筑材料、设备、构配件。
直接禁止行为
-/
def check_8ef5f872e704_34 : Rule := ⟨.direct, "", "", "任何机关、公用企业或其他依法具有独占地位的单位限定他人购买其指定的经营者的建筑材料、设备、构配件"⟩
theorem rule_8ef5f872e704_34 (e : Evidence) :
    review check_8ef5f872e704_34 e = .conflict ↔ conflictFacts check_8ef5f872e704_34 e :=
  conflict_iff check_8ef5f872e704_34 e
example : tests check_8ef5f872e704_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府征兵办公室不得接收或者调换被部队退回的新兵。
直接禁止行为
-/
def check_639556777e20_30 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府征兵办公室", "", "接收或者调换被部队退回的新兵"⟩
theorem rule_639556777e20_30 (e : Evidence) :
    review check_639556777e20_30 e = .conflict ↔ conflictFacts check_639556777e20_30 e :=
  conflict_iff check_639556777e20_30 e
example : tests check_639556777e20_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第九条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_9333a2f21fd9_9 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_9333a2f21fd9_9 (e : Evidence) :
    review check_9333a2f21fd9_9 e = .conflict ↔ conflictFacts check_9333a2f21fd9_9 e :=
  conflict_iff check_9333a2f21fd9_9 e
example : tests check_9333a2f21fd9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十八条（节选）　志愿服务组织、志愿服务对象未经志愿者本人同意，不得公开或者泄露其信息。
须事先取得同意
-/
def check_9333a2f21fd9_28 : Rule := ⟨.prior .consent, "志愿服务组织、志愿服务对象未经志愿者本人同意，", "未经志愿者本人同意", "公开或者泄露其信息"⟩
theorem rule_9333a2f21fd9_28 (e : Evidence) :
    review check_9333a2f21fd9_28 e = .conflict ↔ conflictFacts check_9333a2f21fd9_28 e :=
  conflict_iff check_9333a2f21fd9_28 e
example : tests check_9333a2f21fd9_28 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十三条（节选）　新建、改建、扩建中小学、幼儿园、托儿所、青少年宫等未成年人活动场所的房屋和养老服务用房的，禁止在二层以上部位使用玻璃建筑幕墙或者石材建筑幕墙。
直接禁止行为
-/
def check_3386188d33d6_13 : Rule := ⟨.direct, "新建、改建、扩建中小学、幼儿园、托儿所、青少年宫等未成年人活动场所的房屋和养老服务用房的，", "", "在二层以上部位使用玻璃建筑幕墙或者石材建筑幕墙"⟩
theorem rule_3386188d33d6_13 (e : Evidence) :
    review check_3386188d33d6_13 e = .conflict ↔ conflictFacts check_3386188d33d6_13 e :=
  conflict_iff check_3386188d33d6_13 e
example : tests check_3386188d33d6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二十三条（节选）　其他任何单位和个人不得擅自调整分成比例。
擅自行为限制
-/
def check_bfbeabfd8dc9_23 : Rule := ⟨.unilateral, "其他任何单位和个人", "擅自", "调整分成比例"⟩
theorem rule_bfbeabfd8dc9_23 (e : Evidence) :
    review check_bfbeabfd8dc9_23 e = .conflict ↔ conflictFacts check_bfbeabfd8dc9_23 e :=
  conflict_iff check_bfbeabfd8dc9_23 e
example : tests check_bfbeabfd8dc9_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十七条（节选）　禁止收取进场费、分摊费等不合理费用。
直接禁止行为
-/
def check_8874c67ea657_17 : Rule := ⟨.direct, "", "", "收取进场费、分摊费等不合理费用"⟩
theorem rule_8874c67ea657_17 (e : Evidence) :
    review check_8874c67ea657_17 e = .conflict ↔ conflictFacts check_8874c67ea657_17 e :=
  conflict_iff check_8874c67ea657_17 e
example : tests check_8874c67ea657_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第九条（节选）　禁止伪造、变造、转让、出租、出借无线电频率使用许可证或者无线电台执照。
直接禁止行为
-/
def check_733d5bc98035_9 : Rule := ⟨.direct, "", "", "伪造、变造、转让、出租、出借无线电频率使用许可证或者无线电台执照"⟩
theorem rule_733d5bc98035_9 (e : Evidence) :
    review check_733d5bc98035_9 e = .conflict ↔ conflictFacts check_733d5bc98035_9 e :=
  conflict_iff check_733d5bc98035_9 e
example : tests check_733d5bc98035_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十四条（节选）　专业电竞酒店和非专业电竞酒店的电竞房区域不得允许未成年人进入。
直接禁止行为
-/
def check_ccccba7c81f0_34 : Rule := ⟨.direct, "专业电竞酒店和非专业电竞酒店的电竞房区域", "", "允许未成年人进入"⟩
theorem rule_ccccba7c81f0_34 (e : Evidence) :
    review check_ccccba7c81f0_34 e = .conflict ↔ conflictFacts check_ccccba7c81f0_34 e :=
  conflict_iff check_ccccba7c81f0_34 e
example : tests check_ccccba7c81f0_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第十二条（节选）　各级机关不得违反规定新建、改建、扩建或者购置办公用房。
直接禁止行为
-/
def check_85e494e48f28_12 : Rule := ⟨.direct, "各级机关", "", "违反规定新建、改建、扩建或者购置办公用房"⟩
theorem rule_85e494e48f28_12 (e : Evidence) :
    review check_85e494e48f28_12 e = .conflict ↔ conflictFacts check_85e494e48f28_12 e :=
  conflict_iff check_85e494e48f28_12 e
example : tests check_85e494e48f28_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十六条（节选）　选民不得委托他人提名。
直接禁止行为
-/
def check_0a37f9b61e1a_16 : Rule := ⟨.direct, "选民", "", "委托他人提名"⟩
theorem rule_0a37f9b61e1a_16 (e : Evidence) :
    review check_0a37f9b61e1a_16 e = .conflict ↔ conflictFacts check_0a37f9b61e1a_16 e :=
  conflict_iff check_0a37f9b61e1a_16 e
example : tests check_0a37f9b61e1a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十二条（节选）　疫木不得调出松材线虫病发生区。
直接禁止行为
-/
def check_8c7969bfd8c5_12 : Rule := ⟨.direct, "疫木", "", "调出松材线虫病发生区"⟩
theorem rule_8c7969bfd8c5_12 (e : Evidence) :
    review check_8c7969bfd8c5_12 e = .conflict ↔ conflictFacts check_8c7969bfd8c5_12 e :=
  conflict_iff check_8c7969bfd8c5_12 e
example : tests check_8c7969bfd8c5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十七条（节选）　禁止伪造、涂改、转让、出租或者出借计量认证合格证书。
直接禁止行为
-/
def check_07db8d648960_17 : Rule := ⟨.direct, "", "", "伪造、涂改、转让、出租或者出借计量认证合格证书"⟩
theorem rule_07db8d648960_17 (e : Evidence) :
    review check_07db8d648960_17 e = .conflict ↔ conflictFacts check_07db8d648960_17 e :=
  conflict_iff check_07db8d648960_17 e
example : tests check_07db8d648960_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十八条（节选）　检验机构收取检验费用不得违反国家和省有关价格管理的规定。
直接禁止行为
-/
def check_07db8d648960_28 : Rule := ⟨.direct, "检验机构收取检验费用", "", "违反国家和省有关价格管理的规定"⟩
theorem rule_07db8d648960_28 (e : Evidence) :
    review check_07db8d648960_28 e = .conflict ↔ conflictFacts check_07db8d648960_28 e :=
  conflict_iff check_07db8d648960_28 e
example : tests check_07db8d648960_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三十五条（节选）　禁止利用天然阔叶林烧制木炭。
直接禁止行为
-/
def check_1c112990b7c6_35 : Rule := ⟨.direct, "", "", "利用天然阔叶林烧制木炭"⟩
theorem rule_1c112990b7c6_35 (e : Evidence) :
    review check_1c112990b7c6_35 e = .conflict ↔ conflictFacts check_1c112990b7c6_35 e :=
  conflict_iff check_1c112990b7c6_35 e
example : tests check_1c112990b7c6_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十一条（节选）　禁止将骨灰装棺土葬。
直接禁止行为
-/
def check_a5d48e7916ba_21 : Rule := ⟨.direct, "", "", "将骨灰装棺土葬"⟩
theorem rule_a5d48e7916ba_21 (e : Evidence) :
    review check_a5d48e7916ba_21 e = .conflict ↔ conflictFacts check_a5d48e7916ba_21 e :=
  conflict_iff check_a5d48e7916ba_21 e
example : tests check_a5d48e7916ba_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十六条（节选）　乡村骨灰存放处、乡村公益性墓地主要存放本乡（镇）、村死亡人员的骨灰，不得从事经营性活动。
直接禁止行为
-/
def check_a5d48e7916ba_26 : Rule := ⟨.direct, "乡村骨灰存放处、乡村公益性墓地主要存放本乡（镇）、村死亡人员的骨灰，", "", "从事经营性活动"⟩
theorem rule_a5d48e7916ba_26 (e : Evidence) :
    review check_a5d48e7916ba_26 e = .conflict ↔ conflictFacts check_a5d48e7916ba_26 e :=
  conflict_iff check_a5d48e7916ba_26 e
example : tests check_a5d48e7916ba_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十九条（节选）　禁止建造宗族墓地、家族墓地。
直接禁止行为
-/
def check_a5d48e7916ba_29 : Rule := ⟨.direct, "", "", "建造宗族墓地、家族墓地"⟩
theorem rule_a5d48e7916ba_29 (e : Evidence) :
    review check_a5d48e7916ba_29 e = .conflict ↔ conflictFacts check_a5d48e7916ba_29 e :=
  conflict_iff check_a5d48e7916ba_29 e
example : tests check_a5d48e7916ba_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十一条（节选）　禁止在广场、公路、街道、学校等公共场所从事殡仪活动。
直接禁止行为
-/
def check_a5d48e7916ba_31 : Rule := ⟨.direct, "", "", "在广场、公路、街道、学校等公共场所从事殡仪活动"⟩
theorem rule_a5d48e7916ba_31 (e : Evidence) :
    review check_a5d48e7916ba_31 e = .conflict ↔ conflictFacts check_a5d48e7916ba_31 e :=
  conflict_iff check_a5d48e7916ba_31 e
example : tests check_a5d48e7916ba_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十二条（节选）　禁止制造、销售封建迷信丧葬用品。
直接禁止行为
-/
def check_a5d48e7916ba_32 : Rule := ⟨.direct, "", "", "制造、销售封建迷信丧葬用品"⟩
theorem rule_a5d48e7916ba_32 (e : Evidence) :
    review check_a5d48e7916ba_32 e = .conflict ↔ conflictFacts check_a5d48e7916ba_32 e :=
  conflict_iff check_a5d48e7916ba_32 e
example : tests check_a5d48e7916ba_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十三条（节选）　任何单位或者个人使用的无线电台（站）和其他仪器、装置，不得对民用航空无线电专用频率的正常使用产生干扰。
直接禁止行为
-/
def check_a1ecc1898a52_23 : Rule := ⟨.direct, "任何单位或者个人使用的无线电台（站）和其他仪器、装置，", "", "对民用航空无线电专用频率的正常使用产生干扰"⟩
theorem rule_a1ecc1898a52_23 (e : Evidence) :
    review check_a1ecc1898a52_23 e = .conflict ↔ conflictFacts check_a1ecc1898a52_23 e :=
  conflict_iff check_a1ecc1898a52_23 e
example : tests check_a1ecc1898a52_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十条（节选）　其他单位和个人不得向社会发布公众气象预报、灾害性天气警报。
直接禁止行为
-/
def check_7934e130489a_10 : Rule := ⟨.direct, "其他单位和个人", "", "向社会发布公众气象预报、灾害性天气警报"⟩
theorem rule_7934e130489a_10 (e : Evidence) :
    review check_7934e130489a_10 e = .conflict ↔ conflictFacts check_7934e130489a_10 e :=
  conflict_iff check_7934e130489a_10 e
example : tests check_7934e130489a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十九条（节选）　禁止侵占、损毁气象设施、场地以及干扰气象专用频道、信道等行为；
直接禁止行为
-/
def check_7934e130489a_29 : Rule := ⟨.direct, "", "", "侵占、损毁气象设施、场地以及干扰气象专用频道、信道等行为"⟩
theorem rule_7934e130489a_29 (e : Evidence) :
    review check_7934e130489a_29 e = .conflict ↔ conflictFacts check_7934e130489a_29 e :=
  conflict_iff check_7934e130489a_29 e
example : tests check_7934e130489a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十四条（节选）　不得传播虚假和其他误导公众的气象灾害预警信息。
直接禁止行为
-/
def check_97c2d006f5e4_24 : Rule := ⟨.direct, "", "", "传播虚假和其他误导公众的气象灾害预警信息"⟩
theorem rule_97c2d006f5e4_24 (e : Evidence) :
    review check_97c2d006f5e4_24 e = .conflict ↔ conflictFacts check_97c2d006f5e4_24 e :=
  conflict_iff check_97c2d006f5e4_24 e
example : tests check_97c2d006f5e4_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十五条（节选）　用于漂流、游乐等水上活动的竹筏、橡皮艇、摩托艇、水上自行车、脚踏船、水上气球等不得超越划定的水域范围活动。
直接禁止行为
-/
def check_b99909327e05_35 : Rule := ⟨.direct, "用于漂流、游乐等水上活动的竹筏、橡皮艇、摩托艇、水上自行车、脚踏船、水上气球等", "", "超越划定的水域范围活动"⟩
theorem rule_b99909327e05_35 (e : Evidence) :
    review check_b99909327e05_35 e = .conflict ↔ conflictFacts check_b99909327e05_35 e :=
  conflict_iff check_b99909327e05_35 e
example : tests check_b99909327e05_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第十三条（节选）　水利工程建设单位不得对勘察、设计、施工、监理等单位提出违反安全生产规定或者强制性标准规定的要求。
直接禁止行为
-/
def check_5235ea733c1f_13 : Rule := ⟨.direct, "水利工程建设单位", "", "对勘察、设计、施工、监理等单位提出违反安全生产规定或者强制性标准规定的要求"⟩
theorem rule_5235ea733c1f_13 (e : Evidence) :
    review check_5235ea733c1f_13 e = .conflict ↔ conflictFacts check_5235ea733c1f_13 e :=
  conflict_iff check_5235ea733c1f_13 e
example : tests check_5235ea733c1f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十五条（节选）　禁止在二十五度以上陡坡地和供水水库库岸至首道山脊线内荒坡地开垦种植农作物。
直接禁止行为
-/
def check_db26658be02c_15 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地和供水水库库岸至首道山脊线内荒坡地开垦种植农作物"⟩
theorem rule_db26658be02c_15 (e : Evidence) :
    review check_db26658be02c_15 e = .conflict ↔ conflictFacts check_db26658be02c_15 e :=
  conflict_iff check_db26658be02c_15 e
example : tests check_db26658be02c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十七条（节选）　禁止顺坡耕种。
直接禁止行为
-/
def check_db26658be02c_17 : Rule := ⟨.direct, "", "", "顺坡耕种"⟩
theorem rule_db26658be02c_17 (e : Evidence) :
    review check_db26658be02c_17 e = .conflict ↔ conflictFacts check_db26658be02c_17 e :=
  conflict_iff check_db26658be02c_17 e
example : tests check_db26658be02c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第十四条（节选）　饮用水水源保护区范围内禁止倾倒、堆放、贮存可能造成水体污染的固体废弃物和其他污染物。
直接禁止行为
-/
def check_f995474ca4e9_14 : Rule := ⟨.direct, "饮用水水源保护区范围内", "", "倾倒、堆放、贮存可能造成水体污染的固体废弃物和其他污染物"⟩
theorem rule_f995474ca4e9_14 (e : Evidence) :
    review check_f995474ca4e9_14 e = .conflict ↔ conflictFacts check_f995474ca4e9_14 e :=
  conflict_iff check_f995474ca4e9_14 e
example : tests check_f995474ca4e9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十七条（节选）　规划保留区内不得建设与河湖整治、堤防建设无关的工程设施；
直接禁止行为
-/
def check_0f4c5c2f849f_17 : Rule := ⟨.direct, "规划保留区内", "", "建设与河湖整治、堤防建设无关的工程设施"⟩
theorem rule_0f4c5c2f849f_17 (e : Evidence) :
    review check_0f4c5c2f849f_17 e = .conflict ↔ conflictFacts check_0f4c5c2f849f_17 e :=
  conflict_iff check_0f4c5c2f849f_17 e
example : tests check_0f4c5c2f849f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十一条（节选）　建设跨塘、穿塘、临塘的码头、涵闸、桥梁、道路、渡口、船闸、船坞、管道缆线等设施，不得影响海塘安全、妨碍海塘抢险；
直接禁止行为
-/
def check_6ee22d207577_21 : Rule := ⟨.direct, "建设跨塘、穿塘、临塘的码头、涵闸、桥梁、道路、渡口、船闸、船坞、管道缆线等设施，", "", "影响海塘安全、妨碍海塘抢险"⟩
theorem rule_6ee22d207577_21 (e : Evidence) :
    review check_6ee22d207577_21 e = .conflict ↔ conflictFacts check_6ee22d207577_21 e :=
  conflict_iff check_6ee22d207577_21 e
example : tests check_6ee22d207577_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十九条（节选）　禁止在闸坝上下拦网捕捞。
直接禁止行为
-/
def check_1ff1733f35b3_39 : Rule := ⟨.direct, "", "", "在闸坝上下拦网捕捞"⟩
theorem rule_1ff1733f35b3_39 (e : Evidence) :
    review check_1ff1733f35b3_39 e = .conflict ↔ conflictFacts check_1ff1733f35b3_39 e :=
  conflict_iff check_1ff1733f35b3_39 e
example : tests check_1ff1733f35b3_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十二条（节选）　禁止制造、维修、销售、使用、随船携带国家和省规定的禁用渔具和不符合规格标准的渔具。
直接禁止行为
-/
def check_1ff1733f35b3_42 : Rule := ⟨.direct, "", "", "制造、维修、销售、使用、随船携带国家和省规定的禁用渔具和不符合规格标准的渔具"⟩
theorem rule_1ff1733f35b3_42 (e : Evidence) :
    review check_1ff1733f35b3_42 e = .conflict ↔ conflictFacts check_1ff1733f35b3_42 e :=
  conflict_iff check_1ff1733f35b3_42 e
example : tests check_1ff1733f35b3_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十五条（节选）　禁止捕捞鳗鲡、河蟹、鲥鱼、石斑鱼、银鱼、真鲷、香鱼、对虾、梭子蟹、青蟹等具有重要经济价值的水产苗种。
直接禁止行为
-/
def check_1ff1733f35b3_45 : Rule := ⟨.direct, "", "", "捕捞鳗鲡、河蟹、鲥鱼、石斑鱼、银鱼、真鲷、香鱼、对虾、梭子蟹、青蟹等具有重要经济价值的水产苗种"⟩
theorem rule_1ff1733f35b3_45 (e : Evidence) :
    review check_1ff1733f35b3_45 e = .conflict ↔ conflictFacts check_1ff1733f35b3_45 e :=
  conflict_iff check_1ff1733f35b3_45 e
example : tests check_1ff1733f35b3_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十五条（节选）　禁止在渔港区域范围内弃置或者倾倒淤泥、垃圾、废弃物和排放油类、含油混合物以及其他有毒、有害物质。
直接禁止行为
-/
def check_2b02537c1054_15 : Rule := ⟨.direct, "", "", "在渔港区域范围内弃置或者倾倒淤泥、垃圾、废弃物和排放油类、含油混合物以及其他有毒、有害物质"⟩
theorem rule_2b02537c1054_15 (e : Evidence) :
    review check_2b02537c1054_15 e = .conflict ↔ conflictFacts check_2b02537c1054_15 e :=
  conflict_iff check_2b02537c1054_15 e
example : tests check_2b02537c1054_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十六条（节选）　在不严重危及自身安全的情况下，不得擅自离开事故现场。
擅自行为限制
-/
def check_2b02537c1054_36 : Rule := ⟨.unilateral, "在不严重危及自身安全的情况下，", "擅自", "离开事故现场"⟩
theorem rule_2b02537c1054_36 (e : Evidence) :
    review check_2b02537c1054_36 e = .conflict ↔ conflictFacts check_2b02537c1054_36 e :=
  conflict_iff check_2b02537c1054_36 e
example : tests check_2b02537c1054_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第二十二条（节选）　从事港口货物装卸和仓储业务的经营人不得兼营理货业务。
直接禁止行为
-/
def check_8c2858cb0fb8_22 : Rule := ⟨.direct, "从事港口货物装卸和仓储业务的经营人", "", "兼营理货业务"⟩
theorem rule_8c2858cb0fb8_22 (e : Evidence) :
    review check_8c2858cb0fb8_22 e = .conflict ↔ conflictFacts check_8c2858cb0fb8_22 e :=
  conflict_iff check_8c2858cb0fb8_22 e
example : tests check_8c2858cb0fb8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十条（节选）　在燃气设施安全保护范围内，禁止从事危及燃气设施安全的活动。
直接禁止行为
-/
def check_f8c3d578aea2_30 : Rule := ⟨.direct, "在燃气设施安全保护范围内，", "", "从事危及燃气设施安全的活动"⟩
theorem rule_f8c3d578aea2_30 (e : Evidence) :
    review check_f8c3d578aea2_30 e = .conflict ↔ conflictFacts check_f8c3d578aea2_30 e :=
  conflict_iff check_f8c3d578aea2_30 e
example : tests check_f8c3d578aea2_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十条（节选）　禁止伪造、变造或者买卖电动自行车行驶证、号牌。
直接禁止行为
-/
def check_a30362540735_10 : Rule := ⟨.direct, "", "", "伪造、变造或者买卖电动自行车行驶证、号牌"⟩
theorem rule_a30362540735_10 (e : Evidence) :
    review check_a30362540735_10 e = .conflict ↔ conflictFacts check_a30362540735_10 e :=
  conflict_iff check_a30362540735_10 e
example : tests check_a30362540735_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第四十九条（节选）　专利代理机构、专利代理师或者其他机构、个人不得代理、诱导、教唆、帮助他人或者与其合谋实施非正常申请专利行为。
直接禁止行为
-/
def check_d649c9985651_49 : Rule := ⟨.direct, "专利代理机构、专利代理师或者其他机构、个人", "", "代理、诱导、教唆、帮助他人或者与其合谋实施非正常申请专利行为"⟩
theorem rule_d649c9985651_49 (e : Evidence) :
    review check_d649c9985651_49 e = .conflict ↔ conflictFacts check_d649c9985651_49 e :=
  conflict_iff check_d649c9985651_49 e
example : tests check_d649c9985651_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第九条（节选）　纳入国土空间规划的管道建设用地，不得擅自改变用途。
擅自行为限制
-/
def check_2076f8be197a_9 : Rule := ⟨.unilateral, "纳入国土空间规划的管道建设用地，", "擅自", "改变用途"⟩
theorem rule_2076f8be197a_9 (e : Evidence) :
    review check_2076f8be197a_9 e = .conflict ↔ conflictFacts check_2076f8be197a_9 e :=
  conflict_iff check_2076f8be197a_9 e
example : tests check_2076f8be197a_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十七条（节选）　禁止用采富弃贫、滥采乱挖等破坏性开采方式开采矿产资源。
直接禁止行为
-/
def check_92bb65534183_27 : Rule := ⟨.direct, "", "", "用采富弃贫、滥采乱挖等破坏性开采方式开采矿产资源"⟩
theorem rule_92bb65534183_27 (e : Evidence) :
    review check_92bb65534183_27 e = .conflict ↔ conflictFacts check_92bb65534183_27 e :=
  conflict_iff check_92bb65534183_27 e
example : tests check_92bb65534183_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十四条（节选）　采矿权人不得向非指定单位销售。
直接禁止行为
-/
def check_92bb65534183_34 : Rule := ⟨.direct, "采矿权人", "", "向非指定单位销售"⟩
theorem rule_92bb65534183_34 (e : Evidence) :
    review check_92bb65534183_34 e = .conflict ↔ conflictFacts check_92bb65534183_34 e :=
  conflict_iff check_92bb65534183_34 e
example : tests check_92bb65534183_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第十八条（节选）　对实施临时管制的物质，禁止个人吸食、注射；
直接禁止行为
-/
def check_45cded9256a2_18 : Rule := ⟨.direct, "对实施临时管制的物质，", "", "个人吸食、注射"⟩
theorem rule_45cded9256a2_18 (e : Evidence) :
    review check_45cded9256a2_18 e = .conflict ↔ conflictFacts check_45cded9256a2_18 e :=
  conflict_iff check_45cded9256a2_18 e
example : tests check_45cded9256a2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第五条（节选）　任何单位和个人有保护红色资源的义务，不得实施污损、侵占、破坏或者歪曲、丑化、亵渎、否定红色资源的行为。
直接禁止行为
-/
def check_a0a93f3d2fce_5 : Rule := ⟨.direct, "任何单位和个人有保护红色资源的义务，", "", "实施污损、侵占、破坏或者歪曲、丑化、亵渎、否定红色资源的行为"⟩
theorem rule_a0a93f3d2fce_5 (e : Evidence) :
    review check_a0a93f3d2fce_5 e = .conflict ↔ conflictFacts check_a0a93f3d2fce_5 e :=
  conflict_iff check_a0a93f3d2fce_5 e
example : tests check_a0a93f3d2fce_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十四条（节选）　不可移动红色资源实行原址保护，不得擅自迁移、拆除。
擅自行为限制
-/
def check_a0a93f3d2fce_24 : Rule := ⟨.unilateral, "不可移动红色资源实行原址保护，", "擅自", "迁移、拆除"⟩
theorem rule_a0a93f3d2fce_24 (e : Evidence) :
    review check_a0a93f3d2fce_24 e = .conflict ↔ conflictFacts check_a0a93f3d2fce_24 e :=
  conflict_iff check_a0a93f3d2fce_24 e
example : tests check_a0a93f3d2fce_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第十九条（节选）　基本养老保险基金实行收支两条线和财政专户管理，任何单位和个人不得挪用、截留。
直接禁止行为
-/
def check_e81b1a594a42_19 : Rule := ⟨.direct, "基本养老保险基金实行收支两条线和财政专户管理，任何单位和个人", "", "挪用、截留"⟩
theorem rule_e81b1a594a42_19 (e : Evidence) :
    review check_e81b1a594a42_19 e = .conflict ↔ conflictFacts check_e81b1a594a42_19 e :=
  conflict_iff check_e81b1a594a42_19 e
example : tests check_e81b1a594a42_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第五条（节选）　航道受法律保护，任何单位和个人不得破坏、损毁或者非法占用。
直接禁止行为
-/
def check_ca370df2a79b_5 : Rule := ⟨.direct, "航道受法律保护，任何单位和个人", "", "破坏、损毁或者非法占用"⟩
theorem rule_ca370df2a79b_5 (e : Evidence) :
    review check_ca370df2a79b_5 e = .conflict ↔ conflictFacts check_ca370df2a79b_5 e :=
  conflict_iff check_ca370df2a79b_5 e
example : tests check_ca370df2a79b_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十五条（节选）　禁止伪造、变造、转让、租借蚕种生产、经营许可证。
直接禁止行为
-/
def check_ea62e8493e30_15 : Rule := ⟨.direct, "", "", "伪造、变造、转让、租借蚕种生产、经营许可证"⟩
theorem rule_ea62e8493e30_15 (e : Evidence) :
    review check_ea62e8493e30_15 e = .conflict ↔ conflictFacts check_ea62e8493e30_15 e :=
  conflict_iff check_ea62e8493e30_15 e
example : tests check_ea62e8493e30_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十六条（节选）　蚕种生产者、经营者不得违反蚕种生产、经营许可证的规定从事蚕种生产、经营。
直接禁止行为
-/
def check_ea62e8493e30_16 : Rule := ⟨.direct, "蚕种生产者、经营者", "", "违反蚕种生产、经营许可证的规定从事蚕种生产、经营"⟩
theorem rule_ea62e8493e30_16 (e : Evidence) :
    review check_ea62e8493e30_16 e = .conflict ↔ conflictFacts check_ea62e8493e30_16 e :=
  conflict_iff check_ea62e8493e30_16 e
example : tests check_ea62e8493e30_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第二十六条（节选）　计量校准机构在本省行政区域内设立的代表处、办事处等机构，不得开展计量校准或者以计量校准机构的名义出具计量校准报告。
直接禁止行为
-/
def check_1bc26374fed5_26 : Rule := ⟨.direct, "计量校准机构在本省行政区域内设立的代表处、办事处等机构，", "", "开展计量校准或者以计量校准机构的名义出具计量校准报告"⟩
theorem rule_1bc26374fed5_26 (e : Evidence) :
    review check_1bc26374fed5_26 e = .conflict ↔ conflictFacts check_1bc26374fed5_26 e :=
  conflict_iff check_1bc26374fed5_26 e
example : tests check_1bc26374fed5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二十三条（节选）　建设工程设计、施工单位不得承揽明知是违法建筑的项目设计或者施工作业。
直接禁止行为
-/
def check_da4b94333363_23 : Rule := ⟨.direct, "建设工程设计、施工单位", "", "承揽明知是违法建筑的项目设计或者施工作业"⟩
theorem rule_da4b94333363_23 (e : Evidence) :
    review check_da4b94333363_23 e = .conflict ↔ conflictFacts check_da4b94333363_23 e :=
  conflict_iff check_da4b94333363_23 e
example : tests check_da4b94333363_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第六条（节选）　鉴湖水域保护范围内，严禁新建、扩建印染、电镀、造纸、制革、化工以及其他严重污染水体的项目。
直接禁止行为
-/
def check_d16b582efcd8_6 : Rule := ⟨.direct, "鉴湖水域保护范围内，", "", "新建、扩建印染、电镀、造纸、制革、化工以及其他严重污染水体的项目"⟩
theorem rule_d16b582efcd8_6 (e : Evidence) :
    review check_d16b582efcd8_6 e = .conflict ↔ conflictFacts check_d16b582efcd8_6 e :=
  conflict_iff check_d16b582efcd8_6 e
example : tests check_d16b582efcd8_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十三条（节选）　鉴湖水域保护范围内，禁止围湖、填河、挖掘泥煤。
直接禁止行为
-/
def check_d16b582efcd8_13 : Rule := ⟨.direct, "鉴湖水域保护范围内，", "", "围湖、填河、挖掘泥煤"⟩
theorem rule_d16b582efcd8_13 (e : Evidence) :
    review check_d16b582efcd8_13 e = .conflict ↔ conflictFacts check_d16b582efcd8_13 e :=
  conflict_iff check_d16b582efcd8_13 e
example : tests check_d16b582efcd8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十四条（节选）　鉴湖水域保护范围内城镇自来水厂取水口周围半径一百五十米内的水域，禁止种菱、种草、网箱养鱼和河蚌育珠。
直接禁止行为
-/
def check_d16b582efcd8_14 : Rule := ⟨.direct, "鉴湖水域保护范围内城镇自来水厂取水口周围半径一百五十米内的水域，", "", "种菱、种草、网箱养鱼和河蚌育珠"⟩
theorem rule_d16b582efcd8_14 (e : Evidence) :
    review check_d16b582efcd8_14 e = .conflict ↔ conflictFacts check_d16b582efcd8_14 e :=
  conflict_iff check_d16b582efcd8_14 e
example : tests check_d16b582efcd8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第六条（节选）　任何单位和个人都有保护铁路安全的义务，不得实施危害铁路安全的行为。
直接禁止行为
-/
def check_e87d283d2616_6 : Rule := ⟨.direct, "任何单位和个人都有保护铁路安全的义务，", "", "实施危害铁路安全的行为"⟩
theorem rule_e87d283d2616_6 (e : Evidence) :
    review check_e87d283d2616_6 e = .conflict ↔ conflictFacts check_e87d283d2616_6 e :=
  conflict_iff check_e87d283d2616_6 e
example : tests check_e87d283d2616_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十三条（节选）　上跨铁路的道路桥梁梁底或者护栏外侧不得安装附挂广告、指示牌、缆线、管道等设施设备；
直接禁止行为
-/
def check_e87d283d2616_23 : Rule := ⟨.direct, "上跨铁路的道路桥梁梁底或者护栏外侧", "", "安装附挂广告、指示牌、缆线、管道等设施设备"⟩
theorem rule_e87d283d2616_23 (e : Evidence) :
    review check_e87d283d2616_23 e = .conflict ↔ conflictFacts check_e87d283d2616_23 e :=
  conflict_iff check_e87d283d2616_23 e
example : tests check_e87d283d2616_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十四条（节选）　电气化铁路接触网及其支柱不得附挂通信、有线电视等设施设备；
直接禁止行为
-/
def check_e87d283d2616_24 : Rule := ⟨.direct, "电气化铁路接触网及其支柱", "", "附挂通信、有线电视等设施设备"⟩
theorem rule_e87d283d2616_24 (e : Evidence) :
    review check_e87d283d2616_24 e = .conflict ↔ conflictFacts check_e87d283d2616_24 e :=
  conflict_iff check_e87d283d2616_24 e
example : tests check_e87d283d2616_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第四条（节选）　禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_87c4c658a4ee_4 : Rule := ⟨.direct, "", "", "任何形式的家庭暴力"⟩
theorem rule_87c4c658a4ee_4 (e : Evidence) :
    review check_87c4c658a4ee_4 e = .conflict ↔ conflictFacts check_87c4c658a4ee_4 e :=
  conflict_iff check_87c4c658a4ee_4 e
example : tests check_87c4c658a4ee_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十三条（节选）　风景名胜区内不得设立各类开发区。
直接禁止行为
-/
def check_5e3d94522811_23 : Rule := ⟨.direct, "风景名胜区内", "", "设立各类开发区"⟩
theorem rule_5e3d94522811_23 (e : Evidence) :
    review check_5e3d94522811_23 e = .conflict ↔ conflictFacts check_5e3d94522811_23 e :=
  conflict_iff check_5e3d94522811_23 e
example : tests check_5e3d94522811_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十四条（节选）　风景名胜区及其外围保护地带不得建设污染环境的工业生产设施。
直接禁止行为
-/
def check_5e3d94522811_24 : Rule := ⟨.direct, "风景名胜区及其外围保护地带", "", "建设污染环境的工业生产设施"⟩
theorem rule_5e3d94522811_24 (e : Evidence) :
    review check_5e3d94522811_24 e = .conflict ↔ conflictFacts check_5e3d94522811_24 e :=
  conflict_iff check_5e3d94522811_24 e
example : tests check_5e3d94522811_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十四条（节选）　未划定的，中小学校、幼儿园周边一百米范围内禁止食品摊贩经营。
直接禁止行为
-/
def check_e8f2963ffbec_14 : Rule := ⟨.direct, "未划定的，中小学校、幼儿园周边一百米范围内", "", "食品摊贩经营"⟩
theorem rule_e8f2963ffbec_14 (e : Evidence) :
    review check_e8f2963ffbec_14 e = .conflict ↔ conflictFacts check_e8f2963ffbec_14 e :=
  conflict_iff check_e8f2963ffbec_14 e
example : tests check_e8f2963ffbec_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第九条（节选）　民间资金管理企业、民间融资信息服务企业和民间融资公共服务机构的经营活动，不得违反法律、法规、规章和温州市人民政府的有关规定。
直接禁止行为
-/
def check_4dca232a2ed6_9 : Rule := ⟨.direct, "民间资金管理企业、民间融资信息服务企业和民间融资公共服务机构的经营活动，", "", "违反法律、法规、规章和温州市人民政府的有关规定"⟩
theorem rule_4dca232a2ed6_9 (e : Evidence) :
    review check_4dca232a2ed6_9 e = .conflict ↔ conflictFacts check_4dca232a2ed6_9 e :=
  conflict_iff check_4dca232a2ed6_9 e
example : tests check_4dca232a2ed6_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
