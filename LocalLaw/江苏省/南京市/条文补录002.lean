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

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第四十八条　违反本条例第十八条第一款规定，建设单位未在新建、改建住宅的阳台（平台）设置污水管道的，由城乡建设行政主管部门责令限期改正；逾期不改正或者造成严重后果的，处以十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_6c0d80ebec7c_48 := inBand 10000000 30000000
theorem rule_6c0d80ebec7c_48 (fen : Nat) :
    check_6c0d80ebec7c_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_6c0d80ebec7c_48 9999999, check_6c0d80ebec7c_48 10000000, check_6c0d80ebec7c_48 30000000, check_6c0d80ebec7c_48 30000001) =
    (false, true, true, false) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第四十九条　违反本条例第二十三条第三款规定，排水户将已取得的排水许可证出租、出借、转让他人的，由排水行政主管部门责令改正；逾期不改正或者造成严重后果的，吊销排水许可证，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6c0d80ebec7c_49 := inBand 500000 2000000
theorem rule_6c0d80ebec7c_49 (fen : Nat) :
    check_6c0d80ebec7c_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6c0d80ebec7c_49 499999, check_6c0d80ebec7c_49 500000, check_6c0d80ebec7c_49 2000000, check_6c0d80ebec7c_49 2000001) =
    (false, true, true, false) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第五十条　违反本条例第二十五条规定，餐饮、汽车清洗、建设工程施工等产生油脂或者泥砂的排水户配建的预处理设施未能正常运行的，由排水行政主管部门责令改正；逾期不改正或者造成严重后果的，责令停业、整治，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6c0d80ebec7c_50 := inBand 1000000 5000000
theorem rule_6c0d80ebec7c_50 (fen : Nat) :
    check_6c0d80ebec7c_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6c0d80ebec7c_50 999999, check_6c0d80ebec7c_50 1000000, check_6c0d80ebec7c_50 5000000, check_6c0d80ebec7c_50 5000001) =
    (false, true, true, false) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第五十一条　违反本条例第三十一条第一款规定，污水处理设施维护运营单位擅自减少污水处理的，由排水行政主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处以十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_6c0d80ebec7c_51 := inBand 10000000 50000000
theorem rule_6c0d80ebec7c_51 (fen : Nat) :
    check_6c0d80ebec7c_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_6c0d80ebec7c_51 9999999, check_6c0d80ebec7c_51 10000000, check_6c0d80ebec7c_51 50000000, check_6c0d80ebec7c_51 50000001) =
    (false, true, true, false) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第五十二条　违反本条例第三十九条第一项至第五项规定，从事危及排水设施安全活动的，由排水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处以十万元以上三十万元以下罚款，对个人处以二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第三十九条第六项规定，覆盖排水河道、擅自填河造地的，由排水行政主管部门责令停止违法行为，限期恢复原状，处以十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第三十九条第七项规定，违法利用排水河道从事养殖、餐饮等经营活动的，由排水行政主管部门责令停止违法行为，采取其他补救措施，可以处警告、一万元以下罚款；情节严重的，可以处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_6c0d80ebec7c_52 := inBand 10000000 30000000
theorem rule_6c0d80ebec7c_52 (fen : Nat) :
    check_6c0d80ebec7c_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_6c0d80ebec7c_52 9999999, check_6c0d80ebec7c_52 10000000, check_6c0d80ebec7c_52 30000000, check_6c0d80ebec7c_52 30000001) =
    (false, true, true, false) := by decide

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文
第二十一条　政府投资建设项目审计中发现被审计单位、相关单位或者有关人员违法、违规行为的，审计机关应当依法处理；对于不属于审计管辖范围的，应当移送有关部门或者司法机关处理。
有关部门应当依法调查处理，并于六十个工作日内将调查处理情况告知审计机关。
工作日数余量 · 「六十个工作日内」
-/
def check_b57331b048d5_21 := remaining .workday 60
theorem rule_b57331b048d5_21 (used : Nat) :
    (∃ r : Int, check_b57331b048d5_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_b57331b048d5_21 .workday 59, check_b57331b048d5_21 .workday 60, check_b57331b048d5_21 .workday 61, check_b57331b048d5_21 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文
第十二条　督学应当符合下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规和国家教育方针、政策，具有相应的专业知识和业务能力；
（三）坚持原则，办事公道，品行端正，廉洁自律；
（四）具有大学本科以上学历，从事教育管理、教学或者教育研究工作十年以上，工作实绩突出；
（五）具有较强的组织协调能力和表达能力；
（六）身体健康，能胜任教育督导工作。
全部条件 · 「督学应当符合下列条件：」
-/
def check_b2eec7f81bf0_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_b2eec7f81bf0_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b2eec7f81bf0_12 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_b2eec7f81bf0_12, and_assoc]
example : (check_b2eec7f81bf0_12 true true true true true true, check_b2eec7f81bf0_12 true true true true true false, check_b2eec7f81bf0_12 false true true true true true) =
    (true, false, false) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第五条　申请从事旅游经营活动的，应当具备下列条件：
（一）有具体的名称；
（二）有明确的经营范围；
（三）有必需的场所、设施、资金；
（四）有考核合格的管理人员、从业人员；
（五）法律、法规规定的其他条件。
全部条件 · 「申请从事旅游经营活动的，应当具备下列条件：」
-/
def check_8467310cf4b0_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8467310cf4b0_5 (x1 x2 x3 x4 x5 : Bool) :
    check_8467310cf4b0_5 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8467310cf4b0_5, and_assoc]
example : (check_8467310cf4b0_5 true true true true true, check_8467310cf4b0_5 true true true true false, check_8467310cf4b0_5 false true true true true) =
    (true, false, false) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第八条　旅行社设立分社或门市部，应当在办理完毕工商登记注册手续之日起三十日内，报市旅游管理部门和分社或门市部所在区、县的旅游管理部门备案。
