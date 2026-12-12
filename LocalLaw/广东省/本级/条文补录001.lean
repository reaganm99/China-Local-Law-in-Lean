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

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文
第五十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_c761efce7b55_58 := reached 20240301
theorem rule_c761efce7b55_58 (d : Nat) (h : check_c761efce7b55_58 d) (later : Nat) (le : d ≤ later) :
    check_c761efce7b55_58 later := reached_later h le
example : ¬ check_c761efce7b55_58 20240229 ∧ check_c761efce7b55_58 20240301 := by
  unfold check_c761efce7b55_58 reached
  decide

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文
第二十条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_7fc7232fd51f_20 := reached 20201001
theorem rule_7fc7232fd51f_20 (d : Nat) (h : check_7fc7232fd51f_20 d) (later : Nat) (le : d ≤ later) :
    check_7fc7232fd51f_20 later := reached_later h le
example : ¬ check_7fc7232fd51f_20 20200930 ∧ check_7fc7232fd51f_20 20201001 := by
  unfold check_7fc7232fd51f_20 reached
  decide

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第三十四条　用人单位、施教机构违反本条例第二十七条规定，对个人专业技术档案和继续教育证书的记载不真实的，其记载内容无效，由人力资源和社会保障主管部门予以警告；情节严重的，处一万元以上三万元以下罚款。
任何单位和个人违反本条例第二十八条第二款规定，伪造、变造、出租、出借、转让继续教育证书的，由人力资源和社会保障主管部门没收或者注销证书，对违法借用、租用和受让继续教育证书的人员予以批评教育；属伪造、变造继续教育证书的，由公安机关或者司法机关依法追究法律责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b2edb1bc5388_34 := inBand 1000000 3000000
theorem rule_b2edb1bc5388_34 (fen : Nat) :
    check_b2edb1bc5388_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b2edb1bc5388_34 999999, check_b2edb1bc5388_34 1000000, check_b2edb1bc5388_34 3000000, check_b2edb1bc5388_34 3000001) =
    (false, true, true, false) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第二十七条　请求专利行政部门处理专利侵权纠纷的，应当符合下列条件：
（一）提交专利侵权纠纷处理请求书、证据，以及身份证明、营业执照等资料；
（二）请求人是专利权人或者利害关系人；
（三）有明确的被请求人；
（四）有明确的请求事项和事实、理由；
（五）当事人之间无仲裁约定且未向人民法院起诉；
（六）属于该专利行政部门管辖范围和受理事项范围。
全部条件 · 「请求专利行政部门处理专利侵权纠纷的，应当符合下列条件：」
-/
def check_507b1c70ffe5_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_507b1c70ffe5_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_507b1c70ffe5_27 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_507b1c70ffe5_27, and_assoc]
example : (check_507b1c70ffe5_27 true true true true true true, check_507b1c70ffe5_27 true true true true true false, check_507b1c70ffe5_27 false true true true true true) =
    (true, false, false) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第三十五条　专利行政部门处理专利侵权纠纷时，认定侵权行为成立的，责令侵权人立即停止制造、使用、销售、许诺销售、进口等侵权行为，责令销毁侵权产品或者使用侵权方法直接获得的产品，销毁制造侵权产品或者使用侵权方法的专用零部件、工具、模具、设备等物品。
当事人不服的，可以自收到处理决定之日起十五日内依法向人民法院起诉；侵权人期满不起诉又不停止侵权行为的，专利行政部门可以申请人民法院强制执行。
日数余量 · 「自收到处理决定之日起十五日内」
-/
def check_507b1c70ffe5_35 := remaining .day 15
theorem rule_507b1c70ffe5_35 (used : Nat) :
    (∃ r : Int, check_507b1c70ffe5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_507b1c70ffe5_35 .day 14, check_507b1c70ffe5_35 .day 15, check_507b1c70ffe5_35 .day 16, check_507b1c70ffe5_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第三十七条　专利权人及利害关系人应当依法行使其权利，不得有下列行为：
（一）以现有技术或者现有设计申请专利并获得专利授权后，向专利行政部门提出专利侵权的处理请求；
（二）强制专利实施被许可人购买其他专利使用权；
（三）强制专利实施被许可人只能将基于专利权人专利作出的改进专利卖回给专利权人；
（四）禁止专利实施被许可人对该专利的有效性提出异议。
禁止行为 · 「专利权人及利害关系人应当依法行使其权利，不得有下列行为：」
-/
def check_507b1c70ffe5_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_507b1c70ffe5_37 (x1 x2 x3 x4 : Bool) :
    check_507b1c70ffe5_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_507b1c70ffe5_37, and_assoc]
example : (check_507b1c70ffe5_37 false false false false, check_507b1c70ffe5_37 false false false true, check_507b1c70ffe5_37 true false false false) =
    (false, true, true) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第五十条　认定专利侵权的行政处理决定、民事判决或者仲裁裁决生效后，侵权人再次侵犯同一专利权，扰乱市场秩序的，由专利行政部门按照本条例第三十五条第一款的规定处理，没收违法所得，并可处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处一万元以上五万元以下的罚款；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_507b1c70ffe5_50 := inBand 1000000 5000000
theorem rule_507b1c70ffe5_50 (fen : Nat) :
    check_507b1c70ffe5_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_507b1c70ffe5_50 999999, check_507b1c70ffe5_50 1000000, check_507b1c70ffe5_50 5000000, check_507b1c70ffe5_50 5000001) =
    (false, true, true, false) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第五十一条　违反本条例第三十七条规定的，由专利行政部门给予警告，责令改正，可以处一万元以上五万元以下的罚款；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_507b1c70ffe5_51 := inBand 1000000 5000000
theorem rule_507b1c70ffe5_51 (fen : Nat) :
    check_507b1c70ffe5_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_507b1c70ffe5_51 999999, check_507b1c70ffe5_51 1000000, check_507b1c70ffe5_51 5000000, check_507b1c70ffe5_51 5000001) =
    (false, true, true, false) := by decide

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文
第二十七条　违反本条例第二十三条规定，未经同意新建、改建、扩建排污口的，由县级以上人民政府水行政主管部门或者流域管理机构依据职权责令限期拆除，并处二万元以上十万元以下罚款；逾期不拆除的，依法申请人民法院强制执行，处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_7ddfa9096da2_27 := inBand 2000000 10000000
theorem rule_7ddfa9096da2_27 (fen : Nat) :
    check_7ddfa9096da2_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7ddfa9096da2_27 1999999, check_7ddfa9096da2_27 2000000, check_7ddfa9096da2_27 10000000, check_7ddfa9096da2_27 10000001) =
    (false, true, true, false) := by decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文
第五十五条　[违反本条例第十一条第二款规定，中医诊所超出备案范围开展医疗活]{.mark}动的，由所在地县级人民政府中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，责令停止执业活动。
中医诊所被责令停止执业活动的，其直接负责的主管人员自处罚决定作出之日起五年内不得在医疗机构内从事管理工作。医疗机构聘用上述不得从事管理工作的人员从事管理工作的，由原发证部门吊销执业许可证或者由原备案部门责令停止执业活动。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a5727a6fbf98_55 := inBand 1000000 3000000
theorem rule_a5727a6fbf98_55 (fen : Nat) :
    check_a5727a6fbf98_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a5727a6fbf98_55 999999, check_a5727a6fbf98_55 1000000, check_a5727a6fbf98_55 3000000, check_a5727a6fbf98_55 3000001) =
    (false, true, true, false) := by decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文
第五十八条　违反本条例第四十二条规定，广播、电视、报刊、互联网等媒体变相发布中医医疗广告、中药药品广告的，由县级以上人民政府市场监督管理部门责令改正，对广告发布者处五万元以上十万元以下的罚款。市场监督管理部门给予处罚的，应当通报新闻出版、广播电视主管部门以及其他有关部门；新闻出版、广播电视主管部门以及其他有关部门应当依法对负有责任的主管人员和直接责任人员给予处分；情节严重的，可以暂停媒体的广告发布业务。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a5727a6fbf98_58 := inBand 5000000 10000000
theorem rule_a5727a6fbf98_58 (fen : Nat) :
    check_a5727a6fbf98_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a5727a6fbf98_58 4999999, check_a5727a6fbf98_58 5000000, check_a5727a6fbf98_58 10000000, check_a5727a6fbf98_58 10000001) =
    (false, true, true, false) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第二十条　承担监督检验任务的检验机构应按技术监督管理部门下达的有效文件或委托书规定的期限上报检验结果。下达监督检验任务的技术监督管理部门应在接到检验结果之日起七日内将结果通知被检者。
被检者对检验结果有异议的，可在接到检验结果通知书之日起十五日内向下达监督检验任务的技术监督管理部门或其上一级技术监督管理部门申请复验。经复验证实原检验结果有误的，应即改正并免收复验的检验费；原检验结果正确的，应予维持并由申请复验者承担复验的检验费。
日数余量 · 「七日内」
-/
def check_8eac5d407c67_20 := remaining .day 7
theorem rule_8eac5d407c67_20 (used : Nat) :
    (∃ r : Int, check_8eac5d407c67_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8eac5d407c67_20 .day 6, check_8eac5d407c67_20 .day 7, check_8eac5d407c67_20 .day 8, check_8eac5d407c67_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第二十五条　行政执法人员对实施封存或扣押的产品，应在十五日内作出鉴定结论。因办案需要延长封存或扣押期限的，应在期满前向上一级技术监督管理部门申请批准，并通知被封存或扣押产品的单位。延长期限一般不得超过三十日。因案情复杂需再延长期限的，应报省人民政府技术监督管理部门审批。
日数余量 · 「十五日内」
-/
def check_8eac5d407c67_25 := remaining .day 15
theorem rule_8eac5d407c67_25 (used : Nat) :
    (∃ r : Int, check_8eac5d407c67_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8eac5d407c67_25 .day 14, check_8eac5d407c67_25 .day 15, check_8eac5d407c67_25 .day 16, check_8eac5d407c67_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第二十七条　用户、消费者就产品质量问题向产品的生产者、销售者查询时，生产者、销售者应在接到来信、来访之日起十五日内答复；用户、消费者因产品质量问题受到损害时，有权要求销售者或生产者按规定负责修理、更换、退货或者赔偿损失，交涉无效的，可向有关部门或用户、消费者组织申诉，或者依法向质量仲裁机构申请仲裁，也可以直接向人民法院起诉。
日数余量 · 「十五日内」
-/
def check_8eac5d407c67_27 := remaining .day 15
theorem rule_8eac5d407c67_27 (used : Nat) :
    (∃ r : Int, check_8eac5d407c67_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8eac5d407c67_27 .day 14, check_8eac5d407c67_27 .day 15, check_8eac5d407c67_27 .day 16, check_8eac5d407c67_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文
第五十六条　本规则自2023年5月1日起施行。
施行日 · 「本规则自2023年5月1日起施行。」
-/
def check_b244498400a5_56 := reached 20230501
theorem rule_b244498400a5_56 (d : Nat) (h : check_b244498400a5_56 d) (later : Nat) (le : d ≤ later) :
    check_b244498400a5_56 later := reached_later h le
example : ¬ check_b244498400a5_56 20230430 ∧ check_b244498400a5_56 20230501 := by
  unfold check_b244498400a5_56 reached
  decide

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文
第三十七条　本条例自2017年12月1日起施行。
施行日 · 「本条例自2017年12月1日起施行。」
-/
def check_ee848b5b04cf_37 := reached 20171201
theorem rule_ee848b5b04cf_37 (d : Nat) (h : check_ee848b5b04cf_37 d) (later : Nat) (le : d ≤ later) :
    check_ee848b5b04cf_37 later := reached_later h le
example : ¬ check_ee848b5b04cf_37 20171130 ∧ check_ee848b5b04cf_37 20171201 := by
  unfold check_ee848b5b04cf_37 reached
  decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第十九条　职工方或者企业书面提出集体协商要求的，对方应当在收到集体协商要求书面材料时在送达回执上签收，并于三十日内给予书面答复，对应协商要求内容逐一作出回应，并就有关事项进行协商。集体协商要求书面材料应当包含协商时间、地点、内容等，并对其主张说明理由。
日数余量 · 「三十日内」
-/
def check_bc12a371715c_19 := remaining .day 30
theorem rule_bc12a371715c_19 (used : Nat) :
    (∃ r : Int, check_bc12a371715c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bc12a371715c_19 .day 29, check_bc12a371715c_19 .day 30, check_bc12a371715c_19 .day 31, check_bc12a371715c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十二条　开展集体协商，职工方与企业应当采用平和、理性的方式，维护企业正常的生产经营秩序，不得有下列行为：
（一）拒绝或者无正当理由故意拖延集体协商；
（二）威胁或者利诱对方协商代表；
（三）以暴力、胁迫或者其他非法手段扰乱、破坏集体协商秩序；
（四）限制有关人员人身自由，或者进行侮辱、恐吓、暴力伤害；
（五）其他可能激化矛盾的行为。
禁止行为 · 「开展集体协商，职工方与企业应当采用平和、理性的方式，维护企业正常的生产经营秩序，不得有下列行为：」
-/
def check_bc12a371715c_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc12a371715c_22 (x1 x2 x3 x4 x5 : Bool) :
    check_bc12a371715c_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc12a371715c_22, and_assoc]
example : (check_bc12a371715c_22 false false false false false, check_bc12a371715c_22 false false false false true, check_bc12a371715c_22 true false false false false) =
    (false, true, true) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十三条　开展集体协商，企业不得有下列行为：
（一）限制、干扰工会履行职权或者职工方产生协商代表，对职工方协商代表打击报复；
（二）拒绝提供集体协商所必需的材料或者提供虚假材料；
（三）拒绝执行集体协商调解协议。
禁止行为 · 「开展集体协商，企业不得有下列行为：」
-/
def check_bc12a371715c_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bc12a371715c_23 (x1 x2 x3 : Bool) :
    check_bc12a371715c_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bc12a371715c_23, and_assoc]
example : (check_bc12a371715c_23 false false false, check_bc12a371715c_23 false false true, check_bc12a371715c_23 true false false) =
    (false, true, true) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十四条　开展集体协商，职工不得有下列行为：
（一）违反劳动合同约定，不完成劳动任务；
（二）违反劳动纪律，或者以各种方式迫使企业其他员工离开工作岗位；
（三）堵塞、阻碍或者封锁企业的出入通道和交通要道，阻止人员、物资等进出，破坏企业设备、工具或者破坏企业正常生产经营秩序和公共秩序。
禁止行为 · 「开展集体协商，职工不得有下列行为：」
-/
def check_bc12a371715c_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bc12a371715c_24 (x1 x2 x3 : Bool) :
    check_bc12a371715c_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bc12a371715c_24, and_assoc]
example : (check_bc12a371715c_24 false false false, check_bc12a371715c_24 false false true, check_bc12a371715c_24 true false false) =
    (false, true, true) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十六条　集体合同草案应当由工会或者职工方协商代表提交职工代表大会或者全体职工讨论。职工代表大会或者全体职工讨论集体合同草案，应当有三分之二以上职工代表或者职工出席，且经全体职工代表半数或者全体职工半数以上同意，集体合同草案方获通过。集体合同草案讨论通过后，由集体协商双方首席协商代表签字盖章后成立，并由企业自订立集体合同之日起七日内送当地人力资源社会保障行政部门备案。
集体合同草案未获通过的，职工方协商代表应当就未通过事项听取和收集职工的意见，与企业协商代表进行补充协商后，再次提交讨论通过。
日数余量 · 「自订立集体合同之日起七日内」
-/
def check_bc12a371715c_26 := remaining .day 7
theorem rule_bc12a371715c_26 (used : Nat) :
    (∃ r : Int, check_bc12a371715c_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bc12a371715c_26 .day 6, check_bc12a371715c_26 .day 7, check_bc12a371715c_26 .day 8, check_bc12a371715c_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第二十条　禁止下列危害电力线路设施的行为：
（一）在变电设施及其辅助设施周围或者架空电力线路导线两侧各三百米的区域内施放风筝、气球、孔明灯等空中飘浮物体或者进行未经依法批准的飞行、滑翔活动；
（二）擅自攀登架空电力线路的杆、塔等设施，或者在其杆、塔上架设线路、张贴广告、悬挂广告牌及其他物品；
（三）损坏、擅自占用地下电力电缆通道或者其他电力辅助线路通道铺设管线；
（四）在海洋、江河、湖泊、水库等水底电缆保护区内抛锚、拖锚、炸鱼、挖沙；
（五）在三十五千伏及以下架空电力线路的杆、塔、拉线基础外缘（以下称线路的基础外延）向外延伸五米的区域内或者在一百一十千伏、二百二十千伏线路的基础外延向外延伸十米的区域内，或者在五百千伏及以上线路的基础外延向外延伸十二米的区域内，取土、堆土、打桩、钻探、开挖或者倾倒酸、碱、盐等有害化学物品；
（六）法律、法规规定的其他危害电力线路设施行为。
禁止行为 · 「禁止下列危害电力线路设施的行为：」
-/
def check_ee428110763c_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee428110763c_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee428110763c_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee428110763c_20, and_assoc]
example : (check_ee428110763c_20 false false false false false false, check_ee428110763c_20 false false false false false true, check_ee428110763c_20 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第三十条　供电企业不得有下列行为：
（一）无正当理由拒绝供电、拖延供电、中断供电，或者采取歧视性技术措施间接拒绝供电、拖延供电；
（二）向用户分摊应当由供电企业承担的相关费用；
（三）违法增设供电条件或者变相增加用户负担；
（四）对用户受电工程和供电设施迁移工程指定或者变相指定设计单位、施工单位、试验单位或者设备材料供应单位；
（五）违反国家和省的规定泄露、提供用户的身份信息、用电地址、电话号码、银行账户和用电量等信息；
（六）其他损害用户合法权益的行为。
禁止行为 · 「供电企业不得有下列行为：」
-/
def check_ee428110763c_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee428110763c_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee428110763c_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee428110763c_30, and_assoc]
example : (check_ee428110763c_30 false false false false false false, check_ee428110763c_30 false false false false false true, check_ee428110763c_30 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第四十条　县级以上人民政府应当建立电力应急预警机制，制定电力应急预案，组织开展宣传普及和必要的应急演练活动，保障电力安全稳定运行。
供电企业应当制定突发事件应急预案并报电力行政主管部门备案，定期开展应急演练，培训应急救援人员，按照国家规定配备发电车、发电机等应急发电装备，指导重要电力用户制定用电安全事故应急预案。
突发事件影响电网运行安全的，供电企业应当优先保障主电网安全，开展事故抢险，修复受损电网设施，恢复电网运行和电力供应；需要采取开挖地面、清理树木或者其他抢险紧急措施的，应当在采取相关措施后十五个工作日内向有关部门补办手续。
工作日数余量 · 「十五个工作日内」
-/
def check_ee428110763c_40 := remaining .workday 15
theorem rule_ee428110763c_40 (used : Nat) :
    (∃ r : Int, check_ee428110763c_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ee428110763c_40 .workday 14, check_ee428110763c_40 .workday 15, check_ee428110763c_40 .workday 16, check_ee428110763c_40 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第四十四条　违反本条例第三十条第一项规定的，由县级以上人民政府电力行政主管部门责令改正，给予警告；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处理。
违反本条例第三十条第二项、第三项、第六项规定之一的，由县级以上人民政府电力行政主管部门责令改正，给予警告；拒不改正的，处十万元以上一百万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处理。
违反本条例第三十条第四项规定的，由省级或者设区的市的监督检查部门按照《中华人民共和国反不正当竞争法》第二十三条的有关规定进行处罚。
违反本条例第三十条第五项规定，违法泄露、提供用户用电信息的，由县级以上人民政府电力行政主管部门按照《广东省信息化促进条例》第七十一条的有关规定进行处罚。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_ee428110763c_44 := inBand 10000000 100000000
theorem rule_ee428110763c_44 (fen : Nat) :
    check_ee428110763c_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_ee428110763c_44 9999999, check_ee428110763c_44 10000000, check_ee428110763c_44 100000000, check_ee428110763c_44 100000001) =
    (false, true, true, false) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第四十五条　供电企业违反本条例第十六条规定，未履行对公用供电设施的安全管理义务的，由县级以上人民政府电力行政主管部门责令改正，给予警告；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
供电企业违反本条例第四十条第二款规定，未制定本企业突发事件应急预案并定期进行演练和培训的，由县级以上人民政府电力行政主管部门责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ee428110763c_45 := inBand 1000000 10000000
theorem rule_ee428110763c_45 (fen : Nat) :
    check_ee428110763c_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ee428110763c_45 999999, check_ee428110763c_45 1000000, check_ee428110763c_45 10000000, check_ee428110763c_45 10000001) =
    (false, true, true, false) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第四十六条　违反本条例第十八条、第十九条、第二十条、第二十一条规定，实施破坏供电设施的保护标志、安全标志，或者危害变电设施及其辅助设施、电力线路设施行为的，由县级以上人民政府电力行政主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ee428110763c_46 := inBand 100000 1000000
theorem rule_ee428110763c_46 (fen : Nat) :
    check_ee428110763c_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ee428110763c_46 99999, check_ee428110763c_46 100000, check_ee428110763c_46 1000000, check_ee428110763c_46 1000001) =
    (false, true, true, false) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第五十条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_ee428110763c_50 := reached 20170701
