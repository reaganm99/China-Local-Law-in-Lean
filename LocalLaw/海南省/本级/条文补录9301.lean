import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十五条（节选）　禁止生产者、销售者有下列行为：（一）生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品的；（二）生产国家明令淘汰的产品，销售国家明令淘汰并停止销售的产品和失效、变质的产品的；（三）在产品中掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品的；（四）伪造产品产地，伪造或者冒用他人厂名、厂址，伪造或者冒用认证标志等质量标志的。
按项核对明列禁止
-/
def check_817c99c75cae_25 : Rule :=
  ⟨"禁止生产者、销售者有下列行为：", .ban, ["生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品的", "生产国家明令淘汰的产品，销售国家明令淘汰并停止销售的产品和失效、变质的产品的", "在产品中掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品的", "伪造产品产地，伪造或者冒用他人厂名、厂址，伪造或者冒用认证标志等质量标志的"]⟩
theorem rule_817c99c75cae_25 (i : Nat) (e : Evidence) :
    review check_817c99c75cae_25 i e = positive check_817c99c75cae_25.mode ↔
    e.scope check_817c99c75cae_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_817c99c75cae_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_817c99c75cae_25 i e
example : tests check_817c99c75cae_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第四条（节选）　代表团或者代表、省人大常委会组成人员依法联名可以就以下事项提出质询案：（一）有关执行宪法、法律、行政法规和本省地方性法规方面的重大问题；（二）有关贯彻国家方针、政策方面的问题；（三）有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题；（四）有关经济建设和社会发展方面的重大事项；（五）有关严重失职、渎职及重大决策失误方面的问题；（六）有关人民群众反映强烈、迫切需要解决的重大事项和重大案件的办理情况；（七）其他需要质询的事项。
按项核对可选方式
-/
def check_f3291d371061_4 : Rule :=
  ⟨"代表团或者代表、省人大常委会组成人员依法联名可以就以下事项提出质询案：", .option, ["有关执行宪法、法律、行政法规和本省地方性法规方面的重大问题", "有关贯彻国家方针、政策方面的问题", "有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题", "有关经济建设和社会发展方面的重大事项", "有关严重失职、渎职及重大决策失误方面的问题", "有关人民群众反映强烈、迫切需要解决的重大事项和重大案件的办理情况", "其他需要质询的事项"]⟩
theorem rule_f3291d371061_4 (i : Nat) (e : Evidence) :
    review check_f3291d371061_4 i e = positive check_f3291d371061_4.mode ↔
    e.scope check_f3291d371061_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3291d371061_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3291d371061_4 i e
example : tests check_f3291d371061_4 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十六条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于年度环境状况和环境保护目标完成情况的报告；（四）关于国有资产管理情况的报告；（五）执法检查报告；（六）关于省人民代表大会会议主席团交付审议的代表提出的议案办理情况的报告；（七）关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（八）关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_03894ebd38e9_26 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "关于年度环境状况和环境保护目标完成情况的报告", "关于国有资产管理情况的报告", "执法检查报告", "关于省人民代表大会会议主席团交付审议的代表提出的议案办理情况的报告", "关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_03894ebd38e9_26 (i : Nat) (e : Evidence) :
    review check_03894ebd38e9_26 i e = positive check_03894ebd38e9_26.mode ↔
    e.scope check_03894ebd38e9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03894ebd38e9_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_03894ebd38e9_26 i e
example : tests check_03894ebd38e9_26 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第七条（节选）　省人民代表大会会议举行前，常务委员会进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）提出省人民代表大会议案审查委员会名单草案；（四）审议常务委员会工作报告稿；（五）决定列席会议人员范围；（六）其他应当由常务委员会准备的事项。
按项核对列明工作
-/
def check_0b5ffb63b6d9_7 : Rule :=
  ⟨"省人民代表大会会议举行前，常务委员会进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "提出省人民代表大会议案审查委员会名单草案", "审议常务委员会工作报告稿", "决定列席会议人员范围", "其他应当由常务委员会准备的事项"]⟩
theorem rule_0b5ffb63b6d9_7 (i : Nat) (e : Evidence) :
    review check_0b5ffb63b6d9_7 i e = positive check_0b5ffb63b6d9_7.mode ↔
    e.scope check_0b5ffb63b6d9_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b5ffb63b6d9_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b5ffb63b6d9_7 i e
example : tests check_0b5ffb63b6d9_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_0b5ffb63b6d9_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_0b5ffb63b6d9_12 (i : Nat) (e : Evidence) :
    review check_0b5ffb63b6d9_12 i e = positive check_0b5ffb63b6d9_12.mode ↔
    e.scope check_0b5ffb63b6d9_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b5ffb63b6d9_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b5ffb63b6d9_12 i e
example : tests check_0b5ffb63b6d9_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十七条（节选）　政府有关监督管理部门向企业收取行政事业性费用，应当严格依照下列规定进行：（一）涉及企业的行政事业性收费项目及收费标准，应当以法律、法规和国家财政、价格主管部门和省人民政府的规定为依据；（二）收费项目、收费标准、收费主体、收费依据、收费范围、收费对象等应当在收费场所的明显位置公布；（三）向企业收费时，政府有关监督管理部门工作人员应当出示行政执法证件、收费许可证副本，告知收费依据，按照财政隶属关系分别使用省级以上人民政府财政部门统一印制的行政事业性收费票据，并如实填写收费项目、收费金额、收费单位和收费人员姓名；（四）不得超出收费项目标准目录规定的收费项目、收费标准和收费范围收费；（五）除法律、法规规定需要收费的项目外，不得收取其他费用。
按项核对办理要求
-/
def check_a1b660aa61e4_17 : Rule :=
  ⟨"政府有关监督管理部门向企业收取行政事业性费用，应当严格依照下列规定进行：", .duty, ["涉及企业的行政事业性收费项目及收费标准，应当以法律、法规和国家财政、价格主管部门和省人民政府的规定为依据", "收费项目、收费标准、收费主体、收费依据、收费范围、收费对象等应当在收费场所的明显位置公布", "向企业收费时，政府有关监督管理部门工作人员应当出示行政执法证件、收费许可证副本，告知收费依据，按照财政隶属关系分别使用省级以上人民政府财政部门统一印制的行政事业性收费票据，并如实填写收费项目、收费金额、收费单位和收费人员姓名", "不得超出收费项目标准目录规定的收费项目、收费标准和收费范围收费", "除法律、法规规定需要收费的项目外，不得收取其他费用"]⟩
theorem rule_a1b660aa61e4_17 (i : Nat) (e : Evidence) :
    review check_a1b660aa61e4_17 i e = positive check_a1b660aa61e4_17.mode ↔
    e.scope check_a1b660aa61e4_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a1b660aa61e4_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a1b660aa61e4_17 i e
example : tests check_a1b660aa61e4_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十条（节选）　企业应当向职工公开下列内容，接受职工民主监督：（一）有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度；（二）集体合同、专项集体合同签订和履行的相关情况；（三）涉及职工切身利益的方案、决定；（四）法律法规、企业章程规定的以及经企业与工会协商确定的其他事项。
按项核对办理要求
-/
def check_3d9a3046d31d_30 : Rule :=
  ⟨"企业应当向职工公开下列内容，接受职工民主监督：", .duty, ["有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度", "集体合同、专项集体合同签订和履行的相关情况", "涉及职工切身利益的方案、决定", "法律法规、企业章程规定的以及经企业与工会协商确定的其他事项"]⟩
theorem rule_3d9a3046d31d_30 (i : Nat) (e : Evidence) :
    review check_3d9a3046d31d_30 i e = positive check_3d9a3046d31d_30.mode ↔
    e.scope check_3d9a3046d31d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d9a3046d31d_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d9a3046d31d_30 i e
