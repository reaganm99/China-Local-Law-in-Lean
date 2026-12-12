import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文
第五十一条　违反本条例第十六条第五款规定，擅自迁移或者拆除预先保护对象的，由区人民政府或者江北新区管理机构确定的行政执法主体责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819cf9f396019db841c818642f := inBand 1000000 5000000
theorem rule_ff8081819cf9f396019db841c818642f (fen : Nat) :
    fine_ff8081819cf9f396019db841c818642f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819cf9f396019db841c818642f 999999, fine_ff8081819cf9f396019db841c818642f 1000000, fine_ff8081819cf9f396019db841c818642f 5000000, fine_ff8081819cf9f396019db841c818642f 5000001) =
    (false, true, true, false) := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第三十五条　违反本条例第二十四条规定的，由文化遗产保护行政主管部门责令停止违法行为，有违法所得的，没收违法所得，并处一万元以上五万元以下罚款；造成城墙损坏后果尚不构成犯罪的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127cd8b440d9e := inBand 1000000 5000000
theorem rule_4028abcc61277793016127cd8b440d9e (fen : Nat) :
    fine_4028abcc61277793016127cd8b440d9e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127cd8b440d9e 999999, fine_4028abcc61277793016127cd8b440d9e 1000000, fine_4028abcc61277793016127cd8b440d9e 5000000, fine_4028abcc61277793016127cd8b440d9e 5000001) =
    (false, true, true, false) := by decide

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文
第二十三条　临时占用中小学、幼儿园规划用地的，由市规划行政主管部门征求市教育行政主管部门意见后核发临时建设用地规划许可证，市国土资源行政主管部门办理临时用地手续。禁止在批准临时占用的土地上建设永久性的建筑物、构筑物及其他设施。临时用地使用期限届满，或者在使用期间因建设需要另作安排的，使用单位或者个人应当在三十日内恢复原状，归还用地。
期限余量 · 「三十日内」
-/
def left_ff8080816eb1afb8016ec0009efe6781 := remaining .day 30
theorem rule_ff8080816eb1afb8016ec0009efe6781 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0009efe6781 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec0009efe6781 .day 29, left_ff8080816eb1afb8016ec0009efe6781 .day 30, left_ff8080816eb1afb8016ec0009efe6781 .day 31, left_ff8080816eb1afb8016ec0009efe6781 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文
第二十七条　无经营许可证或者车辆营运证的单位和个人在风景区内从事营运活动的，由风景区管理机构予以制止，受市客运管理部门委托没收其违法所得，并处以五千元以上二万元以下罚款。
机动货车、重型车辆擅自进入风景区的，风景区管理机构有权予以制止，并交由公安机关交通管理部门依法处罚。
无导游证人员在风景区内从事揽客导游活动的，经风景区管理机构教育、劝阻仍不改正的，交由旅游管理部门依法处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161284c32870aff := inBand 500000 2000000
theorem rule_4028abcc612777930161284c32870aff (fen : Nat) :
    fine_4028abcc612777930161284c32870aff fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161284c32870aff 499999, fine_4028abcc612777930161284c32870aff 500000, fine_4028abcc612777930161284c32870aff 2000000, fine_4028abcc612777930161284c32870aff 2000001) =
    (false, true, true, false) := by decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文
第九条　市人大常委会对提请审议的重大事项，应当自收到有关议案或者报告之日起六十日内进行审议。列入年度计划的，按照计划进行审议。
期限余量 · 「自收到有关议案或者报告之日起六十日内」
-/
def left_ff8081818b6b5560018b6ec91c210c65 := remaining .day 60
theorem rule_ff8081818b6b5560018b6ec91c210c65 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b5560018b6ec91c210c65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818b6b5560018b6ec91c210c65 .day 59, left_ff8081818b6b5560018b6ec91c210c65 .day 60, left_ff8081818b6b5560018b6ec91c210c65 .day 61, left_ff8081818b6b5560018b6ec91c210c65 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十五条　业主委员会应当自换届改选小组成立之日起十日内，将其保管的有关财务凭证、业主名册、会议纪要等档案资料、印章及其他属于业主大会所有的财物移交街道办事处（镇人民政府）保管。业主大会、业主委员会依法需要使用上述物品的，街道办事处（镇人民政府）应当及时提供。
街道办事处（镇人民政府）在新一届业主委员会选举产生并办理换届备案手续后十日内，将其保管的前款所述物品移交新一届业主委员会。
业主委员会不按时移交的，街道办事处（镇人民政府）和物业所在地的区、江北新区物业管理行政主管部门应当责令其限期移交；拒不移交的，辖区内的公安机关应当给予协助。
期限余量 · 「自换届改选小组成立之日起十日内」
-/
def left_ff8081819150415e01919d5ba4fb6f37 := remaining .day 10
theorem rule_ff8081819150415e01919d5ba4fb6f37 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e01919d5ba4fb6f37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150415e01919d5ba4fb6f37 .day 9, left_ff8081819150415e01919d5ba4fb6f37 .day 10, left_ff8081819150415e01919d5ba4fb6f37 .day 11, left_ff8081819150415e01919d5ba4fb6f37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第十三条　单位名称、地址、法定代表人和职工姓名、身份证号码等与住房公积金管理相关信息发生变更的，单位或者职工应当自变更之日起三十日内到管理中心办理变更登记。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc61277793016127dac31419a5 := remaining .day 30
theorem rule_4028abcc61277793016127dac31419a5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dac31419a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127dac31419a5 .day 29, left_4028abcc61277793016127dac31419a5 .day 30, left_4028abcc61277793016127dac31419a5 .day 31, left_4028abcc61277793016127dac31419a5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文
第十二条　体育经营者采用发行单用途预付卡、预收费等方式开展经营活动的，应当与消费者签订书面合同。鼓励使用由省商务部门会同省市场监督管理部门制定的单用途预付卡合同示范文本。
体育经营者应当将预收资金存入专用账户，不得通过体育经营者以外的账户收取经营活动有关款项，不得将预收资金用于借贷等主营业务以外的支出。
体育经营者发行单用途预付卡，应当遵守国家和省有关规定，以书面形式告知消费者预收资金用途和管理方式、余额查询渠道、退费办法、经营场地剩余租赁期限等内容，提示预付费风险，并于发行后三十日内向区、江北新区体育行政部门备案。以总公司、母公司名义或者通过网络平台发行在本市使用的单用途预付卡，参照本款规定备案。
鼓励发行单用途预付卡的体育经营者通过公证提存、保险担保、银行保函等方式增强经营信用。
期限余量 · 「三十日内」
-/
def left_ff80818198a7ecd40198f37e1a100afe := remaining .day 30
theorem rule_ff80818198a7ecd40198f37e1a100afe (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198f37e1a100afe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd40198f37e1a100afe .day 29, left_ff80818198a7ecd40198f37e1a100afe .day 30, left_ff80818198a7ecd40198f37e1a100afe .day 31, left_ff80818198a7ecd40198f37e1a100afe .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第五十条　违反本条例第十四条第二款规定，已建节水设施的产权单位或者管理单位未按照规定维护、更新、改造节水设施，或者擅自停止使用节水设施的，由供节水行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd4017588060bbd50cd := inBand 1000000 5000000
theorem rule_ff80808175265dd4017588060bbd50cd (fen : Nat) :
    fine_ff80808175265dd4017588060bbd50cd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd4017588060bbd50cd 999999, fine_ff80808175265dd4017588060bbd50cd 1000000, fine_ff80808175265dd4017588060bbd50cd 5000000, fine_ff80808175265dd4017588060bbd50cd 5000001) =
    (false, true, true, false) := by decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文
