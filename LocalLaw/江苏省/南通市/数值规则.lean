import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文
第十三条　有关部门应当深化商事制度改革，简化市场主体登记办理流程，压缩办理时间，实行市场主体登记、公章刻制、银行开户、涉税业务办理、社保登记、住房公积金缴存登记等一网通办、一窗通取。除依法需要实质审查、前置许可或者涉及金融许可外，开办手续应当在二个工作日内办结。
实施住所（经营场所）登记申报承诺制改革和一照多址、一址多照改革，推行住所（经营场所）在线核验。
期限余量 · 「二个工作日内」
-/
def left_ff8081818c24e05b018ca42a4cab6d88 := remaining .workday 2
theorem rule_ff8081818c24e05b018ca42a4cab6d88 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca42a4cab6d88 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081818c24e05b018ca42a4cab6d88 .workday 1, left_ff8081818c24e05b018ca42a4cab6d88 .workday 2, left_ff8081818c24e05b018ca42a4cab6d88 .workday 3, left_ff8081818c24e05b018ca42a4cab6d88 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第四十条　市物业管理主管部门应当会同市市场监督管理部门推行前期物业服务合同和物业服务合同示范文本。
物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报县级物业管理主管部门、街道办事处（镇人民政府）备案。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff808181857bc62f0185850e05c411a9 := remaining .day 30
theorem rule_ff808181857bc62f0185850e05c411a9 (used : Nat) :
    (∃ r : Int, left_ff808181857bc62f0185850e05c411a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181857bc62f0185850e05c411a9 .day 29, left_ff808181857bc62f0185850e05c411a9 .day 30, left_ff808181857bc62f0185850e05c411a9 .day 31, left_ff808181857bc62f0185850e05c411a9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第三十条　养老服务收费应当按照国家和省、市价格管理的有关规定执行。养老服务收费项目、标准、依据等信息应当在养老机构服务场所、门户网站等显著位置公示，并向负责监管的民政部门报送。收费标准应当保持相对稳定，调价周期不得少于一年，并于调整前六十日告知收住老年人或者其代理人。
养老机构采用预收费方式的，应当有服务协议约定，且预先收取的服务费金额不得超过六个月的服务费。预收费的使用情况，应当每季度告知收住老年人或者其代理人。服务关系终止后，养老机构应当在十日内退还预收费的余额。
养老机构不得利用格式条款设定不合理的退费限制、排除或者限制老年人权利、加重老年人责任、减轻或者免除养老机构责任；不得以还本付息、给付回报或者约定回购等方式诱导社会公众购买养老服务产品、养老公寓、预售卡、优惠卡或者投资养老服务项目。
期限余量 · 「十日内」
-/
def left_ff808181927f093101941ac217b1670c := remaining .day 10
theorem rule_ff808181927f093101941ac217b1670c (used : Nat) :
    (∃ r : Int, left_ff808181927f093101941ac217b1670c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f093101941ac217b1670c .day 9, left_ff808181927f093101941ac217b1670c .day 10, left_ff808181927f093101941ac217b1670c .day 11, left_ff808181927f093101941ac217b1670c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第五十三条　地方性法规报经批准后，由市人民代表大会常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的法规文本。地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，应当发布公告予以公布。
地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《南通市人民代表大会常务委员会公报》、南通人大网上刊载，并自法规批准之日起十个工作日内将文本在《南通日报》上刊载。在《南通市人民代表大会常务委员会公报》上刊载的文本为标准文本。
期限余量 · 「自法规批准之日起十个工作日内」
-/
def left_ff8081818f19d3bc018f61cd4ff55de5 := remaining .workday 10
theorem rule_ff8081818f19d3bc018f61cd4ff55de5 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f61cd4ff55de5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818f19d3bc018f61cd4ff55de5 .workday 9, left_ff8081818f19d3bc018f61cd4ff55de5 .workday 10, left_ff8081818f19d3bc018f61cd4ff55de5 .workday 11, left_ff8081818f19d3bc018f61cd4ff55de5 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第四十三条　违反本条例第三十四条规定，涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准文件的，由城市管理部门给予警告，处五千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181a1440bbc01a19a21adc37ccb := inBand 500000 2000000
theorem rule_ff808181a1440bbc01a19a21adc37ccb (fen : Nat) :
    fine_ff808181a1440bbc01a19a21adc37ccb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1440bbc01a19a21adc37ccb 499999, fine_ff808181a1440bbc01a19a21adc37ccb 500000, fine_ff808181a1440bbc01a19a21adc37ccb 2000000, fine_ff808181a1440bbc01a19a21adc37ccb 2000001) =
    (false, true, true, false) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第二十五条　房屋使用安全责任人违反本条例第十一条第一款规定，未依法取得许可擅自施工或者超出许可范围施工的，由住房和城乡建设部门责令改正；拒不改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181857bbb7601858512fb281211 := inBand 1000000 10000000
theorem rule_ff808181857bbb7601858512fb281211 (fen : Nat) :
    fine_ff808181857bbb7601858512fb281211 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181857bbb7601858512fb281211 999999, fine_ff808181857bbb7601858512fb281211 1000000, fine_ff808181857bbb7601858512fb281211 10000000, fine_ff808181857bbb7601858512fb281211 10000001) =
    (false, true, true, false) := by decide

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文
第三十八条　违反本条例第二十一条第五项规定，在公共场所散发商业广告、传单影响环境卫生的，由城市管理部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817e9b236f017f00496b4b1789 := inBand 5000 20000
theorem rule_ff8081817e9b236f017f00496b4b1789 (fen : Nat) :
    fine_ff8081817e9b236f017f00496b4b1789 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817e9b236f017f00496b4b1789 4999, fine_ff8081817e9b236f017f00496b4b1789 5000, fine_ff8081817e9b236f017f00496b4b1789 20000, fine_ff8081817e9b236f017f00496b4b1789 20001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第三十四条　公共停车场、经营性专用停车场的经营管理者应当自停车场投入使用之日起十五日内，持下列资料向县（市、区）城市管理部门备案：
（一）营业执照；
（二）合法使用场所的材料；
（三）停车场设计方案、平面示意图；
（四）停车泊位类型、数量、设施设备清单；
（五）停车服务、安全等管理制度，管理运行方案；
（六）停车信息系统设置说明；
（七）法律、法规规定的其他资料。
前款规定的备案事项发生变更的，经营管理者应当自变更之日起十日内向原备案机关变更备案信息。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_ff808181842c261c01843621d10e1acd := remaining .day 15
theorem rule_ff808181842c261c01843621d10e1acd (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01843621d10e1acd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c01843621d10e1acd .day 14, left_ff808181842c261c01843621d10e1acd .day 15, left_ff808181842c261c01843621d10e1acd .day 16, left_ff808181842c261c01843621d10e1acd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文
第二十九条　违反本条例第十条第三款规定，擅自移动、损毁、掩盖界桩、标识牌的，由水行政主管部门责令停止违法行为、恢复原状，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819b697220019b734c7d7d0926 := inBand 20000 200000
theorem rule_ff8081819b697220019b734c7d7d0926 (fen : Nat) :
    fine_ff8081819b697220019b734c7d7d0926 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819b697220019b734c7d7d0926 19999, fine_ff8081819b697220019b734c7d7d0926 20000, fine_ff8081819b697220019b734c7d7d0926 200000, fine_ff8081819b697220019b734c7d7d0926 200001) =
    (false, true, true, false) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第三十八条　违反本条例第二十一条第一款的规定，人员密集场所在使用或者营业期间进行明火作业的，由消防救援部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819b697220019b7346b0ef08ae := inBand 500000 2000000
theorem rule_ff8081819b697220019b7346b0ef08ae (fen : Nat) :
    fine_ff8081819b697220019b7346b0ef08ae fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819b697220019b7346b0ef08ae 499999, fine_ff8081819b697220019b7346b0ef08ae 500000, fine_ff8081819b697220019b7346b0ef08ae 2000000, fine_ff8081819b697220019b7346b0ef08ae 2000001) =
    (false, true, true, false) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第三十九条　违反本条例第十六条规定，在风景区内建设禁止建设的建筑物和设施的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def fine_ff8081818180a12d018193897dac1e02 := inBand 50000000 100000000
theorem rule_ff8081818180a12d018193897dac1e02 (fen : Nat) :
    fine_ff8081818180a12d018193897dac1e02 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081818180a12d018193897dac1e02 49999999, fine_ff8081818180a12d018193897dac1e02 50000000, fine_ff8081818180a12d018193897dac1e02 100000000, fine_ff8081818180a12d018193897dac1e02 100000001) =
    (false, true, true, false) := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第十七条　违反本条例第十三条的规定，宾馆、饭店以及歌舞娱乐场所对在其市容环境卫生责任区内违法燃放烟花爆竹的行为未劝阻、报告的，由公安部门处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54a6401a08410f08905bc := inBand 10000 50000
theorem rule_ff8081819ff54a6401a08410f08905bc (fen : Nat) :
    fine_ff8081819ff54a6401a08410f08905bc fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a08410f08905bc 9999, fine_ff8081819ff54a6401a08410f08905bc 10000, fine_ff8081819ff54a6401a08410f08905bc 50000, fine_ff8081819ff54a6401a08410f08905bc 50001) =
    (false, true, true, false) := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第八条　生态环境损害调查应当自程序启动之日起六十日内完成；情况复杂的，经单位负责人批准，可以延长三十日。
鉴定评估、专家咨询期间不计入调查期限。
因生态环境损害赔偿案件办理需要，经行政处罚案件办理机关负责人批准，相关行政处罚案件调查可以中止。
期限余量 · 「自程序启动之日起六十日内」
-/
def left_ff8081819ff54ab801a084109b2e20d4 := remaining .day 60
theorem rule_ff8081819ff54ab801a084109b2e20d4 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a084109b2e20d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54ab801a084109b2e20d4 .day 59, left_ff8081819ff54ab801a084109b2e20d4 .day 60, left_ff8081819ff54ab801a084109b2e20d4 .day 61, left_ff8081819ff54ab801a084109b2e20d4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文
第十六条　违反本条例第九条规定的，由生态环境主管部门责令改正，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a0841013fa05ac := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0841013fa05ac (fen : Nat) :
    fine_ff8081819ff54a6401a0841013fa05ac fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0841013fa05ac 49999, fine_ff8081819ff54a6401a0841013fa05ac 50000, fine_ff8081819ff54a6401a0841013fa05ac 200000, fine_ff8081819ff54a6401a0841013fa05ac 200001) =
    (false, true, true, false) := by decide

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文
第五十条　专业市场开办方违反本条例第三十六条第一款第一项、第二项规定，有下列情形之一的，由市场监督管理（知识产权）部门责令改正；拒不改正的，处二千元以上一万元以下罚款：
（一）未制定知识产权保护管理制度；
（二）未与场内经营者通过签订协议等方式明确知识产权保护权利和义务；
（三）未建立日常巡查制度；
（四）发现知识产权侵权行为，未要求经营者停止侵权；
（五）发现知识产权侵权行为，未立即报告负有知识产权管理职责的部门。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181927f093101941abd99d466fa := inBand 200000 1000000
theorem rule_ff808181927f093101941abd99d466fa (fen : Nat) :
    fine_ff808181927f093101941abd99d466fa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181927f093101941abd99d466fa 199999, fine_ff808181927f093101941abd99d466fa 200000, fine_ff808181927f093101941abd99d466fa 1000000, fine_ff808181927f093101941abd99d466fa 1000001) =
    (false, true, true, false) := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第十六条　违反本条例第九条规定，入网餐饮服务提供者未使用封签或者具备封签功能的食品包装物对配送的食品予以封口的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808181927f0e7b01941ac6588463f8 := inBand 20000 50000
theorem rule_ff808181927f0e7b01941ac6588463f8 (fen : Nat) :
    fine_ff808181927f0e7b01941ac6588463f8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181927f0e7b01941ac6588463f8 19999, fine_ff808181927f0e7b01941ac6588463f8 20000, fine_ff808181927f0e7b01941ac6588463f8 50000, fine_ff808181927f0e7b01941ac6588463f8 50001) =
    (false, true, true, false) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第五十三条　违反本条例规定，轨道交通经营单位有下列行为之一的，由交通运输主管部门责令改正，处五千元以上三万元以下的罚款：
（一）违反第三十条第一款第二项规定，未按照规定对轨道交通运营设施设备进行定期检查、检测评估和及时养护维修、更新改造；
（二）违反第三十八条第二款规定，未按照规定及时向市交通运输主管部门报告运营信息；
（三）违反第四十二条第一款规定，未建立风险数据库和隐患排查手册。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081817e008c43017e0a99320c272a := inBand 500000 3000000
theorem rule_ff8081817e008c43017e0a99320c272a (fen : Nat) :
    fine_ff8081817e008c43017e0a99320c272a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817e008c43017e0a99320c272a 499999, fine_ff8081817e008c43017e0a99320c272a 500000, fine_ff8081817e008c43017e0a99320c272a 3000000, fine_ff8081817e008c43017e0a99320c272a 3000001) =
    (false, true, true, false) := by decide

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文
第二十三条　违反本条例第十二条第二款规定，擅自进入军山南麓生态保育区的，由森林公园管理机构责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818180929401819398fbe90cf8 := inBand 10000 50000
theorem rule_ff8081818180929401819398fbe90cf8 (fen : Nat) :
    fine_ff8081818180929401819398fbe90cf8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818180929401819398fbe90cf8 9999, fine_ff8081818180929401819398fbe90cf8 10000, fine_ff8081818180929401819398fbe90cf8 50000, fine_ff8081818180929401819398fbe90cf8 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