example : tests check_3d9a3046d31d_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十二条（节选）　企业还可以通过下列形式实行厂务公开：（一）职工董事、职工监事参加董事会、监事会；（二）召开职工议事会、联席会议、座谈会、企业情况发布会等；（三）设立固定的厂务公开栏和企业网站、企业报刊、板报；（四）法律法规和企业章程规定的其他形式。
按项核对可选方式
-/
def check_3d9a3046d31d_32 : Rule :=
  ⟨"企业还可以通过下列形式实行厂务公开：", .option, ["职工董事、职工监事参加董事会、监事会", "召开职工议事会、联席会议、座谈会、企业情况发布会等", "设立固定的厂务公开栏和企业网站、企业报刊、板报", "法律法规和企业章程规定的其他形式"]⟩
theorem rule_3d9a3046d31d_32 (i : Nat) (e : Evidence) :
    review check_3d9a3046d31d_32 i e = positive check_3d9a3046d31d_32.mode ↔
    e.scope check_3d9a3046d31d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d9a3046d31d_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d9a3046d31d_32 i e
example : tests check_3d9a3046d31d_32 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十六条（节选）　公路建设资金可以通过下列渠道和方式筹集：（一）各级财政拨款；（二）征收机动车辆通行附加费；（三）国内外金融机构或者外国政府贷款、赠款；（四）国内外企业或者其他组织、个人的投资、捐款；（五）开发、经营公路的公司依法发行股票、债券；（六）利用公路服务设施经营权或者公路冠名权、广告经营权等方式筹集的社会资金；（七）法律、法规或者国家、省人民政府规定和允许的其他方式。
按项核对可选方式
-/
def check_d41770e9370c_16 : Rule :=
  ⟨"公路建设资金可以通过下列渠道和方式筹集：", .option, ["各级财政拨款", "征收机动车辆通行附加费", "国内外金融机构或者外国政府贷款、赠款", "国内外企业或者其他组织、个人的投资、捐款", "开发、经营公路的公司依法发行股票、债券", "利用公路服务设施经营权或者公路冠名权、广告经营权等方式筹集的社会资金", "法律、法规或者国家、省人民政府规定和允许的其他方式"]⟩
theorem rule_d41770e9370c_16 (i : Nat) (e : Evidence) :
    review check_d41770e9370c_16 i e = positive check_d41770e9370c_16.mode ↔
    e.scope check_d41770e9370c_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d41770e9370c_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d41770e9370c_16 i e
example : tests check_d41770e9370c_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十八条（节选）　省人民代表大会可以就下列事项制定地方性法规：（一）本省行政区域、海南经济特区或者海南自由贸易港特别重大事项；（二）法律规定由省级人民代表大会规定的事项；（三）规范省人民代表大会自身活动需要制定地方性法规的事项；（四）应当由省人民代表大会规定的其他事项。
按项核对地方立法事项
-/
def check_f96c7ddec92d_18 : Rule :=
  ⟨"省人民代表大会可以就下列事项制定地方性法规：", .legislation, ["本省行政区域、海南经济特区或者海南自由贸易港特别重大事项", "法律规定由省级人民代表大会规定的事项", "规范省人民代表大会自身活动需要制定地方性法规的事项", "应当由省人民代表大会规定的其他事项"]⟩
theorem rule_f96c7ddec92d_18 (i : Nat) (e : Evidence) :
    review check_f96c7ddec92d_18 i e = positive check_f96c7ddec92d_18.mode ↔
    e.scope check_f96c7ddec92d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f96c7ddec92d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f96c7ddec92d_18 i e
example : tests check_f96c7ddec92d_18 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十条（节选）　海南经济特区法规可以规定下列事项：（一）海南经济特区体制改革需要制定法规的事项；（二）海南经济特区对外开放需要制定法规的事项；（三）法律规定应由国家制定法律的事项以外国家尚未制定法律、行政法规的事项；（四）海南经济特区需要制定法规的其他事项。
按项核对可选方式
-/
def check_f96c7ddec92d_50 : Rule :=
  ⟨"海南经济特区法规可以规定下列事项：", .option, ["海南经济特区体制改革需要制定法规的事项", "海南经济特区对外开放需要制定法规的事项", "法律规定应由国家制定法律的事项以外国家尚未制定法律、行政法规的事项", "海南经济特区需要制定法规的其他事项"]⟩
theorem rule_f96c7ddec92d_50 (i : Nat) (e : Evidence) :
    review check_f96c7ddec92d_50 i e = positive check_f96c7ddec92d_50.mode ↔
    e.scope check_f96c7ddec92d_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f96c7ddec92d_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f96c7ddec92d_50 i e
example : tests check_f96c7ddec92d_50 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第八条（节选）　劳动保障行政部门应当对职业介绍机构下列违法行为进行查处：（一）以提供虚假就业信息等欺诈方式进行职业介绍活动的；（二）以收取保证金、押金及其他方式要求劳动者提供担保或者以其他名义向劳动者收取财物的；（三）为无合法证照的用人单位进行职业介绍服务活动的；（四）伪造、涂改、转让、出租、出借人力资源服务许可证的；（五）其他违反有关职业介绍法律、法规或者规章规定的行为。
按项核对办理要求
-/
def check_5222498be841_8 : Rule :=
  ⟨"劳动保障行政部门应当对职业介绍机构下列违法行为进行查处：", .duty, ["以提供虚假就业信息等欺诈方式进行职业介绍活动的", "以收取保证金、押金及其他方式要求劳动者提供担保或者以其他名义向劳动者收取财物的", "为无合法证照的用人单位进行职业介绍服务活动的", "伪造、涂改、转让、出租、出借人力资源服务许可证的", "其他违反有关职业介绍法律、法规或者规章规定的行为"]⟩
theorem rule_5222498be841_8 (i : Nat) (e : Evidence) :
    review check_5222498be841_8 i e = positive check_5222498be841_8.mode ↔
    e.scope check_5222498be841_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5222498be841_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5222498be841_8 i e
example : tests check_5222498be841_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第九条（节选）　劳动保障行政部门应当对职业技能培训机构的下列行为进行查处：（一）发布虚假培训信息的；（二）超出职业技能培训业务范围的；（三）违规颁发职业资格证书、职业技能等级证书的；（四）恶意终止培训，骗取或者挪用职业培训经费的；（五）其他违反有关法律、法规或者规章规定的行为。
按项核对办理要求
-/
def check_5222498be841_9 : Rule :=
  ⟨"劳动保障行政部门应当对职业技能培训机构的下列行为进行查处：", .duty, ["发布虚假培训信息的", "超出职业技能培训业务范围的", "违规颁发职业资格证书、职业技能等级证书的", "恶意终止培训，骗取或者挪用职业培训经费的", "其他违反有关法律、法规或者规章规定的行为"]⟩
theorem rule_5222498be841_9 (i : Nat) (e : Evidence) :
    review check_5222498be841_9 i e = positive check_5222498be841_9.mode ↔
    e.scope check_5222498be841_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5222498be841_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5222498be841_9 i e
example : tests check_5222498be841_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第十条（节选）　劳动保障行政部门应当对职业技能考核鉴定机构、职业技能等级认定机构下列行为进行查处：（一）超出职业技能考核鉴定备案的业务范围从事职业技能考核鉴定的；（二）违反职业技能考核鉴定程序或者降低职业技能考核鉴定标准的；（三）非法颁发职业资格证书、职业技能等级证书的；（四）其他违反有关法律、法规或者规章规定的行为。
按项核对办理要求
-/
def check_5222498be841_10 : Rule :=
  ⟨"劳动保障行政部门应当对职业技能考核鉴定机构、职业技能等级认定机构下列行为进行查处：", .duty, ["超出职业技能考核鉴定备案的业务范围从事职业技能考核鉴定的", "违反职业技能考核鉴定程序或者降低职业技能考核鉴定标准的", "非法颁发职业资格证书、职业技能等级证书的", "其他违反有关法律、法规或者规章规定的行为"]⟩
theorem rule_5222498be841_10 (i : Nat) (e : Evidence) :
    review check_5222498be841_10 i e = positive check_5222498be841_10.mode ↔
    e.scope check_5222498be841_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5222498be841_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5222498be841_10 i e