日数余量 · 「三十日内」
-/
def check_8467310cf4b0_8 := remaining .day 30
theorem rule_8467310cf4b0_8 (used : Nat) :
    (∃ r : Int, check_8467310cf4b0_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8467310cf4b0_8 .day 29, check_8467310cf4b0_8 .day 30, check_8467310cf4b0_8 .day 31, check_8467310cf4b0_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第十三条　旅游经营者应当依法经营、规范服务，不得有下列行为：
（一）不履行与旅游者签定的合同，或者不履行在旅游宣传招徕中的承诺；
（二）不按国家标准、行业标准提供服务或者提供质价不符的服务；
（三）对服务范围、内容、价格、标准等作虚假的宣传；
（四）欺骗、强迫旅游者购买商品或者接受事先没有约定的服务消费；
（五）出售假冒伪劣的商品；
（六）危害旅游者人身安全和财产安全；
（七）法律、法规规定的其他侵害旅游者合法权益的行为。
禁止行为 · 「旅游经营者应当依法经营、规范服务，不得有下列行为：」
-/
def check_8467310cf4b0_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8467310cf4b0_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8467310cf4b0_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8467310cf4b0_13, and_assoc]
example : (check_8467310cf4b0_13 false false false false false false false, check_8467310cf4b0_13 false false false false false false true, check_8467310cf4b0_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第二十八条　旅游管理部门应当建立健全旅游投诉受理制度，设立并公布投诉电话，及时受理旅游者的投诉。
旅游管理部门接到旅游者的投诉，应当在七日内作出是否受理的决定。决定不予受理的，应当书面告知投诉人不予受理的理由；决定受理的，应当于三十日内处理完毕，并书面答复投诉人。
对应当由其他行政管理部门处理的投诉，旅游管理部门应当在五日内移交有关部门，有关部门应当在接到投诉之日起三十日内将处理结果书面答复投诉人，并书面告知旅游管理部门。
日数余量 · 「七日内」
-/
def check_8467310cf4b0_28 := remaining .day 7
theorem rule_8467310cf4b0_28 (used : Nat) :
    (∃ r : Int, check_8467310cf4b0_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8467310cf4b0_28 .day 6, check_8467310cf4b0_28 .day 7, check_8467310cf4b0_28 .day 8, check_8467310cf4b0_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第二十五条　旅游经营者应当依法诚信经营，保障旅游者的合法权益。
旅游经营者不得有下列行为：
（一）以不合理的低价组织旅游活动；
（二）在旅途中擅自变更行程、变更服务项目或者中止服务活动；
（三）向旅游者强迫索取包价旅游合同以外费用；
（四）收取购物场所或者付费旅游项目经营者回扣等不正当利益；
（五）无正当理由不履行法定、合同约定义务；
（六）非法泄露旅游者信息；
（七）不执行政府旅游突发事件应急预案相关措施和要求；
（八）其他违反法律、法规规定的行为。
禁止行为 · 「旅游经营者不得有下列行为：」
-/
def check_f4392cc579cb_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f4392cc579cb_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f4392cc579cb_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f4392cc579cb_25, and_assoc]
example : (check_f4392cc579cb_25 false false false false false false false false, check_f4392cc579cb_25 false false false false false false false true, check_f4392cc579cb_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第五十二条　旅游从业人员在从事旅游经营管理和服务过程中因违反法律、法规或者职业道德，有下列行为之一的，依法给予处理，并按照规定纳入旅游不文明行为记录：
（一）价格欺诈、强迫交易、欺骗诱导旅游者消费；
（二）侮辱、殴打、胁迫、恐吓旅游者；
（三）收取购物场所或者付费旅游项目经营者回扣等不正当利益；
（四）其他违反法律、法规规定的行为。
任一情形 · 「旅游从业人员在从事旅游经营管理和服务过程中因违反法律、法规或者职业道德，有下列行为之一的，依法给予处理，并按照规定纳入旅游不文明行为记录：」
-/
def check_f4392cc579cb_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f4392cc579cb_52 (x1 x2 x3 x4 : Bool) :
    check_f4392cc579cb_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f4392cc579cb_52, and_assoc]
example : (check_f4392cc579cb_52 false false false false, check_f4392cc579cb_52 false false false true, check_f4392cc579cb_52 true false false false) =
    (false, true, true) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第五十三条　旅游者应当遵守社会公共秩序和社会公德，遵守文明旅游行为规范。
旅游者有下列行为之一的，依法给予处理，并按照规定纳入旅游不文明行为记录：
（一）扰乱航空器、车船或者其他公共交通工具秩序；
（二）破坏公共环境卫生、公共设施；
（三）违反旅游地社会风俗、民族生活习惯；
（四）损毁、破坏旅游地文物古迹；
（五）参与赌博、色情、涉毒等活动；
（六）不顾劝阻、警示从事危及自身以及他人人身财产安全的活动；
（七）破坏生态环境，违反野生动植物保护规定；
（八）严重扰乱旅游秩序的其他行为。
任一情形 · 「旅游者有下列行为之一的，依法给予处理，并按照规定纳入旅游不文明行为记录：」
-/
def check_f4392cc579cb_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f4392cc579cb_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f4392cc579cb_53 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f4392cc579cb_53, and_assoc]
example : (check_f4392cc579cb_53 false false false false false false false false, check_f4392cc579cb_53 false false false false false false false true, check_f4392cc579cb_53 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第五十五条　旅行社应当按照国家规定足额交纳旅游服务质量保证金。
有下列情形之一的，可以按照国家规定的程序使用旅游服务质量保证金：
（一）旅游者人身安全遇有危险，实施紧急救助需要垫付费用的；
（二）因旅行社违反旅游合同约定造成旅游者合法权益受到损害，合同约定赔偿金额明确，旅行社拒绝履行协议或者无力赔偿的；
（三）旅行社就侵害旅游者合法权益事项与旅游者达成协议后，拒绝履行协议或者无力赔偿的；
（四）因旅行社破产、解散或者其他原因造成旅游者预交旅游费用损失的；
（五）法律、法规规定的其他情形。
旅行社在旅游服务质量保证金因使用而不足，或者依法减少质量保证金交存数额后，因侵害旅游者合法权益受到行政机关罚款以上处罚的，应当在收到旅游行政主管部门补交质量保证金的通知之日起五个工作日内予以补足。
工作日数余量 · 「五个工作日内」
-/
def check_f4392cc579cb_55 := remaining .workday 5
theorem rule_f4392cc579cb_55 (used : Nat) :
    (∃ r : Int, check_f4392cc579cb_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f4392cc579cb_55 .workday 4, check_f4392cc579cb_55 .workday 5, check_f4392cc579cb_55 .workday 6, check_f4392cc579cb_55 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第五十七条　旅游行政主管部门应当建立旅游投诉举报制度，会同有关部门在主要交通枢纽、旅游景区、宾馆酒店、购物场所等公共场所公布投诉方式，接受旅游者的投诉、举报。
旅游行政主管部门在接到旅游者投诉后，应当及时受理并向旅游者反馈。属于本部门处理的，应当在三十个工作日内作出处理决定，并回复投诉者；属于其他部门处理的，应当在五个工作日内转交有关部门处理，并告知投诉者；其他部门应当在收到投诉后三十个工作日内作出处理决定，并回复投诉者，法律、法规另有规定的从其规定。
工作日数余量 · 「五个工作日内」
-/
def check_f4392cc579cb_57 := remaining .workday 5
theorem rule_f4392cc579cb_57 (used : Nat) :
    (∃ r : Int, check_f4392cc579cb_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f4392cc579cb_57 .workday 4, check_f4392cc579cb_57 .workday 5, check_f4392cc579cb_57 .workday 6, check_f4392cc579cb_57 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第六十一条　高风险旅游项目经营者违反本条例第三十五条第二款规定，未在客运索道、大型游乐设施等安装、使用视频监控系统，未按照要求保存视频图像信息的，由质量技术监督行政主管部门责令限期改正；逾期未改正的，责令停止使用客运索道、大型游乐设施，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f4392cc579cb_61 := inBand 1000000 10000000
theorem rule_f4392cc579cb_61 (fen : Nat) :
    check_f4392cc579cb_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f4392cc579cb_61 999999, check_f4392cc579cb_61 1000000, check_f4392cc579cb_61 10000000, check_f4392cc579cb_61 10000001) =
    (false, true, true, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第十一条　市未成年人保护委员会办公室设立未成年人保护综合服务平台（以下称综合服务平台），设置专用电话并向社会公布，接受和处理有关未成年人权益保护的求助、投诉、建议和咨询。
综合服务平台在接到求助、投诉、建议后，应当在一个工作日内移交有关行政主管部门处理，情况紧急的应当立即移交。有关行政主管部门应当及时处理移交的事项，并在移交后五个工作日内向综合服务平台书面报告处理情况，处理结束后两个工作日内书面报告处理结果。情况紧急的应当及时报告。综合服务平台应当将处理情况和处理结果及时向求助、投诉、建议人反馈，有关行政主管部门和人员应当为其保密。
工作日数余量 · 「一个工作日内」
-/
def check_5e2eff7eb2ce_11 := remaining .workday 1
theorem rule_5e2eff7eb2ce_11 (used : Nat) :
    (∃ r : Int, check_5e2eff7eb2ce_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_5e2eff7eb2ce_11 .workday 0, check_5e2eff7eb2ce_11 .workday 1, check_5e2eff7eb2ce_11 .workday 2, check_5e2eff7eb2ce_11 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第二十六条　学校、教师及相关工作人员不得有下列行为：
（一）罚款、嘲讽、辱骂、体罚或者变相体罚；
（二）随意查看、公布涉及学生隐私的信息；
（三）未经监护人同意，泄露学生个人及家庭信息；
（四）以任何形式公布学生在校分数排名；
（五）强迫或者变相强迫学生参与有偿家教或者捐款捐物、购买商品等活动；
（六）削减或者挤占体育、艺术等非升学考试科目课时用于升学考试科目教学；
（七）法律、法规禁止的其他侵害未成年人权益的行为。
禁止行为 · 「学校、教师及相关工作人员不得有下列行为：」
-/
def check_5e2eff7eb2ce_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5e2eff7eb2ce_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5e2eff7eb2ce_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5e2eff7eb2ce_26, and_assoc]
example : (check_5e2eff7eb2ce_26 false false false false false false false, check_5e2eff7eb2ce_26 false false false false false false true, check_5e2eff7eb2ce_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第五十二条　辖区内家庭有下列情形之一的，区未成年人救助保护机构应当在六个月内，每月安排一次家访：
（一）未成年人的监护人被告诫的；
（二）未成年人安置结束回归家庭的；
（三）监护人资格被撤销后重新恢复的。
任一情形 · 「辖区内家庭有下列情形之一的，区未成年人救助保护机构应当在六个月内，每月安排一次家访：」
-/
def check_5e2eff7eb2ce_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5e2eff7eb2ce_52 (x1 x2 x3 : Bool) :
    check_5e2eff7eb2ce_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5e2eff7eb2ce_52, and_assoc]
example : (check_5e2eff7eb2ce_52 false false false, check_5e2eff7eb2ce_52 false false true, check_5e2eff7eb2ce_52 true false false) =
    (false, true, true) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文
第九条　从事档案业务的中介机构，应当依法设立，并自设立之日起六十日内向当地档案行政管理部门备案，档案行政管理部门应当对其加强监督和指导。
中介机构从事档案业务的人员，应当具备档案基础理论知识和相关专业知识。
日数余量 · 「自设立之日起六十日内」
-/
def check_9e9aaedc9ae2_9 := remaining .day 60
theorem rule_9e9aaedc9ae2_9 (used : Nat) :
    (∃ r : Int, check_9e9aaedc9ae2_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9e9aaedc9ae2_9 .day 59, check_9e9aaedc9ae2_9 .day 60, check_9e9aaedc9ae2_9 .day 61, check_9e9aaedc9ae2_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文
第十一条　重大活动的主办或者承办单位应当在活动结束后三十日内将重大活动档案目录向同级档案行政管理部门报送。
日数余量 · 「三十日内」
-/
def check_9e9aaedc9ae2_11 := remaining .day 30
theorem rule_9e9aaedc9ae2_11 (used : Nat) :
    (∃ r : Int, check_9e9aaedc9ae2_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e9aaedc9ae2_11 .day 29, check_9e9aaedc9ae2_11 .day 30, check_9e9aaedc9ae2_11 .day 31, check_9e9aaedc9ae2_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文
第十三条　新建、改建、扩建的城市地下管线工程档案，应当由工程建设单位或者地下管线专业管理单位按照有关规定准确完整地收集、保管，并于工程竣工验收后三十日内向城市建设档案机构移交。
日数余量 · 「三十日内」
-/
def check_9e9aaedc9ae2_13 := remaining .day 30
theorem rule_9e9aaedc9ae2_13 (used : Nat) :
    (∃ r : Int, check_9e9aaedc9ae2_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e9aaedc9ae2_13 .day 29, check_9e9aaedc9ae2_13 .day 30, check_9e9aaedc9ae2_13 .day 31, check_9e9aaedc9ae2_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文
第二十七条　违反本条例第十条第二款、第十一条　的规定，不进行档案登记或者不按期报送重大活动档案目录的，由市、县（区）档案行政管理部门责令限期改正。逾期不改的，对单位可处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_9e9aaedc9ae2_27 := inBand 100000 1000000
theorem rule_9e9aaedc9ae2_27 (fen : Nat) :
    check_9e9aaedc9ae2_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9e9aaedc9ae2_27 99999, check_9e9aaedc9ae2_27 100000, check_9e9aaedc9ae2_27 1000000, check_9e9aaedc9ae2_27 1000001) =
    (false, true, true, false) := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第十五条　森林防火期内，用火单位因特殊情况需要野外生产性用火的，应当向当地森林消防管理部门办理申请用火手续。申请用火应当具备下列条件：
（一）说明用火的目的、时间、地点和范围；
（二）制定防火、灭火及应急疏散预案；
（三）落实消防措施，明确现场责任人；
（四）配备消防人员和扑火器材等物资；
（五）用火地点风力在三级以下；
（六）开辟防火隔离带。
森林消防管理部门应当在接到申请之日起十五日内决定是否准予用火，并书面通知申请人；不予批准的，应当说明理由。
日数余量 · 「十五日内」
-/
def check_70f6535ed6b5_15 := remaining .day 15
theorem rule_70f6535ed6b5_15 (used : Nat) :
    (∃ r : Int, check_70f6535ed6b5_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_70f6535ed6b5_15 .day 14, check_70f6535ed6b5_15 .day 15, check_70f6535ed6b5_15 .day 16, check_70f6535ed6b5_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第二十五条　森林消防管理部门和其他有关行政管理部门及工作人员不履行或者不正确履行本条例规定的职责，由本级人民政府或者监察机关追究其行政责任。有下列情形之一的，应当责令其改正，可以对直接负责的主管人员和其他责任人员依法给予行政处分：
（一）未履行森林消防检查职责，引发森林火灾或者造成人员伤亡事故的；
（二）迟报、瞒报、谎报森林火灾的；
（三）未及时组织扑救森林火灾的；
（四）拒不执行扑火命令或者不听从火灾现场指挥的；
（五）不及时处理火灾事故，对火灾事故责任人包庇、姑息迁就的；
（六）法律、法规规定的其他违法行为。
任一情形 · 「有下列情形之一的，应当责令其改正，可以对直接负责的主管人员和其他责任人员依法给予行政处分：」
-/
def check_70f6535ed6b5_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_70f6535ed6b5_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_70f6535ed6b5_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_70f6535ed6b5_25, and_assoc]
example : (check_70f6535ed6b5_25 false false false false false false, check_70f6535ed6b5_25 false false false false false true, check_70f6535ed6b5_25 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文
第五十六条　违反本条例第四十九条第一款规定，擅自改变无障碍停车位用途的，由建设行政主管部门责令限期改正；逾期不改正的，按照擅自改变用途的无障碍停车位数量，每个泊位处以二千元以上一万元以下罚款。
违反本条例第四十九条第一款规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用无障碍停车位，影响残疾人使用的，由城市管理行政主管部门责令其立即驶离，并予以口头警告；拒不改正的，依法处以一百元罚款，并可以将该机动车拖移至指定地点停放。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b6dd69a2af10_56 := inBand 200000 1000000
theorem rule_b6dd69a2af10_56 (fen : Nat) :
    check_b6dd69a2af10_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b6dd69a2af10_56 199999, check_b6dd69a2af10_56 200000, check_b6dd69a2af10_56 1000000, check_b6dd69a2af10_56 1000001) =
    (false, true, true, false) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文
第四十五条　违反本条例第二十二条的规定，建设单位未将民用建筑节能措施和使用的节能技术、产品信息公示的，由城乡建设行政主管部门责令改正，并可以处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_4ac63fd6c002_45 := inBand 200000 1000000
theorem rule_4ac63fd6c002_45 (fen : Nat) :
    check_4ac63fd6c002_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4ac63fd6c002_45 199999, check_4ac63fd6c002_45 200000, check_4ac63fd6c002_45 1000000, check_4ac63fd6c002_45 1000001) =
    (false, true, true, false) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文
第四十六条　违反本条例第二十七条第二款的规定，建筑节能检测机构出具虚假检测报告的，由城乡建设行政主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4ac63fd6c002_46 := inBand 5000000 10000000
theorem rule_4ac63fd6c002_46 (fen : Nat) :
    check_4ac63fd6c002_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4ac63fd6c002_46 4999999, check_4ac63fd6c002_46 5000000, check_4ac63fd6c002_46 10000000, check_4ac63fd6c002_46 10000001) =
    (false, true, true, false) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文
第四十七条　违反本条例第三十二条的规定，改建、扩建大型公共建筑，采用集中制冷供热方式未安装用能分项计量装置的，由城乡建设行政主管部门责令限期改正，拒不改正的，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4ac63fd6c002_47 := inBand 1000000 5000000
theorem rule_4ac63fd6c002_47 (fen : Nat) :
    check_4ac63fd6c002_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4ac63fd6c002_47 999999, check_4ac63fd6c002_47 1000000, check_4ac63fd6c002_47 5000000, check_4ac63fd6c002_47 5000001) =
    (false, true, true, false) := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第四十三条　违反本条例第十三条规定，有下列行为之一的，由水行政主管部门或者其依法委托的符合法定条件的组织按照下列规定进行查处：
（一）违反第一款第一项、第五项规定，在水库管理范围内围垦，或者在坝体上植树、垦种的，责令停止违法行为，赔偿损失，采取补救措施，并处一万元以上五万元以下罚款；
（二）违反第一款第二项规定，在水库管理范围内建设宾馆、饭店、酒店、度假村、疗养院或者进行房地产开发的，责令停止违法行为，限期改正，并处二万元以上十万元以下罚款；
（三）违反第一款第三项规定，损毁大坝、涵洞、闸门、电站、渠道等水库建筑物以及水文观测、通信、防汛、输变电、照明、交通等附属设施的，责令停止违法行为，赔偿损失，采取补救措施，可以处一万元以上五万元以下罚款；
（四）违反第一款第四项规定，在坝体上修建码头、渠道，擅自埋设杆（管）线或者影响大坝安全的其他设施的，责令停止违法行为，赔偿损失，采取补救措施，并处一万元以上十万元以下罚款；
（五）违反第一款第五项规定，在坝体上烧烤、露营，不听劝阻的，处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；
（六）违反第一款第六项规定，在大坝顶上行驶超重车辆或者擅自行驶非农用履带机动车的，责令停止违法行为，可以处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；
（七）违反第一款第九项规定，擅自在水库水域内游泳、游玩、垂钓，不听劝阻的，处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任；
（八）违反第二款规定，在水库大坝管理和保护范围内，进行爆破、打井、采砂（包括取土、采石）、采矿、修坟、挖掘等危害大坝安全活动的，责令停止违法行为，赔偿损失，采取补救措施，并处一万元以上五万元以下罚款。
任一情形 · 「违反本条例第十三条规定，有下列行为之一的，由水行政主管部门或者其依法委托的符合法定条件的组织按照下列规定进行查处：」
-/
def check_92795730f937_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_92795730f937_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_92795730f937_43 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_92795730f937_43, and_assoc]
example : (check_92795730f937_43 false false false false false false false false, check_92795730f937_43 false false false false false false false true, check_92795730f937_43 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第四十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_92795730f937_48 := reached 20250301
theorem rule_92795730f937_48 (d : Nat) (h : check_92795730f937_48 d) (later : Nat) (le : d ≤ later) :
    check_92795730f937_48 later := reached_later h le
example : ¬ check_92795730f937_48 20250228 ∧ check_92795730f937_48 20250301 := by
  unfold check_92795730f937_48 reached
  decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第二十三条　汤山温泉资源保护区内禁止下列行为：
（一）擅自勘查、开采、取用温泉资源；
（二）擅自建设温泉设施；
（三）采用破坏性开采方法开采温泉资源；
（四）擅自转让温泉采矿权、取水权；
（五）在以温泉井眼点为中心半径一百米范围内，设置粪池、污水坑、垃圾堆和有毒、有害化学物品仓库；
（六）向废井、废坑、裂隙补给区排放、倾倒有害的污水和其他废弃物；
（七）法律、法规禁止的其他行为。
禁止行为 · 「汤山温泉资源保护区内禁止下列行为：」
-/
def check_4e05b612cca1_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4e05b612cca1_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4e05b612cca1_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4e05b612cca1_23, and_assoc]
example : (check_4e05b612cca1_23 false false false false false false false, check_4e05b612cca1_23 false false false false false false true, check_4e05b612cca1_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第三十八条　违反本条例规定，有下列情形之一的，由管理机构给予处罚：
（一）未向管理机构提交温泉取用年度报告和有关资料的，责令限期改正；拒不改正的，处二千元以上一万元以下罚款；
（二）在温泉井眼点为中心半径一百米范围内，设置粪池、污水坑、垃圾堆和有毒、有害化学物品仓库的，责令停止违法行为，限期改正，处一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由管理机构给予处罚：」
-/
def check_4e05b612cca1_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4e05b612cca1_38 (x1 x2 : Bool) :
    check_4e05b612cca1_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4e05b612cca1_38]
example : (check_4e05b612cca1_38 false false, check_4e05b612cca1_38 false true, check_4e05b612cca1_38 true false) =
    (false, true, true) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第四十条　违反本条例规定，在汤山温泉资源保护区内向废井、废坑、裂隙补给区等区域排放、倾倒有害废物的，由环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上五十万元以下罚款。
违反本条例规定，在前款区域排放、倾倒污水的，由环境保护主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_4e05b612cca1_40 := inBand 10000000 50000000
theorem rule_4e05b612cca1_40 (fen : Nat) :
    check_4e05b612cca1_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4e05b612cca1_40 9999999, check_4e05b612cca1_40 10000000, check_4e05b612cca1_40 50000000, check_4e05b612cca1_40 50000001) =
    (false, true, true, false) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第十条　拟在本市行政区域内居住七日以上的流动人口，应当自到达居住地之日起七日内，持本人身份证件向居住地公安派出所或者受公安机关委托的单位申报居住登记。
