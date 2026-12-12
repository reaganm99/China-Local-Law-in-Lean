import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第五十六条　地方性法规经批准后，由常务委员会发布公告予以公布，法规文本应当及时在《鞍山日报》刊登，法规文本以及法规草案的说明、审议结果报告等，应当及时在常务委员会公报刊载。
在常务委员会公报上刊登的地方性法规文本为标准文本。
公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过日期、批准和施行日期。
地方性法规被修改的，应当公布新的法规文本。
地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
地方性法规制定、修改、废止后，应当自公布之日起三十日内将相关材料录入辽宁省法规规章规范性文件数据库。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f12760196b3fa230b590a := remaining .day 30
theorem rule_ff808181927f12760196b3fa230b590a (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196b3fa230b590a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196b3fa230b590a .day 29, left_ff808181927f12760196b3fa230b590a .day 30, left_ff808181927f12760196b3fa230b590a .day 31, left_ff808181927f12760196b3fa230b590a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第三十三条　市、县人民政府及其有关部门应当优化不动产登记办事流程，精简办理环节，压缩办理时限，提高服务效率。
不动产登记主管部门办理一般登记、抵押登记业务时，在申请材料齐全并符合法定形式的情况下，应当在5个工作日内办结，不得要求申请人提交法定登记要件以外的材料。
期限余量 · 「5个工作日内」
-/
def left_ff8081817d283644017d3627c0cc33f3 := remaining .workday 5
theorem rule_ff8081817d283644017d3627c0cc33f3 (used : Nat) :
    (∃ r : Int, left_ff8081817d283644017d3627c0cc33f3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817d283644017d3627c0cc33f3 .workday 4, left_ff8081817d283644017d3627c0cc33f3 .workday 5, left_ff8081817d283644017d3627c0cc33f3 .workday 6, left_ff8081817d283644017d3627c0cc33f3 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第二十四条　单位名称、地址和职工姓名及其他基本情况发生变更的，单位应当自变更之日起30日内，到市管理中心办理变更登记。
期限余量 · 「自变更之日起30日内」
-/
def left_ff80818185c453880185c8cad0fa12b0 := remaining .day 30
theorem rule_ff80818185c453880185c8cad0fa12b0 (used : Nat) :
    (∃ r : Int, left_ff80818185c453880185c8cad0fa12b0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c453880185c8cad0fa12b0 .day 29, left_ff80818185c453880185c8cad0fa12b0 .day 30, left_ff80818185c453880185c8cad0fa12b0 .day 31, left_ff80818185c453880185c8cad0fa12b0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文
第二十三条　自劳动争议调解组织收到调解申请之日起十五日内未达成调解协议的，应当终止调解。案情复杂需要延长期限的，经双方当事人申请并由调解组织负责人批准可以延长期限，但是延长期限不得超过十五日。到期未达成调解协议的，视为调解不成，当事人可以依法申请仲裁。
期限余量 · 「自劳动争议调解组织收到调解申请之日起十五日内」
-/
def left_4028abcc61277793016127fbf4b83ce8 := remaining .day 15
theorem rule_4028abcc61277793016127fbf4b83ce8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fbf4b83ce8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fbf4b83ce8 .day 14, left_4028abcc61277793016127fbf4b83ce8 .day 15, left_4028abcc61277793016127fbf4b83ce8 .day 16, left_4028abcc61277793016127fbf4b83ce8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文
第二十一条　违反本条例第十四条规定，养护责任人未经古树名木保护主管部门确认并注销档案，擅自处理死亡的古树名木的，古树名木保护主管部门应当责令养护责任人限期补办相关手续，每株处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80808176d83e4a0176dff0c1b80c31 := inBand 20000 100000
theorem rule_ff80808176d83e4a0176dff0c1b80c31 (fen : Nat) :
    fine_ff80808176d83e4a0176dff0c1b80c31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808176d83e4a0176dff0c1b80c31 19999, fine_ff80808176d83e4a0176dff0c1b80c31 20000, fine_ff80808176d83e4a0176dff0c1b80c31 100000, fine_ff80808176d83e4a0176dff0c1b80c31 100001) =
    (false, true, true, false) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文
第八条　全长二十公里以下的地方铁路新建、扩建工程自竣工验收合格之日起15日内，建设单位应当向市交通运输主管部门报送相关材料。
全长二十公里以上的地方铁路新建、扩建、大中修工程竣工后的验收，按照国家、省有关规定办理。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff8081818c24da9e018cf85926d21f71 := remaining .day 15
theorem rule_ff8081818c24da9e018cf85926d21f71 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018cf85926d21f71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24da9e018cf85926d21f71 .day 14, left_ff8081818c24da9e018cf85926d21f71 .day 15, left_ff8081818c24da9e018cf85926d21f71 .day 16, left_ff8081818c24da9e018cf85926d21f71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文
第五十五条　违反本条例规定，未取得临时建设规划许可证或者未按照临时建设规划许可证的规定进行临时建设的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门发出责令停止建设通知书，责令违法当事人自接到停止建设通知书之日起十五日内自行拆除。逾期不拆除的，依法强制拆除，可以并处违法临时建设工程总造价百分之三十以上一倍以下的罚款。临时建设超过批准期限不自行拆除的，责令违法当事人自接到拆除通知书之日起十五日内自行拆除，逾期不拆除的，依法强制拆除，可以并处违法临时建设工程总造价百分之二十以上一倍以下的罚款。
期限余量 · 「自接到停止建设通知书之日起十五日内」
-/
def left_4028abcc61277793016127fdbf513ecd := remaining .day 15
theorem rule_4028abcc61277793016127fdbf513ecd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fdbf513ecd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fdbf513ecd .day 14, left_4028abcc61277793016127fdbf513ecd .day 15, left_4028abcc61277793016127fdbf513ecd .day 16, left_4028abcc61277793016127fdbf513ecd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文
第三十二条　违反本条例第六条规定，未经房产行政主管部门审批，擅自对房屋进行自管的，由房产行政主管部门责令其补办手续，并处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127fa61f03b2a := inBand 500000 1000000
theorem rule_4028abcc61277793016127fa61f03b2a (fen : Nat) :
    fine_4028abcc61277793016127fa61f03b2a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fa61f03b2a 499999, fine_4028abcc61277793016127fa61f03b2a 500000, fine_4028abcc61277793016127fa61f03b2a 1000000, fine_4028abcc61277793016127fa61f03b2a 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第十三条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，自竣工验收合格之日起十五日内将竣工验收情况报燃气主管部门备案，并按照国家有关规定向城市建设档案管理机构移交项目建设档案。
燃气设施建设工程未经竣工验收或者竣工验收不合格的，不得投入使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff80818179b2ae250179caf1c98c11b0 := remaining .day 15
theorem rule_ff80818179b2ae250179caf1c98c11b0 (used : Nat) :
    (∃ r : Int, left_ff80818179b2ae250179caf1c98c11b0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818179b2ae250179caf1c98c11b0 .day 14, left_ff80818179b2ae250179caf1c98c11b0 .day 15, left_ff80818179b2ae250179caf1c98c11b0 .day 16, left_ff80818179b2ae250179caf1c98c11b0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文
第十六条　市、县（市）区城镇绿化行政主管部门应当按照国家、省、市有关规定对城镇绿化工程质量实施监督。
建设项目附属绿化工程应当纳入建设工程竣工验收范围。组织建设项目竣工验收的单位，应当通知城镇绿化行政主管部门参加验收。附属绿化工程经验收合格后方可交付使用。
建设单位应当自验收合格之日起十五个工作日内将附属绿化工程的竣工验收资料报送城镇绿化行政主管部门备案。有关资料应当纳入城镇建设档案进行管理。
期限余量 · 「自验收合格之日起十五个工作日内」
-/
def left_2c90e5ba681ce0d40168833c2caf18c9 := remaining .workday 15
theorem rule_2c90e5ba681ce0d40168833c2caf18c9 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d40168833c2caf18c9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5ba681ce0d40168833c2caf18c9 .workday 14, left_2c90e5ba681ce0d40168833c2caf18c9 .workday 15, left_2c90e5ba681ce0d40168833c2caf18c9 .workday 16, left_2c90e5ba681ce0d40168833c2caf18c9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第三十八条　违反本条例规定，矿产资源开采、加工企业未采取有效防尘措施的，由生态环境等主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a0c2bb0fbc1759 := inBand 2000000 20000000
theorem rule_ff808181a0bc9b0a01a0c2bb0fbc1759 (fen : Nat) :
    fine_ff808181a0bc9b0a01a0c2bb0fbc1759 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a0c2bb0fbc1759 1999999, fine_ff808181a0bc9b0a01a0c2bb0fbc1759 2000000, fine_ff808181a0bc9b0a01a0c2bb0fbc1759 20000000, fine_ff808181a0bc9b0a01a0c2bb0fbc1759 20000001) =
    (false, true, true, false) := by decide

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文
第十五条　技术交易服务机构在依法设立后30日内持营业执照等有关材料到市科学技术管理部门备案。
技术交易服务机构备案后依法享受国家规定的有关优惠政策。
符合条件的非营利组织的收入，可以按照国家相关规定享受税收优惠政策。
期限余量 · 「30日内」
-/
def left_ff80818185c453880185c8cce00512d2 := remaining .day 30
theorem rule_ff80818185c453880185c8cce00512d2 (used : Nat) :
    (∃ r : Int, left_ff80818185c453880185c8cce00512d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c453880185c8cce00512d2 .day 29, left_ff80818185c453880185c8cce00512d2 .day 30, left_ff80818185c453880185c8cce00512d2 .day 31, left_ff80818185c453880185c8cce00512d2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文
第十六条　从事雷电防护装置检测的机构应当依法取得相应资质，并按照资质等级、相关规范和标准做好检测工作，确保其出具的雷电防护装置检测数据、结果的真实、客观、准确，并对雷电防护装置检测数据、结果负责。
雷电防护装置检测机构在本市行政区域内从事雷电防护装置检测活动的，应当在检测项目完成后十五个工作日内，按照要求向检测项目所在地气象主管机构报送检测信息，接受市、县（市）气象主管机构的监督管理。
期限余量 · 「十五个工作日内」
-/
def left_ff80818194a5cf290194ed7da0532dc7 := remaining .workday 15
theorem rule_ff80818194a5cf290194ed7da0532dc7 (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf290194ed7da0532dc7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818194a5cf290194ed7da0532dc7 .workday 14, left_ff80818194a5cf290194ed7da0532dc7 .workday 15, left_ff80818194a5cf290194ed7da0532dc7 .workday 16, left_ff80818194a5cf290194ed7da0532dc7 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第二十条　业主委员会应当自选举产生之日起三十日内，到所在地的县（市）区住房和城乡建设行政主管部门和街道办事处、乡镇人民政府依法办理备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff80818185c453880185c8bb4d9c1212 := remaining .day 30
theorem rule_ff80818185c453880185c8bb4d9c1212 (used : Nat) :
    (∃ r : Int, left_ff80818185c453880185c8bb4d9c1212 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c453880185c8bb4d9c1212 .day 29, left_ff80818185c453880185c8bb4d9c1212 .day 30, left_ff80818185c453880185c8bb4d9c1212 .day 31, left_ff80818185c453880185c8bb4d9c1212 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第三十八条　违反本条例第十六条规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0c2bc858f20b1 := inBand 10000000 100000000
theorem rule_ff8081819ff54a6401a0c2bc858f20b1 (fen : Nat) :
    fine_ff8081819ff54a6401a0c2bc858f20b1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0c2bc858f20b1 9999999, fine_ff8081819ff54a6401a0c2bc858f20b1 10000000, fine_ff8081819ff54a6401a0c2bc858f20b1 100000000, fine_ff8081819ff54a6401a0c2bc858f20b1 100000001) =
    (false, true, true, false) := by decide

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文
第十四条　矿产资源行政主管部门在颁发采矿许可证后，应当通知矿区范围所在地的县(市)区人民政府。县(市)区人民政府应当自收到通知之日起90日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
采矿权人取得采矿许可证后，应当按照矿产资源行政主管部门规定，在矿区主要入口处设置采矿权标识牌。
禁止任何单位和个人破坏或者擅自移动矿区范围界桩或者地面标志。
任何单位或者个人不得阻挠、破坏他人依法采矿，不得进入他人已取得采矿权的矿区范围内采矿。
期限余量 · 「自收到通知之日起90日内」
-/
def left_ff80818182f7fdc40182fd5686a80e62 := remaining .day 90
theorem rule_ff80818182f7fdc40182fd5686a80e62 (used : Nat) :
    (∃ r : Int, left_ff80818182f7fdc40182fd5686a80e62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818182f7fdc40182fd5686a80e62 .day 89, left_ff80818182f7fdc40182fd5686a80e62 .day 90, left_ff80818182f7fdc40182fd5686a80e62 .day 91, left_ff80818182f7fdc40182fd5686a80e62 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文
第三十二条　采矿权人未依法履行矿山地质环境治理和恢复义务的，由自然资源主管部门责令限期治理；逾期不治理的，由自然资源主管部门组织治理，费用由采矿权人承担，并可以处5000元以上5万元以下的罚款；情节严重的，由原发证部门依法吊销采矿许可证。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_ff80808171ba0ccc0171e912a73a1750 := inBand 500000 5000000
theorem rule_ff80808171ba0ccc0171e912a73a1750 (fen : Nat) :
    fine_ff80808171ba0ccc0171e912a73a1750 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80808171ba0ccc0171e912a73a1750 499999, fine_ff80808171ba0ccc0171e912a73a1750 500000, fine_ff80808171ba0ccc0171e912a73a1750 5000000, fine_ff80808171ba0ccc0171e912a73a1750 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第九条　直接取用地表水、地下水的单位用户的年度计划用水指标，由水行政主管部门在上一年的12月31日前下达。
使用城市公共供水的单位用户在用水前必须向城市节约用水行政主管部门申请计划用水指标，并于每年12月份申请下一年度计划用水指标。
单位用户需要调整计划用水指标时，应当提出书面申请，经有关行业主管部门审查同意，报水行政主管部门或者城市节约用水行政主管部门批准。
单位用户未取得用水计划或者超出用水计划的，应当依照国家和省有关规定缴纳超计划用水累进加价水费。
水行政主管部门和城市节约用水行政主管部门自收到单位用户计划用水指标申请之日起15个工作日内核定下达，逾期未核定下达的视为同意申请。
期限余量 · 「自收到单位用户计划用水指标申请之日起15个工作日内」
-/
def left_4028abcc612777930161280752464923 := remaining .workday 15
theorem rule_4028abcc612777930161280752464923 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280752464923 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161280752464923 .workday 14, left_4028abcc612777930161280752464923 .workday 15, left_4028abcc612777930161280752464923 .workday 16, left_4028abcc612777930161280752464923 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文
第二十五条　违反本条例第十三条规定，应当标注能源效率标识而未标注的，由县级以上人民政府市场监督管理部门责令改正，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff80818185c455590185c8c9e79a22de := inBand 3000000 5000000
theorem rule_ff80818185c455590185c8c9e79a22de (fen : Nat) :
    fine_ff80818185c455590185c8c9e79a22de fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff80818185c455590185c8c9e79a22de 2999999, fine_ff80818185c455590185c8c9e79a22de 3000000, fine_ff80818185c455590185c8c9e79a22de 5000000, fine_ff80818185c455590185c8c9e79a22de 5000001) =
    (false, true, true, false) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文
第二十六条　违反本条例第十四条第二款规定，擅自采挖珍稀野生植物的，由管委会责令其停止违法行为，赔偿经济损失，限期恢复原状；破坏景观、植被、地形地貌造成严重后果的，处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127f6797b36d5 := inBand 100000 1000000
theorem rule_4028abcc61277793016127f6797b36d5 (fen : Nat) :
    fine_4028abcc61277793016127f6797b36d5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f6797b36d5 99999, fine_4028abcc61277793016127f6797b36d5 100000, fine_4028abcc61277793016127f6797b36d5 1000000, fine_4028abcc61277793016127f6797b36d5 1000001) =
    (false, true, true, false) := by decide

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文
第十六条　在高新区兴办企业和投资项目，应当符合高新区产业发展规划并向高新区管委会提出书面申请及提供相关资料，高新区管委会应当在受理申请之日起三个工作日内作出准予、不予或者暂缓入区的决定。
期限余量 · 「三个工作日内」
-/
def left_4028abcc61277793016128592929188b := remaining .workday 3
theorem rule_4028abcc61277793016128592929188b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128592929188b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016128592929188b .workday 2, left_4028abcc61277793016128592929188b .workday 3, left_4028abcc61277793016128592929188b .workday 4, left_4028abcc61277793016128592929188b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
