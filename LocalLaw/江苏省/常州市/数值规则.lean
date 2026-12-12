import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文
第三十二条　违反本条例第十六条第一款第四项规定，刻划、涂污、破坏或者擅自移动、拆除保护标志、界桩、标牌的，由金坛区文物行政部门给予警告，可以并处五百元以下罚款。
违反本条例第十六条第一款第七项规定，擅自占用道路或者其他公共区域摆摊设点的，由金坛区城市管理部门责令停止违法行为；拒不改正的，处五十元以上五百元以下罚款。
违反本条例第十六条第二款第二项规定，进行打井、挖塘、挖渠、取土、建坟、立碑、深翻土地、平整土丘可能影响遗址安全及其环境的活动的，由金坛区文物行政部门责令限期改正，可以处二百元以上二千元以下罚款。
违反本条例第十六条第二款第三项规定，种植危害遗址安全的植物的，由金坛区文物行政部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819c46fdc3019c94051003360f := inBand 20000 100000
theorem rule_ff8081819c46fdc3019c94051003360f (fen : Nat) :
    fine_ff8081819c46fdc3019c94051003360f fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819c46fdc3019c94051003360f 19999, fine_ff8081819c46fdc3019c94051003360f 20000, fine_ff8081819c46fdc3019c94051003360f 100000, fine_ff8081819c46fdc3019c94051003360f 100001) =
    (false, true, true, false) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文