流动人口办理居住登记后，居住地址发生变更的，应当自变更之日起七日内到居住地公安派出所或者受公安机关委托的单位办理变更手续。
日数余量 · 「自到达居住地之日起七日内」
-/
def check_7554387f4172_10 := remaining .day 7
theorem rule_7554387f4172_10 (used : Nat) :
    (∃ r : Int, check_7554387f4172_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7554387f4172_10 .day 6, check_7554387f4172_10 .day 7, check_7554387f4172_10 .day 8, check_7554387f4172_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第十五条　房屋出租人、住房租赁企业与流动人口建立租赁关系的，应当自房屋租赁合同订立之日起七日内，将承租人信息报送居住地公安派出所或者受公安机关委托的单位，并告知流动人口申报居住登记或者居住变更登记。房屋租赁合同已经办理房屋租赁备案的，可以不再报送相关信息。
房屋出租人、住房租赁企业与流动人口解除或者终止租赁关系的，应当自解除或者终止之日起七日内，将相关信息报送居住地公安派出所或者受公安机关委托的单位。
物业服务企业应当自知悉服务区域内出租房屋实际居住的流动人口信息后七日内，督促出租人将相关信息报送居住地公安派出所或者受公安机关委托的单位。
日数余量 · 「自房屋租赁合同订立之日起七日内」
-/
def check_7554387f4172_15 := remaining .day 7
theorem rule_7554387f4172_15 (used : Nat) :
    (∃ r : Int, check_7554387f4172_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7554387f4172_15 .day 6, check_7554387f4172_15 .day 7, check_7554387f4172_15 .day 8, check_7554387f4172_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第十七条　房地产经纪机构、职业中介机构应当自居间成功之日起七日内，分别将房屋出租人、承租房屋的流动人口，以及雇主、受雇流动人口相关信息报送机构所在地公安派出所或者受公安机关委托的单位。房屋租赁合同已经办理房屋租赁备案的，房地产经纪机构可以不再报送相关信息。
日数余量 · 「自居间成功之日起七日内」
-/
def check_7554387f4172_17 := remaining .day 7
theorem rule_7554387f4172_17 (used : Nat) :
    (∃ r : Int, check_7554387f4172_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7554387f4172_17 .day 6, check_7554387f4172_17 .day 7, check_7554387f4172_17 .day 8, check_7554387f4172_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第四十条　违反本条例第十条规定，流动人口未申报居住登记或者未办理变更手续的，由公安机关责令限期改正；逾期不改正的，可以处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7554387f4172_40 := inBand 5000 20000
theorem rule_7554387f4172_40 (fen : Nat) :
    check_7554387f4172_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7554387f4172_40 4999, check_7554387f4172_40 5000, check_7554387f4172_40 20000, check_7554387f4172_40 20001) =
    (false, true, true, false) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第四十一条　违反本条例第十五条、第十六条、第十七条规定，房屋出租人、住房租赁企业、用人单位、房地产经纪机构或者职业中介机构未报送相关信息的，由公安机关责令限期改正。逾期不改正的，对个人可以处以二百元以上五百元以下罚款；对单位可以处以一千元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_7554387f4172_41 := inBand 20000 50000
theorem rule_7554387f4172_41 (fen : Nat) :
    check_7554387f4172_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7554387f4172_41 19999, check_7554387f4172_41 20000, check_7554387f4172_41 50000, check_7554387f4172_41 50001) =
    (false, true, true, false) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第六十二条　火灾事故发生后三日内，市、区人民政府或者江北新区管理机构按照有关规定根据火灾事故调查处理需要组织成立调查组，或者授权消防救援机构组织调查组进行调查。
调查组有权向有关单位和个人了解与火灾事故有关的情况，并要求其提供相关文件、资料，有关单位和个人不得拒绝。火灾事故发生单位的负责人和有关人员在事故调查期间应当接受调查组的询问，如实提供有关情况。
火灾事故属于生产安全事故的，调查处理按照有关法律、法规的规定执行。
日数余量 · 「三日内」
-/
def check_46663b52e1c9_62 := remaining .day 3
theorem rule_46663b52e1c9_62 (used : Nat) :
    (∃ r : Int, check_46663b52e1c9_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_46663b52e1c9_62 .day 2, check_46663b52e1c9_62 .day 3, check_46663b52e1c9_62 .day 4, check_46663b52e1c9_62 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第七十条　违反本条例第十七条规定，物业服务企业有下列情形之一的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上二万元以下罚款：
（一）未保持消防车通道、消防车登高操作场地等标线完好有效的；
（二）未制定消防安全制度的；
（三）未定期对共用部位、设施开展防火巡查、检查的；
（四）未制定灭火和应急疏散预案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_46663b52e1c9_70 := inBand 200000 2000000
theorem rule_46663b52e1c9_70 (fen : Nat) :
    check_46663b52e1c9_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_46663b52e1c9_70 199999, check_46663b52e1c9_70 200000, check_46663b52e1c9_70 2000000, check_46663b52e1c9_70 2000001) =
    (false, true, true, false) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第七十一条　违反本条例规定，人员密集场所的视频设备不具有消防安全提示功能或者公共娱乐场所未设立消防安全疏散引导员的，由消防救援机构责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_46663b52e1c9_71 := inBand 50000 500000
theorem rule_46663b52e1c9_71 (fen : Nat) :
    check_46663b52e1c9_71 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_46663b52e1c9_71 49999, check_46663b52e1c9_71 50000, check_46663b52e1c9_71 500000, check_46663b52e1c9_71 500001) =
    (false, true, true, false) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第七十二条　违反本条例第三十九条第三款规定，宾馆、饭店厨房油烟气管道以及大型商业综合体共用油烟气管道未按照规定定期清洗的，由消防救援机构责令限期改正；逾期不改正的，处警告或者五百元以下罚款；造成严重后果的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_46663b52e1c9_72 := inBand 200000 2000000
theorem rule_46663b52e1c9_72 (fen : Nat) :
    check_46663b52e1c9_72 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_46663b52e1c9_72 199999, check_46663b52e1c9_72 200000, check_46663b52e1c9_72 2000000, check_46663b52e1c9_72 2000001) =
    (false, true, true, false) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第七十三条　违反本条例第五十二条第二款规定，设置消防控制室的单位未将消防设施运行状态信息接入城市消防远程监控中心监测系统的或者擅自拆除、停用联网设施和传输网络的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_46663b52e1c9_73 := inBand 100000 500000
theorem rule_46663b52e1c9_73 (fen : Nat) :
    check_46663b52e1c9_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_46663b52e1c9_73 99999, check_46663b52e1c9_73 100000, check_46663b52e1c9_73 500000, check_46663b52e1c9_73 500001) =
    (false, true, true, false) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第七十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_46663b52e1c9_76 := reached 20250501
theorem rule_46663b52e1c9_76 (d : Nat) (h : check_46663b52e1c9_76 d) (later : Nat) (le : d ≤ later) :
    check_46663b52e1c9_76 later := reached_later h le
example : ¬ check_46663b52e1c9_76 20250430 ∧ check_46663b52e1c9_76 20250501 := by
  unfold check_46663b52e1c9_76 reached
  decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文