example : tests check_5222498be841_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十四条（节选）　选民登记按下列办法进行：（一）城镇的居民和农村的村民，在户籍所在地的选区登记；（二）机关、团体、学校、企业、事业单位的人员和在校学生，在单位所在地的选区登记；（三）中央、省、设区的市所属单位的人员在其工作所在地的选区登记；（四）离退休人员在居住地的选区登记，也可以在原工作单位所在地的选区登记。
按项核对办理规定
-/
def check_0c99e12c1a6d_24 : Rule :=
  ⟨"选民登记按下列办法进行：", .standard, ["城镇的居民和农村的村民，在户籍所在地的选区登记", "机关、团体、学校、企业、事业单位的人员和在校学生，在单位所在地的选区登记", "中央、省、设区的市所属单位的人员在其工作所在地的选区登记", "离退休人员在居住地的选区登记，也可以在原工作单位所在地的选区登记"]⟩
theorem rule_0c99e12c1a6d_24 (i : Nat) (e : Evidence) :
    review check_0c99e12c1a6d_24 i e = positive check_0c99e12c1a6d_24.mode ↔
    e.scope check_0c99e12c1a6d_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c99e12c1a6d_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c99e12c1a6d_24 i e
example : tests check_0c99e12c1a6d_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第九条（节选）　古树名木按照下列规定公布和实行分级保护：（一）名木和树龄在300年以上的古树由省人民政府公布，实行一级保护；（二）树龄在100年以上不满300年的古树由市、县、自治县人民政府公布，实行二级保护。
按项核对办理规定
-/
def check_615757c8efba_9 : Rule :=
  ⟨"古树名木按照下列规定公布和实行分级保护：", .standard, ["名木和树龄在300年以上的古树由省人民政府公布，实行一级保护", "树龄在100年以上不满300年的古树由市、县、自治县人民政府公布，实行二级保护"]⟩
theorem rule_615757c8efba_9 (i : Nat) (e : Evidence) :
    review check_615757c8efba_9 i e = positive check_615757c8efba_9.mode ↔
    e.scope check_615757c8efba_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_615757c8efba_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_615757c8efba_9 i e
example : tests check_615757c8efba_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十四条（节选）　移植古树名木，按照下列规定向古树名木主管部门提出申请：（一）移植名木和一级保护古树的，向市、县、自治县古树名木主管部门提出申请，由市、县、自治县古树名木主管部门提出初审意见，报省古树名木主管部门审查，并经省人民政府绿化委员会审核，报省人民政府批准；（二）移植二级保护古树的，向市、县、自治县古树名木主管部门提出申请，由市、县、自治县古树名木主管部门提出初审意见，经市、县、自治县人民政府绿化委员会审核，报市、县、自治县人民政府批准，并报省古树名木主管部门备案。
按项核对办理规定
-/
def check_615757c8efba_24 : Rule :=
  ⟨"移植古树名木，按照下列规定向古树名木主管部门提出申请：", .standard, ["移植名木和一级保护古树的，向市、县、自治县古树名木主管部门提出申请，由市、县、自治县古树名木主管部门提出初审意见，报省古树名木主管部门审查，并经省人民政府绿化委员会审核，报省人民政府批准", "移植二级保护古树的，向市、县、自治县古树名木主管部门提出申请，由市、县、自治县古树名木主管部门提出初审意见，经市、县、自治县人民政府绿化委员会审核，报市、县、自治县人民政府批准，并报省古树名木主管部门备案"]⟩
theorem rule_615757c8efba_24 (i : Nat) (e : Evidence) :
    review check_615757c8efba_24 i e = positive check_615757c8efba_24.mode ↔
    e.scope check_615757c8efba_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_615757c8efba_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_615757c8efba_24 i e
example : tests check_615757c8efba_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十二条（节选）　对预算调整方案重点审查下列内容：（一）调整的理由和依据；（二）调整的项目和数额；（三）增加举借政府债务的，是否符合政府债务管理的有关规定；（四）是否保证收支平衡；（五）其他与预算调整有关的重要情况。
按项核对审议与决定事项
-/
def check_3becb9c2f46d_22 : Rule :=
  ⟨"对预算调整方案重点审查下列内容：", .agenda, ["调整的理由和依据", "调整的项目和数额", "增加举借政府债务的，是否符合政府债务管理的有关规定", "是否保证收支平衡", "其他与预算调整有关的重要情况"]⟩
theorem rule_3becb9c2f46d_22 (i : Nat) (e : Evidence) :
    review check_3becb9c2f46d_22 i e = positive check_3becb9c2f46d_22.mode ↔
    e.scope check_3becb9c2f46d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3becb9c2f46d_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3becb9c2f46d_22 i e
example : tests check_3becb9c2f46d_22 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十五条（节选）　对决算草案重点审查下列内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）结转资金的使用情况；（四）资金结余情况；（五）本级预算调整及执行情况；（六）财政转移支付安排执行情况；（七）经批准举借债务的规模、期限、结构、使用、偿还、风险等情况；（八）本级预算周转金规模和使用情况；（九）本级预备费使用情况；（十）超收收入安排情况，预算稳定调节基金的规模和使用情况；（十一）本级人民代表大会批准的预算决议落实情况；（十二）其他与决算有关的重要情况。
按项核对审议与决定事项
-/
def check_3becb9c2f46d_25 : Rule :=
  ⟨"对决算草案重点审查下列内容：", .agenda, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "本级预算调整及执行情况", "财政转移支付安排执行情况", "经批准举借债务的规模、期限、结构、使用、偿还、风险等情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排情况，预算稳定调节基金的规模和使用情况", "本级人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_3becb9c2f46d_25 (i : Nat) (e : Evidence) :
    review check_3becb9c2f46d_25 i e = positive check_3becb9c2f46d_25.mode ↔
    e.scope check_3becb9c2f46d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3becb9c2f46d_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3becb9c2f46d_25 i e
example : tests check_3becb9c2f46d_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十七条（节选）　对政府债务重点审查监督下列内容：（一）贯彻落实党中央重大方针政策和决策部署、省委工作要求情况；（二）政府债务总规模、新增政府债务规模的合理性；（三）新增政府债务限额分配情况；（四）新增政府债务资金使用方向；（五）新增政府债务项目的合规性；（六）政府债务偿还计划和偿还资金来源情况；（七）使用政府债务资金实施的重大建设项目进展情况；（八）政府债务资金使用及绩效情况；（九）政府债务风险防范化解情况；（十）与政府债务有关的其他重要事项。
按项核对审议与决定事项
-/
def check_3becb9c2f46d_27 : Rule :=
  ⟨"对政府债务重点审查监督下列内容：", .agenda, ["贯彻落实党中央重大方针政策和决策部署、省委工作要求情况", "政府债务总规模、新增政府债务规模的合理性", "新增政府债务限额分配情况", "新增政府债务资金使用方向", "新增政府债务项目的合规性", "政府债务偿还计划和偿还资金来源情况", "使用政府债务资金实施的重大建设项目进展情况", "政府债务资金使用及绩效情况", "政府债务风险防范化解情况", "与政府债务有关的其他重要事项"]⟩
theorem rule_3becb9c2f46d_27 (i : Nat) (e : Evidence) :
    review check_3becb9c2f46d_27 i e = positive check_3becb9c2f46d_27.mode ↔
    e.scope check_3becb9c2f46d_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3becb9c2f46d_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3becb9c2f46d_27 i e
example : tests check_3becb9c2f46d_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十二条（节选）　法制工作机构和相关专工委可以对以下规范性文件开展专项审查：（一）涉及改革发展稳定大局、重大政策调整、人民群众切身利益和社会普遍关注的重大问题的；（二）涉及重要法律、法规实施的；（三）上级、本级人大及其常委会要求进行专项审查的；（四）发现特定领域或者相关类别的规范性文件存在共性问题的；（五）其他需要进行专项审查的。
按项核对可选方式
-/
def check_df5c3177541b_22 : Rule :=
  ⟨"法制工作机构和相关专工委可以对以下规范性文件开展专项审查：", .option, ["涉及改革发展稳定大局、重大政策调整、人民群众切身利益和社会普遍关注的重大问题的", "涉及重要法律、法规实施的", "上级、本级人大及其常委会要求进行专项审查的", "发现特定领域或者相关类别的规范性文件存在共性问题的", "其他需要进行专项审查的"]⟩