theorem rule_ee428110763c_50 (d : Nat) (h : check_ee428110763c_50 d) (later : Nat) (le : d ≤ later) :
    check_ee428110763c_50 later := reached_later h le
example : ¬ check_ee428110763c_50 20170630 ∧ check_ee428110763c_50 20170701 := by
  unfold check_ee428110763c_50 reached
  decide

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文
第六十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_319a5831a2b3_67 := reached 20200101
theorem rule_319a5831a2b3_67 (d : Nat) (h : check_319a5831a2b3_67 d) (later : Nat) (le : d ≤ later) :
    check_319a5831a2b3_67 later := reached_later h le
example : ¬ check_319a5831a2b3_67 20191231 ∧ check_319a5831a2b3_67 20200101 := by
  unfold check_319a5831a2b3_67 reached
  decide

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文
第三十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_267877168b3a_39 := reached 20250301
theorem rule_267877168b3a_39 (d : Nat) (h : check_267877168b3a_39 d) (later : Nat) (le : d ≤ later) :
    check_267877168b3a_39 later := reached_later h le
example : ¬ check_267877168b3a_39 20250228 ∧ check_267877168b3a_39 20250301 := by
  unfold check_267877168b3a_39 reached
  decide

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文
第三十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_7f7d8a5744a6_31 := reached 20240901
theorem rule_7f7d8a5744a6_31 (d : Nat) (h : check_7f7d8a5744a6_31 d) (later : Nat) (le : d ≤ later) :
    check_7f7d8a5744a6_31 later := reached_later h le
example : ¬ check_7f7d8a5744a6_31 20240831 ∧ check_7f7d8a5744a6_31 20240901 := by
  unfold check_7f7d8a5744a6_31 reached
  decide

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文
第三十一条　有下列行为之一的，由省人民政府交通运输主管部门或者内地九市人民政府轨道交通主管部门按照职权依据《中华人民共和国安全生产法》有关规定处理：
（一）违反本条例第二十七条第二款规定，未采取措施消除事故隐患；
（二）违反本条例第三十条第二款规定，拒绝、阻碍依法实施的监督检查。
任一情形 · 「有下列行为之一的，由省人民政府交通运输主管部门或者内地九市人民政府轨道交通主管部门按照职权依据《中华人民共和国安全生产法》有关规定处理：」
-/
def check_aa3c24ee55fb_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_aa3c24ee55fb_31 (x1 x2 : Bool) :
    check_aa3c24ee55fb_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_aa3c24ee55fb_31]
example : (check_aa3c24ee55fb_31 false false, check_aa3c24ee55fb_31 false true, check_aa3c24ee55fb_31 true false) =
    (false, true, true) := by decide

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_aa3c24ee55fb_34 := reached 20260101
theorem rule_aa3c24ee55fb_34 (d : Nat) (h : check_aa3c24ee55fb_34 d) (later : Nat) (le : d ≤ later) :
    check_aa3c24ee55fb_34 later := reached_later h le
example : ¬ check_aa3c24ee55fb_34 20251231 ∧ check_aa3c24ee55fb_34 20260101 := by
  unfold check_aa3c24ee55fb_34 reached
  decide

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文
第二十四条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_336f6937fc80_24 := reached 20260801
theorem rule_336f6937fc80_24 (d : Nat) (h : check_336f6937fc80_24 d) (later : Nat) (le : d ≤ later) :
    check_336f6937fc80_24 later := reached_later h le
example : ¬ check_336f6937fc80_24 20260731 ∧ check_336f6937fc80_24 20260801 := by
  unfold check_336f6937fc80_24 reached
  decide

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文
第十一条　本规定自2026年10月1日起施行。
施行日 · 「本规定自2026年10月1日起施行。」
-/
def check_d5a8fe351d7d_11 := reached 20261001
theorem rule_d5a8fe351d7d_11 (d : Nat) (h : check_d5a8fe351d7d_11 d) (later : Nat) (le : d ≤ later) :
    check_d5a8fe351d7d_11 later := reached_later h le
example : ¬ check_d5a8fe351d7d_11 20260930 ∧ check_d5a8fe351d7d_11 20261001 := by
  unfold check_d5a8fe351d7d_11 reached
  decide

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文
第十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_4559c37c485e_18 := reached 20260101
theorem rule_4559c37c485e_18 (d : Nat) (h : check_4559c37c485e_18 d) (later : Nat) (le : d ≤ later) :
    check_4559c37c485e_18 later := reached_later h le
example : ¬ check_4559c37c485e_18 20251231 ∧ check_4559c37c485e_18 20260101 := by
  unfold check_4559c37c485e_18 reached
  decide

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文
第五十三条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_38b348623363_53 := reached 20190701
theorem rule_38b348623363_53 (d : Nat) (h : check_38b348623363_53 d) (later : Nat) (le : d ≤ later) :
    check_38b348623363_53 later := reached_later h le
example : ¬ check_38b348623363_53 20190630 ∧ check_38b348623363_53 20190701 := by
  unfold check_38b348623363_53 reached
  decide

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文
第四十二条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_ef7378746420_42 := reached 20190601
theorem rule_ef7378746420_42 (d : Nat) (h : check_ef7378746420_42 d) (later : Nat) (le : d ≤ later) :
    check_ef7378746420_42 later := reached_later h le
example : ¬ check_ef7378746420_42 20190531 ∧ check_ef7378746420_42 20190601 := by
  unfold check_ef7378746420_42 reached
  decide

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文
第四十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_984b277318d8_46 := reached 20250101
theorem rule_984b277318d8_46 (d : Nat) (h : check_984b277318d8_46 d) (later : Nat) (le : d ≤ later) :
    check_984b277318d8_46 later := reached_later h le
example : ¬ check_984b277318d8_46 20241231 ∧ check_984b277318d8_46 20250101 := by
  unfold check_984b277318d8_46 reached
  decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第十七条　在公路及公路用地范围内禁止下列行为：
（一）非法设置路障，摆摊设点，设点修车、洗车，堆放物品，打谷晒粮，积肥制坯及其他影响公路畅通的行为；
（二）倾倒垃圾余泥，向公路或者利用公路排水设施排污，车辆装载泥沙石、杂物散落路面及其他污染公路的行为；
（三）损坏、擅自移动、涂改、遮挡公路附属设施或者利用公路附属设施架设管道、悬挂物品；
（四）堵塞公路排水系统，擅自利用桥梁、涵洞或者公路排水设施设闸、筑坝蓄水；
（五）利用公路桥梁、隧道铺设输送易燃、易爆、有毒的气体或者液体的管道；
（六）其他侵占、破坏、损坏公路路产，危及公路安全的行为。
禁止行为 · 「在公路及公路用地范围内禁止下列行为：」
-/
def check_98c9515980b5_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_98c9515980b5_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_98c9515980b5_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_98c9515980b5_17, and_assoc]
example : (check_98c9515980b5_17 false false false false false false, check_98c9515980b5_17 false false false false false true, check_98c9515980b5_17 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第四十八条　违反本条例第十七条规定的，县级以上人民政府交通主管部门可以按照下列规定处罚：
（一）违反第一项、第二项规定的，责令停止违法行为，尚未造成路产损坏的，处以五百元以下罚款；造成路产损坏的，处以五百元以上五千元以下罚款。
（二）违反第三项规定，可能危及公路安全的，责令改正，处以三万元以下罚款。
（三）违反第四项、第五项规定的，责令改正，处以二万元以上十万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_98c9515980b5_48 := inBand 50000 500000
theorem rule_98c9515980b5_48 (fen : Nat) :
    check_98c9515980b5_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_98c9515980b5_48 49999, check_98c9515980b5_48 50000, check_98c9515980b5_48 500000, check_98c9515980b5_48 500001) =
    (false, true, true, false) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第五十一条　违反本条例第二十三条规定，未按照规划设置广告标牌设施的，由县级以上人民政府交通主管部门责令停止违法行为，限期拆除，可以处一千元以上五千元以下罚款；情节严重的，可以处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_98c9515980b5_51 := inBand 100000 500000
theorem rule_98c9515980b5_51 (fen : Nat) :
    check_98c9515980b5_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_98c9515980b5_51 99999, check_98c9515980b5_51 100000, check_98c9515980b5_51 500000, check_98c9515980b5_51 500001) =
    (false, true, true, false) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第五十四条　有下列情形之一的，由省人民政府交通主管部门责令其限期改正，没收已收取的车辆通行费，上缴国库，用于公路建设：
（一）违反本条例第三十五条规定，未经交工验收合格开始收费的；
（二）违反本条例第四十三条第二款规定，将政府还贷公路收费站发包给单位或者个人承包收费的。
任一情形 · 「有下列情形之一的，由省人民政府交通主管部门责令其限期改正，没收已收取的车辆通行费，上缴国库，用于公路建设：」
-/
def check_98c9515980b5_54 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_98c9515980b5_54 (x1 x2 : Bool) :
    check_98c9515980b5_54 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_98c9515980b5_54]
example : (check_98c9515980b5_54 false false, check_98c9515980b5_54 false true, check_98c9515980b5_54 true false) =
    (false, true, true) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文
第八十三条　养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未与老年人或者其代理人订立养老服务合同的；
（二）未按照有关强制性标准开展服务的；
（三）配备人员的资格不符合规定的；
（四）歧视、侮辱、虐待、遗弃老年人或者实施其他侵犯老年人合法权益行为的；
（五）利用养老机构的场地、建筑物、设施开展与养老服务宗旨无关的活动的；
（六）未及时将患有可能影响老年人身体健康的疾病的护理人员、餐饮服务人员调离岗位的；
（七）暂停、终止养老服务前未按照规定提交安置方案，或者暂停、终止养老服务后未妥善安置入住老年人的。
对有前款所列行为之一的养老机构，有关部门可以中止或者取消优惠扶持措施。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5097f06455cc_83 := inBand 1000000 3000000
theorem rule_5097f06455cc_83 (fen : Nat) :
    check_5097f06455cc_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5097f06455cc_83 999999, check_5097f06455cc_83 1000000, check_5097f06455cc_83 3000000, check_5097f06455cc_83 3000001) =
    (false, true, true, false) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文
第八十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_5097f06455cc_87 := reached 20190101
theorem rule_5097f06455cc_87 (d : Nat) (h : check_5097f06455cc_87 d) (later : Nat) (le : d ≤ later) :
    check_5097f06455cc_87 later := reached_later h le