第二十八条　养殖生产中禁止下列行为：
（一）使用国家禁止使用的药品、其他化合物和生物制剂的；
（二）使用无产品质量标准、无质量检验合格证、无生产许可证和产品批准文号的饲料、饲料添加剂的；
（三）使用过期变质饲料的；
（四）将原料药或者高毒、高残留农药直接用于养殖生产的；
（五）使用药物超过规定剂量，或者不执行休药期有关规定的；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「养殖生产中禁止下列行为：」
-/
def check_1e05d82c6c55_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1e05d82c6c55_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1e05d82c6c55_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1e05d82c6c55_28, and_assoc]
example : (check_1e05d82c6c55_28 false false false false false false, check_1e05d82c6c55_28 false false false false false true, check_1e05d82c6c55_28 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第二十条　建设项目规划选址、选线审批或者核准时，涉及一般湿地的，有关部门应当按照管理权限征求林业主管部门的意见，林业主管部门应当在十个工作日内出具相关意见。
占用名录中的一般湿地，需要提供湿地生态功能影响评价，并制定相应的湿地恢复、重建方案。湿地恢复、重建方案应当包括建设项目名称、范围、期限、保护措施、恢复方式等内容。
工作日数余量 · 「十个工作日内」
-/
def check_917950f65257_20 := remaining .workday 10
theorem rule_917950f65257_20 (used : Nat) :
    (∃ r : Int, check_917950f65257_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_917950f65257_20 .workday 9, check_917950f65257_20 .workday 10, check_917950f65257_20 .workday 11, check_917950f65257_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第四十七条　本条例自2026年2月2日起施行。
施行日 · 「本条例自2026年2月2日起施行。」
-/
def check_917950f65257_47 := reached 20260202
theorem rule_917950f65257_47 (d : Nat) (h : check_917950f65257_47 d) (later : Nat) (le : d ≤ later) :
    check_917950f65257_47 later := reached_later h le
example : ¬ check_917950f65257_47 20260201 ∧ check_917950f65257_47 20260202 := by
  unfold check_917950f65257_47 reached
  decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第十八条　首次向用户供气前，燃气经营者应当对其用气环境和燃气设施进行安全检查。有下列情形之一的，燃气经营者不得供气：
（一）燃气储存或者用气场所不符合安全用气条件的；
（二）燃气燃烧器具及其连接管、气瓶调压器等配件不符合安全用气条件的；
（三）应当安装燃气泄漏安全保护装置而未安装或者已经安装但不能正常工作的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，燃气经营者不得供气：」
-/
def check_13a148e8e314_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13a148e8e314_18 (x1 x2 x3 x4 : Bool) :
    check_13a148e8e314_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13a148e8e314_18, and_assoc]
example : (check_13a148e8e314_18 false false false false, check_13a148e8e314_18 false false false true, check_13a148e8e314_18 true false false false) =
    (false, true, true) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第三十一条　建设工程施工不得影响燃气设施安全。
建设单位在开工前，应当查明施工区域内地下燃气管道设施情况，将项目情况书面告知燃气经营者并提出交底申请。燃气经营者应当接到申请后三个工作日内提供相关资料，其他有关部门和单位应当按照规定及时提供相关资料。燃气经营者提供的地下燃气管道图纸和资料应当准确。
建设单位应当组织施工单位、监理单位、燃气经营者进行四方交底。未进行四方交底的，施工单位不得开工。
工作日数余量 · 「三个工作日内」
-/
def check_13a148e8e314_31 := remaining .workday 3
theorem rule_13a148e8e314_31 (used : Nat) :
    (∃ r : Int, check_13a148e8e314_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_13a148e8e314_31 .workday 2, check_13a148e8e314_31 .workday 3, check_13a148e8e314_31 .workday 4, check_13a148e8e314_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第四十六条　违反本条例规定，燃气经营者有下列行为之一的，由燃气主管部门责令限期改正，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）违反本条例第十七条第二款第二项规定，向经营面积小于五百平方米的餐饮场所供应五十千克规格以上瓶装燃气的；
（二）违反本条例第十七条第二款第四项规定，向地下或者半地下建筑物、高层建筑用户提供瓶装燃气的；
（三）违反本条例第十七条第三款规定，未对瓶装燃气用户用气场所进行随瓶入户安全检查，保留检查记录并按照规定上传的；
（四）违反本条例第十八条规定，首次向用户供气前，未对其用气环境和燃气设施进行安全检查，或者明知用户不符合安全用气条件而为其供气的；
（五）违反本条例第三十一条第二款规定，提供的图纸、资料不准确，导致施工损坏燃气设施并造成严重后果的；
（六）违反本条例第四十三条第二款规定，未按照规定建立信息化管理系统，或者未按照规定汇集数据并及时上传的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_13a148e8e314_46 := inBand 2000000 10000000
theorem rule_13a148e8e314_46 (fen : Nat) :
    check_13a148e8e314_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_13a148e8e314_46 1999999, check_13a148e8e314_46 2000000, check_13a148e8e314_46 10000000, check_13a148e8e314_46 10000001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第四十八条　违反本条例第二十五条第二款，第二十六条第一款第三项、第八项规定，燃气燃烧器具安装维修单位有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，可以处五千元以上三万元以下罚款：
（一）未按照国家有关规定取得相应资质证书的；
（二）未建立燃气燃烧器具安装检验制度的；
（三）未对燃气燃烧器具进行安装检验的，或者检验合格后未出具合格证书的；
（四）出售、购买安装检验合格证书的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_13a148e8e314_48 := inBand 500000 3000000
theorem rule_13a148e8e314_48 (fen : Nat) :
    check_13a148e8e314_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_13a148e8e314_48 499999, check_13a148e8e314_48 500000, check_13a148e8e314_48 3000000, check_13a148e8e314_48 3000001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第四十九条　违反本条例第二十九条规定，在燃气设施保护范围内从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动，未与燃气经营者共同制定燃气设施保护方案，或者未采取相应的安全保护措施的，由燃气主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_13a148e8e314_49 := inBand 5000000 10000000
theorem rule_13a148e8e314_49 (fen : Nat) :
    check_13a148e8e314_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_13a148e8e314_49 4999999, check_13a148e8e314_49 5000000, check_13a148e8e314_49 10000000, check_13a148e8e314_49 10000001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第五十条　违反本条例第三十一条第三款规定，建设工程施工范围内有地下燃气管道等重要燃气设施，建设单位未组织四方交底，或者四方交底前施工单位开工的，由燃气主管部门责令限期改正，可以处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_13a148e8e314_50 := inBand 1000000 10000000
theorem rule_13a148e8e314_50 (fen : Nat) :
    check_13a148e8e314_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_13a148e8e314_50 999999, check_13a148e8e314_50 1000000, check_13a148e8e314_50 10000000, check_13a148e8e314_50 10000001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第五十一条　违反本条例第三十八条第一款规定，燃气经营者对存在重大安全隐患、严重威胁公共安全情形未立即停止供应燃气的，由燃气主管部门责令限期改正；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_13a148e8e314_51 := inBand 2000000 10000000
theorem rule_13a148e8e314_51 (fen : Nat) :
    check_13a148e8e314_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_13a148e8e314_51 1999999, check_13a148e8e314_51 2000000, check_13a148e8e314_51 10000000, check_13a148e8e314_51 10000001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第五十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_13a148e8e314_52 := reached 20240501
theorem rule_13a148e8e314_52 (d : Nat) (h : check_13a148e8e314_52 d) (later : Nat) (le : d ≤ later) :
    check_13a148e8e314_52 later := reached_later h le
example : ¬ check_13a148e8e314_52 20240430 ∧ check_13a148e8e314_52 20240501 := by
  unfold check_13a148e8e314_52 reached
  decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文
第二十四条　景区内禁止下列行为：
（一）刻划、涂写污损景物和设施；
（二）擅自砍伐林木，损毁绿地；
（三）捕猎野生动物，擅自捕鱼、采摘植物；
（四）在划定的垂钓区外垂钓；
（五）倾倒、在岸坡堆放或者焚烧垃圾等废弃物；
（六）乞讨、打卦、测字、算命等；
（七）其他破坏景区资源、设施的行为。
禁止行为 · 「景区内禁止下列行为：」
-/
def check_9cf3b30dee67_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9cf3b30dee67_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9cf3b30dee67_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9cf3b30dee67_24, and_assoc]
example : (check_9cf3b30dee67_24 false false false false false false false, check_9cf3b30dee67_24 false false false false false false true, check_9cf3b30dee67_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文
第三十六条　违反本条例规定，在玄武湖公园有下列行为之一的，由玄武湖管理机构按照下列规定予以处罚：
（一）未经审核新建、改建、扩建建设项目的，责令停止建设、限期拆除，对个人可以处二万元以上五万元以下的罚款，对单位可以处二十万元以上五十万元以下的罚款；
（二）在划定的垂钓区外垂钓或者在玄武湖擅自捕鱼、采摘植物的，予以制止，责令改正；拒不改正的，可以处五十元以上二百元以下的罚款；
（三）非法占用、围圈、填堵玄武湖水体、水面的，责令限期改正，并处以二万元以上十万元以下的罚款；
（四）未经审核挖掘、占用道路、绿地，或者举办大型体育活动、拍摄商业性影视作品的，责令限期改正，可以并处二千元以上二万元以下的罚款；
（五）在指定的区域、地点外从事经营活动的，责令限期改正；逾期不改正的，可以处一百元以上五百元以下的罚款；
（六）车辆擅自进入玄武湖公园的，予以制止，责令改正；拒不改正的，对驾驶人处以五十元以上二百元以下的罚款。
任一情形 · 「违反本条例规定，在玄武湖公园有下列行为之一的，由玄武湖管理机构按照下列规定予以处罚：」
-/
def check_9cf3b30dee67_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9cf3b30dee67_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9cf3b30dee67_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9cf3b30dee67_36, and_assoc]
example : (check_9cf3b30dee67_36 false false false false false false, check_9cf3b30dee67_36 false false false false false true, check_9cf3b30dee67_36 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第四十七条　个人违反本条例第二十七条第一款规定，未按照规定的时间、地点、方式等要求分类投放生活垃圾的，由管理责任人进行劝阻；拒不听从劝阻的，管理责任人应当向城市管理行政主管部门或者镇人民政府、街道办事处报告，由城市管理行政主管部门处以警告或者二百元以下罚款。
依据前款规定应当受到罚款处罚的个人，经教育、劝诫后自觉履行法定义务，并自愿参加生活垃圾分类等社区服务活动的，可以不予处罚。
单位违反本条例第二十七条第一款规定，未在规定的地点分类投放生活垃圾的，由城市管理行政主管部门责令改正；情节严重的，处以五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_ed9d801dc2e4_47 := inBand 5000000 50000000
theorem rule_ed9d801dc2e4_47 (fen : Nat) :
    check_ed9d801dc2e4_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ed9d801dc2e4_47 4999999, check_ed9d801dc2e4_47 5000000, check_ed9d801dc2e4_47 50000000, check_ed9d801dc2e4_47 50000001) =
    (false, true, true, false) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第四十八条　管理责任人违反本条例第三十条规定，有下列行为之一的，由城市管理行政主管部门责令改正；拒不改正的，按照下列规定予以处罚：
（一）未按照生活垃圾分类设施配置规范设置生活垃圾收集容器的，处以一千元以上一万元以下罚款；
（二）混合驳运已分类生活垃圾的，处以一千元以上一万元以下罚款；
（三）将已分类的生活垃圾交由不符合要求的单位或者个人收集、运输的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ed9d801dc2e4_48 := inBand 200000 2000000
theorem rule_ed9d801dc2e4_48 (fen : Nat) :
    check_ed9d801dc2e4_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ed9d801dc2e4_48 199999, check_ed9d801dc2e4_48 200000, check_ed9d801dc2e4_48 2000000, check_ed9d801dc2e4_48 2000001) =
    (false, true, true, false) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第五十条　生活垃圾收集、运输单位违反本条例第三十七条规定，有下列情形之一的，由城市管理行政主管部门处以五千元以上三万元以下罚款：
（一）未设置车载在线监测系统，或者未保持其正常运行的；
（二）未建立台账，或者未将生活垃圾来源、种类、数量、去向、分类质量等信息实时上传至生活垃圾管理信息系统的。
任一情形 · 「生活垃圾收集、运输单位违反本条例第三十七条规定，有下列情形之一的，由城市管理行政主管部门处以五千元以上三万元以下罚款：」
-/
def check_ed9d801dc2e4_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ed9d801dc2e4_50 (x1 x2 : Bool) :
    check_ed9d801dc2e4_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ed9d801dc2e4_50]
example : (check_ed9d801dc2e4_50 false false, check_ed9d801dc2e4_50 false true, check_ed9d801dc2e4_50 true false) =
    (false, true, true) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第五十一条　生活垃圾处置单位违反本条例第三十八条规定，未建立台账，或者未按照规定将信息上传至生活垃圾管理信息系统的，由城市管理行政主管部门处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ed9d801dc2e4_51 := inBand 1000000 3000000
