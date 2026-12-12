import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十七条　违反本条例第二十七条第二款规定，将松科植物及其制品调入松材线虫病重点预防区的，由防治检疫机构处以二千元以上二万元以下的罚款，并对松科植物及其制品进行检疫。检疫合格的，责令改正；检疫不合格的，予以没收。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8c7969bfd8c5_37 := inBand 200000 2000000
theorem rule_8c7969bfd8c5_37 (fen : Nat) :
    check_8c7969bfd8c5_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8c7969bfd8c5_37 199999, check_8c7969bfd8c5_37 200000, check_8c7969bfd8c5_37 2000000, check_8c7969bfd8c5_37 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第二十六条　省、设区的市标准化主管部门应当自地方标准发布之日起二十日内，免费向社会公开地方标准文本；发布重要地方标准的，提出立项申请的主管部门应当同步出台标准实施方案和释义。
县级以上人民政府有关主管部门应当按照职责分工，采取配套措施，组织相关标准实施。地方标准在实施中需要解释的，省、设区的市标准化主管部门应当会同同级有关主管部门作出解释。
日数余量 · 「自地方标准发布之日起二十日内」
-/
def check_93dc882ded32_26 := remaining .day 20
theorem rule_93dc882ded32_26 (used : Nat) :
    (∃ r : Int, check_93dc882ded32_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_93dc882ded32_26 .day 19, check_93dc882ded32_26 .day 20, check_93dc882ded32_26 .day 21, check_93dc882ded32_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第三十条　推荐性标准有下列情形之一的，应当执行：
（一）法律、法规规定应当执行或者强制性标准引用的；
（二）企业自我声明公开的；
（三）合同当事人约定作为产品或者服务交付的质量依据的。
任一情形 · 「推荐性标准有下列情形之一的，应当执行：」
-/
def check_93dc882ded32_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_93dc882ded32_30 (x1 x2 x3 : Bool) :
    check_93dc882ded32_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_93dc882ded32_30, and_assoc]
example : (check_93dc882ded32_30 false false false, check_93dc882ded32_30 false false true, check_93dc882ded32_30 true false false) =
    (false, true, true) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第五十七条　社会团体、企业事业单位、第三方机构及其有关人员在标准验证、评价过程中弄虚作假、出具虚假结论的，由县级以上人民政府标准化主管部门责令改正，没收违法所得，处一万元以上十万元以下罚款，并在标准化公共服务平台上公示。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_93dc882ded32_57 := inBand 1000000 10000000
theorem rule_93dc882ded32_57 (fen : Nat) :
    check_93dc882ded32_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_93dc882ded32_57 999999, check_93dc882ded32_57 1000000, check_93dc882ded32_57 10000000, check_93dc882ded32_57 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第十条　检验机构申请计量认证的，应当向省市场监督管理部门提出书面申请，并按照本条例规定的条件提交有关材料。
省市场监督管理部门应当自受理计量认证申请之日起二十个工作日内组织评审；评审合格的，应当在评审报告完成后十个工作日内颁发计量认证合格证书；评审不合格的，应当书面通知申请人并说明理由。
法律、行政法规规定应当由国家认证认可监督管理部门实施计量认证的，检验机构应当直接向其提出申请。
工作日数余量 · 「自受理计量认证申请之日起二十个工作日内」
-/
def check_07db8d648960_10 := remaining .workday 20
theorem rule_07db8d648960_10 (used : Nat) :
    (∃ r : Int, check_07db8d648960_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_07db8d648960_10 .workday 19, check_07db8d648960_10 .workday 20, check_07db8d648960_10 .workday 21, check_07db8d648960_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第三十八条　被检验人对监督检验结果有异议的，可以自收到监督检验报告之日起十五日内，以书面形式向委托监督检验的行政机关或者其上一级主管机关申请复检。受理复检申请的行政机关应当自受理申请之日起五个工作日内指定其他检验机构复检，但因客观条件必须指定原检验机构复检的除外。不具备复检条件的，应当以书面形式向申请人说明理由。
被检验人因不可抗力或者其他正当理由不能在规定的期限内申请复检的，可以在障碍消除后七日内申请复检。
日数余量 · 「自收到监督检验报告之日起十五日内」
-/
def check_07db8d648960_38 := remaining .day 15
theorem rule_07db8d648960_38 (used : Nat) :
    (∃ r : Int, check_07db8d648960_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_07db8d648960_38 .day 14, check_07db8d648960_38 .day 15, check_07db8d648960_38 .day 16, check_07db8d648960_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第四十七条　检验机构有下列行为之一的，由市场监督管理部门责令改正，处三万元以上十万元以下罚款；有违法所得的，并处没收违法所得；情节严重的，吊销计量认证合格证书：
（一）违反本条例第十二条规定，未就其新增检验服务项目申请计量认证，或者未就其发生实质性变化的事项重新申请计量认证的；
（二）违反本条例第十五条规定，在本省行政区域内设立的代表处、办事处等机构直接开展检验服务活动的；
（三）违反本条例第二十条规定，超越检验服务项目范围从事检验服务活动的；
（四）违反本条例第四十四条规定，未经整改合格从事检验服务活动的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_07db8d648960_47 := inBand 3000000 10000000
theorem rule_07db8d648960_47 (fen : Nat) :
    check_07db8d648960_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_07db8d648960_47 2999999, check_07db8d648960_47 3000000, check_07db8d648960_47 10000000, check_07db8d648960_47 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第四十九条　检验机构有下列行为之一的，由市场监督管理部门责令改正，对单位处三万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员分别处二万元以上五万元以下罚款；有违法所得的，并处没收违法所得。情节严重的，对单位并处吊销计量认证合格证书；直接负责的主管人员和其他直接责任人员三年内不得从事检验服务活动：
（一）违反本条例第十七条规定，伪造、涂改、转让、出租或者出借计量认证合格证书的；
（二）违反本条例第二十一条规定，未按照有关标准、程序和技术方法从事检验服务活动的；
（三）违反本条例第二十四条规定，变造检验报告或者其数据、结果，或者检验报告有重大失误的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_07db8d648960_49 := inBand 3000000 10000000
theorem rule_07db8d648960_49 (fen : Nat) :
    check_07db8d648960_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_07db8d648960_49 2999999, check_07db8d648960_49 3000000, check_07db8d648960_49 10000000, check_07db8d648960_49 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第五十一条　检验机构有下列行为之一的，由市场监督管理部门责令改正，处五千元以上三万元以下罚款；有违法所得的，并处没收违法所得；情节严重的，吊销计量认证合格证书：
（一）违反本条例第二十四条第二款规定，出具检验报告未经授权签字人签署的；
（二）违反本条例第二十五条规定，未按照规定程序和技术方法更改检验报告，或者更改后未作出相应的标识、说明的；
（三）违反本条例第二十六条规定，未经委托人同意将检验服务转委托给其他检验机构的；
（四）违反本条例第二十七条规定，未按照规定建立检验服务档案的；
（五）违反本条例第二十九条规定，擅自公开检验报告或者其数据、结果，或者泄露在检验服务过程中知悉的国家秘密、商业秘密、技术秘密和个人隐私的；
（六）违反本条例第三十条规定，向社会推荐或者参与推荐产品，或者以监制、监销等方式参与产品的生产经营活动的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_07db8d648960_51 := inBand 500000 3000000
theorem rule_07db8d648960_51 (fen : Nat) :
    check_07db8d648960_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_07db8d648960_51 499999, check_07db8d648960_51 500000, check_07db8d648960_51 3000000, check_07db8d648960_51 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第五十二条　检验机构有下列行为之一的，由检验监督管理部门责令改正，处五千元以上三万元以下罚款，并处吊销监督检验确认证书：
（一）违反本条例第三十六条规定，抽样人员人数不符合规定，未向被检验人出示抽样身份证明、委托抽样任务书，或者参与所抽样品检验活动的；
（二）违反本条例第三十七条第一款规定，抽样技术方法不符合国家有关标准和技术规范，抽取样品的数量超过检验合理需要的；
（三）违反本条例第三十九条规定，向被检验人收取检验费用，索取、收受财物，或者谋取其他利益的。
任一情形 · 「检验机构有下列行为之一的，由检验监督管理部门责令改正，处五千元以上三万元以下罚款，并处吊销监督检验确认证书：」
-/
def check_07db8d648960_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_07db8d648960_52 (x1 x2 x3 : Bool) :
    check_07db8d648960_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_07db8d648960_52, and_assoc]
example : (check_07db8d648960_52 false false false, check_07db8d648960_52 false false true, check_07db8d648960_52 true false false) =
    (false, true, true) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第五十四条　市场监督管理部门等有关行政机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对符合条件的检验机构不予计量认证合格，或者对不符合条件的检验机构予以计量认证合格的；
（二）对依法应当吊销检验机构计量认证合格证书而不予吊销的；
（三）对符合条件的检验机构不予监督检验确认，或者对不符合条件的检验机构予以监督检验确认的；
（四）对依法应当吊销检验机构监督检验确认证书而不予吊销的；
（五）委托未经计量认证合格的检验机构承担监督检验任务的；
（六）未依法履行对检验机构的监督检查、调查处理等职责的；
（七）有其他违法行政行为的。
任一情形 · 「市场监督管理部门等有关行政机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_07db8d648960_54 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_07db8d648960_54 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_07db8d648960_54 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_07db8d648960_54, and_assoc]
example : (check_07db8d648960_54 false false false false false false false, check_07db8d648960_54 false false false false false false true, check_07db8d648960_54 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十条　森林火灾扑灭后，县级以上林业行政主管部门应当组织火灾事故调查，对起火原因、事故责任和火灾损失进行认定。当事人对认定结论不服的，应当在接到认定结论十五日内向上一级林业行政主管部门申请重新认定。重新认定机关应在受理申请之日起三十日内予以认定。
日数余量 · 「三十日内」
-/
def check_d5c92af4539d_40 := remaining .day 30
theorem rule_d5c92af4539d_40 (used : Nat) :
    (∃ r : Int, check_d5c92af4539d_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d5c92af4539d_40 .day 29, check_d5c92af4539d_40 .day 30, check_d5c92af4539d_40 .day 31, check_d5c92af4539d_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十三条　有下列情形之一的，县级以上人民政府应当给予奖励：
（一）严格执行森林法律、法规、规章和国家有关规定，预防措施有力，连续多年未发生森林火灾的；
（二）在扑救森林火灾中起模范带头作用，有显著成绩的；
（三）发现森林火灾及时报告，并尽力扑救，避免造成重大损失的；
（四）发现纵火行为，及时制止或者检举报告的；
（五）在查处森林火灾案件中做出突出贡献的；
（六）在森林消防科学研究中有发明创造的；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，县级以上人民政府应当给予奖励：」
-/
def check_d5c92af4539d_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d5c92af4539d_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d5c92af4539d_43 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d5c92af4539d_43, and_assoc]
example : (check_d5c92af4539d_43 false false false false false false false, check_d5c92af4539d_43 false false false false false false true, check_d5c92af4539d_43 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十四条　违反本条例规定，在森林防火期内有下列行为之一，但未引起森林火灾的，由林业行政主管部门责令停止违法行为，给予警告，并处罚款：
（一）烧香、烧纸、燃放鞭炮、烤火、野炊、吸烟等野外用火的，处二百元以上三千元以下的罚款；
（二）未经许可擅自进行农业生产性用火的，处五百元以上三千元以下的罚款；
（三）未经许可擅自进行林业生产性用火和工程用火的，对个人处一千元以上三千元以下的罚款，对单位处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例规定，在森林防火期内有下列行为之一，但未引起森林火灾的，由林业行政主管部门责令停止违法行为，给予警告，并处罚款：」
-/
def check_d5c92af4539d_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d5c92af4539d_44 (x1 x2 x3 : Bool) :
    check_d5c92af4539d_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d5c92af4539d_44, and_assoc]
example : (check_d5c92af4539d_44 false false false, check_d5c92af4539d_44 false false true, check_d5c92af4539d_44 true false false) =
    (false, true, true) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十六条　违反本条例规定，有下列行为之一的，依法赔偿损失；由林业行政主管部门责令改正，给予警告，对个人处二百元以上二千元以下的罚款，对单位处二千元以上五千元以下的罚款：
（一）损坏或者擅自拆除、停用森林消防标志、设施、器材的；
（二）破坏防火隔离带或者生物防火林带的。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_d5c92af4539d_46 := inBand 20000 200000
theorem rule_d5c92af4539d_46 (fen : Nat) :
    check_d5c92af4539d_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d5c92af4539d_46 19999, check_d5c92af4539d_46 20000, check_d5c92af4539d_46 200000, check_d5c92af4539d_46 200001) =
    (false, true, true, false) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十七条　过失引起森林火灾的，依法赔偿损失；由林业行政主管部门对个人处一千元以上三千元以下的罚款，对单位处三万元以上五万元以下的罚款，并可责令补种树木；应当给予拘留等治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》的规定依法决定；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_d5c92af4539d_47 := inBand 100000 300000
theorem rule_d5c92af4539d_47 (fen : Nat) :
    check_d5c92af4539d_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_d5c92af4539d_47 99999, check_d5c92af4539d_47 100000, check_d5c92af4539d_47 300000, check_d5c92af4539d_47 300001) =
    (false, true, true, false) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第三十三条　有下列情形之一的，不得发放采伐许可证：
（一）未取得森林、林木、林地权属证书或者其权属有争议的；
（二）上年度采伐迹地、火烧迹地、森林病虫害除治迹地更新造林任务未完成的；
（三）无作业设计的公益林、天然阔叶林抚育和更新性质的采伐；
（四）法律、法规禁止采伐的其他林木。
任一情形 · 「有下列情形之一的，不得发放采伐许可证：」
-/
def check_1c112990b7c6_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c112990b7c6_33 (x1 x2 x3 x4 : Bool) :
    check_1c112990b7c6_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c112990b7c6_33, and_assoc]
example : (check_1c112990b7c6_33 false false false false, check_1c112990b7c6_33 false false false true, check_1c112990b7c6_33 true false false false) =
    (false, true, true) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第三十八条　有下列情形之一的，无需办理木材运输证件手续：
（一）居民自用的家具；
（二）国外进口且单据齐全的木材；
（三）个人随身携带的零星小件木制品；
（四）回收的商品包装木箱板；
（五）省林业行政主管部门规定的其他情形。
任一情形 · 「有下列情形之一的，无需办理木材运输证件手续：」
-/
def check_1c112990b7c6_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c112990b7c6_38 (x1 x2 x3 x4 x5 : Bool) :
    check_1c112990b7c6_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c112990b7c6_38, and_assoc]
example : (check_1c112990b7c6_38 false false false false false, check_1c112990b7c6_38 false false false false true, check_1c112990b7c6_38 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第四十四条　有下列情形之一，经查证属实的，原发证机关应注销所发的山林权属证书：
(一)发证所依据的证据是伪造的或者一方当事人隐藏、毁灭有关证据的；
(二)发证机关工作人员在发证时有徇私枉法行为的；
(三)违反法定程序发放的；
（四）法律法规规定的其他情形。
任一情形 · 「有下列情形之一，经查证属实的，原发证机关应注销所发的山林权属证书：」
-/
def check_1c112990b7c6_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c112990b7c6_44 (x1 x2 x3 x4 : Bool) :
    check_1c112990b7c6_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c112990b7c6_44, and_assoc]
example : (check_1c112990b7c6_44 false false false false, check_1c112990b7c6_44 false false false true, check_1c112990b7c6_44 true false false false) =
    (false, true, true) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第五十一条　以非法占有为目的，有下列情形之一的，按照《森林法》《森林法实施条例》有关盗伐林木的规定处罚：
（一）擅自采伐他人所有林木的；
（二）在林木采伐许可证规定的地点以外采伐他人所有林木的。
任一情形 · 「以非法占有为目的，有下列情形之一的，按照《森林法》《森林法实施条例》有关盗伐林木的规定处罚：」
-/
def check_1c112990b7c6_51 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1c112990b7c6_51 (x1 x2 : Bool) :
    check_1c112990b7c6_51 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1c112990b7c6_51]