example : ¬ check_5097f06455cc_87 20181231 ∧ check_5097f06455cc_87 20190101 := by
  unfold check_5097f06455cc_87 reached
  decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文
第十五条　已经办理注册登记的拖拉机、联合收割机，有下列情形之一的，应当办理相应的登记：
（一）所有权发生转移的；
（二）登记内容变更的；
（三）用作抵押的；
（四）报废的。
任一情形 · 「已经办理注册登记的拖拉机、联合收割机，有下列情形之一的，应当办理相应的登记：」
-/
def check_4180d4cc159d_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4180d4cc159d_15 (x1 x2 x3 x4 : Bool) :
    check_4180d4cc159d_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4180d4cc159d_15, and_assoc]
example : (check_4180d4cc159d_15 false false false false, check_4180d4cc159d_15 false false false true, check_4180d4cc159d_15 true false false false) =
    (false, true, true) := by decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文
第十九条　农业机械驾驶、操作人员必须遵守农业机械安全作业规则。
任何单位和个人不得有下列行为：
（一）无证驾驶拖拉机、联合收割机；
（二）伪造、变造或者使用伪造、变造的登记证书、号牌、行驶证及驾驶证；
（三）擅自改变农业机械原设计转速、行驶速度和拖拉机挂车外形尺寸；
（四）拼装涉及人身安全的农业动力机械。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4180d4cc159d_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4180d4cc159d_19 (x1 x2 x3 x4 : Bool) :
    check_4180d4cc159d_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4180d4cc159d_19, and_assoc]
example : (check_4180d4cc159d_19 false false false false, check_4180d4cc159d_19 false false false true, check_4180d4cc159d_19 true false false false) =
    (false, true, true) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第三十四条　违反本条例第二十条的规定，擅自改建、迁移农村供水工程公共设施设备的，由县级人民政府水行政主管部门责令停止违法行为、限期改正，对单位处二万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_941dbcbe1aaf_34 := inBand 2000000 10000000
theorem rule_941dbcbe1aaf_34 (fen : Nat) :
    check_941dbcbe1aaf_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_941dbcbe1aaf_34 1999999, check_941dbcbe1aaf_34 2000000, check_941dbcbe1aaf_34 10000000, check_941dbcbe1aaf_34 10000001) =
    (false, true, true, false) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第三十六条　违反本条例第二十五条第二款的规定，擅自在农村供水工程连接取水设施设备、转供水、改变供水用途或者未经计量用水的，由县级人民政府水行政主管部门责令停止违法行为、限期改正，对单位处一万元以上五万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_941dbcbe1aaf_36 := inBand 1000000 5000000
theorem rule_941dbcbe1aaf_36 (fen : Nat) :
    check_941dbcbe1aaf_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_941dbcbe1aaf_36 999999, check_941dbcbe1aaf_36 1000000, check_941dbcbe1aaf_36 5000000, check_941dbcbe1aaf_36 5000001) =
    (false, true, true, false) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第三十七条　违反本条例第二十五条第三款的规定，将产生或者使用有毒有害物质的设施设备与农村供水管网连接的，由县级人民政府水行政主管部门责令停止违法行为、限期改正，对单位处十万元以上三十万元以下的罚款，对个人处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_941dbcbe1aaf_37 := inBand 10000000 30000000
theorem rule_941dbcbe1aaf_37 (fen : Nat) :
    check_941dbcbe1aaf_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_941dbcbe1aaf_37 9999999, check_941dbcbe1aaf_37 10000000, check_941dbcbe1aaf_37 30000000, check_941dbcbe1aaf_37 30000001) =
    (false, true, true, false) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第三十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_941dbcbe1aaf_39 := reached 20240301
theorem rule_941dbcbe1aaf_39 (d : Nat) (h : check_941dbcbe1aaf_39 d) (later : Nat) (le : d ≤ later) :
    check_941dbcbe1aaf_39 later := reached_later h le
example : ¬ check_941dbcbe1aaf_39 20240229 ∧ check_941dbcbe1aaf_39 20240301 := by
  unfold check_941dbcbe1aaf_39 reached
  decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第五十七条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_03304b9e1c24_57 := reached 20190901
theorem rule_03304b9e1c24_57 (d : Nat) (h : check_03304b9e1c24_57 d) (later : Nat) (le : d ≤ later) :
    check_03304b9e1c24_57 later := reached_later h le
example : ¬ check_03304b9e1c24_57 20190831 ∧ check_03304b9e1c24_57 20190901 := by
  unfold check_03304b9e1c24_57 reached
  decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第十八条　农村集体经济组织章程、成员大会或者成员代表会议作出的决议决定不得违反法律、法规和规章的规定，不得侵害成员的合法权益。
农村集体经济组织理事机构应当在成员大会、成员代表会议作出决议决定之日起三个工作日内，公布参会人数、会议内容以及决议决定等情况。
理事机构、监事机构的履职行为不符合成员大会或者成员代表会议决议决定的，作出该决议决定的成员大会、成员代表会议有权予以纠正或者否决。
工作日数余量 · 「三个工作日内」
-/
def check_4726bd58a5b3_18 := remaining .workday 3
theorem rule_4726bd58a5b3_18 (used : Nat) :
    (∃ r : Int, check_4726bd58a5b3_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4726bd58a5b3_18 .workday 2, check_4726bd58a5b3_18 .workday 3, check_4726bd58a5b3_18 .workday 4, check_4726bd58a5b3_18 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第二十八条　有下列情形之一的，应当对农村集体资产价值进行评估：
（一）数额较大的资产实行参股、联营、股份合作、合资、合作经营的；
（二）数额较大的资产进行拍卖、转让、置换等产权变更的；
（三）数额较大的资产抵押及其他担保的；
（四）农村集体经济组织合并、分立、改制、改组及其设立或者占有份额的企业兼并、分立、破产清算的；
（五）其他依法需要进行资产价值评估的。
任一情形 · 「有下列情形之一的，应当对农村集体资产价值进行评估：」
-/
def check_4726bd58a5b3_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4726bd58a5b3_28 (x1 x2 x3 x4 x5 : Bool) :
    check_4726bd58a5b3_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4726bd58a5b3_28, and_assoc]
example : (check_4726bd58a5b3_28 false false false false false, check_4726bd58a5b3_28 false false false false true, check_4726bd58a5b3_28 true false false false false) =
    (false, true, true) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第二十九条　农村集体资产价值评估应当由农村集体经济组织成员大会或者成员代表会议决定，并委托具备法定资质的资产评估机构进行。评估结果应当向本组织全体成员公布，并报乡镇人民政府、街道办事处备案。
监事机构对评估报告有异议的，可以在评估报告公布之日起十五日内向评估机构书面提出异议，该评估机构应当在收到书面异议之日起三十日内作出书面解释。
监事机构对评估机构书面解释仍有异议的，可以在收到书面解释之日起十日内，提请成员大会或者成员代表会议决定委托其他资产评估机构进行复评。受委托进行复评的机构应当在约定时间内作出复评结论。未经复评，不得否定初评报告。
农村集体经济组织成员对评估报告有异议的，可以向监事机构提出，由监事机构办理。
日数余量 · 「十五日内」
-/
def check_4726bd58a5b3_29 := remaining .day 15
theorem rule_4726bd58a5b3_29 (used : Nat) :
    (∃ r : Int, check_4726bd58a5b3_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4726bd58a5b3_29 .day 14, check_4726bd58a5b3_29 .day 15, check_4726bd58a5b3_29 .day 16, check_4726bd58a5b3_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文
第四十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_6c2d48c4bdde_44 := reached 20240301
theorem rule_6c2d48c4bdde_44 (d : Nat) (h : check_6c2d48c4bdde_44 d) (later : Nat) (le : d ≤ later) :
    check_6c2d48c4bdde_44 later := reached_later h le
example : ¬ check_6c2d48c4bdde_44 20240229 ∧ check_6c2d48c4bdde_44 20240301 := by
  unfold check_6c2d48c4bdde_44 reached
  decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十三条　违反本条例第二十一条规定，在实行牛、羊定点屠宰的地区未经定点从事牛、羊屠宰活动的，由农业农村主管部门责令关闭，没收牛羊、牛羊产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6697d04bee62_33 := inBand 5000000 10000000
theorem rule_6697d04bee62_33 (fen : Nat) :
    check_6697d04bee62_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6697d04bee62_33 4999999, check_6697d04bee62_33 5000000, check_6697d04bee62_33 10000000, check_6697d04bee62_33 10000001) =
    (false, true, true, false) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十四条　违反本条例第二十四条第二款规定，活禽集中屠宰企业，牛、羊定点屠宰或者集中屠宰企业未建立并遵守动物产品出厂（场）记录制度的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，由原发证机关吊销定点屠宰证书。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6697d04bee62_34 := inBand 500000 5000000
theorem rule_6697d04bee62_34 (fen : Nat) :
    check_6697d04bee62_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6697d04bee62_34 499999, check_6697d04bee62_34 500000, check_6697d04bee62_34 5000000, check_6697d04bee62_34 5000001) =
    (false, true, true, false) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十五条　违反本条例第二十六条第一款规定，动物、动物产品输入本省、过境本省或者输入无疫区，未经指定通道检查站查验，或者不能提供铁路、航空、航运等运输凭证的，由县级以上人民政府农业农村主管部门处五千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_6697d04bee62_35 := inBand 500000 1000000
theorem rule_6697d04bee62_35 (fen : Nat) :
    check_6697d04bee62_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6697d04bee62_35 499999, check_6697d04bee62_35 500000, check_6697d04bee62_35 1000000, check_6697d04bee62_35 1000001) =
    (false, true, true, false) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十七条　动物防疫主管部门及有关部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员违反本条例规定，有下列行为之一，依法给予处分：