第五十七条　在技术转移活动中，采取欺骗手段，骗取项目、补贴、奖励和荣誉称号、诈骗钱财、非法牟利的，由科学技术行政部门和有关行政部门撤销立项，追回补贴、奖励，撤销荣誉称号，没收违法所得，可处以一千元以上三万元以下罚款。给他人造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_4028abcc612777930161288d75f443db := inBand 100000 3000000
theorem rule_4028abcc612777930161288d75f443db (fen : Nat) :
    fine_4028abcc612777930161288d75f443db fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_4028abcc612777930161288d75f443db 99999, fine_4028abcc612777930161288d75f443db 100000, fine_4028abcc612777930161288d75f443db 3000000, fine_4028abcc612777930161288d75f443db 3000001) =
    (false, true, true, false) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第二十八条　出租汽车经营权期限届满三个月前，出租汽车经营者需要继续运营的，应当向交通运输行政主管部门提出申请。交通运输行政主管部门应当自受理申请之日起三十日内根据申请人的经营条件、服务质量、经营信誉和车辆更型标准等决定是否准予延续。不予延续的，应当书面说明理由。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc61277793016127c3c5b204a9 := remaining .day 30
theorem rule_4028abcc61277793016127c3c5b204a9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c3c5b204a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c3c5b204a9 .day 29, left_4028abcc61277793016127c3c5b204a9 .day 30, left_4028abcc61277793016127c3c5b204a9 .day 31, left_4028abcc61277793016127c3c5b204a9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文
第二十八条　违反本条例第十条规定，擅自设置平面交叉道口或者与公路搭接的，由交通部门责令其限期改正，处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128927102490f := inBand 500000 5000000
theorem rule_4028abcc61277793016128927102490f (fen : Nat) :
    fine_4028abcc61277793016128927102490f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128927102490f 499999, fine_4028abcc61277793016128927102490f 500000, fine_4028abcc61277793016128927102490f 5000000, fine_4028abcc61277793016128927102490f 5000001) =
    (false, true, true, false) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第十三条　饲养出生未满九十日的幼犬，应当自饲养之日起十日内到居住地公安派出所备案。犬只已满九十日的，应当依据本条例规定的程序办理登记手续。
期限余量 · 「自饲养之日起十日内」
-/
def left_4028abcc61277793016127e83f772779 := remaining .day 10
theorem rule_4028abcc61277793016127e83f772779 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e83f772779 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127e83f772779 .day 9, left_4028abcc61277793016127e83f772779 .day 10, left_4028abcc61277793016127e83f772779 .day 11, left_4028abcc61277793016127e83f772779 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第七十二条　养老机构有下列行为之一的，由民政行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）违反本条例第三十二条规定，未与老年人或者其代理人签订养老服务合同的；
（二）违反本条例第三十四条第一款规定，配备人员的资格不符合规定的。
对有前款所列行为之一的养老机构，相关行政主管部门应当中止或者取消优惠扶持待遇。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816fbc57c101703c85a6495499 := inBand 1000000 3000000
theorem rule_ff8080816fbc57c101703c85a6495499 (fen : Nat) :
    fine_ff8080816fbc57c101703c85a6495499 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c101703c85a6495499 999999, fine_ff8080816fbc57c101703c85a6495499 1000000, fine_ff8080816fbc57c101703c85a6495499 3000000, fine_ff8080816fbc57c101703c85a6495499 3000001) =
    (false, true, true, false) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第四十条　违反本条例第二十八条规定，车辆在农村公路上擅自超限行驶的，由县（区）公路管理机构责令停止违法行为，并可以处三千元以上三万元以下罚款。造成农村公路损坏的，应当依法予以赔偿。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127cf2f770f11 := inBand 300000 3000000
theorem rule_4028abcc61277793016127cf2f770f11 (fen : Nat) :
    fine_4028abcc61277793016127cf2f770f11 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127cf2f770f11 299999, fine_4028abcc61277793016127cf2f770f11 300000, fine_4028abcc61277793016127cf2f770f11 3000000, fine_4028abcc61277793016127cf2f770f11 3000001) =
    (false, true, true, false) := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文
第三十二条　违反本条例第二十一条第一项至第五项或者第二十二条规定的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施，处一万元以上五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。其中，个人违反本条例第二十一条第一项、第二项、第五项或者第二十二条规定的，处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818182ee363f0182f16c306f04e7 := inBand 1000000 5000000
theorem rule_ff80818182ee363f0182f16c306f04e7 (fen : Nat) :
    fine_ff80818182ee363f0182f16c306f04e7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818182ee363f0182f16c306f04e7 999999, fine_ff80818182ee363f0182f16c306f04e7 1000000, fine_ff80818182ee363f0182f16c306f04e7 5000000, fine_ff80818182ee363f0182f16c306f04e7 5000001) =
    (false, true, true, false) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文
第六十条　经省人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告予以公布。公告应当载明该地方性法规的制定机关和通过日期、批准机关和批准日期、施行日期。
修改地方性法规的，应当公布新的地方性法规文本。废止地方性法规的，除由其他地方性法规规定废止的以外，应当发布公告予以公布。
地方性法规经公布后，其文本以及草案的说明、审议结果报告等，应当及时在《南京市人民代表大会常务委员会公报》、南京人大网上刊载，并自公布之日起十五日内将文本在《南京日报》上刊载。在《南京市人民代表大会常务委员会公报》上刊载的地方性法规文本为标准文本。
期限余量 · 「自公布之日起十五日内」
-/
def left_ff8081818f19d3bc018f613329eb54f3 := remaining .day 15
theorem rule_ff8081818f19d3bc018f613329eb54f3 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f613329eb54f3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d3bc018f613329eb54f3 .day 14, left_ff8081818f19d3bc018f613329eb54f3 .day 15, left_ff8081818f19d3bc018f613329eb54f3 .day 16, left_ff8081818f19d3bc018f613329eb54f3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文
第三十七条　违反本条例规定，动物屠宰场屠宰依法应当加施标识而没有标识的动物的，由动物卫生监督机构责令改正，可处以五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc61277793016127e83b512775 := inBand 50000 300000
theorem rule_4028abcc61277793016127e83b512775 (fen : Nat) :
    fine_4028abcc61277793016127e83b512775 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc61277793016127e83b512775 49999, fine_4028abcc61277793016127e83b512775 50000, fine_4028abcc61277793016127e83b512775 300000, fine_4028abcc61277793016127e83b512775 300001) =
    (false, true, true, false) := by decide

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文
第二十一条　违反本条例第十二条第一款第二项规定，攀爬南朝陵墓石刻的，由文物主管部门给予警告，可以并处二百元以上五百元以下的罚款。
对违反本条例其他规定的行为，依照《中华人民共和国文物保护法》等法律、法规的有关规定进行处罚；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819b697220019b72195d92540f := inBand 20000 50000
theorem rule_ff8081819b697220019b72195d92540f (fen : Nat) :
    fine_ff8081819b697220019b72195d92540f fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819b697220019b72195d92540f 19999, fine_ff8081819b697220019b72195d92540f 20000, fine_ff8081819b697220019b72195d92540f 50000, fine_ff8081819b697220019b72195d92540f 50001) =
    (false, true, true, false) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第四十四条　违反本条例第二十二条第一款规定，市场经营者未按照规定通知场内经营者或者向社会公告的，由市场监管行政主管部门处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808081752b7d430176d1db74e65971 := inBand 500000 5000000