example : (check_1c112990b7c6_51 false false, check_1c112990b7c6_51 false true, check_1c112990b7c6_51 true false) =
    (false, true, true) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第五十三条　有下列情形之一的，依法赔偿损失，责令停止违法行为，补种毁坏株数一至三倍的树木，处毁坏林木价值一至五倍的罚款：
（一） 毁林开垦、采石、采砂、取土的；
（二） 违法毁林筑路、筑坟、开矿、建坝的；
（三）
违反规定采种、采脂、挖根、挖笋、剥树皮、过度修枝，致使森林、林木受到毁坏的；
（四） 违反封山育林规定砍柴、放牧，致使森林、林木受到毁坏的；
（五） 其他故意毁坏森林、林木的行为。
任一情形 · 「有下列情形之一的，依法赔偿损失，责令停止违法行为，补种毁坏株数一至三倍的树木，处毁坏林木价值一至五倍的罚款：」
-/
def check_1c112990b7c6_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c112990b7c6_53 (x1 x2 x3 x4 x5 : Bool) :
    check_1c112990b7c6_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c112990b7c6_53, and_assoc]
example : (check_1c112990b7c6_53 false false false false false, check_1c112990b7c6_53 false false false false true, check_1c112990b7c6_53 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第五十五条　有下列情形之一的，没收非法运输的木材或者采挖的树木，对货主可以并处非法运输木材或者采挖的树木价值百分之十至百分之三十的罚款：
（一）重复使用或者使用有效期以外木材运输证的；
（二）使用经过买卖、非法转让所得的木材运输证的；
（三）运输的线路与木材运输证规定的起止地明显不一致的；
（四）在县内运输无法提供合法来源证明的。
任一情形 · 「有下列情形之一的，没收非法运输的木材或者采挖的树木，对货主可以并处非法运输木材或者采挖的树木价值百分之十至百分之三十的罚款：」
-/
def check_1c112990b7c6_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c112990b7c6_55 (x1 x2 x3 x4 : Bool) :
    check_1c112990b7c6_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c112990b7c6_55, and_assoc]
example : (check_1c112990b7c6_55 false false false false, check_1c112990b7c6_55 false false false true, check_1c112990b7c6_55 true false false false) =
    (false, true, true) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第二十九条　民营企业破产重整前与金融机构发生的债务，按照人民法院裁定批准的重整计划予以调整，且民营企业已经按照调整后的债务履行清偿义务的，有关金融机构应当自清偿完毕之日起十日内向国家金融信用信息基础数据库报送债务调整和清偿情况；对重整前债务未予清偿部分的信息，有关金融机构不得再作为企业征信信息予以使用。