（一）未按照规定组织开展动物疫病预防与控制工作的；
（二）未按照规定实施人畜共患传染病防控的；
（三）未按照规定开展动物和动物产品检疫的；
（四）未按照规定实施动物调运管理的；
（五）未按照规定对病死动物和病害动物产品无害化处理进行监督的；
（六）其他未按照本条例规定履行职责的。
任一情形 · 「动物防疫主管部门及有关部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员违反本条例规定，有下列行为之一，依法给予处分：」
-/
def check_6697d04bee62_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6697d04bee62_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6697d04bee62_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6697d04bee62_37, and_assoc]
example : (check_6697d04bee62_37 false false false false false false, check_6697d04bee62_37 false false false false false true, check_6697d04bee62_37 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_6697d04bee62_38 := reached 20220301
theorem rule_6697d04bee62_38 (d : Nat) (h : check_6697d04bee62_38 d) (later : Nat) (le : d ≤ later) :
    check_6697d04bee62_38 later := reached_later h le
example : ¬ check_6697d04bee62_38 20220228 ∧ check_6697d04bee62_38 20220301 := by
  unfold check_6697d04bee62_38 reached
  decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第三十二条　人力资源社会保障行政部门发现用人单位可能存在劳动保障违法行为，需要调查处理的，应当在发现之日起五个工作日内立案。
工作日数余量 · 「五个工作日内」
-/
def check_65bb8addd3c0_32 := remaining .workday 5
theorem rule_65bb8addd3c0_32 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_65bb8addd3c0_32 .workday 4, check_65bb8addd3c0_32 .workday 5, check_65bb8addd3c0_32 .workday 6, check_65bb8addd3c0_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第三十三条　人力资源社会保障行政部门应当向社会公布举报投诉电话，设置举报投诉信箱和电子信箱，指定人员受理举报投诉。
人力资源社会保障行政部门对不具有管辖权的举报，应当在接到举报之日起五个工作日内移送有管辖权的人力资源社会保障行政部门。
工作日数余量 · 「五个工作日内」
-/
def check_65bb8addd3c0_33 := remaining .workday 5
theorem rule_65bb8addd3c0_33 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_65bb8addd3c0_33 .workday 4, check_65bb8addd3c0_33 .workday 5, check_65bb8addd3c0_33 .workday 6, check_65bb8addd3c0_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第三十六条　对符合下列条件的投诉，人力资源社会保障行政部门应当在接到投诉之日起五个工作日内受理，并于受理之日立案查处：
（一）投诉时间在法律、法规规定的查处期限内；
（二）有明确的被投诉用人单位；
（三）投诉人的劳动保障合法权益受到被投诉用人单位的侵害；
（四）属于劳动保障监察职权范围并由受理投诉的人力资源社会保障行政部门管辖。
投诉人应当向人力资源社会保障行政部门当面提交本人身份证明、投诉文书和反映劳动关系存在的证明材料。书写投诉文书确有困难的，可以口头投诉，由劳动保障监察机构记录，并由投诉人签名。
工作日数余量 · 「五个工作日内」
-/
def check_65bb8addd3c0_36 := remaining .workday 5
theorem rule_65bb8addd3c0_36 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_65bb8addd3c0_36 .workday 4, check_65bb8addd3c0_36 .workday 5, check_65bb8addd3c0_36 .workday 6, check_65bb8addd3c0_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第三十九条　人力资源社会保障行政部门应当对以下投诉按照不同情形分别处理：
（一）不属于劳动保障监察职权范围的，告知投诉人。
（二）属于劳动保障监察职权范围但不属于受理投诉的人力资源社会保障行政部门管辖的，应当告知投诉人向有管辖权的人力资源社会保障行政部门提出。
（三）投诉时间超出劳动保障违法行为查处期限的，不予受理。
（四）已经按照劳动争议处理程序申请仲裁、提起诉讼，或者已经向人民法院申请支付令的，不予受理。但劳动争议仲裁机构或者人民法院裁决认为应当由有关行政部门解决，对其请求事项不予受理或者予以驳回的除外。
（五）按照法律、法规和规章规定应当通过劳动争议处理程序解决的，不予受理。
（六）对人力资源社会保障行政部门已经按照劳动保障监察程序作出处理的同一事项重复投诉的，不予受理。
（七）投诉文书应当载明的事项不明确或者提供材料不齐全的，一次性告知补正；补正后符合规定的，予以受理。
（八）投诉人通过信函邮寄等形式或者委托他人提交投诉材料，经投诉人本人核实，情况属实并符合受理条件的，予以受理。
前款规定的告知和不予受理决定应当采用书面形式，并在接到投诉之日起五个工作日内作出；逾期未告知的，自收到投诉材料之日起即为受理。
工作日数余量 · 「五个工作日内」
-/
def check_65bb8addd3c0_39 := remaining .workday 5
theorem rule_65bb8addd3c0_39 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_65bb8addd3c0_39 .workday 4, check_65bb8addd3c0_39 .workday 5, check_65bb8addd3c0_39 .workday 6, check_65bb8addd3c0_39 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十四条　人力资源社会保障行政部门对违反劳动保障法律、法规或者规章的行为，根据调查、检查的结果，应当自立案之日起四十五个工作日内作出以下处理：
（一）对依法应当受到行政处罚的，依法作出行政处罚决定；
（二）对应当改正未改正的，依法责令改正或者作出相应的行政处理决定；
（三）依法撤销立案。
对情况复杂的，经人力资源社会保障行政部门负责人批准，可以延长三十个工作日。属于投诉案件的，应当书面通知投诉人。公告、委托审计或者鉴定等期间不计算在办案时限内。
投诉事项属于未依法支付工资、经济补偿金、赔偿金，经调查查实的证据证明违法行为存在的，应当依法责令改正或者作出相应的行政处理决定。
对前款规定的投诉事项，人力资源社会保障行政部门已按照本条例第四十条的有关规定充分调查核实，仍无法查实相关事实，双方存在争议的，告知投诉人按照劳动争议处理程序办理。
发现违法案件不属于劳动保障监察事项的，应当及时移送有关部门处理；存在拒不支付劳动报酬，骗取社会保险基金支出或者社会保险待遇，或者雇用童工从事危重劳动等情形，涉嫌犯罪的，应当依法移送司法机关。
工作日数余量 · 「自立案之日起四十五个工作日内」
-/
def check_65bb8addd3c0_44 := remaining .workday 45
theorem rule_65bb8addd3c0_44 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .workday 45 used
example : (check_65bb8addd3c0_44 .workday 44, check_65bb8addd3c0_44 .workday 45, check_65bb8addd3c0_44 .workday 46, check_65bb8addd3c0_44 .day 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十五条　有下列情形之一的，中止计算监察办案时限：
（一）依法必须以司法机关、劳动争议仲裁机构或者有关行政部门的结论为依据的，在司法机关、劳动争议仲裁机构或者有关部门尚未作出结论期间；
（二）投诉人无法联系或者存在其他不可抗拒的事由，致使调查取证无法进行的。
办案中止由人力资源社会保障行政部门负责人批准，并自批准之日起三个工作日内书面通知投诉人，投诉人无法联系的除外。中止原因消除后，恢复案件办理。
工作日数余量 · 「自批准之日起三个工作日内」
-/
def check_65bb8addd3c0_45 := remaining .workday 3
theorem rule_65bb8addd3c0_45 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_65bb8addd3c0_45 .workday 2, check_65bb8addd3c0_45 .workday 3, check_65bb8addd3c0_45 .workday 4, check_65bb8addd3c0_45 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十七条　人力资源社会保障行政部门制作出限期整改指令书、行政处理决定书、行政处罚决定书等法律文书后，应当在宣告后当场送达当事人；无法当场送达的，应当在七个工作日内参照民事诉讼的有关规定送达。
按照规定采取公告方式送达的，应当在受送达人办公场所或者住所张贴，并同时在当地新闻媒体或者人力资源社会保障行政部门门户网站公告，公告期为六十日；但按照本条例第四十一条规定处理的，或者用人单位的欠薪等劳动保障违法行为引发群体性事件的，公告期为三日。
投诉人指定法律文书送达地址的，人力资源社会保障行政部门可以通过邮政机构向该地址邮寄送达法律文书。
工作日数余量 · 「七个工作日内」
-/
def check_65bb8addd3c0_47 := remaining .workday 7
theorem rule_65bb8addd3c0_47 (used : Nat) :
    (∃ r : Int, check_65bb8addd3c0_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_65bb8addd3c0_47 .workday 6, check_65bb8addd3c0_47 .workday 7, check_65bb8addd3c0_47 .workday 8, check_65bb8addd3c0_47 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十九条　用人单位违反本条例第十四条、第十五条规定，未建立、保存相关台账，或者伪造相关台账的，由人力资源社会保障行政部门责令改正，并可处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_65bb8addd3c0_49 := inBand 200000 2000000
theorem rule_65bb8addd3c0_49 (fen : Nat) :
    check_65bb8addd3c0_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65bb8addd3c0_49 199999, check_65bb8addd3c0_49 200000, check_65bb8addd3c0_49 2000000, check_65bb8addd3c0_49 2000001) =
    (false, true, true, false) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第五十一条　用人单位发生欠薪的，由人力资源社会保障行政部门责令其限期支付；逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准向劳动者加付赔偿金。
用人单位发生欠薪，人力资源社会保障行政部门按照本条例第四十一条第二款规定公告通知后，其法定代表人或者主要负责人仍不接受调查或者配合处理的，由人力资源社会保障行政部门处以一万元以上五万元以下的罚款；引发严重影响公共秩序事件的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_65bb8addd3c0_51 := inBand 1000000 5000000
theorem rule_65bb8addd3c0_51 (fen : Nat) :
    check_65bb8addd3c0_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65bb8addd3c0_51 999999, check_65bb8addd3c0_51 1000000, check_65bb8addd3c0_51 5000000, check_65bb8addd3c0_51 5000001) =
    (false, true, true, false) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第五十二条　用人单位有下列行为之一的，由人力资源社会保障行政部门责令改正，处以二千元以上二万元以下的罚款：
（一）拒绝、阻挠劳动保障监察员进行调查、检查的；
（二）无正当理由，拒绝按照劳动保障监察询问通知书要求在指定时间和地点接受调查询问的；
（三）拒绝提供或者报送用工信息等相关材料的；
（四）出具伪证、隐匿证据、毁灭证据或者教唆劳动者进行虚假陈述的；
（五）对人力资源社会保障行政部门采取登记保存措施的证据材料及相关设备擅自处理的。
违反前款规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_65bb8addd3c0_52 := inBand 200000 2000000
theorem rule_65bb8addd3c0_52 (fen : Nat) :
    check_65bb8addd3c0_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65bb8addd3c0_52 199999, check_65bb8addd3c0_52 200000, check_65bb8addd3c0_52 2000000, check_65bb8addd3c0_52 2000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第十三条　用于生产化妆品所需的原料、直接接触化妆品的容器和包装材料应当符合国家有关标准或者规定。化妆品生产企业不得有下列行为：
（一）使用国家规定的化妆品禁用原料；
（二）超量或者超范围使用国家规定的化妆品限用原料；
（三）使用未经国家化妆品监督管理部门批准的化妆品新原料；
（四）使用超过使用期限、废弃、回收等不符合国家有关标准或者规定要求的化妆品原料；
（五）使用不符合国家有关标准或者规定要求的直接接触化妆品的容器和包装材料；
（六）其他不符合法律法规和标准规定的。
禁止行为 · 「化妆品生产企业不得有下列行为：」
-/
def check_da649505dfcc_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_da649505dfcc_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_da649505dfcc_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_da649505dfcc_13, and_assoc]
example : (check_da649505dfcc_13 false false false false false false, check_da649505dfcc_13 false false false false false true, check_da649505dfcc_13 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第四十七条　有下列情形之一的，不予复验：
（一）留样超过保质期的；
（二）已进行过复验的；
（三）逾期提出复验申请的；
（四）样品的生产企业或者进口代理商对其真实性提出异议，但不能提供有关证明文件的；
（五）产品微生物指标超标的；
（六）留样在正常储存过程中可能发生改变影响检验结果的；
（七）按照国家规定其他不予复验的。
任一情形 · 「有下列情形之一的，不予复验：」
-/
def check_da649505dfcc_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_da649505dfcc_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_da649505dfcc_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_da649505dfcc_47, and_assoc]
example : (check_da649505dfcc_47 false false false false false false false, check_da649505dfcc_47 false false false false false false true, check_da649505dfcc_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十一条　违反本条例第十条规定，未按照许可范围组织化妆品生产，由县级以上人民政府化妆品监督管理部门没收违法所得、违法生产的化妆品和用于违法生产的工具、设备、原料等物品；违法生产的化妆品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，责令停产停业，直至由原许可机关吊销化妆品生产许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_da649505dfcc_51 := inBand 5000000 10000000
theorem rule_da649505dfcc_51 (fen : Nat) :
    check_da649505dfcc_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_da649505dfcc_51 4999999, check_da649505dfcc_51 5000000, check_da649505dfcc_51 10000000, check_da649505dfcc_51 10000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十二条　违反本条例第十三条第二项、第四项、第五项规定，超量或者超范围使用国家规定的化妆品限用原料生产化妆品，使用超过使用期限、废弃、回收等不符合国家有关标准或者规定要求的化妆品原料生产化妆品，使用不符合国家有关标准或者规定要求的直接接触化妆品的容器和包装材料生产化妆品的，由县级以上人民政府化妆品监督管理部门没收违法所得、违法生产的化妆品；违法生产的化妆品货值金额不足一万元的，并处二万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至由原许可机关吊销化妆品生产许可证。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_da649505dfcc_52 := inBand 2000000 5000000
theorem rule_da649505dfcc_52 (fen : Nat) :
    check_da649505dfcc_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_da649505dfcc_52 1999999, check_da649505dfcc_52 2000000, check_da649505dfcc_52 5000000, check_da649505dfcc_52 5000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十三条　违反本条例第十四条至第十九条规定，生产企业未按照要求检验化妆品，或者未按照要求建立并执行进货检查验收制度、生产管理和生产记录制度、出厂检验管理和检验记录制度、成品留样管理和留样记录制度、销售管理和销售记录制度，或者未按照要求保存相关记录的，由县级以上人民政府化妆品监督管理部门责令限期改正，给予警告；逾期不改正的，处五千元以上二万元以下罚款；情节严重的，责令停产停业，直至由原许可机关吊销化妆品生产许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_da649505dfcc_53 := inBand 500000 2000000
theorem rule_da649505dfcc_53 (fen : Nat) :
    check_da649505dfcc_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_da649505dfcc_53 499999, check_da649505dfcc_53 500000, check_da649505dfcc_53 2000000, check_da649505dfcc_53 2000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十四条　违反本条例第十五条、第二十三条第二款规定，未按照已经注册或者备案产品的配方和技术要求组织生产，或者化妆品标签标注的成分与产品的实际配方不一致的，由县级以上人民政府化妆品监督管理部门没收违法所得和违法生产的化妆品；违法生产的化妆品货值金额不足一万元的，并处二万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至由原许可机关吊销化妆品生产许可证。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_da649505dfcc_54 := inBand 2000000 5000000
theorem rule_da649505dfcc_54 (fen : Nat) :
    check_da649505dfcc_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_da649505dfcc_54 1999999, check_da649505dfcc_54 2000000, check_da649505dfcc_54 5000000, check_da649505dfcc_54 5000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十五条　违反本条例第二十条至第二十二条规定，委托方不具备本条例规定条件进行委托生产化妆品，或者委托方、受委托方未履行本条例规定的化妆品原料、直接接触化妆品的容器和包装材料或者半成品的质量安全管理责任的，由县级以上人民政府化妆品监督管理部门没收违法所得、违法生产经营的化妆品；违法生产经营的化妆品货值金额不足*一*万元的，并处二万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_da649505dfcc_55 := inBand 2000000 5000000
theorem rule_da649505dfcc_55 (fen : Nat) :
    check_da649505dfcc_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_da649505dfcc_55 1999999, check_da649505dfcc_55 2000000, check_da649505dfcc_55 5000000, check_da649505dfcc_55 5000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十六条　违反本条例第二十四条至第二十六条规定，未建立并执行化妆品采购索证索票或者进货查验记录制度，未建立化妆品进货台账，或者从事批发的化妆品经营者未建立销售台账的，由县级以上人民政府化妆品监督管理部门责令限期改正，给予警告；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_da649505dfcc_56 := inBand 100000 500000
theorem rule_da649505dfcc_56 (fen : Nat) :
    check_da649505dfcc_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_da649505dfcc_56 99999, check_da649505dfcc_56 100000, check_da649505dfcc_56 500000, check_da649505dfcc_56 500001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第五十八条　违反本条例第三十条规定，集中交易市场的开办者、柜台出租者和展销会举办者，未依法审查入场化妆品经营者的经营资格，未记录入场化妆品经营者的真实名称、地址和联系方式等有效信息，或者未定期进行检查、未及时报告的，由县级以上人民政府化妆品监督管理部门责令限期改正，给予警告；逾期不改正的，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_da649505dfcc_58 := inBand 2000000 5000000
theorem rule_da649505dfcc_58 (fen : Nat) :
    check_da649505dfcc_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_da649505dfcc_58 1999999, check_da649505dfcc_58 2000000, check_da649505dfcc_58 5000000, check_da649505dfcc_58 5000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第六十条　违反本条例第三十二条第一款规定，化妆品电子商务平台经营者未对进入平台的化妆品经营者进行实名登记和经营资质核验，未建立登记档案并及时核验更新，或者未与进入平台的化妆品经营者签订化妆品安全管理责任协议的，由有关主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_da649505dfcc_60 := inBand 2000000 10000000
theorem rule_da649505dfcc_60 (fen : Nat) :
    check_da649505dfcc_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_da649505dfcc_60 1999999, check_da649505dfcc_60 2000000, check_da649505dfcc_60 10000000, check_da649505dfcc_60 10000001) =
    (false, true, true, false) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第六十五条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_da649505dfcc_65 := reached 20190701
theorem rule_da649505dfcc_65 (d : Nat) (h : check_da649505dfcc_65 d) (later : Nat) (le : d ≤ later) :
    check_da649505dfcc_65 later := reached_later h le
example : ¬ check_da649505dfcc_65 20190630 ∧ check_da649505dfcc_65 20190701 := by
  unfold check_da649505dfcc_65 reached
  decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文
