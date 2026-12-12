import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文
第三十八条　违反本条例规定，诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务的，由市场监督管理部门处五千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款。
旅行社或者导游有前款行为的，依照有关法律、法规的规定予以处罚。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff808181927f0e7b019631fec8975f4e := inBand 1000000 2000000
theorem rule_ff808181927f0e7b019631fec8975f4e (fen : Nat) :
    fine_ff808181927f0e7b019631fec8975f4e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181927f0e7b019631fec8975f4e 999999, fine_ff808181927f0e7b019631fec8975f4e 1000000, fine_ff808181927f0e7b019631fec8975f4e 2000000, fine_ff808181927f0e7b019631fec8975f4e 2000001) =
    (false, true, true, false) := by decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文
第十七条　热源单位、供热单位在供热期内不得停业、歇业。热源单位、供热单位拟停业、歇业的，应当在供热期开始之日6个月前向所在地供热行政主管部门提出申请，供热行政主管部门应当自收到申请之日起15日内作出是否批准的决定。
供热单位无法保障安全稳定供热的，经市、县(市、区)人民政府批准，供热行政主管部门可委托符合条件的热源单位、供热单位实施应急接管。
向供热单位供应水、电、燃气等单位,应当保障供应，不得擅自中断。造成损失的，由责任方承担。
期限余量 · 「自收到申请之日起15日内」
-/
def left_ff8081818793d8520187b72d1dd750a5 := remaining .day 15
theorem rule_ff8081818793d8520187b72d1dd750a5 (used : Nat) :
    (∃ r : Int, left_ff8081818793d8520187b72d1dd750a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818793d8520187b72d1dd750a5 .day 14, left_ff8081818793d8520187b72d1dd750a5 .day 15, left_ff8081818793d8520187b72d1dd750a5 .day 16, left_ff8081818793d8520187b72d1dd750a5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十三条　违反本条例第十七条第一款规定，未按审批要求设置户外广告的，责令限期拆除，处五千元以上一万元以下的罚款；违反第三款规定的，责令改正或者限期拆除，逾期未改正或拆除的，处二千元以上五千元以下的罚款；违反第四款、第五款规定的责令清除，对具体行为实施者每处处以二百元的罚款，对组织者没收违法所得，并处二万元以上五万元以下罚款。
违反本条例有关户外广告规定，逾期不接受处理或者拒不改正的，主管部门可以书面提请电讯部门对违法设置户外广告中标明的电话号码作出停机处理。有关电讯部门自接到书面提请之日起三日内应当予以处理。
期限余量 · 「自接到书面提请之日起三日内」
-/
def left_2c90e5ba6a291d8f016cd0e5f5534797 := remaining .day 3
theorem rule_2c90e5ba6a291d8f016cd0e5f5534797 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cd0e5f5534797 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_2c90e5ba6a291d8f016cd0e5f5534797 .day 2, left_2c90e5ba6a291d8f016cd0e5f5534797 .day 3, left_2c90e5ba6a291d8f016cd0e5f5534797 .day 4, left_2c90e5ba6a291d8f016cd0e5f5534797 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第十九条　物业服务人应当自物业服务合同订立之日起十五日内，将物业服务合同报物业所在地的县(市、区)人民政府住房和城乡建设主管部门备案。
期限余量 · 「自物业服务合同订立之日起十五日内」
-/
def left_ff80818182fdda2a018315f972b52a85 := remaining .day 15
theorem rule_ff80818182fdda2a018315f972b52a85 (used : Nat) :
    (∃ r : Int, left_ff80818182fdda2a018315f972b52a85 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818182fdda2a018315f972b52a85 .day 14, left_ff80818182fdda2a018315f972b52a85 .day 15, left_ff80818182fdda2a018315f972b52a85 .day 16, left_ff80818182fdda2a018315f972b52a85 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二十七条　违反本条例第十二条第二项规定，建设施工单位未对施工现场的主要道路及材料加工区地面进行硬化处理的，由住房和城乡建设等主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819014efb4019034ac16e34a48 := inBand 1000000 10000000
theorem rule_ff8081819014efb4019034ac16e34a48 (fen : Nat) :
    fine_ff8081819014efb4019034ac16e34a48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819014efb4019034ac16e34a48 999999, fine_ff8081819014efb4019034ac16e34a48 1000000, fine_ff8081819014efb4019034ac16e34a48 10000000, fine_ff8081819014efb4019034ac16e34a48 10000001) =
    (false, true, true, false) := by decide

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文
第二十五条　居家养老服务机构及其从业人员侵害老年人合法权益，造成居家老年人人身伤害或者财产损失情节严重的，由民政部门对居家养老服务机构处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081819014e99a019034a5755f34eb := inBand 1000000 3000000
theorem rule_ff8081819014e99a019034a5755f34eb (fen : Nat) :
    fine_ff8081819014e99a019034a5755f34eb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819014e99a019034a5755f34eb 999999, fine_ff8081819014e99a019034a5755f34eb 1000000, fine_ff8081819014e99a019034a5755f34eb 3000000, fine_ff8081819014e99a019034a5755f34eb 3000001) =
    (false, true, true, false) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第三十三条　违反本条例的规定，擅自迁移或者拆除工业遗产的，由文物主管部门责令限期改正，并处二十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff808081736bb19d0174345a04cf7e26 := inBand 20000000 50000000
theorem rule_ff808081736bb19d0174345a04cf7e26 (fen : Nat) :
    fine_ff808081736bb19d0174345a04cf7e26 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808081736bb19d0174345a04cf7e26 19999999, fine_ff808081736bb19d0174345a04cf7e26 20000000, fine_ff808081736bb19d0174345a04cf7e26 50000000, fine_ff808081736bb19d0174345a04cf7e26 50000001) =
    (false, true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第十九条　经营快递业务的企业采用的快递包装不符合强制性国家标准，或者未按照国家有关规定向邮政管理机构报告包装物中一次性塑料制品的使用情况的，由邮政管理机构依照《中华人民共和国标准化法》、《中华人民共和国固体废物污染环境防治法》等法律、法规的规定予以处罚。
经营快递业务的企业未按照规定制定、实施快递包装操作规范或者包装物回收利用管理制度的，由邮政管理机构责令改正；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181989c88400198a7c669250ca3 := inBand 500000 2000000
theorem rule_ff808181989c88400198a7c669250ca3 (fen : Nat) :
    fine_ff808181989c88400198a7c669250ca3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181989c88400198a7c669250ca3 499999, fine_ff808181989c88400198a7c669250ca3 500000, fine_ff808181989c88400198a7c669250ca3 2000000, fine_ff808181989c88400198a7c669250ca3 2000001) =
    (false, true, true, false) := by decide

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文
第三十六条　违反本条例规定，在禁止吸烟的场所（区域）吸烟的，由卫生健康行政主管部门责令改正，并处五十元以上一百元以下罚款；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081817e008c43017e052947d10ca1 := inBand 10000 20000
theorem rule_ff8081817e008c43017e052947d10ca1 (fen : Nat) :
    fine_ff8081817e008c43017e052947d10ca1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081817e008c43017e052947d10ca1 9999, fine_ff8081817e008c43017e052947d10ca1 10000, fine_ff8081817e008c43017e052947d10ca1 20000, fine_ff8081817e008c43017e052947d10ca1 20001) =
    (false, true, true, false) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第三十四条　违反本条例第十六条规定，导游私自承揽业务的，由旅游主管部门责令改正，没收违法所得，处一千元以上一万元以下罚款，并暂扣或者吊销导游证；导游进行导游活动中未佩戴导游证的，由旅游主管部门责令改正；拒不改正的，处五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818182fddda5018315f634933209 := inBand 100000 1000000
theorem rule_ff80818182fddda5018315f634933209 (fen : Nat) :
    fine_ff80818182fddda5018315f634933209 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818182fddda5018315f634933209 99999, fine_ff80818182fddda5018315f634933209 100000, fine_ff80818182fddda5018315f634933209 1000000, fine_ff80818182fddda5018315f634933209 1000001) =
    (false, true, true, false) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第三十八条　违反本条例第二十八条第一项规定，未按照规定设置价格公示牌的，由市场监督管理部门依照《价格违法行为行政处罚规定》的有关规定予以处罚。
违反本条例第二十八条其他项规定的，由城市管理主管部门予以警告，责令限期改正；逾期不改正的，处以五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081818364d903018407f13cf6750d := inBand 50000 100000
theorem rule_ff8081818364d903018407f13cf6750d (fen : Nat) :
    fine_ff8081818364d903018407f13cf6750d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818364d903018407f13cf6750d 49999, fine_ff8081818364d903018407f13cf6750d 50000, fine_ff8081818364d903018407f13cf6750d 100000, fine_ff8081818364d903018407f13cf6750d 100001) =
    (false, true, true, false) := by decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第三十七条　违反本条例第二十二条第二款规定,损毁污水管网或处理设施,或向其倾倒垃圾、渣土、施工泥浆等废弃物的,由县级以上人民政府城镇排水主管部门责令改正、恢复原状或者采取其他补救措施,给予警告;逾期不采取补救措施或造成严重后果的,处二万元以上五万元以下罚款;造成损失的,依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80808175265dd40176991500291e3c := inBand 2000000 5000000