theorem rule_ff808081752b7d430176d1db74e65971 (fen : Nat) :
    fine_ff808081752b7d430176d1db74e65971 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081752b7d430176d1db74e65971 499999, fine_ff808081752b7d430176d1db74e65971 500000, fine_ff808081752b7d430176d1db74e65971 5000000, fine_ff808081752b7d430176d1db74e65971 5000001) =
    (false, true, true, false) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文
第五十七条　受托方违反本条例第二十二条第二款规定，不具备相应主体资格或者实际贮存、运输、利用、处置能力，或者以利用的名义处置工业固体废物导致污染环境、破坏生态的，由生态环境行政主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081818a1cb709018a24ff766d20df := inBand 10000000 100000000
theorem rule_ff8081818a1cb709018a24ff766d20df (fen : Nat) :
    fine_ff8081818a1cb709018a24ff766d20df fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818a1cb709018a24ff766d20df 9999999, fine_ff8081818a1cb709018a24ff766d20df 10000000, fine_ff8081818a1cb709018a24ff766d20df 100000000, fine_ff8081818a1cb709018a24ff766d20df 100000001) =
    (false, true, true, false) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第三十三条　违反本条例第七条第一款规定，未经考古调查、勘探进行工程建设的，由文物行政主管部门责令改正；造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167df8725834289 := inBand 5000000 50000000
theorem rule_2c90e5bb65c68cfd0167df8725834289 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167df8725834289 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167df8725834289 4999999, fine_2c90e5bb65c68cfd0167df8725834289 5000000, fine_2c90e5bb65c68cfd0167df8725834289 50000000, fine_2c90e5bb65c68cfd0167df8725834289 50000001) =
    (false, true, true, false) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第十六条　经依法批准的地名，市、县地名主管部门应当自批准之日起九十日内向社会公布。
期限余量 · 「自批准之日起九十日内」
-/
def left_4028abcc61277793016128739641318a := remaining .day 90
theorem rule_4028abcc61277793016128739641318a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128739641318a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016128739641318a .day 89, left_4028abcc61277793016128739641318a .day 90, left_4028abcc61277793016128739641318a .day 91, left_4028abcc61277793016128739641318a .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文
第二十一条　民政部门应当自社区居民委员会、村民委员会受理申请之日起三十日内办结审批手续，但是依照本条例公示所需时间不计算在期限内。
申请农村最低生活保障待遇的，经区、县民政部门负责人批准，可以延长十五日办结审批手续。
期限余量 · 「自社区居民委员会、村民委员会受理申请之日起三十日内」
-/
def left_4028abcc6127779301612885a51d3d77 := remaining .day 30
theorem rule_4028abcc6127779301612885a51d3d77 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612885a51d3d77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612885a51d3d77 .day 29, left_4028abcc6127779301612885a51d3d77 .day 30, left_4028abcc6127779301612885a51d3d77 .day 31, left_4028abcc6127779301612885a51d3d77 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第七十条　城市管理相关部门在查处违法行为过程中需要有关部门就专业和技术问题作出解释或者提供专业意见的，有关部门应当自收到协助函件之日起五个工作日内出具书面意见；案情复杂需要延期的，应当以书面形式向城市管理相关部门说明理由并明确答复期限。有关部门提供专业意见依法需要检验、检测、检疫或者鉴定的，所需时间不计算在期限内。
有关部门出具书面意见前需要城市管理相关部门补充资料的，应当在收到协助函件之日起二个工作日内一次性告知城市管理相关部门，补充资料所用时间不计入答复期限。
期限余量 · 「自收到协助函件之日起五个工作日内」
-/
def left_4028abcc61277793016127c3d42d04b9 := remaining .workday 5
theorem rule_4028abcc61277793016127c3d42d04b9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c3d42d04b9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127c3d42d04b9 .workday 4, left_4028abcc61277793016127c3d42d04b9 .workday 5, left_4028abcc61277793016127c3d42d04b9 .workday 6, left_4028abcc61277793016127c3d42d04b9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文
第四十四条　绿化行政主管部门应当会同有关部门定期开展城市绿化资源调查，建立绿化资源档案和绿化信用考核体系，完善绿化管理信息系统。
下列绿化建设、养护和管理等信息应当自形成或者批准之日起二十日内向社会公开:
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序以及依法作出的绿化行政许可决定；
（四）城市绿化监督检查的情况以及处理结果；
（五）其他依法应当公开的信息。
期限余量 · 「自形成或者批准之日起二十日内」
-/
def left_ff8080816eb1afb8016ebfe8fc93626e := remaining .day 20
theorem rule_ff8080816eb1afb8016ebfe8fc93626e (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfe8fc93626e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebfe8fc93626e .day 19, left_ff8080816eb1afb8016ebfe8fc93626e .day 20, left_ff8080816eb1afb8016ebfe8fc93626e .day 21, left_ff8080816eb1afb8016ebfe8fc93626e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第二十九条　违反本条例第十三条第三款、第十四条规定的，责令限期改正，并可以对单位处以五百元以上二千元以下的罚款，对个人处以二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_4028abcc612777930161288dfc9a4456 := inBand 20000 50000
theorem rule_4028abcc612777930161288dfc9a4456 (fen : Nat) :
    fine_4028abcc612777930161288dfc9a4456 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc612777930161288dfc9a4456 19999, fine_4028abcc612777930161288dfc9a4456 20000, fine_4028abcc612777930161288dfc9a4456 50000, fine_4028abcc612777930161288dfc9a4456 50001) =
    (false, true, true, false) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第五十五条　违反本条例第二十七条规定，将火炬燃烧装置作为日常大气污染处理设施的，由生态环境主管部门责令改正，处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a0803b50c419e6 := inBand 50000000 100000000
theorem rule_ff8081819ff541ea01a0803b50c419e6 (fen : Nat) :
    fine_ff8081819ff541ea01a0803b50c419e6 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0803b50c419e6 49999999, fine_ff8081819ff541ea01a0803b50c419e6 50000000, fine_ff8081819ff541ea01a0803b50c419e6 100000000, fine_ff8081819ff541ea01a0803b50c419e6 100000001) =
    (false, true, true, false) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第四十二条　在风景名胜区内从事下列活动，应当经风景名胜区管理机构审核后，依法报有关行政主管部门审批：