theorem rule_ed9d801dc2e4_51 (fen : Nat) :
    check_ed9d801dc2e4_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ed9d801dc2e4_51 999999, check_ed9d801dc2e4_51 1000000, check_ed9d801dc2e4_51 3000000, check_ed9d801dc2e4_51 3000001) =
    (false, true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第二十条　电梯使用单位应当在电梯投入使用前或者投入使用后三十日内依法办理使用登记，取得使用登记证书。
使用单位发生变更的，自电梯移交十五日内，原使用单位应当依法办理注销手续，并向新使用单位移交完整的电梯安全技术档案，不得故意损毁档案或者以任何理由拒绝移交。新使用单位应当依法办理变更登记，自电梯移交之日起承担使用单位责任。
日数余量 · 「三十日内」
-/
def check_f55a0c3ff2b0_20 := remaining .day 30
theorem rule_f55a0c3ff2b0_20 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f55a0c3ff2b0_20 .day 29, check_f55a0c3ff2b0_20 .day 30, check_f55a0c3ff2b0_20 .day 31, check_f55a0c3ff2b0_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第二十七条　电梯使用单位停用电梯的，应当在电梯出入口设置停用标志，并对停用电梯采取安全措施避免使用。电梯拟停用一年以上的，使用单位应当自停用之日起三十日内依法办理停用手续。
电梯因自然灾害、事故等影响主要安全性能，或者停用一年以上需要恢复使用的，使用单位应当自行检查并向检验机构申请检验。未经检验合格的，不得使用。
日数余量 · 「自停用之日起三十日内」
-/
def check_f55a0c3ff2b0_27 := remaining .day 30
theorem rule_f55a0c3ff2b0_27 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f55a0c3ff2b0_27 .day 29, check_f55a0c3ff2b0_27 .day 30, check_f55a0c3ff2b0_27 .day 31, check_f55a0c3ff2b0_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第二十八条　电梯有下列情形之一的，不得移装：
（一）使用期限超过十五年的；
（二）经检验不合格的；
（三）无法提供产品合格证明文件、安装和维护保养说明、安装监督检验报告、定期检验报告等技术资料的；
（四）法律、法规和安全技术规范规定的其他情形。
任一情形 · 「电梯有下列情形之一的，不得移装：」
-/
def check_f55a0c3ff2b0_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f55a0c3ff2b0_28 (x1 x2 x3 x4 : Bool) :
    check_f55a0c3ff2b0_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f55a0c3ff2b0_28, and_assoc]
example : (check_f55a0c3ff2b0_28 false false false false, check_f55a0c3ff2b0_28 false false false true, check_f55a0c3ff2b0_28 true false false false) =
    (false, true, true) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第二十九条　电梯存在无法消除的严重事故隐患，无改造、修理价值的，应当予以报废。电梯所有权人应当采取必要措施消除电梯的使用功能并在三十日内依法办理报废手续。
日数余量 · 「三十日内」
-/
def check_f55a0c3ff2b0_29 := remaining .day 30
theorem rule_f55a0c3ff2b0_29 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f55a0c3ff2b0_29 .day 29, check_f55a0c3ff2b0_29 .day 30, check_f55a0c3ff2b0_29 .day 31, check_f55a0c3ff2b0_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第三十三条　电梯使用单位应当委托依法取得相应资质的单位开展电梯维护保养服务。
使用单位应当采用书面形式和维护保养单位签订电梯维护保养合同，并于合同签订后十日内，在管理区域内显著位置公示维护保养单位名称、资质、信用等级、二十四小时值班电话、维护保养期限、维护保养电梯所处位置和电梯编号。
维护保养合同有效期届满前，使用单位应当重新签订维护保养合同，避免出现无维护保养单位的情形。
鼓励非公共场所且仅供单一家庭使用的电梯定期进行维护保养，并装设与物业服务企业联通的紧急报警装置。
日数余量 · 「十日内」
-/
def check_f55a0c3ff2b0_33 := remaining .day 10
theorem rule_f55a0c3ff2b0_33 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f55a0c3ff2b0_33 .day 9, check_f55a0c3ff2b0_33 .day 10, check_f55a0c3ff2b0_33 .day 11, check_f55a0c3ff2b0_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第三十四条　电梯维护保养单位在本市从事维护保养业务，应当在本市设置固定经营场所，配备相应的作业人员，在本市首次开展业务前将应急救援基础信息书面告知市市场监管行政主管部门。
维护保养单位应当在签订或者终止维护保养合同后五日内，按照规定向电梯应急处置平台报送相关信息。
日数余量 · 「五日内」
-/
def check_f55a0c3ff2b0_34 := remaining .day 5
theorem rule_f55a0c3ff2b0_34 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f55a0c3ff2b0_34 .day 4, check_f55a0c3ff2b0_34 .day 5, check_f55a0c3ff2b0_34 .day 6, check_f55a0c3ff2b0_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第三十九条　电梯检验、检测机构应当按照法律、法规和安全技术规范要求开展检验、检测工作，客观、及时出具报告，对检验、检测结果和鉴定结论负责。
检验、检测机构应当自收到电梯检验、检测申请之日起十个工作日内安排检验、检测，并自完成后十个工作日内出具检验、检测报告。检验合格的，发放特种设备使用标志。
工作日数余量 · 「自收到电梯检验、检测申请之日起十个工作日内」
-/
def check_f55a0c3ff2b0_39 := remaining .workday 10
theorem rule_f55a0c3ff2b0_39 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f55a0c3ff2b0_39 .workday 9, check_f55a0c3ff2b0_39 .workday 10, check_f55a0c3ff2b0_39 .workday 11, check_f55a0c3ff2b0_39 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第四十一条　电梯使用单位对检验、检测机构的检验、检测结果或者鉴定结论有异议的，可以自收到报告之日起十五个工作日内书面向出具报告的检验、检测机构提出。检验、检测机构应当自收到异议之日起十个工作日内作出书面答复。
使用单位对检验、检测机构的书面答复仍有异议的，可以自收到答复之日起十五个工作日内书面向市市场监管行政主管部门提出。市市场监管行政主管部门应当自收到申请之日起十五个工作日内组织鉴定、确认。
工作日数余量 · 「自收到报告之日起十五个工作日内」
-/
def check_f55a0c3ff2b0_41 := remaining .workday 15
theorem rule_f55a0c3ff2b0_41 (used : Nat) :
    (∃ r : Int, check_f55a0c3ff2b0_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f55a0c3ff2b0_41 .workday 14, check_f55a0c3ff2b0_41 .workday 15, check_f55a0c3ff2b0_41 .workday 16, check_f55a0c3ff2b0_41 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第五十八条　电梯制造单位或者销售单位违反本条例第十七条规定，未履行保修责任的，由市场监管行政主管部门责令限期改正；逾期未改正的，每台电梯处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f55a0c3ff2b0_58 := inBand 1000000 5000000
theorem rule_f55a0c3ff2b0_58 (fen : Nat) :
    check_f55a0c3ff2b0_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f55a0c3ff2b0_58 999999, check_f55a0c3ff2b0_58 1000000, check_f55a0c3ff2b0_58 5000000, check_f55a0c3ff2b0_58 5000001) =
    (false, true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第五十九条　电梯使用单位有下列情形之一的，由市场监管行政主管部门按照下列规定予以处罚：
（一）违反本条例第二十条第二款规定，故意损毁或者拒绝移交电梯安全技术档案的，责令限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
（二）违反本条例第二十一条第四项规定，未在电梯显著位置张贴统一应急救援标识的，责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
（三）违反本条例第二十一条第六项规定，未保持电梯紧急报警装置与救援服务联系通畅的，责令改正，并处以一万元以上五万元以下罚款。
（四）违反本条例第二十一条第十一项规定，电梯发生故障致使乘客被困，未立即协调组织救援的，处以一万元以上五万元以下罚款。
（五）违反本条例第三十三条第一款、第三款规定，委托无相应资质的单位开展维护保养服务，或者在用电梯无维护保养单位的，责令停止使用并限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f55a0c3ff2b0_59 := inBand 1000000 3000000
theorem rule_f55a0c3ff2b0_59 (fen : Nat) :
    check_f55a0c3ff2b0_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f55a0c3ff2b0_59 999999, check_f55a0c3ff2b0_59 1000000, check_f55a0c3ff2b0_59 3000000, check_f55a0c3ff2b0_59 3000001) =
    (false, true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第六十条　乘客违反本条例第三十二条第二款规定，携带电动自行车或者其蓄电池进入乘客电梯，拒不听从劝阻、制止的，由消防救援机构处以二百元以上一千元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_f55a0c3ff2b0_60 := inBand 20000 100000
theorem rule_f55a0c3ff2b0_60 (fen : Nat) :
    check_f55a0c3ff2b0_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_f55a0c3ff2b0_60 19999, check_f55a0c3ff2b0_60 20000, check_f55a0c3ff2b0_60 100000, check_f55a0c3ff2b0_60 100001) =
    (false, true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第六十一条　电梯维护保养单位违反本条例，有下列情形之一的，由市场监管行政主管部门按照下列规定予以处罚：
（一）违反本条例第三十四条第一款规定，在本市从事维护保养业务但未在本市设置固定经营场所并配备相应的作业人员的，责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
（二）违反本条例第三十五条第一项规定，未建立二十四小时值班制度，或者未设立值班电话并保持畅通的，责令改正，并处以一万元以上十万元以下罚款。
（三）违反本条例第三十五条第九项规定，将电梯维护保养业务转包、分包，或者以授权、委托、挂靠等方式变相转包、分包的，责令改正，没收违法所得，并处以五万元以上二十万元以下罚款。
（四）违反本条例第三十六条规定，未履行报告义务的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f55a0c3ff2b0_61 := inBand 1000000 10000000
theorem rule_f55a0c3ff2b0_61 (fen : Nat) :
    check_f55a0c3ff2b0_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f55a0c3ff2b0_61 999999, check_f55a0c3ff2b0_61 1000000, check_f55a0c3ff2b0_61 10000000, check_f55a0c3ff2b0_61 10000001) =
    (false, true, true, false) := by decide

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文
第四十九条　公民、法人和其他组织应当遵守知识产权相关法律、法规，遵守公共秩序，尊重社会公德，不得有下列行为：
（一）不以保护创新为目的的非正常专利申请；
（二）恶意商标注册申请；
（三）违反诚信原则的作品登记申请；
（四）未取得国家规定资质等违反法律法规从事专利、商标代理；
（五）法律、法规规定的其他行为。
禁止行为 · 「公民、法人和其他组织应当遵守知识产权相关法律、法规，遵守公共秩序，尊重社会公德，不得有下列行为：」
-/
def check_719bc0378481_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_719bc0378481_49 (x1 x2 x3 x4 x5 : Bool) :
    check_719bc0378481_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_719bc0378481_49, and_assoc]
example : (check_719bc0378481_49 false false false false false, check_719bc0378481_49 false false false false true, check_719bc0378481_49 true false false false false) =
    (false, true, true) := by decide

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文
第五十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_719bc0378481_54 := reached 20251001
theorem rule_719bc0378481_54 (d : Nat) (h : check_719bc0378481_54 d) (later : Nat) (le : d ≤ later) :
    check_719bc0378481_54 later := reached_later h le
example : ¬ check_719bc0378481_54 20250930 ∧ check_719bc0378481_54 20251001 := by
  unfold check_719bc0378481_54 reached
  decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第五十八条　公共信用信息提供单位发现其提供的信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时报送市公共信用信息管理机构。