日数余量 · 「自清偿完毕之日起十日内」
-/
def check_e1daa62f07b2_29 := remaining .day 10
theorem rule_e1daa62f07b2_29 (used : Nat) :
    (∃ r : Int, check_e1daa62f07b2_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e1daa62f07b2_29 .day 9, check_e1daa62f07b2_29 .day 10, check_e1daa62f07b2_29 .day 11, check_e1daa62f07b2_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第四十八条　协会、商会等社会组织和社会服务机构违反本条例第三十四条规定，没有法律、法规依据，强制或者变相强制民营企业参加评比、达标、表彰、培训、考核、考试以及类似活动，或者借前述活动向民营企业收费或者变相收费的，由有关行业主管部门依照法律、法规规定追究法律责任；尚无法律、法规规定的，责令退还所收取的费用，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e1daa62f07b2_48 := inBand 500000 3000000
theorem rule_e1daa62f07b2_48 (fen : Nat) :
    check_e1daa62f07b2_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e1daa62f07b2_48 499999, check_e1daa62f07b2_48 500000, check_e1daa62f07b2_48 3000000, check_e1daa62f07b2_48 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第五十条　本条例自2020年2月1日起施行。
施行日 · 「本条例自2020年2月1日起施行。」
-/
def check_e1daa62f07b2_50 := reached 20200201
theorem rule_e1daa62f07b2_50 (d : Nat) (h : check_e1daa62f07b2_50 d) (later : Nat) (le : d ≤ later) :
    check_e1daa62f07b2_50 later := reached_later h le
example : ¬ check_e1daa62f07b2_50 20200131 ∧ check_e1daa62f07b2_50 20200201 := by
  unfold check_e1daa62f07b2_50 reached
  decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文
第四十二条　违反本条例第二十七条第二款规定，建设单位在规定的对比观测期内从事影响气象对比观测的工程建设活动的，由县级以上气象主管机构责令其停止施工，限期恢复原状或者采取其他补救措施，可处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7934e130489a_42 := inBand 500000 5000000
theorem rule_7934e130489a_42 (fen : Nat) :
    check_7934e130489a_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7934e130489a_42 499999, check_7934e130489a_42 500000, check_7934e130489a_42 5000000, check_7934e130489a_42 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文
第四十三条　违反本条例第三十七条规定，气候可行性论证、大气环境影响评价使用的气象资料不符合国家气象技术标准的，由县级以上气象主管机构责令改正，给予警告，可处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7934e130489a_43 := inBand 500000 5000000
theorem rule_7934e130489a_43 (fen : Nat) :
    check_7934e130489a_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7934e130489a_43 499999, check_7934e130489a_43 500000, check_7934e130489a_43 5000000, check_7934e130489a_43 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文
第四十五条　气象主管机构以及有关行政机关有下列情形之一的，由有权机关按照管理权限对负有直接责任的主管人员和其他直接责任人员给予处分：
（一）未依法提供气象服务，造成严重后果的；
（二）未按规定的条件和程序实施行政许可的；
（三）违反法定的权限和程序实施行政处罚的；
（四）非技术原因造成重大漏报、错报公众气象预报或者灾害性天气警报的；
（五）丢失或者毁坏原始气象探测资料的；
（六）伪造气象资料的；
（七）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「气象主管机构以及有关行政机关有下列情形之一的，由有权机关按照管理权限对负有直接责任的主管人员和其他直接责任人员给予处分：」
-/
def check_7934e130489a_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7934e130489a_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7934e130489a_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7934e130489a_45, and_assoc]
example : (check_7934e130489a_45 false false false false false false false, check_7934e130489a_45 false false false false false false true, check_7934e130489a_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文
第三十三条　违反本条例规定，侵占、损毁、擅自移动气象信息接收和显示装置、预警大喇叭等气象灾害预警信息传播设施的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一千元以上一万元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_97c2d006f5e4_33 := inBand 100000 1000000
theorem rule_97c2d006f5e4_33 (fen : Nat) :
    check_97c2d006f5e4_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_97c2d006f5e4_33 99999, check_97c2d006f5e4_33 100000, check_97c2d006f5e4_33 1000000, check_97c2d006f5e4_33 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文
第三十四条　广播、电视、报纸、网络等媒体和通信运营企业违反本条例规定，未按照要求播发或者刊登灾害性天气警报和气象灾害预警信号的，由县级以上气象主管机构责令改正，给予警告，可以并处一万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_97c2d006f5e4_34 := inBand 1000000 5000000
theorem rule_97c2d006f5e4_34 (fen : Nat) :
    check_97c2d006f5e4_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_97c2d006f5e4_34 999999, check_97c2d006f5e4_34 1000000, check_97c2d006f5e4_34 5000000, check_97c2d006f5e4_34 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第十七条　申请经营载客十三人以上的水路旅客运输业务的，应当符合法律、行政法规规定的条件，并依法取得水路运输经营许可。
申请经营载客十二人以下的内河客运船舶运输业务 (以下简称小型客船运输)
的，应当符合下列条件，并向设区的市、县(市、区)交通运输主管部门或者设区的市、县（市、区）人民政府确定的部门（以下统称小型客船运输主管部门）提出申请，取得水路运输经营许可：
（一）取得企业法人资格，有客位总数三十个以上的取得《内河船舶综合证书》的自有小型客船；
（二）有明确的航线营运范围、航线停靠站点，具备船舶停靠、乘客上下船所必需的安全和服务设施、设备，经营区域应当满足船舶安全航行的条件；
（三）有与其申请的经营范围和船舶运力相适应的海务、机务、安全生产管理人员；
（四）有健全的安全管理制度。
在风景名胜区、湿地公园、城市园林等实行船舶总量控制的水域，申请小型客船运输经营许可的，应当事先取得水路旅客运输营运权。水路旅客运输营运权应当通过公开、公平、公正方式授予经营者。以招投标方式授予水路旅客运输营运权的，可以在招标文件中明确承运人责任保险、服务质量要求等条件。
小型客船运输经营者终止经营或者其办公场所、投入运营的船舶、海务机务管理人员等发生变化的，应当在十五日内报小型客船运输主管部门备案。
日数余量 · 「十五日内」
-/
def check_b99909327e05_17 := remaining .day 15
theorem rule_b99909327e05_17 (used : Nat) :
    (∃ r : Int, check_b99909327e05_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b99909327e05_17 .day 14, check_b99909327e05_17 .day 15, check_b99909327e05_17 .day 16, check_b99909327e05_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第四十七条　水上交通事故的当事人或者已故当事人的直系亲属对海事管理机构、交通运输主管部门作出的事故责任认定不服的，可以在收到事故责任认定书之日起十五日内，向上一级海事管理机构、交通运输主管部门申请事故责任重新认定。
上一级海事管理机构、交通运输主管部门应当在收到事故责任重新认定申请书之日起三十日内，作出维持、撤销或者变更的决定；特殊情况下，经海事管理机构、交通运输主管部门负责人批准可以延长十五日。事故技术鉴定所需时间不计入上述期限。
撤销原事故责任认定的，上一级海事管理机构、交通运输主管部门应当责令下级海事管理机构、交通运输主管部门重新调查。海事管理机构、交通运输主管部门重新调查，不得以同样的事故原因作出与被撤销事故责任认定书同样的责任认定，但因调查程序违法而被撤销的除外。
日数余量 · 「十五日内」
-/
def check_b99909327e05_47 := remaining .day 15
theorem rule_b99909327e05_47 (used : Nat) :
    (∃ r : Int, check_b99909327e05_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b99909327e05_47 .day 14, check_b99909327e05_47 .day 15, check_b99909327e05_47 .day 16, check_b99909327e05_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第四十九条　违反本条例第十七条规定，小型客船运输经营者未经许可擅自经营水路旅客运输业务的，由小型客船运输主管部门责令停止经营，没收违法所得，并处三千元以上三万元以下罚款。
违反本条例第十七条规定，小型客船运输经营者使用未取得《内河船舶综合证书》的船舶从事水路旅客运输，或者未按规定报备案的，由小型客船运输主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
小型客船运输经营者取得水路运输经营许可后，因经营情况变化不再符合本条例规定条件的，由小型客船运输主管部门责令限期改正；在规定期限内，经整改仍不符合本条例规定条件的，由原发证机关吊销经营许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_b99909327e05_49 := inBand 300000 3000000
theorem rule_b99909327e05_49 (fen : Nat) :
    check_b99909327e05_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_b99909327e05_49 299999, check_b99909327e05_49 300000, check_b99909327e05_49 3000000, check_b99909327e05_49 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十条　违反本条例第十九条规定，遮挡或者污损船名、船籍港、载重线的，由海事管理机构、交通运输主管部门对船长或者履行船长职责的驾驶人员处五百元以上三千元以下罚款；情节严重的，暂扣其适任证书或者其他适任证件三个月至六个月。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_b99909327e05_50 := inBand 50000 300000
theorem rule_b99909327e05_50 (fen : Nat) :
    check_b99909327e05_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b99909327e05_50 49999, check_b99909327e05_50 50000, check_b99909327e05_50 300000, check_b99909327e05_50 300001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十一条　违反本条例第二十条规定，在内河航行、停泊或者作业的船舶未按规定要求配备通信设备、自动识别系统的，由海事管理机构、交通运输主管部门责令限期整改，对船舶所有人或者经营人可以处五百元以上三千元以下罚款；在内河航行、停泊或者作业的船舶配备的通信设备、自动识别系统不正常使用，或者未按要求安排人员值守的，由海事管理机构、交通运输主管部门责令改正，对船长或者履行船长职责的驾驶人员可以处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_b99909327e05_51 := inBand 50000 300000
theorem rule_b99909327e05_51 (fen : Nat) :
    check_b99909327e05_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b99909327e05_51 49999, check_b99909327e05_51 50000, check_b99909327e05_51 300000, check_b99909327e05_51 300001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十二条　违反本条例第二十二条第二款规定，船长或者值班驾驶人员在内河超抗风等级、超越核定航区（线）航行，在饮酒或者服用国家管制的精神药品、麻醉药品后值班作业，或者疲劳驾驶、疲劳作业的，由海事管理机构、交通运输主管部门责令改正，对船长或者值班驾驶人员处一千元以上五千元以下罚款；情节严重的，并处暂扣其适任证书或者其他适任证件三个月至六个月；情节特别严重的，并处吊销其适任证书或者其他适任证件。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b99909327e05_52 := inBand 100000 500000
theorem rule_b99909327e05_52 (fen : Nat) :
    check_b99909327e05_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b99909327e05_52 99999, check_b99909327e05_52 100000, check_b99909327e05_52 500000, check_b99909327e05_52 500001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十三条　违反本条例第二十五条第一款规定，船舶航行时，船员在没有护栏的甲板上作业未穿着救生衣的，由海事管理机构、交通运输主管部门责令改正，对船员可以处五十元以上五百元以下罚款。
违反本条例第二十五条第二款规定，船舶航行、移泊时，其附属艇筏、吊杆和舷梯等伸出舷外的，由海事管理机构、交通运输主管部门责令改正，对船长或者值班驾驶人员可以处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_b99909327e05_53 := inBand 5000 50000
theorem rule_b99909327e05_53 (fen : Nat) :
    check_b99909327e05_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b99909327e05_53 4999, check_b99909327e05_53 5000, check_b99909327e05_53 50000, check_b99909327e05_53 50001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十六条　违反本条例第三十条规定，将内河农（林）自用船舶用于客货运输、游乐经营等营业性活动，或者其乘载人员数量超过设区的市或者县（市、区）人民政府规定限额的，由海事管理机构、交通运输主管部门、政府确定的负有水上活动安全监督管理职责的部门或者机构按照管理职责责令改正，对违法行为人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b99909327e05_56 := inBand 100000 500000
theorem rule_b99909327e05_56 (fen : Nat) :
    check_b99909327e05_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b99909327e05_56 99999, check_b99909327e05_56 100000, check_b99909327e05_56 500000, check_b99909327e05_56 500001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十七条　违反本条例第三十五条第一款规定，用于漂流、游乐等水上活动的竹筏、橡皮艇、摩托艇、水上自行车、脚踏船、水上气球等超越划定的水域范围活动的，由海事管理机构、交通运输主管部门、政府确定的负有水上活动安全监督管理职责的部门或者机构按照管理职责责令改正，对违法行为人可以处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_b99909327e05_57 := inBand 50000 300000
theorem rule_b99909327e05_57 (fen : Nat) :
    check_b99909327e05_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b99909327e05_57 49999, check_b99909327e05_57 50000, check_b99909327e05_57 300000, check_b99909327e05_57 300001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十八条　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）县级以上人民政府未依法履行本条例第八条规定的水上交通安全领导责任和管理职责的；
（二）县级以上人民政府交通运输主管部门未依法履行本条例第九条规定的水上交通安全管理职责的；
（三）海事管理机构、交通运输主管部门和政府确定的负有水上活动安全监督管理职责的部门或者机构，未依法履行本条例第十条规定的水上交通安全监督管理职责的；
（四）乡镇人民政府、街道办事处未依法履行本条例第十一条规定的水上交通安全管理职责的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「县级以上人民政府及其有关部门、乡镇人民政府、街道办事处及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b99909327e05_58 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b99909327e05_58 (x1 x2 x3 x4 x5 : Bool) :
    check_b99909327e05_58 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b99909327e05_58, and_assoc]
example : (check_b99909327e05_58 false false false false false, check_b99909327e05_58 false false false false true, check_b99909327e05_58 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第十六条　水利工程验收合格后的三十日内，工程所有权人或者工程管理单位应当将该工程的权属、主管部门、管理单位、规模、功能等情况报具有相应监督管理权限的水行政主管部门备案。
本条例生效前已建成并交付使用的水利工程，应当在本条例生效后的六个月内办理备案手续。
日数余量 · 「三十日内」
-/
def check_5235ea733c1f_16 := remaining .day 30
theorem rule_5235ea733c1f_16 (used : Nat) :
    (∃ r : Int, check_5235ea733c1f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5235ea733c1f_16 .day 29, check_5235ea733c1f_16 .day 30, check_5235ea733c1f_16 .day 31, check_5235ea733c1f_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十条　各级人民政府、水行政主管部门和其他水利工程主管部门违反本条例规定，有下列情形之一的，由有关机关按照管理权限，对负有责任的主管人员和其他直接责任人员给予处分：
（一）违反法律、法规以及本条例规定的权限和程序实施行政许可的；
（二）未履行水利工程安全管理责任制或者监督检查制度规定的职责，造成重大、特大安全事故的；
（三）违法要求缩短水利工程合理建设工期，情节严重的；
（四）未按照国家和省的有关规定组织水库大坝安全鉴定的；
（五）未对危险坝、病坝进行除险加固或者未对病、险水库及时下达限制蓄水或者空库运行应急指令的；
（六）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「各级人民政府、水行政主管部门和其他水利工程主管部门违反本条例规定，有下列情形之一的，由有关机关按照管理权限，对负有责任的主管人员和其他直接责任人员给予处分：」
-/
def check_5235ea733c1f_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5235ea733c1f_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5235ea733c1f_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5235ea733c1f_40, and_assoc]
example : (check_5235ea733c1f_40 false false false false false false, check_5235ea733c1f_40 false false false false false true, check_5235ea733c1f_40 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十一条　违反本条例第十一条第二款规定，未对工程的重要部位或者隐蔽工程进行全过程旁站监理的，由县级以上水行政主管部门责令监理单位限期改正，可处该项监理业务收费总额一倍以上二倍以下的罚款；对监理人员可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_5235ea733c1f_41 := inBand 100000 1000000
theorem rule_5235ea733c1f_41 (fen : Nat) :
    check_5235ea733c1f_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_5235ea733c1f_41 99999, check_5235ea733c1f_41 100000, check_5235ea733c1f_41 1000000, check_5235ea733c1f_41 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十三条　违反本条例第二十一条第二款规定，水利工程管理单位未在其经营收入中计提水利工程大修、折旧、维护管理费用的，由水行政主管部门责令改正，可处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5235ea733c1f_43 := inBand 1000000 5000000
theorem rule_5235ea733c1f_43 (fen : Nat) :
    check_5235ea733c1f_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5235ea733c1f_43 999999, check_5235ea733c1f_43 1000000, check_5235ea733c1f_43 5000000, check_5235ea733c1f_43 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十四条　违反本条例第二十三条第二款规定，水利工程管理单位拒不执行水库降低等级或者报废决定的，由水行政主管部门责令改正，可处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5235ea733c1f_44 := inBand 5000000 20000000
theorem rule_5235ea733c1f_44 (fen : Nat) :
    check_5235ea733c1f_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5235ea733c1f_44 4999999, check_5235ea733c1f_44 5000000, check_5235ea733c1f_44 20000000, check_5235ea733c1f_44 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十五条　违反本条例第二十六条规定，水利工程管理单位未按照预警方案规定做好预警工作，由水行政主管部门责令改正，可处五千元以上五万元以下的罚款；发生安全事故的，处五万元以上十万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_5235ea733c1f_45 := inBand 500000 5000000
theorem rule_5235ea733c1f_45 (fen : Nat) :
    check_5235ea733c1f_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5235ea733c1f_45 499999, check_5235ea733c1f_45 500000, check_5235ea733c1f_45 5000000, check_5235ea733c1f_45 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十六条　违反本条例第二十七条第一款规定，擅自移动、损坏水利工程管理范围、保护范围的界桩或者公告牌的，由水行政主管部门责令改正，恢复原状，可处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_5235ea733c1f_46 := inBand 10000 100000
theorem rule_5235ea733c1f_46 (fen : Nat) :
    check_5235ea733c1f_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_5235ea733c1f_46 9999, check_5235ea733c1f_46 10000, check_5235ea733c1f_46 100000, check_5235ea733c1f_46 100001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十七条　违反第二十九条规定，在水利工程管理范围和保护范围内从事禁止性行为，由水行政主管部门责令停止违法行为，采取补救措施，情节较轻的，可处一百元以上二千元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一百元以上二千元以下的罚款」
-/
def check_5235ea733c1f_47 := inBand 10000 200000
theorem rule_5235ea733c1f_47 (fen : Nat) :
    check_5235ea733c1f_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_5235ea733c1f_47 9999, check_5235ea733c1f_47 10000, check_5235ea733c1f_47 200000, check_5235ea733c1f_47 200001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十八条　违反本条例第三十条规定，侵占、损毁具有历史文化价值的水利工程的，由水行政主管部门责令停止违法行为，采取补救措施，处二万元以上十万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_5235ea733c1f_48 := inBand 2000000 10000000
theorem rule_5235ea733c1f_48 (fen : Nat) :
    check_5235ea733c1f_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5235ea733c1f_48 1999999, check_5235ea733c1f_48 2000000, check_5235ea733c1f_48 10000000, check_5235ea733c1f_48 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十九条　违反本条例第三十一条规定，利用水利工程开展经营活动时危害水利工程安全的，由水行政主管部门责令限期改正；逾期不改正的，处一千元以上三万元以下的罚款；破坏生态环境的，由生态环境主管部门依照有关法律、法规规定处理。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_5235ea733c1f_49 := inBand 100000 3000000
theorem rule_5235ea733c1f_49 (fen : Nat) :
    check_5235ea733c1f_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_5235ea733c1f_49 99999, check_5235ea733c1f_49 100000, check_5235ea733c1f_49 3000000, check_5235ea733c1f_49 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第五十条　违反本条例第三十二条第一款规定，机动车在未兼作道路的水利工程堤顶、坝顶、渠顶、戗台、护堤地和水闸工作桥上通行的，由水行政主管部门责令停止违法行为，可处五十元以上二千元以下的罚款；造成水利工程损毁的，应当予以赔偿。
罚款区间 · 「五十元以上二千元以下的罚款」
-/
def check_5235ea733c1f_50 := inBand 5000 200000
theorem rule_5235ea733c1f_50 (fen : Nat) :
    check_5235ea733c1f_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (check_5235ea733c1f_50 4999, check_5235ea733c1f_50 5000, check_5235ea733c1f_50 200000, check_5235ea733c1f_50 200001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第五十一条　违反本条例第三十三条第一款规定，侵占、毁坏水利工程及其附属设施的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5235ea733c1f_51 := inBand 1000000 5000000
theorem rule_5235ea733c1f_51 (fen : Nat) :
    check_5235ea733c1f_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5235ea733c1f_51 999999, check_5235ea733c1f_51 1000000, check_5235ea733c1f_51 5000000, check_5235ea733c1f_51 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文
第二十二条　有下列情形之一的，水土保持方案报告书、报告表不予批准：
（一）生产建设项目在法律、法规规定禁止建设的区域的；
（二）生产建设项目无法避让水土流失重点预防区和重点治理区，未相应提高水土流失防治标准的；
（三）生产建设项目取土场地未落实，或者取土场选址、设置不符合法律、法规规定和水土保持技术标准的；
（四）生产建设项目排弃的砂、石、土、矸石、尾矿、废渣等，应当综合利用没有综合利用方案；或者确需排弃没有落实存放地，以及存放地选址、设置不符合法律、法规规定和水土保持技术标准的。
任一情形 · 「有下列情形之一的，水土保持方案报告书、报告表不予批准：」
-/
def check_db26658be02c_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_db26658be02c_22 (x1 x2 x3 x4 : Bool) :
    check_db26658be02c_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_db26658be02c_22, and_assoc]
example : (check_db26658be02c_22 false false false false, check_db26658be02c_22 false false false true, check_db26658be02c_22 true false false false) =
    (false, true, true) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文
第三十五条　县级以上人民政府水行政主管部门和有关部门及其工作人员有下列情形之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法编制水土保持规划的；
（二）不依法划定水土流失重点预防区、重点治理区等区域的；
（三）违反本条例规定批准垦造耕地的；
（四）对不符合水土保持技术标准的垦造耕地予以验收合格的；
（五）不依法批准水土保持方案报告书、报告表的；
（六）水土保持设施未经验收合格，通过生产建设项目竣工验收的；
（七）发现水土保持违法行为或者接到对违法行为的举报不予查处的；
（八）其他不依法履行水土保持工作职责的情形。
任一情形 · 「县级以上人民政府水行政主管部门和有关部门及其工作人员有下列情形之一的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_db26658be02c_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_db26658be02c_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_db26658be02c_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_db26658be02c_35, and_assoc]
example : (check_db26658be02c_35 false false false false false false false false, check_db26658be02c_35 false false false false false false false true, check_db26658be02c_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文
第三十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，责令限期采取退耕、恢复植被等补救措施；逾期不采取补救措施的，按照面积对个人处每平方米二元罚款，对单位处每平方米五元以上十元以下罚款：
（一）在供水水库库岸至首道山脊线内荒坡地开垦种植农作物的；
（二）烧山开荒和在二十五度以上陡坡地上全垦造林的；
（三）在五度以上不足二十五度的荒坡地开垦种植农作物，未采取水土保持措施的。
罚款区间 · 「五元以上十元以下罚款」
-/
def check_db26658be02c_36 := inBand 500 1000
theorem rule_db26658be02c_36 (fen : Nat) :
    check_db26658be02c_36 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_db26658be02c_36 499, check_db26658be02c_36 500, check_db26658be02c_36 1000, check_db26658be02c_36 1001) =
    (false, true, true, false) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文
第二十七条　承担防汛防台抗旱任务的水工程的管理单位，未按照国家和省规定向水文机构和水行政主管部门提供水文监测信息、调度运行信息的，由县级以上人民政府水行政主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_611dfddf80fa_27 := inBand 1000000 3000000
theorem rule_611dfddf80fa_27 (fen : Nat) :
    check_611dfddf80fa_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_611dfddf80fa_27 999999, check_611dfddf80fa_27 1000000, check_611dfddf80fa_27 3000000, check_611dfddf80fa_27 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文
第二十八条　违反本条例规定，非法向社会发布水文情报预报的，由县级以上人民政府水行政主管部门责令停止违法行为，可以处警告；造成重大经济损失或者严重影响的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_611dfddf80fa_28 := inBand 1000000 5000000
theorem rule_611dfddf80fa_28 (fen : Nat) :
    check_611dfddf80fa_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_611dfddf80fa_28 999999, check_611dfddf80fa_28 1000000, check_611dfddf80fa_28 5000000, check_611dfddf80fa_28 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文
第五十三条　县级以上人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：
（一）未按要求完成重点水污染物排放总量削减和控制任务的；
（二）未按规定完成淘汰严重污染环境的落后生产技术、工艺、设备或者产品任务的；
（三）违反国家和省有关产业政策审批、核准项目的；
（四）违法审批生态环境影响评价文件或者违法审批排污许可证的；
（五）未按规定实施行政处罚或者违法采取行政措施的；
（六）未按规定制定水污染事故应急预案，或者未按应急预案的要求采取措施的；
（七）接到对环境违法行为的举报后，不及时履行执法职责的；
（八）因监管不力造成城镇污水集中处理设施运营单位长期或者严重超标排放的；
（九）其他依法应当给予处分的行为。
任一情形 · 「县级以上人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：」
-/
def check_f995474ca4e9_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f995474ca4e9_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f995474ca4e9_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f995474ca4e9_53, and_assoc]
example : (check_f995474ca4e9_53 false false false false false false false false false, check_f995474ca4e9_53 false false false false false false false false true, check_f995474ca4e9_53 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文
第三十二条　违反本条例第二十七条第二款规定，公共供水企业未按规定共享用水单位用水信息的，由设区的市、县（市、区）水行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9a4be0f5e2d3_32 := inBand 1000000 3000000
theorem rule_9a4be0f5e2d3_32 (fen : Nat) :
    check_9a4be0f5e2d3_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9a4be0f5e2d3_32 999999, check_9a4be0f5e2d3_32 1000000, check_9a4be0f5e2d3_32 3000000, check_9a4be0f5e2d3_32 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第二十一条　在河湖管理范围内禁止下列行为：
（一）建设妨碍行洪、排涝的建筑物、构筑物；
（二）弃置或者倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物；
（三）围湖造田或者围垦河道；
（四）种植阻碍行洪的林木和高秆作物；
（五）设置阻碍行洪的拦河渔具；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「在河湖管理范围内禁止下列行为：」
-/
def check_0f4c5c2f849f_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0f4c5c2f849f_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0f4c5c2f849f_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0f4c5c2f849f_21, and_assoc]
example : (check_0f4c5c2f849f_21 false false false false false false, check_0f4c5c2f849f_21 false false false false false true, check_0f4c5c2f849f_21 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第二十七条　河湖管理范围内的建设项目主体工程完工（交工）验收时，建设单位应当邀请水行政主管部门参加；对不符合工程建设方案的，水行政主管部门应当提出整改意见，并对整改情况予以监督。
按照规定需要同步建设等效替代工程或者功能补救工程的，水行政主管部门应当在主体工程完工（交工）验收时，同步验收等效替代工程或者功能补救工程。
建设单位应当在建设项目竣工后六十日内，将有关文件资料报原审查同意的水行政主管部门。
日数余量 · 「六十日内」
-/
def check_0f4c5c2f849f_27 := remaining .day 60
theorem rule_0f4c5c2f849f_27 (used : Nat) :
    (∃ r : Int, check_0f4c5c2f849f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0f4c5c2f849f_27 .day 59, check_0f4c5c2f849f_27 .day 60, check_0f4c5c2f849f_27 .day 61, check_0f4c5c2f849f_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第四十八条　违反本条例第二十六条第一款规定，未经批准在河湖管理范围内临时筑坝围堰、开挖堤坝、管道穿越堤坝、修建阻水便道便桥等设施，或者钻探、爆破的，由水行政主管部门责令限期改正，处二万元以上十万元以下罚款。
违反本条例第二十六条第一款规定，未经批准在河湖管理范围内临时堆放物料的，由水行政主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
违反本条例第二十六条第二款规定，建设单位未按照要求恢复河湖原状的，由水行政主管部门责令限期改正；逾期不改正的，水行政主管部门可以依法代履行或者委托没有利害关系的第三人代履行，处二万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_0f4c5c2f849f_48 := inBand 300000 3000000
theorem rule_0f4c5c2f849f_48 (fen : Nat) :
    check_0f4c5c2f849f_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0f4c5c2f849f_48 299999, check_0f4c5c2f849f_48 300000, check_0f4c5c2f849f_48 3000000, check_0f4c5c2f849f_48 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第四十九条　违反本条例第三十条第二款、第三款规定，未依法取得采砂许可或者未按照采砂许可规定要求采砂的，由水行政主管部门责令停止违法行为，没收违法所得，并处违法开采的砂石货值金额一倍以上三倍以下罚款；货值金额不足五万元的，并处五万元以上十五万元以下罚款。
违反本条例第三十条第四款规定，从事河湖采砂的单位或者个人未按照规定设立公示牌或者警示标志的，由水行政主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_0f4c5c2f849f_49 := inBand 5000000 15000000
theorem rule_0f4c5c2f849f_49 (fen : Nat) :
    check_0f4c5c2f849f_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_0f4c5c2f849f_49 4999999, check_0f4c5c2f849f_49 5000000, check_0f4c5c2f849f_49 15000000, check_0f4c5c2f849f_49 15000001) =
    (false, true, true, false) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第八条　公安边防部门应当将办理《出海船舶户口簿》、《出海船民证》的依据、条件、程序、期限、需要提交的材料目录、申请书示范文本等，在其办证场所和门户网站上公示，建立健全网上服务平台，开展和提供形式多样的便民服务，并自觉接受社会监督。
申请人提交的申请材料齐全、符合发证条件的，公安边防部门应当当场发证；需要对申请材料的实质内容进行核实的，应当自受理之日起三个工作日内完成。
《出海船舶户口簿》、《出海船民证》的有效期为四年。证件应当随船携带，不得涂改、伪造、冒用、出租、出借；证件丢失、因严重损坏不能辨认或者有效期满需要继续持有的，应当及时向公安边防部门补领或者申请换发。
公安边防部门办理《出海船舶户口簿》、《出海船民证》，不得收取费用。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_2a1744aeb26f_8 := remaining .workday 3
theorem rule_2a1744aeb26f_8 (used : Nat) :
    (∃ r : Int, check_2a1744aeb26f_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2a1744aeb26f_8 .workday 2, check_2a1744aeb26f_8 .workday 3, check_2a1744aeb26f_8 .workday 4, check_2a1744aeb26f_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第十条　出海船舶进出港口，应当按照以下规定办理进出港边防签证，由公安边防部门登记船舶航线、人数、货物品名、进出港时间等基本情况，并在《出海船舶户口簿》上签注：
（一）渔业船舶在渔汛期间进出船籍港的，按渔汛每年办理两次进出港边防签证；进出非船籍港的，每航次办理一次性进出港边防签证；
（二）客船、渡船以及由海事部门实行定期签证的非渔业船舶，免予办理进出港边防签证，但应当每年将航线情况报公安边防部门备案；航线有变动的，应当在变动后十五日内备案；
（三）其他情形按航次办理进出港边防签证。
日数余量 · 「十五日内」
-/
def check_2a1744aeb26f_10 := remaining .day 15
theorem rule_2a1744aeb26f_10 (used : Nat) :
    (∃ r : Int, check_2a1744aeb26f_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2a1744aeb26f_10 .day 14, check_2a1744aeb26f_10 .day 15, check_2a1744aeb26f_10 .day 16, check_2a1744aeb26f_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第十五条　出海船舶及其人员禁止下列行为：
（一）载运限制出海的人员出海；
（二）强行收购、兜售、索要、交换渔获物或者其他物品；
（三）遮盖、涂改、伪造、冒用船名、船号；
（四）无合法齐全手续运输、储存、买卖成品油；
（五）非法进入或者组织他人非法进入他国管辖海域；
（六）法律、法规禁止的其他行为。
禁止行为 · 「出海船舶及其人员禁止下列行为：」
-/
def check_2a1744aeb26f_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2a1744aeb26f_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2a1744aeb26f_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2a1744aeb26f_15, and_assoc]
example : (check_2a1744aeb26f_15 false false false false false false, check_2a1744aeb26f_15 false false false false false true, check_2a1744aeb26f_15 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第十八条　违反本条例规定，有下列第一项、第二项情形之一的，处警告或者二百元以下罚款；有下列第三项至第八项情形之一的，处警告或者二百元以上一千元以下罚款；有下列第九项、第十项情形之一的，处一千元以上五千元以下罚款；有下列第十一项情形的，处五千元以上一万元以下罚款：
（一）应当申领《出海船民证》而未申领的；
（二）未随船携带《出海船舶户口簿》、《出海船民证》的；
（三）经营出海旅游、休闲的企业和个人未按规定将游客名单报送公安边防部门的；
（四）出海船舶转让、报废、灭失，未向公安边防部门办理《出海船舶户口簿》注销手续的；
（五）出海船舶出租、出借，未将有关信息报送公安边防部门的；
（六）出海船舶上人员发生变动，未向公安边防部门办理《出海船舶户口簿》信息变更登记的；
（七）出海船舶进出港口，应当办理进出港边防签证而未办理的；
（八）免予办理进出港边防签证的出海船舶，未将航线及其变动情况报公安边防部门备案的；
（九）应当申领《出海船舶户口簿》而未申领的；
（十）出海船舶改造，未向公安边防部门办理《出海船舶户口簿》信息变更登记的；
（十一）船舶修造企业和个人在建造、改造船舶或者修理因碰撞受损的船舶前，未向公安边防部门报告的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2a1744aeb26f_18 := inBand 20000 100000
theorem rule_2a1744aeb26f_18 (fen : Nat) :
    check_2a1744aeb26f_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2a1744aeb26f_18 19999, check_2a1744aeb26f_18 20000, check_2a1744aeb26f_18 100000, check_2a1744aeb26f_18 100001) =
    (false, true, true, false) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第十九条　违反本条例规定，有下列第一项情形的，处一千元以上三千元以下罚款；有下列第二项至第五项情形之一的，处三千元以上三万元以下罚款：
（一）因不可抗力等原因进入、停靠国家禁止或者限制进入的海域、岛屿、临时性警戒区域，或者搭靠境外船舶，未向公安边防部门报告的；
（二）未经批准进入临时性警戒区域，经劝阻拒绝驶离的；
（三）擅自搭靠境外船舶的；
（四）将境外船舶引领到未向其开放的港口、锚地的；
（五）发生海事、渔事纠纷，冲撞他人船舶或者非法扣留他人船舶、财物的。
有前款第五项情形，情节严重的，吊销船舶负责人和直接责任人员的《出海船民证》。《出海船民证》吊销后，六个月内不得重新申领。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2a1744aeb26f_19 := inBand 100000 300000
theorem rule_2a1744aeb26f_19 (fen : Nat) :
    check_2a1744aeb26f_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2a1744aeb26f_19 99999, check_2a1744aeb26f_19 100000, check_2a1744aeb26f_19 300000, check_2a1744aeb26f_19 300001) =
    (false, true, true, false) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第二十条　违反本条例规定，小型船舶未按照规定编刷船名、船号的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2a1744aeb26f_20 := inBand 100000 500000
theorem rule_2a1744aeb26f_20 (fen : Nat) :
    check_2a1744aeb26f_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2a1744aeb26f_20 99999, check_2a1744aeb26f_20 100000, check_2a1744aeb26f_20 500000, check_2a1744aeb26f_20 500001) =
    (false, true, true, false) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第十一条　犯罪嫌疑人、被告人具有下列情形之一没有委托辩护人的，人民法院、人民检察院、公安机关应当自发现该情形之日起三个工作日内，书面通知法律援助机构指派律师为其提供辩护：
（一）未成年人；
（二）盲、聋、哑人；
（三）尚未完全丧失辨认或者控制自己行为能力的精神病人；
（四）可能被判处无期徒刑、死刑的人。
人民法院在审理强制医疗案件时，对没有委托诉讼代理人的被申请人或者被告人，应当自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三个工作日内，书面通知法律援助机构指派律师担任其诉讼代理人，并提供法律帮助。
工作日数余量 · 「自发现该情形之日起三个工作日内」
-/
def check_8bd008931384_11 := remaining .workday 3
theorem rule_8bd008931384_11 (used : Nat) :
    (∃ r : Int, check_8bd008931384_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8bd008931384_11 .workday 2, check_8bd008931384_11 .workday 3, check_8bd008931384_11 .workday 4, check_8bd008931384_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第十六条　法律援助机构中负责审查和批准法律援助申请的工作人员有下列情形之一的，应当回避，当事人也可以向法律援助机构申请其回避：
（一）是所申请事项的当事人或者当事人的近亲属；
（二）与所申请事项有其他利害关系，可能影响公正办理该申请的。
任一情形 · 「法律援助机构中负责审查和批准法律援助申请的工作人员有下列情形之一的，应当回避，当事人也可以向法律援助机构申请其回避：」
-/
def check_8bd008931384_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8bd008931384_16 (x1 x2 : Bool) :
    check_8bd008931384_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8bd008931384_16]
example : (check_8bd008931384_16 false false, check_8bd008931384_16 false true, check_8bd008931384_16 true false) =
    (false, true, true) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第十九条　法律援助人员应当在法律援助事项办结后十五日内，向所指派的法律援助机构提交结案报告。
日数余量 · 「十五日内」
-/
def check_8bd008931384_19 := remaining .day 15
theorem rule_8bd008931384_19 (used : Nat) :
    (∃ r : Int, check_8bd008931384_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8bd008931384_19 .day 14, check_8bd008931384_19 .day 15, check_8bd008931384_19 .day 16, check_8bd008931384_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第八条　用人单位应当自与流动人口建立劳动关系之日起三个工作日内，将劳动者信息报送公安机关，同时告知劳动者主动申报居住登记。
用人单位与流动人口终止劳动关系或者解除劳动合同的，应当自终止劳动关系或者解除劳动合同之日起三个工作日内，将相关人员名单报送公安机关。
工作日数余量 · 「自与流动人口建立劳动关系之日起三个工作日内」
-/
def check_cd41d87a21bb_8 := remaining .workday 3
theorem rule_cd41d87a21bb_8 (used : Nat) :
    (∃ r : Int, check_cd41d87a21bb_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cd41d87a21bb_8 .workday 2, check_cd41d87a21bb_8 .workday 3, check_cd41d87a21bb_8 .workday 4, check_cd41d87a21bb_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第九条　房屋出租人应当自与流动人口建立租赁关系之日起三个工作日内，将承租人信息报送公安机关或者告知物业服务单位，同时告知承租人主动申报居住登记。
房屋出租人与承租房屋的流动人口终止租赁关系的，应当自终止租赁关系之日起三个工作日内，将相关人员名单报送公安机关或者告知物业服务单位。
用于居住的出租房屋应当符合规定的条件，并向公安机关办理居住房屋出租登记，具体办法由省人民政府另行制定。
居民委员会、村民委员会应当协助公安机关做好本社区（村）的居住房屋出租登记管理工作，及时了解本社区（村）的居住房屋出租情况，并将有关信息报送公安机关。
工作日数余量 · 「自与流动人口建立租赁关系之日起三个工作日内」
-/
def check_cd41d87a21bb_9 := remaining .workday 3
theorem rule_cd41d87a21bb_9 (used : Nat) :
    (∃ r : Int, check_cd41d87a21bb_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cd41d87a21bb_9 .workday 2, check_cd41d87a21bb_9 .workday 3, check_cd41d87a21bb_9 .workday 4, check_cd41d87a21bb_9 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第十三条　流动人口办理居住登记后，居住地址、服务处所等发生变更的，应当自变更之日起十日内，到居住地公安派出所或者受公安机关委托的服务管理机构办理变更手续。
日数余量 · 「自变更之日起十日内」
-/
def check_cd41d87a21bb_13 := remaining .day 10
theorem rule_cd41d87a21bb_13 (used : Nat) :
    (∃ r : Int, check_cd41d87a21bb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cd41d87a21bb_13 .day 9, check_cd41d87a21bb_13 .day 10, check_cd41d87a21bb_13 .day 11, check_cd41d87a21bb_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第十八条　公安机关接到申领《浙江省居住证》的相关材料后，对材料齐全的，应当受理，出具回执；对申请材料不齐全的，应当一次性告知需要补充的材料。对符合申领条件的，应当自受理之日起十五日内发放《浙江省居住证》；对不符合申领条件的，应当告知申领人，并说明理由。
日数余量 · 「自受理之日起十五日内」
-/
def check_cd41d87a21bb_18 := remaining .day 15
theorem rule_cd41d87a21bb_18 (used : Nat) :
    (∃ r : Int, check_cd41d87a21bb_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cd41d87a21bb_18 .day 14, check_cd41d87a21bb_18 .day 15, check_cd41d87a21bb_18 .day 16, check_cd41d87a21bb_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第十九条　《浙江省居住证》由县级人民政府公安机关签发，每年签注一次。
《浙江省居住证》持有人在居住地连续居住的，应当自证件签发之日起每满一年之日前一个月内，到居住地公安派出所或者受公安机关委托的服务管理机构办理签注手续。逾期未办理签注手续的，证件使用功能中止；补办签注手续的，证件使用功能恢复，持有人在居住地的居住年限自补办签注手续之日起连续计算。持有人的就业、居住、就读情况发生变化，不再符合申领条件的，不予签注。
《浙江省居住证》持有人的居住地址、服务处所等在发证地的市区、县（市）范围内发生变更的，应当自变更之日起十日内办理变更手续。
日数余量 · 「自变更之日起十日内」
-/
def check_cd41d87a21bb_19 := remaining .day 10
theorem rule_cd41d87a21bb_19 (used : Nat) :
    (∃ r : Int, check_cd41d87a21bb_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_cd41d87a21bb_19 .day 9, check_cd41d87a21bb_19 .day 10, check_cd41d87a21bb_19 .day 11, check_cd41d87a21bb_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第三十三条　违反本条例第七条第一款规定，不申报居住登记，或者违反本条例第十三条规定，不办理变更登记的，由公安机关责令限期改正；逾期不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_cd41d87a21bb_33 := inBand 5000 20000
theorem rule_cd41d87a21bb_33 (fen : Nat) :
    check_cd41d87a21bb_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cd41d87a21bb_33 4999, check_cd41d87a21bb_33 5000, check_cd41d87a21bb_33 20000, check_cd41d87a21bb_33 20001) =
    (false, true, true, false) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第三十七条　公安机关、服务管理机构和其他有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，依法给予处分：
（一）不依法为流动人口办理《浙江省居住证》的；
（二）违反有关规定收取费用的；
（三）违法违规披露、提供和使用在工作中知悉的流动人口信息的；
（四）其他依法应当给予处分的行为。
任一情形 · 「公安机关、服务管理机构和其他有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，依法给予处分：」
-/
def check_cd41d87a21bb_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd41d87a21bb_37 (x1 x2 x3 x4 : Bool) :
    check_cd41d87a21bb_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd41d87a21bb_37, and_assoc]
example : (check_cd41d87a21bb_37 false false false false, check_cd41d87a21bb_37 false false false true, check_cd41d87a21bb_37 true false false false) =
    (false, true, true) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第十八条　县级以上人民政府海洋主管部门受理海域使用申请后，应当将该海域的用途、范围、面积、相关图件在政府门户网站和毗邻该海域的乡（镇）、村公示，并告知利害关系人享有要求听证的权利。公示期限不得少于二十日。
单位和个人对海域使用申请有异议的，县级以上人民政府海洋主管部门应当在七日内予以复核，并将复核结果书面告知异议人。申请人、利害关系人要求听证的，应当依法组织听证。复核和听证结果应当作为审查材料报有批准权的人民政府。
日数余量 · 「七日内」
-/
def check_9f30a973ea2c_18 := remaining .day 7
theorem rule_9f30a973ea2c_18 (used : Nat) :
    (∃ r : Int, check_9f30a973ea2c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9f30a973ea2c_18 .day 6, check_9f30a973ea2c_18 .day 7, check_9f30a973ea2c_18 .day 8, check_9f30a973ea2c_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第二十条　海域使用审批决定应当自受理申请之日起三十日内作出。但是，依法进行公示、异议复核、听证的时间不计算在内。
对海域使用申请不予批准的，应当作出书面决定，并说明理由。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_9f30a973ea2c_20 := remaining .day 30
theorem rule_9f30a973ea2c_20 (used : Nat) :
    (∃ r : Int, check_9f30a973ea2c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9f30a973ea2c_20 .day 29, check_9f30a973ea2c_20 .day 30, check_9f30a973ea2c_20 .day 31, check_9f30a973ea2c_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第二十七条　县（市、区）人民政府应当自受理登记申请之日起十日内予以登记，并同时颁发海域使用权证书。
经登记的海域使用权，由县（市、区）人民政府自登记之日起三十日内向社会公告。
县（市、区）海洋主管部门承担海域使用权登记的具体工作。
日数余量 · 「自受理登记申请之日起十日内」
-/
def check_9f30a973ea2c_27 := remaining .day 10
theorem rule_9f30a973ea2c_27 (used : Nat) :
    (∃ r : Int, check_9f30a973ea2c_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9f30a973ea2c_27 .day 9, check_9f30a973ea2c_27 .day 10, check_9f30a973ea2c_27 .day 11, check_9f30a973ea2c_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第四十一条　违反本条例规定，海域使用权终止后，原海域使用权人未拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物的，由县级以上人民政府海洋主管部门责令限期拆除；逾期未拆除的，处二万元以上五万元以下的罚款，并由县级以上人民政府海洋主管部门或者其委托的没有利害关系的第三人代为拆除，所需费用由原海域使用权人承担。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_9f30a973ea2c_41 := inBand 2000000 5000000
theorem rule_9f30a973ea2c_41 (fen : Nat) :
    check_9f30a973ea2c_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9f30a973ea2c_41 1999999, check_9f30a973ea2c_41 2000000, check_9f30a973ea2c_41 5000000, check_9f30a973ea2c_41 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第四十二条　县级以上人民政府、有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按本条例规定的权限和程序制定、修改海洋功能区划的；
（二）违反本条例规定批准项目用海、出让海域使用权的；
（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「县级以上人民政府、有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_9f30a973ea2c_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9f30a973ea2c_42 (x1 x2 x3 : Bool) :
    check_9f30a973ea2c_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9f30a973ea2c_42, and_assoc]
example : (check_9f30a973ea2c_42 false false false, check_9f30a973ea2c_42 false false true, check_9f30a973ea2c_42 true false false) =
    (false, true, true) := by decide

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文
第六十条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_b83d6c81f783_60 := reached 20260301
theorem rule_b83d6c81f783_60 (d : Nat) (h : check_b83d6c81f783_60 d) (later : Nat) (le : d ≤ later) :
    check_b83d6c81f783_60 later := reached_later h le
example : ¬ check_b83d6c81f783_60 20260228 ∧ check_b83d6c81f783_60 20260301 := by
  unfold check_b83d6c81f783_60 reached
  decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第五十四条　消防救援机构在消防监督检查时，发现具有下列情形之一，不及时消除火灾隐患可能严重威胁公共安全的，应当依法对危险部位或者场所采取临时查封措施：
（一）疏散通道、安全出口严重不足或者严重堵塞，已不具备安全疏散条件的；
（二）自动消防系统、室内消火栓等建筑消防设施严重损坏，不再具备防火灭火功能的；
（三）人员密集场所违反消防安全规定，使用、储存易燃易爆危险品的；
（四）公众聚集场所违反消防技术标准，采用易燃、可燃材料装修，可能导致重大人员伤亡的；
（五）其他可能严重威胁公共安全的火灾隐患。
任一情形 · 「消防救援机构在消防监督检查时，发现具有下列情形之一，不及时消除火灾隐患可能严重威胁公共安全的，应当依法对危险部位或者场所采取临时查封措施：」
-/
def check_3c86310b273e_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3c86310b273e_54 (x1 x2 x3 x4 x5 : Bool) :
    check_3c86310b273e_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3c86310b273e_54, and_assoc]
example : (check_3c86310b273e_54 false false false false false, check_3c86310b273e_54 false false false false true, check_3c86310b273e_54 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第五十六条　消防救援机构、住房城乡建设主管部门、公安派出所接到对消防安全违法行为和公共消防设施不能正常使用等情形的投诉、举报，应当及时登记、受理，并按照下列时限进行实地核查：
（一）对投诉、举报占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散行为，以及毁坏、擅自拆除或者停用消防设施的，应当在二十四小时内进行核查；
（二）对第一项以外的投诉、举报，应当在三个工作日内进行核查。
核查后，应当依法处理，并将处理情况及时告知投诉人或者举报人。对不属于消防救援机构、住房城乡建设主管部门、公安派出所职责的，应当告知投诉人或者举报人向有权处理的部门投诉、举报。
工作日数余量 · 「三个工作日内」
-/
def check_3c86310b273e_56 := remaining .workday 3
theorem rule_3c86310b273e_56 (used : Nat) :
    (∃ r : Int, check_3c86310b273e_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3c86310b273e_56 .workday 2, check_3c86310b273e_56 .workday 3, check_3c86310b273e_56 .workday 4, check_3c86310b273e_56 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十条　违反本条例第十七条规定，物业服务企业未履行消防安全职责的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3c86310b273e_60 := inBand 200000 2000000
theorem rule_3c86310b273e_60 (fen : Nat) :
    check_3c86310b273e_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3c86310b273e_60 199999, check_3c86310b273e_60 200000, check_3c86310b273e_60 2000000, check_3c86310b273e_60 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十一条　违反本条例第二十五条规定，未重新申请消防设计审查的，由住房城乡建设主管部门责令停止施工，并处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_3c86310b273e_61 := inBand 3000000 30000000
theorem rule_3c86310b273e_61 (fen : Nat) :
    check_3c86310b273e_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_3c86310b273e_61 2999999, check_3c86310b273e_61 3000000, check_3c86310b273e_61 30000000, check_3c86310b273e_61 30000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十二条　违反本条例第二十七条第一款规定，未重新申请消防验收的，由住房城乡建设主管部门责令停止使用或者停产停业，并处一万元以上十万元以下罚款；未重新备案的，责令限期改正，处五百元以上五千元以下罚款。
违反本条例第二十七条第二款规定，建筑物的外墙装修装饰、建筑屋面使用以及广告牌的设置影响防火、逃生的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上二万元以下罚款,并依法予以拆除。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3c86310b273e_62 := inBand 1000000 10000000
theorem rule_3c86310b273e_62 (fen : Nat) :
    check_3c86310b273e_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3c86310b273e_62 999999, check_3c86310b273e_62 1000000, check_3c86310b273e_62 10000000, check_3c86310b273e_62 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十三条　违反本条例第二十九条第一款规定，用于居住的出租房屋不符合消防安全要求的，由消防救援机构责令限期改正；逾期不改正，出租人是单位的，对单位处三千元以上三万元以下罚款，出租人是个人的，对个人处五百元以上五千元以下罚款。
违反本条例第二十九条第三款规定，承租人改变房屋使用功能和结构，不符合消防安全要求的，由消防救援机构责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_3c86310b273e_63 := inBand 300000 3000000
theorem rule_3c86310b273e_63 (fen : Nat) :
    check_3c86310b273e_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_3c86310b273e_63 299999, check_3c86310b273e_63 300000, check_3c86310b273e_63 3000000, check_3c86310b273e_63 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十四条　违反本条例第三十一条第二款规定，管理单位未制止电动自行车、电动摩托车在不符合规定要求的室内场所充电的，由消防救援机构责令管理单位改正，可以处五百元以上二千元以下罚款。
违反本条例第三十一条第三款规定，在疏散通道、安全出口、楼梯间等影响消防通道畅通的区域停放电动自行车、电动摩托车，或者私拉电线和插座给电动自行车、电动摩托车充电的，由消防救援机构责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3c86310b273e_64 := inBand 50000 200000
theorem rule_3c86310b273e_64 (fen : Nat) :
    check_3c86310b273e_64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3c86310b273e_64 49999, check_3c86310b273e_64 50000, check_3c86310b273e_64 200000, check_3c86310b273e_64 200001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十五条　违反本条例第三十四条规定，施工现场未落实消防安全措施的，由消防救援机构责令限期改正；逾期不改正的，责令停止施工，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3c86310b273e_65 := inBand 200000 2000000
theorem rule_3c86310b273e_65 (fen : Nat) :
    check_3c86310b273e_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3c86310b273e_65 199999, check_3c86310b273e_65 200000, check_3c86310b273e_65 2000000, check_3c86310b273e_65 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十六条　违反本条例第三十六条规定，自动消防系统未定期检测、消防控制室未实行二十四小时值班制度的，由消防救援机构责令改正，处警告或者一千元以上一万元以下罚款；未按规定保存检测报告的，处警告或者五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3c86310b273e_66 := inBand 100000 1000000
theorem rule_3c86310b273e_66 (fen : Nat) :
    check_3c86310b273e_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3c86310b273e_66 99999, check_3c86310b273e_66 100000, check_3c86310b273e_66 1000000, check_3c86310b273e_66 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第六十七条　违反本条例第五十一条第二款规定，有下列情形之一的，由消防救援机构处警告或者五百元以下罚款：
（一）不按照要求保护火灾现场的；
（二）不如实提供火灾情况的；
（三）擅自进入火灾现场或者擅自清理、移动火灾现场物品的。
任一情形 · 「违反本条例第五十一条第二款规定，有下列情形之一的，由消防救援机构处警告或者五百元以下罚款：」
-/
def check_3c86310b273e_67 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3c86310b273e_67 (x1 x2 x3 : Bool) :
    check_3c86310b273e_67 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3c86310b273e_67, and_assoc]
example : (check_3c86310b273e_67 false false false, check_3c86310b273e_67 false false true, check_3c86310b273e_67 true false false) =
    (false, true, true) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十条　违反本条例第十九条第一款规定，未按捕捞许可证载明的作业内容进行捕捞的，没收渔获物和违法所得，可以并处五万元以下罚款；情节严重的，并可以没收渔具，吊销捕捞许可证。
违反本条例第十九条第二款规定，未随船携带捕捞许可证、渔业船舶检验证书、渔业船舶国籍证书或者遗失后未及时补办的，处一千元以上一万元以下罚款；徒手作业者未随身携带捕捞许可证的，给予警告，可以并处一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1ff1733f35b3_50 := inBand 100000 1000000
theorem rule_1ff1733f35b3_50 (fen : Nat) :
    check_1ff1733f35b3_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1ff1733f35b3_50 99999, check_1ff1733f35b3_50 100000, check_1ff1733f35b3_50 1000000, check_1ff1733f35b3_50 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十一条　违反本条例规定，有下列情形之一的，责令限期改正，处五千元以下罚款：
（一）大中型捕捞渔船未按规定填写渔捞日志的；
（二）辅助渔船收购、转载渔获物未按规定如实记录的；
（三）大中型渔业船舶未按规定安装、使用安全救助信息系统终端设备的。
任一情形 · 「违反本条例规定，有下列情形之一的，责令限期改正，处五千元以下罚款：」
-/
def check_1ff1733f35b3_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ff1733f35b3_51 (x1 x2 x3 : Bool) :
    check_1ff1733f35b3_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ff1733f35b3_51, and_assoc]
example : (check_1ff1733f35b3_51 false false false, check_1ff1733f35b3_51 false false true, check_1ff1733f35b3_51 true false false) =
    (false, true, true) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十八条　违反本条例规定，有下列情形之一的，责令改正，处十万元以下罚款：
（一）在鱼、虾、蟹洄游通道建闸、筑坝，未按要求建造过鱼设施或者采取其他补救措施的；
（二）爆破、勘探、采砂等施工作业单位未按要求采取防护措施的；
违反本条例第四十条第二款规定，围填重要渔业苗种基地、重要养殖场所和具有重要经济价值水产品种的渔业水域，或者将其改作其他功能的，责令改正，处十万元以上五十万元以下罚款；涉及海域的，依照海域使用管理法律、法规的规定处罚。
任一情形 · 「违反本条例规定，有下列情形之一的，责令改正，处十万元以下罚款：」
-/
def check_1ff1733f35b3_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1ff1733f35b3_58 (x1 x2 : Bool) :
    check_1ff1733f35b3_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1ff1733f35b3_58]
example : (check_1ff1733f35b3_58 false false, check_1ff1733f35b3_58 false true, check_1ff1733f35b3_58 true false) =
    (false, true, true) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十九条　违反本条例规定，有下列行为之一的，没收渔获物、违法所得和渔具，处五万元以下罚款：
（一）在闸坝上下拦网捕捞的；
（二）随船携带国家和省规定的禁用渔具或者不符合规格标准的渔具的；
（三）禁渔期内违反规定随船携带禁渔期禁止作业的渔具的；
（四）明知是无船名号、无船籍港、无渔业船舶证书的渔船，向其供油、供冰或者代冻、收购、销售、转载渔获物的；
（五）向禁渔期内违禁作业的渔船供油、供冰或者代冻、收购、销售、转载违禁渔获物的。
任一情形 · 「违反本条例规定，有下列行为之一的，没收渔获物、违法所得和渔具，处五万元以下罚款：」
-/
def check_1ff1733f35b3_59 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ff1733f35b3_59 (x1 x2 x3 x4 x5 : Bool) :
    check_1ff1733f35b3_59 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ff1733f35b3_59, and_assoc]
example : (check_1ff1733f35b3_59 false false false false false, check_1ff1733f35b3_59 false false false false true, check_1ff1733f35b3_59 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第六十四条　渔业行政主管部门、渔政渔港监督管理机构、渔业行政执法机构及其工作人员有下列行为之一的，由有关机关按照管理权限给予处分：
（一）未按规定的条件、程序和权限核发养殖证、捕捞许可证的；
（二）未按规定履行渔业安全生产管理职责的；
（三）违反规定使用渔业资源增殖保护费等款项的；
（四）未依法履行水产品质量安全监督管理职责，造成水产品质量安全事故的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「渔业行政主管部门、渔政渔港监督管理机构、渔业行政执法机构及其工作人员有下列行为之一的，由有关机关按照管理权限给予处分：」
-/
def check_1ff1733f35b3_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ff1733f35b3_64 (x1 x2 x3 x4 x5 : Bool) :
    check_1ff1733f35b3_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ff1733f35b3_64, and_assoc]
example : (check_1ff1733f35b3_64 false false false false false, check_1ff1733f35b3_64 false false false false true, check_1ff1733f35b3_64 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第二十七条　渔业船舶有下列情形之一的，不得买卖：
（一）所有权、使用权有争议的；
（二）违反法律、法规规定，尚未结案的；
（三）无渔业船舶检验、登记证书或者证书不全的；
（四）法律、法规规定不能买卖的其他情形。
任一情形 · 「渔业船舶有下列情形之一的，不得买卖：」
-/
def check_2b02537c1054_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b02537c1054_27 (x1 x2 x3 x4 : Bool) :
    check_2b02537c1054_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b02537c1054_27, and_assoc]
example : (check_2b02537c1054_27 false false false false, check_2b02537c1054_27 false false false true, check_2b02537c1054_27 true false false false) =
    (false, true, true) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第三十三条　渔业船舶航行和作业应当具备下列条件：
（一）持有渔业船舶检验证书，主机核定功率三百千瓦（含本数）以上的应当持有油类记录簿；
（二）持有中华人民共和国国籍证书或者渔业船舶登记证书；
（三）有足额合格船员；
（四）按照规定刷写船名、船号，配备有关航行安全的重要设施及消防、救生等设备，船舶处于适航状态；
（五）捕捞渔船应当持有捕捞许可证；
（六）法律、法规规定的其他条件。
全部条件 · 「渔业船舶航行和作业应当具备下列条件：」
-/
def check_2b02537c1054_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_2b02537c1054_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2b02537c1054_33 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_2b02537c1054_33, and_assoc]
example : (check_2b02537c1054_33 true true true true true true, check_2b02537c1054_33 true true true true true false, check_2b02537c1054_33 false true true true true true) =
    (true, false, false) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第三十四条　渔业船舶有下列情形之一的，渔政渔港监督管理机构有权禁止其离港，或者责令其停航、改航、停止作业：
（一）处于不适航或者不适拖状态的；
（二）发生水上交通事故，有关手续未办结的；
（三）渔政渔港监督管理机构认定有水上交通安全隐患的；
（四）有其他违反法律、法规和规章行为的。
任一情形 · 「渔业船舶有下列情形之一的，渔政渔港监督管理机构有权禁止其离港，或者责令其停航、改航、停止作业：」
-/
def check_2b02537c1054_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b02537c1054_34 (x1 x2 x3 x4 : Bool) :
    check_2b02537c1054_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b02537c1054_34, and_assoc]
example : (check_2b02537c1054_34 false false false false, check_2b02537c1054_34 false false false true, check_2b02537c1054_34 true false false false) =
    (false, true, true) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第四十条　有下列情形之一的，由渔政渔港监督管理机构责令立即停止作业，并处五千元以上三万元以下罚款：
（一）未经批准或者未按照批准文件的规定，在渔港水域内装卸易燃、易爆、有毒等危险物品的；
（二）未经批准，在渔港区域范围内新建、改建、扩建各种设施或者进行其他水上、水下施工作业的。
任一情形 · 「有下列情形之一的，由渔政渔港监督管理机构责令立即停止作业，并处五千元以上三万元以下罚款：」
-/
def check_2b02537c1054_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2b02537c1054_40 (x1 x2 : Bool) :
    check_2b02537c1054_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2b02537c1054_40]
example : (check_2b02537c1054_40 false false, check_2b02537c1054_40 false true, check_2b02537c1054_40 true false) =
    (false, true, true) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第四十一条　新建、更新、改造渔业船舶，有下列行为之一的，由渔业行政主管部门责令停止违法行为，并按照下列规定予以处罚：
（一）渔业船舶所有人未取得建造、更新指标，新建、更新渔业船舶或者将非海洋捕捞渔船改造为海洋捕捞渔船的，责令限期改正，处二万元以上十万元以下罚款；逾期未改正的，责令限期拆解新建、更新、改造的渔业船舶；逾期未拆解的，没收新建、更新、改造的渔业船舶；
（二）渔业船舶建造单位为未取得建造、更新指标的渔业船舶所有人新建、更新渔业船舶或者将非海洋捕捞渔船改造为海洋捕捞渔船的，责令改正，处五万元以上二十万元以下罚款；有违法所得的，并处没收违法所得；
（三）有渔业船舶建造、更新指标，但未经渔业船舶检验机构受理初次检验，渔业船舶建造单位擅自开工新建、更新、改造渔业船舶的，责令限期改正，可以处二万元以上五万元以下罚款。
任一情形 · 「新建、更新、改造渔业船舶，有下列行为之一的，由渔业行政主管部门责令停止违法行为，并按照下列规定予以处罚：」
-/
def check_2b02537c1054_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2b02537c1054_41 (x1 x2 x3 : Bool) :
    check_2b02537c1054_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2b02537c1054_41, and_assoc]
example : (check_2b02537c1054_41 false false false, check_2b02537c1054_41 false false true, check_2b02537c1054_41 true false false) =
    (false, true, true) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第四十四条　休闲渔业船舶未经检验、登记，从事休闲经营活动的，由渔政渔港监督管理机构责令停止经营活动，限期补办手续，并处一万元以上五万元以下罚款；拒不改正，继续违法经营的，没收船舶。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2b02537c1054_44 := inBand 1000000 5000000
theorem rule_2b02537c1054_44 (fen : Nat) :
    check_2b02537c1054_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b02537c1054_44 999999, check_2b02537c1054_44 1000000, check_2b02537c1054_44 5000000, check_2b02537c1054_44 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第四十六条　渔业船舶超越核定的航区航行和生产作业，或者违章搭客、装载的，由渔政渔港监督管理机构责令立即改正，对船长处二千元以上二万元以下罚款；情节严重的，吊销有关人员的职务船员证书。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2b02537c1054_46 := inBand 200000 2000000
theorem rule_2b02537c1054_46 (fen : Nat) :
    check_2b02537c1054_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2b02537c1054_46 199999, check_2b02537c1054_46 200000, check_2b02537c1054_46 2000000, check_2b02537c1054_46 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十一条　港口所在地县级以上人民政府、有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按规定的条件、程序和期限实施行政许可的；
（二）违反规定权限、程序擅自修改港口规划的；
（三）未按规定建立、实施预案的；
（四）违反规定征收、使用港口行政事业性收费的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「港口所在地县级以上人民政府、有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_8c2858cb0fb8_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8c2858cb0fb8_41 (x1 x2 x3 x4 x5 : Bool) :
    check_8c2858cb0fb8_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8c2858cb0fb8_41, and_assoc]
