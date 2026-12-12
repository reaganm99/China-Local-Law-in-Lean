import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十五条　违反本条例第二十一条的规定，建设单位应当通过招标方式选聘物业服务人而未招标，或者未经批准擅自采用协议方式选聘物业服务人的，由县级以上住房和城乡建设主管部门给予警告并责令限期改正；逾期未改正的，处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_8fbd45f5ed53_95 := ceilingMet 10000000
theorem rule_8fbd45f5ed53_95 (actual : Nat) : check_8fbd45f5ed53_95 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_8fbd45f5ed53_95 9999999, check_8fbd45f5ed53_95 10000000, check_8fbd45f5ed53_95 10000001) = (true, true, false) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第三十九条　违反本条例第十二条第二款、第十五条第二款规定，违法生产、销售、进口特种设备的，由县级以上特种设备安全监督管理部门责令停止违法行为，没收违法生产、销售、进口的特种设备和违法所得，并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_0d63188a0bfd_39 := scaledBand 1 5
theorem rule_0d63188a0bfd_39 (base paid : Nat) :
    check_0d63188a0bfd_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0d63188a0bfd_39 101 100, check_0d63188a0bfd_39 101 101, check_0d63188a0bfd_39 101 505, check_0d63188a0bfd_39 101 506, check_0d63188a0bfd_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第四十五条　违反本条例第二十五条规定的，由县级以上自然资源行政主管部门依法责令改正或者限期治理、拆除非法建筑物和其他设施，恢复土地原状，对违反第（一）、（五）项规定的，并处以耕地开垦费一倍以上两倍以下罚款；违反第（二）项规定的，并处以非法所得百分之十以上百分之五十以下罚款。构成犯罪的，由司法机关依法追究刑事责任。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_959e08de7261_45 := scaledBand 1 2
theorem rule_959e08de7261_45 (base paid : Nat) :
    check_959e08de7261_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_959e08de7261_45 101 100, check_959e08de7261_45 101 101, check_959e08de7261_45 101 202, check_959e08de7261_45 101 203, check_959e08de7261_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十五条　违反本条例第十二条第二款规定的，由县级以上电力行政主管部门责令改正，可以处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_4fd6db380f87_35 := ceilingMet 20000
theorem rule_4fd6db380f87_35 (actual : Nat) : check_4fd6db380f87_35 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_4fd6db380f87_35 19999, check_4fd6db380f87_35 20000, check_4fd6db380f87_35 20001) = (true, true, false) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文
第三十六条　畜禽定点屠宰厂（场）对检疫检验合格的肉品加盖合格验讫印章使用印油的，印油应当符合食品级标准的原料。合格验讫印章使用其他材料的，原材料材质应当符合国家规定，不得对畜禽产品产生污染。
购买印油等原材料，购买记录和凭证保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_68a00af2e0b4_36 := floorMet 2
theorem rule_68a00af2e0b4_36 (actual : Nat) : check_68a00af2e0b4_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_68a00af2e0b4_36 1, check_68a00af2e0b4_36 2, check_68a00af2e0b4_36 3) = (false, true, true) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第二十条　在石峁遗址建设控制地带内进行建设工程前，应当进行考古勘探和环境影响评价。
建设工程的风格、色调应当与遗址的历史风貌和周边的自然环境相协调，建筑高度不得超过九米。工程设计方案应当依法经国务院文物行政部门同意后，报相应的建设行政主管部门批准。
数量上限 · 「不得超过九米」
-/
def check_e26d9d33de57_20 := ceilingMet 9
theorem rule_e26d9d33de57_20 (actual : Nat) : check_e26d9d33de57_20 actual = true ↔ actual - 9 = 0 :=
  ceiling_excess 9 actual
example : (check_e26d9d33de57_20 8, check_e26d9d33de57_20 9, check_e26d9d33de57_20 10) = (true, true, false) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第三十一条　违反本条例第十六条第二款规定，擅自移动保护标志和界桩的，由神木市文物行政主管部门责令限期改正，恢复原状；损坏保护标志和界桩的，由公安机关或者神木市文物行政主管部门给予警告，可以处二百元以下罚款，并依法赔偿损失。
罚款上限 · 「二百元以下罚款」
-/
def check_e26d9d33de57_31 := ceilingMet 20000
theorem rule_e26d9d33de57_31 (actual : Nat) : check_e26d9d33de57_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_e26d9d33de57_31 19999, check_e26d9d33de57_31 20000, check_e26d9d33de57_31 20001) = (true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第二十六条　自然资源行政主管部门对已划定的矿区范围，依照矿山建设规模确定预留期：大型的不超过三年，中型的不超过二年，小型的不超过一年。
在预留期内因特殊情况不能申办采矿许可证的，应当在预留期届满前申请延长。延长的期限不得超过一年。
逾期不申办采矿许可证的，视为放弃已划定的矿区范围。
数量上限 · 「不超过三年」
-/
def check_eca64a133a9b_26 := ceilingMet 3
theorem rule_eca64a133a9b_26 (actual : Nat) : check_eca64a133a9b_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_eca64a133a9b_26 2, check_eca64a133a9b_26 3, check_eca64a133a9b_26 4) = (true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第三十一条　小型以上矿山的采矿许可证有效期按照国家规定确定。开采零星分散的矿产资源，其采矿许可证有效期最长为三年。
采矿许可证有效期届满需要继续采矿的，采矿权人应当在有效期届满的三十日前，到原发证机关申请办理延续登记手续；逾期不办理延续登记手续的，采矿许可证自行废止。
数量上限 · 「最长为三年」
-/
def check_eca64a133a9b_31 := ceilingMet 3
theorem rule_eca64a133a9b_31 (actual : Nat) : check_eca64a133a9b_31 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_eca64a133a9b_31 2, check_eca64a133a9b_31 3, check_eca64a133a9b_31 4) = (true, true, false) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文
第二十三条　信用主体的失信信息应当依据法律、法规和国家规定予以公开，公开期限一般不超过五年，自失信行为认定之日起计算。其中，信用主体被列入严重失信主体名单的信息，公开期限至被移出名单之日。超过公开期限的失信信息应当转为档案保存。法律、法规和国家另有规定的，从其规定。
数量上限 · 「不超过五年」
-/
def check_4f2315f8572f_23 := ceilingMet 5
theorem rule_4f2315f8572f_23 (actual : Nat) : check_4f2315f8572f_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4f2315f8572f_23 4, check_4f2315f8572f_23 5, check_4f2315f8572f_23 6) = (true, true, false) := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第二十一条　股东会或者股东代表会做出决议，必须经半数以上的股东或者股东代表通过。在对下列企业重大问题表决时，必须经三分之二以上的股东或者股东代表通过：
（一）修改企业章程；
（二）增加或者减少注册资本；
（三）对外投资或者提供担保；
（四）企业合并、分立、终止和清算；
（五）企业章程规定的其他事项。
比例下限 · 「半数以上」
-/
def check_10fc39ce3a38_21 := fractionMin 1 2
theorem rule_10fc39ce3a38_21 (total part : Nat) :
    check_10fc39ce3a38_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_10fc39ce3a38_21 2 0, check_10fc39ce3a38_21 2 1, check_10fc39ce3a38_21 2 2, check_10fc39ce3a38_21 0 0, check_10fc39ce3a38_21 2 3) =
    (false, true, true, false, false) := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第二十五条　股份合作企业设监事时，其成员不得少于三人。监事会向股东会或者股东代表会负责并报告工作。
监事会由股东会或者股东代表会选举产生。企业有优先股股东时，监事会成员中应当至少有一名优先股股东代表参加。
监事列席董事会或者经理（厂长）办公会议。
监事会对董事、经理（厂长）执行企业职务时，违反法律、法规或者企业章程的行为进行监督；负责检查企业财务；对董事、经理（厂长）损害企业利益或者股东利益的行为，要求其及时予以纠正；有权提议召开临时股东会或者股东代表会。
股份合作企业不设监事会的，应当设一至二名监事，行使监事会职责。
企业董事、经理（厂长）、财务负责人不得兼任监事。
数量下限 · 「不得少于三人」
-/
def check_10fc39ce3a38_25 := floorMet 3
theorem rule_10fc39ce3a38_25 (actual : Nat) : check_10fc39ce3a38_25 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_10fc39ce3a38_25 2, check_10fc39ce3a38_25 3, check_10fc39ce3a38_25 4) = (false, true, true) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第五十一条　违反本条例第十四条第一款规定，生产、进口、销售国家明令淘汰的用能产品、设备的，使用伪造的节能产品认证标志或者冒用节能产品认证标志的，依照《中华人民共和国产品质量法》的规定处罚。
生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由市场监督行政管理部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，由市场监督行政管理部门吊销营业执照。
使用国家明令淘汰的用能设备或者生产工艺的，由发展改革行政主管部门责令停止使用，没收国家明令淘汰的用能设备；情节严重的，可以由发展改革行政主管部门提出意见，报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_4c1341e9c87e_51 := scaledBand 1 5
theorem rule_4c1341e9c87e_51 (base paid : Nat) :
    check_4c1341e9c87e_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4c1341e9c87e_51 101 100, check_4c1341e9c87e_51 101 101, check_4c1341e9c87e_51 101 505, check_4c1341e9c87e_51 101 506, check_4c1341e9c87e_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文