社会信用主体认为社会信用信息的归集、采集、存储存在错误、遗漏或者侵犯其商业秘密、个人隐私等合法权益的，可以向市公共信用信息管理机构、公共信用信息提供单位、信用服务机构等提出书面异议申请。
市公共信用信息管理机构应当在收到异议申请之日起一个工作日内作出异议标注，并在十五个工作日内依据有关规定作出处理。对于核查确实有误的，予以更正或者删除，并告知申请人。
工作日数余量 · 「一个工作日内」
-/
def check_515e0fb155dc_58 := remaining .workday 1
theorem rule_515e0fb155dc_58 (used : Nat) :
    (∃ r : Int, check_515e0fb155dc_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_515e0fb155dc_58 .workday 0, check_515e0fb155dc_58 .workday 1, check_515e0fb155dc_58 .workday 2, check_515e0fb155dc_58 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第五十九条　公共信用信息归集后，失信记录被原提供单位撤销，或者据以认定其失信状态的具体行政行为被生效法律文书撤销的，撤销单位应当及时向市公共信用信息管理机构推送变更信息或者书面告知，市公共信用信息管理机构应当在收到变更数据或者书面告知之日起三个工作日内作出相应处理。
工作日数余量 · 「三个工作日内」
-/
def check_515e0fb155dc_59 := remaining .workday 3
theorem rule_515e0fb155dc_59 (used : Nat) :
    (∃ r : Int, check_515e0fb155dc_59 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_515e0fb155dc_59 .workday 2, check_515e0fb155dc_59 .workday 3, check_515e0fb155dc_59 .workday 4, check_515e0fb155dc_59 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第六十一条　社会信用主体向市公共信用信息管理机构申请对其表彰奖励、志愿服务、慈善捐赠、见义勇为等良好信息不作公开的，市公共信用信息管理机构应当在收到申请之日起二个工作日内停止提供对外查询服务，并告知信用信息提供单位。
工作日数余量 · 「二个工作日内」
-/
def check_515e0fb155dc_61 := remaining .workday 2
theorem rule_515e0fb155dc_61 (used : Nat) :
    (∃ r : Int, check_515e0fb155dc_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_515e0fb155dc_61 .workday 1, check_515e0fb155dc_61 .workday 2, check_515e0fb155dc_61 .workday 3, check_515e0fb155dc_61 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文
第七十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_3287e27298cb_74 := reached 20240301
theorem rule_3287e27298cb_74 (d : Nat) (h : check_3287e27298cb_74 d) (later : Nat) (le : d ≤ later) :
    check_3287e27298cb_74 later := reached_later h le
example : ¬ check_3287e27298cb_74 20240229 ∧ check_3287e27298cb_74 20240301 := by
  unfold check_3287e27298cb_74 reached
  decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第四十条　新建、改建、扩建、抢修以及废弃管线的，建设单位和管线产权、管理单位应当分别自竣工测量完成和批准废弃之日起十个工作日内，向管线数字化管理机构报送管线信息，并对管线信息的真实性、准确性负责。
管线数字化管理机构按照普查和竣工测量成果，对管线信息进行动态维护，建设单位和管线产权、管理单位应当予以配合。
工作日数余量 · 「自竣工测量完成和批准废弃之日起十个工作日内」
-/
def check_6713cf1183f8_40 := remaining .workday 10
theorem rule_6713cf1183f8_40 (used : Nat) :
    (∃ r : Int, check_6713cf1183f8_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6713cf1183f8_40 .workday 9, check_6713cf1183f8_40 .workday 10, check_6713cf1183f8_40 .workday 11, check_6713cf1183f8_40 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第五十条　禁止下列危害管线的行为：
（一）侵占管线；
（二）擅自占用、挪移、拆除、损坏管线；
（三）擅自移动、覆盖、涂改、拆除、损坏管线安全警示标志；
（四）堆放、排放、倾倒有毒有害有腐蚀性、易燃易爆等物质，可能危害管线安全的；
（五）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列危害管线的行为：」
-/
def check_6713cf1183f8_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6713cf1183f8_50 (x1 x2 x3 x4 x5 : Bool) :
    check_6713cf1183f8_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6713cf1183f8_50, and_assoc]
example : (check_6713cf1183f8_50 false false false false false, check_6713cf1183f8_50 false false false false true, check_6713cf1183f8_50 true false false false false) =
    (false, true, true) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第五十一条　违反本条例第二十条规定，管线工程未经验线或者验线不合格，建设单位擅自开工的，由规划行政主管部门责令停止建设，限期改正，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_6713cf1183f8_51 := inBand 100000 500000
theorem rule_6713cf1183f8_51 (fen : Nat) :
    check_6713cf1183f8_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6713cf1183f8_51 99999, check_6713cf1183f8_51 100000, check_6713cf1183f8_51 500000, check_6713cf1183f8_51 500001) =
    (false, true, true, false) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第五十二条　违反本条例第四十条第一款规定，建设单位和管线产权、管理单位未按照规定期限向管线数字化管理机构报送管线信息的，由规划行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_6713cf1183f8_52 := inBand 1000000 3000000
theorem rule_6713cf1183f8_52 (fen : Nat) :
    check_6713cf1183f8_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6713cf1183f8_52 999999, check_6713cf1183f8_52 1000000, check_6713cf1183f8_52 3000000, check_6713cf1183f8_52 3000001) =
    (false, true, true, false) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第五十三条　违反本条例第四十一条第一款规定，建设单位未按照规定期限向规划行政主管部门报送管线工程竣工验收资料的，由规划行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6713cf1183f8_53 := inBand 1000000 5000000
theorem rule_6713cf1183f8_53 (fen : Nat) :
    check_6713cf1183f8_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6713cf1183f8_53 999999, check_6713cf1183f8_53 1000000, check_6713cf1183f8_53 5000000, check_6713cf1183f8_53 5000001) =
    (false, true, true, false) := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文
第二十二条　在不可移动红色文化资源的保护范围内，应当保持庄严肃穆、环境整洁，禁止实施下列行为：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）刻划、涂污、破坏、损毁资源本体及其附属设施；
（三）损毁或者擅自移动、拆除红色文化资源保护标识；
（四）设置和红色文化资源主题明显不符的门牌店招、标志标识、广告等；
（五）擅自摆摊设点，进行销售、游艺、表演、乞讨等；
（六）其他有损不可移动红色文化资源环境和氛围、违反公序良俗的行为。
禁止行为 · 「在不可移动红色文化资源的保护范围内，应当保持庄严肃穆、环境整洁，禁止实施下列行为：」
-/
def check_95c5d8b0a110_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95c5d8b0a110_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95c5d8b0a110_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95c5d8b0a110_22, and_assoc]
example : (check_95c5d8b0a110_22 false false false false false false, check_95c5d8b0a110_22 false false false false false true, check_95c5d8b0a110_22 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文
第四十一条　违反本条例规定，有下列行为之一的，由文化和旅游行政主管部门责令改正、恢复原状，并按照下列规定予以处罚：
（一）刻划、涂污红色文化资源本体及其附属设施的，处二百元以上五百元以下罚款；
（二）破坏、损毁红色文化资源本体及其附属设施的，处一万元以上十万元以下罚款；
（三）擅自在红色文化资源保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，处一万元以上十万元以下罚款；
（四）损毁或者擅自移动、拆除红色文化资源标识的，对单位处一千元以上五千元以下罚款，对个人处一百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由文化和旅游行政主管部门责令改正、恢复原状，并按照下列规定予以处罚：」
-/
def check_95c5d8b0a110_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95c5d8b0a110_41 (x1 x2 x3 x4 : Bool) :
    check_95c5d8b0a110_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95c5d8b0a110_41, and_assoc]
example : (check_95c5d8b0a110_41 false false false false, check_95c5d8b0a110_41 false false false true, check_95c5d8b0a110_41 true false false false) =
    (false, true, true) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第二十三条　景区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）擅自采折、采挖花草、树木、药材等植物；
（三）非法猎捕、杀害野生动物；
（四）刻划、污损树木、岩石和文物古迹；
（五）引进可能造成生态环境破坏的外来物种，运输、携带有病虫害或者有污染的动植物及其包装材料进入景区；
（六）侵占、损毁或者擅自移动景区设施；
（七）未经处理直接排放生活污水和超标准排放废水、废气，乱倒垃圾、废渣、废物和其他污染物；
（八）在非吸烟区吸烟或者在非指定区域野外用火、焚烧香蜡纸烛、燃放烟花爆竹，放飞孔明灯；
（九）擅自搭棚、摆摊设点、兜售物品；
（十）擅自围填、堵截自然水系；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「景区内禁止下列行为：」
-/
def check_f727755933b9_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_f727755933b9_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_f727755933b9_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_f727755933b9_23, and_assoc]
example : (check_f727755933b9_23 false false false false false false false false false false false, check_f727755933b9_23 false false false false false false false false false false true, check_f727755933b9_23 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第三十七条　违反本条例规定，有下列情形之一的，由景区管理机构责令改正或者采取其他补救措施，并可处以五十元以上五百元以下罚款：
（一）擅自采折、采挖、采集国家重点保护野生植物以外的植物或者植物标本的；
（二）刻划、污损树木、岩石的；
（三）侵占、损毁或者擅自移动景区森林防火设施以外的设施的；
（四）森林防火期外在非吸烟区吸烟或者在非指定区域野外用火、焚烧香蜡纸烛、燃放烟花爆竹，放飞孔明灯的；
（五）擅自搭棚、摆摊设点、兜售物品的；
（六）经批准进入景区内的车辆不服从管理的。
任一情形 · 「违反本条例规定，有下列情形之一的，由景区管理机构责令改正或者采取其他补救措施，并可处以五十元以上五百元以下罚款：」
-/
def check_f727755933b9_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f727755933b9_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f727755933b9_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f727755933b9_37, and_assoc]
example : (check_f727755933b9_37 false false false false false false, check_f727755933b9_37 false false false false false true, check_f727755933b9_37 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第三十八条　违反本条例规定，有下列情形之一的，由景区管理机构责令改正，并可处以五百元以上五千元以下罚款：
（一）建设项目施工时未制定污染防治方案，或者未在施工现场设置警示标志和安全防护围挡，尚未造成景区景观、环境严重破坏的；
（二）损坏、擅自移动景区界桩或者其他边界标志的；
（三）阻碍景区管理机构实施森林防火工程建设的；
（四）擅自进入重点防火区域，或者在防火重点期内携带火种进入防火区域的；
（五）破坏景区景观、植被和地形地貌，经劝阻拒不改正的；
（六）机动货车、工程车等重型车辆没有达到密闭化运输要求，驶入景区内非公共交通道路区域的。
任一情形 · 「违反本条例规定，有下列情形之一的，由景区管理机构责令改正，并可处以五百元以上五千元以下罚款：」
-/
def check_f727755933b9_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f727755933b9_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f727755933b9_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f727755933b9_38, and_assoc]
example : (check_f727755933b9_38 false false false false false false, check_f727755933b9_38 false false false false false true, check_f727755933b9_38 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第四十一条　本条例自2013年5月1日起施行。
施行日 · 「本条例自2013年5月1日起施行。」
-/
def check_f727755933b9_41 := reached 20130501
theorem rule_f727755933b9_41 (d : Nat) (h : check_f727755933b9_41 d) (later : Nat) (le : d ≤ later) :
    check_f727755933b9_41 later := reached_later h le
example : ¬ check_f727755933b9_41 20130430 ∧ check_f727755933b9_41 20130501 := by
  unfold check_f727755933b9_41 reached
  decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第三十九条　在航道边坡外侧十米以内，以及航标周围二十米以内禁止下列行为：
（一）倾倒或者弃置泥土、砂石、垃圾、废船以及其他废弃物；
（二）种植水生植物、围河养殖、设置固定渔具；
（三）设置堆场等设施；
（四）填河、填滩占用航道；
（五）其他侵占、损坏航道或者航道设施的行为。
禁止行为 · 「在航道边坡外侧十米以内，以及航标周围二十米以内禁止下列行为：」
-/
def check_24d951f38b16_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_24d951f38b16_39 (x1 x2 x3 x4 x5 : Bool) :
    check_24d951f38b16_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_24d951f38b16_39, and_assoc]
example : (check_24d951f38b16_39 false false false false false, check_24d951f38b16_39 false false false false true, check_24d951f38b16_39 true false false false false) =
    (false, true, true) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十四条　违反本条例第二十条规定，擅自建设、设置临河缆线和管道、围堰等设施的，由航道管理机构责令限期改正，可以并处二千元以上五千元以下罚款。擅自建设、设置临河缆线和管道造成碍航的，处以五千元以上一万元以下罚款；造成断航的，处以一万元以上二万元以下罚款。擅自建设、设置围堰等设施造成碍航的，处以二万元以上三万元以下罚款；造成断航的，处以三万元以上五万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_24d951f38b16_44 := inBand 200000 500000