第三十八条　建设单位销售物业前，应当参照物业管理主管部门提供的示范文本拟定前期物业服务合同和临时管理规约；建设单位修改示范文本内容的，不得侵害物业买受人的合法权益。
建设单位销售物业时，应当将前期物业服务合同和临时管理规约向物业买受人明示并予以说明。
建设单位应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同和临时管理规约向县级市（区）物业管理主管部门备案。
期限余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def left_ff8081819150444501919d684e3f325f := remaining .day 15
theorem rule_ff8081819150444501919d684e3f325f (used : Nat) :
    (∃ r : Int, left_ff8081819150444501919d684e3f325f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819150444501919d684e3f325f .day 14, left_ff8081819150444501919d684e3f325f .day 15, left_ff8081819150444501919d684e3f325f .day 16, left_ff8081819150444501919d684e3f325f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文
第二十四条　在线路运营权期限内，公共汽车客运经营企业需要终止公共汽车客运线路运营的，应当提前三个月向作出行政许可决定的交通运输主管部门提出书面申请；交通运输主管部门应当自收到申请之日起三十日内作出决定。经批准的，公共汽车客运经营企业应当按照交通运输主管部门的要求，自拟终止运营之日七日前向社会公告。
交通运输主管部门批准终止客运线路运营的，应当同时按照本条例第十九条的规定重新选择经营企业。无法及时选定经营企业的，应当采取临时指定公共汽车客运经营企业、调配车辆等应对措施，保障社会公众出行需求。临时指定线路运营的时间不得超过九个月。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081819150415e01919d6fad076fad := remaining .day 30
theorem rule_ff8081819150415e01919d6fad076fad (used : Nat) :
    (∃ r : Int, left_ff8081819150415e01919d6fad076fad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819150415e01919d6fad076fad .day 29, left_ff8081819150415e01919d6fad076fad .day 30, left_ff8081819150415e01919d6fad076fad .day 31, left_ff8081819150415e01919d6fad076fad .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文
第十一条　本市实行养犬登记制度。养犬人应当自取得犬只狂犬病免疫证明之日起十日内，向公安机关申请养犬登记。
期限余量 · 「自取得犬只狂犬病免疫证明之日起十日内」
-/
def left_ff8081819150415e01919d709a096fb8 := remaining .day 10
theorem rule_ff8081819150415e01919d709a096fb8 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e01919d709a096fb8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150415e01919d709a096fb8 .day 9, left_ff8081819150415e01919d709a096fb8 .day 10, left_ff8081819150415e01919d709a096fb8 .day 11, left_ff8081819150415e01919d709a096fb8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文
第六十条　地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在《常州市人民代表大会常务委员会公报》、常州人大网上刊载，并自公布之日起十个工作日内在《常州日报》上刊载。
在常务委员会公报上刊登的地方性法规文本为标准文本。
期限余量 · 「自公布之日起十个工作日内」
-/
def left_ff8081818f19d3bc018f61b6f6435d08 := remaining .workday 10
theorem rule_ff8081818f19d3bc018f61b6f6435d08 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f61b6f6435d08 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818f19d3bc018f61b6f6435d08 .workday 9, left_ff8081818f19d3bc018f61b6f6435d08 .workday 10, left_ff8081818f19d3bc018f61b6f6435d08 .workday 11, left_ff8081818f19d3bc018f61b6f6435d08 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文
第十七条　保护规划报送审批前，组织编制机关应当将规划草案予以公告，公告时间不少于三十日，并采取论证会、听证会或者其他方式征求有关主管部门、专家和公众的意见。
保护规划应当自批准之日起三十个工作日内，在政府网站和当地主要新闻媒体公布。
期限余量 · 「自批准之日起三十个工作日内」
-/
def left_4028abcc6127779301612816034f56d0 := remaining .workday 30
theorem rule_4028abcc6127779301612816034f56d0 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612816034f56d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc6127779301612816034f56d0 .workday 29, left_4028abcc6127779301612816034f56d0 .workday 30, left_4028abcc6127779301612816034f56d0 .workday 31, left_4028abcc6127779301612816034f56d0 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文
第四十九条　违反本条例第三十五条第一款规定，管线权属单位未按照要求拆除废弃地下管线，或者对暂时无法拆除的废弃地下管线未按照要求进行处理的，由管线行业主管部门责令限期改正，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818194a5cf290195412ef2232169 := inBand 2000000 10000000
theorem rule_ff80818194a5cf290195412ef2232169 (fen : Nat) :
    fine_ff80818194a5cf290195412ef2232169 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818194a5cf290195412ef2232169 1999999, fine_ff80818194a5cf290195412ef2232169 2000000, fine_ff80818194a5cf290195412ef2232169 10000000, fine_ff80818194a5cf290195412ef2232169 10000001) =
    (false, true, true, false) := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文
第三十四条　违反本条例第十四条第二款规定，绿化工程竣工后未在居住区显著位置永久公示绿地平面图的，由城市绿化主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80808176d5d4d80176d65af0fd010b := inBand 200000 2000000
theorem rule_ff80808176d5d4d80176d65af0fd010b (fen : Nat) :
    fine_ff80808176d5d4d80176d65af0fd010b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808176d5d4d80176d65af0fd010b 199999, fine_ff80808176d5d4d80176d65af0fd010b 200000, fine_ff80808176d5d4d80176d65af0fd010b 2000000, fine_ff80808176d5d4d80176d65af0fd010b 2000001) =
    (false, true, true, false) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文
第四十条　违反本条例第十四条第二款规定，破坏、损毁或者擅自移动各类保护区地理界标、警示标志的，由溧阳市水利主管部门责令限期改正，可以处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817ca25a70017ca6b501eb0f6b := inBand 20000 200000
theorem rule_ff8081817ca25a70017ca6b501eb0f6b (fen : Nat) :
    fine_ff8081817ca25a70017ca6b501eb0f6b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817ca25a70017ca6b501eb0f6b 19999, fine_ff8081817ca25a70017ca6b501eb0f6b 20000, fine_ff8081817ca25a70017ca6b501eb0f6b 200000, fine_ff8081817ca25a70017ca6b501eb0f6b 200001) =
    (false, true, true, false) := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文
第五十七条　违反本条例第五十条第三款规定，居家养老服务机构从业人员有侵犯老年人合法权益行为的，居家养老服务机构应当予以处理；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。居家养老服务机构履行教育管理责任不到位，多次出现从业人员侵害老年人合法权益情形的，由民政部门责令限期改正，给予警告；逾期不改正或者情节严重的，对居家养老服务机构处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818194a5cf29019541387a98234a := inBand 1000000 3000000
theorem rule_ff80818194a5cf29019541387a98234a (fen : Nat) :
    fine_ff80818194a5cf29019541387a98234a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818194a5cf29019541387a98234a 999999, fine_ff80818194a5cf29019541387a98234a 1000000, fine_ff80818194a5cf29019541387a98234a 3000000, fine_ff80818194a5cf29019541387a98234a 3000001) =
    (false, true, true, false) := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文
第五十二条　违反本条例第四十三条第一款规定，未取得旅行社业务经营许可经营旅行社业务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817e00906b017e0a695a90267e := inBand 1000000 10000000
theorem rule_ff8081817e00906b017e0a695a90267e (fen : Nat) :
    fine_ff8081817e00906b017e0a695a90267e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817e00906b017e0a695a90267e 999999, fine_ff8081817e00906b017e0a695a90267e 1000000, fine_ff8081817e00906b017e0a695a90267e 10000000, fine_ff8081817e00906b017e0a695a90267e 10000001) =
    (false, true, true, false) := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文
第四十六条　违反本条例第三十三条第二款规定，在禁止垂钓的河道垂钓或者在限制垂钓的河道违反限制性规定垂钓的，由市、县级市（区）人民政府确定的部门责令停止违法行为，没收违法所得，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818c24da9e018ca41753ef55bb := inBand 5000 20000
theorem rule_ff8081818c24da9e018ca41753ef55bb (fen : Nat) :
    fine_ff8081818c24da9e018ca41753ef55bb fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818c24da9e018ca41753ef55bb 4999, fine_ff8081818c24da9e018ca41753ef55bb 5000, fine_ff8081818c24da9e018ca41753ef55bb 20000, fine_ff8081818c24da9e018ca41753ef55bb 20001) =
    (false, true, true, false) := by decide

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文
第三十二条　违反本条例第十五条第九项规定，在非指定区域摆摊设点的，由城市管理部门责令停止违法行为；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff808081777d0c9401777f9062b80374 := inBand 5000 50000
theorem rule_ff808081777d0c9401777f9062b80374 (fen : Nat) :
    fine_ff808081777d0c9401777f9062b80374 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff808081777d0c9401777f9062b80374 4999, fine_ff808081777d0c9401777f9062b80374 5000, fine_ff808081777d0c9401777f9062b80374 50000, fine_ff808081777d0c9401777f9062b80374 50001) =
    (false, true, true, false) := by decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文
第五十四条　违反本条例第十七条第一款规定，生活垃圾投放义务人未在指定的地点分类投放生活垃圾的，由城市管理主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54ab801a083f969171eef := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a083f969171eef (fen : Nat) :
    fine_ff8081819ff54ab801a083f969171eef fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a083f969171eef 4999999, fine_ff8081819ff54ab801a083f969171eef 5000000, fine_ff8081819ff54ab801a083f969171eef 50000000, fine_ff8081819ff54ab801a083f969171eef 50000001) =
    (false, true, true, false) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文
第三十二条　在本市从事电梯维护保养业务，应当在本市设置固定办公场所，配备相应作业人员。
电梯维护保养单位应当在本市首份维护保养合同签订之日起三十日内，将单位名称、主要负责人、资质范围、固定办公场所、作业人员、质量保证体系、应急救援电话和维护保养电梯相关信息书面告知市特种设备安全监督管理部门。相关信息发生变更的，应当自变更之日起三十日内，告知市特种设备安全监督管理部门。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081817ca25a70017ca6a7f72f0f08 := remaining .day 30
theorem rule_ff8081817ca25a70017ca6a7f72f0f08 (used : Nat) :
    (∃ r : Int, left_ff8081817ca25a70017ca6a7f72f0f08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ca25a70017ca6a7f72f0f08 .day 29, left_ff8081817ca25a70017ca6a7f72f0f08 .day 30, left_ff8081817ca25a70017ca6a7f72f0f08 .day 31, left_ff8081817ca25a70017ca6a7f72f0f08 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文
第十九条　对违反本规定的行为，法律、法规已有处罚规定的，从其规定。
违反本规定第十一条第一款、第十二条第一款，出租人未与承租人签订专门的安全生产管理协议、未在租赁合同中明确各自的安全生产管理职责，或者未对承租人的安全生产统一协调、管理的，由应急管理部门责令限期改正，处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一千元以上一万元以下的罚款；出租人为生产经营单位，逾期未改正的，责令停产停业整顿。
违反本规定第十二条第二款第三项，出租人将厂房出租给不具备安全生产条件或者相应资质的单位或者个人的，由应急管理部门责令限期改正，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff808181971b86bf0197c40e3b971394 := inBand 1000000 2000000
theorem rule_ff808181971b86bf0197c40e3b971394 (fen : Nat) :
    fine_ff808181971b86bf0197c40e3b971394 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181971b86bf0197c40e3b971394 999999, fine_ff808181971b86bf0197c40e3b971394 1000000, fine_ff808181971b86bf0197c40e3b971394 2000000, fine_ff808181971b86bf0197c40e3b971394 2000001) =
    (false, true, true, false) := by decide

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文
第十条　入网餐饮服务提供者应当使用封签或者具备封签功能的包装物对配送的食品进行封装，并确保开启后无法复原。封签的制作、使用规范由市食品安全监督管理部门制定。
入网餐饮服务提供者未按照前款规定的要求对配送食品进行封装的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
本市推行入网餐饮服务提供者随餐提供制作时间、保存条件、食用时限等膳食信息。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081818c24df58018ca41b98003b7a := inBand 20000 50000
theorem rule_ff8081818c24df58018ca41b98003b7a (fen : Nat) :
    fine_ff8081818c24df58018ca41b98003b7a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818c24df58018ca41b98003b7a 19999, fine_ff8081818c24df58018ca41b98003b7a 20000, fine_ff8081818c24df58018ca41b98003b7a 50000, fine_ff8081818c24df58018ca41b98003b7a 50001) =
    (false, true, true, false) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文
第五十二条　违反本条例第三十四条规定的，轨道交通经营单位应当劝阻和制止，可以责令行为人离开轨道交通设施或者拒绝为其提供客运服务。
违反第三十四条第一项至第七项规定的，由轨道交通经营单位责令改正，采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
违反第三十四条第八项规定的，由轨道交通经营单位责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
违反第三十四条第九项规定的，由轨道交通经营单位处警告或者处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819150444501919d6df12f3272 := inBand 10000 100000
theorem rule_ff8081819150444501919d6df12f3272 (fen : Nat) :
    fine_ff8081819150444501919d6df12f3272 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819150444501919d6df12f3272 9999, fine_ff8081819150444501919d6df12f3272 10000, fine_ff8081819150444501919d6df12f3272 100000, fine_ff8081819150444501919d6df12f3272 100001) =
    (false, true, true, false) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文
第六十一条　违反本条例第三十一条第一款规定，由他人替代记分的，由公安机关交通管理部门处五百元以上二千元以下罚款；替代他人记分的，由公安机关交通管理部门处一千元以上五千元以下罚款；介绍替代记分的，由公安机关交通管理部门处二千元以上一万元以下罚款。替代他人记分或者介绍替代记分有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080816fbc57c1016fc0e46aa705e4 := inBand 100000 500000
theorem rule_ff8080816fbc57c1016fc0e46aa705e4 (fen : Nat) :
    fine_ff8080816fbc57c1016fc0e46aa705e4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816fbc57c1016fc0e46aa705e4 99999, fine_ff8080816fbc57c1016fc0e46aa705e4 100000, fine_ff8080816fbc57c1016fc0e46aa705e4 500000, fine_ff8080816fbc57c1016fc0e46aa705e4 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