theorem rule_df5c3177541b_22 (i : Nat) (e : Evidence) :
    review check_df5c3177541b_22 i e = positive check_df5c3177541b_22.mode ↔
    e.scope check_df5c3177541b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df5c3177541b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df5c3177541b_22 i e
example : tests check_df5c3177541b_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第七条（节选）　一个农村集体经济组织连续使用其他农村集体经济组织曾使用的土地至确权时或者争议发生时不满20年的，土地权属争议各方均不能提交充分证据证明其土地归属的，由县级以上人民政府按以下情形确定所有权归属：（一）申请土地确权前没有争议的，土地所有权确定给正在使用的农村集体经济组织的农民集体所有；（二）申请土地确权前已经发生争议的，根据争议各方使用争议地的使用现状、使用时间长短、生产活动习惯、人口数量、人均拥有的土地数量、距离远近等具体情况，确定各方土地所有权。
按项核对办理规定
-/
def check_21ef2179a007_7 : Rule :=
  ⟨"一个农村集体经济组织连续使用其他农村集体经济组织曾使用的土地至确权时或者争议发生时不满20年的，土地权属争议各方均不能提交充分证据证明其土地归属的，由县级以上人民政府按以下情形确定所有权归属：", .standard, ["申请土地确权前没有争议的，土地所有权确定给正在使用的农村集体经济组织的农民集体所有", "申请土地确权前已经发生争议的，根据争议各方使用争议地的使用现状、使用时间长短、生产活动习惯、人口数量、人均拥有的土地数量、距离远近等具体情况，确定各方土地所有权"]⟩
theorem rule_21ef2179a007_7 (i : Nat) (e : Evidence) :
    review check_21ef2179a007_7 i e = positive check_21ef2179a007_7.mode ↔
    e.scope check_21ef2179a007_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21ef2179a007_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21ef2179a007_7 i e
example : tests check_21ef2179a007_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三十八条（节选）　申请调查处理土地权属争议符合下列条件的，乡镇人民政府和土地权属争议调处机构应当受理：（一）申请人与争议的土地有直接利害关系；（二）有明确的对方当事人；（三）有明确的请求处理对象、具体的处理请求和事实根据。
按项核对办理要求
-/
def check_21ef2179a007_38 : Rule :=
  ⟨"申请调查处理土地权属争议符合下列条件的，乡镇人民政府和土地权属争议调处机构应当受理：", .duty, ["申请人与争议的土地有直接利害关系", "有明确的对方当事人", "有明确的请求处理对象、具体的处理请求和事实根据"]⟩
theorem rule_21ef2179a007_38 (i : Nat) (e : Evidence) :
    review check_21ef2179a007_38 i e = positive check_21ef2179a007_38.mode ↔
    e.scope check_21ef2179a007_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21ef2179a007_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21ef2179a007_38 i e
example : tests check_21ef2179a007_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十二条（节选）　下列绿化工程建设项目，应当按照公开、公平、公正的原则，通过招标方式确定设计、施工、养护单位，并实行专业监理：（一）关系社会公共利益和公共安全的大型基础设施绿化工程建设项目；（二）全部或者部分使用国有资金投资的绿化工程建设项目；（三）使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目；（四）法律、法规规定的其他绿化工程建设项目。
按项核对办理要求
-/
def check_aeadc4615c3a_22 : Rule :=
  ⟨"下列绿化工程建设项目，应当按照公开、公平、公正的原则，通过招标方式确定设计、施工、养护单位，并实行专业监理：", .duty, ["关系社会公共利益和公共安全的大型基础设施绿化工程建设项目", "全部或者部分使用国有资金投资的绿化工程建设项目", "使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目", "法律、法规规定的其他绿化工程建设项目"]⟩
theorem rule_aeadc4615c3a_22 (i : Nat) (e : Evidence) :
    review check_aeadc4615c3a_22 i e = positive check_aeadc4615c3a_22.mode ↔
    e.scope check_aeadc4615c3a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aeadc4615c3a_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aeadc4615c3a_22 i e
example : tests check_aeadc4615c3a_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十三条（节选）　因省级以上重点工程项目或者大型基础设施建设确需移植古树名木及古树后续资源的，按照下列规定进行审批：（一）三百年以上的古树和名木，向市、县、自治县人民政府提出申请，由省建设行政主管部门审查，并经省绿化委员会审核，报省人民政府批准；（二）一百年以上三百年以下的古树，向市、县、自治县人民政府园林绿化主管部门提出申请，由其组织专家论证，提出审查意见，经市、县、自治县绿化委员会审核，报市、县、自治县人民政府批准，并报省建设行政主管部门备案；（三）古树后续资源，经市、县、自治县人民政府园林绿化主管部门批准，报市、县、自治县人民政府备案。
按项核对办理规定
-/
def check_aeadc4615c3a_33 : Rule :=
  ⟨"因省级以上重点工程项目或者大型基础设施建设确需移植古树名木及古树后续资源的，按照下列规定进行审批：", .standard, ["三百年以上的古树和名木，向市、县、自治县人民政府提出申请，由省建设行政主管部门审查，并经省绿化委员会审核，报省人民政府批准", "一百年以上三百年以下的古树，向市、县、自治县人民政府园林绿化主管部门提出申请，由其组织专家论证，提出审查意见，经市、县、自治县绿化委员会审核，报市、县、自治县人民政府批准，并报省建设行政主管部门备案", "古树后续资源，经市、县、自治县人民政府园林绿化主管部门批准，报市、县、自治县人民政府备案"]⟩
theorem rule_aeadc4615c3a_33 (i : Nat) (e : Evidence) :
    review check_aeadc4615c3a_33 i e = positive check_aeadc4615c3a_33.mode ↔
    e.scope check_aeadc4615c3a_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aeadc4615c3a_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aeadc4615c3a_33 i e
example : tests check_aeadc4615c3a_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十一条（节选）　化解纠纷单位和组织对当事人化解纠纷申请，应当进行登记，并按照下列情形分别处理：（一）属于其职责范围的，应当及时受理处理；（二）不属于其职责范围的，应当做好释明、疏导、移交工作，引导当事人向有权处理的单位、组织提出申请；（三）涉及多个单位、组织职责范围的，由与纠纷最密切的单位或者组织会同其他有关单位或者组织共同办理。
按项核对办理要求
-/
def check_efdd6ec6e3bf_21 : Rule :=
  ⟨"化解纠纷单位和组织对当事人化解纠纷申请，应当进行登记，并按照下列情形分别处理：", .duty, ["属于其职责范围的，应当及时受理处理", "不属于其职责范围的，应当做好释明、疏导、移交工作，引导当事人向有权处理的单位、组织提出申请", "涉及多个单位、组织职责范围的，由与纠纷最密切的单位或者组织会同其他有关单位或者组织共同办理"]⟩
theorem rule_efdd6ec6e3bf_21 (i : Nat) (e : Evidence) :
    review check_efdd6ec6e3bf_21 i e = positive check_efdd6ec6e3bf_21.mode ↔
    e.scope check_efdd6ec6e3bf_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efdd6ec6e3bf_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efdd6ec6e3bf_21 i e
example : tests check_efdd6ec6e3bf_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十三条（节选）　引导当事人选择纠纷解决途径，按照下列次序进行：（一）引导和解；（二）当事人不愿和解或者和解不成的，引导调解；（三）当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径。
按项核对政策支持
-/
def check_efdd6ec6e3bf_23 : Rule :=
  ⟨"引导当事人选择纠纷解决途径，按照下列次序进行：", .support, ["引导和解", "当事人不愿和解或者和解不成的，引导调解", "当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径"]⟩
theorem rule_efdd6ec6e3bf_23 (i : Nat) (e : Evidence) :
    review check_efdd6ec6e3bf_23 i e = positive check_efdd6ec6e3bf_23.mode ↔
    e.scope check_efdd6ec6e3bf_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efdd6ec6e3bf_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efdd6ec6e3bf_23 i e
example : tests check_efdd6ec6e3bf_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十三条（节选）　人民调解委员会不得调解下列纠纷：（一）法律、法规规定只能由专门机关管辖处理的；（二）司法机关、行政机关、仲裁机构已经受理或者处理且未委托人民调解委员会调解或者邀请人民调解委员会协助调解的；（三）法律、法规规定不得采用人民调解方式解决的。
按项核对明列禁止
-/
def check_78e0ec4873ab_13 : Rule :=
  ⟨"人民调解委员会不得调解下列纠纷：", .ban, ["法律、法规规定只能由专门机关管辖处理的", "司法机关、行政机关、仲裁机构已经受理或者处理且未委托人民调解委员会调解或者邀请人民调解委员会协助调解的", "法律、法规规定不得采用人民调解方式解决的"]⟩
theorem rule_78e0ec4873ab_13 (i : Nat) (e : Evidence) :
    review check_78e0ec4873ab_13 i e = positive check_78e0ec4873ab_13.mode ↔
    e.scope check_78e0ec4873ab_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78e0ec4873ab_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_78e0ec4873ab_13 i e
example : tests check_78e0ec4873ab_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十一条（节选）　人民调解员可以通过下列方式调查了解纠纷事实：（一）审阅纠纷当事人的申请材料；（二）听取纠纷当事人的陈述；（三）走访知情人和有关单位；（四）查看有关物品和现场；（五）查阅有关书面材料、资料；（六）法律、法规规定的其他方式。
按项核对可选方式
-/
def check_78e0ec4873ab_21 : Rule :=
  ⟨"人民调解员可以通过下列方式调查了解纠纷事实：", .option, ["审阅纠纷当事人的申请材料", "听取纠纷当事人的陈述", "走访知情人和有关单位", "查看有关物品和现场", "查阅有关书面材料、资料", "法律、法规规定的其他方式"]⟩
theorem rule_78e0ec4873ab_21 (i : Nat) (e : Evidence) :
    review check_78e0ec4873ab_21 i e = positive check_78e0ec4873ab_21.mode ↔
    e.scope check_78e0ec4873ab_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78e0ec4873ab_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_78e0ec4873ab_21 i e
example : tests check_78e0ec4873ab_21 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十六条（节选）　人大常委会对决算草案及报告，重点审查下列内容：（一）执行本级人民代表大会预算决议情况和有关专门委员会或人大常委会有关工作机构的决算审查报告所提意见、建议的落实情况；（二）资金使用效益情况；（三）预算执行中保证重点支出情况；（四）上年结余结转、当年预算超收收入使用情况；（五）上级财政转移支付及向下级财政转移支付情况；（六）国债和地方政府债券资金使用情况；（七）部门预算制度建立和执行情况；（八）审计工作报告中提出问题的纠正情况；（九）其他需要审查的内容。
按项核对审议与决定事项
-/
def check_2bb9efee1002_16 : Rule :=
  ⟨"人大常委会对决算草案及报告，重点审查下列内容：", .agenda, ["执行本级人民代表大会预算决议情况和有关专门委员会或人大常委会有关工作机构的决算审查报告所提意见、建议的落实情况", "资金使用效益情况", "预算执行中保证重点支出情况", "上年结余结转、当年预算超收收入使用情况", "上级财政转移支付及向下级财政转移支付情况", "国债和地方政府债券资金使用情况", "部门预算制度建立和执行情况", "审计工作报告中提出问题的纠正情况", "其他需要审查的内容"]⟩
theorem rule_2bb9efee1002_16 (i : Nat) (e : Evidence) :
    review check_2bb9efee1002_16 i e = positive check_2bb9efee1002_16.mode ↔
    e.scope check_2bb9efee1002_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2bb9efee1002_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2bb9efee1002_16 i e
example : tests check_2bb9efee1002_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十七条（节选）　人大常委会对国民经济和社会发展计划执行情况的报告，重点审查下列内容：（一）国民经济和社会发展计划的执行情况；（二）国民经济和社会发展计划执行过程中存在的主要困难和问题；（三）推进国民经济和社会发展的主要措施及落实情况；（四）重大建设项目的进展情况；（五）改善民生的措施及落实情况；（六）生态建设和环境保护情况；（七）其他需要审查的内容。
按项核对审议与决定事项
-/
def check_2bb9efee1002_17 : Rule :=
  ⟨"人大常委会对国民经济和社会发展计划执行情况的报告，重点审查下列内容：", .agenda, ["国民经济和社会发展计划的执行情况", "国民经济和社会发展计划执行过程中存在的主要困难和问题", "推进国民经济和社会发展的主要措施及落实情况", "重大建设项目的进展情况", "改善民生的措施及落实情况", "生态建设和环境保护情况", "其他需要审查的内容"]⟩
theorem rule_2bb9efee1002_17 (i : Nat) (e : Evidence) :
    review check_2bb9efee1002_17 i e = positive check_2bb9efee1002_17.mode ↔
    e.scope check_2bb9efee1002_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2bb9efee1002_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2bb9efee1002_17 i e
example : tests check_2bb9efee1002_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第五十条（节选）　下列内容，有关专门委员会或者人大常委会有关工作机构、办事机构应当向本级人民代表大会代表通报并向社会公布：（一）人大常委会监督工作计划；（二）人大常委会听取和审议的专项工作报告，计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告；（三）人大常委会组成人员对专项工作报告和执法检查报告的审议意见；（四）人民政府、人民法院、人民检察院本级人大常委会审议意见研究处理情况的报告；（五）人大常委会对听取和审议的有关报告作出的决议、决定；（六）人民政府、人民法院、人民检察院对人大常委会作出的决议、决定执行情况的报告；（七）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_2bb9efee1002_50 : Rule :=
  ⟨"下列内容，有关专门委员会或者人大常委会有关工作机构、办事机构应当向本级人民代表大会代表通报并向社会公布：", .duty, ["人大常委会监督工作计划", "人大常委会听取和审议的专项工作报告，计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告", "人大常委会组成人员对专项工作报告和执法检查报告的审议意见", "人民政府、人民法院、人民检察院本级人大常委会审议意见研究处理情况的报告", "人大常委会对听取和审议的有关报告作出的决议、决定", "人民政府、人民法院、人民检察院对人大常委会作出的决议、决定执行情况的报告", "其他应当通报或者公布的事项"]⟩
theorem rule_2bb9efee1002_50 (i : Nat) (e : Evidence) :
    review check_2bb9efee1002_50 i e = positive check_2bb9efee1002_50.mode ↔
    e.scope check_2bb9efee1002_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2bb9efee1002_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2bb9efee1002_50 i e
example : tests check_2bb9efee1002_50 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十五条（节选）　各级人民政府劳动保障行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决下列劳动关系方面的重大问题：（一）劳动关系状况以及发展趋势，劳动关系方面带有全局性、倾向性的问题；（二）政府及有关部门拟就劳动就业、工资、劳动安全卫生、社会保障等涉及职工切身利益的事项制定和出台有关政策措施；（三）本级政府准备制定的或者三方任何一方认为应当制定的调整劳动关系的规章、规范性文件的起草、修改，劳动标准条件的制定和修改；（四）调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及其补救措施；（五）本地区用人单位对劳动法、工会法等有关法律法规的遵守及监督检查；（六）集体合同和劳动合同制度在本地区的推行和完善；（七）对具有重大影响的集体劳动争议和群体性事件进行调查研究，提出解决和预防的意见和建议；（八）需要三方协商机制解决的其他重大问题。
按项核对办理要求
-/
def check_b30070b3e33a_25 : Rule :=
  ⟨"各级人民政府劳动保障行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决下列劳动关系方面的重大问题：", .duty, ["劳动关系状况以及发展趋势，劳动关系方面带有全局性、倾向性的问题", "政府及有关部门拟就劳动就业、工资、劳动安全卫生、社会保障等涉及职工切身利益的事项制定和出台有关政策措施", "本级政府准备制定的或者三方任何一方认为应当制定的调整劳动关系的规章、规范性文件的起草、修改，劳动标准条件的制定和修改", "调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及其补救措施", "本地区用人单位对劳动法、工会法等有关法律法规的遵守及监督检查", "集体合同和劳动合同制度在本地区的推行和完善", "对具有重大影响的集体劳动争议和群体性事件进行调查研究，提出解决和预防的意见和建议", "需要三方协商机制解决的其他重大问题"]⟩