example : (check_8c2858cb0fb8_41 false false false false false, check_8c2858cb0fb8_41 false false false false true, check_8c2858cb0fb8_41 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十二条　有下列行为之一的，由县级以上人民政府港口主管部门、海洋经济主管部门按照职责责令限期改正；逾期不改正的，撤销港口岸线使用许可，申请人民法院强制拆除违法建设的设施，对港区内的违法建设行为，处一万元以上五万元以下罚款：
（一）违反港区控制性详细规划建设港口、码头或者其他港口设施的；
（二）未经批准擅自改变港口岸线使用范围、功能的；
（三）临时使用港口岸线修建的临时设施使用期届满后，未按许可文件的要求予以拆除的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c2858cb0fb8_42 := inBand 1000000 5000000
theorem rule_8c2858cb0fb8_42 (fen : Nat) :
    check_8c2858cb0fb8_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c2858cb0fb8_42 999999, check_8c2858cb0fb8_42 1000000, check_8c2858cb0fb8_42 5000000, check_8c2858cb0fb8_42 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十三条　违反本条例第十九条第二款规定，港口经营人超越经营许可范围从事港口经营活动的，由所在地港口主管部门责令停止违法经营，没收违法所得，对沿海港口经营人处二万元以上十万元以下罚款，对内河港口经营人处五千元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8c2858cb0fb8_43 := inBand 2000000 10000000
theorem rule_8c2858cb0fb8_43 (fen : Nat) :
    check_8c2858cb0fb8_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8c2858cb0fb8_43 1999999, check_8c2858cb0fb8_43 2000000, check_8c2858cb0fb8_43 10000000, check_8c2858cb0fb8_43 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十五条　违反本条例第二十四条规定，港口经营人不及时发布公告的，由所在地港口主管部门予以警告，对港口经营人可处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8c2858cb0fb8_45 := inBand 200000 1000000
theorem rule_8c2858cb0fb8_45 (fen : Nat) :
    check_8c2858cb0fb8_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8c2858cb0fb8_45 199999, check_8c2858cb0fb8_45 200000, check_8c2858cb0fb8_45 1000000, check_8c2858cb0fb8_45 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十六条　违反本条例第二十五条第二款规定，港口经营人不服从疏港统一调度的，由所在地港口主管部门予以警告；拒不服从的，对港口经营人处五千元以上三万元以下罚款；造成严重后果的，吊销港口经营许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8c2858cb0fb8_46 := inBand 500000 3000000
theorem rule_8c2858cb0fb8_46 (fen : Nat) :
    check_8c2858cb0fb8_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8c2858cb0fb8_46 499999, check_8c2858cb0fb8_46 500000, check_8c2858cb0fb8_46 3000000, check_8c2858cb0fb8_46 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十七条　违反本条例第二十七条规定，港口经营人停业、歇业前未按规定时限报告的，由所在地港口主管部门对港口经营人处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8c2858cb0fb8_47 := inBand 500000 3000000
theorem rule_8c2858cb0fb8_47 (fen : Nat) :
    check_8c2858cb0fb8_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8c2858cb0fb8_47 499999, check_8c2858cb0fb8_47 500000, check_8c2858cb0fb8_47 3000000, check_8c2858cb0fb8_47 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第四十八条　违反本条例第三十六条规定，港口经营人未及时对码头前沿水域进行疏浚的，由所在地港口主管部门责令限期疏浚；逾期不疏浚的，对港口经营人处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8c2858cb0fb8_48 := inBand 500000 5000000
theorem rule_8c2858cb0fb8_48 (fen : Nat) :
    check_8c2858cb0fb8_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8c2858cb0fb8_48 499999, check_8c2858cb0fb8_48 500000, check_8c2858cb0fb8_48 5000000, check_8c2858cb0fb8_48 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第十四条　国家重要湿地的认定，按照国家有关规定执行。
具有下列情形之一的，可以认定为省级重要湿地：
（一）生物多样性丰富，野生湿地高等植物或者野生湿地脊椎动物集中分布的湿地；
（二）有珍贵、濒危物种等国家和省重点保护物种集中分布，或者有仅在该湿地分布的特有物种的湿地；
（三）中华凤头燕鸥、中华秋沙鸭等国家、省重点保护野生动物的重要栖息地、主要繁殖地，鸟类迁徙路线上的主要停歇地、越冬地，或者重要水生生物的产卵场、索饵场、越冬场、洄游通道等重要栖息地的湿地；
（四）钱塘江、东西苕溪、甬江、椒江、瓯江、飞云江、鳌江、大运河等重要江河中具有重要生态功能的区域，或者水源涵养区、水土流失重点预防区、重要饮用水水源地等区域的湿地；
（五）其他具有湿地生态系统典型性、特殊保护意义、重要科学研究价值或者较高历史文化价值的湿地。
任一情形 · 「具有下列情形之一的，可以认定为省级重要湿地：」
-/
def check_bb778b941e24_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bb778b941e24_14 (x1 x2 x3 x4 x5 : Bool) :
    check_bb778b941e24_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bb778b941e24_14, and_assoc]