theorem rule_24d951f38b16_44 (fen : Nat) :
    check_24d951f38b16_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_24d951f38b16_44 199999, check_24d951f38b16_44 200000, check_24d951f38b16_44 500000, check_24d951f38b16_44 500001) =
    (false, true, true, false) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十五条　违反本条例第二十七条规定，在航道保护范围内新建永久性建筑物影响航道安全畅通的，由航道管理机构责令限期拆除；逾期不拆除的，处以五万元以上十万元以下罚款。超出批准的范围、期限和要求占用通航水域、驳岸、护坡、航道工程建设用地修建临时性建筑物的，由航道管理机构责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_24d951f38b16_45 := inBand 5000000 10000000
theorem rule_24d951f38b16_45 (fen : Nat) :
    check_24d951f38b16_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_24d951f38b16_45 4999999, check_24d951f38b16_45 5000000, check_24d951f38b16_45 10000000, check_24d951f38b16_45 10000001) =
    (false, true, true, false) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十六条　违反本条例第三十条第一款规定，建设单位未按照要求与主体工程同步建设或者预留过船建筑物的，由航道管理机构责令限期改正；逾期不改正的，处以十万元以上二十万元以下罚款。
违反本条例第三十条第二款规定，建设单位未按照要求设置临时航道和必要的助航设施的，由航道管理机构责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_24d951f38b16_46 := inBand 10000000 20000000
theorem rule_24d951f38b16_46 (fen : Nat) :
    check_24d951f38b16_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_24d951f38b16_46 9999999, check_24d951f38b16_46 10000000, check_24d951f38b16_46 20000000, check_24d951f38b16_46 20000001) =
    (false, true, true, false) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十八条　违反本条例第三十九条第三项、第四项规定，在航道边坡外侧十米以内，以及航标周围二十米以内设置堆场等设施或者填河、填滩占用航道的，由航道管理机构责令限期清除，可以并处一万元以上五万元以下罚款；情节严重的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_24d951f38b16_48 := inBand 1000000 5000000
theorem rule_24d951f38b16_48 (fen : Nat) :
    check_24d951f38b16_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_24d951f38b16_48 999999, check_24d951f38b16_48 1000000, check_24d951f38b16_48 5000000, check_24d951f38b16_48 5000001) =
    (false, true, true, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第二十七条　申领残疾人机动轮椅车牌证，应当同时具备下列条件：
（一）持有《中华人民共和国残疾人证》；
（二）十六周岁以上、下肢残疾且身体其他条件不影响安全驾驶的本市居民。
全部条件 · 「申领残疾人机动轮椅车牌证，应当同时具备下列条件：」
-/
def check_e3b6f3942ad4_27 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_e3b6f3942ad4_27 (x1 x2 : Bool) :
    check_e3b6f3942ad4_27 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_e3b6f3942ad4_27]
example : (check_e3b6f3942ad4_27 true true, check_e3b6f3942ad4_27 true false, check_e3b6f3942ad4_27 false true) =
    (true, false, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第四十四条　禁止下列影响道路通行的行为：
（一）损坏道路及交通设施；
（二）擅自占用道路放置物品或者从事非交通活动；
（三）擅自在道路上设置含有交通指示内容的标识、标牌；
（四）擅自遮挡、涂改交通信号；
（五）在道路上使用滑板、轮滑和平衡车等滑行工具。
禁止行为 · 「禁止下列影响道路通行的行为：」
-/
def check_e3b6f3942ad4_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3b6f3942ad4_44 (x1 x2 x3 x4 x5 : Bool) :
    check_e3b6f3942ad4_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3b6f3942ad4_44, and_assoc]
example : (check_e3b6f3942ad4_44 false false false false false, check_e3b6f3942ad4_44 false false false false true, check_e3b6f3942ad4_44 true false false false false) =
    (false, true, true) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第四十八条　仅造成轻微财产损失的道路交通事故应当快速处理，但有下列情形之一的，当事人在确保安全的情况下，应当保护现场，报警并等候处理：
（一）驾驶人无有效机动车驾驶证或者驾驶的机动车与驾驶证载明的准驾车型不符的；
（二）驾驶人有饮酒、服用国家管制的精神药品或者麻醉药品嫌疑的；
（三）车辆严重超员或者超载的；
（四）车辆未悬挂号牌或者使用伪造、变造号牌的；
（五）车辆碰撞护栏、建筑物或者其他公共设施的；
（六）当事人不能自行移动车辆的；
（七）一方当事人擅自离开现场的；
（八）其他不能适用快速处理方式的道路交通事故。
任一情形 · 「仅造成轻微财产损失的道路交通事故应当快速处理，但有下列情形之一的，当事人在确保安全的情况下，应当保护现场，报警并等候处理：」
-/
def check_e3b6f3942ad4_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e3b6f3942ad4_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e3b6f3942ad4_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e3b6f3942ad4_48, and_assoc]
example : (check_e3b6f3942ad4_48 false false false false false false false false, check_e3b6f3942ad4_48 false false false false false false false true, check_e3b6f3942ad4_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第七十条　违反本条例第二十条规定，以支付报酬等形式让他人替代记分的，由公安机关交通管理部门处以五百元以上二千元以下罚款；以营利为目的替代他人记分的，由公安机关交通管理部门处以一千元以上五千元以下罚款，可以并处暂扣一个月以上三个月以下机动车驾驶证；以营利为目的介绍替代记分的，由公安机关交通管理部门处以二千元以上二万元以下罚款。以营利为目的替代他人记分或者介绍替代记分有违法所得的，没收违法所得。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e3b6f3942ad4_70 := inBand 50000 200000
theorem rule_e3b6f3942ad4_70 (fen : Nat) :
    check_e3b6f3942ad4_70 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e3b6f3942ad4_70 49999, check_e3b6f3942ad4_70 50000, check_e3b6f3942ad4_70 200000, check_e3b6f3942ad4_70 200001) =
    (false, true, true, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第七十一条　违反本条例第二十八条第三款规定，网约车平台公司向未取得合法资质的驾驶人或者车辆派单的，由市交通运输行政主管部门责令改正，对每次违法行为处以五千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
违反本条例第二十八条第四款规定，网约车平台公司未将相关信息接入市交通运输行政主管部门监管平台的，由市交通运输行政主管部门责令改正，并处以三万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e3b6f3942ad4_71 := inBand 500000 1000000
theorem rule_e3b6f3942ad4_71 (fen : Nat) :
    check_e3b6f3942ad4_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e3b6f3942ad4_71 499999, check_e3b6f3942ad4_71 500000, check_e3b6f3942ad4_71 1000000, check_e3b6f3942ad4_71 1000001) =
    (false, true, true, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第七十三条　有下列行为的，按照以下规定处罚：
（一）违反本条例第三十二条第二款规定，在道路上擅自设置或者封闭车辆出入口、通道的，由公安机关交通管理部门责令限期改正，可以处以一千元罚款；
（二）违反本条例第三十二条第三款规定，未按照规定施工的，由道路主管部门责令限期改正，可以依法给予罚款处罚；影响道路交通安全活动的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通；
（三）违反本条例第三十三条规定，未按照规定设置横跨城市道路的物体的，由公安机关交通管理部门责令限期改正，可以处以一千元以上二千元以下罚款。
拒不改正或者未按照规定改正的，由公安机关交通管理部门依法排除妨碍后恢复交通，所需费用由违法行为人承担。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_e3b6f3942ad4_73 := inBand 100000 200000
theorem rule_e3b6f3942ad4_73 (fen : Nat) :
    check_e3b6f3942ad4_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_e3b6f3942ad4_73 99999, check_e3b6f3942ad4_73 100000, check_e3b6f3942ad4_73 200000, check_e3b6f3942ad4_73 200001) =
    (false, true, true, false) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文
第三十条　医疗机构应当在捐献完成后三个工作日内，将有关器官移植信息向市卫生计生行政主管部门、市红十字会报告。
市红十字会应当建立捐献人专门档案，完整记录捐献人登记信息、完成捐献的相关情况，并定期向市卫生计生行政主管部门通报。
工作日数余量 · 「三个工作日内」
-/
def check_54df3155a453_30 := remaining .workday 3
theorem rule_54df3155a453_30 (used : Nat) :
    (∃ r : Int, check_54df3155a453_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_54df3155a453_30 .workday 2, check_54df3155a453_30 .workday 3, check_54df3155a453_30 .workday 4, check_54df3155a453_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文
第三十四条　违反本条例规定，接受单位有下列情形之一的，由市卫生计生行政主管部门给予警告并责令改正：
（一）未妥善保存捐献人遗体的；
（二）利用遗体前未举行尊重遗体的仪式的；
（三）对遗体利用完毕处理不当的；
（四）未建立遗体利用档案并备案的。
任一情形 · 「违反本条例规定，接受单位有下列情形之一的，由市卫生计生行政主管部门给予警告并责令改正：」
-/
def check_54df3155a453_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_54df3155a453_34 (x1 x2 x3 x4 : Bool) :
    check_54df3155a453_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_54df3155a453_34, and_assoc]
example : (check_54df3155a453_34 false false false false, check_54df3155a453_34 false false false true, check_54df3155a453_34 true false false false) =
    (false, true, true) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第四十六条　邮政企业、快递企业应当向社会公布服务监督电话号码，设置监督信箱、电子邮箱，接受社会和用户对其服务工作和服务质量的监督和投诉，并在接到用户投诉后七日内予以答复。
用户对处理结果不满意，或者未在规定时限内收到邮政企业、快递企业答复的，可以向市邮政管理部门申诉。市邮政管理部门应当及时依法处理，自接到申诉之日起三十日内向用户作出答复。
邮政企业、快递企业应当配合市邮政管理部门处理申诉，自收到转办申诉之日起十五日内向邮政管理部门答复处理结果。
日数余量 · 「七日内」
-/
def check_263f170233a2_46 := remaining .day 7
theorem rule_263f170233a2_46 (used : Nat) :
    (∃ r : Int, check_263f170233a2_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_263f170233a2_46 .day 6, check_263f170233a2_46 .day 7, check_263f170233a2_46 .day 8, check_263f170233a2_46 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第四十七条　违反本条例第十二条第二款规定，任何单位或者个人设置快件服务用房或者智能快件箱等自助服务设备，未经业主委员会同意的，由住房保障和房产行政主管部门责令限期改正，给予警告，并对个人处以一千元以上一万元以下罚款，对单位处以五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_263f170233a2_47 := inBand 100000 1000000
theorem rule_263f170233a2_47 (fen : Nat) :
    check_263f170233a2_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_263f170233a2_47 99999, check_263f170233a2_47 100000, check_263f170233a2_47 1000000, check_263f170233a2_47 1000001) =
    (false, true, true, false) := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文
第十三条　长江岸线保护区内禁止下列行为：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的项目，或者从事其他可能污染饮用水水体的活动；
（二）在自然保护区核心区内建设生产设施，或者从事未经批准的其他活动；
（三）在水产种质资源保护区核心区内围垦、建设排污口或者从事其他损害水产种质资源及其生存环境的活动；
（四）实施破坏湿地及其生态功能的行为；
（五）法律、法规禁止的其他行为。
禁止行为 · 「长江岸线保护区内禁止下列行为：」
-/
def check_44474dc3f795_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44474dc3f795_13 (x1 x2 x3 x4 x5 : Bool) :
    check_44474dc3f795_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44474dc3f795_13, and_assoc]
example : (check_44474dc3f795_13 false false false false false, check_44474dc3f795_13 false false false false true, check_44474dc3f795_13 true false false false false) =
    (false, true, true) := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文
第十八条　长江岸线控制利用区内禁止下列行为：
（一）建设可能影响防洪安全、河势稳定、设施安全、岸坡稳定或者加重水土流失的项目；
（二）建设可能对生态敏感区或者饮用水水源地有明显不利影响的危险化学品码头、排污口、电厂排水口等项目；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的项目，或者改建增加排污量的项目；
（四）在自然保护区实验区内建设污染环境、破坏资源的生产设施，或者建设污染物排放超过国家和地方规定排放标准的其他项目；
（五）在水产种质资源保护区实验区内围垦、建设排污口；
（六）法律、法规禁止的其他行为。
禁止行为 · 「长江岸线控制利用区内禁止下列行为：」
-/
def check_44474dc3f795_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_44474dc3f795_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_44474dc3f795_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_44474dc3f795_18, and_assoc]
example : (check_44474dc3f795_18 false false false false false false, check_44474dc3f795_18 false false false false false true, check_44474dc3f795_18 true false false false false false) =
    (false, true, true) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第三十五条　长江桥梁隧道及其结构边线外侧或者隔离栅外侧四米范围内禁止下列行为：