（一）新建、改建、扩建建设项目；
（二）挖掘、占用道路、河道；
（三）举办大型游乐、商业展销活动；
（四）设置、张贴商业广告；
（五）法律、法规规定的其他活动。
风景名胜区管理机构接到申请人申请后，应当自受理之日起五个工作日内提出审核意见。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff808081752b7d430176d1bc4957593a := remaining .workday 5
theorem rule_ff808081752b7d430176d1bc4957593a (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176d1bc4957593a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081752b7d430176d1bc4957593a .workday 4, left_ff808081752b7d430176d1bc4957593a .workday 5, left_ff808081752b7d430176d1bc4957593a .workday 6, left_ff808081752b7d430176d1bc4957593a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文
第十四条　举荐人、申报人对区公安机关不予确认决定有异议的，可以自收到该决定之日起十五日内，向市公安机关申请再次确认。
市公安机关应当自收到再次确认申请之日起三十日内，重新进行评审后作出是否确认的决定；情况复杂、争议较大的，应当组织有关部门、专家和群众代表共同进行评审，可以延长至六十日作出是否确认的决定。
期限余量 · 「自收到再次确认申请之日起三十日内」
-/
def left_4028abcc61277793016127c4b8ae058f := remaining .day 30
theorem rule_4028abcc61277793016127c4b8ae058f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4b8ae058f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c4b8ae058f .day 29, left_4028abcc61277793016127c4b8ae058f .day 30, left_4028abcc61277793016127c4b8ae058f .day 31, left_4028abcc61277793016127c4b8ae058f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第五十六条　生产经营单位主要负责人违反本条例第十二条第一款规定，未履行相关安全生产管理职责的，由负有安全生产监督管理职责的部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80818188c8b06b018929165ced45c4 := inBand 2000000 5000000
theorem rule_ff80818188c8b06b018929165ced45c4 (fen : Nat) :
    fine_ff80818188c8b06b018929165ced45c4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80818188c8b06b018929165ced45c4 1999999, fine_ff80818188c8b06b018929165ced45c4 2000000, fine_ff80818188c8b06b018929165ced45c4 5000000, fine_ff80818188c8b06b018929165ced45c4 5000001) =
    (false, true, true, false) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文
第三十条　人民法院、人民检察院、公安机关、行政复议机关、仲裁机构等应当加强案件信息平台建设，依法为辩护、代理律师提供信息查询、案件沟通交流等服务保障。
律师查询与承办法律事务有关的程序性事项，有关部门和单位应当于三个工作日内作出回复。
人民法院、人民检察院、公安机关作出决定或者批准逮捕、变更强制措施、不同意变更强制措施、移送审查起诉、退回补充侦查、改变管辖、提起公诉、延期审理、二审不开庭审理、宣告判决等程序性决定的，应当依法及时告知律师。
期限余量 · 「三个工作日内」
-/
def left_ff808181927f0e7b0192b2fc16647365 := remaining .workday 3
theorem rule_ff808181927f0e7b0192b2fc16647365 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192b2fc16647365 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181927f0e7b0192b2fc16647365 .workday 2, left_ff808181927f0e7b0192b2fc16647365 .workday 3, left_ff808181927f0e7b0192b2fc16647365 .workday 4, left_ff808181927f0e7b0192b2fc16647365 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第二十六条　鉴定委托人、利害关系人对房屋安全鉴定报告有异议的，可以向市房屋安全行政主管部门申请复核。
市房屋安全行政主管部门应当自收到复核申请之日起三十日内组织相关专家进行复核，并由专家出具复核意见。复核意见与鉴定报告一致的，相关费用由申请人承担；复核意见与鉴定报告不一致的，相关费用由原鉴定单位承担。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_4028abcc612777930161282f1183727f := remaining .day 30
theorem rule_4028abcc612777930161282f1183727f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f1183727f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282f1183727f .day 29, left_4028abcc612777930161282f1183727f .day 30, left_4028abcc612777930161282f1183727f .day 31, left_4028abcc612777930161282f1183727f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第三十条　市科学技术行政部门应当将技术市场管理服务的职责、执法依据、执法程序、办事期限、物价部门核定的技术市场服务收费标准等向社会公示。监督检查市技术市场管理机构、技术交易服务机构和技术合同登记机构的管理与服务工作，会同有关部门依法处理技术交易活动中的违法、违规行为。
市科学技术行政部门应当受理自然人、法人和其他组织对违反本条例行为的举报或者投诉，并自收到举报或者投诉之日起十五日内答复举报人或者投诉人；情况复杂需要调查的，答复时间可以延长至三十日。依法由其他部门调查处理的，应当自收到举报或者投诉之日起五日内转送，并告知举报人或者投诉人；有关部门收到转送的举报或者投诉件后，应当认真调查，并将处理结果答复举报人或者投诉人。
期限余量 · 「自收到举报或者投诉之日起五日内」
-/
def left_4028abcc6127779301612826e6e6698c := remaining .day 5
theorem rule_4028abcc6127779301612826e6e6698c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612826e6e6698c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc6127779301612826e6e6698c .day 4, left_4028abcc6127779301612826e6e6698c .day 5, left_4028abcc6127779301612826e6e6698c .day 6, left_4028abcc6127779301612826e6e6698c .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第二十一条　排水管网应当在覆土前委托有资质的测绘单位进行竣工测量，测量资料应当及时汇交管线管理机构。
排水设施建设工程竣工后，建设单位应当依法组织规划核实、竣工验收，竣工验收时应当通知排水行政主管部门参加。未办理规划核实的，不得组织竣工验收。自竣工验收合格之日起十五日内，建设单位应当将竣工图纸、检验报告、竣工验收报告等相关资料报送排水行政主管部门，并将竣工验收相关资料报送城市建设档案机构。
排水设施未经竣工验收或者竣工验收不合格的，不得交付使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_2c90e5bb617a3f0f01618cc9bd0a029e := remaining .day 15
theorem rule_2c90e5bb617a3f0f01618cc9bd0a029e (used : Nat) :
    (∃ r : Int, left_2c90e5bb617a3f0f01618cc9bd0a029e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb617a3f0f01618cc9bd0a029e .day 14, left_2c90e5bb617a3f0f01618cc9bd0a029e .day 15, left_2c90e5bb617a3f0f01618cc9bd0a029e .day 16, left_2c90e5bb617a3f0f01618cc9bd0a029e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文
第二十三条　勘察、设计、施工、监理、供货、咨询、招标代理、征收等相关单位以虚报、冒领、关联交易等手段骗取政府投资建设项目资金的，由审计机关责令建设单位追回，对相关单位给予警告，没收违法所得，并处骗取资金额百分之十以上百分之五十以下罚款；对责任人处以五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127d1592e10fe := inBand 500000 5000000
theorem rule_4028abcc61277793016127d1592e10fe (fen : Nat) :
    fine_4028abcc61277793016127d1592e10fe fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127d1592e10fe 499999, fine_4028abcc61277793016127d1592e10fe 500000, fine_4028abcc61277793016127d1592e10fe 5000000, fine_4028abcc61277793016127d1592e10fe 5000001) =
    (false, true, true, false) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文