第十一条　有下列情形之一的，属于医疗废物流失、泄漏、扩散：
（一）未使用专用容器、包装物，贮存的医疗废物裸露的；
（二）丢失医疗废物的；
（三）将医疗废物作为生活垃圾处理，或者交给医疗废物集中处置单位以外的单位和个人处理的；
（四）运送中发生意外情况，导致医疗废物溢出、散落的；
（五）在医疗废物集中处置地点外抛弃、填埋医疗废物的；
（六）造成医疗废物流失、泄漏、扩散的其他情形。
任一情形 · 「有下列情形之一的，属于医疗废物流失、泄漏、扩散：」
-/
def check_2ea226a6781a_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2ea226a6781a_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2ea226a6781a_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2ea226a6781a_11, and_assoc]
example : (check_2ea226a6781a_11 false false false false false false, check_2ea226a6781a_11 false false false false false true, check_2ea226a6781a_11 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第六条　受赠人接受捐赠后，应当在十五日内向捐赠人开具公益事业捐赠票据或者其他合法、有效的收据，将捐赠财产登记造册，妥善保管，并在三十日内报捐赠项目所在地县级以上人民政府侨务主管部门和捐赠项目所属业务主管部门备案。捐赠的款项应当专项核算、专款专用。
捐赠人从境外捐赠财产的，受赠人按照国家有关规定办理入境手续，县级以上人民政府侨务主管部门可以协助办理。
捐赠项目所在地县级以上人民政府侨务主管部门对捐赠项目情况进行核定，并经本级人民政府确认后，根据捐赠人的意愿，颁发捐赠证书。
日数余量 · 「十五日内」
-/
def check_6653551a691d_6 := remaining .day 15
theorem rule_6653551a691d_6 (used : Nat) :
    (∃ r : Int, check_6653551a691d_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6653551a691d_6 .day 14, check_6653551a691d_6 .day 15, check_6653551a691d_6 .day 16, check_6653551a691d_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第八条　捐赠工程项目由受赠人或者受赠人与捐赠人共同设立筹建机构负责有关事宜，按照国家和省的有关规定办理项目审批手续、组织施工。捐赠工程项目的确定和选址，应当符合国土空间规划，布局合理，注重社会效益和生态效益。
在捐赠工程项目实施过程中，受赠人应当通过抽查、验收、决算审计等方式，加强质量监管。
捐赠工程项目竣工后，受赠人应当在十五日内将工程建设、建设资金的使用和工程质量验收等情况告知捐赠人。
日数余量 · 「十五日内」
-/
def check_6653551a691d_8 := remaining .day 15
theorem rule_6653551a691d_8 (used : Nat) :
    (∃ r : Int, check_6653551a691d_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6653551a691d_8 .day 14, check_6653551a691d_8 .day 15, check_6653551a691d_8 .day 16, check_6653551a691d_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第十一条　任何单位和个人不得违背捐赠人的捐赠意愿或者捐赠协议，擅自改变捐赠财产的用途；确需改变用途的，应当事先征得捐赠人同意，且不得用于非公益事业，捐赠协议另有约定的除外。
捐赠财产用途改变后，受赠人应当在三十日内报捐赠项目所在地县级以上人民政府侨务主管部门和捐赠项目所属业务主管部门备案。
日数余量 · 「三十日内」
-/
def check_6653551a691d_11 := remaining .day 30
theorem rule_6653551a691d_11 (used : Nat) :
    (∃ r : Int, check_6653551a691d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6653551a691d_11 .day 29, check_6653551a691d_11 .day 30, check_6653551a691d_11 .day 31, check_6653551a691d_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第十二条　根据法律规定征收捐赠项目建设用地、征收捐赠项目建筑物及配套设施或者收回捐赠项目土地使用权的，受赠人应当告知捐赠人，并在三十日内报捐赠项目所在地县级以上人民政府侨务主管部门和捐赠项目所属业务主管部门备案。
捐赠项目建设用地的征收、捐赠项目建筑物及配套设施的征收、土地使用权的收回以及相应补偿或者安置，应当按照法律、法规规定执行。捐赠项目的补偿费用应当用于公益事业。
日数余量 · 「三十日内」
-/
def check_6653551a691d_12 := remaining .day 30
theorem rule_6653551a691d_12 (used : Nat) :
    (∃ r : Int, check_6653551a691d_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6653551a691d_12 .day 29, check_6653551a691d_12 .day 30, check_6653551a691d_12 .day 31, check_6653551a691d_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第十八条　受赠人有下列情形之一的，由捐赠项目所在地县级以上人民政府侨务主管部门或者捐赠项目所属业务主管部门责令改正：
（一）接受捐赠后，未按照规定备案；
（二）捐赠项目用途改变后，未按照规定备案；
（三）捐赠项目建设用地、建筑物及配套设施被征收，或者土地使用权被收回后，未按照规定备案；
（四）完成捐赠项目报废手续并依法办理注销登记后，未按照规定备案。
任一情形 · 「受赠人有下列情形之一的，由捐赠项目所在地县级以上人民政府侨务主管部门或者捐赠项目所属业务主管部门责令改正：」
-/
def check_6653551a691d_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6653551a691d_18 (x1 x2 x3 x4 : Bool) :
    check_6653551a691d_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6653551a691d_18, and_assoc]
example : (check_6653551a691d_18 false false false false, check_6653551a691d_18 false false false true, check_6653551a691d_18 true false false false) =
    (false, true, true) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第二十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_6653551a691d_21 := reached 20240901
theorem rule_6653551a691d_21 (d : Nat) (h : check_6653551a691d_21 d) (later : Nat) (le : d ≤ later) :
    check_6653551a691d_21 later := reached_later h le
example : ¬ check_6653551a691d_21 20240831 ∧ check_6653551a691d_21 20240901 := by
  unfold check_6653551a691d_21 reached
  decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文
第十九条　违反本条例第十一条第二款规定，危险货物运输车辆挂靠经营的，由企业注册地县级以上人民政府交通运输主管部门责令改正，收缴挂靠车辆的道路运输证，对危险货物道路运输企业处二千元以上一万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_65a54c1eeb4b_19 := inBand 200000 1000000
theorem rule_65a54c1eeb4b_19 (fen : Nat) :
    check_65a54c1eeb4b_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_65a54c1eeb4b_19 199999, check_65a54c1eeb4b_19 200000, check_65a54c1eeb4b_19 1000000, check_65a54c1eeb4b_19 1000001) =
    (false, true, true, false) := by decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文
第二十条　违反本条例第十二条第三款规定，危险货物道路运输企业安排驾驶人员在评价周期内承担特别管控危险化学品运输或者跨省运输等高风险运输任务的，由县级以上人民政府交通运输主管部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_65a54c1eeb4b_20 := inBand 500000 2000000
theorem rule_65a54c1eeb4b_20 (fen : Nat) :
    check_65a54c1eeb4b_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_65a54c1eeb4b_20 499999, check_65a54c1eeb4b_20 500000, check_65a54c1eeb4b_20 2000000, check_65a54c1eeb4b_20 2000001) =
    (false, true, true, false) := by decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文
第二十二条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_65a54c1eeb4b_22 := reached 20241101
theorem rule_65a54c1eeb4b_22 (d : Nat) (h : check_65a54c1eeb4b_22 d) (later : Nat) (le : d ≤ later) :
    check_65a54c1eeb4b_22 later := reached_later h le
example : ¬ check_65a54c1eeb4b_22 20241031 ∧ check_65a54c1eeb4b_22 20241101 := by
  unfold check_65a54c1eeb4b_22 reached
  decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第四十五条　违反本条例第二十四条第二款规定，擅自设置、移动、涂改或者损毁保护标志牌的，由地级以上市、县级保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4d2c208bd80d_45 := inBand 1000000 5000000
theorem rule_4d2c208bd80d_45 (fen : Nat) :
    check_4d2c208bd80d_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d2c208bd80d_45 999999, check_4d2c208bd80d_45 1000000, check_4d2c208bd80d_45 5000000, check_4d2c208bd80d_45 5000001) =
    (false, true, true, false) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第四十七条　违反本条例规定，在历史文化名城、名镇、名村保护范围内有下列行为之一的，由地级以上市、县级保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，保护主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_4d2c208bd80d_47 := inBand 50000000 100000000
theorem rule_4d2c208bd80d_47 (fen : Nat) :
    check_4d2c208bd80d_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_4d2c208bd80d_47 49999999, check_4d2c208bd80d_47 50000000, check_4d2c208bd80d_47 100000000, check_4d2c208bd80d_47 100000001) =
    (false, true, true, false) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第四十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_4d2c208bd80d_49 := reached 20250501
theorem rule_4d2c208bd80d_49 (d : Nat) (h : check_4d2c208bd80d_49 d) (later : Nat) (le : d ≤ later) :
    check_4d2c208bd80d_49 later := reached_later h le
example : ¬ check_4d2c208bd80d_49 20250430 ∧ check_4d2c208bd80d_49 20250501 := by
  unfold check_4d2c208bd80d_49 reached
  decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第二十八条　市场服务管理机构以及电子商务平台经营者违反本条例第十一条规定，发现市场或者平台内存在经营无合法来源证明进口货物、物品行为，不履行制止和报告义务的，由市场监督管理、烟草专卖等有关主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_88046a98248f_28 := inBand 2000000 10000000
theorem rule_88046a98248f_28 (fen : Nat) :
    check_88046a98248f_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_88046a98248f_28 1999999, check_88046a98248f_28 2000000, check_88046a98248f_28 10000000, check_88046a98248f_28 10000001) =
    (false, true, true, false) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第三十三条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_88046a98248f_33 := reached 20251101
theorem rule_88046a98248f_33 (d : Nat) (h : check_88046a98248f_33 d) (later : Nat) (le : d ≤ later) :
    check_88046a98248f_33 later := reached_later h le
example : ¬ check_88046a98248f_33 20251031 ∧ check_88046a98248f_33 20251101 := by
  unfold check_88046a98248f_33 reached
  decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第十一条　司法鉴定机构在本省行政区域内设立分支机构的，应当具备本条例第十条规定的条件，并依法办理登记。