（一）损坏长江桥梁隧道；
（二）损坏、擅自移动、涂改长江桥梁隧道附属设施；
（三）铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（四）抛洒滴漏、污染路面或者车载货物触地行驶；
（五）在桥下系缆、驳船；
（六）摆摊设点、堆放物品、乱扔杂物；
（七）擅自张贴标语、悬挂物品；
（八）攀坐或者翻越栏杆；
（九）擅自设置标志标识；
（十）擅自设置户外广告；
（十一）其他影响长江桥梁隧道畅通、危及长江桥梁隧道安全的行为。
禁止行为 · 「长江桥梁隧道及其结构边线外侧或者隔离栅外侧四米范围内禁止下列行为：」
-/
def check_0bd80b8b2bd0_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0bd80b8b2bd0_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0bd80b8b2bd0_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0bd80b8b2bd0_35, and_assoc]
example : (check_0bd80b8b2bd0_35 false false false false false false false false false false false, check_0bd80b8b2bd0_35 false false false false false false false false false false true, check_0bd80b8b2bd0_35 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第三十六条　长江桥梁隧道安全保护区内，禁止下列行为：
（一）存放易燃易爆、剧毒、放射性等危险物品；
（二）擅自从事采石、采矿、挖掘、取土、爆破等可能危及长江桥梁隧道安全的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「长江桥梁隧道安全保护区内，禁止下列行为：」
-/
def check_0bd80b8b2bd0_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0bd80b8b2bd0_36 (x1 x2 x3 : Bool) :
    check_0bd80b8b2bd0_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0bd80b8b2bd0_36, and_assoc]
example : (check_0bd80b8b2bd0_36 false false false, check_0bd80b8b2bd0_36 false false true, check_0bd80b8b2bd0_36 true false false) =
    (false, true, true) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十一条　违反本条例第十六条第二款规定，建设单位对试运营期内发生质量问题的工程，未按照要求整改的，由市交通运输行政主管部门处以十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0bd80b8b2bd0_51 := inBand 10000000 20000000
theorem rule_0bd80b8b2bd0_51 (fen : Nat) :
    check_0bd80b8b2bd0_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0bd80b8b2bd0_51 9999999, check_0bd80b8b2bd0_51 10000000, check_0bd80b8b2bd0_51 20000000, check_0bd80b8b2bd0_51 20000001) =
    (false, true, true, false) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十二条　违反本条例第十六条第三款规定，建设单位未按规定完成长江桥梁隧道养护手册和档案资料移交的，由市交通运输行政主管部门责令限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0bd80b8b2bd0_52 := inBand 1000000 10000000
theorem rule_0bd80b8b2bd0_52 (fen : Nat) :
    check_0bd80b8b2bd0_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0bd80b8b2bd0_52 999999, check_0bd80b8b2bd0_52 1000000, check_0bd80b8b2bd0_52 10000000, check_0bd80b8b2bd0_52 10000001) =
    (false, true, true, false) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十三条　违反本条例第十九条第一项至第七项规定，运营管理单位未履行职责的，由市交通运输行政主管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0bd80b8b2bd0_53 := inBand 1000000 5000000
theorem rule_0bd80b8b2bd0_53 (fen : Nat) :
    check_0bd80b8b2bd0_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0bd80b8b2bd0_53 999999, check_0bd80b8b2bd0_53 1000000, check_0bd80b8b2bd0_53 5000000, check_0bd80b8b2bd0_53 5000001) =
    (false, true, true, false) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十五条　有下列行为之一，由市交通运输行政主管部门责令限期改正，可以处以五千元以上三万元以下罚款：
（一）违反本条例第十一条规定，毁坏或者擅自占用、挪动标桩、界桩，危及长江桥梁隧道安全的；
（二）违反本条例第三十五条第一项、第二项、第三项、第五项、第七项、第八项规定的行为的。
任一情形 · 「有下列行为之一，由市交通运输行政主管部门责令限期改正，可以处以五千元以上三万元以下罚款：」
-/
def check_0bd80b8b2bd0_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0bd80b8b2bd0_55 (x1 x2 : Bool) :
    check_0bd80b8b2bd0_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0bd80b8b2bd0_55]
example : (check_0bd80b8b2bd0_55 false false, check_0bd80b8b2bd0_55 false true, check_0bd80b8b2bd0_55 true false) =
    (false, true, true) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十六条　违反本条例第三十五条第四项、第六项规定，造成长江桥梁隧道路面损坏、污染或者影响通行的，由市交通运输行政主管部门责令停止违法行为，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0bd80b8b2bd0_56 := inBand 100000 500000
theorem rule_0bd80b8b2bd0_56 (fen : Nat) :
    check_0bd80b8b2bd0_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0bd80b8b2bd0_56 99999, check_0bd80b8b2bd0_56 100000, check_0bd80b8b2bd0_56 500000, check_0bd80b8b2bd0_56 500001) =
    (false, true, true, false) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十七条　违反本条例第三十五条第九项规定，擅自设置标志标识的，由市交通运输行政主管部门责令限期拆除，可以处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_0bd80b8b2bd0_57 := inBand 1000000 2000000
theorem rule_0bd80b8b2bd0_57 (fen : Nat) :
    check_0bd80b8b2bd0_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_0bd80b8b2bd0_57 999999, check_0bd80b8b2bd0_57 1000000, check_0bd80b8b2bd0_57 2000000, check_0bd80b8b2bd0_57 2000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第二十八条　急救人员应当在保证交通安全前提下尽快到达急救现场，按照院前医疗急救操作规范立即对患者进行现场救治。在到达急救现场之前，急救人员应当及时了解患者病情，指导患者自救或者指导其他在场人员采取适当救护措施。
患者家属或者现场其他人员应当协助配合急救人员的工作。急救人员不得因费用问题拒绝或者延误院前医疗急救服务。
需要送至医疗机构救治的，急救人员应当按照就近、就急、满足专业需要、兼顾患者或者其家属意愿的原则，及时将患者送往医疗机构。
患者有下列情形之一的，由急救人员决定送往相关医疗机构进行救治：
（一）病情危急，有生命危险的；
（二）疑似突发传染病的；
（三）存在严重精神障碍的；
（四）法律、法规规定的其他情形。
任一情形 · 「患者有下列情形之一的，由急救人员决定送往相关医疗机构进行救治：」
-/
def check_fffddb5d76b9_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fffddb5d76b9_28 (x1 x2 x3 x4 : Bool) :
    check_fffddb5d76b9_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fffddb5d76b9_28, and_assoc]
example : (check_fffddb5d76b9_28 false false false false, check_fffddb5d76b9_28 false false false true, check_fffddb5d76b9_28 true false false false) =
    (false, true, true) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第三十九条　违反本条例规定，市急救中心、急救网络医院有下列情形之一的，由卫生健康行政主管部门责令限期改正，处以五千元以上二万元以下罚款；直接造成人身损害严重后果的，处以二万元以上五万元以下罚款：
（一）急救网络医院拒不承担院前医疗急救任务，或者不服从市急救中心指挥调度的；
（二）未按照规定实行二十四小时值班制度的；
（三）未在规定时间内派出救护车的；
（四）违反院前医疗急救转运原则转运患者的；
（五）未按照规定登记、保管或者上报院前医疗急救资料的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_fffddb5d76b9_39 := inBand 500000 2000000
theorem rule_fffddb5d76b9_39 (fen : Nat) :
    check_fffddb5d76b9_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fffddb5d76b9_39 499999, check_fffddb5d76b9_39 500000, check_fffddb5d76b9_39 2000000, check_fffddb5d76b9_39 2000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十条　违反本条例第十三条第四款规定，冒用市急救中心、急救网络医院、急救站（点）名义开展院前医疗急救活动的，由卫生健康行政主管部门责令改正，处以一万元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fffddb5d76b9_40 := inBand 1000000 3000000
theorem rule_fffddb5d76b9_40 (fen : Nat) :
    check_fffddb5d76b9_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fffddb5d76b9_40 999999, check_fffddb5d76b9_40 1000000, check_fffddb5d76b9_40 3000000, check_fffddb5d76b9_40 3000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十三条　违反本条例第二十三条规定，市急救中心无正当理由拒绝或者拖延受理呼救的，由市卫生健康行政主管部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fffddb5d76b9_43 := inBand 1000000 3000000
theorem rule_fffddb5d76b9_43 (fen : Nat) :
    check_fffddb5d76b9_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fffddb5d76b9_43 999999, check_fffddb5d76b9_43 1000000, check_fffddb5d76b9_43 3000000, check_fffddb5d76b9_43 3000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十四条　违反本条例第二十六条第四款规定，动用救护车开展非院前医疗急救活动的，由卫生健康行政主管部门责令改正，处以一千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。动用救护车开展非院前医疗急救活动所产生的费用，由相关责任人承担。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_fffddb5d76b9_44 := inBand 100000 1000000
theorem rule_fffddb5d76b9_44 (fen : Nat) :
    check_fffddb5d76b9_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fffddb5d76b9_44 99999, check_fffddb5d76b9_44 100000, check_fffddb5d76b9_44 1000000, check_fffddb5d76b9_44 1000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十五条　违反本条例第二十七条第一款规定，市急救中心、急救网络医院未按照规定配备急救人员的，由卫生健康行政主管部门责令改正，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fffddb5d76b9_45 := inBand 200000 1000000
theorem rule_fffddb5d76b9_45 (fen : Nat) :
    check_fffddb5d76b9_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fffddb5d76b9_45 199999, check_fffddb5d76b9_45 200000, check_fffddb5d76b9_45 1000000, check_fffddb5d76b9_45 1000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十六条　违反本条例第三十条第二款规定，医疗机构拒绝、拖延、推诿患者交接，或者占用车载急救设施、设备的，由卫生健康行政主管部门予以警告，并处一万元以上五万元以下罚款；造成严重后果的，处以五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fffddb5d76b9_46 := inBand 1000000 5000000
theorem rule_fffddb5d76b9_46 (fen : Nat) :
    check_fffddb5d76b9_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fffddb5d76b9_46 999999, check_fffddb5d76b9_46 1000000, check_fffddb5d76b9_46 5000000, check_fffddb5d76b9_46 5000001) =
    (false, true, true, false) := by decide

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文
第四十一条　违反本条例第二十一条规定，有下列行为之一的，由陵园管理机构及时劝阻；不听劝阻的，给予批评教育，责令改正；拒不改正的，给予警告或者处二十元以上五十元以下罚款：
（一）在倒影池、雨花湖、忠魂池垂钓、游泳、嬉戏的；
（二）携带兽类宠物的；
（三）使用滑板、轮滑鞋、平衡车的。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_3cadbf8f573a_41 := inBand 2000 5000
theorem rule_3cadbf8f573a_41 (fen : Nat) :
    check_3cadbf8f573a_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_3cadbf8f573a_41 1999, check_3cadbf8f573a_41 2000, check_3cadbf8f573a_41 5000, check_3cadbf8f573a_41 5001) =
    (false, true, true, false) := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文
第二十二条　文化行政主管部门应当组织保护单位建设代表性项目传承基地，并为社会参与建设传承基地提供服务。
传承基地应当符合下列条件：
（一）有适度规模的传承活动场所，用于教学、展示、宣传等活动的基本设施、设备齐全；
（二）项目资料收集全面，档案保存管理规范；
（三）代表性传承人培养后继人才富有成效，或者有多支开展活动的传承、学习团队；
（四）定期开展传承教学、宣传展示、交流研讨等活动，有较大的社会影响。
全部条件 · 「传承基地应当符合下列条件：」
-/
def check_d17ffa001aa2_22 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_d17ffa001aa2_22 (x1 x2 x3 x4 : Bool) :
    check_d17ffa001aa2_22 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_d17ffa001aa2_22, and_assoc]
example : (check_d17ffa001aa2_22 true true true true, check_d17ffa001aa2_22 true true true false, check_d17ffa001aa2_22 false true true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement
