import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文
第二十五条　专利行政部门处理专利侵权纠纷，应当自收到请求书等材料之日起三个工作日内作出是否受理决定，并书面通知请求人；不予受理的，应当向请求人书面说明理由。
期限余量 · 「自收到请求书等材料之日起三个工作日内」
-/
def left_4028abcc61277793016127f65b5736b2 := remaining .workday 3
theorem rule_4028abcc61277793016127f65b5736b2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f65b5736b2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127f65b5736b2 .workday 2, left_4028abcc61277793016127f65b5736b2 .workday 3, left_4028abcc61277793016127f65b5736b2 .workday 4, left_4028abcc61277793016127f65b5736b2 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文
第四十六条　违反本条例第二十三条第二款规定，医疗机构、受委托单位未按中药饮片代煎质量管理规范提供代煎服务的，由中医药主管部门责令改正，可以处三千元以上二万元以下罚款；未建立中药饮片代煎全过程记录制度或者质量跟踪、监控、追溯体系的，由中医药主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def fine_ff8081817c92e0b4017ca1d191ef0574 := inBand 300000 2000000
theorem rule_ff8081817c92e0b4017ca1d191ef0574 (fen : Nat) :
    fine_ff8081817c92e0b4017ca1d191ef0574 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_ff8081817c92e0b4017ca1d191ef0574 299999, fine_ff8081817c92e0b4017ca1d191ef0574 300000, fine_ff8081817c92e0b4017ca1d191ef0574 2000000, fine_ff8081817c92e0b4017ca1d191ef0574 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文
第三十二条　主席团应当根据预算法律、法规和本行政区域实际情况，制定财政预算审查批准工作制度，明确重点审查内容，规定听取代表和有关方面意见建议等规则。
主席团应当督促乡镇人民政府将本级人民代表大会批准的财政预算、预算调整、决算、预算执行情况的报告及报表在批准后二十日内向社会公开。
期限余量 · 「二十日内」
-/
def left_ff80818189e35e49018a025b39574101 := remaining .day 20
theorem rule_ff80818189e35e49018a025b39574101 (used : Nat) :
    (∃ r : Int, left_ff80818189e35e49018a025b39574101 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818189e35e49018a025b39574101 .day 19, left_ff80818189e35e49018a025b39574101 .day 20, left_ff80818189e35e49018a025b39574101 .day 21, left_ff80818189e35e49018a025b39574101 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文
第三十四条　从业单位违反本条例第十五条第一款规定，篡改、伪造工程资料，或者违反本条例第二十八条第二款规定，拒绝、阻碍检查或者隐匿、谎报有关情况和资料的，由交通运输主管部门责令改正，给予警告，并处三万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，并由原发证机关降低其资质等级或者吊销其资质证书。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808081752b7d43017688904ab2157e := inBand 3000000 10000000
theorem rule_ff808081752b7d43017688904ab2157e (fen : Nat) :
    fine_ff808081752b7d43017688904ab2157e fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808081752b7d43017688904ab2157e 2999999, fine_ff808081752b7d43017688904ab2157e 3000000, fine_ff808081752b7d43017688904ab2157e 10000000, fine_ff808081752b7d43017688904ab2157e 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文
第二十一条　产品质量检验机构应当依法按照标准和有关规定，客观、公正、及时地出具检验结果，并对检验结果的真实性负责。
生产者、销售者对检验结果有异议的，可以自收到检验结果之日起十五日内向实施监督检查的机关或者其上级机关申请复检，由受理复检的机关作出复检结论。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_4028abcc6127779301612863cc7622ce := remaining .day 15
theorem rule_4028abcc6127779301612863cc7622ce (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612863cc7622ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612863cc7622ce .day 14, left_4028abcc6127779301612863cc7622ce .day 15, left_4028abcc6127779301612863cc7622ce .day 16, left_4028abcc6127779301612863cc7622ce .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文
第三十一条　代表应当自收到承办单位办理代表建议、批评和意见答复之日起十五日内，通过代表建议、批评和意见数字化应用系统对办理工作作出客观公正的评价。
期限余量 · 「自收到承办单位办理代表建议、批评和意见答复之日起十五日内」
-/
def left_ff8081818c24e05b018c6c5fdc965289 := remaining .day 15
theorem rule_ff8081818c24e05b018c6c5fdc965289 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c6c5fdc965289 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018c6c5fdc965289 .day 14, left_ff8081818c24e05b018c6c5fdc965289 .day 15, left_ff8081818c24e05b018c6c5fdc965289 .day 16, left_ff8081818c24e05b018c6c5fdc965289 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文
第三十六条　经营者违反本条例第十九条第一款规定，拒绝提供定价成本监审所需资料或者提供虚假资料的，由价格主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127f5190f353e := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f5190f353e (fen : Nat) :
    fine_4028abcc61277793016127f5190f353e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f5190f353e 999999, fine_4028abcc61277793016127f5190f353e 1000000, fine_4028abcc61277793016127f5190f353e 5000000, fine_4028abcc61277793016127f5190f353e 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文
第二十三条　职工代表大会代表、企业工会可以就厂务公开制度的执行情况、厂务公开的具体事项提出意见和建议，厂务公开责任人应当在三十日内给予答复或者说明，对需要整改的事项应当采取措施及时整改。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f45ee83476 := remaining .day 30
theorem rule_4028abcc61277793016127f45ee83476 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f45ee83476 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f45ee83476 .day 29, left_4028abcc61277793016127f45ee83476 .day 30, left_4028abcc61277793016127f45ee83476 .day 31, left_4028abcc61277793016127f45ee83476 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文
第二十六条　违反本条例第十七条第一款规定，专用车辆未按规定安装或者正常使用卫星定位系统以及安全提醒设备、可视设备的，由公安机关交通管理部门责令改正，限期安装，对车辆所有人或者管理人处以二百元的罚款；属于驾驶人责任的，对驾驶人处以二百元的罚款。
违反本条例第十七条第三款规定，专用车辆所有人或者管理人使用未经业务技能和安全培训的驾驶人驾驶专用车辆的，由县级以上人民政府确定的部门责令改正，处以二千元以上五千元以下的罚款。公安机关交通管理部门应当予以配合。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff80808177e75f880178d8a9f8281cd7 := inBand 200000 500000
theorem rule_ff80808177e75f880178d8a9f8281cd7 (fen : Nat) :
    fine_ff80808177e75f880178d8a9f8281cd7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff80808177e75f880178d8a9f8281cd7 199999, fine_ff80808177e75f880178d8a9f8281cd7 200000, fine_ff80808177e75f880178d8a9f8281cd7 500000, fine_ff80808177e75f880178d8a9f8281cd7 500001) =
    (false, true, true, false) := by decide

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文
第四十五条　中介机构违反本规定第二十八条规定，未向社会公开承诺出具相关报告的期限或者未将相关承诺期限报有关中介机构行业主管部门备案的，由有关中介机构行业主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167c05ff3a42adf := inBand 3000000 10000000
theorem rule_2c90e5ba65c68cf70167c05ff3a42adf (fen : Nat) :
    fine_2c90e5ba65c68cf70167c05ff3a42adf fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167c05ff3a42adf 2999999, fine_2c90e5ba65c68cf70167c05ff3a42adf 3000000, fine_2c90e5ba65c68cf70167c05ff3a42adf 10000000, fine_2c90e5ba65c68cf70167c05ff3a42adf 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文
第二十三条　公共体育设施管理单位应当自公共体育设施工程竣工验收合格之日起三十日内，将该设施的名称、地址、服务项目等内容报所在地县级以上人民政府体育行政部门备案。
已建公共体育设施的管理单位应当自本条例施行之日起三十日内办妥备案手续。
期限余量 · 「自公共体育设施工程竣工验收合格之日起三十日内」
-/
def left_4028abcc612777930161285a22951980 := remaining .day 30
theorem rule_4028abcc612777930161285a22951980 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285a22951980 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285a22951980 .day 29, left_4028abcc612777930161285a22951980 .day 30, left_4028abcc612777930161285a22951980 .day 31, left_4028abcc612777930161285a22951980 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文
第三十一条　省公共信用工作机构、省发展和改革部门应当自受理异议或者复核申请之日起五个工作日内处理完毕；情况复杂的，经省发展和改革部门负责人批准，可以适当延长处理期限，但累计不得超过二十个工作日。
省公共信用工作机构应当建立异议处理档案。
期限余量 · 「自受理异议或者复核申请之日起五个工作日内」
-/
def left_4028abcc61277793016128295b9f6c31 := remaining .workday 5
theorem rule_4028abcc61277793016128295b9f6c31 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128295b9f6c31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016128295b9f6c31 .workday 4, left_4028abcc61277793016128295b9f6c31 .workday 5, left_4028abcc61277793016128295b9f6c31 .workday 6, left_4028abcc61277793016128295b9f6c31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文
第二十五条　公共管理和服务机构申请使用无条件共享数据的，公共数据主管部门应当在两个工作日内予以共享。
申请使用受限共享数据的，公共数据主管部门应当自收到申请之日起一个工作日内征求数据提供单位意见，数据提供单位应当在三个工作日内反馈意见。数据提供单位同意共享的，公共数据主管部门应当在两个工作日内予以共享。数据提供单位不同意共享的，应当说明理由，公共数据主管部门应当自收到反馈意见之日起两个工作日内完成审核，认为应当共享的，应当在两个工作日内予以共享，并告知数据提供单位；认为不应当共享的，应当立即告知提出申请的公共管理和服务机构。
期限余量 · 「自收到反馈意见之日起两个工作日内」
-/
def left_ff8081819b697249019b9134da5a40a3 := remaining .workday 2
theorem rule_ff8081819b697249019b9134da5a40a3 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b9134da5a40a3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081819b697249019b9134da5a40a3 .workday 1, left_ff8081819b697249019b9134da5a40a3 .workday 2, left_ff8081819b697249019b9134da5a40a3 .workday 3, left_ff8081819b697249019b9134da5a40a3 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文
第二十条　设立省级森林公园，由设区的市或者县（市、区）人民政府提出申请，报省林业行政主管部门认定命名。
省林业行政主管部门应当自收到申请之日起十个工作日内，组织有关部门和专家对是否符合本条例第十九条规定的条件进行评审；经评审符合条件的，应当自评审结束之日起十个工作日内予以认定命名。未经认定命名，任何单位和个人不得使用省级森林公园名称。
省级森林公园因森林风景资源质量下降不再符合质量等级标准或者森林公园主体功能无法发挥的，省林业行政主管部门应当撤销命名并向社会公告。
国家级森林公园的设立和管理按照国家有关规定执行。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8081819ff54ab801a064f13c2709a9 := remaining .workday 10
theorem rule_ff8081819ff54ab801a064f13c2709a9 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a064f13c2709a9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54ab801a064f13c2709a9 .workday 9, left_ff8081819ff54ab801a064f13c2709a9 .workday 10, left_ff8081819ff54ab801a064f13c2709a9 .workday 11, left_ff8081819ff54ab801a064f13c2709a9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文
第五十三条　货运车辆违反本条例第三十四条第一款规定超限运输的，由设区的市、县（市、区）交通运输主管部门按照下列规定处理：
（一）
车货总质量未超过最高限值百分之二十的，给予批评教育，可以不予处罚；
（二）
车货总质量超过最高限值百分之二十以上百分之五十以下的，对百分之二十以上百分之五十以下的部分，处每吨三百元罚款；
（三）
车货总质量超过最高限值百分之五十的，对百分之二十以上百分之五十以下的部分，处每吨三百元罚款；对超过百分之五十的部分，处每吨五百元罚款。最高不得超过三万元。
对卸载在固定超限运输检测站点的超限货物，当事人应当自卸载之日起十日内领取。逾期不领取的，经再次通知限期领取后仍不领取的，设区的市、县（市、区）交通运输主管部门可以采取依法拍卖、变卖、清理等方式予以处置。拍卖、变卖所得扣除合理支出后上缴国库。
期限余量 · 「自卸载之日起十日内」
-/
def left_ff80808172b5f24f017304b256d92334 := remaining .day 10
theorem rule_ff80808172b5f24f017304b256d92334 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f017304b256d92334 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808172b5f24f017304b256d92334 .day 9, left_ff80808172b5f24f017304b256d92334 .day 10, left_ff80808172b5f24f017304b256d92334 .day 11, left_ff80808172b5f24f017304b256d92334 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文
第三十一条　拖拉机、联合收割机投入使用前，其所有人应当依照《农业机械安全监督管理条例》的规定向所在地县（市、区）农业机械化主管部门申请登记，取得相关证书和牌照。
拖拉机、联合收割机操作人员应当经培训并参加县（市、区）农业机械化主管部门组织的考试；经考试合格后，方可上机操作。农业机械化主管部门应当在其考试合格后两个工作日内核发相应的操作证件。
期限余量 · 「两个工作日内」
-/
def left_ff808181971b83ab0197ce30e5fa70c6 := remaining .workday 2
theorem rule_ff808181971b83ab0197ce30e5fa70c6 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197ce30e5fa70c6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808181971b83ab0197ce30e5fa70c6 .workday 1, left_ff808181971b83ab0197ce30e5fa70c6 .workday 2, left_ff808181971b83ab0197ce30e5fa70c6 .workday 3, left_ff808181971b83ab0197ce30e5fa70c6 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文
第三十二条　违反本规定第十九条规定，规模农产品生产者销售农产品时未开具农产品承诺达标合格证的，由农产品质量监督管理部门给予批评教育，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181971b83ab0197ce2b34be7059 := inBand 10000 100000
theorem rule_ff808181971b83ab0197ce2b34be7059 (fen : Nat) :
    fine_ff808181971b83ab0197ce2b34be7059 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181971b83ab0197ce2b34be7059 9999, fine_ff808181971b83ab0197ce2b34be7059 10000, fine_ff808181971b83ab0197ce2b34be7059 100000, fine_ff808181971b83ab0197ce2b34be7059 100001) =
    (false, true, true, false) := by decide

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文
第三十条　农业生产经营者违反本条例第二十六条第二款规定，在特定区域、特定时段内或者对特定农作物使用列入限制使用农药名录的农药的，由县级以上人民政府农业农村主管部门责令改正，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818191d62db00191ef69184668c5 := inBand 200000 1000000
theorem rule_ff80818191d62db00191ef69184668c5 (fen : Nat) :
    fine_ff80818191d62db00191ef69184668c5 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818191d62db00191ef69184668c5 199999, fine_ff80818191d62db00191ef69184668c5 200000, fine_ff80818191d62db00191ef69184668c5 1000000, fine_ff80818191d62db00191ef69184668c5 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文
第二十五条　村集体经济组织应当保障其成员对本集体资产经营和财务管理的知情权、监督权。
村集体经济组织应当按月或者按季度向本集体经济组织成员公开财务明细账目；发生重大财务事项的，应当自重大财务事项发生之日起五日内向本集体经济组织成员公布。重大财务事项的标准由县（市、区）人民政府确定。
村集体经济组织监督机构应当履行民主理财的监督职能，对农村集体资产经营管理和财务收支进行审查，及时公布审查情况。
期限余量 · 「自重大财务事项发生之日起五日内」
-/
def left_ff80808175265dd401752a26b6fc02ce := remaining .day 5
theorem rule_ff80808175265dd401752a26b6fc02ce (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401752a26b6fc02ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd401752a26b6fc02ce .day 4, left_ff80808175265dd401752a26b6fc02ce .day 5, left_ff80808175265dd401752a26b6fc02ce .day 6, left_ff80808175265dd401752a26b6fc02ce .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文
第十条　工商行政管理部门应当在收到登记申请之日起二十日内做出决定。对符合条件的，发给营业执照；对不符合条件的，不予核准登记并给予书面说明。
期限余量 · 「二十日内」
-/
def left_4028abcc6127779301612863b09d22b6 := remaining .day 20
theorem rule_4028abcc6127779301612863b09d22b6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612863b09d22b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612863b09d22b6 .day 19, left_4028abcc6127779301612863b09d22b6 .day 20, left_4028abcc6127779301612863b09d22b6 .day 21, left_4028abcc6127779301612863b09d22b6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文
第三十三条　违反本条例第十七条规定，擅自将运达动物屠宰加工场所的动物外运出场的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817b14a0ad017b1a599bec0fd0 := inBand 500000 5000000
theorem rule_ff8081817b14a0ad017b1a599bec0fd0 (fen : Nat) :
    fine_ff8081817b14a0ad017b1a599bec0fd0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817b14a0ad017b1a599bec0fd0 499999, fine_ff8081817b14a0ad017b1a599bec0fd0 500000, fine_ff8081817b14a0ad017b1a599bec0fd0 5000000, fine_ff8081817b14a0ad017b1a599bec0fd0 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文
第十条　劳动人事争议调解，可以由当事人向劳动人事争议调解组织申请调解，也可以由劳动人事争议调解组织在征得双方当事人同意后主动调解。当事人一方明确拒绝调解的，劳动人事争议调解组织不得调解，并应当通知另一方当事人。
劳动人事争议调解组织收到调解申请后，应当予以登记，及时组织调解，并自收到调解申请之日起十五日内结束调解，但双方当事人同意延期的除外。
期限余量 · 「自收到调解申请之日起十五日内」
-/
def left_ff808081752b7d4301752ef78e87012e := remaining .day 15
theorem rule_ff808081752b7d4301752ef78e87012e (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301752ef78e87012e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081752b7d4301752ef78e87012e .day 14, left_ff808081752b7d4301752ef78e87012e .day 15, left_ff808081752b7d4301752ef78e87012e .day 16, left_ff808081752b7d4301752ef78e87012e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文
第二十三条　人力资源社会保障主管部门应当自接到投诉之日起五个工作日内依法决定是否受理，并于受理之日起立案查处。人力资源社会保障主管部门通过日常巡视检查、书面审查、专项检查、接受举报等形式发现用人单位有劳动保障违法行为，需要进行调查处理的，应当及时立案查处。
期限余量 · 「自接到投诉之日起五个工作日内」
-/
def left_ff808081752b7d4301752efd16ec014a := remaining .workday 5
theorem rule_ff808081752b7d4301752efd16ec014a (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301752efd16ec014a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081752b7d4301752efd16ec014a .workday 4, left_ff808081752b7d4301752efd16ec014a .workday 5, left_ff808081752b7d4301752efd16ec014a .workday 6, left_ff808081752b7d4301752efd16ec014a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文
第五十五条　定点医药机构以外的单位或者个人，协助他人以欺诈、伪造证明材料或者其他手段骗取基本医疗保险待遇的，由医疗保障主管部门责令改正，对单位处骗取金额一倍以上三倍以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80808177e75f880178d49faef81488 := inBand 100000 1000000
theorem rule_ff80808177e75f880178d49faef81488 (fen : Nat) :
    fine_ff80808177e75f880178d49faef81488 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808177e75f880178d49faef81488 99999, fine_ff80808177e75f880178d49faef81488 100000, fine_ff80808177e75f880178d49faef81488 1000000, fine_ff80808177e75f880178d49faef81488 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文
第二十一条　侵占、贪污、挪用捐赠财产的，由县级以上人民政府有关部门责令退还所用、所得款物，并处以三千元以上三万元以下罚款；对直接责任人员依照有关规定予以处理。
依照前款追缴的捐赠款物，应当用于原捐赠目的和用途。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081817b39d2f9017b3e92c05506e7 := inBand 300000 3000000
theorem rule_ff8081817b39d2f9017b3e92c05506e7 (fen : Nat) :
    fine_ff8081817b39d2f9017b3e92c05506e7 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081817b39d2f9017b3e92c05506e7 299999, fine_ff8081817b39d2f9017b3e92c05506e7 300000, fine_ff8081817b39d2f9017b3e92c05506e7 3000000, fine_ff8081817b39d2f9017b3e92c05506e7 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文
第三十二条　侨务行政管理部门和其他有关部门应当公布接受华侨投诉的方式，方便华侨投诉。
侨务行政管理部门接到投诉后，对属于本部门职责的，应当及时受理、核实，并及时反馈办理结果；对不属于本部门职责的，应当及时移交其他有关部门办理，并告知投诉人。对移交的投诉事项，应当督促有关部门及时办理。
其他有关部门接到投诉后，对当场能够办理的事项，应当当场办理；对需要调查、取证、协调的事项，应当自受理之日起十五个工作日内将处理意见答复投诉人，同时告知同级侨务行政管理部门。
投诉事项重大，或者投诉事项需由几个部门共同处理的，侨务行政管理部门可以提请本级人民政府或者上级侨务行政管理部门处理。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_2c90e5bb65c68cfd0166af4753bd0887 := remaining .workday 15
theorem rule_2c90e5bb65c68cfd0166af4753bd0887 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0166af4753bd0887 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5bb65c68cfd0166af4753bd0887 .workday 14, left_2c90e5bb65c68cfd0166af4753bd0887 .workday 15, left_2c90e5bb65c68cfd0166af4753bd0887 .workday 16, left_2c90e5bb65c68cfd0166af4753bd0887 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文
第二十二条　违反本条例第九条第二款规定，擅自移动或者破坏保护区的界碑、标志物和保护设施的，由保护区管理机构责令改正，可处二百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161288ff30a4690 := inBand 200000 500000
theorem rule_4028abcc612777930161288ff30a4690 (fen : Nat) :
    fine_4028abcc612777930161288ff30a4690 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161288ff30a4690 199999, fine_4028abcc612777930161288ff30a4690 200000, fine_4028abcc612777930161288ff30a4690 500000, fine_4028abcc612777930161288ff30a4690 500001) =
    (false, true, true, false) := by decide

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文
第二十二条　组织编制机关应当自保护规划批准之日起三十日内公布经依法批准的保护规划。
经依法批准的保护规划是保护和管理历史文化名城、街区、名镇、名村的依据。任何单位和个人应当遵守保护规划，服从规划管理。
期限余量 · 「自保护规划批准之日起三十日内」
-/
def left_ff80808175265dd4017529d13df40126 := remaining .day 30
theorem rule_ff80808175265dd4017529d13df40126 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017529d13df40126 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd4017529d13df40126 .day 29, left_ff80808175265dd4017529d13df40126 .day 30, left_ff80808175265dd4017529d13df40126 .day 31, left_ff80808175265dd4017529d13df40126 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文
第十七条　县、乡两级人民代表大会的代表总名额经确定后，不再变动。行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依法重新确定。
依照前款规定重新确定代表名额的，应当在三十日内将重新确定代表名额的情况依照本细则第十六条的规定进行备案。
期限余量 · 「三十日内」
-/
def left_ff80808177e75f880178fc8a0b9a48e5 := remaining .day 30
theorem rule_ff80808177e75f880178fc8a0b9a48e5 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fc8a0b9a48e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178fc8a0b9a48e5 .day 29, left_ff80808177e75f880178fc8a0b9a48e5 .day 30, left_ff80808177e75f880178fc8a0b9a48e5 .day 31, left_ff80808177e75f880178fc8a0b9a48e5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文
第十八条　有关人民政府和工作部门对《行政执法监督决定书》有异议的，可以自收到之日起三十日内书面提出复核申请。
县级以上人民政府应当自收到申请之日起十五日内予以复核。
期限余量 · 「自收到之日起三十日内」
-/
def left_ff8081818364da140183e4c289630eca := remaining .day 30
theorem rule_ff8081818364da140183e4c289630eca (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183e4c289630eca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364da140183e4c289630eca .day 29, left_ff8081818364da140183e4c289630eca .day 30, left_ff8081818364da140183e4c289630eca .day 31, left_ff8081818364da140183e4c289630eca .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文
第二十八条　经营者违反本条例第十五条第一款、第二款规定进行有奖销售的，由监督检查部门处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff80818182258144018267e95c7d5538 := inBand 20000000 50000000
theorem rule_ff80818182258144018267e95c7d5538 (fen : Nat) :
    fine_ff80818182258144018267e95c7d5538 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818182258144018267e95c7d5538 19999999, fine_ff80818182258144018267e95c7d5538 20000000, fine_ff80818182258144018267e95c7d5538 50000000, fine_ff80818182258144018267e95c7d5538 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文
第十七条　违反本规定第十条第一项至第三项、第五项规定，知道或者应当知道他人从事无合法来源证明进口货物经营行为，仍为其提供便利的，由行政执法部门责令停止违法行为，没收违法所得和专门用于违法活动的运输工具、设备，并处三千元以上三万元以下罚款；情节严重的，并处三万元以上三十万元以下罚款。
违反本规定第十条第四项规定，知道或者应当知道他人从事无合法来源证明进口货物经营行为，仍为其提供码头靠泊服务的，由行政执法部门责令停止违法行为，没收违法所得和专门用于违法活动的设备，并处五万元以上五十万元以下罚款；情节严重的，由港口行政管理部门并处吊销港口经营许可证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_2c90e5b96c128b4c016cd0c810ef1363 := inBand 3000000 30000000
theorem rule_2c90e5b96c128b4c016cd0c810ef1363 (fen : Nat) :
    fine_2c90e5b96c128b4c016cd0c810ef1363 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cd0c810ef1363 2999999, fine_2c90e5b96c128b4c016cd0c810ef1363 3000000, fine_2c90e5b96c128b4c016cd0c810ef1363 30000000, fine_2c90e5b96c128b4c016cd0c810ef1363 30000001) =
    (false, true, true, false) := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文
第二十三条　规划草案报送衔接审查时，应当同时报送规划草案编制说明、征求意见和采纳情况、专家咨询论证意见等材料。发展改革主管部门应当在收到规划草案后十五个工作日内出具衔接审查意见。
规划编制部门对发展改革主管部门提出的修改意见，应当研究处理，需要时应当沟通协商；协商不一致的，由本级人民政府协调解决。
期限余量 · 「十五个工作日内」
-/
def left_ff8081819dba1254019dcda7c9e928fd := remaining .workday 15
theorem rule_ff8081819dba1254019dcda7c9e928fd (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dcda7c9e928fd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819dba1254019dcda7c9e928fd .workday 14, left_ff8081819dba1254019dcda7c9e928fd .workday 15, left_ff8081819dba1254019dcda7c9e928fd .workday 16, left_ff8081819dba1254019dcda7c9e928fd .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文
第二十六条　台湾事务主管部门接到投诉后，对属于本部门职责的，应当及时受理、核实，并及时反馈办理结果；对不属于本部门职责的，应当及时移交其他有关部门办理，并告知投诉人。对移交的投诉事项，应当督促有关部门及时办理。
县级以上人民政府其他有关部门接到投诉后，对当场能够办理的事项，应当当场办理；对需要调查、取证、协调的事项，应当自受理之日起十五个工作日内将处理意见答复投诉人，同时告知同级台湾事务主管部门。
投诉事项重大、复杂的，台湾事务主管部门可以提请同级人民政府或者上级台湾事务主管部门处理。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff80808177e75f880178d9abfa3a1f7e := remaining .workday 15
theorem rule_ff80808177e75f880178d9abfa3a1f7e (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178d9abfa3a1f7e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80808177e75f880178d9abfa3a1f7e .workday 14, left_ff80808177e75f880178d9abfa3a1f7e .workday 15, left_ff80808177e75f880178d9abfa3a1f7e .workday 16, left_ff80808177e75f880178d9abfa3a1f7e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文
第十二条　个人申请从事司法鉴定业务的，应当通过拟执业的司法鉴定机构，向所在地设区的市司法行政部门提交书面材料，由设区的市司法行政部门报省司法行政部门审核。省司法行政部门应当自收到申请材料之日起二十个工作日内作出决定，对符合条件的，予以登记，颁发《司法鉴定人执业证》；对不符合条件的，作出不予登记的书面决定并说明理由。
期限余量 · 「自收到申请材料之日起二十个工作日内」
-/
def left_4028abcc61277793016127f53a1c3563 := remaining .workday 20
theorem rule_4028abcc61277793016127f53a1c3563 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f53a1c3563 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127f53a1c3563 .workday 19, left_4028abcc61277793016127f53a1c3563 .workday 20, left_4028abcc61277793016127f53a1c3563 .workday 21, left_4028abcc61277793016127f53a1c3563 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文
第四十七条　常务委员会组成人员提出的审议意见，由有关专门委员会或者常务委员会工作机构归纳整理。
归纳整理后的审议意见应当全面、准确反映常务委员会组成人员的意见，并可以附整改问题清单。
归纳整理后的审议意见，经主任会议讨论通过后七日内，连同有关执法检查报告、专题调查研究报告等材料，由常务委员会办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。必要时，可以召开审议意见交办会。
常务委员会组成人员审议专项工作报告时对报告机关工作人员履职情况提出的意见，由常务委员会办事机构抄送有关单位。
期限余量 · 「七日内」
-/
def left_ff808181971b89730197ce275f7d3c80 := remaining .day 7
theorem rule_ff808181971b89730197ce275f7d3c80 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197ce275f7d3c80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181971b89730197ce275f7d3c80 .day 6, left_ff808181971b89730197ce275f7d3c80 .day 7, left_ff808181971b89730197ce275f7d3c80 .day 8, left_ff808181971b89730197ce275f7d3c80 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文
第二十二条　违反第十六条、第十七条规定，法律、法规已有行政处罚规定的，由市场监督管理部门或者其他有关行政主管部门依其规定予以处罚；法律、法规尚未规定的，市场监督管理部门根据情节轻重处一千元以上三万元以下罚款。
利用合同违法行为的非法所得，市场监督管理部门和其他有关行政主管部门应当依法追缴，并按规定返还有关当事人。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_ff8081817b39cfd9017b3e95ae250763 := inBand 100000 3000000
theorem rule_ff8081817b39cfd9017b3e95ae250763 (fen : Nat) :
    fine_ff8081817b39cfd9017b3e95ae250763 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff8081817b39cfd9017b3e95ae250763 99999, fine_ff8081817b39cfd9017b3e95ae250763 100000, fine_ff8081817b39cfd9017b3e95ae250763 3000000, fine_ff8081817b39cfd9017b3e95ae250763 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文
第六十四条　违反本条例第四十六条第六款规定，露天堆放、就地清洗或者违法加工塑料废弃物造成环境污染的，由生态环境主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a06530e1081c3f := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a06530e1081c3f (fen : Nat) :
    fine_ff8081819ff541ea01a06530e1081c3f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06530e1081c3f 199999, fine_ff8081819ff541ea01a06530e1081c3f 200000, fine_ff8081819ff541ea01a06530e1081c3f 2000000, fine_ff8081819ff541ea01a06530e1081c3f 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文
第八十条　自然资源主管部门作出责令停止建设的决定后，当事人不停止建设的，自然资源主管部门应当立即向本级人民政府报告。设区的市、县（市、区）人民政府应当责成有关部门采取拆除继续建设部分、查封施工现场等措施。
自然资源主管部门作出责令限期拆除的决定后，当事人逾期不拆除又在法定期限内不申请行政复议或者不提起行政诉讼的，自然资源主管部门应当自法定期限届满之日起十五日内向本级人民政府报告。设区的市、县（市、区）人民政府应当自收到报告之日起三十日内书面责成有关部门强制拆除。
期限余量 · 「自收到报告之日起三十日内」
-/
def left_ff808181927f127601928dd3b0f91bac := remaining .day 30
theorem rule_ff808181927f127601928dd3b0f91bac (used : Nat) :
    (∃ r : Int, left_ff808181927f127601928dd3b0f91bac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f127601928dd3b0f91bac .day 29, left_ff808181927f127601928dd3b0f91bac .day 30, left_ff808181927f127601928dd3b0f91bac .day 31, left_ff808181927f127601928dd3b0f91bac .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文
第十九条　被征收人或者房屋征收部门对估价结果有异议的，应当自收到评估报告之日起十日内，向出具评估报告的房地产价格评估机构书面申请复核评估。复核评估不收取费用。
被征收人或者房屋征收部门对房地产价格评估机构的复核结果有异议的，应当自收到复核结果之日起十日内，向房地产价格评估专家委员会申请鉴定。
设区的市房地产管理部门应当组织成立评估专家委员会。评估专家委员会由房地产估价师以及价格、房产、土地、国土空间规划、法律、会计等方面的专家组成。
期限余量 · 「自收到复核结果之日起十日内」
-/
def left_ff808081752b7d430175abd964a46fec := remaining .day 10
theorem rule_ff808081752b7d430175abd964a46fec (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430175abd964a46fec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081752b7d430175abd964a46fec .day 9, left_ff808081752b7d430175abd964a46fec .day 10, left_ff808081752b7d430175abd964a46fec .day 11, left_ff808081752b7d430175abd964a46fec .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文
第十七条　县（市、区）国土资源主管部门应当自收到土地整治项目立项申报材料之日起二十日内，组织有关部门和专家进行实地踏勘、论证，提出论证意见，报本级人民政府审批。县（市、区）人民政府应当在二十日内作出是否同意立项的决定。
期限余量 · 「自收到土地整治项目立项申报材料之日起二十日内」
-/
def left_ff8080816eb1afb8016ebb26e16e7ab6 := remaining .day 20
theorem rule_ff8080816eb1afb8016ebb26e16e7ab6 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb26e16e7ab6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebb26e16e7ab6 .day 19, left_ff8080816eb1afb8016ebb26e16e7ab6 .day 20, left_ff8080816eb1afb8016ebb26e16e7ab6 .day 21, left_ff8080816eb1afb8016ebb26e16e7ab6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文
第二十六条　土地管理部门对土地违法案件，应自立案之日起三十日内作出处理决定。重大、复杂的案件，经立案机关的主管领导批准，可适当延长期限。
各级土地管理部门应将土地违法案件的查处结果，报上一级土地管理部门备案。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc612777930161285c2a031b6e := remaining .day 30
theorem rule_4028abcc612777930161285c2a031b6e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285c2a031b6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285c2a031b6e .day 29, left_4028abcc612777930161285c2a031b6e .day 30, left_4028abcc612777930161285c2a031b6e .day 31, left_4028abcc612777930161285c2a031b6e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文
第四十六条　设区的市、县（市、区）人民政府应当自征收土地公告之日起六十日内足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用（以下统称征收土地补偿费用），并安排被征地农民的社会保障费用。对个别未达成征地补偿安置协议的，支付征收土地补偿费用的期限自征地补偿安置决定作出之日起计算。
农村集体经济组织应当依法确定参加社会保障对象的名单，报乡镇人民政府、街道办事处。乡镇人民政府、街道办事处对名单进行审查、公示、确认后，报县（市、区）人力资源社会保障、自然资源主管部门。人力资源社会保障主管部门应当按照规定及时办理社会保障手续。
期限余量 · 「自征收土地公告之日起六十日内」
-/
def left_ff8081817c92e0b4017ca1e4da4705d1 := remaining .day 60
theorem rule_ff8081817c92e0b4017ca1e4da4705d1 (used : Nat) :
    (∃ r : Int, left_ff8081817c92e0b4017ca1e4da4705d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817c92e0b4017ca1e4da4705d1 .day 59, left_ff8081817c92e0b4017ca1e4da4705d1 .day 60, left_ff8081817c92e0b4017ca1e4da4705d1 .day 61, left_ff8081817c92e0b4017ca1e4da4705d1 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文
第七十九条　设区的市人民代表大会常务委员会应当自地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「自地方性法规公布之日起十五日内」
-/
def left_ff8081818cfd7b15018d0aaaebe525ad := remaining .day 15
theorem rule_ff8081818cfd7b15018d0aaaebe525ad (used : Nat) :
    (∃ r : Int, left_ff8081818cfd7b15018d0aaaebe525ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818cfd7b15018d0aaaebe525ad .day 14, left_ff8081818cfd7b15018d0aaaebe525ad .day 15, left_ff8081818cfd7b15018d0aaaebe525ad .day 16, left_ff8081818cfd7b15018d0aaaebe525ad .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文
第十八条　民间借贷活动应当遵守法律、法规和国家有关规定。
民间借贷具有下列情形之一的，借款人应当自合同签订之日起十五日内，将合同副本和借款交付凭证报送设区的市地方金融工作部门或者其委托的民间融资公共服务机构备案：
（一）单笔借款金额或者向同一出借人累计借款金额达到三百万元以上；
（二）借款本息余额达到一千万元以上；
（三）累计向三十人以上特定对象借款。
出借人有权督促借款人履行前款规定的备案义务，也可以自愿履行。
设区的市地方金融工作部门或者其委托的民间融资公共服务机构提供民间借贷信息备案服务的，应当将备案信息按季度报送省地方金融监督管理部门。
地方金融监督管理（工作）部门、民间融资公共服务机构及其工作人员对工作中知悉的民间借贷备案信息，应当予以保密。
民间借贷备案信息可以通过设区的市地方金融工作部门或者其委托的民间融资公共服务机构查询窗口进行查询。查询备案信息的，应当提供查询人有效身份证明和借款人授权证明。设区的市地方金融工作部门或者其委托的民间融资公共服务机构向查询人提供备案信息的，应当隐去出借人信息。
期限余量 · 「自合同签订之日起十五日内」
-/
def left_ff80808172b5f24f017304ad0daf2317 := remaining .day 15
theorem rule_ff80808172b5f24f017304ad0daf2317 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f017304ad0daf2317 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808172b5f24f017304ad0daf2317 .day 14, left_ff80808172b5f24f017304ad0daf2317 .day 15, left_ff80808172b5f24f017304ad0daf2317 .day 16, left_ff80808172b5f24f017304ad0daf2317 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文
第四十四条　违反本条例规定，在地质灾害危险区内从事与地质灾害防治工作无关的爆破、削坡、工程建设以及其他可能引发地质灾害的活动的，由县级以上人民政府国土资源主管部门责令停止违法行为、限期拆除可能引发地质灾害的违法建（构）筑物和其他设施，对单位处五万元以上二十万元以下的罚款，对个人处一万元以上五万元以下的罚款；造成他人损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127f7bff33848 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f7bff33848 (fen : Nat) :
    fine_4028abcc61277793016127f7bff33848 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f7bff33848 999999, fine_4028abcc61277793016127f7bff33848 1000000, fine_4028abcc61277793016127f7bff33848 5000000, fine_4028abcc61277793016127f7bff33848 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文
第三十条　因栽培或者修剪树木、花草等作业产生树枝、树叶等废弃物的，作业单位应当及时清除。
清理窨井淤泥产生的废弃物，作业单位应当及时清运、处理，并清洗作业场地，不得随意堆放。
违反本条第一款或者第二款规定的，责令即时清除，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a064ef3a70097b := inBand 50000 200000
theorem rule_ff8081819ff54ab801a064ef3a70097b (fen : Nat) :
    fine_ff8081819ff54ab801a064ef3a70097b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a064ef3a70097b 49999, fine_ff8081819ff54ab801a064ef3a70097b 50000, fine_ff8081819ff54ab801a064ef3a70097b 200000, fine_ff8081819ff54ab801a064ef3a70097b 200001) =
    (false, true, true, false) := by decide

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文
第十一条　城市设计报送审批前，组织编制机关应当将其草案予以公示，广泛征求专家和社会公众意见。公示时间不少于三十日。
组织编制机关应当充分考虑专家和社会公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
城市设计应当自批准之日起二十个工作日内，通过政府门户网站以及当地主要新闻媒体予以公布。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff80808175265dd4017529c82f9000e5 := remaining .workday 20
theorem rule_ff80808175265dd4017529c82f9000e5 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017529c82f9000e5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808175265dd4017529c82f9000e5 .workday 19, left_ff80808175265dd4017529c82f9000e5 .workday 20, left_ff80808175265dd4017529c82f9000e5 .workday 21, left_ff80808175265dd4017529c82f9000e5 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文
第十七条　违反本条例第十三条第（一）项、第（三）项规定的，依照国务院《基本农田保护条例》的规定处罚。
违反本条例第十三条第（二）项规定，侵占或者损坏基本农田保护区设施的，由县级以上人民政府土地行政主管部门或者农业行政主管部门责令恢复原状，可以并处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb136e2877b9 := inBand 20000 200000
theorem rule_ff8080816eb1afb8016ebb136e2877b9 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb136e2877b9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb136e2877b9 19999, fine_ff8080816eb1afb8016ebb136e2877b9 20000, fine_ff8080816eb1afb8016ebb136e2877b9 200000, fine_ff8080816eb1afb8016ebb136e2877b9 200001) =
    (false, true, true, false) := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文
第十八条　实行排污许可重点管理的企业事业单位和其他生产经营者以及省生态环境主管部门确定的排污单位，应当通过生态环境主管部门指定的网站或者其他便于公众知晓的方式，自生态环境信息生成或者变更之日起十日内，如实公开下列信息，接受社会监督：
（一）污染物排放种类、排放方式、排放浓度和排放量的监测情况；
（二）大气污染防治设施的建设和运行情况、自行监测数据；
（三）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的情况。
期限余量 · 「自生态环境信息生成或者变更之日起十日内」
-/
def left_ff8081819ff541ea01a064e9cfb51769 := remaining .day 10
theorem rule_ff8081819ff541ea01a064e9cfb51769 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a064e9cfb51769 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a064e9cfb51769 .day 9, left_ff8081819ff541ea01a064e9cfb51769 .day 10, left_ff8081819ff541ea01a064e9cfb51769 .day 11, left_ff8081819ff541ea01a064e9cfb51769 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文
第三十四条　违反本条例第十五条第二款规定，建设单位未按规定报请考古调查、勘探或者发掘的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808081752661b1017529bdab010116 := inBand 5000000 50000000
theorem rule_ff808081752661b1017529bdab010116 (fen : Nat) :
    fine_ff808081752661b1017529bdab010116 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808081752661b1017529bdab010116 4999999, fine_ff808081752661b1017529bdab010116 5000000, fine_ff808081752661b1017529bdab010116 50000000, fine_ff808081752661b1017529bdab010116 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文
第二十九条　失业人员可以凭身份证件和用人单位出具的终止或者解除劳动关系的证明到经办机构办理失业登记和失业保险金申领手续，也可以通过网上办理。经办机构应当自收到申请之日起五个工作日内完成审核。符合领取失业保险金条件的，从受理的次月起发放失业保险金；不符合领取失业保险金条件的,应当向失业人员说明原因。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff808181822581440182680ce0eb55e1 := remaining .workday 5
theorem rule_ff808181822581440182680ce0eb55e1 (used : Nat) :
    (∃ r : Int, left_ff808181822581440182680ce0eb55e1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181822581440182680ce0eb55e1 .workday 4, left_ff808181822581440182680ce0eb55e1 .workday 5, left_ff808181822581440182680ce0eb55e1 .workday 6, left_ff808181822581440182680ce0eb55e1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文
第二十条　申请正式设立民办幼儿园，举办者应当向所在地县（市、区）教育行政部门提交下列材料：
（一）筹设批准书；
（二）筹设情况报告；
（三）拟举办的幼儿园章程；
（四）幼儿园园长、教师和财务人员的资格证明；
（五）场所、配套设施和设备符合本条例第十六条第二项规定的说明；
（六）幼儿园资产的有效证明文件；
（七）属于联合举办幼儿园的，应当提交联合举办的协议；
（八）法律、法规规定的其他材料。
县（市、区）教育行政部门应当自受理申请之日起三十日内完成审查。符合条件的，应当予以批准，核发办学许可证；不符合条件的，不予批准，并书面说明理由。
县（市、区）教育行政部门批准设立幼儿园的，应当将有关情况书面告知公安、环境保护、食品药品监督管理、卫生计生等部门。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc612777930161282bf0bf6ef9 := remaining .day 30
theorem rule_4028abcc612777930161282bf0bf6ef9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bf0bf6ef9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282bf0bf6ef9 .day 29, left_4028abcc612777930161282bf0bf6ef9 .day 30, left_4028abcc612777930161282bf0bf6ef9 .day 31, left_4028abcc612777930161282bf0bf6ef9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文
第三十二条　负有安全生产监督管理职责的部门对检查中发现的事故隐患，应当责令立即排除；重大事故隐患排除前或者排除过程中无法保证安全的，应当责令生产经营单位从危险区域内撤出作业人员，责令暂时停产停业或者停止使用相应设施、设备。
重大事故隐患排除后，生产经营单位申请恢复生产经营和使用相应设施、设备的，负有安全生产监督管理职责的部门应当自收到申请之日起10日内进行现场检查，核实重大事故隐患排除情况。经负有安全生产监督管理职责的部门审查同意后，生产经营单位方可恢复生产经营或者使用相应设施、设备。现场检查工作应当由两名以上执法人员进行，并根据相关行业技术规范的要求，由有关安全生产专家一同参加。
期限余量 · 「自收到申请之日起10日内」
-/
def left_ff808181842c261c018533d819f73b9f := remaining .day 10
theorem rule_ff808181842c261c018533d819f73b9f (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018533d819f73b9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181842c261c018533d819f73b9f .day 9, left_ff808181842c261c018533d819f73b9f .day 10, left_ff808181842c261c018533d819f73b9f .day 11, left_ff808181842c261c018533d819f73b9f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文
第三十一条　违反本条例第二十二条规定，宗教教职人员跨地区或者跨教区主持宗教活动、担任主要教职，未按有关规定备案的，由宗教事务部门责令改正；可以处五百元以上三千元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_2c90e5ba6a291d8f016cd0ba32fa46f7 := inBand 50000 300000
theorem rule_2c90e5ba6a291d8f016cd0ba32fa46f7 (fen : Nat) :
    fine_2c90e5ba6a291d8f016cd0ba32fa46f7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016cd0ba32fa46f7 49999, fine_2c90e5ba6a291d8f016cd0ba32fa46f7 50000, fine_2c90e5ba6a291d8f016cd0ba32fa46f7 300000, fine_2c90e5ba6a291d8f016cd0ba32fa46f7 300001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文
第三十二条　违反本办法第十九条第三款、第二十六条、第二十七条、第二十八条第一款规定的，由县级以上人民防空主管部门责令限期改正，给予警告，可以对个人并处五千元以下罚款，对单位并处一万元以上五万元以下罚款；造成损失的，应当依法赔偿损失。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d430176845009f9117a := inBand 1000000 5000000
theorem rule_ff808081752b7d430176845009f9117a (fen : Nat) :
    fine_ff808081752b7d430176845009f9117a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d430176845009f9117a 999999, fine_ff808081752b7d430176845009f9117a 1000000, fine_ff808081752b7d430176845009f9117a 5000000, fine_ff808081752b7d430176845009f9117a 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文
第四十一条　违反本办法第三十七条第二款规定的，由体育行政部门责令限期改正，并处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161285e2a161d61 := inBand 200000 500000
theorem rule_4028abcc612777930161285e2a161d61 (fen : Nat) :
    fine_4028abcc612777930161285e2a161d61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161285e2a161d61 199999, fine_4028abcc612777930161285e2a161d61 200000, fine_4028abcc612777930161285e2a161d61 500000, fine_4028abcc612777930161285e2a161d61 500001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文
第四十四条　当事人对仲裁裁决不服的，可以自收到裁决书之日起三十日内向人民法院起诉。逾期不起诉的，裁决书即发生法律效力。一方当事人不履行已发生法律效力的仲裁裁决的，另一方当事人可以申请人民法院强制执行。
期限余量 · 「自收到裁决书之日起三十日内」
-/
def left_4028abcc61277793016128559be31500 := remaining .day 30
theorem rule_4028abcc61277793016128559be31500 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128559be31500 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128559be31500 .day 29, left_4028abcc61277793016128559be31500 .day 30, left_4028abcc61277793016128559be31500 .day 31, left_4028abcc61277793016128559be31500 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文
第四十三条　重点目标的管理单位违反本办法第二十三条第一款、第四款规定的，由公安机关给予警告，并责令改正；拒不改正的，处五千元以上五万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5ba6a291d8f016a4cc217cc0336 := inBand 100000 500000
theorem rule_2c90e5ba6a291d8f016a4cc217cc0336 (fen : Nat) :
    fine_2c90e5ba6a291d8f016a4cc217cc0336 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016a4cc217cc0336 99999, fine_2c90e5ba6a291d8f016a4cc217cc0336 100000, fine_2c90e5ba6a291d8f016a4cc217cc0336 500000, fine_2c90e5ba6a291d8f016a4cc217cc0336 500001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文
第四十二条　违反本办法第二十五条第二款规定，互联网服务提供者未按规定对涉案和涉诈异常互联网账号所关联注册的互联网账号重新进行核验，或者未按规定采取相应处置措施的，由公安、电信、网信等部门按照职责责令改正，给予警告；拒不改正的，处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff80818199e72aa4019a14e6a3c845a1 := inBand 20000000 50000000
theorem rule_ff80818199e72aa4019a14e6a3c845a1 (fen : Nat) :
    fine_ff80818199e72aa4019a14e6a3c845a1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818199e72aa4019a14e6a3c845a1 19999999, fine_ff80818199e72aa4019a14e6a3c845a1 20000000, fine_ff80818199e72aa4019a14e6a3c845a1 50000000, fine_ff80818199e72aa4019a14e6a3c845a1 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文
第二十七条　违反《中华人民共和国归侨侨眷权益保护法》《中华人民共和国归侨侨眷权益保护法实施办法》和本办法，侵犯归侨、侨眷合法权益的，归侨、侨眷有权要求侨务主管部门或者其他有关部门依法处理，受理部门应当在接到书面要求之日起三十日内处理，并将处理结果告知申请人；归侨、侨眷也可以依法向人民法院提起诉讼。
期限余量 · 「三十日内」
-/
def left_ff80808177e75f880178d9a9c6e31f53 := remaining .day 30
theorem rule_ff80808177e75f880178d9a9c6e31f53 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178d9a9c6e31f53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178d9a9c6e31f53 .day 29, left_ff80808177e75f880178d9a9c6e31f53 .day 30, left_ff80808177e75f880178d9a9c6e31f53 .day 31, left_ff80808177e75f880178d9a9c6e31f53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文
第二十条　受托人违反慈善信托文件义务，或者出现依法解散、法定资格丧失、被依法撤销、被宣告破产或者其他难以履行职责的情形的，委托人可以变更受托人。
根据慈善信托文件的约定或者经委托人同意，可以增加新的委托人、信托财产，或者变更受益人范围及其选定程序和方法等信托事项。
按照前两款规定变更受托人或者信托事项的，受托人应当自变更之日起七日内向原备案的民政部门重新备案。
期限余量 · 「自变更之日起七日内」
-/
def left_ff808181927f1276019648062c26217a := remaining .day 7
theorem rule_ff808181927f1276019648062c26217a (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019648062c26217a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f1276019648062c26217a .day 6, left_ff808181927f1276019648062c26217a .day 7, left_ff808181927f1276019648062c26217a .day 8, left_ff808181927f1276019648062c26217a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文
第三十五条　村民委员会成员、村务监督委员会成员职务自行终止的，应当在十五日内按规定程序向村民发布公告。逾期不公告的，乡、镇人民政府有权发布公告。
期限余量 · 「十五日内」
-/
def left_ff80808175265dd401765ecc16536821 := remaining .day 15
theorem rule_ff80808175265dd401765ecc16536821 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401765ecc16536821 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd401765ecc16536821 .day 14, left_ff80808175265dd401765ecc16536821 .day 15, left_ff80808175265dd401765ecc16536821 .day 16, left_ff80808175265dd401765ecc16536821 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文
第三十二条　消费者就消费者权益争议向消费者权益保护委员会投诉的，消费者权益保护委员会应当自接到投诉之日起五个工作日内按照规定作出是否受理的决定。
消费者权益保护委员会受理投诉后，应当在十个工作日内进行调解。达成调解协议的，当事人应当按照调解协议履行。
行政管理部门对消费者权益保护委员会提出的查询，应当在五个工作日内作出答复。拒不答复的，消费者权益保护委员会可以向有关行政管理部门的本级人民政府或者其上级行政机关报告，也可以通过大众传播媒介予以披露。
期限余量 · 「自接到投诉之日起五个工作日内」
-/
def left_4028abcc612777930161288d58e643bd := remaining .workday 5
theorem rule_4028abcc612777930161288d58e643bd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d58e643bd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161288d58e643bd .workday 4, left_4028abcc612777930161288d58e643bd .workday 5, left_4028abcc612777930161288d58e643bd .workday 6, left_4028abcc612777930161288d58e643bd .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文
第四十二条　从事矿山开采和矿山采掘施工的单位未按规定取得《安全生产许可证》，从事采矿活动的，由安全生产监督管理部门会同有关部门责令停止生产，没收违法所得，并由安全生产监督管理部门处以十万元以上五十万元以下罚款。造成重大事故或者其他严重后果，构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_4028abcc6127779301612854697013e9 := inBand 10000000 50000000
theorem rule_4028abcc6127779301612854697013e9 (fen : Nat) :
    fine_4028abcc6127779301612854697013e9 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc6127779301612854697013e9 9999999, fine_4028abcc6127779301612854697013e9 10000000, fine_4028abcc6127779301612854697013e9 50000000, fine_4028abcc6127779301612854697013e9 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文
第五十条　违反本办法第二十六条第二款规定，民用建筑项目未按规定利用可再生能源或者可再生能源利用设施未与主体工程同步设计、同步施工、同步验收的，由县级以上人民政府住房城乡建设主管部门责令建设单位限期整改；逾期未整改的，责令停止建设，并处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff80808177e75f880178d997aa5f1ea4 := inBand 10000000 30000000
theorem rule_ff80808177e75f880178d997aa5f1ea4 (fen : Nat) :
    fine_ff80808177e75f880178d997aa5f1ea4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80808177e75f880178d997aa5f1ea4 9999999, fine_ff80808177e75f880178d997aa5f1ea4 10000000, fine_ff80808177e75f880178d997aa5f1ea4 30000000, fine_ff80808177e75f880178d997aa5f1ea4 30000001) =
    (false, true, true, false) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文
第八十三条　机动车驾驶人有下列情形之一的，处二百元以上一千元以下罚款：
（一）驾驶与驾驶证载明的准驾车型不相符合的车辆的；
（二）驾驶证超过有效期、违法记分达到十二分、被依法扣留或者公告停止使用期间仍驾驶机动车的；
（三）持境外机动车驾驶证驾驶机动车的。
因有前款情形之一造成交通事故的，处一千元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc612777930161285306a212aa := inBand 20000 100000
theorem rule_4028abcc612777930161285306a212aa (fen : Nat) :
    fine_4028abcc612777930161285306a212aa fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161285306a212aa 19999, fine_4028abcc612777930161285306a212aa 20000, fine_4028abcc612777930161285306a212aa 100000, fine_4028abcc612777930161285306a212aa 100001) =
    (false, true, true, false) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文
第二十八条　审计机关发现被审计单位违反国家和省有关财政收支、财务收支规定的行为，依法应当给予处理、处罚的，在法定职权范围内作出审计决定，并报上一级审计机关。
审计决定需要有关主管机关、单位协助执行的，有关主管机关、单位应当予以协助，并自收到协助执行审计文书之日起三十日内，将协助执行情况书面回复审计机关。
期限余量 · 「自收到协助执行审计文书之日起三十日内」
-/
def left_ff80818189e35e49018a0257f9b940ee := remaining .day 30
theorem rule_ff80818189e35e49018a0257f9b940ee (used : Nat) :
    (∃ r : Int, left_ff80818189e35e49018a0257f9b940ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818189e35e49018a0257f9b940ee .day 29, left_ff80818189e35e49018a0257f9b940ee .day 30, left_ff80818189e35e49018a0257f9b940ee .day 31, left_ff80818189e35e49018a0257f9b940ee .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文
第二十二条　鼓励家政服务机构采取先提供服务后收费的方式运营。
提供居家式家政服务或者在一定时期内定时提供家政服务，采取预收服务费方式的，预收的服务费不得超过三个月；预收服务费超过三个月的，家政服务用户有权要求退还超过部分的服务费，家政服务机构应当自收到用户要求退还服务费之日起五日内退还，并不得因此减少或者取消已承诺的优惠。
期限余量 · 「自收到用户要求退还服务费之日起五日内」
-/
def left_ff8081818c24df58018c6c5adae57d09 := remaining .day 5
theorem rule_ff8081818c24df58018c6c5adae57d09 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c6c5adae57d09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818c24df58018c6c5adae57d09 .day 4, left_ff8081818c24df58018c6c5adae57d09 .day 5, left_ff8081818c24df58018c6c5adae57d09 .day 6, left_ff8081818c24df58018c6c5adae57d09 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文
第七十二条　企业违反本条例第六十四条规定，未落实技工学校毕业生享受相应学历毕业生同等政策的，由人力资源社会保障部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819014efb401905da058a954d9 := inBand 500000 3000000
theorem rule_ff8081819014efb401905da058a954d9 (fen : Nat) :
    fine_ff8081819014efb401905da058a954d9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819014efb401905da058a954d9 499999, fine_ff8081819014efb401905da058a954d9 500000, fine_ff8081819014efb401905da058a954d9 3000000, fine_ff8081819014efb401905da058a954d9 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文
第二十二条　用人单位应当自收到工会劳动法律监督意见书之日起十五个工作日内作出书面答复，说明情况和改正措施。用人单位认为工会劳动法律监督委员会意见不适当的，应当书面说明理由。
期限余量 · 「自收到工会劳动法律监督意见书之日起十五个工作日内」
-/
def left_4028abcc61277793016127f796d4381d := remaining .workday 15
theorem rule_4028abcc61277793016127f796d4381d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f796d4381d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127f796d4381d .workday 14, left_4028abcc61277793016127f796d4381d .workday 15, left_4028abcc61277793016127f796d4381d .workday 16, left_4028abcc61277793016127f796d4381d .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文
第十二条　用人单位应当自职工发生事故伤害或者被诊断、鉴定为职业病之日起三十日内，以及因特殊情况经市、县社会保险行政部门同意延长的时限内提出工伤认定申请。受伤职工或者其近亲属、工会组织可以在发生事故伤害或者被诊断、鉴定为职业病之日起一年内提出工伤认定申请。
用人单位在法定申请时限内提出工伤认定申请，受伤职工或者其近亲属、工会组织也在此时限内提出的，由最先提出申请的一方作为工伤认定申请人。
期限余量 · 「自职工发生事故伤害或者被诊断、鉴定为职业病之日起三十日内」
-/
def left_ff80808175265dd401752afaea0604d7 := remaining .day 30
theorem rule_ff80808175265dd401752afaea0604d7 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401752afaea0604d7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd401752afaea0604d7 .day 29, left_ff80808175265dd401752afaea0604d7 .day 30, left_ff80808175265dd401752afaea0604d7 .day 31, left_ff80808175265dd401752afaea0604d7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文
第二十八条　市场监督管理部门认定违法广告时，需要网信、新闻出版、广播电视、卫生健康、住房城乡建设、农业农村、金融监督管理等部门出具书面意见的，相关部门应当自收到书面通知之日起十五个工作日内作出书面回复；情况复杂的，可以延长至三十个工作日。
期限余量 · 「自收到书面通知之日起十五个工作日内」
-/
def left_ff808081736bb19d01741f74a48a7028 := remaining .workday 15
theorem rule_ff808081736bb19d01741f74a48a7028 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01741f74a48a7028 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808081736bb19d01741f74a48a7028 .workday 14, left_ff808081736bb19d01741f74a48a7028 .workday 15, left_ff808081736bb19d01741f74a48a7028 .workday 16, left_ff808081736bb19d01741f74a48a7028 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文
第四十一条　违反本条例第二十六条第二款规定的，由县级以上人民政府广播电视主管部门没收违法所得，并可以处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808177e75f880178d9a3456d1f01 := inBand 100000 500000
theorem rule_ff80808177e75f880178d9a3456d1f01 (fen : Nat) :
    fine_ff80808177e75f880178d9a3456d1f01 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808177e75f880178d9a3456d1f01 99999, fine_ff80808177e75f880178d9a3456d1f01 100000, fine_ff80808177e75f880178d9a3456d1f01 500000, fine_ff80808177e75f880178d9a3456d1f01 500001) =
    (false, true, true, false) := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文
第四十一条　有下列行为之一的，除对承包商依法进行处罚外，对起主要作用或作为直接责任人的项目负责人，县级以上建设行政主管部门可根据其情节轻重，给予警告，处一万元以上十万元以下的罚款，并可建议注册机关责令其暂停执业，直至吊销执业资格证书：
（一）以行贿等不正当手段谋取工程中标的；
（二）将建设工程转包或者违法分包的；
（三）不按照工程设计文件或施工强制性标准进行施工的；
（四）在施工中使用不合格的建筑材料、建筑物构配件或偷工减料、弄虚作假的；
（五）违反国家有关安全生产规定和安全生产技术规程，造成工程建设安全隐患的；
（六）隐瞒或谎报、拖延报告工程质量安全事故或破坏事故现场的；
（七）出借、伪造、涂改、出租、转让注册建造师资格证书或执业凭证的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612861ab1920c2 := inBand 1000000 10000000
theorem rule_4028abcc6127779301612861ab1920c2 (fen : Nat) :
    fine_4028abcc6127779301612861ab1920c2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612861ab1920c2 999999, fine_4028abcc6127779301612861ab1920c2 1000000, fine_4028abcc6127779301612861ab1920c2 10000000, fine_4028abcc6127779301612861ab1920c2 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文
第三十九条　以个人名义、技术咨询名义承接工程勘察设计业务的，其所编制的工程勘察、设计文件无效，由县级以上建设行政主管部门或者会同有关部门责令其停止勘察设计活动，没收违法所得，并可处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebbb638db223e := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ebbb638db223e (fen : Nat) :
    fine_ff8080816eb1afb8016ebbb638db223e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbb638db223e 999999, fine_ff8080816eb1afb8016ebbb638db223e 1000000, fine_ff8080816eb1afb8016ebbb638db223e 10000000, fine_ff8080816eb1afb8016ebbb638db223e 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文
第二十六条　违反本条例第八条第二款、第三款规定的，由县级以上建设行政主管部门或者会同有关部门责令限期改正，没收违法所得，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161285521ca148a := inBand 1000000 10000000
theorem rule_4028abcc612777930161285521ca148a (fen : Nat) :
    fine_4028abcc612777930161285521ca148a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161285521ca148a 999999, fine_4028abcc612777930161285521ca148a 1000000, fine_4028abcc612777930161285521ca148a 10000000, fine_4028abcc612777930161285521ca148a 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文
第三十二条　建设工程在保修期内发生质量问题，由业主书面通知施工承包商，施工承包商应自接到通知之日起十五日内到达现场，情况紧急的，施工承包商应立即到达现场，与业主确定维修内容。施工承包商无故拖延的，业主有权自行维修，所需费用由该施工承包商承担，该施工承包商偿付费用后，对不属施工承包商责任的，可向责任方追偿。
期限余量 · 「自接到通知之日起十五日内」
-/
def left_ff8080816eb1afb8016ebbb96eeb2328 := remaining .day 15
theorem rule_ff8080816eb1afb8016ebbb96eeb2328 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbb96eeb2328 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebbb96eeb2328 .day 14, left_ff8080816eb1afb8016ebbb96eeb2328 .day 15, left_ff8080816eb1afb8016ebbb96eeb2328 .day 16, left_ff8080816eb1afb8016ebbb96eeb2328 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文
第三十七条　有服兵役义务的公民拒绝、逃避兵役登记和体格检查的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其进行兵役登记和体格检查，并可处以三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016128002839416f := inBand 300000 1000000
theorem rule_4028abcc61277793016128002839416f (fen : Nat) :
    fine_4028abcc61277793016128002839416f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128002839416f 299999, fine_4028abcc61277793016128002839416f 300000, fine_4028abcc61277793016128002839416f 1000000, fine_4028abcc61277793016128002839416f 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文
第三十七条　寄件人、收件人对快递服务质量不满意的，可以向快递经营企业投诉，快递经营企业应当自接到投诉之日起七日内予以处理并告知投诉人。
寄件人、收件人对快递服务质量不满意或者对快递经营企业的处理有异议的，可以向邮政管理机构申诉；申诉应当自快件交寄之日起六个月内提出。
邮政管理机构应当自接到申诉之日起十五日内按照有关规定作出答复；十五日内不能作出答复的，经本机构负责人批准，可以延长十五日，并应当将延长期限的理由告知申诉人。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff8081817c92ddac017ca1d5a2f67925 := remaining .day 7
theorem rule_ff8081817c92ddac017ca1d5a2f67925 (used : Nat) :
    (∃ r : Int, left_ff8081817c92ddac017ca1d5a2f67925 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817c92ddac017ca1d5a2f67925 .day 6, left_ff8081817c92ddac017ca1d5a2f67925 .day 7, left_ff8081817c92ddac017ca1d5a2f67925 .day 8, left_ff8081817c92ddac017ca1d5a2f67925 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文
第三十一条　住房城乡建设主管部门应当自收到危险房屋鉴定报告和危险房屋维修加固后的复核鉴定报告之日起三日内，将危险房屋及其解危信息向社会公布，并书面告知市场监督管理、应急管理、公安、民政、教育、文化旅游等部门。
期限余量 · 「自收到危险房屋鉴定报告和危险房屋维修加固后的复核鉴定报告之日起三日内」
-/
def left_ff808081752661b1017529ce138a017f := remaining .day 3
theorem rule_ff808081752661b1017529ce138a017f (used : Nat) :
    (∃ r : Int, left_ff808081752661b1017529ce138a017f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081752661b1017529ce138a017f .day 2, left_ff808081752661b1017529ce138a017f .day 3, left_ff808081752661b1017529ce138a017f .day 4, left_ff808081752661b1017529ce138a017f .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文
第二十四条　通过编造虚假技术合同等不正当手段骗取技术合同认定登记证明的，由原技术合同认定登记机构撤销其认定登记证明，科技主管部门并可对当事人处以五千元以上一万元以下的罚款；非法享受的税收等优惠，由有关部门追回。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff8081817c92ddac017ca1bbe6697822 := inBand 500000 1000000
theorem rule_ff8081817c92ddac017ca1bbe6697822 (fen : Nat) :
    fine_ff8081817c92ddac017ca1bbe6697822 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817c92ddac017ca1bbe6697822 499999, fine_ff8081817c92ddac017ca1bbe6697822 500000, fine_ff8081817c92ddac017ca1bbe6697822 1000000, fine_ff8081817c92ddac017ca1bbe6697822 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文
第九条　设立行政事业性收费项目和确定收费标准，应当向省财政、价格部门提出书面申请，其中收费项目的设立由省财政部门会同省价格部门批准，收费的标准由省价格部门会同省财政部门批准。
前款规定中的重要行政事业性收费项目的设立和收费标准的确定，由省财政、价格部门审核后报省人民政府批准。重要行政事业性收费项目的范围，由省财政、价格部门提出，报省人民政府审定。
省人民政府及其财政、价格部门应当及时将其设立行政事业性收费项目和确定收费标准的批准文件向社会公布，并自批准之日起三十日内报国家财政、价格部门备案。
国家明确规定的行政事业性收费项目和收费标准，应当按其规定执行。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808081752b7d430176892dce4817b7 := remaining .day 30
theorem rule_ff808081752b7d430176892dce4817b7 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176892dce4817b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430176892dce4817b7 .day 29, left_ff808081752b7d430176892dce4817b7 .day 30, left_ff808081752b7d430176892dce4817b7 .day 31, left_ff808081752b7d430176892dce4817b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文
第十一条　综合督导、专项督导按照下列程序实施：
（一）确定督导事项，成立由三名以上督学组成的督导组；
（二）向被督导单位提前发出书面督导通知。要求被督导单位自评的，被督导单位应当在规定时间内提交自评报告和相关材料；
（三）审核被督导单位的自评报告和相关材料，确定督导重点，实施现场督导；
（四）采取召开座谈会、问卷调查等形式，听取学生及其家长、教师和社会公众的意见；
（五）督导组经过综合评议，形成初步督导意见，向被督导单位反馈。被督导单位对初步督导意见有异议的，应当自收到初步督导意见之日起十日内向教育督导机构提交书面申辩意见；
（六）教育督导机构应当根据督导组的初步督导意见，综合分析被督导单位的申辩意见，自督导结束之日起三十日内向被督导单位发出督导意见书；
（七）被督导单位对督导意见书有异议的，应当自收到督导意见书之日起十日内向上一级教育督导机构申请复核。上一级教育督导机构应当自收到复核申请之日起三十日内作出答复；
（八）被督导单位应当根据督导意见书进行限期整改，并将整改情况报告教育督导机构。教育督导机构应当对被督导单位的整改情况进行核查和跟踪督导。
期限余量 · 「自收到初步督导意见之日起十日内」
-/
def left_2c90e5bb6a291f86016b9c09414e2883 := remaining .day 10
theorem rule_2c90e5bb6a291f86016b9c09414e2883 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016b9c09414e2883 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5bb6a291f86016b9c09414e2883 .day 9, left_2c90e5bb6a291f86016b9c09414e2883 .day 10, left_2c90e5bb6a291f86016b9c09414e2883 .day 11, left_2c90e5bb6a291f86016b9c09414e2883 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文
第六十条　建设单位违反本条例第十六条第二款规定，新建、扩建建设工程未按国家和省有关标准预留基站站址或者配套建设机房、管道、电力线路、电器装置、防雷、接地等通信基础设施的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff80808176d83e4a0176da9f91340519 := inBand 5000000 20000000
theorem rule_ff80808176d83e4a0176da9f91340519 (fen : Nat) :
    fine_ff80808176d83e4a0176da9f91340519 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80808176d83e4a0176da9f91340519 4999999, fine_ff80808176d83e4a0176da9f91340519 5000000, fine_ff80808176d83e4a0176da9f91340519 20000000, fine_ff80808176d83e4a0176da9f91340519 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文
第四十二条　社会力量申请举办博物馆，应当向所在地县级以上人民政府文物行政部门提交下列材料：
（一）举办博物馆申请书；
（二）藏品目录；
（三）场所所有权或者使用权证明；
（四）经费来源证明或者验资报告；
（五）拟任负责人的基本情况、身份证明；
（六）有拟聘管理人员和研究人员的证明；
（七）博物馆章程草案；
（八）法律、法规规定应当提交的其他材料。
文物行政部门应当自接到申请之日起二十日内进行审查，作出是否批准的决定；不予批准的，应当书面说明理由。经批准举办的博物馆，应当按照国家有关规定办理审批登记手续后，方可对外开放。
期限余量 · 「自接到申请之日起二十日内」
-/
def left_4028abcc612777930161285be04a1b2d := remaining .day 20
theorem rule_4028abcc612777930161285be04a1b2d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285be04a1b2d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161285be04a1b2d .day 19, left_4028abcc612777930161285be04a1b2d .day 20, left_4028abcc612777930161285be04a1b2d .day 21, left_4028abcc612777930161285be04a1b2d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文
第四十九条　旅行社违反本条例第二十七条规定，未公示组团社的名称、住所地、业务经营许可证等信息的，由旅游主管部门责令改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818198a7eafa0198e020498508ef := inBand 100000 1000000
theorem rule_ff80818198a7eafa0198e020498508ef (fen : Nat) :
    fine_ff80818198a7eafa0198e020498508ef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818198a7eafa0198e020498508ef 99999, fine_ff80818198a7eafa0198e020498508ef 100000, fine_ff80818198a7eafa0198e020498508ef 1000000, fine_ff80818198a7eafa0198e020498508ef 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文
第二十三条　违反本条例第十一条规定，为他人非法设置、使用无线电台（站）提供场所、设备等便利条件的，由省无线电管理机构责令改正，没收违法所得；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181927f0e7b01964812d4e417c4 := inBand 200000 2000000
theorem rule_ff808181927f0e7b01964812d4e417c4 (fen : Nat) :
    fine_ff808181927f0e7b01964812d4e417c4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181927f0e7b01964812d4e417c4 199999, fine_ff808181927f0e7b01964812d4e417c4 200000, fine_ff808181927f0e7b01964812d4e417c4 2000000, fine_ff808181927f0e7b01964812d4e417c4 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文
第三十六条　违反本条例第二十五条第一款规定，未按照河道采砂许可证规定的范围、作业方式进行采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，处五万元以上十万元以下罚款；情节严重的，吊销河道采砂许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808081752b7d430176894edf45186d := inBand 5000000 10000000
theorem rule_ff808081752b7d430176894edf45186d (fen : Nat) :
    fine_ff808081752b7d430176894edf45186d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081752b7d430176894edf45186d 4999999, fine_ff808081752b7d430176894edf45186d 5000000, fine_ff808081752b7d430176894edf45186d 10000000, fine_ff808081752b7d430176894edf45186d 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文
第七十条　违反本条例第三十八条第一款规定，向未成年人销售笑气（一氧化二氮）的，由市场监督管理部门责令改正，没收违法所得，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0193f199dcfb430a := inBand 1000000 10000000
theorem rule_ff808181927f0e7b0193f199dcfb430a (fen : Nat) :
    fine_ff808181927f0e7b0193f199dcfb430a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0193f199dcfb430a 999999, fine_ff808181927f0e7b0193f199dcfb430a 1000000, fine_ff808181927f0e7b0193f199dcfb430a 10000000, fine_ff808181927f0e7b0193f199dcfb430a 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文
第三十三条　违反本条例第十八条第二款规定，排气污染检测机构从事机动车排气污染维修业务的，由生态环境主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a064eb450f5ecb := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a064eb450f5ecb (fen : Nat) :
    fine_ff8081819ff54a6401a064eb450f5ecb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a064eb450f5ecb 999999, fine_ff8081819ff54a6401a064eb450f5ecb 1000000, fine_ff8081819ff54a6401a064eb450f5ecb 5000000, fine_ff8081819ff54a6401a064eb450f5ecb 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文
第十四条　选民名单应当在选举日的二十日前张榜公布。
对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819b697220019b912d1ba0479f := remaining .day 5
theorem rule_ff8081819b697220019b912d1ba0479f (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b912d1ba0479f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819b697220019b912d1ba0479f .day 4, left_ff8081819b697220019b912d1ba0479f .day 5, left_ff8081819b697220019b912d1ba0479f .day 6, left_ff8081819b697220019b912d1ba0479f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文
第三十二条　本社五分之一以上有选举权的社员联名，可以要求罢免社管会、社监会成员。
罢免社管会成员由社监会负责召集并主持社员大会投票表决，罢免社监会成员由社管会负责召集并主持社员大会投票表决。
罢免要求应当书面向社管会、社监会提出，写明罢免理由。被提出罢免的成员有权提出申辩意见。
社管会、社监会应当在接到罢免要求之日起三十日内召集并主持社员（代表）大会投票表决，社管会、社监会不召集的，由乡镇人民政府帮助组织召集。
期限余量 · 「三十日内」
-/
def left_ff808081752b7d430176191cc4e6458b := remaining .day 30
theorem rule_ff808081752b7d430176191cc4e6458b (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176191cc4e6458b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430176191cc4e6458b .day 29, left_ff808081752b7d430176191cc4e6458b .day 30, left_ff808081752b7d430176191cc4e6458b .day 31, left_ff808081752b7d430176191cc4e6458b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文
第三十三条　违反本条例第十四条规定，未建立购销、加工台账的，由防治检疫机构责令限期改正；逾期不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebbb244bf2139 := inBand 50000 200000
theorem rule_ff8080816eb1afb8016ebbb244bf2139 (fen : Nat) :
    fine_ff8080816eb1afb8016ebbb244bf2139 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbb244bf2139 49999, fine_ff8080816eb1afb8016ebbb244bf2139 50000, fine_ff8080816eb1afb8016ebbb244bf2139 200000, fine_ff8080816eb1afb8016ebbb244bf2139 200001) =
    (false, true, true, false) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文
第十九条　地方标准应当自发布之日起六十日内，由省标准化主管部门统一报国务院标准化主管部门备案。设区的市地方标准应当自发布之日起三十日内，由设区的市标准化主管部门报送省标准化主管部门。
期限余量 · 「自发布之日起三十日内」
-/
def left_ff8081817b14a0ad017b1a549a580fa5 := remaining .day 30
theorem rule_ff8081817b14a0ad017b1a549a580fa5 (used : Nat) :
    (∃ r : Int, left_ff8081817b14a0ad017b1a549a580fa5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b14a0ad017b1a549a580fa5 .day 29, left_ff8081817b14a0ad017b1a549a580fa5 .day 30, left_ff8081817b14a0ad017b1a549a580fa5 .day 31, left_ff8081817b14a0ad017b1a549a580fa5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文
第三十二条　承担监督检验任务的检验机构，法律、行政法规规定应当事先经省有关检验监督管理部门确认（含考核、核准，下同）并取得监督检验确认证书的，依照其规定执行。
省有关检验监督管理部门应当将确认的条件和程序向社会公开，并应当自受理检验机构书面申请之日起二十个工作日内作出确认与否的决定。
期限余量 · 「自受理检验机构书面申请之日起二十个工作日内」
-/
def left_ff8081817b39d32a017b3e8f39d90704 := remaining .workday 20
theorem rule_ff8081817b39d32a017b3e8f39d90704 (used : Nat) :
    (∃ r : Int, left_ff8081817b39d32a017b3e8f39d90704 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817b39d32a017b3e8f39d90704 .workday 19, left_ff8081817b39d32a017b3e8f39d90704 .workday 20, left_ff8081817b39d32a017b3e8f39d90704 .workday 21, left_ff8081817b39d32a017b3e8f39d90704 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文
第四十五条　违反本条例规定，在森林禁火期、禁火区内野外用火，但未引起森林火灾的，由林业行政主管部门责令停止违法行为，给予警告，对个人处五百元以上三千元以下的罚款，对单位处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612869b825284b := inBand 2000000 5000000
theorem rule_4028abcc6127779301612869b825284b (fen : Nat) :
    fine_4028abcc6127779301612869b825284b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612869b825284b 1999999, fine_4028abcc6127779301612869b825284b 2000000, fine_4028abcc6127779301612869b825284b 5000000, fine_4028abcc6127779301612869b825284b 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文
第三十七条　申请木材运输证件，应当提交采伐许可证或者其他合法来源证明、检疫证明和省林业行政主管部门规定的其他文件。
林业行政主管部门应当自接到申请之日起三日内发给木材运输证。
期限余量 · 「自接到申请之日起三日内」
-/
def left_ff8080816eb1afb8016ebb3949137f78 := remaining .day 3
theorem rule_ff8080816eb1afb8016ebb3949137f78 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb3949137f78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816eb1afb8016ebb3949137f78 .day 2, left_ff8080816eb1afb8016ebb3949137f78 .day 3, left_ff8080816eb1afb8016ebb3949137f78 .day 4, left_ff8080816eb1afb8016ebb3949137f78 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文
第三十六条　违反本条例第二十条第一款规定，逾期不缴纳残疾人就业保障金的，由财政部门责令限期缴纳，并从欠缴之日起按日加收千分之五的滞纳金，但加收的滞纳金不得超过本金数额；对直接负责的主管人员和其他直接责任人员，可以处一千元以上一万元以下的罚款。用人单位对缴纳决定不服的，可以依法申请复议或者提起诉讼；逾期不申请复议，也不提起诉讼，又不履行缴纳决定的，财政部门应当依法申请人民法院强制执行。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127f45b4c3472 := inBand 100000 1000000
theorem rule_4028abcc61277793016127f45b4c3472 (fen : Nat) :
    fine_4028abcc61277793016127f45b4c3472 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f45b4c3472 99999, fine_4028abcc61277793016127f45b4c3472 100000, fine_4028abcc61277793016127f45b4c3472 1000000, fine_4028abcc61277793016127f45b4c3472 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文
第三十七条　违反本条例规定，公墓、乡村公益性墓地接纳应当火化遗体土葬或者骨灰装棺土葬的，由民政部门责令限期改正，没收违法所得，可以并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127ef330c2f09 := inBand 300000 1000000
theorem rule_4028abcc61277793016127ef330c2f09 (fen : Nat) :
    fine_4028abcc61277793016127ef330c2f09 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127ef330c2f09 299999, fine_4028abcc61277793016127ef330c2f09 300000, fine_4028abcc61277793016127ef330c2f09 1000000, fine_4028abcc61277793016127ef330c2f09 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文
第二十三条　民营企业以应收账款申请担保融资的，可以要求其应收账款的付款方予以确认债权债务关系。付款方应当自被要求确认之日起三十日内予以确认。
期限余量 · 「自被要求确认之日起三十日内」
-/
def left_ff8080816fbc57c10170e77b1e523720 := remaining .day 30
theorem rule_ff8080816fbc57c10170e77b1e523720 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170e77b1e523720 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c10170e77b1e523720 .day 29, left_ff8080816fbc57c10170e77b1e523720 .day 30, left_ff8080816fbc57c10170e77b1e523720 .day 31, left_ff8080816fbc57c10170e77b1e523720 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文
第四十一条　违反本条例第二十条第二款规定，未将雷电灾害防护装置设计审核、竣工验收和检测档案纳入建设档案的，由县级以上气象主管机构责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181927f1276019648038657211f := inBand 50000 500000
theorem rule_ff808181927f1276019648038657211f (fen : Nat) :
    fine_ff808181927f1276019648038657211f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f1276019648038657211f 49999, fine_ff808181927f1276019648038657211f 50000, fine_ff808181927f1276019648038657211f 500000, fine_ff808181927f1276019648038657211f 500001) =
    (false, true, true, false) := by decide

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文
第三十二条　违反本条例规定，向社会发布混淆气象灾害预警信号的近似信号，或者传播虚假和其他误导公众的气象灾害预警信息的，由县级以上气象主管机构责令改正，给予警告，可以并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808081752b7d43017689314bff17c9 := inBand 300000 3000000
theorem rule_ff808081752b7d43017689314bff17c9 (fen : Nat) :
    fine_ff808081752b7d43017689314bff17c9 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808081752b7d43017689314bff17c9 299999, fine_ff808081752b7d43017689314bff17c9 300000, fine_ff808081752b7d43017689314bff17c9 3000000, fine_ff808081752b7d43017689314bff17c9 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文
第五十五条　违反本条例第二十九条规定，内河农（林）自用船舶在主干航道中央航行、停泊或者作业的，由海事管理机构、交通运输主管部门责令改正；拒不改正的，对违法行为人处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081817d998531017da3a9016f2b1a := inBand 50000 300000
theorem rule_ff8081817d998531017da3a9016f2b1a (fen : Nat) :
    fine_ff8081817d998531017da3a9016f2b1a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081817d998531017da3a9016f2b1a 49999, fine_ff8081817d998531017da3a9016f2b1a 50000, fine_ff8081817d998531017da3a9016f2b1a 300000, fine_ff8081817d998531017da3a9016f2b1a 300001) =
    (false, true, true, false) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文
第四十二条　违反本条例第十五条规定，水利工程未经验收或者经验收不合格而进行后续工程施工的，由水行政主管部门责令改正，可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80808175265dd40176893f2de70a18 := inBand 1000000 10000000
theorem rule_ff80808175265dd40176893f2de70a18 (fen : Nat) :
    fine_ff80808175265dd40176893f2de70a18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808175265dd40176893f2de70a18 999999, fine_ff80808175265dd40176893f2de70a18 1000000, fine_ff80808175265dd40176893f2de70a18 10000000, fine_ff80808175265dd40176893f2de70a18 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文
第二十一条　县级以上人民政府水行政主管部门应当自收到水土保持方案报告书之日起十二个工作日内，收到水土保持方案报告表之日起五个工作日内作出是否予以批准的决定。不予批准的，应当书面说明理由。
县（市、区）人民政府水行政主管部门应当在收到水土保持登记表时即予备案。
期限余量 · 「自收到水土保持方案报告书之日起十二个工作日内」
-/
def left_ff808081752b7d4301768943bb92183b := remaining .workday 12
theorem rule_ff808081752b7d4301768943bb92183b (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301768943bb92183b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (left_ff808081752b7d4301768943bb92183b .workday 11, left_ff808081752b7d4301768943bb92183b .workday 12, left_ff808081752b7d4301768943bb92183b .workday 13, left_ff808081752b7d4301768943bb92183b .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文
第二十九条　违反本条例规定，在水文监测环境保护范围的水域内设置网箱、锚锭等阻水障碍物的，由县级以上人民政府水行政主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff80808175265dd4017689489b500a52 := inBand 50000 500000
theorem rule_ff80808175265dd4017689489b500a52 (fen : Nat) :
    fine_ff80808175265dd4017689489b500a52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80808175265dd4017689489b500a52 49999, fine_ff80808175265dd4017689489b500a52 50000, fine_ff80808175265dd4017689489b500a52 500000, fine_ff80808175265dd4017689489b500a52 500001) =
    (false, true, true, false) := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文
第五十二条　在饮用水水源保护区范围内倾倒、堆放、贮存可能造成水体污染的固体废弃物和其他污染物的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，并处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a0652bd0c01bf6 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a0652bd0c01bf6 (fen : Nat) :
    fine_ff8081819ff541ea01a0652bd0c01bf6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0652bd0c01bf6 9999999, fine_ff8081819ff541ea01a0652bd0c01bf6 10000000, fine_ff8081819ff541ea01a0652bd0c01bf6 100000000, fine_ff8081819ff541ea01a0652bd0c01bf6 100000001) =
    (false, true, true, false) := by decide

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文
第三十一条　违反本条例第十四条第三款规定，水工程管理单位未按照规定泄放生态流量的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808175265dd4017529c36a7600ca := inBand 2000000 10000000
theorem rule_ff80808175265dd4017529c36a7600ca (fen : Nat) :
    fine_ff80808175265dd4017529c36a7600ca fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808175265dd4017529c36a7600ca 1999999, fine_ff80808175265dd4017529c36a7600ca 2000000, fine_ff80808175265dd4017529c36a7600ca 10000000, fine_ff80808175265dd4017529c36a7600ca 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文
第四十六条　违反本条例第二十条第三款规定，擅自移动、损毁河湖管理范围的界桩或者公告牌的，由水行政主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819b697249019bdaae3d5a75cc := inBand 50000 200000
theorem rule_ff8081819b697249019bdaae3d5a75cc (fen : Nat) :
    fine_ff8081819b697249019bdaae3d5a75cc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819b697249019bdaae3d5a75cc 49999, fine_ff8081819b697249019bdaae3d5a75cc 50000, fine_ff8081819b697249019bdaae3d5a75cc 200000, fine_ff8081819b697249019bdaae3d5a75cc 200001) =
    (false, true, true, false) := by decide

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文
第九条　出海船舶改造的，船舶所有人应当自改造完成之日起十五日内，向公安边防部门办理《出海船舶户口簿》信息变更登记。
出海船舶转让、报废、灭失的，船舶所有人应当自转让、报废、灭失之日起十五日内，向原办证的公安边防部门办理《出海船舶户口簿》注销手续。
出海船舶出租、出借的，出租人、出借人应当自出租、出借之日起五日内，将有关信息报送公安边防部门。
出海船舶上人员发生变动的，船舶负责人应当在船舶出海前向公安边防部门办理《出海船舶户口簿》信息变更登记。
期限余量 · 「自出租、出借之日起五日内」
-/
def left_4028abcc61277793016127f59b8635d3 := remaining .day 5
theorem rule_4028abcc61277793016127f59b8635d3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f59b8635d3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127f59b8635d3 .day 4, left_4028abcc61277793016127f59b8635d3 .day 5, left_4028abcc61277793016127f59b8635d3 .day 6, left_4028abcc61277793016127f59b8635d3 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文
第十七条　法律援助机构应当自收到法律援助申请之日起七个工作日内进行审查，作出是否提供法律援助的决定。对符合法律援助条件的，应当及时确定法律援助人员，并通知申请人办理有关手续；对不符合法律援助条件的，应当书面通知申请人，并说明理由。
申请人提交的证件、证明材料不齐全的，法律援助机构可以要求申请人作出必要的补充或者说明；申请人未按要求作出补充或者说明的，视为撤销申请。申请人提供相关证明材料确有困难，法律援助机构根据有关情况认为确有必要提供法律援助的，可以决定对其提供法律援助。
期限余量 · 「自收到法律援助申请之日起七个工作日内」
-/
def left_4028abcc6127779301612855b21c1512 := remaining .workday 7
theorem rule_4028abcc6127779301612855b21c1512 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612855b21c1512 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc6127779301612855b21c1512 .workday 6, left_4028abcc6127779301612855b21c1512 .workday 7, left_4028abcc6127779301612855b21c1512 .workday 8, left_4028abcc6127779301612855b21c1512 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文
第十一条　从事房屋租赁、职业介绍的中介机构应当自介绍成功之日起三个工作日内，将房屋出租人、承租房屋的流动人口或者雇主、受雇流动人口的信息报送公安机关。
期限余量 · 「自介绍成功之日起三个工作日内」
-/
def left_4028abcc612777930161285a13721974 := remaining .workday 3
theorem rule_4028abcc612777930161285a13721974 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285a13721974 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161285a13721974 .workday 2, left_4028abcc612777930161285a13721974 .workday 3, left_4028abcc612777930161285a13721974 .workday 4, left_4028abcc612777930161285a13721974 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文
第十条　批准海洋功能区划的人民政府应当自批准之日起三十日内将海洋功能区划向社会公布；但是，涉及国家秘密的部分不予公布。
经修改的海洋功能区划按照前款规定向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808081736ba7420173f11818fa41dd := remaining .day 30
theorem rule_ff808081736ba7420173f11818fa41dd (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173f11818fa41dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba7420173f11818fa41dd .day 29, left_ff808081736ba7420173f11818fa41dd .day 30, left_ff808081736ba7420173f11818fa41dd .day 31, left_ff808081736ba7420173f11818fa41dd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文
第三十二条　有违反本条例第十九条第一款、第二十条规定行为之一的，设区的市、县（市、区）水行政主管部门应当责令停止违法行为，限期恢复原状或者采取其他补救措施，对个人可以处二千元以上一万元以下罚款，对单位可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818225750b018267ecf24743f2 := inBand 2000000 10000000
theorem rule_ff8081818225750b018267ecf24743f2 (fen : Nat) :
    fine_ff8081818225750b018267ecf24743f2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818225750b018267ecf24743f2 1999999, fine_ff8081818225750b018267ecf24743f2 2000000, fine_ff8081818225750b018267ecf24743f2 10000000, fine_ff8081818225750b018267ecf24743f2 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文
第二十四条　住房城乡建设主管部门依法实施建设工程消防设计审查时，应当审查建设工程消防设计文件是否符合国家工程建设消防技术标准，并自受理之日起十五个工作日内出具书面审查意见。
住房城乡建设主管部门可以委托符合条件的技术服务机构提供建设工程消防设计文件审查服务。受委托的机构应当对其出具的意见或者报告负责。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff8081817d99878a017da39f31eb2ba8 := remaining .workday 15
theorem rule_ff8081817d99878a017da39f31eb2ba8 (used : Nat) :
    (∃ r : Int, left_ff8081817d99878a017da39f31eb2ba8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817d99878a017da39f31eb2ba8 .workday 14, left_ff8081817d99878a017da39f31eb2ba8 .workday 15, left_ff8081817d99878a017da39f31eb2ba8 .workday 16, left_ff8081817d99878a017da39f31eb2ba8 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文
第五十五条　违反本条例第三十三条规定的，按照下列规定处理：
（一）违反第一项规定的，责令改正，处五千元以下罚款；
（二）违反第二项规定的，没收违禁饲料、饲料添加剂及禁用药品，处一万元以上五万元以下罚款；
（三）违反第四项、第五项规定的，责令改正，处三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd401752a3c1535033c := inBand 1000000 5000000
theorem rule_ff80808175265dd401752a3c1535033c (fen : Nat) :
    fine_ff80808175265dd401752a3c1535033c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd401752a3c1535033c 999999, fine_ff80808175265dd401752a3c1535033c 1000000, fine_ff80808175265dd401752a3c1535033c 5000000, fine_ff80808175265dd401752a3c1535033c 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文
第四十二条　擅自改变渔业船舶主机功率、载重线或者主尺度的，由渔业行政主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，暂扣渔业船舶检验证书。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808081752661b101752a3a6ea30387 := inBand 200000 2000000
theorem rule_ff808081752661b101752a3a6ea30387 (fen : Nat) :
    fine_ff808081752661b101752a3a6ea30387 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808081752661b101752a3a6ea30387 199999, fine_ff808081752661b101752a3a6ea30387 200000, fine_ff808081752661b101752a3a6ea30387 2000000, fine_ff808081752661b101752a3a6ea30387 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文
第二十一条　申请从事港口经营的，应当向所在地港口主管部门提出书面申请，并提交相应的材料。
港口主管部门应当自受理书面申请之日起三十日内作出许可或者不予许可的决定。对符合条件的，核发港口经营许可证；对不符合条件的，不予许可，并书面说明理由。
新建、改建、扩建港口需要调试运行的，调试运行期间的港口经营许可证的有效期不超过六个月。
期限余量 · 「自受理书面申请之日起三十日内」
-/
def left_ff8081819ff54a6401a0652b3fc76412 := remaining .day 30
theorem rule_ff8081819ff54a6401a0652b3fc76412 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0652b3fc76412 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0652b3fc76412 .day 29, left_ff8081819ff54a6401a0652b3fc76412 .day 30, left_ff8081819ff54a6401a0652b3fc76412 .day 31, left_ff8081819ff54a6401a0652b3fc76412 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文
第四十五条　违反本条例第二十三条第三款规定，建设项目擅自占用省级重要湿地的，由林业等有关主管部门责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081819b697220019b8d580f342b87 := inBand 50000 300000
theorem rule_ff8081819b697220019b8d580f342b87 (fen : Nat) :
    fine_ff8081819b697220019b8d580f342b87 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819b697220019b8d580f342b87 49999, fine_ff8081819b697220019b8d580f342b87 50000, fine_ff8081819b697220019b8d580f342b87 300000, fine_ff8081819b697220019b8d580f342b87 300001) =
    (false, true, true, false) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文
第十一条　燃气工程竣工后，燃气工程建设单位应当依法组织竣工验收，并自燃气工程竣工验收合格之日起十五日内，将竣工验收的情况向燃气主管部门备案。未经验收或者验收不合格的，不得交付使用。
期限余量 · 「自燃气工程竣工验收合格之日起十五日内」
-/
def left_ff80808175265dd4017529d63673015c := remaining .day 15
theorem rule_ff80808175265dd4017529d63673015c (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017529d63673015c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd4017529d63673015c .day 14, left_ff80808175265dd4017529d63673015c .day 15, left_ff80808175265dd4017529d63673015c .day 16, left_ff80808175265dd4017529d63673015c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文
第三十条　从事病媒生物预防控制服务的单位应当自领取营业执照之日起五个工作日内，向市、县（市）卫生主管部门备案。
接受委托的病媒生物预防控制服务单位，应当与委托人订立服务合同，对药物使用、服务质量、安全责任等内容进行约定。
病媒生物预防控制从业人员应当经培训合格，具备相应的知识、技能。
期限余量 · 「自领取营业执照之日起五个工作日内」
-/
def left_4028abcc61277793016127f4f11e3515 := remaining .workday 5
theorem rule_4028abcc61277793016127f4f11e3515 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f4f11e3515 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127f4f11e3515 .workday 4, left_4028abcc61277793016127f4f11e3515 .workday 5, left_4028abcc61277793016127f4f11e3515 .workday 6, left_4028abcc61277793016127f4f11e3515 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文
第十三条　业主委员会自选举产生之日起三十日内，持下列文件向所在地县（市、区）物业主管部门和街道办事处、乡镇人民政府备案：
（一）业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会委员的名单。
所在地县（市、区）物业主管部门应当对依法选举产生的业主委员会出具业主大会、业主委员会备案证明。业主委员会应当依法刻制和使用印章。
业主委员会备案的内容发生变更的，应当重新备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081819b697249019b913bff0e4202 := remaining .day 30
theorem rule_ff8081819b697249019b913bff0e4202 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b913bff0e4202 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b913bff0e4202 .day 29, left_ff8081819b697249019b913bff0e4202 .day 30, left_ff8081819b697249019b913bff0e4202 .day 31, left_ff8081819b697249019b913bff0e4202 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文
第二十二条　违反本条例第十二条第二款规定的，由县级以上人民政府特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081817b39d2f9017b3e81f894067c := inBand 5000000 20000000
theorem rule_ff8081817b39d2f9017b3e81f894067c (fen : Nat) :
    fine_ff8081817b39d2f9017b3e81f894067c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081817b39d2f9017b3e81f894067c 4999999, fine_ff8081817b39d2f9017b3e81f894067c 5000000, fine_ff8081817b39d2f9017b3e81f894067c 20000000, fine_ff8081817b39d2f9017b3e81f894067c 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文
第六十五条　违反本条例第五十四条规定，出租人不配合对出租场所开展的行政执法或者发现承租人利用出租场所从事生态环境违法行为不及时报告的，由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门责令改正；拒不改正的，对个人处五百元以上五千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a064f1b77809bc := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a064f1b77809bc (fen : Nat) :
    fine_ff8081819ff54ab801a064f1b77809bc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a064f1b77809bc 499999, fine_ff8081819ff54ab801a064f1b77809bc 500000, fine_ff8081819ff54ab801a064f1b77809bc 2000000, fine_ff8081819ff54ab801a064f1b77809bc 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文
第四十七条　违反本条例第三十八条第二项规定，生活垃圾处理单位未按照技术规范、操作规程处理生活垃圾的，由生活垃圾管理部门责令改正；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a0653115470dad := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0653115470dad (fen : Nat) :
    fine_ff8081819ff54ab801a0653115470dad fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0653115470dad 999999, fine_ff8081819ff54ab801a0653115470dad 1000000, fine_ff8081819ff54ab801a0653115470dad 10000000, fine_ff8081819ff54ab801a0653115470dad 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文
第七十八条　违反本条例第七十一条至第七十四条规定，危害电力设施安全的，由电力管理部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818364da140183e4a4dae806b8 := inBand 200000 1000000
theorem rule_ff8081818364da140183e4a4dae806b8 (fen : Nat) :
    fine_ff8081818364da140183e4a4dae806b8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818364da140183e4a4dae806b8 199999, fine_ff8081818364da140183e4a4dae806b8 200000, fine_ff8081818364da140183e4a4dae806b8 1000000, fine_ff8081818364da140183e4a4dae806b8 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文
第二十四条　违反本条例第十六条第二款规定，互联网电动自行车租赁企业未按规定提供安全头盔的，由公安机关交通管理部门责令改正，处以警告，可以并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80808172b5fee8017304b1f71b2216 := inBand 200000 2000000
theorem rule_ff80808172b5fee8017304b1f71b2216 (fen : Nat) :
    fine_ff80808172b5fee8017304b1f71b2216 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808172b5fee8017304b1f71b2216 199999, fine_ff80808172b5fee8017304b1f71b2216 200000, fine_ff80808172b5fee8017304b1f71b2216 2000000, fine_ff80808172b5fee8017304b1f71b2216 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文
第二十五条　申请进入电子商务平台销售商品或者提供服务的经营者违反本条例第八条第二款规定，提供虚假、变造、伪造的信息的，由市场监督管理部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081817c92e0b4017ca1e037b705bd := inBand 500000 3000000
theorem rule_ff8081817c92e0b4017ca1e037b705bd (fen : Nat) :
    fine_ff8081817c92e0b4017ca1e037b705bd fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817c92e0b4017ca1e037b705bd 499999, fine_ff8081817c92e0b4017ca1e037b705bd 500000, fine_ff8081817c92e0b4017ca1e037b705bd 3000000, fine_ff8081817c92e0b4017ca1e037b705bd 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文
第三十一条　县级以上人民政府知识产权主管部门应当会同同级司法行政等部门推动建立知识产权纠纷调解机制，探索设立知识产权专业化人民调解组织。
知识产权纠纷经依法设立的调解组织调解达成调解协议后，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081818364d9030183e4b4edb74745 := remaining .day 30
theorem rule_ff8081818364d9030183e4b4edb74745 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183e4b4edb74745 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364d9030183e4b4edb74745 .day 29, left_ff8081818364d9030183e4b4edb74745 .day 30, left_ff8081818364d9030183e4b4edb74745 .day 31, left_ff8081818364d9030183e4b4edb74745 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文
第二十条　管道企业应当自管道建设项目竣工验收合格之日起六十日内，将竣工测量图报管道所在地县（市、区）发展改革主管部门备案；涉及的管道跨县（市、区）的，报设区的市发展改革主管部门备案；涉及的管道跨设区的市的，报省发展改革（能源）主管部门备案。
县级以上人民政府发展改革（能源）主管部门应当将管道企业报送的竣工测量图与同级公安、应急管理、自然资源、住房城乡建设、水行政、交通运输、林业等部门以及有关军事机关共享。
期限余量 · 「自管道建设项目竣工验收合格之日起六十日内」
-/
def left_ff80808177e75f880178d989bba61e70 := remaining .day 60
theorem rule_ff80808177e75f880178d989bba61e70 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178d989bba61e70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808177e75f880178d989bba61e70 .day 59, left_ff80808177e75f880178d989bba61e70 .day 60, left_ff80808177e75f880178d989bba61e70 .day 61, left_ff80808177e75f880178d989bba61e70 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文
第五十三条　违反本条例规定，养老机构有下列行为之一的，由实施许可的民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）未与老年人或者其代理人订立服务合同的；
（二）未按照有关标准和规定开展服务的；
（三）配备人员的资格不符合规定的；
（四）利用养老机构的房屋、场地、设施从事与养老服务无关活动的；
（五）擅自暂停或者终止服务的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817c92df1f017ca1c2c5d97b60 := inBand 1000000 3000000
theorem rule_ff8081817c92df1f017ca1c2c5d97b60 (fen : Nat) :
    fine_ff8081817c92df1f017ca1c2c5d97b60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817c92df1f017ca1c2c5d97b60 999999, fine_ff8081817c92df1f017ca1c2c5d97b60 1000000, fine_ff8081817c92df1f017ca1c2c5d97b60 3000000, fine_ff8081817c92df1f017ca1c2c5d97b60 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文
第五十八条　社会救助管理部门及其工作人员、社会救助经办机构以及经办人员履行职责，应当接受社会监督。
社会救助管理部门应当建立举报投诉制度，公开举报投诉电话、电子邮箱、网络平台等联系方式，受理有关社会救助工作的举报和投诉。
任何单位、个人有权对社会救助工作中的违法行为进行举报、投诉。受理举报、投诉的机关应当自收到举报、投诉之日起十五日内予以核实、处理。
期限余量 · 「自收到举报、投诉之日起十五日内」
-/
def left_ff80808175265dd401752ef812290682 := remaining .day 15
theorem rule_ff80808175265dd401752ef812290682 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401752ef812290682 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd401752ef812290682 .day 14, left_ff80808175265dd401752ef812290682 .day 15, left_ff80808175265dd401752ef812290682 .day 16, left_ff80808175265dd401752ef812290682 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第三十五条　吸毒人员自行到戒毒医疗机构接受戒毒治疗的，戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议，并自协议签订之日起三日内，向公安机关报告自愿戒毒人员身份、戒毒期限等信息。
期限余量 · 「自协议签订之日起三日内」
-/
def left_ff8081819b697220019b91382e65489b := remaining .day 3
theorem rule_ff8081819b697220019b91382e65489b (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b91382e65489b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819b697220019b91382e65489b .day 2, left_ff8081819b697220019b91382e65489b .day 3, left_ff8081819b697220019b91382e65489b .day 4, left_ff8081819b697220019b91382e65489b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第五十三条　粮食经营者有本条例第二十九条规定行为之一的，由县级以上人民政府粮食行政主管部门责令改正，予以警告，处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款；情节特别严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167c06363b12aeb := inBand 1000000 10000000
theorem rule_2c90e5ba65c68cf70167c06363b12aeb (fen : Nat) :
    fine_2c90e5ba65c68cf70167c06363b12aeb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167c06363b12aeb 999999, fine_2c90e5ba65c68cf70167c06363b12aeb 1000000, fine_2c90e5ba65c68cf70167c06363b12aeb 10000000, fine_2c90e5ba65c68cf70167c06363b12aeb 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文
第五十二条　违反本条例第十六条规定，擅自移动、涂污、拆除、损毁红色资源保护标志或者纪念标志的，由文化广播电视和旅游（文物）主管部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081818f19d612018f27e09c971f63 := inBand 20000 200000
theorem rule_ff8081818f19d612018f27e09c971f63 (fen : Nat) :
    fine_ff8081818f19d612018f27e09c971f63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081818f19d612018f27e09c971f63 19999, fine_ff8081818f19d612018f27e09c971f63 20000, fine_ff8081818f19d612018f27e09c971f63 200000, fine_ff8081818f19d612018f27e09c971f63 200001) =
    (false, true, true, false) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第十三条　新建民用建筑项目的建设单位向自然资源主管部门报送建设工程设计方案时，应当附具节能评估文件或者节能登记表。自然资源主管部门应当就建设工程设计方案是否符合本条例规定和绿色建筑强制性标准，征求同级城乡建设主管部门意见。城乡建设主管部门应当自收到征求意见材料之日起十日内提出意见。
建设单位也可以在向自然资源主管部门报送建设工程设计方案前，先行向城乡建设主管部门申请办理节能审查。建设单位向自然资源主管部门报送建设工程设计方案时附具节能审查意见的，自然资源主管部门不再征求城乡建设主管部门意见。
节能审查意见明确建设工程设计方案不符合本条例规定和绿色建筑强制性标准的，自然资源主管部门不得核发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起十日内」
-/
def left_ff80808175265dd4017529d2d9de0127 := remaining .day 10
theorem rule_ff80808175265dd4017529d2d9de0127 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017529d2d9de0127 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808175265dd4017529d2d9de0127 .day 9, left_ff80808175265dd4017529d2d9de0127 .day 10, left_ff80808175265dd4017529d2d9de0127 .day 11, left_ff80808175265dd4017529d2d9de0127 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第十七条　用人单位改变名称、住所、所有制性质、法定代表人或者负责人、开户银行账号等基本养老保险登记事项的，应当自变更之日起三十日内向社会保险经办机构办理职工基本养老保险变更登记手续。
用人单位歇业、被撤销、宣告破产或者因其他原因终止的，应当依法清偿欠缴的基本养老保险费，并在终止之日起三十日内向社会保险经办机构办理基本养老保险注销登记手续。
用人单位在办理税务变更登记、注销登记的同时，向地方税务机关办理职工基本养老保险缴费变更登记、注销登记手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc612777930161285c144f1b60 := remaining .day 30
theorem rule_4028abcc612777930161285c144f1b60 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285c144f1b60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285c144f1b60 .day 29, left_4028abcc612777930161285c144f1b60 .day 30, left_4028abcc612777930161285c144f1b60 .day 31, left_4028abcc612777930161285c144f1b60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第四十五条　违反本条例第三十五条规定，通航建筑物的运行调度方案和定期检修停航方案未经航道主管部门同意，或者停航检修未按规定提前向社会公告的，由航道主管部门责令改正，可处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808081752b7d430176888db0911552 := inBand 500000 5000000
theorem rule_ff808081752b7d430176888db0911552 (fen : Nat) :
    fine_ff808081752b7d430176888db0911552 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081752b7d430176888db0911552 499999, fine_ff808081752b7d430176888db0911552 500000, fine_ff808081752b7d430176888db0911552 5000000, fine_ff808081752b7d430176888db0911552 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文
第五十一条　违反本条例第二十三条规定，未设立艾滋病检测实验室或者未经批准擅自设立艾滋病检测实验室的，由县级以上人民政府卫生健康主管部门责令限期改正，通报批评；逾期不改正的，处一万元以上五万元以下罚款；对负有责任的主管人员依法给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd4017684388200039d := inBand 1000000 5000000
theorem rule_ff80808175265dd4017684388200039d (fen : Nat) :
    fine_ff80808175265dd4017684388200039d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd4017684388200039d 999999, fine_ff80808175265dd4017684388200039d 1000000, fine_ff80808175265dd4017684388200039d 5000000, fine_ff80808175265dd4017684388200039d 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第十四条　申领蚕种生产、经营许可证，应当向所在地县（市、区）农业农村主管部门提出申请。受理申请的县（市、区）农业农村主管部门应当自收到申请材料之日起十五个工作日内依法决定是否发给蚕种生产、经营许可证；不予许可的，应当作出书面决定，并说明理由。
期限余量 · 「自收到申请材料之日起十五个工作日内」
-/
def left_ff808081752661b101752a1f8b4002e0 := remaining .workday 15
theorem rule_ff808081752661b101752a1f8b4002e0 (used : Nat) :
    (∃ r : Int, left_ff808081752661b101752a1f8b4002e0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808081752661b101752a1f8b4002e0 .workday 14, left_ff808081752661b101752a1f8b4002e0 .workday 15, left_ff808081752661b101752a1f8b4002e0 .workday 16, left_ff808081752661b101752a1f8b4002e0 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第十九条　计量器具强制检定应当方便生产、及时高效。
对具备现场检定条件的，计量检定机构应当自接到检定申请之日起十个工作日内完成现场检定。
对不具备现场检定条件的，计量检定机构应当自收到送检计量器具之日起七个工作日内完成检定；确需延长检定时间的，由计量检定机构和送检单位协商确定。
期限余量 · 「自接到检定申请之日起十个工作日内」
-/
def left_ff8081817b39d32a017b3e9161eb071d := remaining .workday 10
theorem rule_ff8081817b39d32a017b3e9161eb071d (used : Nat) :
    (∃ r : Int, left_ff8081817b39d32a017b3e9161eb071d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817b39d32a017b3e9161eb071d .workday 9, left_ff8081817b39d32a017b3e9161eb071d .workday 10, left_ff8081817b39d32a017b3e9161eb071d .workday 11, left_ff8081817b39d32a017b3e9161eb071d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文
第二十七条　供电、供水、供气等单位违反本规定第二十三条第二款规定，为单位或者个人就违法建筑办理供电、供水、供气等手续的，由自然资源主管部门没收违法所得，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd4017529d8aa02016d := inBand 1000000 5000000
theorem rule_ff80808175265dd4017529d8aa02016d (fen : Nat) :
    fine_ff80808175265dd4017529d8aa02016d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd4017529d8aa02016d 999999, fine_ff80808175265dd4017529d8aa02016d 1000000, fine_ff80808175265dd4017529d8aa02016d 5000000, fine_ff80808175265dd4017529d8aa02016d 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第五十五条　机动车驾驶员培训经营者应当遵守下列规定：
（一）与学员签订机动车驾驶员培训合同，明确双方权利义务；
（二）在核定的教学场地和公安机关交通管理部门指定的教练路线、时间进行培训；
（三）如实签署培训记录，建立教学日志、学员档案；
（四）不得利用非教练车辆从事驾驶培训经营；
（五）不得聘用动态管控期间的吸毒人员担任教练员；
（六）不得聘用最近三个记分周期内有记满十二分记录，驾驶证被吊销记录，或者致人重伤、死亡同等责任以上事故记录的人员担任教练员；
（七）不得聘用不符合国家有关安全驾驶年限要求的人员担任教练员；
（八）增减教练车辆的，自增减发生之日起二十日内向市、县交通运输主管部门备案。
机动车驾驶员培训经营者应当对教练员建立聘用筛查和定期筛查制度；发现拟聘用人员或者已聘用人员有前款第五项至第七项规定情形的，不得聘用或者立即解除聘用。
期限余量 · 「自增减发生之日起二十日内」
-/
def left_ff8081818225750b01826831bad744f2 := remaining .day 20
theorem rule_ff8081818225750b01826831bad744f2 (used : Nat) :
    (∃ r : Int, left_ff8081818225750b01826831bad744f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818225750b01826831bad744f2 .day 19, left_ff8081818225750b01826831bad744f2 .day 20, left_ff8081818225750b01826831bad744f2 .day 21, left_ff8081818225750b01826831bad744f2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第四十二条　违反本条例第二十四条规定，在电气化铁路接触网及其支柱上违反规定附挂通信、有线电视等设施设备的，由公安机关责令改正，对单位可以处一万元以上五万元以下罚款，对个人可以处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181813cac0801814290f2081693 := inBand 1000000 5000000
theorem rule_ff808181813cac0801814290f2081693 (fen : Nat) :
    fine_ff808181813cac0801814290f2081693 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181813cac0801814290f2081693 999999, fine_ff808181813cac0801814290f2081693 1000000, fine_ff808181813cac0801814290f2081693 5000000, fine_ff808181813cac0801814290f2081693 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文
第三十六条　违反本条例第十一条规定，爆破单位未按规定报告的，由县级以上人民政府地震工作主管部门给予警告，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff80808177e75f880178d99fe1921ed8 := inBand 300000 1000000
theorem rule_ff80808177e75f880178d99fe1921ed8 (fen : Nat) :
    fine_ff80808177e75f880178d99fe1921ed8 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff80808177e75f880178d99fe1921ed8 299999, fine_ff80808177e75f880178d99fe1921ed8 300000, fine_ff80808177e75f880178d99fe1921ed8 1000000, fine_ff80808177e75f880178d99fe1921ed8 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文
第四十五条　违反本条例第二十条第二款规定，冒用院前医疗急救机构、“120”名称和标识从事院前医疗急救相关活动的，由卫生健康主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818199e72c4f019a14e441cf3cfd := inBand 2000000 10000000
theorem rule_ff80818199e72c4f019a14e441cf3cfd (fen : Nat) :
    fine_ff80818199e72c4f019a14e441cf3cfd fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818199e72c4f019a14e441cf3cfd 1999999, fine_ff80818199e72c4f019a14e441cf3cfd 2000000, fine_ff80818199e72c4f019a14e441cf3cfd 10000000, fine_ff80818199e72c4f019a14e441cf3cfd 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第三十五条　用人单位应当自集体合同生效之日起五个工作日内向全体职工公布集体合同文本。劳动者一方应当将集体合同文本报上一级工会备案。
期限余量 · 「自集体合同生效之日起五个工作日内」
-/
def left_4028abcc6127779301612859e7641948 := remaining .workday 5
theorem rule_4028abcc6127779301612859e7641948 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612859e7641948 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612859e7641948 .workday 4, left_4028abcc6127779301612859e7641948 .workday 5, left_4028abcc6127779301612859e7641948 .workday 6, left_4028abcc6127779301612859e7641948 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第四十五条　违反本条例第四十条规定的，占有、损毁非物质文化遗产资料、实物的，由县级以上人民政府文化行政部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127f45809346e := inBand 2000000 10000000
theorem rule_4028abcc61277793016127f45809346e (fen : Nat) :
    fine_4028abcc61277793016127f45809346e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127f45809346e 1999999, fine_4028abcc61277793016127f45809346e 2000000, fine_4028abcc61277793016127f45809346e 10000000, fine_4028abcc61277793016127f45809346e 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十七条　违反本条例第四十六条规定，在风景名胜区内圈占摄影、摄像位置，或者向自行摄影、摄像的游客收取费用的，由风景名胜区管理机构责令改正；拒不改正的，处三百元以上二千元以下的罚款。
罚款区间 · 「三百元以上二千元以下的罚款」
-/
def fine_4028abcc6127779301612859fda6195c := inBand 30000 200000
theorem rule_4028abcc6127779301612859fda6195c (fen : Nat) :
    fine_4028abcc6127779301612859fda6195c fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (fine_4028abcc6127779301612859fda6195c 29999, fine_4028abcc6127779301612859fda6195c 30000, fine_4028abcc6127779301612859fda6195c 200000, fine_4028abcc6127779301612859fda6195c 200001) =
    (false, true, true, false) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文
第二十六条　食品、食用农产品销售者违反本规定第十七条第二款规定，未在销售场所显著位置展示追溯码的，由县级以上人民政府市场监督管理部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818b288414018b37a5994e1e21 := inBand 50000 200000
theorem rule_ff8081818b288414018b37a5994e1e21 (fen : Nat) :
    fine_ff8081818b288414018b37a5994e1e21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818b288414018b37a5994e1e21 49999, fine_ff8081818b288414018b37a5994e1e21 50000, fine_ff8081818b288414018b37a5994e1e21 200000, fine_ff8081818b288414018b37a5994e1e21 200001) =
    (false, true, true, false) := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第二十二条　食品摊贩违反本规定第十五条第一款第一项规定，在划定或者指定的场所、区域、地点、时间外经营的，由综合行政执法等部门依照相关法律、法规予以处罚。
食品摊贩违反本规定第十五条第一款第二项至第八项规定的，由食品安全监督管理部门责令改正，处五十元以上五百元以下罚款；情节严重的，责令停产停业，并处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081817b39d2f9017b3e84764f0690 := inBand 5000 50000
theorem rule_ff8081817b39d2f9017b3e84764f0690 (fen : Nat) :
    fine_ff8081817b39d2f9017b3e84764f0690 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081817b39d2f9017b3e84764f0690 4999, fine_ff8081817b39d2f9017b3e84764f0690 5000, fine_ff8081817b39d2f9017b3e84764f0690 50000, fine_ff8081817b39d2f9017b3e84764f0690 50001) =
    (false, true, true, false) := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第四十条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，并按照下列规定予以处罚：
（一）损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施的，处以一千元以上一万元以下罚款；
（二）在饮用水水源准保护区新建、扩建水上加油站、油库、规模化畜禽养殖场等严重污染水体的建设项目的，或者设置装卸垃圾、粪便、油类和有毒物品的码头的，处十万元以上五十万元以下罚款，并报经本级人民政府批准，责令拆除或者关闭。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a0652bf7721bfb := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a0652bf7721bfb (fen : Nat) :
    fine_ff8081819ff541ea01a0652bf7721bfb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0652bf7721bfb 99999, fine_ff8081819ff541ea01a0652bf7721bfb 100000, fine_ff8081819ff541ea01a0652bf7721bfb 1000000, fine_ff8081819ff541ea01a0652bf7721bfb 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文
第二十八条　在高新技术研究开发、成果转化和产业化项目立项中采取欺骗手段，骗取项目和奖励的，由负责认定的部门取消该项目和奖励，没收违法所得，并可以处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081817c92df1f017ca1b765d97ad4 := inBand 5000000 20000000
theorem rule_ff8081817c92df1f017ca1b765d97ad4 (fen : Nat) :
    fine_ff8081817c92df1f017ca1b765d97ad4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081817c92df1f017ca1b765d97ad4 4999999, fine_ff8081817c92df1f017ca1b765d97ad4 5000000, fine_ff8081817c92df1f017ca1b765d97ad4 20000000, fine_ff8081817c92df1f017ca1b765d97ad4 20000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第六条　在温州市行政区域内可以设立从事定向集合资金募集和管理等业务的民间资金管理企业。
民间资金管理企业的注册资本不得低于五千万元，注册资本应当为实缴货币资本。
民间资金管理企业应当自工商注册登记之日起十五日内，持营业执照副本向温州市地方金融管理部门备案。
期限余量 · 「自工商注册登记之日起十五日内」
-/
def left_4028abcc61277793016127f51da33543 := remaining .day 15
theorem rule_4028abcc61277793016127f51da33543 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f51da33543 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f51da33543 .day 14, left_4028abcc61277793016127f51da33543 .day 15, left_4028abcc61277793016127f51da33543 .day 16, left_4028abcc61277793016127f51da33543 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