theorem rule_ff80808175265dd40176991500291e3c (fen : Nat) :
    fine_ff80808175265dd40176991500291e3c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80808175265dd40176991500291e3c 1999999, fine_ff80808175265dd40176991500291e3c 2000000, fine_ff80808175265dd40176991500291e3c 5000000, fine_ff80808175265dd40176991500291e3c 5000001) =
    (false, true, true, false) := by decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第三十四条　在禁牧范围内放牧的，责令停止违法行为；拒不改正的，可按每只（头）牲畜处以五十元以上一百五十元以下罚款；致使植被受到破坏的，责令限期恢复植被，造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上一百五十元以下罚款」
-/
def fine_2c90e5ba6888252401689754b7910160 := inBand 5000 15000
theorem rule_2c90e5ba6888252401689754b7910160 (fen : Nat) :
    fine_2c90e5ba6888252401689754b7910160 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 10000 :=
  offset_iff 5000 15000 fen (by decide)
example : (fine_2c90e5ba6888252401689754b7910160 4999, fine_2c90e5ba6888252401689754b7910160 5000, fine_2c90e5ba6888252401689754b7910160 15000, fine_2c90e5ba6888252401689754b7910160 15001) =
    (false, true, true, false) := by decide

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文
第二十六条　违反本条例第十七条规定，不按规定参加杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物活动或者病媒生物密度超出国家规定标准的单位，由县级以上人民政府主管爱国卫生的行政部门责令其限期改正。逾期不改正的，给予警告，并可处以一百元以上二千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def fine_ff8081818c24df58018ca51c2a0552f1 := inBand 10000 200000
theorem rule_ff8081818c24df58018ca51c2a0552f1 (fen : Nat) :
    fine_ff8081818c24df58018ca51c2a0552f1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_ff8081818c24df58018ca51c2a0552f1 9999, fine_ff8081818c24df58018ca51c2a0552f1 10000, fine_ff8081818c24df58018ca51c2a0552f1 200000, fine_ff8081818c24df58018ca51c2a0552f1 200001) =
    (false, true, true, false) := by decide

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文
第三十四条　社会信用服务机构、行业协会（商会）和平台企业及其工作人员违反本条例规定，有下列行为之一的，由社会信用主管部门或者法律、法规规定的部门责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上三十万元以下罚款；对个人并处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违法归集信用信息；
（二）违法获取和出售信用信息；
（三）篡改、虚构、泄露信用信息。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818e750aac018ee63a29186972 := inBand 1000000 3000000
theorem rule_ff8081818e750aac018ee63a29186972 (fen : Nat) :
    fine_ff8081818e750aac018ee63a29186972 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818e750aac018ee63a29186972 999999, fine_ff8081818e750aac018ee63a29186972 1000000, fine_ff8081818e750aac018ee63a29186972 3000000, fine_ff8081818e750aac018ee63a29186972 3000001) =
    (false, true, true, false) := by decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文
第十二条　计划用水单位因建设、生产、经营等需要调整用水计划的，应当向水行政主管部门提出书面调整建议。水行政主管部门应当自收到计划用水单位的用水计划调整建议之日起十个工作日内予以书面答复，决定是否批准调整，并将相关情况通知计划用水单位。
有下列情形之一的，不予增加用水计划：
（一）单位内部管网泄漏尚未修复；
（二）单位产品用水量、重复利用率等未达到规定的行业标准；
（三）其他严重浪费水行为尚未改正。
期限余量 · 「自收到计划用水单位的用水计划调整建议之日起十个工作日内」
-/
def left_ff8081819150458d01916919262f31ac := remaining .workday 10
theorem rule_ff8081819150458d01916919262f31ac (used : Nat) :
    (∃ r : Int, left_ff8081819150458d01916919262f31ac .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819150458d01916919262f31ac .workday 9, left_ff8081819150458d01916919262f31ac .workday 10, left_ff8081819150458d01916919262f31ac .workday 11, left_ff8081819150458d01916919262f31ac .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文
第二十条　违反本规定第十条规定，涉及森林防火的，由县级以上人民政府林业和草原主管部门责令停止违法行为，给予警告，对个人并处一千元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款。涉及草原防火的，由县级以上人民政府林业和草原主管部门责令停止违法行为，采取防火措施，对个人处二百元以上二千元以下罚款，对有关责任单位处二千元以上二万元以下罚款。故意或者过失引发森林、草原火灾，构成犯罪的，依法追究刑事责任。引发森林火灾，尚不构成犯罪的，除依照上述条款及相关法律法规的规定追究法律责任外，县级以上人民政府林业和草原主管部门可以责令责任人补种树木。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b288414018b45c9444a18ad := inBand 1000000 5000000
theorem rule_ff8081818b288414018b45c9444a18ad (fen : Nat) :
    fine_ff8081818b288414018b45c9444a18ad fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b288414018b45c9444a18ad 999999, fine_ff8081818b288414018b45c9444a18ad 1000000, fine_ff8081818b288414018b45c9444a18ad 5000000, fine_ff8081818b288414018b45c9444a18ad 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