第二十三条　综合督导或者专项督导按照下列程序实施：
（一）教育督导机构向被督导单位发出书面督导通知，明确督导内容和要求；
（二）被督导单位被要求自评的，应当在规定时限内提交自评报告和相关书面材料；
（三）成立由三名以上督学组成的督导小组对被督导单位进行现场考察；
（四）督导小组对被督导单位的自评报告、现场考察情况和公众意见进行评议，形成初步督导意见，并向被督导单位反馈；
（五）被督导单位对初步督导意见有异议的，自督导结束之日起十日内向督导机构提交书面申辩意见；
（六）教育督导机构依据初步督导意见，综合分析被督导单位的申辩意见，自督导结束之日起三十日内作出督导意见书，对存在的问题提出限期整改要求；
（七）被督导单位应当根据督导意见书进行整改，并将整改情况在规定时限内向教育督导机构报告，由教育督导机构对整改情况进行核查；
（八）教育督导机构作出教育督导报告。
期限余量 · 「自督导结束之日起三十日内」
-/
def left_2c90e5bb6a291f86016bb718ffca2d22 := remaining .day 30
theorem rule_2c90e5bb6a291f86016bb718ffca2d22 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016bb718ffca2d22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb6a291f86016bb718ffca2d22 .day 29, left_2c90e5bb6a291f86016bb718ffca2d22 .day 30, left_2c90e5bb6a291f86016bb718ffca2d22 .day 31, left_2c90e5bb6a291f86016bb718ffca2d22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第三十条　违反本条例第十九条规定的，由旅游管理部门责令改正；擅自改变旅游线路或者串点、漏点的，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612871c7852fd6 := inBand 100000 1000000
theorem rule_4028abcc6127779301612871c7852fd6 (fen : Nat) :
    fine_4028abcc6127779301612871c7852fd6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612871c7852fd6 99999, fine_4028abcc6127779301612871c7852fd6 100000, fine_4028abcc6127779301612871c7852fd6 1000000, fine_4028abcc6127779301612871c7852fd6 1000001) =
    (false, true, true, false) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第六十条　旅行社、邮轮公司提供邮轮服务资料不符合本条例第三十一条第一款规定的，由旅游行政主管部门责令改正，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161282b3f286e38 := inBand 200000 1000000
theorem rule_4028abcc612777930161282b3f286e38 (fen : Nat) :
    fine_4028abcc612777930161282b3f286e38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc612777930161282b3f286e38 199999, fine_4028abcc612777930161282b3f286e38 200000, fine_4028abcc612777930161282b3f286e38 1000000, fine_4028abcc612777930161282b3f286e38 1000001) =
    (false, true, true, false) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第五十条　未成年人保护委员会办公室应当组织由法学、心理学、社会学等领域专业人员组成的评估小组或者委托社会工作服务机构，对侵害人是否具有监护能力进行调查评估。相关单位和人员应当予以配合并提供相关资料。
调查评估应当在评估小组成立或者机构接受委托后九十日内完成。
调查评估人员应当对调查事项承担保密义务。
期限余量 · 「九十日内」
-/
def left_4028abcc61277793016127cb6a4c0bc0 := remaining .day 90
theorem rule_4028abcc61277793016127cb6a4c0bc0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cb6a4c0bc0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016127cb6a4c0bc0 .day 89, left_4028abcc61277793016127cb6a4c0bc0 .day 90, left_4028abcc61277793016127cb6a4c0bc0 .day 91, left_4028abcc61277793016127cb6a4c0bc0 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文
第十八条　已撤销机构和非常设机构的档案，应当按照综合档案馆接收档案的要求，自机构撤销之日起九十日内向综合档案馆移交。
期限余量 · 「自机构撤销之日起九十日内」
-/
def left_4028abcc61277793016127e98cef28f4 := remaining .day 90
theorem rule_4028abcc61277793016127e98cef28f4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e98cef28f4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016127e98cef28f4 .day 89, left_4028abcc61277793016127e98cef28f4 .day 90, left_4028abcc61277793016127e98cef28f4 .day 91, left_4028abcc61277793016127e98cef28f4 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第二十六条　违反本条例规定，有下列行为之一的，由森林消防管理部门责令限期改正，并可处以罚款；造成损失的，依法承担赔偿责任：
（一）森林防火期内，违反规定携带火种进入林区的，处以十元以上五十元以下罚款；
（二）挪用森林消防设施的、堵塞防火通道的，处以五百元以上一千五百元以下罚款；
（三）破坏森林防火隔离带的，处以一千元以上三千元以下罚款；
（四）违法拆除森林消防设施的，处以二千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc61277793016127e456512358 := inBand 100000 300000
theorem rule_4028abcc61277793016127e456512358 (fen : Nat) :
    fine_4028abcc61277793016127e456512358 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc61277793016127e456512358 99999, fine_4028abcc61277793016127e456512358 100000, fine_4028abcc61277793016127e456512358 300000, fine_4028abcc61277793016127e456512358 300001) =
    (false, true, true, false) := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文
第五十五条　违反本条例第四十八条第一款规定，损毁、擅自占用道路或者公共建筑无障碍设施的，由城市管理行政主管部门依据职权责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
违反本条例第四十八条第二款规定，所有权人或者管理责任人未履行维护管理责任，导致无障碍设施不能正常使用的，由有关行政主管部门按照各自职责责令限期改正；造成使用人人身、财产损害的，无障碍设施的所有权人或管理责任人应当承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181857bca5e018584e1815412f8 := inBand 200000 1000000
theorem rule_ff808181857bca5e018584e1815412f8 (fen : Nat) :
    fine_ff808181857bca5e018584e1815412f8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181857bca5e018584e1815412f8 199999, fine_ff808181857bca5e018584e1815412f8 200000, fine_ff808181857bca5e018584e1815412f8 1000000, fine_ff808181857bca5e018584e1815412f8 1000001) =
    (false, true, true, false) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文
第二十条　规划和自然资源行政主管部门在审查民用建筑规划设计方案时，应当就设计方案是否符合民用建筑节能强制性标准征求同级城乡建设行政主管部门的意见。城乡建设行政主管部门应当自收到征求意见材料之日起十日内反馈意见。
对设计方案不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起十日内」
-/
def left_ff8080816eb1afb8016ec033719f71a7 := remaining .day 10
theorem rule_ff8080816eb1afb8016ec033719f71a7 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec033719f71a7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ec033719f71a7 .day 9, left_ff8080816eb1afb8016ec033719f71a7 .day 10, left_ff8080816eb1afb8016ec033719f71a7 .day 11, left_ff8080816eb1afb8016ec033719f71a7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第四十四条　违反本条例第二十八条第一款规定，擅自在水库集水区域内筑坝拦水蓄水、开沟截流并影响水库集水的，由水行政主管部门责令停止违法行为，采取补救措施，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01953c5fbc815134 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01953c5fbc815134 (fen : Nat) :
    fine_ff808181927f0e7b01953c5fbc815134 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01953c5fbc815134 999999, fine_ff808181927f0e7b01953c5fbc815134 1000000, fine_ff808181927f0e7b01953c5fbc815134 5000000, fine_ff808181927f0e7b01953c5fbc815134 5000001) =
    (false, true, true, false) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第四十五条　违反本条例第十五条第三款规定，规模化畜禽养殖场、屠宰场未采取有效措施造成水环境污染的，由生态环境主管部门责令改正，可以处十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。养殖专业户未采取有效措施造成水环境污染的，由农业农村主管部门责令停止违法行为，处以一千元以上五千元以下罚款。
违反本条例第二十五条第二款规定，工业企业和其他企业事业单位、生产经营者通过雨水排放口排放污水的，由生态环境主管部门责令限期改正，处以五万元以上二十万元以下罚款；通过市政雨水排放口排放生活污水的，由城市管理主管部门或者城市排水管理部门按照各自职责责令停止违法行为，逾期不改正或者造成严重后果的，对单位和个体工商户处以十万元以上二十万元以下罚款，对个人处以二万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a0803ac8bc6ec2 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a0803ac8bc6ec2 (fen : Nat) :
    fine_ff8081819ff54a6401a0803ac8bc6ec2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a0803ac8bc6ec2 99999, fine_ff8081819ff54a6401a0803ac8bc6ec2 100000, fine_ff8081819ff54a6401a0803ac8bc6ec2 500000, fine_ff8081819ff54a6401a0803ac8bc6ec2 500001) =
    (false, true, true, false) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第三十九条　违反本条例规定，有下列情形之一的，由水行政主管部门给予处罚：
（一）未经批准超计划取用温泉的，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销取水许可证；
（二）未安装温泉取水计量设施或者安装的温泉取水计量设施不能正常使用的，或者擅自拆除、更换温泉取水计量设施的，责令其限期安装或者修复，并按照工程设计取水能力或者设备铭牌功率满负荷连续运行的取水能力确定取水量；逾期不安装或者修复的，可以吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebff7f51165b7 := inBand 2000000 10000000
theorem rule_ff8080816eb1afb8016ebff7f51165b7 (fen : Nat) :
    fine_ff8080816eb1afb8016ebff7f51165b7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebff7f51165b7 1999999, fine_ff8080816eb1afb8016ebff7f51165b7 2000000, fine_ff8080816eb1afb8016ebff7f51165b7 10000000, fine_ff8080816eb1afb8016ebff7f51165b7 10000001) =
    (false, true, true, false) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文
第十六条　用人单位与流动人口建立劳动关系的，应当自建立劳动关系之日起七日内，通过南京公安微警务平台登记来我市人员的姓名、现居住地以及身份证件的种类、号码等信息。
期限余量 · 「自建立劳动关系之日起七日内」
-/
def left_ff8081817e008c43017e0a2df870238f := remaining .day 7
theorem rule_ff8081817e008c43017e0a2df870238f (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e0a2df870238f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817e008c43017e0a2df870238f .day 6, left_ff8081817e008c43017e0a2df870238f .day 7, left_ff8081817e008c43017e0a2df870238f .day 8, left_ff8081817e008c43017e0a2df870238f .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第六十三条　调查组应当自事故发生之日起六十日内形成火灾事故调查报告，情况复杂、疑难的，经负责组织调查处理的市、区人民政府或者江北新区管理机构批准可以延长，延长期限最长不超过六十日。火灾事故调查中需要进行检验、鉴定的，检验、鉴定时间不计入调查期限。
火灾事故调查报告完成后向负责组织调查处理的市、区人民政府或者江北新区管理机构提交，市、区人民政府或者江北新区管理机构应当自收到火灾事故调查报告之日起十五个工作日内作出批复，并予以结案。
期限余量 · 「自事故发生之日起六十日内」
-/
def left_ff80818194a5cf29019541042f6d1cdc := remaining .day 60
theorem rule_ff80818194a5cf29019541042f6d1cdc (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf29019541042f6d1cdc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818194a5cf29019541042f6d1cdc .day 59, left_ff80818194a5cf29019541042f6d1cdc .day 60, left_ff80818194a5cf29019541042f6d1cdc .day 61, left_ff80818194a5cf29019541042f6d1cdc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文
第三十五条　违反本条例第十二条第二款规定，未建立水产养殖生产记录的，由渔业行政主管部门责令限期改正；逾期不改正的，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817b63b935017b762492bf1bc1 := inBand 20000 200000
theorem rule_ff8081817b63b935017b762492bf1bc1 (fen : Nat) :
    fine_ff8081817b63b935017b762492bf1bc1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817b63b935017b762492bf1bc1 19999, fine_ff8081817b63b935017b762492bf1bc1 20000, fine_ff8081817b63b935017b762492bf1bc1 200000, fine_ff8081817b63b935017b762492bf1bc1 200001) =
    (false, true, true, false) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第四十四条　违反本条例第二十三条第二款规定，占用、移动、破坏或者损毁湿地监测设施设备的，由林业主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任；情节严重的，对单位处五千元以上一万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819b697249019b7224304648e6 := inBand 20000 100000
theorem rule_ff8081819b697249019b7224304648e6 (fen : Nat) :
    fine_ff8081819b697249019b7224304648e6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819b697249019b7224304648e6 19999, fine_ff8081819b697249019b7224304648e6 20000, fine_ff8081819b697249019b7224304648e6 100000, fine_ff8081819b697249019b7224304648e6 100001) =
    (false, true, true, false) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第三十条　燃气经营者改动燃气场站和高压燃气管道等市政燃气设施的，应当符合下列条件，并报燃气主管部门批准：
（一）有设计和安全施工方案；
（二）有安全防护和不影响用户安全正常用气的措施；
（三）法律、法规规定的其他条件。
燃气主管部门应当自受理燃气设施改动申请之日起十个工作日内，依照法定程序作出行政许可决定。
期限余量 · 「自受理燃气设施改动申请之日起十个工作日内」
-/
def left_ff8081818d736dae018dc443f7023098 := remaining .workday 10
theorem rule_ff8081818d736dae018dc443f7023098 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc443f7023098 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736dae018dc443f7023098 .workday 9, left_ff8081818d736dae018dc443f7023098 .workday 10, left_ff8081818d736dae018dc443f7023098 .workday 11, left_ff8081818d736dae018dc443f7023098 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文
第三十五条　违反本条例第二十三条规定，血站、医疗机构未履行献血者信息保密义务，造成信息泄露的，由卫生健康行政主管部门责令改正，给予警告，并处一万元以上五万元以下罚款；情节严重的，可以责令停止相应执业活动，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818182ee3ce70182f16da78a04d7 := inBand 1000000 5000000
theorem rule_ff80818182ee3ce70182f16da78a04d7 (fen : Nat) :
    fine_ff80818182ee3ce70182f16da78a04d7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818182ee3ce70182f16da78a04d7 999999, fine_ff80818182ee3ce70182f16da78a04d7 1000000, fine_ff80818182ee3ce70182f16da78a04d7 5000000, fine_ff80818182ee3ce70182f16da78a04d7 5000001) =
    (false, true, true, false) := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文