theorem rule_b30070b3e33a_25 (i : Nat) (e : Evidence) :
    review check_b30070b3e33a_25 i e = positive check_b30070b3e33a_25.mode ↔
    e.scope check_b30070b3e33a_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b30070b3e33a_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b30070b3e33a_25 i e
example : tests check_b30070b3e33a_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十三条（节选）　财政部门应当在本部门职责范围内，对采购人的下列政府采购活动进行监督检查：（一）采购人编制政府采购预算、年度政府采购实施计划的情况，以及政府采购预算或者财政资金使用计划、年度政府采购实施计划的执行情况；（二）政府采购信息公开、采购方式确定、采购程序的执行情况；（三）对重大采购项目的现场监督情况；（四）政府采购合同的订立、履行及项目验收和资金支付情况；（五）政府采购工作效率、采购价格和资金节约率情况；（六）政府采购文件备案等审批、备案事项的执行情况；（七）对供应商询问和质疑的处理情况；（八）内部制度建设情况；（九）法律、法规规定的其他事项。
按项核对办理要求
-/
def check_fcd4a79e07d1_33 : Rule :=
  ⟨"财政部门应当在本部门职责范围内，对采购人的下列政府采购活动进行监督检查：", .duty, ["采购人编制政府采购预算、年度政府采购实施计划的情况，以及政府采购预算或者财政资金使用计划、年度政府采购实施计划的执行情况", "政府采购信息公开、采购方式确定、采购程序的执行情况", "对重大采购项目的现场监督情况", "政府采购合同的订立、履行及项目验收和资金支付情况", "政府采购工作效率、采购价格和资金节约率情况", "政府采购文件备案等审批、备案事项的执行情况", "对供应商询问和质疑的处理情况", "内部制度建设情况", "法律、法规规定的其他事项"]⟩
theorem rule_fcd4a79e07d1_33 (i : Nat) (e : Evidence) :
    review check_fcd4a79e07d1_33 i e = positive check_fcd4a79e07d1_33.mode ↔
    e.scope check_fcd4a79e07d1_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fcd4a79e07d1_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fcd4a79e07d1_33 i e
example : tests check_fcd4a79e07d1_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十四条（节选）　财政部门应当在本部门职责范围内，对采购代理机构的下列政府采购活动进行监督检查：（一）采购任务完成情况；（二）内部制度建设和监督制约机制落实情况；（三）社会代理机构的代理资格及代理政府采购项目是否超越业务范围情况；（四）政府采购信息发布和政府采购文件编制、采购方式确定和采购程序的执行情况；（五）评审专家抽取和使用情况；（六）实际采购价格与采购预算和市场同期平均价格差异情况；（七）采购代理机构的服务质量情况；（八）工作人员的专业素质和专业技能培训情况；（九）对供应商询问和质疑的处理情况；（十）法律、法规规定的其他事项。
按项核对办理要求
-/
def check_fcd4a79e07d1_34 : Rule :=
  ⟨"财政部门应当在本部门职责范围内，对采购代理机构的下列政府采购活动进行监督检查：", .duty, ["采购任务完成情况", "内部制度建设和监督制约机制落实情况", "社会代理机构的代理资格及代理政府采购项目是否超越业务范围情况", "政府采购信息发布和政府采购文件编制、采购方式确定和采购程序的执行情况", "评审专家抽取和使用情况", "实际采购价格与采购预算和市场同期平均价格差异情况", "采购代理机构的服务质量情况", "工作人员的专业素质和专业技能培训情况", "对供应商询问和质疑的处理情况", "法律、法规规定的其他事项"]⟩
theorem rule_fcd4a79e07d1_34 (i : Nat) (e : Evidence) :
    review check_fcd4a79e07d1_34 i e = positive check_fcd4a79e07d1_34.mode ↔
    e.scope check_fcd4a79e07d1_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fcd4a79e07d1_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fcd4a79e07d1_34 i e