example : (check_bb778b941e24_14 false false false false false, check_bb778b941e24_14 false false false false true, check_bb778b941e24_14 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第二十五条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自排放湿地蓄水或者修建阻水、排水设施；
（三）擅自填埋自然湿地，擅自采砂、采矿、取土、开采地下水；
（四）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（五）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（六）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_bb778b941e24_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bb778b941e24_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bb778b941e24_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bb778b941e24_25, and_assoc]
example : (check_bb778b941e24_25 false false false false false false, check_bb778b941e24_25 false false false false false true, check_bb778b941e24_25 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第四十六条　本条例自2026年2月2日起施行。
施行日 · 「本条例自2026年2月2日起施行。」
-/
def check_bb778b941e24_46 := reached 20260202
theorem rule_bb778b941e24_46 (d : Nat) (h : check_bb778b941e24_46 d) (later : Nat) (le : d ≤ later) :
    check_bb778b941e24_46 later := reached_later h le
example : ¬ check_bb778b941e24_46 20260201 ∧ check_bb778b941e24_46 20260202 := by
  unfold check_bb778b941e24_46 reached
  decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第十九条　申请从事瓶装燃气经营的单位和个人，应当向市、县燃气主管部门提出申请，并附具符合本条例第十八条第二款规定条件的有关证明材料。
市、县燃气主管部门应当自受理申请之日起五个工作日内审查完毕。五个工作日内不能作出许可决定的，经发证部门负责人批准，可以延长五个工作日，并应当将延长期限的理由告知申请人。予以许可的，向申请人颁发瓶装燃气经营许可证；不予许可的，应当书面通知申请人并说明理由。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_f8c3d578aea2_19 := remaining .workday 5
theorem rule_f8c3d578aea2_19 (used : Nat) :
    (∃ r : Int, check_f8c3d578aea2_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f8c3d578aea2_19 .workday 4, check_f8c3d578aea2_19 .workday 5, check_f8c3d578aea2_19 .workday 6, check_f8c3d578aea2_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第三十一条　建设工程开工前，建设单位或者施工单位应当向燃气经营单位和个人或者城建档案管理机构查明地下燃气设施的有关情况。燃气经营单位和个人或者城建档案管理机构应当在接到查询要求后三日内书面告知地下燃气设施情况。
日数余量 · 「三日内」
-/
def check_f8c3d578aea2_31 := remaining .day 3
theorem rule_f8c3d578aea2_31 (used : Nat) :
    (∃ r : Int, check_f8c3d578aea2_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f8c3d578aea2_31 .day 2, check_f8c3d578aea2_31 .day 3, check_f8c3d578aea2_31 .day 4, check_f8c3d578aea2_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第三十六条　燃气用户应当配合燃气经营单位和个人进行燃气安全检查，按照燃气技术规范要求使用燃气。
燃气用户不得有下列行为：
（一）使用国家明令淘汰的燃气燃烧器具；
（二）使用非法制造、报废、改装的气瓶或者超期限未检验、检验不合格的气瓶；
（三）加热、摔砸、倒卧、曝晒燃气气瓶或者改换气瓶检验标志、漆色；
（四）倾倒燃气残液或者用气瓶相互倒灌；
（五）进行危害室内燃气设施安全的装饰、装修活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户不得有下列行为：」
-/
def check_f8c3d578aea2_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f8c3d578aea2_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f8c3d578aea2_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f8c3d578aea2_36, and_assoc]
example : (check_f8c3d578aea2_36 false false false false false false, check_f8c3d578aea2_36 false false false false false true, check_f8c3d578aea2_36 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十三条　违反本条例第十一条规定，燃气工程建设单位未将竣工验收情况报备案的，由燃气主管部门责令限期改正，可处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f8c3d578aea2_43 := inBand 1000000 10000000
theorem rule_f8c3d578aea2_43 (fen : Nat) :
    check_f8c3d578aea2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f8c3d578aea2_43 999999, check_f8c3d578aea2_43 1000000, check_f8c3d578aea2_43 10000000, check_f8c3d578aea2_43 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十四条　违反本条例第十四条第二款规定，未取得管道燃气经营许可证从事经营活动的，由燃气主管部门责令停止经营，没收违法所得，处二十万元以上五十万元以下罚款。
违反本条例第十八条第一款规定，未取得瓶装燃气经营许可证从事经营活动的，由燃气主管部门责令停止经营，没收违法所得，处五万元以上二十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_f8c3d578aea2_44 := inBand 20000000 50000000
theorem rule_f8c3d578aea2_44 (fen : Nat) :
    check_f8c3d578aea2_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_f8c3d578aea2_44 19999999, check_f8c3d578aea2_44 20000000, check_f8c3d578aea2_44 50000000, check_f8c3d578aea2_44 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十五条　燃气经营单位和个人违反本条例第二十条第二项至第八项、第三十三条规定，或者燃气燃烧器具安装单位和个人违反本条例第二十五条第二款规定擅自移动燃气计量表和表前燃气设施的，由燃气主管部门责令停止违法行为，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f8c3d578aea2_45 := inBand 100000 1000000
theorem rule_f8c3d578aea2_45 (fen : Nat) :
    check_f8c3d578aea2_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f8c3d578aea2_45 99999, check_f8c3d578aea2_45 100000, check_f8c3d578aea2_45 1000000, check_f8c3d578aea2_45 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十六条　燃气经营单位和个人未按照本条例第二十二条第一款规定向燃气用户提供安全用气手册或者建立值班制度的，由燃气主管部门责令限期改正，可处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f8c3d578aea2_46 := inBand 100000 500000
theorem rule_f8c3d578aea2_46 (fen : Nat) :
    check_f8c3d578aea2_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f8c3d578aea2_46 99999, check_f8c3d578aea2_46 100000, check_f8c3d578aea2_46 500000, check_f8c3d578aea2_46 500001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十七条　燃气经营单位和个人未按照本条例第二十三条第二款规定建立燃气质量检测制度，或者未按照本条例第二十八条规定建立实施安全管理责任制、制定燃气事故应急预案的，由燃气主管部门责令限期改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f8c3d578aea2_47 := inBand 100000 1000000
theorem rule_f8c3d578aea2_47 (fen : Nat) :
    check_f8c3d578aea2_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f8c3d578aea2_47 99999, check_f8c3d578aea2_47 100000, check_f8c3d578aea2_47 1000000, check_f8c3d578aea2_47 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十八条　燃气用户有本条例第三十六条第二款规定的禁止行为之一的，由燃气主管部门责令改正，对居民燃气用户可处五十元以上五百元以下罚款，对非居民燃气用户可处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_f8c3d578aea2_48 := inBand 5000 50000
theorem rule_f8c3d578aea2_48 (fen : Nat) :
    check_f8c3d578aea2_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_f8c3d578aea2_48 4999, check_f8c3d578aea2_48 5000, check_f8c3d578aea2_48 50000, check_f8c3d578aea2_48 50001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第四十九条　燃气经营单位和个人违反本条例有关规定，有下列行为之一的，由燃气主管部门吊销其燃气经营许可证，并由县级以上人民政府收回其管道燃气特许经营权：
（一）存在重大安全隐患且在规定的期限内不予整改或者整改后仍不符合规定要求的；
（二）因管理不善，发生重大质量、生产安全事故的；
（三）擅自停业、歇业，严重影响社会公共利益和公共安全的；
（四）法律、法规规定的其他情形。
任一情形 · 「燃气经营单位和个人违反本条例有关规定，有下列行为之一的，由燃气主管部门吊销其燃气经营许可证，并由县级以上人民政府收回其管道燃气特许经营权：」
-/
def check_f8c3d578aea2_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8c3d578aea2_49 (x1 x2 x3 x4 : Bool) :
    check_f8c3d578aea2_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8c3d578aea2_49, and_assoc]
example : (check_f8c3d578aea2_49 false false false false, check_f8c3d578aea2_49 false false false true, check_f8c3d578aea2_49 true false false false) =
    (false, true, true) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第五十条　燃气主管部门和其他有关行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）违反规定权限和程序授予管道燃气经营许可证、瓶装燃气经营许可证的；
（二）发现违法行为或者接到对违法行为的举报后不予依法查处的；
（三）接到重大燃气事故报告后，未按照预案采取应急措施的；
（四）未依法履行安全监督管理职责，导致发生重大安全事故的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「燃气主管部门和其他有关行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_f8c3d578aea2_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f8c3d578aea2_50 (x1 x2 x3 x4 x5 : Bool) :
    check_f8c3d578aea2_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f8c3d578aea2_50, and_assoc]
example : (check_f8c3d578aea2_50 false false false false false, check_f8c3d578aea2_50 false false false false true, check_f8c3d578aea2_50 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文
第四十七条　违反本条例第十七条第三款规定，新建、改建、扩建的农村饮用水工程项目未进行卫生学评价的，由县级以上人民政府卫生主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_798d0aa54709_47 := inBand 500000 3000000
theorem rule_798d0aa54709_47 (fen : Nat) :
    check_798d0aa54709_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_798d0aa54709_47 499999, check_798d0aa54709_47 500000, check_798d0aa54709_47 3000000, check_798d0aa54709_47 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文
第四十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府卫生主管部门责令限期改正；逾期不改正的，按下列规定予以处罚：
（一）未按要求采取有效预防控制措施，致使病媒生物密度超过国家和省规定标准范围的，处一千元以上五千元以下的罚款；
（二）病媒生物预防控制重点场所未设置防范、灭杀设施的，处三千元以上一万元以下的罚款；
（三）从事病媒生物预防控制服务的单位开展病媒生物预防控制，不符合规定技术标准和操作规程的，处二千元以上一万元以下的罚款；
（四）从事病媒生物预防控制服务的单位未按规定办理备案手续的，处二千元的罚款；
（五）从事病媒生物预防控制服务的单位聘用不合格的人员从事病媒生物预防控制作业的，处二千元以上二万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_798d0aa54709_48 := inBand 100000 500000
theorem rule_798d0aa54709_48 (fen : Nat) :
    check_798d0aa54709_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_798d0aa54709_48 99999, check_798d0aa54709_48 100000, check_798d0aa54709_48 500000, check_798d0aa54709_48 500001) =
    (false, true, true, false) := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文
第四十九条　违反本条例第四十条第二款规定，单位卫生未达标的，由县级以上人民政府卫生主管部门责令限期治理；逾期不治理或者经治理仍未达标的，给予警告，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_798d0aa54709_49 := inBand 100000 1000000
theorem rule_798d0aa54709_49 (fen : Nat) :
    check_798d0aa54709_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_798d0aa54709_49 99999, check_798d0aa54709_49 100000, check_798d0aa54709_49 1000000, check_798d0aa54709_49 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第八条　物业管理区域具备下列条件之一的，物业主管部门或者街道办事处、乡镇人民政府应当指导业主成立业主大会筹备组，筹备召开首次业主大会会议，居民委员会应当予以协助：
（一）房屋出售并交付使用的建筑面积达到物业总建筑面积百分之六十以上的；
（二）首套房屋出售并交付使用已满两年，且房屋出售并交付使用的建筑面积达到物业总建筑面积百分之三十以上的。
业主大会筹备组由业主推举的代表和建设单位、居民委员会的代表组成。筹备组成员名单应当自成立之日起三日内在物业管理区域内书面公告。
业主大会筹备组应当于首次业主大会会议召开十五日前将会议时间、地点、议题和议程通知全体业主，并告知所在地物业主管部门、街道办事处、乡镇人民政府、居民委员会，接受告知的单位应当派代表参加会议，并给予必要的指导。
首次业主大会会议的筹备经费由建设单位承担。
日数余量 · 「自成立之日起三日内」
-/
def check_5c9164b4ade8_8 := remaining .day 3
theorem rule_5c9164b4ade8_8 (used : Nat) :
    (∃ r : Int, check_5c9164b4ade8_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5c9164b4ade8_8 .day 2, check_5c9164b4ade8_8 .day 3, check_5c9164b4ade8_8 .day 4, check_5c9164b4ade8_8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第十五条　业主委员会每届任期为三年至五年。
业主委员会任期届满二个月前，应当召开业主大会会议对业主委员会进行换届改选。业主委员会任期届满仍未换届改选的，物业主管部门、街道办事处、乡镇人民政府、居民委员会应当指导业主召开业主大会会议进行换届改选。
业主大会会议选举产生新一届业主委员会的，原业主委员会应当自任期届满之日起十日内将其保管的有关财务凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交新一届业主委员会。
日数余量 · 「自任期届满之日起十日内」
-/
def check_5c9164b4ade8_15 := remaining .day 10
theorem rule_5c9164b4ade8_15 (used : Nat) :
    (∃ r : Int, check_5c9164b4ade8_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5c9164b4ade8_15 .day 9, check_5c9164b4ade8_15 .day 10, check_5c9164b4ade8_15 .day 11, check_5c9164b4ade8_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第二十九条　物业服务合同由业主委员会与业主大会选聘的物业服务人签订，其内容由双方约定，一般包括以下条款：
（一）当事人的名称或者姓名和住所；
（二）物业的基本情况；
（三）物业服务事项和服务质量要求；
（四）物业服务费的标准和收取办法；
（五）专项维修资金的管理和使用；
（六）物业服务用房的管理和使用；
（七）服务期限和服务交接；
（八）违约责任；
（九）解决争议的办法。
物业服务合同的条款应当经业主依法共同决定。物业服务人应当自物业服务合同签订或者变更之日起十五日内，将物业服务合同报物业主管部门备案。
当事人对本条第一款第三项内容进行约定时，一般应当明确物业服务人有关业主人身、财产安全防范方面的义务和责任。
当事人对本条第一款第四项内容的约定，应当符合国家和省物业服务收费管理的规定。
当事人可以参照物业服务合同的示范文本签订合同。
日数余量 · 「自物业服务合同签订或者变更之日起十五日内」
-/
def check_5c9164b4ade8_29 := remaining .day 15
theorem rule_5c9164b4ade8_29 (used : Nat) :
    (∃ r : Int, check_5c9164b4ade8_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5c9164b4ade8_29 .day 14, check_5c9164b4ade8_29 .day 15, check_5c9164b4ade8_29 .day 16, check_5c9164b4ade8_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第四十四条　禁止下列损害公共利益的行为：
（一）违法改变房屋承重结构；
（二）违法搭建建筑物、构筑物；
（三）擅自改建、占用物业共用部位；
（四）损坏或者擅自占用、移装共用设施设备；
（五）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，或者存放、铺设超负荷物品；
（六）超标排放有毒、有害物质；
（七）排放超过规定标准的噪声；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列损害公共利益的行为：」
-/
def check_5c9164b4ade8_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5c9164b4ade8_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5c9164b4ade8_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5c9164b4ade8_44, and_assoc]
example : (check_5c9164b4ade8_44 false false false false false false false false, check_5c9164b4ade8_44 false false false false false false false true, check_5c9164b4ade8_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第五十三条　违反本条例第二十六条规定，建设单位在物业管理区域内不按规定配置物业服务用房或者不按规定支付不足部分相应价款的，由物业主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5c9164b4ade8_53 := inBand 10000000 50000000
theorem rule_5c9164b4ade8_53 (fen : Nat) :
    check_5c9164b4ade8_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5c9164b4ade8_53 9999999, check_5c9164b4ade8_53 10000000, check_5c9164b4ade8_53 50000000, check_5c9164b4ade8_53 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第五十四条　违反本条例第五十一条规定，建设单位或者住宅物业保修责任承接主体不履行或者拖延履行住宅物业保修责任的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处三万元以上二十万元以下罚款。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_5c9164b4ade8_54 := inBand 3000000 20000000
theorem rule_5c9164b4ade8_54 (fen : Nat) :
    check_5c9164b4ade8_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_5c9164b4ade8_54 2999999, check_5c9164b4ade8_54 3000000, check_5c9164b4ade8_54 20000000, check_5c9164b4ade8_54 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第五十七条　违反本条例规定，物业主管部门或者其他有关行政管理部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）挪用专项维修资金的；
（二）对投诉、举报不及时处理或者发现违法行为不依法予以查处的；
（三）不按规定出具业主大会、业主委员会备案证明；
（四）利用职务之便，收受建设单位或者其他人的财物等不正当利益的；
（五）其他玩忽职守、滥用职权、以权谋私的行为。
任一情形 · 「违反本条例规定，物业主管部门或者其他有关行政管理部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5c9164b4ade8_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5c9164b4ade8_57 (x1 x2 x3 x4 x5 : Bool) :
    check_5c9164b4ade8_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5c9164b4ade8_57, and_assoc]
example : (check_5c9164b4ade8_57 false false false false false, check_5c9164b4ade8_57 false false false false true, check_5c9164b4ade8_57 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文
第二十三条　违反本条例第十七条第二项规定的，由县级以上人民政府特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款；情节严重的，吊销检验、检测机构核准证书。
违反本条例第十七条第三项、第四项规定的，由县级以上人民政府特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；情节严重的，注销特种设备使用登记证书，吊销特种设备作业人员证书或者检验、检测人员证书。
违反本条例第十七条第五项、第六项规定的，由县级以上人民政府特种设备安全监督管理部门责令改正，处三万元以上三十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_1b573c856149_23 := inBand 5000000 20000000
theorem rule_1b573c856149_23 (fen : Nat) :
    check_1b573c856149_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1b573c856149_23 4999999, check_1b573c856149_23 5000000, check_1b573c856149_23 20000000, check_1b573c856149_23 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文
第二十四条　违反本条例第十八条规定的，由县级以上人民政府特种设备安全监督管理部门按照下列规定予以处罚：
（一）违法生产、销售简易设备的，责令限期改正，没收违法生产、销售的简易设备，可以并处简易设备货值金额等值以上三倍以下罚款或者二百元以上五千元以下罚款；逾期未改正的，处五千元以上一万元以下罚款；有违法所得的，没收违法所得；
（二）违法使用简易设备的，责令停止使用，限期拆除、销毁；逾期未拆除、销毁的，予以没收，并处二百元以上五千元以下罚款。
简易设备构成特种设备的，依照《中华人民共和国特种设备安全法》的规定处罚。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1b573c856149_24 := inBand 500000 1000000
theorem rule_1b573c856149_24 (fen : Nat) :
    check_1b573c856149_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1b573c856149_24 499999, check_1b573c856149_24 500000, check_1b573c856149_24 1000000, check_1b573c856149_24 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第四十四条　违反本条例第二十七条规定，单位、个人未在指定的地点分类投放生活垃圾的，由生活垃圾管理部门责令改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处五万元以上五十万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_8356279fe0f8_44 := inBand 10000 100000
theorem rule_8356279fe0f8_44 (fen : Nat) :
    check_8356279fe0f8_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_8356279fe0f8_44 9999, check_8356279fe0f8_44 10000, check_8356279fe0f8_44 100000, check_8356279fe0f8_44 100001) =
    (false, true, true, false) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第四十五条　违反本条例第三十一条第一款规定，生活垃圾分类投放管理责任人未履行生活垃圾分类投放管理责任的，由生活垃圾管理部门责令改正，可以处五百元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8356279fe0f8_45 := inBand 50000 500000
theorem rule_8356279fe0f8_45 (fen : Nat) :
    check_8356279fe0f8_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8356279fe0f8_45 49999, check_8356279fe0f8_45 50000, check_8356279fe0f8_45 500000, check_8356279fe0f8_45 500001) =
    (false, true, true, false) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第四十六条　违反本条例第三十三条第一款第一项规定，车辆、船舶未使用符合规定的生活垃圾类别标志、标识的，由生活垃圾管理部门责令改正，处五百元以上三千元以下罚款；使用不符合规定的密闭化车辆、船舶收集、运输生活垃圾的，由生活垃圾管理部门责令改正，处二千元以上二万元以下罚款。
违反本条例第三十三条第一款第二项、第三项规定，生活垃圾收集、运输单位未按照规定的频次和时间将生活垃圾运输至规定的地点，或者将生活垃圾混合收集、运输的，由生活垃圾管理部门责令改正，处五千元以上五万元以下罚款；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_8356279fe0f8_46 := inBand 50000 300000
theorem rule_8356279fe0f8_46 (fen : Nat) :
    check_8356279fe0f8_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_8356279fe0f8_46 49999, check_8356279fe0f8_46 50000, check_8356279fe0f8_46 300000, check_8356279fe0f8_46 300001) =
    (false, true, true, false) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第五十二条　有下列情形之一的，供电企业可以中断供电，对中断供电造成的损失不予补偿：
（一）供电企业执行行政机关、司法机关依法作出的停电指令的；
（二）火灾、水灾等灾害发生后，灾害现场总指挥根据救灾需要，作出截断电力输送、限制用电决定的；
（三）用户窃电的；
（四）有序用电期间，用户未按有序用电要求控制负荷，且经供电企业通知后无正当理由仍不改正的；
（五）用户注入电网的谐波电流超过国家规定标准，或者用户的冲击负荷、非对称负荷对电能质量产生干扰与妨碍，经供电企业通知后仍不改正的；
（六）用户未按县级以上人民政府有关部门、供电企业安全检查时提出的整改意见消除安全隐患，可能严重影响电力安全的；
（七）其他严重影响电力安全，确需中断供电的情形。
供电企业依照前款第一项至第四项规定中断供电后，应当在两个工作日内报告本级电力管理部门；依照前款第五项至第七项规定中断供电的，应当事先报经本级电力管理部门批准。供电企业中断供电前，应当按照国家规定的程序区分不同情形事先通知用户。
工作日数余量 · 「两个工作日内」
-/
def check_db3c70e51283_52 := remaining .workday 2
theorem rule_db3c70e51283_52 (used : Nat) :
    (∃ r : Int, check_db3c70e51283_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_db3c70e51283_52 .workday 1, check_db3c70e51283_52 .workday 2, check_db3c70e51283_52 .workday 3, check_db3c70e51283_52 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第六十六条　在遭遇台风、特大暴雨（雪）、地震、泥石流、冰冻等紧急情况时，对可能危及电力设施安全或者妨碍电力设施建设的林木，电力设施所有人、管理人可以先行修剪、采伐；紧急情况消除后，电力设施所有人、管理人应当及时告知林木所有人或者管理人。采伐林木的，应当按照所在地人民政府规定标准给予补偿。
依照前款规定采伐林木的，电力设施所有人、管理人应当在紧急情况消除后五日内将采伐林木情况报告所在地林业等相关主管部门。
涉及古树名木和其他濒危、稀有植物的，依照有关法律、法规的规定执行。
日数余量 · 「五日内」
-/
def check_db3c70e51283_66 := remaining .day 5
theorem rule_db3c70e51283_66 (used : Nat) :
    (∃ r : Int, check_db3c70e51283_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_db3c70e51283_66 .day 4, check_db3c70e51283_66 .day 5, check_db3c70e51283_66 .day 6, check_db3c70e51283_66 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第七十七条　违反本条例第六十四条第二款规定，电力设施所有人、管理人未按规定设立电力设施安全警示标志的，由电力管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_db3c70e51283_77 := inBand 1000000 5000000
theorem rule_db3c70e51283_77 (fen : Nat) :
    check_db3c70e51283_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_db3c70e51283_77 999999, check_db3c70e51283_77 1000000, check_db3c70e51283_77 5000000, check_db3c70e51283_77 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十三条　违反本条例第十条第四款规定，伪造、变造或者买卖电动自行车行驶证、号牌的，由公安机关交通管理部门处二千元以上二万元以下罚款，收缴伪造、变造或者买卖的电动自行车行驶证、号牌。
违反本条例第十条第五款规定，驾驶无行驶证、号牌的电动自行车上道路行驶的，由公安机关交通管理部门对驾驶人处五十元罚款，扣留车辆；驾驶伪造、变造、冒用行驶证、号牌的电动自行车上道路行驶的，由公安机关交通管理部门对驾驶人处二百元以上五百元以下罚款，扣留车辆，收缴伪造、变造、冒用的行驶证、号牌。当事人提供相应合法证明且电动自行车无改装、拼装、加装情形的，应当及时退还被扣留车辆。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a30362540735_23 := inBand 200000 2000000
theorem rule_a30362540735_23 (fen : Nat) :
    check_a30362540735_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a30362540735_23 199999, check_a30362540735_23 200000, check_a30362540735_23 2000000, check_a30362540735_23 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十五条　违反本条例第十七条第二款、第三款规定，驾驶人或者搭载人未佩戴安全头盔，或者搭载六周岁以下未成年人未使用儿童座椅的，由公安机关交通管理部门处以警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_a30362540735_25 := inBand 2000 5000
theorem rule_a30362540735_25 (fen : Nat) :
    check_a30362540735_25 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_a30362540735_25 1999, check_a30362540735_25 2000, check_a30362540735_25 5000, check_a30362540735_25 5001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十六条　违反本条例第十八条第一款第一项规定，电动自行车销售者、维修者拆除或者改变已登记电动自行车限速装置，导致电动自行车最高时速超过强制性国家标准的，由公安机关交通管理部门责令改正，没收违法所得，并处二万元以上十万元以下罚款。
违反本条例第十八条第一款第二项至第四项规定，电动自行车销售者、维修者改装、拼装、加装已登记电动自行车的，由公安机关交通管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款。
违反本条例第十八条第二款规定，驾驶改装、拼装、加装的电动自行车上道路行驶的，由公安机关交通管理部门收缴拼装车辆，责令恢复限速装置、拆除加装或者改装的装置；驾驶拆除或者改变限速装置导致最高时速超过强制性国家标准的电动自行车的，处三百元以上五百元以下罚款；驾驶有其他改装、拼装、加装情形的电动自行车的，处五十元以上三百元以下罚款。驾驶人拒绝恢复限速装置、拆除加装或者改装装置的，公安机关交通管理部门可以先予扣留车辆，在代为恢复限速装置、拆除加装或者改装装置后及时退还车辆。恢复限速装置的费用由违法行为人承担，加装或者改装的装置予以收缴。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a30362540735_26 := inBand 2000000 10000000
theorem rule_a30362540735_26 (fen : Nat) :
    check_a30362540735_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a30362540735_26 1999999, check_a30362540735_26 2000000, check_a30362540735_26 10000000, check_a30362540735_26 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十七条　违反本条例第十九条第一款规定驾驶备案非标电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处三百元以上五百元以下罚款；拒不改正的，由公安机关交通管理部门没收备案非标电动自行车。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_a30362540735_27 := inBand 30000 50000
theorem rule_a30362540735_27 (fen : Nat) :
    check_a30362540735_27 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_a30362540735_27 29999, check_a30362540735_27 30000, check_a30362540735_27 50000, check_a30362540735_27 50001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十九条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_a30362540735_29 := reached 20200701
theorem rule_a30362540735_29 (d : Nat) (h : check_a30362540735_29 d) (later : Nat) (le : d ≤ later) :
    check_a30362540735_29 later := reached_later h le
example : ¬ check_a30362540735_29 20200630 ∧ check_a30362540735_29 20200701 := by
  unfold check_a30362540735_29 reached
  decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第八条　电子商务平台经营者应当要求申请进入平台销售商品或者提供服务的经营者提交其身份、地址、联系方式、行政许可等真实信息。
申请进入平台销售商品或者提供服务的经营者，应当按照规定，向电子商务平台经营者提交其身份、地址、联系方式、行政许可等信息，并确保所提交信息真实、准确、完整。信息发生变更的，应当在三个工作日内提交变更后的信息，电子商务平台经营者应当在七个工作日内进行核验，完成更新公示。
本条所称身份，依法需要办理市场主体登记的，是指经营者名称和统一社会信用代码信息；依法无需办理市场主体登记的，是指经营者的姓名和身份证件号码信息。
本条所称地址，依法需要办理市场主体登记的，是指经营者营业执照记载的住所或者经营场所；以网络经营场所办理市场主体登记以及依法无需办理市场主体登记的，是指经营者的经常居所。
工作日数余量 · 「三个工作日内」
-/
def check_c1d8ab18291e_8 := remaining .workday 3
theorem rule_c1d8ab18291e_8 (used : Nat) :
    (∃ r : Int, check_c1d8ab18291e_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c1d8ab18291e_8 .workday 2, check_c1d8ab18291e_8 .workday 3, check_c1d8ab18291e_8 .workday 4, check_c1d8ab18291e_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第二十四条　电子商务平台经营者违反本条例第七条第四款、第十二条规定，未对平台内经营者履行信息公示义务提供技术支持，或者对标记为自营的商品、服务未公示实际商品销售者、服务提供者真实信息的，由市场监督管理部门责令限期改正，可以处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c1d8ab18291e_24 := inBand 2000000 10000000
theorem rule_c1d8ab18291e_24 (fen : Nat) :
    check_c1d8ab18291e_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c1d8ab18291e_24 1999999, check_c1d8ab18291e_24 2000000, check_c1d8ab18291e_24 10000000, check_c1d8ab18291e_24 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第二十六条　电子商务经营者违反本条例第十三条规定，未同时提供不针对消费者个人特征的选项或者便捷的拒绝方式的，由市场监督管理部门责令限期改正，没收违法所得，可以并处五万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c1d8ab18291e_26 := inBand 5000000 20000000
theorem rule_c1d8ab18291e_26 (fen : Nat) :
    check_c1d8ab18291e_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c1d8ab18291e_26 4999999, check_c1d8ab18291e_26 5000000, check_c1d8ab18291e_26 20000000, check_c1d8ab18291e_26 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第二十八条　经营者违反本条例第十五条第一项规定，使用与其他电子商务经营者的页面近似的设计，足以引人误认为是他人商品或者与他人存在特定联系的，由市场监督管理部门责令停止违法行为，没收违法商品。违法经营额五万元以上的，可以并处违法经营额五倍以下罚款；没有违法经营额或者违法经营额不足五万元的，可以并处二十五万元以下罚款。
经营者违反本条例第十五条第二项、第三项规定，破坏、妨碍其他电子商务经营者合法提供的网络产品、服务正常运行，或者对其他电子商务经营者合法提供的网络产品、服务恶意实施不兼容或者在接入、运行方面实行不合理差别待遇的，由市场监督管理部门责令停止违法行为，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c1d8ab18291e_28 := inBand 10000000 50000000
theorem rule_c1d8ab18291e_28 (fen : Nat) :
    check_c1d8ab18291e_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c1d8ab18291e_28 9999999, check_c1d8ab18291e_28 10000000, check_c1d8ab18291e_28 50000000, check_c1d8ab18291e_28 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第二十九条　提供网络餐饮服务的电子商务经营者违反本条例第十六条第一款规定，未实时公开食品加工制作现场或者未使用封签对配送的食品予以封口的，由市场监督管理部门责令限期改正；逾期不改正的，可以处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c1d8ab18291e_29 := inBand 20000 50000
theorem rule_c1d8ab18291e_29 (fen : Nat) :
    check_c1d8ab18291e_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c1d8ab18291e_29 19999, check_c1d8ab18291e_29 20000, check_c1d8ab18291e_29 50000, check_c1d8ab18291e_29 50001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第三十条　直播间运营者、直播营销人员违反本条例第十八条第二款规定，对违反法律法规、违背公序良俗或者与所链接的商品、服务不符的内容进行直播的，由市场监督管理部门责令改正，可以处二万元以上十万元以下罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c1d8ab18291e_30 := inBand 2000000 10000000
theorem rule_c1d8ab18291e_30 (fen : Nat) :
    check_c1d8ab18291e_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c1d8ab18291e_30 1999999, check_c1d8ab18291e_30 2000000, check_c1d8ab18291e_30 10000000, check_c1d8ab18291e_30 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第三十一条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_c1d8ab18291e_31 := reached 20220301
theorem rule_c1d8ab18291e_31 (d : Nat) (h : check_c1d8ab18291e_31 d) (later : Nat) (le : d ≤ later) :
    check_c1d8ab18291e_31 later := reached_later h le
example : ¬ check_c1d8ab18291e_31 20220228 ∧ check_c1d8ab18291e_31 20220301 := by
  unfold check_c1d8ab18291e_31 reached
  decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第二十七条　知识产权权利人或者利害关系人可以就专利权、植物新品种权等侵权纠纷，向负有知识产权保护职责的部门申请行政裁决。申请符合条件的，负有知识产权保护职责的部门应当在七日内立案并通知申请人。
知识产权行政裁决案件应当自立案之日起六十日内作出行政裁决；有特殊情况需要延长的，经本部门负责人同意，可以延长三十日。
对基本事实清楚、证据确凿、权利义务关系明确的知识产权行政裁决案件，可以适用简易程序，并自立案之日起三十日内作出行政裁决。
作出行政裁决前，可以根据当事人意愿先行调解；调解不成的，应当及时作出行政裁决。
国家对知识产权行政裁决另有规定的，从其规定。
日数余量 · 「七日内」
-/
def check_d649c9985651_27 := remaining .day 7
theorem rule_d649c9985651_27 (used : Nat) :
    (∃ r : Int, check_d649c9985651_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d649c9985651_27 .day 6, check_d649c9985651_27 .day 7, check_d649c9985651_27 .day 8, check_d649c9985651_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第五十二条　专业市场举办者违反本条例第三十五条规定，有下列情形之一的，由市场监督管理部门责令改正；拒不改正的，处三千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）未与场内经营者通过签订协议等方式明确知识产权保护的权利和义务；
（二）未按照规定要求场内经营者停止知识产权侵权、假冒等违法行为；
（三）未按照规定向所在地负有知识产权保护职责的部门报告。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d649c9985651_52 := inBand 300000 3000000
theorem rule_d649c9985651_52 (fen : Nat) :
    check_d649c9985651_52 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d649c9985651_52 299999, check_d649c9985651_52 300000, check_d649c9985651_52 3000000, check_d649c9985651_52 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第五十三条　展会主办方、承办方违反本条例第三十六条第一款规定的，由市场监督管理部门责令改正；拒不改正的，处三千元以上三万元以下罚款。
展会主办方、承办方违反本条例第三十六条第三款规定的，由市场监督管理部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d649c9985651_53 := inBand 300000 3000000
theorem rule_d649c9985651_53 (fen : Nat) :
    check_d649c9985651_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d649c9985651_53 299999, check_d649c9985651_53 300000, check_d649c9985651_53 3000000, check_d649c9985651_53 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第五十五条　本条例自 2023 年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_d649c9985651_55 := reached 20230101
theorem rule_d649c9985651_55 (d : Nat) (h : check_d649c9985651_55 d) (later : Nat) (le : d ≤ later) :
    check_d649c9985651_55 later := reached_later h le
example : ¬ check_d649c9985651_55 20221231 ∧ check_d649c9985651_55 20230101 := by
  unfold check_d649c9985651_55 reached
  decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十二条　管道企业有下列行为之一的，由县级以上人民政府发展改革（能源）主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分:
（一）未依照本条例规定对管道进行巡护、检测和维修的；
（二）对不符合安全使用条件的管道未及时更新、改造或者停止使用的；
（三）未依照本条例规定设置、修复或者更新有关管道标志或者警示牌的；
（四）未依照本条例规定将管道竣工测量图报送备案的；
（五）未制定本企业管道事故应急预案，或者未将本企业管道事故应急预案报送备案的；
（六）发生管道事故，未采取有效措施消除或者减轻事故危害的；
（七）对停止运行、封存、报废的管道未采取必要的安全防护措施，或者未依照本条例规定报送备案的；
（八）未经评审论证，擅自重新启用已经停止运行、封存的管道的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2076f8be197a_42 := inBand 2000000 10000000
theorem rule_2076f8be197a_42 (fen : Nat) :
    check_2076f8be197a_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2076f8be197a_42 1999999, check_2076f8be197a_42 2000000, check_2076f8be197a_42 10000000, check_2076f8be197a_42 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十四条　违反本条例第二十六条规定，管道企业发现管道存在安全隐患未及时排除或者未按照规定报告的，由负责受理外部安全隐患报告的部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_2076f8be197a_44 := inBand 2000000 10000000
theorem rule_2076f8be197a_44 (fen : Nat) :
    check_2076f8be197a_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2076f8be197a_44 1999999, check_2076f8be197a_44 2000000, check_2076f8be197a_44 10000000, check_2076f8be197a_44 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十五条　违反本条例第二十九条、第三十条规定，未经依法批准，或者未按照批准的施工作业方案进行施工作业的，由县级以上人民政府发展改革（能源）主管部门责令停止违法行为，对违法修建的危害管道安全的建筑物或者其他设施，责令限期拆除；情节较重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2076f8be197a_45 := inBand 1000000 5000000
theorem rule_2076f8be197a_45 (fen : Nat) :
    check_2076f8be197a_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2076f8be197a_45 999999, check_2076f8be197a_45 1000000, check_2076f8be197a_45 5000000, check_2076f8be197a_45 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十六条　违反本条例第三十一条第一项至第四项规定，实施危害管道安全行为的，由县级以上人民政府发展改革（能源）主管部门责令改正；情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2076f8be197a_46 := inBand 20000 100000
theorem rule_2076f8be197a_46 (fen : Nat) :
    check_2076f8be197a_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2076f8be197a_46 19999, check_2076f8be197a_46 20000, check_2076f8be197a_46 100000, check_2076f8be197a_46 100001) =
    (false, true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十七条　违反本条例第三十一条第五项至第九项规定，实施危害管道安全行为的，由县级以上人民政府公安机关责令停止违法行为或者责令改正；对违法修建的建筑物或者其他设施，责令限期拆除，并依照下列规定处以罚款：
（一）有第五项至第八项行为，情节较重的，对单位处一万元以上十万元以下罚款，对个人处二百元以上二千元以下罚款；
（二）有第九项行为，情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2076f8be197a_47 := inBand 1000000 10000000
theorem rule_2076f8be197a_47 (fen : Nat) :
    check_2076f8be197a_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2076f8be197a_47 999999, check_2076f8be197a_47 1000000, check_2076f8be197a_47 10000000, check_2076f8be197a_47 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第四十九条　县级以上人民政府、发展改革（能源）主管部门、公安机关和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分：
（一）发现管道存在安全隐患，未责令管道企业或者相关单位、个人采取措施排除隐患的；
（二）依法应当协调排除或者报请本级人民政府组织排除的管道外部安全隐患，不及时协调排除或者报请本级人民政府组织排除的；
（三）从管道建设和保护工作中谋取非法利益的；
（四）违法实施监督检查和行政处罚的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「县级以上人民政府、发展改革（能源）主管部门、公安机关和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分：」
-/
def check_2076f8be197a_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2076f8be197a_49 (x1 x2 x3 x4 x5 : Bool) :
    check_2076f8be197a_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2076f8be197a_49, and_assoc]
example : (check_2076f8be197a_49 false false false false false, check_2076f8be197a_49 false false false false true, check_2076f8be197a_49 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文
第四十条　地质矿产主管部门及其工作人员，应当秉公办事、忠于职守、文明执法；对徇私舞弊、滥用职权、玩忽职守，有下列行为之一的，由有关部门按管理权限依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）超越法定权限审批发证的；
（二）对不符合法定条件的单位、个人审批发证的；
（三）对符合法定条件的单位和个人不予审批发证的；
（四）违反行政执法程序执法，不文明执法，行政处罚显失公正的；
（五）对违法行为不制止、不查处的；
（六）其他徇私舞弊、滥用职权、玩忽职守的行为。
任一情形 · 「对徇私舞弊、滥用职权、玩忽职守，有下列行为之一的，由有关部门按管理权限依法给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_92bb65534183_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_92bb65534183_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_92bb65534183_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_92bb65534183_40, and_assoc]
example : (check_92bb65534183_40 false false false false false false, check_92bb65534183_40 false false false false false true, check_92bb65534183_40 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文
第五十五条　违反本条例规定，民政等有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法实施养老机构设立许可的；
（二）未依法履行监督检查职责，造成不良后果的；
（三）对接到的投诉、举报，未及时核实处理的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「违反本条例规定，民政等有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_cc537830a43c_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc537830a43c_55 (x1 x2 x3 x4 : Bool) :
    check_cc537830a43c_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc537830a43c_55, and_assoc]
example : (check_cc537830a43c_55 false false false false, check_cc537830a43c_55 false false false true, check_cc537830a43c_55 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