第二十九条　在玄武湖公园从事下列活动，应当经玄武湖管理机构审核后，依法报有关行政主管部门批准：
（一）挖掘、占用道路；
（二）临时占用绿地；
（三）举办大型游乐、体育活动，拍摄商业性影视作品等；
（四）设置、张贴商业广告；
（五）其他涉及景区资源保护、利用的活动。
玄武湖管理机构接到申请人的申请后，应当自受理之日起七日内提出审核意见。
期限余量 · 「自受理之日起七日内」
-/
def left_4028abcc61277793016127d1013e10ac := remaining .day 7
theorem rule_4028abcc61277793016127d1013e10ac (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d1013e10ac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127d1013e10ac .day 6, left_4028abcc61277793016127d1013e10ac .day 7, left_4028abcc61277793016127d1013e10ac .day 8, left_4028abcc61277793016127d1013e10ac .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第四十九条　生活垃圾收集、运输单位违反本条例第三十四条第二款规定，将已分类投放的生活垃圾混合收集、混合运输的，由城市管理行政主管部门处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80808174a08f0e0174a0b3aa23007d := inBand 500000 5000000
theorem rule_ff80808174a08f0e0174a0b3aa23007d (fen : Nat) :
    fine_ff80808174a08f0e0174a0b3aa23007d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80808174a08f0e0174a0b3aa23007d 499999, fine_ff80808174a08f0e0174a0b3aa23007d 500000, fine_ff80808174a08f0e0174a0b3aa23007d 5000000, fine_ff80808174a08f0e0174a0b3aa23007d 5000001) =
    (false, true, true, false) := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第四十三条　电梯监督检验机构受理安全评估申请后，应当组成专家评估组进行评估，并自完成现场评估之日起二十个工作日内出具安全评估报告。
经安全评估，电梯达到安全运行要求的，监督检验机构应当出具可以继续使用的评估意见；未达到安全运行要求的，监督检验机构应当出具建议更新、改造、重大修理的评估意见。
期限余量 · 「自完成现场评估之日起二十个工作日内」
-/
def left_ff8081817cbae136017cc5d46020369c := remaining .workday 20
theorem rule_ff8081817cbae136017cc5d46020369c (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017cc5d46020369c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817cbae136017cc5d46020369c .workday 19, left_ff8081817cbae136017cc5d46020369c .workday 20, left_ff8081817cbae136017cc5d46020369c .workday 21, left_ff8081817cbae136017cc5d46020369c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第七十三条　信用服务机构违反本条例规定，非法采集、买卖、传播社会信用信息或者出具虚假信用评级评价报告的，由社会信用行政主管部门或者法律、法规规定的部门责令限期改正，没收违法所得，处以五万元以上十万元以下罚款；情节严重的，处以十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c101703c7b4eaf5424 := inBand 5000000 10000000
theorem rule_ff8080816fbc57c101703c7b4eaf5424 (fen : Nat) :
    fine_ff8080816fbc57c101703c7b4eaf5424 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c101703c7b4eaf5424 4999999, fine_ff8080816fbc57c101703c7b4eaf5424 5000000, fine_ff8080816fbc57c101703c7b4eaf5424 10000000, fine_ff8080816fbc57c101703c7b4eaf5424 10000001) =
    (false, true, true, false) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第三十二条　管线工程竣工后，建设单位组织竣工验收，并通知规划、城市管理、交通运输、水务、绿化园林等相关行政主管部门参加。验收合格后，方可交付使用。
自管线工程竣工验收合格之日起十个工作日内，建设单位向城乡建设行政主管部门办理竣工备案。
期限余量 · 「自管线工程竣工验收合格之日起十个工作日内」
-/
def left_2c90e5bb65c68cfd0167cea4cdc33a83 := remaining .workday 10
theorem rule_2c90e5bb65c68cfd0167cea4cdc33a83 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167cea4cdc33a83 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb65c68cfd0167cea4cdc33a83 .workday 9, left_2c90e5bb65c68cfd0167cea4cdc33a83 .workday 10, left_2c90e5bb65c68cfd0167cea4cdc33a83 .workday 11, left_2c90e5bb65c68cfd0167cea4cdc33a83 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文
第四十条　违反本条例规定，在不可移动红色文化资源修缮过程中，损毁、改变资源本体结构及其附属设施的，由文化和旅游行政主管部门责令限期改正、恢复原状，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817a333243017a37b5f57c0590 := inBand 1000000 10000000
theorem rule_ff8081817a333243017a37b5f57c0590 (fen : Nat) :
    fine_ff8081817a333243017a37b5f57c0590 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817a333243017a37b5f57c0590 999999, fine_ff8081817a333243017a37b5f57c0590 1000000, fine_ff8081817a333243017a37b5f57c0590 10000000, fine_ff8081817a333243017a37b5f57c0590 10000001) =
    (false, true, true, false) := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第三十九条　违反本条例规定，有下列情形之一的，由景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处以五千元以上五万元以下罚款：
（一）建设工程结束后，未及时清理、拆除临时性建（构）筑物和其他设施、物料临时堆场或者未恢复环境原貌的；
（二）未经批准举办大型游乐、演出、攀岩、滑翔或者从事影视剧拍摄、广告等活动的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_2c90e5b96a292396016b0660333f153b := inBand 500000 5000000
theorem rule_2c90e5b96a292396016b0660333f153b (fen : Nat) :
    fine_2c90e5b96a292396016b0660333f153b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5b96a292396016b0660333f153b 499999, fine_2c90e5b96a292396016b0660333f153b 500000, fine_2c90e5b96a292396016b0660333f153b 5000000, fine_2c90e5b96a292396016b0660333f153b 5000001) =
    (false, true, true, false) := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十七条　违反本条例第三十一条、第三十二条规定，建设单位或者施工单位未按照规定拆除与通航有关的设施或者未恢复航道原状的，由航道管理机构责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c78cd00866 := inBand 500000 1000000
theorem rule_4028abcc61277793016127c78cd00866 (fen : Nat) :
    fine_4028abcc61277793016127c78cd00866 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c78cd00866 499999, fine_4028abcc61277793016127c78cd00866 500000, fine_4028abcc61277793016127c78cd00866 1000000, fine_4028abcc61277793016127c78cd00866 1000001) =
    (false, true, true, false) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第七十二条　违反本条例第二十九条第二款规定，互联网租赁自行车经营企业未将相关信息接入市交通运输行政主管部门监管平台的，由市交通运输行政主管部门责令改正，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_2c90e5bb688822730168ac0a22b60abc := inBand 500000 1000000