example : tests check_fcd4a79e07d1_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第七条（节选）　村民委员会应当将下列事项提请村民会议讨论决定后，方可办理：（一）涉及村庄规划、建设等乡村建设重要事项；（二）本村享受误工补贴的人员及补贴标准；（三）从村集体经济所得资金和物资的使用；（四）村公益事业的兴办和筹资筹劳方案及建设承包方案；（五）本村重点帮扶人员、帮扶方案；（六）村基本农田保护方案；（七）优抚和救灾救济款物发放方案，社会组织捐赠款物的使用；（八）法律法规规定或者村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
按项核对办理要求
-/
def check_c0a2890281fb_7 : Rule :=
  ⟨"村民委员会应当将下列事项提请村民会议讨论决定后，方可办理：", .duty, ["涉及村庄规划、建设等乡村建设重要事项", "本村享受误工补贴的人员及补贴标准", "从村集体经济所得资金和物资的使用", "村公益事业的兴办和筹资筹劳方案及建设承包方案", "本村重点帮扶人员、帮扶方案", "村基本农田保护方案", "优抚和救灾救济款物发放方案，社会组织捐赠款物的使用", "法律法规规定或者村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_c0a2890281fb_7 (i : Nat) (e : Evidence) :
    review check_c0a2890281fb_7 i e = positive check_c0a2890281fb_7.mode ↔
    e.scope check_c0a2890281fb_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0a2890281fb_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0a2890281fb_7 i e
example : tests check_c0a2890281fb_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十条（节选）　村民小组代行农村集体经济组织职能的，下列事项应当由村民小组会议依照有关法律的规定讨论决定：（一）村民小组集体所有土地的承包、调整方案；（二）村民小组集体经济所得收益的分配和使用；（三）村民小组集体所有土地征地补偿费的使用、分配方案；（四）村民小组所属的企业和其他财产的经营管理；（五）需要村民小组会议讨论决定的其他涉及本组村民利益的事项。
按项核对办理要求
-/
def check_c0a2890281fb_20 : Rule :=
  ⟨"村民小组代行农村集体经济组织职能的，下列事项应当由村民小组会议依照有关法律的规定讨论决定：", .duty, ["村民小组集体所有土地的承包、调整方案", "村民小组集体经济所得收益的分配和使用", "村民小组集体所有土地征地补偿费的使用、分配方案", "村民小组所属的企业和其他财产的经营管理", "需要村民小组会议讨论决定的其他涉及本组村民利益的事项"]⟩
theorem rule_c0a2890281fb_20 (i : Nat) (e : Evidence) :
    review check_c0a2890281fb_20 i e = positive check_c0a2890281fb_20.mode ↔
    e.scope check_c0a2890281fb_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0a2890281fb_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0a2890281fb_20 i e
example : tests check_c0a2890281fb_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十六条（节选）　消费者组织除履行《中华人民共和国消费者权益保护法》第三十二条规定的职能外，并履行下列职能：(一)宣传有关保护消费者合法权益的法律知识和政策，传播商品和服务的信息，为消费者提供咨询服务；(二)征集消费者意见，向政府及有关部门、经营者反映并提出建议；(三)法律、法规规定的其他职能。
按项核对明列职责
-/
def check_f748abf5ed92_26 : Rule :=
  ⟨"消费者组织除履行《中华人民共和国消费者权益保护法》第三十二条规定的职能外，并履行下列职能：", .role, ["宣传有关保护消费者合法权益的法律知识和政策，传播商品和服务的信息，为消费者提供咨询服务", "征集消费者意见，向政府及有关部门、经营者反映并提出建议", "法律、法规规定的其他职能"]⟩
theorem rule_f748abf5ed92_26 (i : Nat) (e : Evidence) :
    review check_f748abf5ed92_26 i e = positive check_f748abf5ed92_26.mode ↔
    e.scope check_f748abf5ed92_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f748abf5ed92_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f748abf5ed92_26 i e
example : tests check_f748abf5ed92_26 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十八条（节选）　消费者与经营者发生消费者权益争议的，可以通过下列途径解决：(一)与经营者协商和解；(二)请求消费者组织调解；(三)向有关行政部门申诉；(四)根据双方达成的仲裁协议提请仲裁机构仲裁；(五)向人民法院提起诉讼。
按项核对可选方式
-/
def check_f748abf5ed92_28 : Rule :=
  ⟨"消费者与经营者发生消费者权益争议的，可以通过下列途径解决：", .option, ["与经营者协商和解", "请求消费者组织调解", "向有关行政部门申诉", "根据双方达成的仲裁协议提请仲裁机构仲裁", "向人民法院提起诉讼"]⟩
theorem rule_f748abf5ed92_28 (i : Nat) (e : Evidence) :
    review check_f748abf5ed92_28 i e = positive check_f748abf5ed92_28.mode ↔
    e.scope check_f748abf5ed92_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f748abf5ed92_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f748abf5ed92_28 i e
example : tests check_f748abf5ed92_28 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十条（节选）　有下列情况之一的，主管机关可变更举行集会、游行、示威的时间、地点、路线及举行方式，采用的标语、口号、车辆、音响设备等，并及时通知其负责人：(一)遇有重大国事、外事活动的；(二)游行队伍经过交通主干道、闹市区的；(三)游行时间处于交通高峰期的；(四)将严重影响社会秩序的；(五)将影响大型群众性活动的正常进行的。
按项核对择一事由
-/
def check_b0ec215c7918_10 : Rule :=
  ⟨"有下列情况之一的，主管机关可变更举行集会、游行、示威的时间、地点、路线及举行方式，采用的标语、口号、车辆、音响设备等，并及时通知其负责人：", .trigger, ["遇有重大国事、外事活动的", "游行队伍经过交通主干道、闹市区的", "游行时间处于交通高峰期的", "将严重影响社会秩序的", "将影响大型群众性活动的正常进行的"]⟩
theorem rule_b0ec215c7918_10 (i : Nat) (e : Evidence) :
    review check_b0ec215c7918_10 i e = positive check_b0ec215c7918_10.mode ↔
    e.scope check_b0ec215c7918_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0ec215c7918_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0ec215c7918_10 i e
example : tests check_b0ec215c7918_10 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十九条（节选）　审计机关应当对下列政府投资或者以政府投资为主的建设项目的预算执行情况和决算，进行审计监督:（一）全部使用预算内投资资金、专项建设基金、政府举借债务筹措的资金等财政资金的；（二）未全部使用财政资金，财政资金占项目总投资的比例超过50%，或者占项目总投资的比例在50%以下，但政府拥有项目建设、运营实际控制权的。
按项核对办理要求
-/
def check_c1ad6430e66b_29 : Rule :=
  ⟨"审计机关应当对下列政府投资或者以政府投资为主的建设项目的预算执行情况和决算，进行审计监督:", .duty, ["全部使用预算内投资资金、专项建设基金、政府举借债务筹措的资金等财政资金的", "未全部使用财政资金，财政资金占项目总投资的比例超过50%，或者占项目总投资的比例在50%以下，但政府拥有项目建设、运营实际控制权的"]⟩
theorem rule_c1ad6430e66b_29 (i : Nat) (e : Evidence) :
    review check_c1ad6430e66b_29 i e = positive check_c1ad6430e66b_29.mode ↔
    e.scope check_c1ad6430e66b_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1ad6430e66b_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1ad6430e66b_29 i e
example : tests check_c1ad6430e66b_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第十五条（节选）　各级人民政府应当扶持下列企业发展生产，有关部门应当依照规定给予投资、金融、税收等优惠政策，并在信息咨询、人才引进、技术改造和服务等方面提供帮助和扶持：（一）在少数民族聚居镇创办的企业；（二）少数民族职工占30%以上的企业；（三）以少数民族为主要服务对象的、经国家确定的少数民族特需商品定点生产企业或者民族贸易企业；（四）县级以上人民政府认为应当扶持的相关企业。
按项核对办理要求
-/
def check_3922394558f4_15 : Rule :=
  ⟨"各级人民政府应当扶持下列企业发展生产，有关部门应当依照规定给予投资、金融、税收等优惠政策，并在信息咨询、人才引进、技术改造和服务等方面提供帮助和扶持：", .duty, ["在少数民族聚居镇创办的企业", "少数民族职工占30%以上的企业", "以少数民族为主要服务对象的、经国家确定的少数民族特需商品定点生产企业或者民族贸易企业", "县级以上人民政府认为应当扶持的相关企业"]⟩
theorem rule_3922394558f4_15 (i : Nat) (e : Evidence) :
    review check_3922394558f4_15 i e = positive check_3922394558f4_15.mode ↔
    e.scope check_3922394558f4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3922394558f4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3922394558f4_15 i e
example : tests check_3922394558f4_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十三条（节选）　有关部门和公共场所管理单位应当不断完善下列设施并加强维护和管理：（一）宣传城市主题景观和公益广告设施；（二）文明行为提示标识；（三）盲道、坡道、电梯、过街提示装置等无障碍设施；（四）公共厕所、垃圾分类投放和存放清运设施及规范标识；（五）其他相关设施。
按项核对办理要求
-/
def check_d75aef215379_33 : Rule :=
  ⟨"有关部门和公共场所管理单位应当不断完善下列设施并加强维护和管理：", .duty, ["宣传城市主题景观和公益广告设施", "文明行为提示标识", "盲道、坡道、电梯、过街提示装置等无障碍设施", "公共厕所、垃圾分类投放和存放清运设施及规范标识", "其他相关设施"]⟩
theorem rule_d75aef215379_33 (i : Nat) (e : Evidence) :
    review check_d75aef215379_33 i e = positive check_d75aef215379_33.mode ↔
    e.scope check_d75aef215379_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d75aef215379_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d75aef215379_33 i e
example : tests check_d75aef215379_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十一条（节选）　县级以上人民政府林业主管部门应当对下列林木种质资源予以重点保护:（一）列入国家和省重点保护野生植物名录的林木种质资源；（二）珍稀、濒危或者本省特有的野生林木种质资源；（三）具有特殊保护价值的乡土树种、主要造林树种等林木种质资源；（四）其他需要重点保护的林木种质资源。
按项核对办理要求
-/
def check_b74b4ce88ee8_11 : Rule :=
  ⟨"县级以上人民政府林业主管部门应当对下列林木种质资源予以重点保护:", .duty, ["列入国家和省重点保护野生植物名录的林木种质资源", "珍稀、濒危或者本省特有的野生林木种质资源", "具有特殊保护价值的乡土树种、主要造林树种等林木种质资源", "其他需要重点保护的林木种质资源"]⟩
theorem rule_b74b4ce88ee8_11 (i : Nat) (e : Evidence) :
    review check_b74b4ce88ee8_11 i e = positive check_b74b4ce88ee8_11.mode ↔
    e.scope check_b74b4ce88ee8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b74b4ce88ee8_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b74b4ce88ee8_11 i e
example : tests check_b74b4ce88ee8_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第七条（节选）　下列耕地应当划为永久基本农田，并建立永久基本农田保护区，实行特殊保护：（一）经国务院有关主管部门或者县级以上地方人民政府批准确定的粮、油生产基地内的耕地；（二）有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田；（三）蔬菜生产基地；（四）农业科研、教学试验田；（五）良种繁育基地。
按项核对办理要求
-/
def check_64607af8c7d6_7 : Rule :=
  ⟨"下列耕地应当划为永久基本农田，并建立永久基本农田保护区，实行特殊保护：", .duty, ["经国务院有关主管部门或者县级以上地方人民政府批准确定的粮、油生产基地内的耕地", "有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田", "蔬菜生产基地", "农业科研、教学试验田", "良种繁育基地"]⟩
theorem rule_64607af8c7d6_7 (i : Nat) (e : Evidence) :
    review check_64607af8c7d6_7 i e = positive check_64607af8c7d6_7.mode ↔
    e.scope check_64607af8c7d6_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64607af8c7d6_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64607af8c7d6_7 i e
example : tests check_64607af8c7d6_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第四条（节选）　具体按照下列规定设立：（一）省级设立总河长、总湖长，副总河长、副总湖长，河长、湖长；（二）市县级设立总河长、总湖长，副总河长、副总湖长，河长、湖长，设区的市还应设立区级河长、湖长；（三）乡、镇、街道级设立河长、湖长。
按项核对办理规定
-/
def check_74a952cfd2f9_4 : Rule :=
  ⟨"具体按照下列规定设立：", .standard, ["省级设立总河长、总湖长，副总河长、副总湖长，河长、湖长", "市县级设立总河长、总湖长，副总河长、副总湖长，河长、湖长，设区的市还应设立区级河长、湖长", "乡、镇、街道级设立河长、湖长"]⟩
theorem rule_74a952cfd2f9_4 (i : Nat) (e : Evidence) :
    review check_74a952cfd2f9_4 i e = positive check_74a952cfd2f9_4.mode ↔
    e.scope check_74a952cfd2f9_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74a952cfd2f9_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74a952cfd2f9_4 i e
example : tests check_74a952cfd2f9_4 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十一条（节选）　对通过巡查或者其他途径发现的问题，各级河长、湖长应当按照下列规定处理：（一）属于自身职责范围或者应由本级人民政府相关部门处理的，应当及时处理或者组织协调和督促相关部门按照职责分工予以处理；（二）依照职责应由上级河长、湖长或者上级人民政府相关部门处理的，提请上一级河长、湖长处理；（三）依照职责应由下级河长、湖长或者下级人民政府相关部门处理的，移交下一级河长、湖长处理。
按项核对办理要求
-/
def check_74a952cfd2f9_11 : Rule :=
  ⟨"对通过巡查或者其他途径发现的问题，各级河长、湖长应当按照下列规定处理：", .duty, ["属于自身职责范围或者应由本级人民政府相关部门处理的，应当及时处理或者组织协调和督促相关部门按照职责分工予以处理", "依照职责应由上级河长、湖长或者上级人民政府相关部门处理的，提请上一级河长、湖长处理", "依照职责应由下级河长、湖长或者下级人民政府相关部门处理的，移交下一级河长、湖长处理"]⟩
theorem rule_74a952cfd2f9_11 (i : Nat) (e : Evidence) :
    review check_74a952cfd2f9_11 i e = positive check_74a952cfd2f9_11.mode ↔
    e.scope check_74a952cfd2f9_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74a952cfd2f9_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74a952cfd2f9_11 i e
example : tests check_74a952cfd2f9_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十七条（节选）　任何单位和个人从事下列行为，应当事先编制完备的施工方案，征得电力设施所有人或者管理人同意并采取必要安全措施后方可进行：（一）其他管道与电力管道交叉通过或者在电力电缆沟内埋设其他管道；（二）在同杆架设其他电力线、通信线、广播电视传输线、安装广播喇叭或者悬挂广告牌等物体。
按项核对办理要求
-/
def check_b939f600d908_17 : Rule :=
  ⟨"任何单位和个人从事下列行为，应当事先编制完备的施工方案，征得电力设施所有人或者管理人同意并采取必要安全措施后方可进行：", .duty, ["其他管道与电力管道交叉通过或者在电力电缆沟内埋设其他管道", "在同杆架设其他电力线、通信线、广播电视传输线、安装广播喇叭或者悬挂广告牌等物体"]⟩
theorem rule_b939f600d908_17 (i : Nat) (e : Evidence) :
    review check_b939f600d908_17 i e = positive check_b939f600d908_17.mode ↔
    e.scope check_b939f600d908_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b939f600d908_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b939f600d908_17 i e
example : tests check_b939f600d908_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十一条（节选）　以招标拍卖挂牌方式取得采矿权的，采矿权人应当在实施开采前办理下列手续：（一）编制矿产资源开发利用方案并报经颁发采矿许可证的自然资源主管部门审批；（二）编制矿山地质环境保护与土地复垦方案并报经颁发采矿许可证的自然资源主管部门审查、公告；（三）依法办理矿山环境影响评价审批手续；（四）法律、法规规定应当办理的其他手续。
按项核对办理要求
-/
def check_06c0be1e6aae_41 : Rule :=
  ⟨"以招标拍卖挂牌方式取得采矿权的，采矿权人应当在实施开采前办理下列手续：", .duty, ["编制矿产资源开发利用方案并报经颁发采矿许可证的自然资源主管部门审批", "编制矿山地质环境保护与土地复垦方案并报经颁发采矿许可证的自然资源主管部门审查、公告", "依法办理矿山环境影响评价审批手续", "法律、法规规定应当办理的其他手续"]⟩
theorem rule_06c0be1e6aae_41 (i : Nat) (e : Evidence) :
    review check_06c0be1e6aae_41 i e = positive check_06c0be1e6aae_41.mode ↔
    e.scope check_06c0be1e6aae_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06c0be1e6aae_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06c0be1e6aae_41 i e
example : tests check_06c0be1e6aae_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十九条（节选）　双方协商代表可以就下列涉及本区域、本行业职工切身利益的事项进行平等协商，签订集体合同：（一）最低工资标准；（二）工资调整的最低幅度；（三）同类工种的定额标准；（四）各工种、岗位的劳动安全和卫生标准；（五）各工种、岗位的职工培训制度；（六）需要进行平等协商的其他事项。
按项核对可选方式
-/
def check_c4ae13643224_39 : Rule :=
  ⟨"双方协商代表可以就下列涉及本区域、本行业职工切身利益的事项进行平等协商，签订集体合同：", .option, ["最低工资标准", "工资调整的最低幅度", "同类工种的定额标准", "各工种、岗位的劳动安全和卫生标准", "各工种、岗位的职工培训制度", "需要进行平等协商的其他事项"]⟩
theorem rule_c4ae13643224_39 (i : Nat) (e : Evidence) :
    review check_c4ae13643224_39 i e = positive check_c4ae13643224_39.mode ↔
    e.scope check_c4ae13643224_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4ae13643224_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4ae13643224_39 i e
example : tests check_c4ae13643224_39 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第十二条（节选）　县级以上人民政府旅游和文化、教育、人力资源和社会保障主管部门应当采取下列措施，培养非物质文化遗产传承人和后继人才：（一）组织代表性传承人、后继人才及相关从业者等参加相关研习和培训；（二）支持高等院校、职业学校建立非物质文化遗产教学、研究基地，设置相关专业和课程，对就学人员按照规定给予资助；（三）支持项目保护单位、代表性传承人或团体（群体）参与非物质文化遗产知识教育和实践活动；（四）引导公民、法人和其他组织参与非物质文化遗产教育培训。
按项核对办理要求
-/
def check_bd265aa28a01_12 : Rule :=
  ⟨"县级以上人民政府旅游和文化、教育、人力资源和社会保障主管部门应当采取下列措施，培养非物质文化遗产传承人和后继人才：", .duty, ["组织代表性传承人、后继人才及相关从业者等参加相关研习和培训", "支持高等院校、职业学校建立非物质文化遗产教学、研究基地，设置相关专业和课程，对就学人员按照规定给予资助", "支持项目保护单位、代表性传承人或团体（群体）参与非物质文化遗产知识教育和实践活动", "引导公民、法人和其他组织参与非物质文化遗产教育培训"]⟩
theorem rule_bd265aa28a01_12 (i : Nat) (e : Evidence) :
    review check_bd265aa28a01_12 i e = positive check_bd265aa28a01_12.mode ↔
    e.scope check_bd265aa28a01_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd265aa28a01_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd265aa28a01_12 i e
example : tests check_bd265aa28a01_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