第三十五条　违反本条例第二十六条规定，收费单位未按规定实行收费公示的，由县级以上财政部门或者价格主管部门责令改正，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_3a6329e2eed0_35 := ceilingMet 500000
theorem rule_3a6329e2eed0_35 (actual : Nat) : check_3a6329e2eed0_35 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_3a6329e2eed0_35 499999, check_3a6329e2eed0_35 500000, check_3a6329e2eed0_35 500001) = (true, true, false) := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第十二条　应聘辅警应当具备以下条件：
（一）具有中华人民共和国国籍；
（二）年满十八周岁；
（三）拥护中华人民共和国宪法，拥护中国共产党领导和社会主义制度；
（四）遵守法律法规，具有良好的政治素质和道德品行；
（五）具有大学专科以上学历；
（六）具备履行岗位职责所需的身体条件、心理素质和工作能力；
（七）国家和本省规定的其他条件。
退役军人应聘辅警，其学历可放宽至高中及同等学力。
年满周岁 · 「年满十八周岁」
-/
def check_e4fbd3fe73ca_12 := floorMet 18
theorem rule_e4fbd3fe73ca_12 (actual : Nat) : check_e4fbd3fe73ca_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_e4fbd3fe73ca_12 17, check_e4fbd3fe73ca_12 18, check_e4fbd3fe73ca_12 19) = (false, true, true) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第十一条　经营者用于贸易结算的电话计时计费装置（含电信企业的程控交换机）、出租车计价器、里程计价表、燃油（气）加油（气）机、衡器和提供用户使用的水表、电能表、煤气（天然气）表、热（流）量计等计费计量器具，应当实行首次强制检定；经过首次强制检定的在用计费计量器具，必须按照国家规定实行失准报废、到期轮换或者周期检定。
未经法定计量检定机构首次强制检定合格的计费计量器具，不得安装和使用；使用未经首次强制检定合格的计费计量器具，其显示的数据不得作为贸易结算的依据。
法定计量检定机构或者被授权的计量检定机构应当在接受强制检定申请之日起，十五个工作日内完成检定。特殊情况不得超过二十个工作日。
数量上限 · 「不得超过二十个工作日」
-/
def check_8f2b8b2069c3_11 := ceilingMet 20
theorem rule_8f2b8b2069c3_11 (actual : Nat) : check_8f2b8b2069c3_11 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_8f2b8b2069c3_11 19, check_8f2b8b2069c3_11 20, check_8f2b8b2069c3_11 21) = (true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十五条　违反本条例第六条规定，未使用国家法定计量单位的，责令改正；属经营性行为的，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_8f2b8b2069c3_35 := ceilingMet 100000
theorem rule_8f2b8b2069c3_35 (actual : Nat) : check_8f2b8b2069c3_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_8f2b8b2069c3_35 99999, check_8f2b8b2069c3_35 100000, check_8f2b8b2069c3_35 100001) = (true, true, false) := by decide

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文
第十五条　财政预算执行情况审计工作实行报告制度。
省级审计部门应当在每年六月底前，依法完成对上一年度省级预算执行情况及其他财政收支情况的审计，及时向省人民政府和审计署提交审计结果报告。
市、县（市、区）审计部门应当比上一级审计部门提前三十日完成对本级上一年度预算执行情况及其他财政收支情况的审计，及时向本级人民政府和上一级审计部门提交审计结果报告。
各级人民政府应当每年及时向本级人民代表大会常务委员会提出对本级预算执行情况及其他财政收支情况的审计工作报告。必要时，本级人民代表大会常务委员会可以对审计工作报告做出决议。
提前量 · 「提前三十日」
-/
def check_e77297139ef6_15 := leadDifference 30
theorem rule_e77297139ef6_15 (actual : Nat) : check_e77297139ef6_15 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_e77297139ef6_15 29, check_e77297139ef6_15 30, check_e77297139ef6_15 31) = (-1, 0, 1) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第五十八条　省邮政管理部门监督检查时，监督检查人员不得少于二人，并出示行政执法证件，被检查的企业应当接受检查并予以配合。
数量下限 · 「不得少于二人」
-/
def check_1dd78c77459d_58 := floorMet 2
theorem rule_1dd78c77459d_58 (actual : Nat) : check_1dd78c77459d_58 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1dd78c77459d_58 1, check_1dd78c77459d_58 2, check_1dd78c77459d_58 3) = (false, true, true) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第二十八条　违反本条例第二十一条、第二十二条规定，未取得采集证或者未按照采集证的规定采集省重点保护野生植物的，由县级以上野生植物保护主管部门没收所采集的野生植物和违法所得，可以并处违法所得二倍以上五倍以下罚款；有采集证的，并可以吊销采集证。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_dfa9e110d150_28 := scaledBand 2 5
theorem rule_dfa9e110d150_28 (base paid : Nat) :
    check_dfa9e110d150_28 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_dfa9e110d150_28 101 201, check_dfa9e110d150_28 101 202, check_dfa9e110d150_28 101 505, check_dfa9e110d150_28 101 506, check_dfa9e110d150_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第三十条　违反本条例第二十三条规定，非法出售、收购国家和省重点保护野生植物的，由县级以上野生植物保护主管部门或者市场监督管理部门没收野生植物和违法所得，可以并处违法所得五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_dfa9e110d150_30 := scaledBand 5 10
theorem rule_dfa9e110d150_30 (base paid : Nat) :
    check_dfa9e110d150_30 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_dfa9e110d150_30 101 504, check_dfa9e110d150_30 101 505, check_dfa9e110d150_30 101 1010, check_dfa9e110d150_30 101 1011, check_dfa9e110d150_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第十一条　食品小作坊、小餐饮和食品摊贩采购食品原料、辅料、食品添加剂以及食品相关产品，应当落实索证索票制度，进行进货查验并建立进货查验记录，如实记录食品原料、食品添加剂和食品相关产品的生产日期、保质期、名称、规格、批号、数量、供货者名称以及联系方式、进货日期。
食品小作坊、小餐饮索证索票和进货查验记录保存期限不少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_24bcf4fbd2f5_11 := floorMet 1
theorem rule_24bcf4fbd2f5_11 (actual : Nat) : check_24bcf4fbd2f5_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_24bcf4fbd2f5_11 0, check_24bcf4fbd2f5_11 1, check_24bcf4fbd2f5_11 2) = (false, true, true) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第十四条　集贸市场、集中经营区的开办者或者食品柜台的出租者、展销会的举办者应当做好以下工作：
（一）查验食品经营者的许可证、登记卡和从业人员健康证明;
（二）检查食品经营者的生产经营环境和条件，发现有违反食品安全相关规定的，应当及时制止并报告市场监督管理部门;
（三）举办临时性食品展销活动，应当提前5日向所在地县（市、区）市场监督管理部门备案；
（四）建立食品经营者档案，记载食品经营者的基本情况、经营项目、商品信息，指导并督促食品经营者建立生产经营台账，执行食品安全制度;
（五）建立食品经营者管理制度，加强培训。
提前量 · 「提前5日」
-/
def check_24bcf4fbd2f5_14 := leadDifference 5
theorem rule_24bcf4fbd2f5_14 (actual : Nat) : check_24bcf4fbd2f5_14 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_24bcf4fbd2f5_14 4, check_24bcf4fbd2f5_14 5, check_24bcf4fbd2f5_14 6) = (-1, 0, 1) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第二十三条　 食品小作坊应当建立生产、销售台账，如实记录生产食品的名称、规格、数量、食品添加剂的使用情况、生产日期、销售去向等内容。
生产销售台账保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_24bcf4fbd2f5_23 := floorMet 1
theorem rule_24bcf4fbd2f5_23 (actual : Nat) : check_24bcf4fbd2f5_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_24bcf4fbd2f5_23 0, check_24bcf4fbd2f5_23 1, check_24bcf4fbd2f5_23 2) = (false, true, true) := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第三十四条　违反本条例第七条第三款和第十条第四款规定，有下列情形之一的，由县级以上市场监督管理部门予以取缔，没收违法生产经营的食盐和违法所得。违法生产经营的食盐货值金额不足一万元的，可以处五万元以下的罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下的罚款：
非食盐定点生产企业和个人生产食盐的；
非食盐定点批发企业和个人经营食盐批发业务的。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_3dbf31db2e1d_34 := scaledBand 5 10
theorem rule_3dbf31db2e1d_34 (base paid : Nat) :
    check_3dbf31db2e1d_34 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_3dbf31db2e1d_34 101 504, check_3dbf31db2e1d_34 101 505, check_3dbf31db2e1d_34 101 1010, check_3dbf31db2e1d_34 101 1011, check_3dbf31db2e1d_34 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
