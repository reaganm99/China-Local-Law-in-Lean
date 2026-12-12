import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文
第三十条　违反本条例第十三条第三项规定，在遗址保护范围内种植危害遗址安全的深根系植物的，由市文物行政部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819b697220019b9cd4105938bf := inBand 20000 200000
theorem rule_ff8081819b697220019b9cd4105938bf (fen : Nat) :
    fine_ff8081819b697220019b9cd4105938bf fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819b697220019b9cd4105938bf 19999, fine_ff8081819b697220019b9cd4105938bf 20000, fine_ff8081819b697220019b9cd4105938bf 200000, fine_ff8081819b697220019b9cd4105938bf 200001) =
    (false, true, true, false) := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文
第三十三条　学生人身伤害事故处理完毕后，学校应当在十五日内将事故处理结果书面报告所在地的教育行政部门。重大伤害事故处理结果由教育行政部门书面报告同级人民政府。
期限余量 · 「十五日内」
-/
def left_ff8081817e9b1ec8017ed8ee518d64e2 := remaining .day 15
theorem rule_ff8081817e9b1ec8017ed8ee518d64e2 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017ed8ee518d64e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817e9b1ec8017ed8ee518d64e2 .day 14, left_ff8081817e9b1ec8017ed8ee518d64e2 .day 15, left_ff8081817e9b1ec8017ed8ee518d64e2 .day 16, left_ff8081817e9b1ec8017ed8ee518d64e2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文
第七条　用人单位应当按规定为其招用的全部职工办理基本养老保险参保手续。用人单位新招用职工的，应当自招用之日起三十日内为其办理基本养老保险参保手续。
期限余量 · 「自招用之日起三十日内」
-/
def left_ff8081817e9b2546017ed8b6b9007ec9 := remaining .day 30
theorem rule_ff8081817e9b2546017ed8b6b9007ec9 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017ed8b6b9007ec9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e9b2546017ed8b6b9007ec9 .day 29, left_ff8081817e9b2546017ed8b6b9007ec9 .day 30, left_ff8081817e9b2546017ed8b6b9007ec9 .day 31, left_ff8081817e9b2546017ed8b6b9007ec9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第十七条　住房租赁企业应当自领取营业执照之日起三十日内，向县（市）、区住房租赁主管部门报送开业信息。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff8081819ff54ab801a0809a43311243 := remaining .day 30
theorem rule_ff8081819ff54ab801a0809a43311243 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0809a43311243 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a0809a43311243 .day 29, left_ff8081819ff54ab801a0809a43311243 .day 30, left_ff8081819ff54ab801a0809a43311243 .day 31, left_ff8081819ff54ab801a0809a43311243 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第二十条　停车场向社会提供停车服务并收取费用的，经营者应当自领取营业执照之日起十五日内向所在地的区城市管理行政主管部门备案。
办理备案需提供营业执照、经营地址及停车位类型、数量、停车场的平面示意图和方位图等材料。停车场经营者对其提供材料的真实性、完整性负责。
备案材料齐全且符合法定形式的，区城市管理行政主管部门应当予以备案；备案材料不齐全或者不符合法定形式的，应当一次性告知需要补正的材料。
备案内容发生变更的，停车场经营者应当自变更之日起三十日内向所在地的区城市管理行政主管部门备案。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5b96c128b4c016dd7a868af48b1 := remaining .day 30
theorem rule_2c90e5b96c128b4c016dd7a868af48b1 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016dd7a868af48b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016dd7a868af48b1 .day 29, left_2c90e5b96c128b4c016dd7a868af48b1 .day 30, left_2c90e5b96c128b4c016dd7a868af48b1 .day 31, left_2c90e5b96c128b4c016dd7a868af48b1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文
第十一条　市、区卫生健康行政主管部门对禁止吸烟的公共场所的所在单位违反本条例第七条规定，造成该公共场所多次发生吸烟行为的，予以警告、责令限期改正；对逾期不改正的，处以一千元以上三千元以下罚款。
对违反本条例规定在禁止区域吸烟的，由市、区卫生健康行政主管部门责令立即改正，可以处五十元罚款；拒不改正的，处二百元罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181927f0931019309500ce003fa := inBand 100000 300000
theorem rule_ff808181927f0931019309500ce003fa (fen : Nat) :
    fine_ff808181927f0931019309500ce003fa fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f0931019309500ce003fa 99999, fine_ff808181927f0931019309500ce003fa 100000, fine_ff808181927f0931019309500ce003fa 300000, fine_ff808181927f0931019309500ce003fa 300001) =
    (false, true, true, false) := by decide

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文
第三十四条　违反本条例规定，有下列行为之一的，由乡（镇）人民政府或市、县（市、区）农业行政管理部门责令限期纠正，追还被侵占或挪用的资金，对有关责任人员给予通报批评，可以并处一百元以上一千元以下罚款；造成损失的，责令其赔偿损失；对多次违反拒不纠正的，可建议免去或撤销其职务；构成犯罪的，依法追究刑事责任：
（一）擅自决定借出款项或擅自核销欠款的；
（二）擅自决定变卖或报废处理固定资产的；
（三）违反财务开支审批制度擅自批准财务支出的；
（四）不如实提供财务账目及有关资料的；
（五）非法占有集体资产的；
（六）涂改、伪造、毁灭账簿、凭证的；
（七）擅自销毁财务档案的；
（八）打击报复财会人员的；
（九）挪用、克扣救灾防灾、抚恤救济等专项资金和物资的；
（十）拒绝、阻挠依法进行的财务监督、检查或拒不纠正违纪行为的。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612838d9737856 := inBand 10000 100000
theorem rule_4028abcc6127779301612838d9737856 (fen : Nat) :
    fine_4028abcc6127779301612838d9737856 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc6127779301612838d9737856 9999, fine_4028abcc6127779301612838d9737856 10000, fine_4028abcc6127779301612838d9737856 100000, fine_4028abcc6127779301612838d9737856 100001) =
    (false, true, true, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第十三条　用人单位应当自用工之日起三十日内为其职工向社会保险经办机构申请办理社会保险登记，依法按时足额缴纳社会保险费，并按月将缴纳社会保险费的明细情况告知本人。
期限余量 · 「自用工之日起三十日内」
-/
def left_4028abcc61277793016127d80d381704 := remaining .day 30
theorem rule_4028abcc61277793016127d80d381704 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d80d381704 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d80d381704 .day 29, left_4028abcc61277793016127d80d381704 .day 30, left_4028abcc61277793016127d80d381704 .day 31, left_4028abcc61277793016127d80d381704 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第三十条　在古树名木保护范围外施工的建设工程，养护责任人认为施工可能影响古树名木正常生长的，应当及时向区县（市）古树名木主管部门报告。
区县（市）古树名木主管部门应当自接到报告之日起五个工作日内进行现场调查和评估，出具施工保护意见。必要时应当组织相关专家进行论证。
建设单位应当按照施工保护意见进行施工，接受古树名木主管部门的监督检查。
期限余量 · 「自接到报告之日起五个工作日内」
-/
def left_ff8081817d4c417e017d5065a76f0a87 := remaining .workday 5
theorem rule_ff8081817d4c417e017d5065a76f0a87 (used : Nat) :
    (∃ r : Int, left_ff8081817d4c417e017d5065a76f0a87 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817d4c417e017d5065a76f0a87 .workday 4, left_ff8081817d4c417e017d5065a76f0a87 .workday 5, left_ff8081817d4c417e017d5065a76f0a87 .workday 6, left_ff8081817d4c417e017d5065a76f0a87 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十四条　城乡规划主管部门应当自受理申请之日起三十日内审查完毕。对符合条件的，核发建设工程规划许可证；对不符合条件的，不予核发建设工程规划许可证并书面说明理由。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_ff8081819ff54a6401a080aec13f75ad := remaining .day 30
theorem rule_ff8081819ff54a6401a080aec13f75ad (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a080aec13f75ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a080aec13f75ad .day 29, left_ff8081819ff54a6401a080aec13f75ad .day 30, left_ff8081819ff54a6401a080aec13f75ad .day 31, left_ff8081819ff54a6401a080aec13f75ad .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第三十三条　城市公共供水新增用户或者因用水量增加等原因需要接入或者改装、复装、迁移供水设施的，应当向城市公共供水企业提出申请。城市公共供水企业自收到申请之日起十个工作日内予以答复。符合条件的，城市公共供水企业应当在工程竣工验收合格后及时通水。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff808081736bb19d01745717badc13e8 := remaining .workday 10
theorem rule_ff808081736bb19d01745717badc13e8 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01745717badc13e8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d01745717badc13e8 .workday 9, left_ff808081736bb19d01745717badc13e8 .workday 10, left_ff808081736bb19d01745717badc13e8 .workday 11, left_ff808081736bb19d01745717badc13e8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第五十二条　违反本条例第二十三条规定，未取得特许经营权擅自从事城市公共汽车客运的，由城市公共交通主管部门责令改正，没收违法所得，并处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808081752b7d430175f96baa762bbd := inBand 3000000 5000000
theorem rule_ff808081752b7d430175f96baa762bbd (fen : Nat) :
    fine_ff808081752b7d430175f96baa762bbd fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808081752b7d430175f96baa762bbd 2999999, fine_ff808081752b7d430175f96baa762bbd 3000000, fine_ff808081752b7d430175f96baa762bbd 5000000, fine_ff808081752b7d430175f96baa762bbd 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第二十一条　城市管理行政执法部门对捕捉到的弃养犬、被没收的犬以及无主犬交市动物园看管。
交市动物园看管的犬只，自收留之日起七日内可以被认领；对超过七日无人认领的犬只，由市动物园处理。
期限余量 · 「自收留之日起七日内」
-/
def left_ff8081817e9b236f017ed8b0dadb503c := remaining .day 7
theorem rule_ff8081817e9b236f017ed8b0dadb503c (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017ed8b0dadb503c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817e9b236f017ed8b0dadb503c .day 6, left_ff8081817e9b236f017ed8b0dadb503c .day 7, left_ff8081817e9b236f017ed8b0dadb503c .day 8, left_ff8081817e9b236f017ed8b0dadb503c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第四十一条　对砍伐、移植树木和临时占用绿地的申请，审批部门应当自收到申请之日起十五日内办理完毕。批准砍伐、移植树木和临时占用绿地的，发放许可证。
因抢险、救灾、突发事故等紧急情况需砍伐树木的，可以先行砍伐，同时报告市、县（市）、上街区城市园林绿化行政主管部门。险情消除后十日内，砍伐单位应当向市、县（市）、上街区城市园林绿化行政主管部门补办手续。
期限余量 · 「自收到申请之日起十五日内」
-/
def left_ff808181927f127601930955368c5fd9 := remaining .day 15
theorem rule_ff808181927f127601930955368c5fd9 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601930955368c5fd9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601930955368c5fd9 .day 14, left_ff808181927f127601930955368c5fd9 .day 15, left_ff808181927f127601930955368c5fd9 .day 16, left_ff808181927f127601930955368c5fd9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第五十一条　违反本条例第二十五条、第二十六条规定影响市容的，责令限期改正或者拆除。逾期未改正或者未拆除的，依法强制拆除，并可处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a080accc751ff6 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a080accc751ff6 (fen : Nat) :
    fine_ff8081819ff541ea01a080accc751ff6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a080accc751ff6 49999, fine_ff8081819ff541ea01a080accc751ff6 50000, fine_ff8081819ff541ea01a080accc751ff6 200000, fine_ff8081819ff541ea01a080accc751ff6 200001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第十八条　房地产转让成交后，双方当事人须持房屋权属证书、国有土地使用证、当事人身份证明、转让合同、契税完税凭证等有关材料到市或县（市）、上街区房地产市场行政主管部门办理转让手续。
对符合条件的，房地产市场行政主管部门应当自受理之日起二十个工作日内办理过户登记，核发房屋权属证书；对不符合条件的，应当即时书面通知申请人。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_4028abcc612777930161284d8b470c45 := remaining .workday 20
theorem rule_4028abcc612777930161284d8b470c45 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284d8b470c45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161284d8b470c45 .workday 19, left_4028abcc612777930161284d8b470c45 .workday 20, left_4028abcc612777930161284d8b470c45 .workday 21, left_4028abcc612777930161284d8b470c45 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第二十二条　买受人应当按照国家有关规定交纳房屋专项维修资金。买受人委托房地产开发企业代交的，房地产开发企业应当自收到房屋专项维修资金之日起三十日内，将代交的房屋专项维修资金存入房屋专项维修资金专户。
尚未售出的房屋的专项维修资金，由房地产开发企业在办理房屋所有权初始登记时代交。
期限余量 · 「自收到房屋专项维修资金之日起三十日内」
-/
def left_4028abcc61277793016127d902f117e6 := remaining .day 30
theorem rule_4028abcc61277793016127d902f117e6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d902f117e6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d902f117e6 .day 29, left_4028abcc61277793016127d902f117e6 .day 30, left_4028abcc61277793016127d902f117e6 .day 31, left_4028abcc61277793016127d902f117e6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文
第三十一条　市公安机关交通管理部门对经过勘验、检查现场的交通事故，应当根据事故成因以及当事人的行为对发生交通事故所起的作用，确定当事人的责任，并自勘查现场之日起十日内制作交通事故认定书，送达当事人。
期限余量 · 「自勘查现场之日起十日内」
-/
def left_ff8081817e9b1ec8017ed8c881971f2c := remaining .day 10
theorem rule_ff8081817e9b1ec8017ed8c881971f2c (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017ed8c881971f2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e9b1ec8017ed8c881971f2c .day 9, left_ff8081817e9b1ec8017ed8c881971f2c .day 10, left_ff8081817e9b1ec8017ed8c881971f2c .day 11, left_ff8081817e9b1ec8017ed8c881971f2c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文
第五十六条　违反本条例规定，有下列行为之一的，由城乡建设行政主管部门按照下列规定处罚：
（一）违反本条例第三十九条第一项、第二项、第五项规定的，责令限期改正，处五千元以上二万元以下罚款；逾期未改正的，责令停工整顿；违反第三项、第四项、第六项规定的，责令限期改正，处一万元以上十万元以下罚款；逾期未改正的，责令停工整治；
（二）违反本条例第四十五条规定的，责令限期改正，处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a080aba044758c := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a080aba044758c (fen : Nat) :
    fine_ff8081819ff54a6401a080aba044758c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a080aba044758c 999999, fine_ff8081819ff54a6401a080aba044758c 1000000, fine_ff8081819ff54a6401a080aba044758c 10000000, fine_ff8081819ff54a6401a080aba044758c 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第四十一条　乘客对客运出租汽车经营者及其驾驶员违反本条例的行为，可以自权利被侵犯之日起三十日内向客运出租汽车管理机构投诉，并提供车费发票、车辆号牌等有关证据。
被投诉的单位或个人，应当自接到调查通知之日起五日内到客运出租汽车管理机构答辩或接受调查。
客运出租汽车管理机构接到投诉后，应当自接受之日起十五日内处理完毕，情况复杂的可以在二个月内处理完毕，并将处理结果答复投诉人。
期限余量 · 「自接到调查通知之日起五日内」
-/
def left_ff808181927f0e7b0193094e14ee1fe7 := remaining .day 5
theorem rule_ff808181927f0e7b0193094e14ee1fe7 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193094e14ee1fe7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f0e7b0193094e14ee1fe7 .day 4, left_ff808181927f0e7b0193094e14ee1fe7 .day 5, left_ff808181927f0e7b0193094e14ee1fe7 .day 6, left_ff808181927f0e7b0193094e14ee1fe7 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文
第二十七条　违反本条例第八条第二款规定的，由登封市文物行政部门责令限期恢复原状或赔偿损失，并可处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808174bf92f10174c43e993f03ab := inBand 5000 20000
theorem rule_ff80808174bf92f10174c43e993f03ab (fen : Nat) :
    fine_ff80808174bf92f10174c43e993f03ab fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808174bf92f10174c43e993f03ab 4999, fine_ff80808174bf92f10174c43e993f03ab 5000, fine_ff80808174bf92f10174c43e993f03ab 20000, fine_ff80808174bf92f10174c43e993f03ab 20001) =
    (false, true, true, false) := by decide

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文
第三十八条　有下列危害滨河公园行为的，由市城市管理行政执法部门委托滨河公园管理机构责令改正，按下列规定处罚：
（一）擅自实施挖掘行为的，处以一千元以上二千元以下罚款；
（二）擅自占用公园用地的，处以每平方米一千元以上五千元以下罚款；
（三）损坏公园固定设施的，处以修复费用二倍的罚款；
（四）盗窃、擅自砍伐花木的，责令补种盗伐花木株数十倍的花木，处以花木价值三倍以上五倍以下罚款；
（五）破坏或者擅自拆除花坛、花带、绿篱、草坪的，处以每平方米五十元以上一百元以下罚款；
（六）机动车、架子车、三轮车、畜力车擅自在公园禁行区段通行，处以二十元以上二百元以下罚款；
（七）折采树枝、花果，在公园设施上乱贴、乱画、乱刻、乱挂及踏踩明示禁止入内的草坪，拒不改正的，处以五十元罚款；随地便溺，乱扔垃圾、瓜果皮核、烟蒂等废弃物的，处以一百元以上一千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a080ae062e75a5 := inBand 100000 200000
theorem rule_ff8081819ff54a6401a080ae062e75a5 (fen : Nat) :
    fine_ff8081819ff54a6401a080ae062e75a5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a080ae062e75a5 99999, fine_ff8081819ff54a6401a080ae062e75a5 100000, fine_ff8081819ff54a6401a080ae062e75a5 200000, fine_ff8081819ff54a6401a080ae062e75a5 200001) =
    (false, true, true, false) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文
第五十六条　对违反本条例规定的下列行为，由市、区城市管理行政执法机关或者其委托的机构按照管理权限责令限期改正，给予警告，并可按下列规定处以罚款：
（一）违反本条例第九条规定的，每平方米处以三十元以上一百元以下罚款，总额不得超过二万元；
（二）违反本条例第十九条第二、四、八项规定的，处以五百元以上二千元以下罚款；
（三）违反本条例第二十三条、第二十四条规定，妨碍桥涵正常使用的，处以三百元以上一千元以下罚款；危害桥涵安全的，处以五千元以上二万元以下罚款；
（四）违反本条例第二十六条第一、五项、第二十七条第三款、第三十条、第三十九条规定的，处以一千元以上一万元以下罚款；
（五）违反本条例第二十六条第四项规定的，处以五百元以上二千元以下罚款；
（六）违反本条例第三十八条、第四十条、第四十一条规定，影响城市防洪设施功能的，处以二千元以上一万元以下罚款；
（七）违反本条例第四十四条、第四十五条规定的，处以三百元以上一千元以下罚款；
（八）违反本条例第十一条第一款、第十五条第二款、第十七条规定，未经批准擅自占用或者掘动道路的，责令向市政工程设施管理机构补缴道路占用费或者掘动修复费，并处以二万元以下罚款；
（九）履带式、铁轮式车辆和超过道路限定荷载的机动车未经同意在铺装路面上行驶的，责令改正，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a080ac8cae1ff5 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a080ac8cae1ff5 (fen : Nat) :
    fine_ff8081819ff541ea01a080ac8cae1ff5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a080ac8cae1ff5 99999, fine_ff8081819ff541ea01a080ac8cae1ff5 100000, fine_ff8081819ff541ea01a080ac8cae1ff5 1000000, fine_ff8081819ff541ea01a080ac8cae1ff5 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第三十九条　违反本条例第八条规定，以不合理条件限制、排斥潜在投标人或者投标人的，由城乡建设行政主管部门责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e9b1ec8017ed8dc41162d8e := inBand 1000000 5000000
theorem rule_ff8081817e9b1ec8017ed8dc41162d8e (fen : Nat) :
    fine_ff8081817e9b1ec8017ed8dc41162d8e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e9b1ec8017ed8dc41162d8e 999999, fine_ff8081817e9b1ec8017ed8dc41162d8e 1000000, fine_ff8081817e9b1ec8017ed8dc41162d8e 5000000, fine_ff8081817e9b1ec8017ed8dc41162d8e 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第十五条　建筑起重机械、整体提升脚手架、模板等自升式架设设施和盾构机械使用前，施工企业应当按照规定进行验收，并自验收合格之日起三十日内，向建设行政主管部门或者其他有关部门登记。登记标志应当置于该设备的显著位置。
期限余量 · 「自验收合格之日起三十日内」
-/
def left_ff8081819ff54a6401a080ac0446758d := remaining .day 30
theorem rule_ff8081819ff54a6401a080ac0446758d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a080ac0446758d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a080ac0446758d .day 29, left_ff8081819ff54a6401a080ac0446758d .day 30, left_ff8081819ff54a6401a080ac0446758d .day 31, left_ff8081819ff54a6401a080ac0446758d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第二十条　市、县（市、区）城市管理行政主管部门应当按照有关规定对户外广告设置人提交的申请材料进行审查。
申请材料不齐全或者不符合法定形式的，城市管理行政主管部门应当当场或者在五个工作日内一次性告知申请人需要补正的全部材料，逾期不告知的，自收到申请材料之日起即为受理申请。
材料齐全的，城市管理行政主管部门应当依法出具受理通知书，并于七个工作日内做出许可决定；申请临时性户外广告的，城市管理行政主管部门应当自受理之日起三个工作日内做出许可决定。准予许可的，颁发户外广告设置许可证；不予许可的，书面说明理由。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_4028abcc61277793016128283edf6b13 := remaining .workday 3
theorem rule_4028abcc61277793016128283edf6b13 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128283edf6b13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016128283edf6b13 .workday 2, left_4028abcc61277793016128283edf6b13 .workday 3, left_4028abcc61277793016128283edf6b13 .workday 4, left_4028abcc61277793016128283edf6b13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第二十六条　经鉴定属于危险房屋的，县（市）、区房屋使用安全管理部门应当自收到鉴定报告之日起三日内向房屋使用安全责任人发出危险房屋治理通知书，提出对危险房屋的处理意见和治理期限。危险房屋危及公共安全的，应当及时报告县（市）、区人民政府。
期限余量 · 「自收到鉴定报告之日起三日内」
-/
def left_ff808181857bbb760185815157280ade := remaining .day 3
theorem rule_ff808181857bbb760185815157280ade (used : Nat) :
    (∃ r : Int, left_ff808181857bbb760185815157280ade .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181857bbb760185815157280ade .day 2, left_ff808181857bbb760185815157280ade .day 3, left_ff808181857bbb760185815157280ade .day 4, left_ff808181857bbb760185815157280ade .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文
第二十三条　被督导单位对督导结果有异议的，可以在收到督导结果通知书之日起十五日内，向下达督导结果通知书的教育督导机构申请复查。教育督导机构应当在收到复查申请后三十日内做出复查决定。对教育督导机构复查决定仍有异议的，可向其上一级教育督导机构或本级人民政府申诉。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127d8f13917d6 := remaining .day 30
theorem rule_4028abcc61277793016127d8f13917d6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d8f13917d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d8f13917d6 .day 29, left_4028abcc61277793016127d8f13917d6 .day 30, left_4028abcc61277793016127d8f13917d6 .day 31, left_4028abcc61277793016127d8f13917d6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第八条　申请从事机动车维修业务的单位和个人，应当持有关证明材料向市或者县（市）、上街区机动车维修管理机构提出申请。机动车维修管理机构应当自受理申请之日起十五日内完成审核、勘验，对符合规定条件的，予以许可，发给相应类别机动车维修经营许可证明；对不符合条件的，不予许可，并书面说明理由。
机动车维修经营者设立分支机构或者以连锁经营形式从事机动车维修业务的，应当按前款规定办理经营许可手续。
外商在本市投资从事机动车维修业务的，按国家有关规定办理。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_4028abcc61277793016127d8f5cb17da := remaining .day 15
theorem rule_4028abcc61277793016127d8f5cb17da (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d8f5cb17da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d8f5cb17da .day 14, left_4028abcc61277793016127d8f5cb17da .day 15, left_4028abcc61277793016127d8f5cb17da .day 16, left_4028abcc61277793016127d8f5cb17da .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文
第二十九条　有下列行为之一的，由民政部门处以一千元以上二千元以下罚款：
（一）为应当火葬而进行土葬的行为出具假证明或者涂改、伪造证明的；
（二）为应当火葬而进行土葬的行为提供车辆、土地等便利条件的；
（三）医院、殡仪馆、殡仪服务站擅自允许或者因管理不善造成遗体被运走土葬的。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819a7c97b2019a81af99581696 := inBand 100000 200000
theorem rule_ff8081819a7c97b2019a81af99581696 (fen : Nat) :
    fine_ff8081819a7c97b2019a81af99581696 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819a7c97b2019a81af99581696 99999, fine_ff8081819a7c97b2019a81af99581696 100000, fine_ff8081819a7c97b2019a81af99581696 200000, fine_ff8081819a7c97b2019a81af99581696 200001) =
    (false, true, true, false) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文
第二十九条　违反本条例第十六条第二款规定的，由城乡建设主管部门、消防救援机构按照各自职权责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
违反本条例第二十一条第二款规定，有关场所住宿部分的外窗、阳台设置无法从内部开启的金属栅栏，或者阻碍人员逃生的招牌、广告牌等障碍物的，由消防救援机构责令停产停业，处五千元以上五万元以下罚款。
违反本条例第二十三条第一款规定的，由消防救援机构责令限期改正；逾期不改正的，对单位处二千元以上五千元以下罚款，对其直接负责的主管人员和其他直接责任人员依法给予处分或者给予警告处罚；构成犯罪的，依法追究刑事责任。
违反本条例第二十五条第三款规定的，由消防救援机构对单位处三千元以上三万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818ba420dc018bb1a958a149a5 := inBand 300000 3000000
theorem rule_ff8081818ba420dc018bb1a958a149a5 (fen : Nat) :
    fine_ff8081818ba420dc018bb1a958a149a5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818ba420dc018bb1a958a149a5 299999, fine_ff8081818ba420dc018bb1a958a149a5 300000, fine_ff8081818ba420dc018bb1a958a149a5 3000000, fine_ff8081818ba420dc018bb1a958a149a5 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文
第十五条　涉案物品价格鉴证人员，遇有下列情形之一的，应当自行回避，委托单位也有权申请其回避：
（一）是本案当事人或者当事人、案件代理人的近亲属；
（二）与本案有利害关系；
（三）与本案当事人有其他关系，可能影响对涉案物品价格公正鉴证的。
涉案物品价格鉴证人员的回避，由价格鉴证机构负责人决定；价格鉴证机构负责人的回避，由其主管部门决定。回避申请被驳回的，委托单位可以自收到通知之日起二个工作日内申请复议一次；涉案物品鉴证机构应当自收到复议申请之日起二个工作日内做出复议决定。
期限余量 · 「自收到复议申请之日起二个工作日内」
-/
def left_4028abcc61277793016127e073cd1f5e := remaining .workday 2
theorem rule_4028abcc61277793016127e073cd1f5e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e073cd1f5e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_4028abcc61277793016127e073cd1f5e .workday 1, left_4028abcc61277793016127e073cd1f5e .workday 2, left_4028abcc61277793016127e073cd1f5e .workday 3, left_4028abcc61277793016127e073cd1f5e .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第四十条　违反本条例第十六条第三款规定，擅自命名、挂牌湿地公园的，由市、县（市、区）湿地保护管理部门责令改正，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a080ad7a1f1fff := inBand 500000 2000000
theorem rule_ff8081819ff541ea01a080ad7a1f1fff (fen : Nat) :
    fine_ff8081819ff541ea01a080ad7a1f1fff fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a080ad7a1f1fff 499999, fine_ff8081819ff541ea01a080ad7a1f1fff 500000, fine_ff8081819ff541ea01a080ad7a1f1fff 2000000, fine_ff8081819ff541ea01a080ad7a1f1fff 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第三十一条　用户有权就燃气经营的收费和服务向燃气行政主管部门及其他有关部门投诉；燃气行政主管部门及其他有关部门应当自接到投诉之日起十五日内予以答复。
期限余量 · 「自接到投诉之日起十五日内」
-/
def left_ff808181927f0e7b0193095199f12019 := remaining .day 15
theorem rule_ff808181927f0e7b0193095199f12019 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193095199f12019 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193095199f12019 .day 14, left_ff808181927f0e7b0193095199f12019 .day 15, left_ff808181927f0e7b0193095199f12019 .day 16, left_ff808181927f0e7b0193095199f12019 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第三十二条　新建物业交付使用前，建设单位和物业服务人应当在区县（市）物业管理主管部门和街道办事处、乡镇人民政府的指导、监督下，按照有关规定和前期物业服务合同的约定，对物业服务区域内共有部分、共用设施设备进行查验，形成查验记录，公开查验结果。
物业服务人应当自物业交接之日起三十日内，将承接查验相关资料报送至区县（市）物业管理主管部门和街道办事处、乡镇人民政府。
期限余量 · 「自物业交接之日起三十日内」
-/
def left_ff8081817bf35874017c179318343d1d := remaining .day 30
theorem rule_ff8081817bf35874017c179318343d1d (used : Nat) :
    (∃ r : Int, left_ff8081817bf35874017c179318343d1d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817bf35874017c179318343d1d .day 29, left_ff8081817bf35874017c179318343d1d .day 30, left_ff8081817bf35874017c179318343d1d .day 31, left_ff8081817bf35874017c179318343d1d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文
第三十七条　违反本条例规定，有第二十七条第三项行为的，由市、县（市）、区林业行政主管部门责令限期拆除，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a080ad234f759b := inBand 300000 1000000
theorem rule_ff8081819ff54a6401a080ad234f759b (fen : Nat) :
    fine_ff8081819ff54a6401a080ad234f759b fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a080ad234f759b 299999, fine_ff8081819ff54a6401a080ad234f759b 300000, fine_ff8081819ff54a6401a080ad234f759b 1000000, fine_ff8081819ff54a6401a080ad234f759b 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文
第二十九条　采矿权人临时停业可能超过六个月的，应当自停业之日起三十日内到当地矿产资源主管部门办理备案手续。
期限余量 · 「自停业之日起三十日内」
-/
def left_ff80808174bf92f10174c38ea10702a9 := remaining .day 30
theorem rule_ff80808174bf92f10174c38ea10702a9 (used : Nat) :
    (∃ r : Int, left_ff80808174bf92f10174c38ea10702a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808174bf92f10174c38ea10702a9 .day 29, left_ff80808174bf92f10174c38ea10702a9 .day 30, left_ff80808174bf92f10174c38ea10702a9 .day 31, left_ff80808174bf92f10174c38ea10702a9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第三十四条　冒用急救医疗中心（站）名称或者"120"急救标志的，由市、县（市）、上街区卫生行政部门责令改正，处以三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec0ed45f017a5 := inBand 3000000 5000000
theorem rule_ff8080816eb1afb8016ec0ed45f017a5 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0ed45f017a5 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0ed45f017a5 2999999, fine_ff8080816eb1afb8016ec0ed45f017a5 3000000, fine_ff8080816eb1afb8016ec0ed45f017a5 5000000, fine_ff8080816eb1afb8016ec0ed45f017a5 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文
第四十三条　擅自安装、移动、拆换自建供水设施的注册计量设施的，由市、县（市、区）水行政主管部门责令限期改正，补缴水资源费，并处以一万元以上三万元以下罚款。
损坏自建供水设施的注册计量设施的，应当给予赔偿。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808174bf97d20174c386b6dd0222 := inBand 1000000 3000000
theorem rule_ff80808174bf97d20174c386b6dd0222 (fen : Nat) :
    fine_ff80808174bf97d20174c386b6dd0222 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808174bf97d20174c386b6dd0222 999999, fine_ff80808174bf97d20174c386b6dd0222 1000000, fine_ff80808174bf97d20174c386b6dd0222 3000000, fine_ff80808174bf97d20174c386b6dd0222 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文
第十条　违反本规定第四条规定从事客运经营的，由公安机关交通管理部门负责道路检查，收集有关证据后，将案件材料移送市交通运输行政主管部门，由市交通运输行政主管部门处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181857bca5e01858153327f0c1c := inBand 100000 500000
theorem rule_ff808181857bca5e01858153327f0c1c (fen : Nat) :
    fine_ff808181857bca5e01858153327f0c1c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181857bca5e01858153327f0c1c 99999, fine_ff808181857bca5e01858153327f0c1c 100000, fine_ff808181857bca5e01858153327f0c1c 500000, fine_ff808181857bca5e01858153327f0c1c 500001) =
    (false, true, true, false) := by decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文
第五十条　违反本条例第二十五条第二款规定，建设单位未及时清理施工场地，恢复原状的，由市、贾鲁河干流区域县级人民政府水行政主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；影响防洪安全的，由水行政主管部门依法代为清理和恢复，所需费用由建设单位承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a080adbd032002 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a080adbd032002 (fen : Nat) :
    fine_ff8081819ff541ea01a080adbd032002 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a080adbd032002 999999, fine_ff8081819ff541ea01a080adbd032002 1000000, fine_ff8081819ff541ea01a080adbd032002 10000000, fine_ff8081819ff541ea01a080adbd032002 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文
第三十六条　违反本条例规定，有下列行为之一的，由新郑市文物行政部门责令限期改正；逾期不改正的，处以五万元以上二十万元以下罚款；造成严重后果的，处以二十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违反第十二条规定，擅自在郑韩故城遗址保护范围内进行工程建设或者爆破、钻探、挖掘等作业的；
（二）违反第十三条规定，工程建设不符合郑韩故城遗址保护规划有关规定或者未按照文物行政部门同意的工程设计方案进行施工的；
（三）违反第十四条第一款规定，未经考古调查、勘探，擅自进行工程建设的。
前款所列违法行为中已经建成或者在建的建设工程项目，应当责令建设单位限期拆除；逾期不拆除的，依法强制拆除。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff80808174bf92f10174c4416dd603d4 := inBand 20000000 50000000
theorem rule_ff80808174bf92f10174c4416dd603d4 (fen : Nat) :
    fine_ff80808174bf92f10174c4416dd603d4 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80808174bf92f10174c4416dd603d4 19999999, fine_ff80808174bf92f10174c4416dd603d4 20000000, fine_ff80808174bf92f10174c4416dd603d4 50000000, fine_ff80808174bf92f10174c4416dd603d4 50000001) =
    (false, true, true, false) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第十六条　申请集会、游行、示威的负责人对主管机关不许可决定不服的，可自接到决定通知书之日起三日内，向作出不许可决定的主管机关的同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc6127779301612844c35b042d := remaining .day 3
theorem rule_4028abcc6127779301612844c35b042d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612844c35b042d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612844c35b042d .day 2, left_4028abcc6127779301612844c35b042d .day 3, left_4028abcc6127779301612844c35b042d .day 4, left_4028abcc6127779301612844c35b042d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文
第十九条　检察机关、审判机关和监察、审计等部门提出的检察建议、司法建议、监察建议、审计建议应当以书面形式送达被建议单位，同时抄送其主管部门。
收到建议的单位应当认真整改，并自收到建议之日起三十日内，将整改情况向提出建议的机关和主管部门予以书面反馈。
期限余量 · 「自收到建议之日起三十日内」
-/
def left_4028abcc61277793016127e9dabf2944 := remaining .day 30
theorem rule_4028abcc61277793016127e9dabf2944 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e9dabf2944 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e9dabf2944 .day 29, left_4028abcc61277793016127e9dabf2944 .day 30, left_4028abcc61277793016127e9dabf2944 .day 31, left_4028abcc61277793016127e9dabf2944 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