司法鉴定机构在本省行政区域外设立分支机构的，经分支机构住所地的司法行政部门登记后三十日内，向省人民政府司法行政部门备案。
日数余量 · 「三十日内」
-/
def check_30a0141263f9_11 := remaining .day 30
theorem rule_30a0141263f9_11 (used : Nat) :
    (∃ r : Int, check_30a0141263f9_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_30a0141263f9_11 .day 29, check_30a0141263f9_11 .day 30, check_30a0141263f9_11 .day 31, check_30a0141263f9_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第十二条　设立司法鉴定机构的法人或者其他组织（以下称设立组织）的住所、业务范围、营业状态、出资人、实际控制人等信息发生变化的，应当在五个工作日内向其住所地的地级以上市人民政府司法行政部门备案。
司法鉴定机构应当在其登记住所的对外服务区域公示设立组织的基本信息。
工作日数余量 · 「五个工作日内」
-/
def check_30a0141263f9_12 := remaining .workday 5
theorem rule_30a0141263f9_12 (used : Nat) :
    (∃ r : Int, check_30a0141263f9_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_30a0141263f9_12 .workday 4, check_30a0141263f9_12 .workday 5, check_30a0141263f9_12 .workday 6, check_30a0141263f9_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第十七条　公民申请从事司法鉴定业务，有下列情形之一，司法行政部门不予受理：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被吊销过司法鉴定人执业证的；
（四）拟执业的司法鉴定机构受到停业处罚且处罚期限尚未届满的；
（五）无民事行为能力或者限制民事行为能力的；
（六）法律、法规规定的其他情形。
任一情形 · 「公民申请从事司法鉴定业务，有下列情形之一，司法行政部门不予受理：」
-/
def check_30a0141263f9_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_30a0141263f9_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_30a0141263f9_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_30a0141263f9_17, and_assoc]
example : (check_30a0141263f9_17 false false false false false false, check_30a0141263f9_17 false false false false false true, check_30a0141263f9_17 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第十八条　省人民政府司法行政部门依法受理申请后，应当组织专家对执业场所、检测实验室、仪器、设备等进行实质审查，对拟执业人员掌握鉴定法律法规知识、鉴定技术知识和具备鉴定实操能力等进行审核；必要时，还可以与其他相关主管部门进行联合评审、测试。
省人民政府司法行政部门应当自受理申请之日起二十个工作日内完成审核，对符合条件的，准予登记，并自作出准予登记决定之日起五个工作日内向申请人颁发司法鉴定许可证、司法鉴定人执业证；对不符合条件的，不予登记并书面说明理由。
实质审查、审核、联合评审、测试所需时间不计入审核时限。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_30a0141263f9_18 := remaining .workday 20
theorem rule_30a0141263f9_18 (used : Nat) :
    (∃ r : Int, check_30a0141263f9_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_30a0141263f9_18 .workday 19, check_30a0141263f9_18 .workday 20, check_30a0141263f9_18 .workday 21, check_30a0141263f9_18 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第二十九条　鉴定委托事项有下列情形之一，司法鉴定机构不得接受委托：
（一）委托鉴定事项超出业务范围的；
（二）违反鉴定委托程序的；
（三）鉴定用途不合法或者违背公序良俗的；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术操作规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）法律、法规规定的其他情形。
任一情形 · 「鉴定委托事项有下列情形之一，司法鉴定机构不得接受委托：」
-/
def check_30a0141263f9_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_30a0141263f9_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_30a0141263f9_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_30a0141263f9_29, and_assoc]
example : (check_30a0141263f9_29 false false false false false false false, check_30a0141263f9_29 false false false false false false true, check_30a0141263f9_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十一条　个人、法人或者其他组织未经依法登记实施本条例第九条规定的司法鉴定活动的，由省人民政府司法行政部门责令停止违法活动，没收违法所得，对个人并处一万元以上十万元以下的罚款，对法人或者其他组织并处五万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_30a0141263f9_61 := inBand 1000000 10000000
theorem rule_30a0141263f9_61 (fen : Nat) :
    check_30a0141263f9_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_30a0141263f9_61 999999, check_30a0141263f9_61 1000000, check_30a0141263f9_61 10000000, check_30a0141263f9_61 10000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十三条　司法鉴定机构有下列情形之一，由省人民政府司法行政部门责令改正，给予警告，可以并处五万元以上五十万元以下的罚款；情节严重的，给予三个月以上一年以下的停业处罚；有违法所得的，没收违法所得：
（一）违反保密规定的；
（二）违反回避规定的；
（三）未经登记设立分支机构的；
（四）登记事项发生变化，未依法申请变更登记的；
（五）协助他人骗取登记或者为他人骗取登记提供便利的；
（六）无正当理由拒绝接受司法鉴定委托的；
（七）违反司法鉴定收费管理规定的；
（八）未对鉴定过程或者鉴定材料提取、接收、保管、使用、销毁、退回过程进行记录，或者记录不真实、记录存在重大遗漏的；
（九）未及时通知或者拒绝提供必要条件导致司法鉴定人未能出庭作证的；
（十）违法违规在本机构登记的执业场所以外实施鉴定执业活动的；
（十一）以支付回扣、介绍费或者虚假宣传、恶意诋毁其他同行业机构和人员等不正当手段招揽业务的；
（十二）不按规定归档、未妥善保管鉴定档案以致损毁或者擅自销毁鉴定档案的；
（十三）法律、法规规定的其他情形。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_30a0141263f9_63 := inBand 5000000 50000000
theorem rule_30a0141263f9_63 (fen : Nat) :
    check_30a0141263f9_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_30a0141263f9_63 4999999, check_30a0141263f9_63 5000000, check_30a0141263f9_63 50000000, check_30a0141263f9_63 50000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十四条　司法鉴定机构有下列情形之一，[由省人民政府司法行政部门给予三个月以上一年以下的停业处罚]{.mark}，[可以]{.mark}并处五万元以上五十万元以下的罚款[；情节严重的，依法吊销许可证件；]{.mark}有违法所得的，没收违法所得[：]{.mark}
（一）将已接受委托的鉴定事项转交他人承办的；
（二）授意或者放任他人在鉴定意见书上冒充司法鉴定人签名的；
（三）授意或者放任司法鉴定人违反鉴定程序、技术操作规范、管理规定的；
（四）组织未经登记的人员开展必须由司法鉴定人实施的鉴定执业活动的；
（五）拒绝接受司法行政部门监督、检查，或者向其提供虚假材料、作出虚假陈述的；
（六）涂改、倒卖、出租、出借司法鉴定许可证，或者出借本机构名义为他人招揽业务的；
（七）法律、法规规定的其他情形。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_30a0141263f9_64 := inBand 5000000 50000000
theorem rule_30a0141263f9_64 (fen : Nat) :
    check_30a0141263f9_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_30a0141263f9_64 4999999, check_30a0141263f9_64 5000000, check_30a0141263f9_64 50000000, check_30a0141263f9_64 50000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十五条　司法鉴定人有下列情形之一，由省人民政府司法行政部门责令改正，给予警告，可以并处五千元以上五万元以下的罚款；情节严重的，给予三个月以上一年以下的停业处罚；有违法所得的，没收违法所得：
（一）违反保密规定的；
（二）违反本条例第三十三条第一款第四项的回避规定的；
（三）违反鉴定程序、技术操作规范、管理规定进行鉴定的；
（四）协助他人骗取登记或者为他人骗取登记提供便利的；
（五）无正当理由不按时、拒绝出具鉴定意见书，或者不按照委托事项进行鉴定的；
（六）因过失出具错误的鉴定意见的；
（七）私下接触诉讼当事人、利害关系人的；
（八）法律、法规规定的其他情形。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_30a0141263f9_65 := inBand 500000 5000000
theorem rule_30a0141263f9_65 (fen : Nat) :
    check_30a0141263f9_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_30a0141263f9_65 499999, check_30a0141263f9_65 500000, check_30a0141263f9_65 5000000, check_30a0141263f9_65 5000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十六条　司法鉴定人有下列情形之一，由省人民政府司法行政部门给予三个月以上一年以下的停业处罚，可以并处五千元以上五万元以下的罚款；情节严重的，[依法吊销许可证件；]{.mark}有违法所得的，没收违法所得：
（一）授意或者放任他人在鉴定意见书上冒充本人签名的；
（二）违规收受鉴定案件当事人、利害关系人财物的；
（三）拒绝接受司法行政部门监督、检查，或者向其提供虚假材料、作出虚假陈述的；
（四）涂改、倒卖、出租、出借司法鉴定人执业证，或者出借个人名义为他人招揽业务的；
（五）法律、法规规定的其他情形。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_30a0141263f9_66 := inBand 500000 5000000
theorem rule_30a0141263f9_66 (fen : Nat) :
    check_30a0141263f9_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_30a0141263f9_66 499999, check_30a0141263f9_66 500000, check_30a0141263f9_66 5000000, check_30a0141263f9_66 5000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第六十八条　司法鉴定机构受到停业或者[吊销许可证件的]{.mark}处罚的，由省人民政府司法行政部门给予机构负责人警告处罚，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_30a0141263f9_68 := inBand 1000000 10000000
theorem rule_30a0141263f9_68 (fen : Nat) :
    check_30a0141263f9_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_30a0141263f9_68 999999, check_30a0141263f9_68 1000000, check_30a0141263f9_68 10000000, check_30a0141263f9_68 10000001) =
    (false, true, true, false) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第七十一条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_30a0141263f9_71 := reached 20220701
theorem rule_30a0141263f9_71 (d : Nat) (h : check_30a0141263f9_71 d) (later : Nat) (le : d ≤ later) :
    check_30a0141263f9_71 later := reached_later h le
example : ¬ check_30a0141263f9_71 20220630 ∧ check_30a0141263f9_71 20220701 := by
  unfold check_30a0141263f9_71 reached
  decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第十七条　承办单位对代表建议、批评和意见应当及时研究。根据职责分工认为需要调整承办单位的，应当自收到代表建议、批评和意见之日起十五个工作日内，向交办单位书面说明情况和理由，不得延误或者自行转办。交办单位同意退回的，应当会同有关方面重新确定承办单位并交办。
代表建议、批评和意见的交办情况应当及时告知代表。代表对交办情况有不同意见的，应当及时向交办单位提出，由交办单位商有关方面做好协调工作。
工作日数余量 · 「自收到代表建议、批评和意见之日起十五个工作日内」
-/
def check_80a74871a5b7_17 := remaining .workday 15
theorem rule_80a74871a5b7_17 (used : Nat) :
    (∃ r : Int, check_80a74871a5b7_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_80a74871a5b7_17 .workday 14, check_80a74871a5b7_17 .workday 15, check_80a74871a5b7_17 .workday 16, check_80a74871a5b7_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第二十三条　承办单位应当自代表建议、批评和意见交办之日起三个月内答复代表；涉及面广、处理难度大或者有其他正当理由需要延长办理答复期限的，应当书面或者在交办单位指定的信息平台上向交办单位提出申请，并向代表说明情况，交办单位同意延期的，承办单位可以延期办理答复，但自交办之日起最长不得超过六个月。需要及时办理的代表建议、批评和意见，交办单位可以根据实际情况确定具体办理答复期限，承办单位应当按期答复代表。
协办单位应当自代表建议、批评和意见交办之日起三十个工作日内研究提出办理意见，送主办单位统一答复代表。主办单位认为协办意见无实质内容或者未说明相关情况的，经本单位负责人同意，可以要求协办单位重新提出协办意见；协办单位应当自收到主办单位要求之日起十个工作日内，重新提出办理意见并送达主办单位。
交办单位交办代表建议、批评和意见，应当按照要求明确交办之日和办理答复期限。
工作日数余量 · 「自代表建议、批评和意见交办之日起三十个工作日内」
-/
def check_80a74871a5b7_23 := remaining .workday 30
theorem rule_80a74871a5b7_23 (used : Nat) :
    (∃ r : Int, check_80a74871a5b7_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_80a74871a5b7_23 .workday 29, check_80a74871a5b7_23 .workday 30, check_80a74871a5b7_23 .workday 31, check_80a74871a5b7_23 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第二十七条　交办单位应当向代表发送代表建议、批评和意见办理情况征询意见表，征询代表对办理工作的意见。代表应当自收到承办单位答复之日起十五个工作日内对办理答复工作作出评价，并将征询意见表送回交办单位，或者按照交办单位要求在指定的信息平台上完成评价。交办单位每年应当公布代表评价总体情况。
人民代表大会常务委员会代表工作机构、乡镇人民代表大会办公室应当加强与代表的沟通联系，采取多种方式听取代表对代表建议、批评和意见办理工作的意见。
工作日数余量 · 「自收到承办单位答复之日起十五个工作日内」
-/
def check_80a74871a5b7_27 := remaining .workday 15
theorem rule_80a74871a5b7_27 (used : Nat) :
    (∃ r : Int, check_80a74871a5b7_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_80a74871a5b7_27 .workday 14, check_80a74871a5b7_27 .workday 15, check_80a74871a5b7_27 .workday 16, check_80a74871a5b7_27 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第四十六条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_80a74871a5b7_46 := reached 20210101
theorem rule_80a74871a5b7_46 (d : Nat) (h : check_80a74871a5b7_46 d) (later : Nat) (le : d ≤ later) :
    check_80a74871a5b7_46 later := reached_later h le
example : ¬ check_80a74871a5b7_46 20201231 ∧ check_80a74871a5b7_46 20210101 := by
  unfold check_80a74871a5b7_46 reached
  decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料的内容包括：备案报告、规范性文件文本、有关修改或者废止的决定、说明、制定规范性文件的主要依据及其他参考资料等，有公布该规范性文件公告的，还应当报送公告。
报送规范性文件备案，应当报送纸质文件和电子文件。纸质文件应当按照规定的格式、数量报送，电子文件应当通过省人民代表大会常务委员会规范性文件备案审查信息平台报送。
每年一月底前，制定机关应当将上一年度制定、修改、废止的规范性文件目录报送备查。
日数余量 · 「自公布之日起三十日内」
-/
def check_b392c501fc4c_11 := remaining .day 30
theorem rule_b392c501fc4c_11 (used : Nat) :
    (∃ r : Int, check_b392c501fc4c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b392c501fc4c_11 .day 29, check_b392c501fc4c_11 .day 30, check_b392c501fc4c_11 .day 31, check_b392c501fc4c_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第十五条　对规范性文件进行审查，发现存在不合法问题，有下列情形之一的，应当提出意见：
（一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利或者增加其义务，增加或者扩充国家机关的权力或者缩减其责任，以及对法定权限以外的其他事项作出规定；
（二）违反上位法规定；
（三）违法设定行政许可、行政处罚、行政强制或者行政收费，或者对法律法规设定的行政许可、行政处罚、行政强制、行政收费违法作出调整或者改变；
（四）违反授权决定，超出授权范围；
（五）违背法定程序；
（六）其他违反法律、法规规定的情形。
任一情形 · 「对规范性文件进行审查，发现存在不合法问题，有下列情形之一的，应当提出意见：」
-/
def check_b392c501fc4c_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b392c501fc4c_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b392c501fc4c_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b392c501fc4c_15, and_assoc]
example : (check_b392c501fc4c_15 false false false false false false, check_b392c501fc4c_15 false false false false false true, check_b392c501fc4c_15 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第十六条　对规范性文件进行审查，发现存在明显不适当问题，有下列情形之一的，应当提出意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）采取的措施与其目的不符合比例原则；
（三）因现实情况发生重大变化而不宜继续施行；
（四）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现存在明显不适当问题，有下列情形之一的，应当提出意见：」
-/
def check_b392c501fc4c_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b392c501fc4c_16 (x1 x2 x3 x4 : Bool) :
    check_b392c501fc4c_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b392c501fc4c_16, and_assoc]
example : (check_b392c501fc4c_16 false false false false, check_b392c501fc4c_16 false false false true, check_b392c501fc4c_16 true false false false) =
    (false, true, true) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第三十条　制定机关未按照书面审查意见或者处理计划对规范性文件予以修改、废止的，县级以上人民代表大会有关的专门委员会、常务委员会工作机构可以依法提出下列议案、建议，由主任会议决定提请常务委员会会议审议决定：
（一）确认有关规范性文件违反法律、法规等规定，要求制定机关限期修改或者废止；
（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；
（三）依法予以撤销。
常务委员会会议对撤销规范性文件的议案、建议进行审议时，制定机关应当派有关负责人员到会听取意见，回答询问；常务委员会会议经过审议，认为应予撤销的，应当作出撤销该规范性文件的决定并向社会公布。
常务委员会会议要求修改、废止、清理规范性文件的，制定机关应当及时处理，并在处理后三十日内向本级人大常委会书面报告处理情况。
日数余量 · 「三十日内」
-/
def check_b392c501fc4c_30 := remaining .day 30
theorem rule_b392c501fc4c_30 (used : Nat) :
    (∃ r : Int, check_b392c501fc4c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b392c501fc4c_30 .day 29, check_b392c501fc4c_30 .day 30, check_b392c501fc4c_30 .day 31, check_b392c501fc4c_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第三十二条　县级以上人民代表大会有关的专门委员会、常务委员会工作机构在规范性文件审查结束后的三十日内，应当将审查情况向提出审查要求的国家机关或者提出审查建议的有关机关、组织和公民反馈，并可以向社会公开。
日数余量 · 「三十日内」
-/
def check_b392c501fc4c_32 := remaining .day 30
theorem rule_b392c501fc4c_32 (used : Nat) :
    (∃ r : Int, check_b392c501fc4c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b392c501fc4c_32 .day 29, check_b392c501fc4c_32 .day 30, check_b392c501fc4c_32 .day 31, check_b392c501fc4c_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第五十条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_b392c501fc4c_50 := reached 20240901
theorem rule_b392c501fc4c_50 (d : Nat) (h : check_b392c501fc4c_50 d) (later : Nat) (le : d ≤ later) :
    check_b392c501fc4c_50 later := reached_later h le
example : ¬ check_b392c501fc4c_50 20240831 ∧ check_b392c501fc4c_50 20240901 := by
  unfold check_b392c501fc4c_50 reached
  decide

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文
第二十二条　本规定自2017年12月1日起施行。
施行日 · 「本规定自2017年12月1日起施行。」
-/
def check_5feec32a7dcd_22 := reached 20171201
theorem rule_5feec32a7dcd_22 (d : Nat) (h : check_5feec32a7dcd_22 d) (later : Nat) (le : d ≤ later) :
    check_5feec32a7dcd_22 later := reached_later h le
example : ¬ check_5feec32a7dcd_22 20171130 ∧ check_5feec32a7dcd_22 20171201 := by
  unfold check_5feec32a7dcd_22 reached
  decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第五十四条　受理机关收到罢免要求后，应当在二十日内进行调查核实。提出罢免要求的选民符合法定人数的，受理机关应当在三十日内启动罢免程序，并将罢免要求和理由、调查材料和被提出罢免的代表的书面申辩意见印发原选区全体选民。\
选区表决罢免要求，由不设区的市、市辖区、县、自治县人民代表大会常务委员会派有关负责人员主持。\
罢免要求未获通过的，原选区选民在一年之内不得以同样或者类似的理由再次提出罢免要求。
日数余量 · 「二十日内」
-/
def check_de57a38d7235_54 := remaining .day 20
theorem rule_de57a38d7235_54 (used : Nat) :
    (∃ r : Int, check_de57a38d7235_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_de57a38d7235_54 .day 19, check_de57a38d7235_54 .day 20, check_de57a38d7235_54 .day 21, check_de57a38d7235_54 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第二十一条　市场交易活动禁止下列行为：
（一）强买强卖，欺行霸市，迫使他人接受不平等或者不合法的交易条件；
（二）掺杂、掺假、以假充真、以次充好，在商品的质量、性能、规格、技术标准上欺骗消费者；
（三）使用不规范、不合格的计量器具销售商品或者销售商品量不足；
（四）销售或者提供服务不明码标价；
（五）法律、法规禁止的其他违法活动。
禁止行为 · 「市场交易活动禁止下列行为：」
-/
def check_a240eddbb710_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a240eddbb710_21 (x1 x2 x3 x4 x5 : Bool) :
    check_a240eddbb710_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a240eddbb710_21, and_assoc]
example : (check_a240eddbb710_21 false false false false false, check_a240eddbb710_21 false false false false true, check_a240eddbb710_21 true false false false false) =
    (false, true, true) := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第二十四条　市场监督管理部门在监督检查市场时可以行使下列职权：
（一）询问有关人员，要求其如实提供证明材料或者其他有关材料；
（二）查询、复制与违法行为有关的协议、证明、帐册、单据、发票、文件、记录、业务函电和其他资料；
（三）检查与违法违章有关的物品，经县级以上市场监督管理部门负责人同意，可以查封、扣押与违法行为有直接关系的物品。查封、扣押物品时，应当制作清单，妥善保管，并在七日内作出处理决定；对易腐烂变质的物品和鲜活商品，可以先行处理。
日数余量 · 「七日内」
-/
def check_a240eddbb710_24 := remaining .day 7
theorem rule_a240eddbb710_24 (used : Nat) :
    (∃ r : Int, check_a240eddbb710_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a240eddbb710_24 .day 6, check_a240eddbb710_24 .day 7, check_a240eddbb710_24 .day 8, check_a240eddbb710_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第三十条　市场开办者或者市场服务管理机构违反本条例第十四条规定的，由相关主管部门依法责令改正，并处五千元以上二万元以下罚款。
食用农产品市场开办者或者市场服务管理机构违反本条例第十四条规定的，依照《中华人民共和国食品安全法》的规定处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a240eddbb710_30 := inBand 500000 2000000
theorem rule_a240eddbb710_30 (fen : Nat) :
    check_a240eddbb710_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a240eddbb710_30 499999, check_a240eddbb710_30 500000, check_a240eddbb710_30 2000000, check_a240eddbb710_30 2000001) =
    (false, true, true, false) := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第三十一条　经营者违反本条例第二十条、第二十一条规定的，依照有关法律法规的规定给予处罚。法律法规没有规定的，由市场监督管理部门给予警告，责令停业整顿，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a240eddbb710_31 := inBand 100000 1000000
theorem rule_a240eddbb710_31 (fen : Nat) :
    check_a240eddbb710_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a240eddbb710_31 99999, check_a240eddbb710_31 100000, check_a240eddbb710_31 1000000, check_a240eddbb710_31 1000001) =
    (false, true, true, false) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第七条　预售人应当分期或者分单项向主管部门申请商品房预售许可证。
主管部门收到申请后，应当依照本条例规定的预售条件对项目进行核实，自受理申请之日起十日内，对符合条件的项目核发商品房预售许可证，对不符合条件的，应当书面通知申请人并告知不予核发的理由。
商品房预售许可证应当载明预售人的名称和预售商品房项目的坐落位置、楼号、楼层建筑面积数，并附图注明预售商品房项目的坐落位置和楼号。
日数余量 · 「自受理申请之日起十日内」
-/
def check_104061040fa4_7 := remaining .day 10
theorem rule_104061040fa4_7 (used : Nat) :
    (∃ r : Int, check_104061040fa4_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_104061040fa4_7 .day 9, check_104061040fa4_7 .day 10, check_104061040fa4_7 .day 11, check_104061040fa4_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第十三条　受让方与预售人签订项目转让合同之日起三十日内，受让方应当持下列文件到原发证机关变更商品房预售许可证：
（一）商品房项目的转让合同；
（二）原商品房预售许可证；
（三）土地管理和城市规划等部门同意变更的有关证件；
（四）受让方的房地产开发资质证书；
（五）在项目所在地商业银行开设的预售房款专用账户；
（六）法律、法规规定的其他条件的证明材料。
对符合条件的项目，主管部门应当自受理申请之日起十五日内变更商品房预售许可证。
预售人自签订项目转让合同之日起，应当停止预售商品房；受让方未换领商品房预售许可证的，不得预售商品房。
日数余量 · 「三十日内」
-/
def check_104061040fa4_13 := remaining .day 30
theorem rule_104061040fa4_13 (used : Nat) :
    (∃ r : Int, check_104061040fa4_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_104061040fa4_13 .day 29, check_104061040fa4_13 .day 30, check_104061040fa4_13 .day 31, check_104061040fa4_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第二十四条　商品房预购销合同应当载明和约定下列事项：
（一）预售人、预购人和双方的委托代理人姓名（名称）、地址、邮政编码和合法证件号码；
（二）预售人用地依据和预售的商品房的坐落位置；
（三）预购的商品房的实得建筑面积、分摊建筑面积及其所含项目、楼号、楼层、房号和层高；
（四）预购的商品房的价格和代收税费的项目和标准；
（五）交付使用时的实际面积与预售时约定面积差异的处理办法；
（六）付款时间和方式及预购人逾期付款的违约责任；
（七）预售的商品房竣工交付使用的时间及逾期的违约责任；
（八）装修项目、标准和设备品牌、型号、材料规格及违约责任；
（九）基础设施、公共配套建筑的建设标准和运行要求及违约责任；
（十）物业管理事项；
（十一）双方认为需要约定的其他事项。
预售人、预购人和双方的委托代理人的姓名（名称）、地址、邮政编码、联系电话变更时，应当自变更之日起七日内书面通知相关各方。
日数余量 · 「自变更之日起七日内」
-/
def check_104061040fa4_24 := remaining .day 7
theorem rule_104061040fa4_24 (used : Nat) :
    (∃ r : Int, check_104061040fa4_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_104061040fa4_24 .day 6, check_104061040fa4_24 .day 7, check_104061040fa4_24 .day 8, check_104061040fa4_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第三十一条　预购人应当按合同约定的付款时间，将商品房预售款直接存入商品房预售款专用账户，凭银行出具的存款凭证，向预售人换领交款收据。
预售人代预购人办理商品房房地产权证的，预购人可以留百分之十五的商品房价款，其中百分之十的商品房价款在预售的商品房竣工验收之后、交付使用之前支付，百分之五的商品房价款在预售人交付商品房房地产权证时支付。
预购人自己办理商品房房地产权证的，预购人可以留百分之十的商品房价款，在预售人取得商品房项目产权确认证明书并将商品房交付使用之日起十日内支付。
日数余量 · 「十日内」
-/
def check_104061040fa4_31 := remaining .day 10
theorem rule_104061040fa4_31 (used : Nat) :
    (∃ r : Int, check_104061040fa4_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_104061040fa4_31 .day 9, check_104061040fa4_31 .day 10, check_104061040fa4_31 .day 11, check_104061040fa4_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第三十三条　预售人申请商品房预购销合同登记时，应当同时附送银行出具给预购人的首期商品房预售款存入专用账户的凭证。
预售人使用商品房预售款时，银行应当按房地产交易登记机构核准同意支付的数额拨付。
房地产交易登记机构应当自收到预售人使用商品房预售款申请之日起五日内作出答复；对符合本条例第三十条第一款规定的，应当同意其使用；对不同意使用的，应当以书面方式说明理由。
日数余量 · 「自收到预售人使用商品房预售款申请之日起五日内」
-/
def check_104061040fa4_33 := remaining .day 5
theorem rule_104061040fa4_33 (used : Nat) :
    (∃ r : Int, check_104061040fa4_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_104061040fa4_33 .day 4, check_104061040fa4_33 .day 5, check_104061040fa4_33 .day 6, check_104061040fa4_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第三十八条　违反本条例第十七条、第十八条规定，预售人和代理人未向预购人明示法定事项，预购人提出请求仍不明示的，主管部门应当责令改正，予以警告，可以处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_104061040fa4_38 := inBand 50000 200000
theorem rule_104061040fa4_38 (fen : Nat) :
    check_104061040fa4_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_104061040fa4_38 49999, check_104061040fa4_38 50000, check_104061040fa4_38 200000, check_104061040fa4_38 200001) =
    (false, true, true, false) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第四十八条　违反本条例第十一条第一款规定，产生固体废物的重点企业事业单位和其他生产经营者未公开或者未如实公开固体废物污染环境防治信息的，由县级以上人民政府生态环境主管部门责令改正，处十万元以上二十万元以下的罚款，并予以公告。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_1a1749b365d1_48 := inBand 10000000 20000000
theorem rule_1a1749b365d1_48 (fen : Nat) :
    check_1a1749b365d1_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_1a1749b365d1_48 9999999, check_1a1749b365d1_48 10000000, check_1a1749b365d1_48 20000000, check_1a1749b365d1_48 20000001) =
    (false, true, true, false) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第四十九条　违反本条例第二十五条规定，城镇污水处理设施维护运营单位或者污泥处理处置单位未按照规定执行污泥转移联单制度的，由城镇排水主管部门责令停止违法行为，限期改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_1a1749b365d1_49 := inBand 2000000 20000000
theorem rule_1a1749b365d1_49 (fen : Nat) :
    check_1a1749b365d1_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1a1749b365d1_49 1999999, check_1a1749b365d1_49 2000000, check_1a1749b365d1_49 20000000, check_1a1749b365d1_49 20000001) =
    (false, true, true, false) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第五十条　违反本条例第三十一条第一项规定，露天焚烧沥青、油毡、橡胶、轮胎、塑料、皮革、电线电缆、电子废物以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级以上人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
违反本条例第三十一条第二项规定，使用未经生态环境主管部门批准的设施焚烧处理固体废物的，由所在地县级以上人民政府生态环境主管部门责令停止违法行为，消除污染，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
违反本条例第三十一条第三项的规定，使用不符合国家和地方相关技术规范的场所堆放、贮存、处置固体废物的，由所在地县级以上人民政府确定的监督管理部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a1749b365d1_50 := inBand 1000000 10000000
theorem rule_1a1749b365d1_50 (fen : Nat) :
    check_1a1749b365d1_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a1749b365d1_50 999999, check_1a1749b365d1_50 1000000, check_1a1749b365d1_50 10000000, check_1a1749b365d1_50 10000001) =
    (false, true, true, false) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第五十一条　违反本条例第三十五条规定，未按照规定建立和保存危险废物经营情况档案的，由县级以上人民政府生态环境主管部门责令限期改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1a1749b365d1_51 := inBand 500000 5000000
theorem rule_1a1749b365d1_51 (fen : Nat) :
    check_1a1749b365d1_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1a1749b365d1_51 499999, check_1a1749b365d1_51 500000, check_1a1749b365d1_51 5000000, check_1a1749b365d1_51 5000001) =
    (false, true, true, false) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第五十二条　违反本条例有关危险废物污染环境防治的规定，有下列行为之一的，由县级以上人民政府确定的监督管理部门责令停止违法行为，限期改正；拒不改正的，处以一万元以上十万元以下罚款：
（一）违反本条例第三十五条第三款规定，以填埋方式处置危险废物的经营单位终止经营活动后未依法将危险废物经营情况档案移交存档的；
（二）违反本条例第四十三条规定，未建立实验室危险废物分类、登记管理制度的；
（三）违反本条例第四十四条第二款规定，未按照有关规定建设危险废物收集、贮存设施并采取有效防治污染措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1a1749b365d1_52 := inBand 1000000 10000000
theorem rule_1a1749b365d1_52 (fen : Nat) :
    check_1a1749b365d1_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1a1749b365d1_52 999999, check_1a1749b365d1_52 1000000, check_1a1749b365d1_52 10000000, check_1a1749b365d1_52 10000001) =
    (false, true, true, false) := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文
第三十八条　本条例自2018 年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_39cdaeadabad_38 := reached 20180901
theorem rule_39cdaeadabad_38 (d : Nat) (h : check_39cdaeadabad_38 d) (later : Nat) (le : d ≤ later) :
    check_39cdaeadabad_38 later := reached_later h le
example : ¬ check_39cdaeadabad_38 20180831 ∧ check_39cdaeadabad_38 20180901 := by
  unfold check_39cdaeadabad_38 reached
  decide

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文
第十条　人民政府在接到申请书之日起十五日内，凡符合受理条件的，应当受理，并通知申请当事人；不符合受理条件的，应当书面通知申请当事人，并说明不受理的理由。
日数余量 · 「十五日内」
-/
def check_b7e614c390f1_10 := remaining .day 15
theorem rule_b7e614c390f1_10 (used : Nat) :
    (∃ r : Int, check_b7e614c390f1_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b7e614c390f1_10 .day 14, check_b7e614c390f1_10 .day 15, check_b7e614c390f1_10 .day 16, check_b7e614c390f1_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文
第十一条　人民政府应当在受理申请书之日起五日内将申请书的副本发送给另一方当事人。另一方当事人收到申请书副本之日起二十日内，向人民政府提交有关争议的证据材料。
另一方当事人未提交有关争议证据材料的，不影响调处程序的进行。
日数余量 · 「五日内」
-/
def check_b7e614c390f1_11 := remaining .day 5
theorem rule_b7e614c390f1_11 (used : Nat) :
    (∃ r : Int, check_b7e614c390f1_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b7e614c390f1_11 .day 4, check_b7e614c390f1_11 .day 5, check_b7e614c390f1_11 .day 6, check_b7e614c390f1_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第三十四条　征收土地申请经依法批准后，县级以上人民政府应当在收到批准文件之日起十五个工作日内，在拟征收土地所在的乡镇和村、村民小组范围内发布征收土地公告并组织实施，公告期不少于十个工作日，并采取拍照、录像、公证等方式留存记录。公告应当包括下列内容：
（一）征地批准机关、文号、时间、用途和征收范围；
（二）征地补偿安置方案；
（三）征收土地补偿费用以及被征地农民社会保障等费用的支付方式和期限等；
（四）其他需要公告的内容。
工作日数余量 · 「十五个工作日内」
-/
def check_1495b88b4382_34 := remaining .workday 15
theorem rule_1495b88b4382_34 (used : Nat) :
    (∃ r : Int, check_1495b88b4382_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_1495b88b4382_34 .workday 14, check_1495b88b4382_34 .workday 15, check_1495b88b4382_34 .workday 16, check_1495b88b4382_34 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第五十二条　未经批准或者采取欺骗手段骗取批准，非法占用土地的，由县级以上人民政府自然资源主管部门责[令退还非法占用的土地，对违反国土空间规划擅自占用建设用地、未利用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合国土空间规划的，没收在非法占用的土地上新建的建筑物和其他设]{.mark}施，可以并处非法占用土地每平方米一百元以上一千元以下的罚款；对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_1495b88b4382_52 := inBand 10000 100000
theorem rule_1495b88b4382_52 (fen : Nat) :
    check_1495b88b4382_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1495b88b4382_52 9999, check_1495b88b4382_52 10000, check_1495b88b4382_52 100000, check_1495b88b4382_52 100001) =
    (false, true, true, false) := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第二十三条　申请地名命名、更名，应当提交下列材料：
（一）地理实体的性质、位置、规模；
（二）命名、更名的理由；
（三）拟用地名的用字、拼音、含义；
（四）申报单位和有关方面的意见及相关材料。
地名的命名、更名，受理机关自受理申请之日起二十个工作日内作出是否准予许可的决定；但涉及公众利益，需要征求有关方面意见并进行协调的，受理机关自受理申请之日起两个月内作出是否准予许可的决定。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_de589094c9ee_23 := remaining .workday 20
theorem rule_de589094c9ee_23 (used : Nat) :
    (∃ r : Int, check_de589094c9ee_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_de589094c9ee_23 .workday 19, check_de589094c9ee_23 .workday 20, check_de589094c9ee_23 .workday 21, check_de589094c9ee_23 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第三十二条　违反本条例，有下列行为之一的，由当地县级以上地名主管部门按照下列规定处罚：
（一）擅自对地名进行命名、更名的，责令限期改正，逾期不改正的，依法撤销其名称，并处以一千元以上一万元以下罚款；
（二）公开使用未经批准的地名的，责令限期改正，逾期不改正的，处以一千元以上一万元以下罚款；
（三）未按国家规定书写、译写、拼写标准地名的，责令限期改正，逾期不改正的，处以一百元以上五百元以下罚款；
（四）未经地名主管部门审核擅自出版与地名有关的各类图（册）的，责令限期补办手续，逾期不补办的，处以二千元以上一万元以下罚款；未使用标准地名，情节严重的，责令其停止出版和发行，没收出版物，并可处以出版所得两至三倍罚款；
（五）擅自涂改、玷污、遮挡、损坏、移动地名标志，责令限期改正，逾期不改正的，处以五百元以上二千元以下罚款；造成损失的，责令赔偿。
任一情形 · 「违反本条例，有下列行为之一的，由当地县级以上地名主管部门按照下列规定处罚：」
-/
def check_de589094c9ee_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de589094c9ee_32 (x1 x2 x3 x4 x5 : Bool) :
    check_de589094c9ee_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de589094c9ee_32, and_assoc]
example : (check_de589094c9ee_32 false false false false false, check_de589094c9ee_32 false false false false true, check_de589094c9ee_32 true false false false false) =
    (false, true, true) := by decide

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文
第三十二条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_86e00acbdc40_32 := reached 20180701
theorem rule_86e00acbdc40_32 (d : Nat) (h : check_86e00acbdc40_32 d) (later : Nat) (le : d ≤ later) :
    check_86e00acbdc40_32 later := reached_later h le
example : ¬ check_86e00acbdc40_32 20180630 ∧ check_86e00acbdc40_32 20180701 := by
  unfold check_86e00acbdc40_32 reached
  decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第一百零七条　设区的市的地方性法规、自治县的自治条例和单行条例应当在公布后的十五日内将法规的文本及说明送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_a9ef6a47ad76_107 := remaining .day 15
theorem rule_a9ef6a47ad76_107 (used : Nat) :
    (∃ r : Int, check_a9ef6a47ad76_107 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9ef6a47ad76_107 .day 14, check_a9ef6a47ad76_107 .day 15, check_a9ef6a47ad76_107 .day 16, check_a9ef6a47ad76_107 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第一百零八条　地方性法规、自治条例和单行条例公布后的三十日内，省人民代表大会常务委员会应当报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_a9ef6a47ad76_108 := remaining .day 30
theorem rule_a9ef6a47ad76_108 (used : Nat) :
    (∃ r : Int, check_a9ef6a47ad76_108 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a9ef6a47ad76_108 .day 29, check_a9ef6a47ad76_108 .day 30, check_a9ef6a47ad76_108 .day 31, check_a9ef6a47ad76_108 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第五十三条　违反本条例第二十条第一款、第二十三条第一款规定，未在指定的地点分类投放生活垃圾，或者未按分类规定将体积较大的废弃物品预约处理或者投放到专门收集点的，由县级以上人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_f58a6e422c0b_53 := inBand 5000000 50000000
theorem rule_f58a6e422c0b_53 (fen : Nat) :
    check_f58a6e422c0b_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f58a6e422c0b_53 4999999, check_f58a6e422c0b_53 5000000, check_f58a6e422c0b_53 50000000, check_f58a6e422c0b_53 50000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第五十五条　违反本条例第二十八条第一款规定，在运输过程中擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由县级以上人民政府环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，依法代为治理。
违反本条例第二十八条第一款规定，混合收集、运输已分类的生活垃圾，或者在运输过程中滴漏污水的，由县级以上人民政府环境卫生主管部门责令改正，处五万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f58a6e422c0b_55 := inBand 10000000 100000000
theorem rule_f58a6e422c0b_55 (fen : Nat) :
    check_f58a6e422c0b_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f58a6e422c0b_55 9999999, check_f58a6e422c0b_55 10000000, check_f58a6e422c0b_55 100000000, check_f58a6e422c0b_55 100000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第五十六条　违反本条例第三十条第二项规定，生活垃圾处理单位未按照工程技术规范、操作规程、污染控制标准处理生活垃圾或者产生的废水、废气、废渣等的，由县级以上人民政府环境卫生、生态环境等有关部门根据职责分工，责令限期改正，处三万元以上十万元以下的罚款。法律法规有处罚规定的，按照其规定处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f58a6e422c0b_56 := inBand 3000000 10000000
theorem rule_f58a6e422c0b_56 (fen : Nat) :
    check_f58a6e422c0b_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f58a6e422c0b_56 2999999, check_f58a6e422c0b_56 3000000, check_f58a6e422c0b_56 10000000, check_f58a6e422c0b_56 10000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第五十七条　违反本条例第三十八条规定，新建、改建、扩建建设项目的配套生活垃圾分类投放、收集、转运设施未达到规划设计要求即投入使用，或者未与主体工程、首期工程同时交付使用的，由县级以上人民政府自然资源、生态环境、环境卫生等有关部门根据职责分工，责令改正，处二十万元以上一百万元以下的罚款，拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_f58a6e422c0b_57 := inBand 20000000 100000000
theorem rule_f58a6e422c0b_57 (fen : Nat) :
    check_f58a6e422c0b_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_f58a6e422c0b_57 19999999, check_f58a6e422c0b_57 20000000, check_f58a6e422c0b_57 100000000, check_f58a6e422c0b_57 100000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第三十一条　规划许可或者审批事项批准后十五日内，许可或者审批机关应当在政府网站进行公告，可供查询。
日数余量 · 「十五日内」
-/
def check_af315c3996bd_31 := remaining .day 15
theorem rule_af315c3996bd_31 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_af315c3996bd_31 .day 14, check_af315c3996bd_31 .day 15, check_af315c3996bd_31 .day 16, check_af315c3996bd_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第四十六条　建设工程竣工后，建设单位或者个人应当持建设工程规划许可证、建设工程验线证明文件以及具有相应测绘资质的单位出具的测绘报告等材料，向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府申请规划条件核实。
城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府应当自受理申请之日起二十个工作日内办理核实手续；不予办理核实手续的，应当书面告知理由。
建设工程未办理规划条件核实的，建设单位或者个人不得组织竣工验收，产权登记机关不予办理产权登记手续。
建设单位或者个人应当在竣工验收后六个月内向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府报送有关竣工验收资料。城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府应当将竣工验收资料交由城乡规划建设档案馆归档。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_af315c3996bd_46 := remaining .workday 20
theorem rule_af315c3996bd_46 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_af315c3996bd_46 .workday 19, check_af315c3996bd_46 .workday 20, check_af315c3996bd_46 .workday 21, check_af315c3996bd_46 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第五十条　在村庄规划确定的建设用地范围内使用集体所有土地进行乡镇企业、公共设施、公益事业和其他工程建设的，建设单位或者个人应当向镇人民政府提交如下材料：
（一）建设项目批准、核准文件；
（二）由村民委员会出具的书面意见；
（三）建设工程设计方案；
（四）法律、法规规定的其他材料。
建设项目需要占用农用地的，申请办理乡村建设规划许可证应当提供农用地转用证明。
省人民政府指定的镇人民政府应当自收到申请材料之日起二十个工作日内作出是否许可的决定；不予许可的，应当书面告知理由。
其他镇人民政府应当自受理申请材料之日起十个工作日内提出审查意见，报城市、县人民政府城乡规划主管部门。城市、县人民政府城乡规划主管部门应当自收到申请材料和镇人民政府的审查意见之日起二十个工作日内作出是否许可的决定。
乡村建设规划许可证应当载明建设项目位置、建设范围、建设规模和主要功能等内容。建设单位或者个人在取得乡村建设规划许可证后，应当在一年内办理用地审批手续和施工许可手续。
工作日数余量 · 「自收到申请材料之日起二十个工作日内」
-/
def check_af315c3996bd_50 := remaining .workday 20
theorem rule_af315c3996bd_50 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_af315c3996bd_50 .workday 19, check_af315c3996bd_50 .workday 20, check_af315c3996bd_50 .workday 21, check_af315c3996bd_50 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第五十一条　在村庄规划确定的宅基地范围内建设农村村民住宅的，应当持村民委员会签署的书面同意意见、土地使用证明、住宅设计图件等材料，向镇人民政府提出申请，由镇人民政府报城市、县人民政府城乡规划主管部门核发乡村建设规划许可证。
镇人民政府应当自受理申请材料之日起五个工作日内将申请材料报送城市、县人民政府城乡规划主管部门。城市、县人民政府城乡规划主管部门应当自收到申请材料之日起二十个工作日内作出是否许可的决定，并告知镇人民政府。
城市、县人民政府城乡规划主管部门可以委托镇人民政府核发本条规定的乡村建设规划许可证。
工作日数余量 · 「自受理申请材料之日起五个工作日内」
-/
def check_af315c3996bd_51 := remaining .workday 5
theorem rule_af315c3996bd_51 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_af315c3996bd_51 .workday 4, check_af315c3996bd_51 .workday 5, check_af315c3996bd_51 .workday 6, check_af315c3996bd_51 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第五十二条　建设单位或者个人应当按照乡村建设规划许可的内容进行建设，不得擅自变更；需要变更的，应当经原许可机关批准。
取得乡村建设规划许可证的建设工程开工前，建设单位或者个人应当向城市、县人民政府城乡规划主管部门申请验线。城乡规划主管部门应当自受理申请之日起十个工作日内进行验线。未经验线，建设工程不得开工。
乡村建设项目竣工后，建设单位或者个人应当就建设工程是否符合乡村建设规划许可的内容，向城市、县人民政府城乡规划主管部门申请核实。
城市、县人民政府城乡规划主管部门可以委托镇人民政府对农村村民自建住宅进行规划验线和核实。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_af315c3996bd_52 := remaining .workday 10
theorem rule_af315c3996bd_52 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_af315c3996bd_52 .workday 9, check_af315c3996bd_52 .workday 10, check_af315c3996bd_52 .workday 11, check_af315c3996bd_52 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第八十五条　违反本条例第六十四条规定，擅自拆除纳入保护名录的历史建筑，由城市、县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_af315c3996bd_85 := inBand 20000000 50000000
theorem rule_af315c3996bd_85 (fen : Nat) :
    check_af315c3996bd_85 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_af315c3996bd_85 19999999, check_af315c3996bd_85 20000000, check_af315c3996bd_85 50000000, check_af315c3996bd_85 50000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第八十七条　城乡规划主管部门作出责令停止建设的决定后，建设单位或者个人不停止建设的，城乡规划主管部门应当立即向本级人民政府报告。城市、县人民政府应当自收到报告之日起五个工作日内书面责成有关部门采取查封施工现场等措施。
城乡规划主管部门作出责令限期拆除的决定后，建设单位或者个人逾期不拆除且未申请行政复议、提起行政诉讼的，城乡规划主管部门应当立即向本级人民政府报告。城市、县人民政府应当自收到报告之日起十五个工作日内书面责成有关部门依法强制拆除，强制拆除的费用由违法行为人承担。
工作日数余量 · 「自收到报告之日起五个工作日内」
-/
def check_af315c3996bd_87 := remaining .workday 5
theorem rule_af315c3996bd_87 (used : Nat) :
    (∃ r : Int, check_af315c3996bd_87 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_af315c3996bd_87 .workday 4, check_af315c3996bd_87 .workday 5, check_af315c3996bd_87 .workday 6, check_af315c3996bd_87 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第二十二条　城市规划行政主管部门受理建设用地规划许可申请和建设工程规划许可申请后，应当将有关申请事项予以公示。
城市规划行政主管部门审查建设用地规划许可申请和建设工程规划许可申请，公示发现许可事项直接关系他人重大利益的，应当告知该利害关系人。申请人、利害关系人有权进行陈述和申辩。城市规划行政主管部门应当听取申请人、利害关系人的意见。
城市规划行政主管部门在依法核发建设用地规划许可证或者建设工程规划许可证后，应当自核发之日起十五日内通过信息网络、设置公示栏公示等方式向社会公布核发结果。
公民、法人和其他组织可以向城市规划行政主管部门查询许可证及其依据的控制性详细规划的具体内容。
日数余量 · 「自核发之日起十五日内」
-/
def check_dca7ece526e2_22 := remaining .day 15
theorem rule_dca7ece526e2_22 (used : Nat) :
    (∃ r : Int, check_dca7ece526e2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_dca7ece526e2_22 .day 14, check_dca7ece526e2_22 .day 15, check_dca7ece526e2_22 .day 16, check_dca7ece526e2_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第二十三条　城市规划行政主管部门受理公民、法人和其他组织对违反控制性详细规划行为的举报后，应当及时处理，并自接到举报材料之日起十五日内将处理情况以书面、信息网络等形式回复举报人。
公民、法人和其他组织认为城市规划行政主管部门违反控制性详细规划，核发建设用地规划许可证或者建设工程规划许可证的，可以向同级人民政府或者上级城市规划行政主管部门举报，同级人民政府或者上级城市规划行政主管部门应当及时处理，并在接到举报材料之日起三十日内将处理情况以书面、信息网络等形式回复举报人。
日数余量 · 「自接到举报材料之日起十五日内」
-/
def check_dca7ece526e2_23 := remaining .day 15
theorem rule_dca7ece526e2_23 (used : Nat) :
    (∃ r : Int, check_dca7ece526e2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_dca7ece526e2_23 .day 14, check_dca7ece526e2_23 .day 15, check_dca7ece526e2_23 .day 16, check_dca7ece526e2_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第二十六条　城市规划行政主管部门有下列情形之一的，由同级人民政府或者上一级城市规划行政主管部门责令改正，并依法追究主管领导和直接责任人的责任：
（一）违反本条例第十条规定，将控制性详细规划编制工作交由不具备相应资质的编制单位承担的；
（二）未按照本条例第十三条、第十四条规定听取公众意见的；
（三）违反本条例第十五条规定，未将控制性详细规划草案及审查意见提交城市规划委员会审议，或者未征求上一级城市规划行政主管部门意见的；
（四）违反本条例第十八条第二款规定拒绝公民、法人和其他组织查阅控制性详细规划档案的；
（五）违反本条例第二十一条规定，擅自调整控制性详细规划的；
（六）违反本条例第二十三条规定，受理举报后不处理，或者不及时处理的。
任一情形 · 「城市规划行政主管部门有下列情形之一的，由同级人民政府或者上一级城市规划行政主管部门责令改正，并依法追究主管领导和直接责任人的责任：」
-/
def check_dca7ece526e2_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dca7ece526e2_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dca7ece526e2_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dca7ece526e2_26, and_assoc]
example : (check_dca7ece526e2_26 false false false false false false, check_dca7ece526e2_26 false false false false false true, check_dca7ece526e2_26 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十条　经批准迁移树木的，申请人应当落实树木迁移地点，承担迁移和养护费用，采取保护措施，并于迁移完成后十五日内将迁移数量、树种、胸径、移植地点和养护管理等信息资料报批准迁移的城市绿化主管部门。
城市绿化主管部门应当指导和监督迁移树木的养护和管理。树木迁移后一年内未成活的，城市绿化主管部门应当督促申请人补植相应的树木。
日数余量 · 「十五日内」
-/
def check_1048d414593e_30 := remaining .day 15
theorem rule_1048d414593e_30 (used : Nat) :
    (∃ r : Int, check_1048d414593e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1048d414593e_30 .day 14, check_1048d414593e_30 .day 15, check_1048d414593e_30 .day 16, check_1048d414593e_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十一条　因抢险救灾、处理突发事件等紧急情况，需要临时占用绿地或者迁移、砍伐树木的，可以先行实施。相关单位应当在险情排除后五日内补办相关手续，具体办法由省人民政府城市绿化主管部门另行制定。
日数余量 · 「五日内」
-/
def check_1048d414593e_31 := remaining .day 5
theorem rule_1048d414593e_31 (used : Nat) :
    (∃ r : Int, check_1048d414593e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1048d414593e_31 .day 4, check_1048d414593e_31 .day 5, check_1048d414593e_31 .day 6, check_1048d414593e_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十三条　在城市绿地内，禁止下列行为：
（一）刻划、敲钉、折枝、剥损树皮等损坏树木的；
（二）损坏树木支架、栏杆、花基、供排水等绿化设施的；
（三）以树承重、就树搭建的；
（四）倾倒、排放有毒有害物质的；
（五）违规停放机动车辆、堆放杂物的；
（六）非法采石、取土的；
（七）以水泥、沥青等硬化树穴的；
（八）违反有关规范截除树木主干、去除树冠、破坏树木根系的；
（九）其他破坏城市绿地及其设施和绿化植物的行为。
禁止行为 · 「在城市绿地内，禁止下列行为：」
-/
def check_1048d414593e_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1048d414593e_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1048d414593e_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1048d414593e_33, and_assoc]
example : (check_1048d414593e_33 false false false false false false false false false, check_1048d414593e_33 false false false false false false false false true, check_1048d414593e_33 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十九条　违反本条例第二十八条第一款规定，未经批准砍伐、迁移树木的，由县级以上人民政府城市绿化主管部门责令停止侵害，可以处每株二千元以上二万元以下罚款；造成损失的，应当负赔偿责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例第三十二条第一款规定，砍伐或者擅自迁移、修剪古树名木的，按照《广东省森林保护管理条例》的有关规定处理。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1048d414593e_39 := inBand 200000 2000000
theorem rule_1048d414593e_39 (fen : Nat) :
    check_1048d414593e_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1048d414593e_39 199999, check_1048d414593e_39 200000, check_1048d414593e_39 2000000, check_1048d414593e_39 2000001) =
    (false, true, true, false) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第四十条　违反本条例第三十三条规定的，由县级以上人民政府城市绿化主管部门责令停止侵害，并按照以下规定予以处罚；造成损失的，应当负赔偿责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项至第七项和第九项规定的，可以处二百元以上二千元以下罚款；导致树木死亡的，可以处每株一千元以上一万元以下罚款；
（二）违反第八项规定的，可以处每株一千元以上一万元以下罚款；导致树木死亡的，可以处每株二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1048d414593e_40 := inBand 20000 200000
theorem rule_1048d414593e_40 (fen : Nat) :
    check_1048d414593e_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1048d414593e_40 19999, check_1048d414593e_40 20000, check_1048d414593e_40 200000, check_1048d414593e_40 200001) =
    (false, true, true, false) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第四十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1048d414593e_42 := reached 20240101
theorem rule_1048d414593e_42 (d : Nat) (h : check_1048d414593e_42 d) (later : Nat) (le : d ≤ later) :
    check_1048d414593e_42 later := reached_later h le
example : ¬ check_1048d414593e_42 20231231 ∧ check_1048d414593e_42 20240101 := by
  unfold check_1048d414593e_42 reached
  decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文
第六条　房屋有下列情形之一的，不得出租：
（一）未取得产权或者经营管理权的；
（二）产权有争议或者产权受到限制的；
（三）不可分割的共有房屋未取得其他共有人同意的；
（四）属违章建筑的；
（五）不符合安全标准的；
（六）法律、法规禁止的。
任一情形 · 「房屋有下列情形之一的，不得出租：」
-/
def check_82befb60cb79_6 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_82befb60cb79_6 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_82befb60cb79_6 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_82befb60cb79_6, and_assoc]
example : (check_82befb60cb79_6 false false false false false false, check_82befb60cb79_6 false false false false false true, check_82befb60cb79_6 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文
第二十条　承租人有下列行为之一的，出租人有权要求赔偿因此造成的损失，并且可以解除租赁合同：
（一）利用房屋进行非法活动的；
（二）擅自改变房屋结构或者约定用途的；
（三）擅自将房屋转租或者转借给第三人的；
（四）拖欠租金达六个月以上的。
任一情形 · 「承租人有下列行为之一的，出租人有权要求赔偿因此造成的损失，并且可以解除租赁合同：」
-/
def check_82befb60cb79_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_82befb60cb79_20 (x1 x2 x3 x4 : Bool) :
    check_82befb60cb79_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_82befb60cb79_20, and_assoc]
example : (check_82befb60cb79_20 false false false false, check_82befb60cb79_20 false false false true, check_82befb60cb79_20 true false false false) =
    (false, true, true) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第六十五条　违反本条例第十八条规定，重点大气污染物排放浓度未按照要求达到超低排放要求的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_2365ca7868c5_65 := inBand 10000000 100000000
theorem rule_2365ca7868c5_65 (fen : Nat) :
    check_2365ca7868c5_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_2365ca7868c5_65 9999999, check_2365ca7868c5_65 10000000, check_2365ca7868c5_65 100000000, check_2365ca7868c5_65 100000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第六十六条　违反本条例第十九条第二款规定，在集中供热管网覆盖地区，新建、扩建燃用煤炭、重油、渣油、生物质等分散供热锅炉，或者未按照规定拆除已建成的不能达标排放的供热锅炉的，由生态环境主管部门没收、拆除供热锅炉，并处十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_2365ca7868c5_66 := inBand 10000000 20000000
theorem rule_2365ca7868c5_66 (fen : Nat) :
    check_2365ca7868c5_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_2365ca7868c5_66 9999999, check_2365ca7868c5_66 10000000, check_2365ca7868c5_66 20000000, check_2365ca7868c5_66 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