theorem rule_2c90e5bb688822730168ac0a22b60abc (fen : Nat) :
    fine_2c90e5bb688822730168ac0a22b60abc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_2c90e5bb688822730168ac0a22b60abc 499999, fine_2c90e5bb688822730168ac0a22b60abc 500000, fine_2c90e5bb688822730168ac0a22b60abc 1000000, fine_2c90e5bb688822730168ac0a22b60abc 1000001) =
    (false, true, true, false) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文
第三十二条　违反本条例规定，违背捐献人意愿改变遗体用途的，由市卫生计生行政主管部门责令限期改正，并处一万元以上三万元以下罚款；有违法所得的，没收违法所得；对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127c4b0560587 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127c4b0560587 (fen : Nat) :
    fine_4028abcc61277793016127c4b0560587 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c4b0560587 999999, fine_4028abcc61277793016127c4b0560587 1000000, fine_4028abcc61277793016127c4b0560587 3000000, fine_4028abcc61277793016127c4b0560587 3000001) =
    (false, true, true, false) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第三十三条　经营快递业务的企业应当自取得营业执照之日起三十日内，将下列材料报所在地公安机关备案：
（一）快递经营者、从业人员以及运营车辆的基本情况；
（二）企业分支机构、网点分布、隶属关系等；
（三）治安、消防安全设施配备情况。
期限余量 · 「自取得营业执照之日起三十日内」
-/
def left_ff8081817b63b935017b761ea7281b95 := remaining .day 30
theorem rule_ff8081817b63b935017b761ea7281b95 (used : Nat) :
    (∃ r : Int, left_ff8081817b63b935017b761ea7281b95 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b63b935017b761ea7281b95 .day 29, left_ff8081817b63b935017b761ea7281b95 .day 30, left_ff8081817b63b935017b761ea7281b95 .day 31, left_ff8081817b63b935017b761ea7281b95 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第五十八条　违反本条例第三十五条第十项规定，擅自设置户外广告的，由有关审批部门责令限期拆除，可以处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b6b80c1018b6ecf5d8208ec := inBand 1000000 5000000
theorem rule_ff8081818b6b80c1018b6ecf5d8208ec (fen : Nat) :
    fine_ff8081818b6b80c1018b6ecf5d8208ec fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b6b80c1018b6ecf5d8208ec 999999, fine_ff8081818b6b80c1018b6ecf5d8208ec 1000000, fine_ff8081818b6b80c1018b6ecf5d8208ec 5000000, fine_ff8081818b6b80c1018b6ecf5d8208ec 5000001) =
    (false, true, true, false) := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文
第二十六条　违反本条例第十六条规定，未经水行政主管部门对其工程建设方案审查同意或者未按照水行政主管部门审查批准的位置、界限，在防洪堤管理范围内从事工程设施建设的，由市、区水行政主管部门责令其停止违法行为，补办审查或者审批手续；工程设施建设严重影响防洪堤安全的，责令其限期拆除，恢复原状，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响防洪堤安全但尚可采取补救措施的，责令其限期采取补救措施，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebff294906465 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ebff294906465 (fen : Nat) :
    fine_ff8080816eb1afb8016ebff294906465 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebff294906465 999999, fine_ff8080816eb1afb8016ebff294906465 1000000, fine_ff8080816eb1afb8016ebff294906465 10000000, fine_ff8080816eb1afb8016ebff294906465 10000001) =
    (false, true, true, false) := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第四十二条　违反本条例第二十一条第二款规定，擅自设置院前医疗急救号码的，由卫生健康行政主管部门责令改正，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818182ee3ce70182f16e6e5404dd := inBand 2000000 10000000
theorem rule_ff80818182ee3ce70182f16e6e5404dd (fen : Nat) :
    fine_ff80818182ee3ce70182f16e6e5404dd fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818182ee3ce70182f16e6e5404dd 1999999, fine_ff80818182ee3ce70182f16e6e5404dd 2000000, fine_ff80818182ee3ce70182f16e6e5404dd 10000000, fine_ff80818182ee3ce70182f16e6e5404dd 10000001) =
    (false, true, true, false) := by decide

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文
第三十九条　违反本条例第二十一条规定，有下列行为之一的，由陵园管理机构责令改正，给予警告，可以并处五十元以上两百元以下罚款：
（一）破坏、污损英雄烈士纪念设施尚不严重的；
（二）损毁或者擅自移动、拆除英雄烈士纪念设施保护标识的。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def fine_ff8081817e9b1ec8017efb670e3a6e30 := inBand 5000 20000
theorem rule_ff8081817e9b1ec8017efb670e3a6e30 (fen : Nat) :
    fine_ff8081817e9b1ec8017efb670e3a6e30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817e9b1ec8017efb670e3a6e30 4999, fine_ff8081817e9b1ec8017efb670e3a6e30 5000, fine_ff8081817e9b1ec8017efb670e3a6e30 20000, fine_ff8081817e9b1ec8017efb670e3a6e30 20001) =
    (false, true, true, false) := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文
第三十一条　违反本条例第十三条规定的，由文化行政主管部门责令限期改正；逾期不改正的，给予警告，对单位并处二千元以上一万元以下罚款，对个人并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127db37e21a19 := inBand 100000 500000
theorem rule_4028abcc61277793016127db37e21a19 (fen : Nat) :
    fine_4028abcc61277793016127db37e21a19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127db37e21a19 99999, fine_4028abcc61277793016127db37e21a19 100000, fine_4028abcc61277793016127db37e21a19 500000, fine_4028abcc61277793016127db37e21a19 500001) =
    (false, true, true, false) := by decide

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文
第二十二条　人民检察院、人民法院和公安、监察、审计机关在依法行使职权过程中，发现有关单位存在制度不健全、管理混乱等问题的，应当及时提出检察、司法、监察、审计等建议，并制发建议书，送达有关单位及其上级机关或者主管部门。有关单位自收到建议书之日起三十日内，应当书面反馈建议的采纳情况。
期限余量 · 「自收到建议书之日起三十日内」
-/
def left_4028abcc61277793016127d3718812a3 := remaining .day 30
theorem rule_4028abcc61277793016127d3718812a3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d3718812a3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d3718812a3 .day 29, left_4028abcc61277793016127d3718812a3 .day 30, left_4028abcc61277793016127d3718812a3 .day 31, left_4028abcc61277793016127d3718812a3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文
第十一条　台湾同胞投资者申请设立企业，应当向项目审批机关提出申请；审批机关自接到全部申请文件之日起，应当在30日内作出批准或者不批准的决定。
台湾同胞投资者自接到批准证书之日起，应当在30天内依法向工商行政管理机关登记注册，领取营业执照；工商行政管理机关自接到全部申请文件之日起，应当在15日内作出准予登记或者不准予登记的决定。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016127df0b4a1de0 := remaining .day 15
theorem rule_4028abcc61277793016127df0b4a1de0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127df0b4a1de0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127df0b4a1de0 .day 14, left_4028abcc61277793016127df0b4a1de0 .day 15, left_4028abcc61277793016127df0b4a1de0 .day 16, left_4028abcc61277793016127df0b4a1de0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
