import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文
第二十一条　县级以上地方各级人民政府及其有关部门应当鼓励发展供应链金融，推动本地区供应链核心企业带动上下游中小企业加入依法设立的应收账款融资服务平台、票据交易平台等，为上下游中小企业提供订单融资、应收账款融资和票据融资。
中小企业以应收账款担保融资的，作为应收账款付款方的机关、事业单位和大型企业应当自中小企业提出确权请求之日起三十日内确认债权债务关系，支持中小企业融资。
期限余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def left_ff80818181a938250181c84c831859ed := remaining .day 30
theorem rule_ff80818181a938250181c84c831859ed (used : Nat) :
    (∃ r : Int, left_ff80818181a938250181c84c831859ed .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181a938250181c84c831859ed .day 29, left_ff80818181a938250181c84c831859ed .day 30, left_ff80818181a938250181c84c831859ed .day 31, left_ff80818181a938250181c84c831859ed .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第十六条　地方各级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照本实施办法的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff80808177e75f880178fd8a122c4f8d := remaining .day 30
theorem rule_ff80808177e75f880178fd8a122c4f8d (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fd8a122c4f8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178fd8a122c4f8d .day 29, left_ff80808177e75f880178fd8a122c4f8d .day 30, left_ff80808177e75f880178fd8a122c4f8d .day 31, left_ff80808177e75f880178fd8a122c4f8d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文
第四十七条　违反本实施办法第三十一条规定的，由交通行政主管部门设置的公路管理机构责令其停止违法行为，可以并处500元以上2000元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def fine_4028abcc6127779301612823a91065ca := inBand 50000 200000
theorem rule_4028abcc6127779301612823a91065ca (fen : Nat) :
    fine_4028abcc6127779301612823a91065ca fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612823a91065ca 49999, fine_4028abcc6127779301612823a91065ca 50000, fine_4028abcc6127779301612823a91065ca 200000, fine_4028abcc6127779301612823a91065ca 200001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第三十五条　以家庭承包方式承包的土地经营权流转的，乡镇人民政府应当向达成土地经营权流转意向的双方提供流转合同示范文本，并指导签订。
流转双方应当自合同签订之日起十五日内向发包方备案，土地经营权流转合同一式四份，流转双方、发包方和乡镇人民政府各执一份。
乡镇人民政府应当建立土地经营权流转台账，及时准确记载流转情况。
流转期限为五年以上的土地经营权，当事人可以向不动产登记机构申请登记；未经登记，不得对抗善意第三人。
期限余量 · 「自合同签订之日起十五日内」
-/
def left_ff8081819aedd494019b2b5b4a552f95 := remaining .day 15
theorem rule_ff8081819aedd494019b2b5b4a552f95 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b2b5b4a552f95 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819aedd494019b2b5b4a552f95 .day 14, left_ff8081819aedd494019b2b5b4a552f95 .day 15, left_ff8081819aedd494019b2b5b4a552f95 .day 16, left_ff8081819aedd494019b2b5b4a552f95 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文
第二十一条　县级以上地方人民政府承担市场主体登记工作的部门应当为农民专业合作社登记提供必要的指导和帮助，积极探索登记便利化措施。
农民专业合作社被依法吊销营业执照的，应当停止经营活动，依法组织清算，并在清算结束之日起三十日内向登记机关申请注销登记。
县级以上地方人民政府承担市场主体登记工作的部门应当将农民专业合作社的设立、变更、注销等信息通报同级农业农村等主管部门。
期限余量 · 「三十日内」
-/
def left_ff8081818f19d3bc018f2925a4ca33b1 := remaining .day 30
theorem rule_ff8081818f19d3bc018f2925a4ca33b1 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f2925a4ca33b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f2925a4ca33b1 .day 29, left_ff8081818f19d3bc018f2925a4ca33b1 .day 30, left_ff8081818f19d3bc018f2925a4ca33b1 .day 31, left_ff8081818f19d3bc018f2925a4ca33b1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文
第三十八条　违反本实施办法第二十八条第一款规定的,由动物卫生监督机构对货主给予警告,可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016128869a303e2b := inBand 50000 200000
theorem rule_4028abcc61277793016128869a303e2b (fen : Nat) :
    fine_4028abcc61277793016128869a303e2b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016128869a303e2b 49999, fine_4028abcc61277793016128869a303e2b 50000, fine_4028abcc61277793016128869a303e2b 200000, fine_4028abcc61277793016128869a303e2b 200001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文
第二十四条　县级以上地方人民政府台湾事务办事机构负责受理台湾同胞投资者的投诉事项。
受理机构行使下列职权：
（一）对投诉事项进行调查；
（二）组织、协调有关部门处理投诉事项；
（三）对侵害台湾同胞投资者合法权益的行政行为，有权建议有关主管部门对其负责人和直接责任人员追究其行政责任；
（四）对重大事件，可以向上级提出处理建议；
（五）对违法行为涉嫌犯罪的，依法移送司法机关；
（六）
受理机构在收到投诉后，除法律、法规另有规定外，应当在三十日内将处理情况回复投诉人。
期限余量 · 「三十日内」
-/
def left_ff8081818364da1401837c7dbecf5641 := remaining .day 30
theorem rule_ff8081818364da1401837c7dbecf5641 (used : Nat) :
    (∃ r : Int, left_ff8081818364da1401837c7dbecf5641 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364da1401837c7dbecf5641 .day 29, left_ff8081818364da1401837c7dbecf5641 .day 30, left_ff8081818364da1401837c7dbecf5641 .day 31, left_ff8081818364da1401837c7dbecf5641 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第八十二条　特定问题调查一般应当在调查委员会成立之日起六十日内完成，涉及重大复杂问题的，经主任会议决定，可以延长三十日。
期限余量 · 「六十日内」
-/
def left_ff808181989c88400198a78ddc9901ec := remaining .day 60
theorem rule_ff808181989c88400198a78ddc9901ec (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a78ddc9901ec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181989c88400198a78ddc9901ec .day 59, left_ff808181989c88400198a78ddc9901ec .day 60, left_ff808181989c88400198a78ddc9901ec .day 61, left_ff808181989c88400198a78ddc9901ec .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第四十五条　市（州）、县（市、区）人民政府应当自征收土地公告发布之日起九十日内全额支付征收土地的各项补偿、补助费用。
地上附着物和青苗等的补偿费用，归其所有权人所有。
土地补偿费、安置补助费的分配办法由省人民政府制定。
土地补偿费收支状况应当在征收土地所在的乡镇和村、村民小组范围内即时公布，公布时间不少于三十日。
期限余量 · 「自征收土地公告发布之日起九十日内」
-/
def left_ff808181857bbb7601859aff76d93de9 := remaining .day 90
theorem rule_ff808181857bbb7601859aff76d93de9 (used : Nat) :
    (∃ r : Int, left_ff808181857bbb7601859aff76d93de9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181857bbb7601859aff76d93de9 .day 89, left_ff808181857bbb7601859aff76d93de9 .day 90, left_ff808181857bbb7601859aff76d93de9 .day 91, left_ff808181857bbb7601859aff76d93de9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文
第二十二条　工会代表职工就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项与企业、事业单位、社会组织进行平等协商、签订集体合同，保障职工合法权益。
集体合同草案须经职工代表大会或者全体职工讨论通过。集体合同订立后，应当报送人力资源社会保障部门。人力资源社会保障部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
企业、事业单位、社会组织违反集体合同，侵犯职工劳动权益的，工会可以依法要求企业、事业单位、社会组织予以改正并承担责任；因履行集体合同发生争议，经协商解决不成的，工会可以向劳动争议仲裁机构提请仲裁，仲裁机构不予受理或者对仲裁裁决不服的，可以向人民法院提起诉讼。
期限余量 · 「自收到集体合同文本之日起十五日内」
-/
def left_ff8081818a1cb709018a2183aabf161b := remaining .day 15
theorem rule_ff8081818a1cb709018a2183aabf161b (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a2183aabf161b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb709018a2183aabf161b .day 14, left_ff8081818a1cb709018a2183aabf161b .day 15, left_ff8081818a1cb709018a2183aabf161b .day 16, left_ff8081818a1cb709018a2183aabf161b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文
第二十三条　省文物行政主管部门自受理考古调查、勘探申请之日起40个工作日内，应当组织完成考古调查、勘探，做出考古调查、勘探结果意见书，并送达建设单位。经考古调查、勘探确认有文物埋藏，需要进行考古发掘的，由省文物行政主管部门组织发掘。
在工程建设中发现古遗址、古墓葬，需要进行考古发掘的，建设单位应当允许施工单位顺延工期。经考古调查、勘探、发掘，需要进行原址保护的，建设单位应当避开原址或者另行选址。
期限余量 · 「自受理考古调查、勘探申请之日起40个工作日内」
-/
def left_2c90e5bb64fa831301656af59e8207e9 := remaining .workday 40
theorem rule_2c90e5bb64fa831301656af59e8207e9 (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301656af59e8207e9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .workday 40 used
example : (left_2c90e5bb64fa831301656af59e8207e9 .workday 39, left_2c90e5bb64fa831301656af59e8207e9 .workday 40, left_2c90e5bb64fa831301656af59e8207e9 .workday 41, left_2c90e5bb64fa831301656af59e8207e9 .day 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文
第三十三条　对村民委员会成员实行任期、离任经济责任审计制度。经济责任审计由县级人民政府农业部门、财政部门或者乡、民族乡、镇的人民政府组织实施，并吸收三名以上村民代表参加。
经济总量大的地方或者有条件的地方，可以按照本条第一款的规定对村民小组组长实行经济责任审计。
审计结果应当依法公布，其中离任经济责任审计结果应当在下一届村民委员会选举前公布，村民对审计结果有异议的，可以通过村务监督机构向审计单位提出异议申请，审计单位应当在收
到申请之日起十日内做出解释和说明。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161288cfbca4361 := remaining .day 10
theorem rule_4028abcc612777930161288cfbca4361 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288cfbca4361 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161288cfbca4361 .day 9, left_4028abcc612777930161288cfbca4361 .day 10, left_4028abcc612777930161288cfbca4361 .day 11, left_4028abcc612777930161288cfbca4361 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文
第四十一条　未取得母婴保健技术许可，有下列行为之一的，由卫生行政部门给予警告，责令停止违法行为，没收违法所得；违法所得5000元以上的，并处违法所得3倍以上5倍以下的罚款；没有违法所得或者违法所得不足5000元的，并处5000元以上2万元以下的罚款；
（一）从事婚前医学检查、遗传病诊断、产前诊断或者医学技术鉴定的；
（二）施行助产技术、结扎或者终止妊娠手术及其他生殖保健服务的；
（三）出具《母婴保健法》规定的有关医学证明的。
上款第（三）项出具的有关医学证明无效。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def fine_2c90e5ba64fa820601656ae7444b0802 := inBand 500000 2000000
theorem rule_2c90e5ba64fa820601656ae7444b0802 (fen : Nat) :
    fine_2c90e5ba64fa820601656ae7444b0802 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5ba64fa820601656ae7444b0802 499999, fine_2c90e5ba64fa820601656ae7444b0802 500000, fine_2c90e5ba64fa820601656ae7444b0802 2000000, fine_2c90e5ba64fa820601656ae7444b0802 2000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文
第三十一条　违反本实施办法第二十三条规定的，由县级以上气象主管机构责令改正，给予警告，没收使用工具，可并处200元以上1万元以下罚款;给他人造成损失的，依法承担赔偿责任;构成犯罪的，依法追究刑事责任。
罚款区间 · 「200元以上1万元以下罚款」
-/
def fine_4028abcc6127779301612813163953a1 := inBand 20000 1000000
theorem rule_4028abcc6127779301612813163953a1 (fen : Nat) :
    fine_4028abcc6127779301612813163953a1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 980000 :=
  offset_iff 20000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612813163953a1 19999, fine_4028abcc6127779301612813163953a1 20000, fine_4028abcc6127779301612813163953a1 1000000, fine_4028abcc6127779301612813163953a1 1000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文
第四十三条　违反本办法第二十条第二款、第三款规定的，责令停止违法行为，采取补救措施，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff8081819ff541ea01a03d7a3689484f := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a03d7a3689484f (fen : Nat) :
    fine_ff8081819ff541ea01a03d7a3689484f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d7a3689484f 999999, fine_ff8081819ff541ea01a03d7a3689484f 1000000, fine_ff8081819ff541ea01a03d7a3689484f 5000000, fine_ff8081819ff541ea01a03d7a3689484f 5000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第三十三条　违反本办法第二十条规定的，责令改正，可并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc6127779301612882621e3b66 := inBand 100000 500000
theorem rule_4028abcc6127779301612882621e3b66 (fen : Nat) :
    fine_4028abcc6127779301612882621e3b66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612882621e3b66 99999, fine_4028abcc6127779301612882621e3b66 100000, fine_4028abcc6127779301612882621e3b66 500000, fine_4028abcc6127779301612882621e3b66 500001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文
第二十五条　违反本实施办法第十八条第一款规定的，由县级人民政府林业草原主管部门责令停止违法行为，限期恢复植被，没收非法财物和违法所得，可并处违法所得1倍以上2倍以下的罚款；没有违法所得的，可以处二千元以上二万元以下的罚款；给草原承包方或者使用方造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff541ea01a03d7ae7ec4866 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a03d7ae7ec4866 (fen : Nat) :
    fine_ff8081819ff541ea01a03d7ae7ec4866 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d7ae7ec4866 199999, fine_ff8081819ff541ea01a03d7ae7ec4866 200000, fine_ff8081819ff541ea01a03d7ae7ec4866 2000000, fine_ff8081819ff541ea01a03d7ae7ec4866 2000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十一条　交通运输、住房和城乡建设、公安机关交通管理等主管部门应当建立健全执法责任制和执法过错追究制度，设立受理反映批评意见或者建议、举报或者控告的举报电话和网址，并在媒体与政府网站予以公布。
对道路交通安全隐患，相关主管部门应当自收到批评意见或者建议之日起五日内进行处理，并将处理结果告知当事人；对执法部门违法违纪行为，相关主管部门应当在收到检举或者控告后依法及时查处。
期限余量 · 「自收到批评意见或者建议之日起五日内」
-/
def left_ff8081817e5815dc017e8f08d35f06a3 := remaining .day 5
theorem rule_ff8081817e5815dc017e8f08d35f06a3 (used : Nat) :
    (∃ r : Int, left_ff8081817e5815dc017e8f08d35f06a3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817e5815dc017e8f08d35f06a3 .day 4, left_ff8081817e5815dc017e8f08d35f06a3 .day 5, left_ff8081817e5815dc017e8f08d35f06a3 .day 6, left_ff8081817e5815dc017e8f08d35f06a3 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文
第四十条　违反本实施办法第二十六条规定，人工繁育野生动物，未按照相关规定建立繁育档案的，由县级以上地方人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818ba41cb4018ba76e16f609ff := inBand 500000 2000000
theorem rule_ff8081818ba41cb4018ba76e16f609ff (fen : Nat) :
    fine_ff8081818ba41cb4018ba76e16f609ff fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818ba41cb4018ba76e16f609ff 499999, fine_ff8081818ba41cb4018ba76e16f609ff 500000, fine_ff8081818ba41cb4018ba76e16f609ff 2000000, fine_ff8081818ba41cb4018ba76e16f609ff 2000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文
第二十二条　违反本实施办法规定，在沙化土地封禁保护区内从事任何破坏沙化土地植被的行为，由县级以上地方人民政府林业草原或者相关主管部门责令停止违法行为，经责令仍不停止破坏行为的，可处500元以上1万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上1万元以下罚款」
-/
def fine_ff8081819ff54ab801a03d7b23413ea7 := inBand 50000 1000000
theorem rule_ff8081819ff54ab801a03d7b23413ea7 (fen : Nat) :
    fine_ff8081819ff54ab801a03d7b23413ea7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d7b23413ea7 49999, fine_ff8081819ff54ab801a03d7b23413ea7 50000, fine_ff8081819ff54ab801a03d7b23413ea7 1000000, fine_ff8081819ff54ab801a03d7b23413ea7 1000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文
第二十九条　违反本实施办法第十条规定的，由县级以上地方人民政府水行政主管部门责令停止违法行为，恢复原状，赔偿损失，可并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081819ff54ab801a03d7a59b53e93 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a03d7a59b53e93 (fen : Nat) :
    fine_ff8081819ff54ab801a03d7a59b53e93 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d7a59b53e93 999999, fine_ff8081819ff54ab801a03d7a59b53e93 1000000, fine_ff8081819ff54ab801a03d7a59b53e93 5000000, fine_ff8081819ff54ab801a03d7a59b53e93 5000001) =
    (false, true, true, false) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第三十九条　违反本条例规定，未经批准在三星堆遗址保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，由文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，依法由原发证机关吊销许可证件。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081817bdd7e17017bde266b4c2af4 := inBand 5000000 50000000
theorem rule_ff8081817bdd7e17017bde266b4c2af4 (fen : Nat) :
    fine_ff8081817bdd7e17017bde266b4c2af4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817bdd7e17017bde266b4c2af4 4999999, fine_ff8081817bdd7e17017bde266b4c2af4 5000000, fine_ff8081817bdd7e17017bde266b4c2af4 50000000, fine_ff8081817bdd7e17017bde266b4c2af4 50000001) =
    (false, true, true, false) := by decide

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文
第十五条　专业技术人员接受继续教育的权利受到侵害的，可以向所在单位的主管行政部门提出申诉，所在单位无主管行政部门的，向所在区、县人事行政部门提出申诉，接受申诉的部门应当在收到申诉书之日起三十日内作出处理决定，并将处理决定通知申诉人及所在单位。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128224611642f := remaining .day 30
theorem rule_4028abcc61277793016128224611642f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128224611642f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128224611642f .day 29, left_4028abcc61277793016128224611642f .day 30, left_4028abcc61277793016128224611642f .day 31, left_4028abcc61277793016128224611642f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第三十七条　管理专利工作的部门调解、处理专利纠纷，遵循专利权有效原则。
专利纠纷立案后，被请求人向专利复审委员会请求宣告请求人的专利权无效的，应当自收到专利复审委员会受理通知书之日起10日内，向受理纠纷案件的管理专利工作的部门书面申请中止调解、处理程序。管理专利工作的部门对中止调解、处理的申请，应当作出审查决定，并书面通知当事人。
期限余量 · 「自收到专利复审委员会受理通知书之日起10日内」
-/
def left_4028abcc612777930161288657783df3 := remaining .day 10
theorem rule_4028abcc612777930161288657783df3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288657783df3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161288657783df3 .day 9, left_4028abcc612777930161288657783df3 .day 10, left_4028abcc612777930161288657783df3 .day 11, left_4028abcc612777930161288657783df3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文
第四十四条　违反本条例第二十六条、第三十三条第二款规定，未经世界遗产主管部门审核开展建设项目或者在世界遗产缓冲区范围内开展对世界遗产突出普遍价值有较大负面影响的建设项目的，由县级以上地方人民政府世界遗产主管部门按照权限责令建设单位停止违法行为、限期拆除违法建筑、恢复原状，并处以违法项目占地面积每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081819014efb40190398c98a071f6 := inBand 50000 100000
theorem rule_ff8081819014efb40190398c98a071f6 (fen : Nat) :
    fine_ff8081819014efb40190398c98a071f6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819014efb40190398c98a071f6 49999, fine_ff8081819014efb40190398c98a071f6 50000, fine_ff8081819014efb40190398c98a071f6 100000, fine_ff8081819014efb40190398c98a071f6 100001) =
    (false, true, true, false) := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文
第五十八条　违反本条例规定，中医医疗机构不规范使用医院名称和临床科室名称，由所在地县级人民政府承担中医药管理职责的部门责令改正，予以警告；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816fbc57c1016fd0c329ac2641 := inBand 1000000 3000000
theorem rule_ff8080816fbc57c1016fd0c329ac2641 (fen : Nat) :
    fine_ff8080816fbc57c1016fd0c329ac2641 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fd0c329ac2641 999999, fine_ff8080816fbc57c1016fd0c329ac2641 1000000, fine_ff8080816fbc57c1016fd0c329ac2641 3000000, fine_ff8080816fbc57c1016fd0c329ac2641 3000001) =
    (false, true, true, false) := by decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文
第十五条　产品质量监督检验机构对样品应当及时检验，检验结果应当送达有关部门、受检者或者委托人。
受检者对检验结果有异议的，可以自收到检验结果之日起15日内向实施监督抽查的产品质量监督部门或者其上级产品质量监督部门提出复检的书面申请，由受理复检的产品质量监督部门作出复检结论。逾期未提出复检书面申请的，视为对检验结果无异议。
期限余量 · 「自收到检验结果之日起15日内」
-/
def left_4028abcc6127779301612873e92931d9 := remaining .day 15
theorem rule_4028abcc6127779301612873e92931d9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612873e92931d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612873e92931d9 .day 14, left_4028abcc6127779301612873e92931d9 .day 15, left_4028abcc6127779301612873e92931d9 .day 16, left_4028abcc6127779301612873e92931d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文
第二十条　承办单位对代表建议、批评和意见应当及时研究。对不属于本单位职责范围内的代表建议、批评和意见，应当自收到之日起七个工作日内，向交办、分办统筹协调机构（部门）说明情况，经同意后退回，不得滞留、延误和自行转办。交办、分办统筹协调机构（部门）对退回的代表建议、批评和意见，应当及时研究，重新确定承办单位。
期限余量 · 「自收到之日起七个工作日内」
-/
def left_ff808181857bbb7601859b14f6133e6c := remaining .workday 7
theorem rule_ff808181857bbb7601859b14f6133e6c (used : Nat) :
    (∃ r : Int, left_ff808181857bbb7601859b14f6133e6c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181857bbb7601859b14f6133e6c .workday 6, left_ff808181857bbb7601859b14f6133e6c .workday 7, left_ff808181857bbb7601859b14f6133e6c .workday 8, left_ff808181857bbb7601859b14f6133e6c .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文
第六十九条　省、设区的市、自治州人民政府制定的规章应当在公布后的三十日内报省人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff8081818d736e08018dc028d4f20157 := remaining .day 30
theorem rule_ff8081818d736e08018dc028d4f20157 (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018dc028d4f20157 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736e08018dc028d4f20157 .day 29, left_ff8081818d736e08018dc028d4f20157 .day 30, left_ff8081818d736e08018dc028d4f20157 .day 31, left_ff8081818d736e08018dc028d4f20157 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文
第二十六条　人民调解委员会应当及时调解矛盾纠纷，一般自受理之日起30日内完成。
期限余量 · 「自受理之日起30日内」
-/
def left_ff8081817a6bd5c4017a74c47dd7060f := remaining .day 30
theorem rule_ff8081817a6bd5c4017a74c47dd7060f (used : Nat) :
    (∃ r : Int, left_ff8081817a6bd5c4017a74c47dd7060f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817a6bd5c4017a74c47dd7060f .day 29, left_ff8081817a6bd5c4017a74c47dd7060f .day 30, left_ff8081817a6bd5c4017a74c47dd7060f .day 31, left_ff8081817a6bd5c4017a74c47dd7060f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文
第三十九条　违反本条例第九条（六）项规定，拒绝按照规定提供监督检查所需资料或者提供虚假资料的，责令其改正，予以警告；逾期不改正的，根据情节，可处以1000元以上5万元以下罚款。
罚款区间 · 「1000元以上5万元以下罚款」
-/
def fine_4028abcc612777930161288359213bdf := inBand 100000 5000000
theorem rule_4028abcc612777930161288359213bdf (fen : Nat) :
    fine_4028abcc612777930161288359213bdf fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288359213bdf 99999, fine_4028abcc612777930161288359213bdf 100000, fine_4028abcc612777930161288359213bdf 5000000, fine_4028abcc612777930161288359213bdf 5000001) =
    (false, true, true, false) := by decide

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文
第十四条　查处机关应当自收到控告之日起三十日内，按照本条例规定和有关法律、法规、规章规定作出处理决定，并书面通知有关单位和企业。
期限余量 · 「自收到控告之日起三十日内」
-/
def left_4028abcc61277793016128834c5a3bda := remaining .day 30
theorem rule_4028abcc61277793016128834c5a3bda (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128834c5a3bda .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128834c5a3bda .day 29, left_4028abcc61277793016128834c5a3bda .day 30, left_4028abcc61277793016128834c5a3bda .day 31, left_4028abcc61277793016128834c5a3bda .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文
第二十三条　执行国家统一的市场主体登记制度，市场监管部门应当会同公安、住房城乡建设、税务、人力资源社会保障、政务服务中心等部门持续完善企业开办"一窗通"平台服务功能，全面推进全程电子化登记。
申请人可以通过"一窗通"平台一次性办理营业执照、印章、发票、就业社保登记等业务。材料齐全、符合法定形式的，有关部门应当当场办结；不能当场办结的，待申请人提交全部补正申请文件、材料后，应当在一日内办结。
企业可以在政务服务大厅开办企业综合窗口一次性领取营业执照、印章、发票和税控设备等。
期限余量 · 「一日内」
-/
def left_ff80808177e75f880178fd77c8394e85 := remaining .day 1
theorem rule_ff80808177e75f880178fd77c8394e85 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fd77c8394e85 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff80808177e75f880178fd77c8394e85 .day 0, left_ff80808177e75f880178fd77c8394e85 .day 1, left_ff80808177e75f880178fd77c8394e85 .day 2, left_ff80808177e75f880178fd77c8394e85 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文
第十六条　传统村落保护发展规划送审前，应当按照规定公示规划草案，广泛征求专家和公众意见，并经村民会议或者村民代表会议讨论同意。
四川传统村落保护发展规划审批前，应当由省人民政府住房城乡建设主管部门组织专家进行技术审查。中国传统村落保护发展规划按照国家有关规定进行技术审查。
传统村落保护发展规划经市（州）人民政府批准后，应当自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff80808175265dd40176929ccc61147e := remaining .day 30
theorem rule_ff80808175265dd40176929ccc61147e (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176929ccc61147e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd40176929ccc61147e .day 29, left_ff80808175265dd40176929ccc61147e .day 30, left_ff80808175265dd40176929ccc61147e .day 31, left_ff80808175265dd40176929ccc61147e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文
第十四条　供销合作社理事会全体会议每年至少召开一次。有下列情形之一的，应当在二十日内召开临时理事会全体会议：
（一）三分之一以上的理事会成员提议；
（二）监事会提议；
（三）未设监事会的，监事提议；
（四）章程规定的其他情形。
期限余量 · 「二十日内」
-/
def left_ff8081818793d8520187bc738f434f7c := remaining .day 20
theorem rule_ff8081818793d8520187bc738f434f7c (used : Nat) :
    (∃ r : Int, left_ff8081818793d8520187bc738f434f7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818793d8520187bc738f434f7c .day 19, left_ff8081818793d8520187bc738f434f7c .day 20, left_ff8081818793d8520187bc738f434f7c .day 21, left_ff8081818793d8520187bc738f434f7c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第七十六条　企业、研究开发机构和高等院校在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉、诈骗钱财、非法牟利的，由政府有关部门将其行为记入诚信档案，依照管理职责责令改正，取消该奖励和荣誉，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_2c90e5ba65c68cf70166c909ee250db6 := inBand 5000000 10000000
theorem rule_2c90e5ba65c68cf70166c909ee250db6 (fen : Nat) :
    fine_2c90e5ba65c68cf70166c909ee250db6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166c909ee250db6 4999999, fine_2c90e5ba65c68cf70166c909ee250db6 5000000, fine_2c90e5ba65c68cf70166c909ee250db6 10000000, fine_2c90e5ba65c68cf70166c909ee250db6 10000001) =
    (false, true, true, false) := by decide

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文
第十条　见义勇为人员，有下列情形之一的，负责社会治安综合治理工作的职能部门应在报同级人民政府确认前向社会广泛征询意见：
（一）报市、州以上人民政府表彰奖励的；
（二）申报"烈士"称号的；
（三）社会反响较大需要征询意见的其他情况。
公民对前款规定的见义勇为行为有异议的，应当自征询意见之日起15日内向征询机关提出。
期限余量 · 「自征询意见之日起15日内」
-/
def left_ff8081817a6bd5c4017a74bd177105e6 := remaining .day 15
theorem rule_ff8081817a6bd5c4017a74bd177105e6 (used : Nat) :
    (∃ r : Int, left_ff8081817a6bd5c4017a74bd177105e6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817a6bd5c4017a74bd177105e6 .day 14, left_ff8081817a6bd5c4017a74bd177105e6 .day 15, left_ff8081817a6bd5c4017a74bd177105e6 .day 16, left_ff8081817a6bd5c4017a74bd177105e6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文
第三十五条　省内出版单位应当自出版物出版之日起三十日内，向省图书馆交存不少于两册（套、件）正式出版物。鼓励省内出版单位向所在地的市（州）、县（市、区）公共图书馆交存正式出版物。
鼓励企业事业单位、社会团体向所在地的各级公共图书馆捐赠所编印的内部资料和出版物。鼓励个人向公共图书馆捐赠有价值的手稿、其他文献信息资料。
接受交存、捐赠的公共图书馆应当出具交存、捐赠凭证，并将捐赠情况向社会公布。
期限余量 · 「自出版物出版之日起三十日内」
-/
def left_ff8081818f19d612018f292a60b02ab9 := remaining .day 30
theorem rule_ff8081818f19d612018f292a60b02ab9 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f292a60b02ab9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d612018f292a60b02ab9 .day 29, left_ff8081818f19d612018f292a60b02ab9 .day 30, left_ff8081818f19d612018f292a60b02ab9 .day 31, left_ff8081818f19d612018f292a60b02ab9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文
第二十五条　单位违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）未按照规定维护市政消火栓、消防水池、取水设施等，导致不能正常使用的;
（二）未按照规定建设、维护火警信号传输线路，延误灭火救援的；
（三）因工程建设等原因影响公共消防设施使用或者妨碍消防车通行，未落实应急保障措施的；
（四）拆迁、销毁公共消防设施，没有补建方案或者替代方案的；
（五）违反本条例第十九条第（二）、（三）、（四）、（五）项规定的。
个人有前款第五项行为的，处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817d556746017d7538e75d1833 := inBand 500000 5000000
theorem rule_ff8081817d556746017d7538e75d1833 (fen : Nat) :
    fine_ff8081817d556746017d7538e75d1833 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817d556746017d7538e75d1833 499999, fine_ff8081817d556746017d7538e75d1833 500000, fine_ff8081817d556746017d7538e75d1833 5000000, fine_ff8081817d556746017d7538e75d1833 5000001) =
    (false, true, true, false) := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文
第二十二条　伪造、转让、租借、涂改献血证件的，由县以上卫生行政部门处100元以上1000元以下罚款；其中以牟取经济利益为目的的，由县以上卫生行政部门没收违法所得、非法财物，可并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc612777930161288228a73b41 := inBand 100000 500000
theorem rule_4028abcc612777930161288228a73b41 (fen : Nat) :
    fine_4028abcc612777930161288228a73b41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161288228a73b41 99999, fine_4028abcc612777930161288228a73b41 100000, fine_4028abcc612777930161288228a73b41 500000, fine_4028abcc612777930161288228a73b41 500001) =
    (false, true, true, false) := by decide

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文
第七十七条　违反本条例第六十九条规定，擅自改变政府投资、资助或者配套、配置的养老服务设施使用性质的，或者侵占、破坏、擅自拆除养老服务设施的，由民政部门责令限期改正，并给予警告，有违法所得的，没收违法所得；拒不改正或者逾期未改正的，责令赔偿损失，退回补贴、补助资金，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181a1440cda01a152e54b732d1f := inBand 1000000 3000000
theorem rule_ff808181a1440cda01a152e54b732d1f (fen : Nat) :
    fine_ff808181a1440cda01a152e54b732d1f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181a1440cda01a152e54b732d1f 999999, fine_ff808181a1440cda01a152e54b732d1f 1000000, fine_ff808181a1440cda01a152e54b732d1f 3000000, fine_ff808181a1440cda01a152e54b732d1f 3000001) =
    (false, true, true, false) := by decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文
第二十五条　审计组对审计事项实施审计后，向内部审计机构提交审计报告。审计报告包括审计概况、审计发现的主要问题及处理意见、审计建议等内容。
内部审计机构应当对审计报告进行复核，并征求被审计对象的意见。被审计对象应当自接到审计报告之日起十日内，将其书面意见送交内部审计机构。内部审计机构应当对被审计对象提出的书面意见进行研究和核实。
单位应当对经复核的审计报告进行审定，送达被审计对象。
期限余量 · 「自接到审计报告之日起十日内」
-/
def left_ff80818199e72c4f019a24e44aaf72c2 := remaining .day 10
theorem rule_ff80818199e72c4f019a24e44aaf72c2 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a24e44aaf72c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72c4f019a24e44aaf72c2 .day 9, left_ff80818199e72c4f019a24e44aaf72c2 .day 10, left_ff80818199e72c4f019a24e44aaf72c2 .day 11, left_ff80818199e72c4f019a24e44aaf72c2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文
第四十二条　拖拉机、联合收割机投入使用前，其所有人应当按照规定向所在地县（市、区）人民政府农业农村主管部门申请登记。经安全检验合格的，登记部门应当在二日内予以登记并核发相应的行驶证和牌照。
任何单位或者个人不得使用未经登记的拖拉机、联合收割机，不得擅自改变拖拉机、联合收割机已登记的结构、构造或者特征。
期限余量 · 「二日内」
-/
def left_ff8081819e48b493019ed9b050e82861 := remaining .day 2
theorem rule_ff8081819e48b493019ed9b050e82861 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ed9b050e82861 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff8081819e48b493019ed9b050e82861 .day 1, left_ff8081819e48b493019ed9b050e82861 .day 2, left_ff8081819e48b493019ed9b050e82861 .day 3, left_ff8081819e48b493019ed9b050e82861 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第三十五条　违反本条例第十五条规定情形之一的，由县级以上地方人民政府农业主管部门责令改正，并处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_2c90e5bb6200722a0164361906ef75bd := inBand 200000 2000000
theorem rule_2c90e5bb6200722a0164361906ef75bd (fen : Nat) :
    fine_2c90e5bb6200722a0164361906ef75bd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_2c90e5bb6200722a0164361906ef75bd 199999, fine_2c90e5bb6200722a0164361906ef75bd 200000, fine_2c90e5bb6200722a0164361906ef75bd 2000000, fine_2c90e5bb6200722a0164361906ef75bd 2000001) =
    (false, true, true, false) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第六十五条　违反本条例第三十三条第二款规定，擅自占用、挖掘村道的，由县（市、区）人民政府交通运输主管部门责令改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181971b83ab0197c01d7cef2f01 := inBand 100000 1000000
theorem rule_ff808181971b83ab0197c01d7cef2f01 (fen : Nat) :
    fine_ff808181971b83ab0197c01d7cef2f01 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181971b83ab0197c01d7cef2f01 99999, fine_ff808181971b83ab0197c01d7cef2f01 100000, fine_ff808181971b83ab0197c01d7cef2f01 1000000, fine_ff808181971b83ab0197c01d7cef2f01 1000001) =
    (false, true, true, false) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文
第三十六条　地方各级人民政府扶贫开发项目管理部门应当在扶贫开发项目确定后二十日内，将项目基本情况报同级财政部门备案并抄送审计部门。
期限余量 · 「二十日内」
-/
def left_4028abcc612777930161281f1c5c6082 := remaining .day 20
theorem rule_4028abcc612777930161281f1c5c6082 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281f1c5c6082 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281f1c5c6082 .day 19, left_4028abcc612777930161281f1c5c6082 .day 20, left_4028abcc612777930161281f1c5c6082 .day 21, left_4028abcc612777930161281f1c5c6082 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文
第三十五条　违反本条例第十一条的规定，未经批准新建或迁移农村机电提灌站的，由县级以上人民政府农业机械主管部门责令停止施工;继续施工的，查封继续施工的设备和建筑材料，并处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_4028abcc612777930161288573c53d53 := inBand 2000000 10000000
theorem rule_4028abcc612777930161288573c53d53 (fen : Nat) :
    fine_4028abcc612777930161288573c53d53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161288573c53d53 1999999, fine_4028abcc612777930161288573c53d53 2000000, fine_4028abcc612777930161288573c53d53 10000000, fine_4028abcc612777930161288573c53d53 10000001) =
    (false, true, true, false) := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文
第二十六条　登记机关应当在受理申请之日起十五个工作日内完成审核，并向符合条件的农村集体经济组织颁发登记证。
农村集体经济组织凭农村集体经济组织登记证到有关部门办理公章刻制、银行开户和税务登记等手续。
期限余量 · 「十五个工作日内」
-/
def left_ff8081817bdd7fb7017bde29d17e2de1 := remaining .workday 15
theorem rule_ff8081817bdd7fb7017bde29d17e2de1 (used : Nat) :
    (∃ r : Int, left_ff8081817bdd7fb7017bde29d17e2de1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817bdd7fb7017bde29d17e2de1 .workday 14, left_ff8081817bdd7fb7017bde29d17e2de1 .workday 15, left_ff8081817bdd7fb7017bde29d17e2de1 .workday 16, left_ff8081817bdd7fb7017bde29d17e2de1 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文
第三十五条　县级以上地方人民政府农业农村主管部门应当定期进行农药监督抽查，并公布抽查结果。
农药生产企业、经营者、使用者对抽查检验的结果有异议的，可以自收到检验结果之日起十五日内向实施监督抽查的农业农村主管部门或者其上一级部门申请复检，由受理复检申请的农业农村主管部门确定有法定资质的机构进行复检。复检机构与初检机构不得为同一机构。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_ff80808177e75f880178fe0bd062551b := remaining .day 15
theorem rule_ff80808177e75f880178fe0bd062551b (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fe0bd062551b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808177e75f880178fe0bd062551b .day 14, left_ff80808177e75f880178fe0bd062551b .day 15, left_ff80808177e75f880178fe0bd062551b .day 16, left_ff80808177e75f880178fe0bd062551b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第二十二条　用人单位和就业中介服务机构违反本条例第十一条、第十三条第（六）项规定的，由县级以上劳动和社会保障行政部门责令改正，并可对单位处3000元以上3万元以下罚款，对单位负责人和直接责任人处500元以上5000元以下罚款。
拒绝、阻碍劳动和社会保障行政部门及其劳动保障监察员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚条例》处理；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_2c90e5ba64fa820601656aecbb620808 := inBand 300000 3000000
theorem rule_2c90e5ba64fa820601656aecbb620808 (fen : Nat) :
    fine_2c90e5ba64fa820601656aecbb620808 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_2c90e5ba64fa820601656aecbb620808 299999, fine_2c90e5ba64fa820601656aecbb620808 300000, fine_2c90e5ba64fa820601656aecbb620808 3000000, fine_2c90e5ba64fa820601656aecbb620808 3000001) =
    (false, true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第二十条　县级以上地方人民政府卫生健康主管部门应当自受理设置申请之日起三十日内，作出批准或者不批准的书面答复。批准设置的，发给设置医疗机构批准书。
期限余量 · 「自受理设置申请之日起三十日内」
-/
def left_ff808181857bc62f01859b124d623df3 := remaining .day 30
theorem rule_ff808181857bc62f01859b124d623df3 (used : Nat) :
    (∃ r : Int, left_ff808181857bc62f01859b124d623df3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181857bc62f01859b124d623df3 .day 29, left_ff808181857bc62f01859b124d623df3 .day 30, left_ff808181857bc62f01859b124d623df3 .day 31, left_ff808181857bc62f01859b124d623df3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文
第十六条　捐赠人有权向受赠人查询捐赠财产的使用管理情况，受赠人应当在15个工作日内予以答复；对捐赠人的合理意见和建议，受赠人应当采纳。
捐赠人认为受赠人对其捐赠财产的使用、管理情况有违背其捐赠意愿的，可以进行投诉。县级以上人民政府侨务行政主管部门以及与捐赠有关主管部门接到投诉后，应当及时调查处理，并在30个工作日内向捐赠人反馈调查处理情况。
期限余量 · 「15个工作日内」
-/
def left_4028abcc61277793016128851feb3d0f := remaining .workday 15
theorem rule_4028abcc61277793016128851feb3d0f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128851feb3d0f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016128851feb3d0f .workday 14, left_4028abcc61277793016128851feb3d0f .workday 15, left_4028abcc61277793016128851feb3d0f .workday 16, left_4028abcc61277793016128851feb3d0f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文
第二十九条　经营者违反本条例第十五条规定，实施商业混淆行为、销售明知或者应知是实施了混淆行为的商品的，由监督检查部门责令停止违法行为，没收实施混淆行为的产品、标签、包装、宣传材料、模具、印版、图纸资料等违法商品。违法经营额五万元以上的，可以并处违法经营额五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，可以并处二十五万元以下的罚款。情节严重的，吊销营业执照。
经营者登记的企业名称违反本条例第十五条规定的，应当自收到行政处罚决定书之日起三十日内办理企业名称变更登记；名称变更前，由原企业登记机关以统一社会信用代码代替其名称。企业逾期未办理变更登记的，企业登记机关将其列入经营异常名录；完成变更登记后，企业登记机关将其移出经营异常名录。
期限余量 · 「自收到行政处罚决定书之日起三十日内」
-/
def left_ff8081817e5815dc017e8f0576a30669 := remaining .day 30
theorem rule_ff8081817e5815dc017e8f0576a30669 (used : Nat) :
    (∃ r : Int, left_ff8081817e5815dc017e8f0576a30669 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e5815dc017e8f0576a30669 .day 29, left_ff8081817e5815dc017e8f0576a30669 .day 30, left_ff8081817e5815dc017e8f0576a30669 .day 31, left_ff8081817e5815dc017e8f0576a30669 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第三十三条　古树名木死亡的，日常养护责任人应当及时报告所在地县（市、区）人民政府古树名木主管部门，古树名木主管部门应当自接到报告之日起十个工作日内组织专业技术人员进行核实、鉴定，查明原因和责任。确系死亡的，按古树名木等级报相应古树名木主管部门注销档案。
死亡的古树名木仍具有重要历史、文化、景观、科研等价值或者重要纪念意义的，经相应主管部门确认后，由县（市、区）人民政府采取措施消除安全隐患后予以保留。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_ff8080816fbc57c1016fd07034da2576 := remaining .workday 10
theorem rule_ff8080816fbc57c1016fd07034da2576 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fd07034da2576 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816fbc57c1016fd07034da2576 .workday 9, left_ff8080816fbc57c1016fd07034da2576 .workday 10, left_ff8080816fbc57c1016fd07034da2576 .workday 11, left_ff8080816fbc57c1016fd07034da2576 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第十条　法人或者非法人组织申请登记司法鉴定机构的，向省司法行政部门提交申请材料。省司法行政部门应当依法受理，自受理申请之日起二十日内完成审核并作出决定。符合条件的予以登记，依法颁发司法鉴定许可证；不符合条件的，不予登记，书面告知申请人并说明理由。
省司法行政部门按照国家规定组织专家评审，所需时间不计入前款规定的期限。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff808181927f0e7b019407000a7425c6 := remaining .day 20
theorem rule_ff808181927f0e7b019407000a7425c6 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019407000a7425c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b019407000a7425c6 .day 19, left_ff808181927f0e7b019407000a7425c6 .day 20, left_ff808181927f0e7b019407000a7425c6 .day 21, left_ff808181927f0e7b019407000a7425c6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第三十九条　制定机关根据书面处理计划或者书面审查意见修改、废止规范性文件的，审查终止。
制定机关根据书面处理计划或者书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人民代表大会常务委员会书面报告有关情况。
期限余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def left_ff80818191d616940191def9ec281c86 := remaining .day 30
theorem rule_ff80818191d616940191def9ec281c86 (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191def9ec281c86 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191d616940191def9ec281c86 .day 29, left_ff80818191d616940191def9ec281c86 .day 30, left_ff80818191d616940191def9ec281c86 .day 31, left_ff80818191d616940191def9ec281c86 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文
第一百零二条　违反本条例规定，向水体以投放化肥、粪便、动物尸体（肢体、内脏）、动物源性饲料等污染水体的方式从事水产养殖的，由地方人民政府生态环境主管部门责令停止违法行为，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a03d455bf13c42 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a03d455bf13c42 (fen : Nat) :
    fine_ff8081819ff54ab801a03d455bf13c42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d455bf13c42 999999, fine_ff8081819ff54ab801a03d455bf13c42 1000000, fine_ff8081819ff54ab801a03d455bf13c42 10000000, fine_ff8081819ff54ab801a03d455bf13c42 10000001) =
    (false, true, true, false) := by decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文
第五十一条　违反本条例第二十二条第二款规定，矿山企业未对尾矿、煤矸石、废石贮存设施采取视频监控措施的，由生态环境主管部门责令限期改正，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a03d76b8a173e8 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a03d76b8a173e8 (fen : Nat) :
    fine_ff8081819ff54a6401a03d76b8a173e8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d76b8a173e8 1999999, fine_ff8081819ff54a6401a03d76b8a173e8 2000000, fine_ff8081819ff54a6401a03d76b8a173e8 10000000, fine_ff8081819ff54a6401a03d76b8a173e8 10000001) =
    (false, true, true, false) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第三十三条　招标人和中标人应当自中标通知书发出之日起30日内，依照招标文件和投标文件订立书面合同，合同中可以约定以国家审计机关依法作出的审计结论作为结算依据。除此以外，招标人和中标人都不得向对方提出招标文件以外的要求。招标人和中标人不得再行订立背离合同实质性内容的其他协议。
招标文件要求中标人提交履约保证金或者其他形式履约担保的，中标人应当提交；拒绝提交的，视为放弃中标项目。招标人要求中标人提供履约保证金或其他形式履约担保的，招标人应当同时向中标人提供工程款支付担保。
招标人不得擅自提高履约保证金，不得强制要求中标人垫付中标项目建设资金。
期限余量 · 「自中标通知书发出之日起30日内」
-/
def left_4028abcc61277793016128209e736242 := remaining .day 30
theorem rule_4028abcc61277793016128209e736242 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128209e736242 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128209e736242 .day 29, left_4028abcc61277793016128209e736242 .day 30, left_4028abcc61277793016128209e736242 .day 31, left_4028abcc61277793016128209e736242 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第五十五条　房地产价格评估机构或者房地产估价师出具虚假或者有重大差错的评估报告的，由发证机关责令限期改正，给予警告，对房地产价格评估机构并处以五万元以上二十万以下罚款，对房地产估价师并处以一万元以上三万元以下罚款，并记入信用档案；情节严重的，吊销资质证书、注册证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128226040644c := inBand 1000000 3000000
theorem rule_4028abcc61277793016128226040644c (fen : Nat) :
    fine_4028abcc61277793016128226040644c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128226040644c 999999, fine_4028abcc61277793016128226040644c 1000000, fine_4028abcc61277793016128226040644c 3000000, fine_4028abcc61277793016128226040644c 3000001) =
    (false, true, true, false) := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文
第二十条　对无权批准、超越权限批准、骗取批准、违反规划批准、违反程序批准等非法占用、征用土地的，自调查终结之日起30日内，宣布批准文件无效，由原批准机关撤销批文、原颁证机关收缴和注销土地使用证书，并由国土资源行政主管部门在当地主要报刊或者通过其他公开的方式予以公告。
期限余量 · 「自调查终结之日起30日内」
-/
def left_4028abcc6127779301612873be7431b1 := remaining .day 30
theorem rule_4028abcc6127779301612873be7431b1 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612873be7431b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612873be7431b1 .day 29, left_4028abcc6127779301612873be7431b1 .day 30, left_4028abcc6127779301612873be7431b1 .day 31, left_4028abcc6127779301612873be7431b1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文
第六十七条　违反本条例第二十三条规定，输油管、加油站、排污管、地下储罐、填埋场和存放或者处理有毒有害物质的地下水池、半地下水池等设施设备的设计、建设、使用，不符合防腐蚀、防渗漏、防挥发等要求的，或者设施设备的所有者和运营者未对设施设备定期开展腐蚀、泄漏检测的，由地方人民政府生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；造成环境污染后果严重的，处二十万元以上二百万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a03d768bf53e4c := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a03d768bf53e4c (fen : Nat) :
    fine_ff8081819ff54ab801a03d768bf53e4c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d768bf53e4c 1999999, fine_ff8081819ff54ab801a03d768bf53e4c 2000000, fine_ff8081819ff54ab801a03d768bf53e4c 20000000, fine_ff8081819ff54ab801a03d768bf53e4c 20000001) =
    (false, true, true, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第四十二条　违反本条例第三十二条规定，地方金融组织及其有关人员拒绝、阻碍现场检查和调查取证的，由省人民政府地方金融主管部门责令改正；拒不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_2c90e5bb6a291f86016a292fe12a0006 := inBand 2000000 10000000
theorem rule_2c90e5bb6a291f86016a292fe12a0006 (fen : Nat) :
    fine_2c90e5bb6a291f86016a292fe12a0006 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016a292fe12a0006 1999999, fine_2c90e5bb6a291f86016a292fe12a0006 2000000, fine_2c90e5bb6a291f86016a292fe12a0006 10000000, fine_2c90e5bb6a291f86016a292fe12a0006 10000001) =
    (false, true, true, false) := by decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文
第六十二条　违反本条例第三十一条第一款规定，建设单位未按照地质灾害危险性评估结论采取有关防灾措施，配套建设地质灾害治理工程的，由县级以上地方人民政府自然资源主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，处十万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181927f0e7b01965d14288d007f := inBand 10000000 50000000
theorem rule_ff808181927f0e7b01965d14288d007f (fen : Nat) :
    fine_ff808181927f0e7b01965d14288d007f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181927f0e7b01965d14288d007f 9999999, fine_ff808181927f0e7b01965d14288d007f 10000000, fine_ff808181927f0e7b01965d14288d007f 50000000, fine_ff808181927f0e7b01965d14288d007f 50000001) =
    (false, true, true, false) := by decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文
第三十一条　违反本条例规定，未进行地质环境影响评价的，由县级以上地质矿产行政主管部门责令限期改正；逾期不改正的，处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc612777930161287f9eb239a7 := inBand 1000000 5000000
theorem rule_4028abcc612777930161287f9eb239a7 (fen : Nat) :
    fine_4028abcc612777930161287f9eb239a7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161287f9eb239a7 999999, fine_4028abcc612777930161287f9eb239a7 1000000, fine_4028abcc612777930161287f9eb239a7 5000000, fine_4028abcc612777930161287f9eb239a7 5000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十八条　违反本条例第三十九条规定，占用公共道路和公共场所从事车辆修理、清洗、装饰和再生资源回收的，责令改正，恢复原状，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a03d45a7c44678 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a03d45a7c44678 (fen : Nat) :
    fine_ff8081819ff541ea01a03d45a7c44678 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d45a7c44678 49999, fine_ff8081819ff541ea01a03d45a7c44678 50000, fine_ff8081819ff541ea01a03d45a7c44678 200000, fine_ff8081819ff541ea01a03d45a7c44678 200001) =
    (false, true, true, false) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第三十五条　规划许可机关应当自作出规划许可决定之日起十五日内，将许可内容在政府门户网站向社会公布。
建设单位或者个人应当将规划许可的内容在建设项目现场向社会公布。
期限余量 · 「自作出规划许可决定之日起十五日内」
-/
def left_4028abcc61277793016128253d586799 := remaining .day 15
theorem rule_4028abcc61277793016128253d586799 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128253d586799 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128253d586799 .day 14, left_4028abcc61277793016128253d586799 .day 15, left_4028abcc61277793016128253d586799 .day 16, left_4028abcc61277793016128253d586799 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第四十一条　新增或者超过水表额定流量需要增加用水量的用户，应当向城市供水企业提出用水申请，城市供水企业自接到申请之日起五个工作日内答复。不予办理的，应当书面说明理由。
用户需要水表分户、移表，扩大供水范围，终止用水，变更户名或者用水性质的，应当向城市供水企业申请办理相关手续。
期限余量 · 「自接到申请之日起五个工作日内」
-/
def left_ff80818199e72c4f019a24cba6e971aa := remaining .workday 5
theorem rule_ff80818199e72c4f019a24cba6e971aa (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a24cba6e971aa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818199e72c4f019a24cba6e971aa .workday 4, left_ff80818199e72c4f019a24cba6e971aa .workday 5, left_ff80818199e72c4f019a24cba6e971aa .workday 6, left_ff80818199e72c4f019a24cba6e971aa .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文
第四十五条　当事人对行政处罚决定不服的，可以自接到处罚通知之日起六十日内，向作出处罚决定机关的上一级机关申请复议；对复议决定不服的，可以自接到复议决定之日起十五日内向人民法院起诉。当事人也可以直接向人民法院起诉。逾期不申请复议或者不向人民法院起诉又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
期限余量 · 「自接到处罚通知之日起六十日内」
-/
def left_2c90e5bb64fa831301656ad254860772 := remaining .day 60
theorem rule_2c90e5bb64fa831301656ad254860772 (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301656ad254860772 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_2c90e5bb64fa831301656ad254860772 .day 59, left_2c90e5bb64fa831301656ad254860772 .day 60, left_2c90e5bb64fa831301656ad254860772 .day 61, left_2c90e5bb64fa831301656ad254860772 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第十八条　对登记参加选举的居民名单、户的代表或者新一届居民代表名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819aedd494019b2b5086ca2e72 := remaining .day 5
theorem rule_ff8081819aedd494019b2b5086ca2e72 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b2b5086ca2e72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819aedd494019b2b5086ca2e72 .day 4, left_ff8081819aedd494019b2b5086ca2e72 .day 5, left_ff8081819aedd494019b2b5086ca2e72 .day 6, left_ff8081819aedd494019b2b5086ca2e72 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文
第三十九条　执法部门和相关部门应当建立健全城市管理、执法信息互通共享机制。执法部门应当将行政处罚情况以及需要相关部门对当事人的违法行为处理的建议等通报相关部门；相关部门应当将涉及城市管理行政执法事项的行政许可和在行政管理过程中发现的违法行为需要执法部门处罚的，及时通报执法部门。执法部门和相关部门意见不一致的，报请本级人民政府决定。
执法部门作出的重大行政处罚决定，应当在作出处罚决定后15日内将行政处罚决定书报送本级人民政府法制机构备案，同时抄送相关部门。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016127f4e9a7350c := remaining .day 15
theorem rule_4028abcc61277793016127f4e9a7350c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f4e9a7350c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f4e9a7350c .day 14, left_4028abcc61277793016127f4e9a7350c .day 15, left_4028abcc61277793016127f4e9a7350c .day 16, left_4028abcc61277793016127f4e9a7350c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文
第四十一条　违反本条例第九条第一款，建设单位未组织相关行业注册执业专家进行建设规模和工艺设计评审，造成投资损失的，由城镇排水主管部门责令改正，并可处以十万元以上三十万元以下的罚款。
相关行业注册执业专家因评审意见过错造成质量事故的；勘察设计单位因设计过错造成质量事故的，依照《建设工程质量管理条例》和《勘察设计注册工程师管理规定》相关规定予以处罚。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a03d79c6ba3e7d := inBand 10000000 30000000
theorem rule_ff8081819ff54ab801a03d79c6ba3e7d (fen : Nat) :
    fine_ff8081819ff54ab801a03d79c6ba3e7d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d79c6ba3e7d 9999999, fine_ff8081819ff54ab801a03d79c6ba3e7d 10000000, fine_ff8081819ff54ab801a03d79c6ba3e7d 30000000, fine_ff8081819ff54ab801a03d79c6ba3e7d 30000001) =
    (false, true, true, false) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第二十一条　符合本条例第十七条、第十八条规定条件，申请从事基层法律服务工作的人员，由拟聘用的基层法律服务所向县（市、区）人民政府司法行政部门提交执业申请材料，县（市、区）人民政府司法行政部门应当自受理之日起二十日内予以审查，并将审查意见和全部申请材料报送设区的市（自治州）人民政府司法行政部门审核。
设区的市（自治州）人民政府司法行政部门应当自收到报送材料之日起十日内予以审核，作出是否准予执业的决定。准予执业的，颁发由司法部统一制作的基层法律服务工作者执业证；不准予执业的，应当书面通知申请人并说明理由。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff8081817a6bd42f017a74b828390657 := remaining .day 20
theorem rule_ff8081817a6bd42f017a74b828390657 (used : Nat) :
    (∃ r : Int, left_ff8081817a6bd42f017a74b828390657 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817a6bd42f017a74b828390657 .day 19, left_ff8081817a6bd42f017a74b828390657 .day 20, left_ff8081817a6bd42f017a74b828390657 .day 21, left_ff8081817a6bd42f017a74b828390657 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文
第五十八条　违反本条例规定，项目法人或者项目主管部门擅自调整或者修改移民安置规划大纲、移民安置规划的，由省人民政府或者省人民政府移民管理机构责令改正；情节轻微的，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上三十万元以下罚款；情节特别严重的，处三十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三十万元以上五十万元以下罚款」
-/
def fine_4028abcc61277793016128154f245607 := inBand 30000000 50000000
theorem rule_4028abcc61277793016128154f245607 (fen : Nat) :
    fine_4028abcc61277793016128154f245607 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016128154f245607 29999999, fine_4028abcc61277793016128154f245607 30000000, fine_4028abcc61277793016128154f245607 50000000, fine_4028abcc61277793016128154f245607 50000001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十九条　违反本条例第六十条第二款规定的，由县级以上地方人民政府确定的监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a03d7649e44809 := inBand 500000 5000000
theorem rule_ff8081819ff541ea01a03d7649e44809 (fen : Nat) :
    fine_ff8081819ff541ea01a03d7649e44809 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d7649e44809 499999, fine_ff8081819ff541ea01a03d7649e44809 500000, fine_ff8081819ff541ea01a03d7649e44809 5000000, fine_ff8081819ff541ea01a03d7649e44809 5000001) =
    (false, true, true, false) := by decide

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文
第六十三条　违反本条例第二十七条第一款规定，在大熊猫国家公园内开展建设活动，施工结束后，建设单位、施工单位未及时清理场地的，由管理机构责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818a1cb709018a218df75016bb := inBand 1000000 5000000
theorem rule_ff8081818a1cb709018a218df75016bb (fen : Nat) :
    fine_ff8081818a1cb709018a218df75016bb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818a1cb709018a218df75016bb 999999, fine_ff8081818a1cb709018a218df75016bb 1000000, fine_ff8081818a1cb709018a218df75016bb 5000000, fine_ff8081818a1cb709018a218df75016bb 5000001) =
    (false, true, true, false) := by decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文
第三十七条　违反本条例第十九条第三款规定的，责令赔偿损失，限期恢复原状；可处100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_4028abcc61277793016128456ee604b7 := inBand 10000 50000
theorem rule_4028abcc61277793016128456ee604b7 (fen : Nat) :
    fine_4028abcc61277793016128456ee604b7 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016128456ee604b7 9999, fine_4028abcc61277793016128456ee604b7 10000, fine_4028abcc61277793016128456ee604b7 50000, fine_4028abcc61277793016128456ee604b7 50001) =
    (false, true, true, false) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第十一条　解散、关闭、破产或者被撤销的单位，应自公告之日起15日内通知劳动保障行政部门及其失业保险经办机构参加清算。
依法破产终结或者被注销、吊销营业执照、撤销法人登记的单位，当月起停止缴纳失业保险费。
期限余量 · 「自公告之日起15日内」
-/
def left_4028abcc61277793016128252cf96785 := remaining .day 15
theorem rule_4028abcc61277793016128252cf96785 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128252cf96785 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128252cf96785 .day 14, left_4028abcc61277793016128252cf96785 .day 15, left_4028abcc61277793016128252cf96785 .day 16, left_4028abcc61277793016128252cf96785 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十三条　特种作业培训机构违反本条例第二十二条规定的，责令停止培训活动，没收违法所得，可并处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161281657425718 := inBand 2000000 5000000
theorem rule_4028abcc612777930161281657425718 (fen : Nat) :
    fine_4028abcc612777930161281657425718 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281657425718 1999999, fine_4028abcc612777930161281657425718 2000000, fine_4028abcc612777930161281657425718 5000000, fine_4028abcc612777930161281657425718 5000001) =
    (false, true, true, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第五十三条　宗教团体、宗教院校和寺观教堂编印、发送宗教内部资料性出版物及其他宗教用品，应当经全省性宗教团体出具审核意见，将申请材料报省人民政府宗教事务部门，省人民政府宗教事务部门自受理申请之日起二十日内，作出批准或者不予批准的决定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8080816fbc57c1016fcc8525e6222e := remaining .day 20
theorem rule_ff8080816fbc57c1016fcc8525e6222e (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcc8525e6222e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816fbc57c1016fcc8525e6222e .day 19, left_ff8080816fbc57c1016fcc8525e6222e .day 20, left_ff8080816fbc57c1016fcc8525e6222e .day 21, left_ff8080816fbc57c1016fcc8525e6222e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文
第十二条　射钉器材生产、销售、使用单位应当加强安全管理，按照国家有关规定建立健全射钉器材流向信息登记、安全管理等制度，发生射钉器材被盗、丢失或者其他流失情形的，应当立即向公安机关报告。射钉器材生产、销售单位，应当自射钉器材销售之日起七日内通过公安机关信息平台登记上传射钉器材有关流向信息。
期限余量 · 「自射钉器材销售之日起七日内」
-/
def left_ff808181971b83ab0197c021c97b2f4b := remaining .day 7
theorem rule_ff808181971b83ab0197c021c97b2f4b (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197c021c97b2f4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181971b83ab0197c021c97b2f4b .day 6, left_ff808181971b83ab0197c021c97b2f4b .day 7, left_ff808181971b83ab0197c021c97b2f4b .day 8, left_ff808181971b83ab0197c021c97b2f4b .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文
第三十七条　用人单位应当自录用劳动者之日起三十日内，以及与劳动者解除或者终止劳动关系之日起十五日内，到所在地公共就业创业服务管理机构或者基层公共就业创业服务平台办理登记手续。
个体经营或者灵活就业的劳动者，由本人到所在地公共就业创业服务管理机构或者基层公共就业创业服务平台办理就业登记手续。
在法定劳动年龄内、有劳动能力、有就业意愿、处于无业状态的城镇常住人员，可以到常住地的公共就业创业服务管理机构或者基层公共就业创业服务平台办理失业登记。
期限余量 · 「自录用劳动者之日起三十日内」
-/
def left_4028abcc612777930161281f3d1c60aa := remaining .day 30
theorem rule_4028abcc612777930161281f3d1c60aa (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281f3d1c60aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281f3d1c60aa .day 29, left_4028abcc612777930161281f3d1c60aa .day 30, left_4028abcc612777930161281f3d1c60aa .day 31, left_4028abcc612777930161281f3d1c60aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第十九条　社会保险行政部门应当自受理工伤认定申请之日起六十日内作出工伤认定的决定。对受理的事实清楚、权利义务明确的工伤认定申请，应当自受理工伤认定申请之日起十五日内作出工伤认定的决定。
期限余量 · 「自受理工伤认定申请之日起六十日内」
-/
def left_ff80808174915f36017494cbd7bf0187 := remaining .day 60
theorem rule_ff80808174915f36017494cbd7bf0187 (used : Nat) :
    (∃ r : Int, left_ff80808174915f36017494cbd7bf0187 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808174915f36017494cbd7bf0187 .day 59, left_ff80808174915f36017494cbd7bf0187 .day 60, left_ff80808174915f36017494cbd7bf0187 .day 61, left_ff80808174915f36017494cbd7bf0187 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文
第三十五条　违反本条例第二十二条规定，擅自开办视听点播业务的，由县级以上人民政府广播电视行政部门没收点播设备和违法听得，并处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc6127779301612874981f3282 := inBand 100000 500000
theorem rule_4028abcc6127779301612874981f3282 (fen : Nat) :
    fine_4028abcc6127779301612874981f3282 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612874981f3282 99999, fine_4028abcc6127779301612874981f3282 100000, fine_4028abcc6127779301612874981f3282 500000, fine_4028abcc6127779301612874981f3282 500001) =
    (false, true, true, false) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文
第十条　从事建筑活动的企事业单位应当在资质证书许可的范围内从事建筑活动。
从事建筑活动的企事业单位合并、分立、解散等，应当于变更后三十日内，向原核发资质证书的部门办理变更或者注销手续。
期限余量 · 「三十日内」
-/
def left_ff8081817d5567ce017d753bc9071afe := remaining .day 30
theorem rule_ff8081817d5567ce017d753bc9071afe (used : Nat) :
    (∃ r : Int, left_ff8081817d5567ce017d753bc9071afe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817d5567ce017d753bc9071afe .day 29, left_ff8081817d5567ce017d753bc9071afe .day 30, left_ff8081817d5567ce017d753bc9071afe .day 31, left_ff8081817d5567ce017d753bc9071afe .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文
第三十三条　应征公民拒绝、逃避征集服现役的，由征集地县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府依法强制其履行兵役义务，并处二千元以上一万元以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819aedd759019b2b48dae05181 := inBand 200000 1000000
theorem rule_ff8081819aedd759019b2b48dae05181 (fen : Nat) :
    fine_ff8081819aedd759019b2b48dae05181 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819aedd759019b2b48dae05181 199999, fine_ff8081819aedd759019b2b48dae05181 200000, fine_ff8081819aedd759019b2b48dae05181 1000000, fine_ff8081819aedd759019b2b48dae05181 1000001) =
    (false, true, true, false) := by decide

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文
第十二条　技术合同认定登记按照自愿原则，实行一次登记制度。
申请技术合同认定登记的，当事人应当持合同原件向技术合同认定登记机构提出。技术合同认定登记机构按照有关规定进行审查，在收到申请之日起15日内，对符合认定登记条件的予以认定登记并出具认定登记证明；对不符合认定登记条件的不予认定登记并书面说明理由。当事人对不予认定登记有异议的，可以向科学技术行政部门申请复核，科学技术行政部门应当及时作出复核决定。对复核决定不服的，可以依法申请行政复议或者提起行政诉讼。
技术合同认定登记由行业组织或者科技中介机构承担。
技术合同认定登记机构应当为登记人保守技术秘密和商业秘密。
技术合同认定登记按照物价部门核定的收费标准收费。
技术合同认定登记办法和认定登记机构的管理办法，由省人民政府制定。
期限余量 · 「15日内」
-/
def left_4028abcc612777930161281665c95722 := remaining .day 15
theorem rule_4028abcc612777930161281665c95722 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281665c95722 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161281665c95722 .day 14, left_4028abcc612777930161281665c95722 .day 15, left_4028abcc612777930161281665c95722 .day 16, left_4028abcc612777930161281665c95722 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文
第二十八条　勘察、设计、施工、监理、供货等单位和个人以虚报、冒领、关联交易等手段骗取政府投资建设项目资金的，审计机关应当责令被审计单位予以追回，给予警告，没收违法所得，并处骗取资金百分之十以上百分之五十以下的罚款，对其直接负责的主管人员和其他直接责任人员处以三千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128914b8047f4 := inBand 300000 5000000
theorem rule_4028abcc61277793016128914b8047f4 (fen : Nat) :
    fine_4028abcc61277793016128914b8047f4 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128914b8047f4 299999, fine_4028abcc61277793016128914b8047f4 300000, fine_4028abcc61277793016128914b8047f4 5000000, fine_4028abcc61277793016128914b8047f4 5000001) =
    (false, true, true, false) := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文
第二十七条　专项督导或者综合督导应当按照以下要求实施：
（一）教育督导机构应当事先确定督导事项，成立由三名以上督学组成的督导组；
（二）教育督导机构应当根据需要，公布督导事项，并事先向被督导单位发出书面督导通知；
（三）教育督导机构可以要求被督导单位组织自评，被督导单位应当按照要求进行自评，并提交自评报告；地方人民政府的自评报告还应当在其政府网站和教育行政部门网站上向社会公开；
（四）督导组可以通过网络、报刊等公开征求社会公众的意见，开展满意度调查；
（五）督导组应当对被督导单位进行现场考察，采取分别召开座谈会、发放问卷等形式公开听取学生、教师、家长及公众对被督导单位的意见；
（六）督导组应当对被督导单位的自评报告、现场考察情况和公众意见进行评议，形成初步督导意见，及时反馈被督导单位；
（七）被督导单位对初步督导意见有异议的，可以自收到初步督导意见之日起五个工作日内向督导组或者教育督导机构提交书面申辩意见；
（八）教育督导机构应当根据督导组的初步督导意见，综合分析被督导单位的申辩意见，自作出初步督导意见或者收到被督导单位的申辩意见之日起三十日内向被督导单位发出督导意见书；
（九）教育督导机构作出的督导意见书应当就督导事项对被督导单位作出客观公正的评价，对存在的问题，应当向被督导单位提出限期整改要求和建议；被督导单位应当根据督导意见书提出的问题、整改期限和要求进行整改，并将整改情况报告教育督导机构；教育督导机构应当对整改情况进行核查和跟踪督导；
（十）教育督导机构应当在专项督导或者综合督导结束后，向本级人民政府提交督导报告，并将督导报告报上一级教育督导机构备案。
期限余量 · 「自作出初步督导意见或者收到被督导单位的申辩意见之日起三十日内」
-/
def left_2c90e5bb64fa831301656ae0a2ed07ab := remaining .day 30
theorem rule_2c90e5bb64fa831301656ae0a2ed07ab (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301656ae0a2ed07ab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb64fa831301656ae0a2ed07ab .day 29, left_2c90e5bb64fa831301656ae0a2ed07ab .day 30, left_2c90e5bb64fa831301656ae0a2ed07ab .day 31, left_2c90e5bb64fa831301656ae0a2ed07ab .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第二十八条　违反本条例第十七条第一款规定，由县级以上地方人民政府住房城乡建设行政主管部门对建设单位、设计单位、施工图审查机构、施工单位、工程监理单位分别处二万元以上五万元以下的罚款；情节严重的，分别处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161282557fa67b5 := inBand 2000000 5000000
theorem rule_4028abcc612777930161282557fa67b5 (fen : Nat) :
    fine_4028abcc612777930161282557fa67b5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282557fa67b5 1999999, fine_4028abcc612777930161282557fa67b5 2000000, fine_4028abcc612777930161282557fa67b5 5000000, fine_4028abcc612777930161282557fa67b5 5000001) =
    (false, true, true, false) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文
第二十四条　政务部门和公共服务组织需要获取无条件共享公共数据的，可以通过共享平台直接获取；需要获取有条件共享公共数据的，应当通过共享平台向本级数据管理机构提出共享申请，并列明理由、依据、用途等。
数据管理机构应当自收到申请之日起五个工作日内依据数据共享目录予以答复，可共享的，应当予以共享；不可共享的，应当说明理由，并提供依据；不能确定能否共享的，答复期限可以延长五个工作日，并应当通过平台向数据提供单位征求是否共享。
数据提供单位应当在三个工作日内答复数据管理机构，同意共享的，数据管理机构应当在两个工作日内予以共享；不同意共享的，应当说明理由，数据管理机构应当在两个工作日内完成审核，并告知数据申请单位。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff808181857bca5e01859b104e725a8e := remaining .workday 5
theorem rule_ff808181857bca5e01859b104e725a8e (used : Nat) :
    (∃ r : Int, left_ff808181857bca5e01859b104e725a8e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181857bca5e01859b104e725a8e .workday 4, left_ff808181857bca5e01859b104e725a8e .workday 5, left_ff808181857bca5e01859b104e725a8e .workday 6, left_ff808181857bca5e01859b104e725a8e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第一百零三条　违反本条例第五十五条第二款规定，在规定的禁止范围内设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所，由文化和旅游、市场监督管理、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff80818191d616940191df01d67c1d14 := inBand 5000000 50000000
theorem rule_ff80818191d616940191df01d67c1d14 (fen : Nat) :
    fine_ff80818191d616940191df01d67c1d14 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818191d616940191df01d67c1d14 4999999, fine_ff80818191d616940191df01d67c1d14 5000000, fine_ff80818191d616940191df01d67c1d14 50000000, fine_ff80818191d616940191df01d67c1d14 50000001) =
    (false, true, true, false) := by decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文
第十七条　村民或者村务公开监督小组对村民委员会的答复有异议的，由村民会议或者村民代表会议讨论决定；也可以向乡（镇）人民政府或者县级人民政府及其有关部门提出异议。乡（镇）人民政府或者县级人民政府及其有关部门应当在收到申请之日起20日内调查处理并予以答复。
期限余量 · 「20日内」
-/
def left_4028abcc6127779301612823e4f8660b := remaining .day 20
theorem rule_4028abcc6127779301612823e4f8660b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612823e4f8660b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612823e4f8660b .day 19, left_4028abcc6127779301612823e4f8660b .day 20, left_4028abcc6127779301612823e4f8660b .day 21, left_4028abcc6127779301612823e4f8660b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第二十条　对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会提出申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819aedd63e019b2b5ef2542e64 := remaining .day 5
theorem rule_ff8081819aedd63e019b2b5ef2542e64 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b2b5ef2542e64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819aedd63e019b2b5ef2542e64 .day 4, left_ff8081819aedd63e019b2b5ef2542e64 .day 5, left_ff8081819aedd63e019b2b5ef2542e64 .day 6, left_ff8081819aedd63e019b2b5ef2542e64 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第五十三条　供水单位违反本条例第三十四条规定，供水单位擅自停止营运的，由县级以上地方人民政府水行政主管部门责令限期恢复营运，并对供水单位处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612813204e53ab := inBand 1000000 5000000
theorem rule_4028abcc6127779301612813204e53ab (fen : Nat) :
    fine_4028abcc6127779301612813204e53ab fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612813204e53ab 999999, fine_4028abcc6127779301612813204e53ab 1000000, fine_4028abcc6127779301612813204e53ab 5000000, fine_4028abcc6127779301612813204e53ab 5000001) =
    (false, true, true, false) := by decide

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文
第四十三条　有下列行为之一的，由县级人民政府建设行政主管部门责令停止设计或施工、限期改正，并可对主要责任人处以1000元以上5000元以下的罚款：
（一）无证或者越级承担设计、施工任务的；
（二）不按设计图纸施工或者擅自修改设计图纸的；
（三）不按有关技术规定设计、施工或者使用不符合工程质量要求的建筑材料和建筑构件的。
造成工程质量事故和伤亡事故的，除赔偿直接经济损失外，并可对设计、施工单位处以造成直接损失金额1倍以下的罚款；情节严重的，由原发证机关吊销设计或者施工资质证书；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc61277793016128732275311b := inBand 100000 500000
theorem rule_4028abcc61277793016128732275311b (fen : Nat) :
    fine_4028abcc61277793016128732275311b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016128732275311b 99999, fine_4028abcc61277793016128732275311b 100000, fine_4028abcc61277793016128732275311b 500000, fine_4028abcc61277793016128732275311b 500001) =
    (false, true, true, false) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第二十七条　设置的公共信息标志不符合强制性标准的，由县级以上标准化行政主管部门责令限期改正，逾期不改正的，处以500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_4028abcc6127779301612873e4ad31d4 := inBand 50000 200000
theorem rule_4028abcc6127779301612873e4ad31d4 (fen : Nat) :
    fine_4028abcc6127779301612873e4ad31d4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612873e4ad31d4 49999, fine_4028abcc6127779301612873e4ad31d4 50000, fine_4028abcc6127779301612873e4ad31d4 200000, fine_4028abcc6127779301612873e4ad31d4 200001) =
    (false, true, true, false) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文
第四十四条　违反本条例规定，破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带等设施设备的，依法赔偿损失，由县级以上地方人民政府林业行政主管部门责令停止违法行为，对个人并处五百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161282539616794 := inBand 1000000 3000000
theorem rule_4028abcc612777930161282539616794 (fen : Nat) :
    fine_4028abcc612777930161282539616794 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161282539616794 999999, fine_4028abcc612777930161282539616794 1000000, fine_4028abcc612777930161282539616794 3000000, fine_4028abcc612777930161282539616794 3000001) =
    (false, true, true, false) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文
第三十六条　不按要求处理被污染的包装材料、运载工具、场地、仓库的，由植物检疫机构责令纠正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a03d7aab7f3e9c := inBand 50000 500000
theorem rule_ff8081819ff54ab801a03d7aab7f3e9c (fen : Nat) :
    fine_ff8081819ff54ab801a03d7aab7f3e9c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d7aab7f3e9c 49999, fine_ff8081819ff54ab801a03d7aab7f3e9c 50000, fine_ff8081819ff54ab801a03d7aab7f3e9c 500000, fine_ff8081819ff54ab801a03d7aab7f3e9c 500001) =
    (false, true, true, false) := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文
第二十五条　违反本条例第十八、十九、二十、二十一条规定的，由空中交通管制部门会同县级以上人民政府主管部门责令停止违法行为，逾期未改者，对单位或个人给予警告或者处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc6127779301612817b339584b := inBand 100000 500000
theorem rule_4028abcc6127779301612817b339584b (fen : Nat) :
    fine_4028abcc6127779301612817b339584b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612817b339584b 99999, fine_4028abcc6127779301612817b339584b 100000, fine_4028abcc6127779301612817b339584b 500000, fine_4028abcc6127779301612817b339584b 500001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第六十三条　违反本条例第三十五条、第三十六条规定的，由县级以上航务海事管理机构、航道管理机构责令其限期改正，有违法所得的，没收其违法所得，并处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_4028abcc612777930161288428de3c5d := inBand 500000 5000000
theorem rule_4028abcc612777930161288428de3c5d (fen : Nat) :
    fine_4028abcc612777930161288428de3c5d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288428de3c5d 499999, fine_4028abcc612777930161288428de3c5d 500000, fine_4028abcc612777930161288428de3c5d 5000000, fine_4028abcc612777930161288428de3c5d 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十二条　违反本条例第二十八条规定的，由水行政主管部门责令停止违法行为，处一万元以上五万元以下的罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a03d7a1407484d := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a03d7a1407484d (fen : Nat) :
    fine_ff8081819ff541ea01a03d7a1407484d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d7a1407484d 999999, fine_ff8081819ff541ea01a03d7a1407484d 1000000, fine_ff8081819ff541ea01a03d7a1407484d 5000000, fine_ff8081819ff541ea01a03d7a1407484d 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文
第三十九条　违反本条例第二十七条规定的，承担水文情报任务的水文测站、水利水电等水工程管理单位，未按国家和省规定报送有关水文情报或水工程调度信息的，由县级以上地方人民政府水行政主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181857bbb7601859b21d4453ed0 := inBand 1000000 3000000
theorem rule_ff808181857bbb7601859b21d4453ed0 (fen : Nat) :
    fine_ff808181857bbb7601859b21d4453ed0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181857bbb7601859b21d4453ed0 999999, fine_ff808181857bbb7601859b21d4453ed0 1000000, fine_ff808181857bbb7601859b21d4453ed0 3000000, fine_ff808181857bbb7601859b21d4453ed0 3000001) =
    (false, true, true, false) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文
第五十五条　违反本条例的规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由县级以上地方各级人民政府有关部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a03d2d20223b81 := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a03d2d20223b81 (fen : Nat) :
    fine_ff8081819ff54ab801a03d2d20223b81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d2d20223b81 4999999, fine_ff8081819ff54ab801a03d2d20223b81 5000000, fine_ff8081819ff54ab801a03d2d20223b81 10000000, fine_ff8081819ff54ab801a03d2d20223b81 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文
第四十五条　违反本条例规定，由县级以上人民政府交通行政主管部门的航务管理机构按下列规定处理：
（一）违反第五条第二款，未按国家规定缴纳水路交通规费的，责令限期补缴，并按日加收应缴纳金额5‰滞纳金；逾期不补缴的，处应缴纳金额1倍以上3倍以下罚款；
（二）违反第六条规定的，责令停止违法行为，没收其非法所得、没收三无船舶；
（三）违反第七条、第八条、第九条、第十条、第十二条、第二十四条规定的，责令改正，处1000元以上1万元以下罚款；
（四）违反第二十六条规定的，责令改正，处5000元以上2万元以下罚款；
（五）违反第三十条第二款、第三十一条、第三十二条、第三十四条第二款规定的，责令改正，处500元以上2000元以下罚款，对违反第三十一条、第三十二条的可以扣押其船舶。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016128856ee83d4e := inBand 100000 1000000
theorem rule_4028abcc61277793016128856ee83d4e (fen : Nat) :
    fine_4028abcc61277793016128856ee83d4e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128856ee83d4e 99999, fine_4028abcc61277793016128856ee83d4e 100000, fine_4028abcc61277793016128856ee83d4e 1000000, fine_4028abcc61277793016128856ee83d4e 1000001) =
    (false, true, true, false) := by decide

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文
第五十九条　违反本条例第四十三条第二款规定，擅自改变、破坏饮用水水源保护区地理界标、警示标志或者隔离设施的，由地方人民政府生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54a6401a03d75834673bb := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a03d75834673bb (fen : Nat) :
    fine_ff8081819ff54a6401a03d75834673bb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d75834673bb 199999, fine_ff8081819ff54a6401a03d75834673bb 200000, fine_ff8081819ff54a6401a03d75834673bb 2000000, fine_ff8081819ff54a6401a03d75834673bb 2000001) =
    (false, true, true, false) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文
第三十八条　违反本条例第二十九条第三款规定，采砂船舶、机具在禁采期未按照指定地点停泊、停放或者擅自离开指定地点的，由县级以上地方人民政府航务（海事）管理机构责令限期改正，并处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161281ef5c5605a := inBand 500000 3000000
theorem rule_4028abcc612777930161281ef5c5605a (fen : Nat) :
    fine_4028abcc612777930161281ef5c5605a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281ef5c5605a 499999, fine_4028abcc612777930161281ef5c5605a 500000, fine_4028abcc612777930161281ef5c5605a 3000000, fine_4028abcc612777930161281ef5c5605a 3000001) =
    (false, true, true, false) := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文
第十五条　人民法院、人民检察院、公安机关发现有应当通知法律援助机构指派律师的情形的，应当自发现之日起三日内通知。
期限余量 · 「自发现之日起三日内」
-/
def left_ff808181927f0e7b0192b32afa95762a := remaining .day 3
theorem rule_ff808181927f0e7b0192b32afa95762a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192b32afa95762a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f0e7b0192b32afa95762a .day 2, left_ff808181927f0e7b0192b32afa95762a .day 3, left_ff808181927f0e7b0192b32afa95762a .day 4, left_ff808181927f0e7b0192b32afa95762a .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文
第四十八条　违反本条例第二十八条第三款规定，无偿使用测绘成果的单位将测绘成果用于营利活动的，由县级以上地方人民政府测绘地理信息主管部门责令限期改正，没收违法所得，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080817321d55601735015415a1c7c := inBand 1000000 10000000
theorem rule_ff8080817321d55601735015415a1c7c (fen : Nat) :
    fine_ff8080817321d55601735015415a1c7c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080817321d55601735015415a1c7c 999999, fine_ff8080817321d55601735015415a1c7c 1000000, fine_ff8080817321d55601735015415a1c7c 10000000, fine_ff8080817321d55601735015415a1c7c 10000001) =
    (false, true, true, false) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第二十一条　国家规定、行业规则规定或者双方约定包退、包换、包修（以下简称"三包"）的商品，经营者在出售时应当向消费者出具"三包"凭证。"三包"凭证应当明确双方的权利、义务，并确定具备条件的维修者。
实行"三包"的商品售出后，有下列情形之一的，经营者应当履行以下义务：
（一）商品有质量问题的，自出售之日起七日内，经营者应当予以退货并按商品的发票金额一次性退款；十五日内发生质量问题的，应当根据消费者的要求免费予以更换或者修理；
（二）超出十五日但在保修期限内，无法修复的或者经两次以上修理仍不能正常使用的商品，经营者应当免费为消费者调换同型号、同规格的商品；如无同型号、同规格商品的，经协商一致，可以调换其他型号、规格的商品，协商达不成一致的，应当根据消费者的要求退货，一次性退还货款，不得收取任何费用。
（三）对实行"三包"的大件商品，应当由经营者负责修理、更换、退货的，在"三包"期限内，经营者应当上门服务或者负责运送；经营者要求消费者运送的，经营者应当承担运输和往返的合理费用；
（四）超过规定修理期限的，应当根据消费者的要求提供同种商品免费使用至交付修理物时；
（五）经营者对消费者提出的修理、重作、更换、退货、赔偿损失的要求，应当在接到要求之日起二十日内或者双方约定的期限内履行义务，不得无故拖延或者无理拒绝。
经营者与消费者可以约定其他"三包"方式。经营者承诺的内容比国家规定、行业规则更有利于消费者的，从其承诺。
期限余量 · 「自出售之日起七日内」
-/
def left_4028abcc6127779301612887dd933f33 := remaining .day 7
theorem rule_4028abcc6127779301612887dd933f33 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612887dd933f33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612887dd933f33 .day 6, left_4028abcc6127779301612887dd933f33 .day 7, left_4028abcc6127779301612887dd933f33 .day 8, left_4028abcc6127779301612887dd933f33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第六十九条　违反本条例第十九条第一款第四项、第五项规定，物业服务人未履行消防安全职责的，由消防救援部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff80818191d616940191df0cbfff1da7 := inBand 500000 5000000
theorem rule_ff80818191d616940191df0cbfff1da7 (fen : Nat) :
    fine_ff80818191d616940191df0cbfff1da7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818191d616940191df0cbfff1da7 499999, fine_ff80818191d616940191df0cbfff1da7 500000, fine_ff80818191d616940191df0cbfff1da7 5000000, fine_ff80818191d616940191df0cbfff1da7 5000001) =
    (false, true, true, false) := by decide

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文
第十九条　办案机关收到价格鉴证结论书后，应当依法将结论书告知涉案财物当事人。涉案财物当事人对价格鉴证结论有异议的，自接到价格鉴证结论书之日起五个工作日内，可申请办案机关提出补充鉴证、重新鉴证或复核裁定；办案机关确认异议理由成立的，应当自收到申请之日起五个工作日内，向原价格鉴证机构提出补充鉴证或向上一级价格鉴证机构提出重新鉴证，也可向具备复核裁定资质的机构提出复核裁定。
办案机关对价格鉴证结论有异议的，自接到价格鉴证结论书之日起十个工作日内，可向原价格鉴证机构提出补充鉴证或向上一级价格鉴证机构提出重新鉴证，也可向具备复核裁定资质的机构提出复核裁定。
价格鉴证机构或复核裁定机构应当在受理补充鉴证、重新鉴证或复核裁定之日起十五个工作日内，作出补充鉴证或重新鉴证结论书或复核裁定结论书，并送交办案机关。与办案机关另有约定的从其约定；法律、法规另有规定的从其规定。
期限余量 · 「自接到价格鉴证结论书之日起五个工作日内」
-/
def left_4028abcc612777930161288518ed3d0a := remaining .workday 5
theorem rule_4028abcc612777930161288518ed3d0a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288518ed3d0a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161288518ed3d0a .workday 4, left_4028abcc612777930161288518ed3d0a .workday 5, left_4028abcc612777930161288518ed3d0a .workday 6, left_4028abcc612777930161288518ed3d0a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第二十八条　在港区内因工程建设等确需进行采掘、爆破等活动的，必须采取相应的安全保护措施，并报港口所在地的港口行政管理部门批准，港口行政管理部门应当自收到申请之日起30日内作出批准或者不批准的决定，并书面通知申请人。依照有关水上交通安全的法律、行政法规的规定，须经海事管理机构批准的，还应当报经海事管理机构批准。
建设桥梁、水底隧道、水电站等可能影响港口水文条件变化的工程项目，建设单位应当进行通航论证和通航安全评估。负责审批该项目的部门应当事先征求港口行政管理部门的意见。
期限余量 · 「自收到申请之日起30日内」
-/
def left_4028abcc6127779301612821190562cb := remaining .day 30
theorem rule_4028abcc6127779301612821190562cb (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612821190562cb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612821190562cb .day 29, left_4028abcc6127779301612821190562cb .day 30, left_4028abcc6127779301612821190562cb .day 31, left_4028abcc6127779301612821190562cb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文
第四十五条　违反本条例第三十五条规定，出售泥炭沼泽湿地内的泥炭的，由县级以上地方人民政府林业草原主管部门没收出售的泥炭和违法所得，并处每立方米二千元以上一万元以下罚款；明知是泥炭沼泽湿地内的泥炭而购买的，没收购买的泥炭，并处货值金额三倍以上五倍以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181927f0e7b0192b3333ed476db := inBand 200000 1000000
theorem rule_ff808181927f0e7b0192b3333ed476db (fen : Nat) :
    fine_ff808181927f0e7b0192b3333ed476db fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0192b3333ed476db 199999, fine_ff808181927f0e7b0192b3333ed476db 200000, fine_ff808181927f0e7b0192b3333ed476db 1000000, fine_ff808181927f0e7b0192b3333ed476db 1000001) =
    (false, true, true, false) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第二十九条　违反本条例规定，向未成年人出售烟草制品的，由县级以上烟草专卖行政主管部门责令限期改正，给予警告，没收违法所得，可以并处五万元以下的罚款；拒不改正或者情节严重的，责令停业整顿或者吊销烟草专卖许可证，可以并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819cf9f396019db90c3e63687d := inBand 5000000 50000000
theorem rule_ff8081819cf9f396019db90c3e63687d (fen : Nat) :
    fine_ff8081819cf9f396019db90c3e63687d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819cf9f396019db90c3e63687d 4999999, fine_ff8081819cf9f396019db90c3e63687d 5000000, fine_ff8081819cf9f396019db90c3e63687d 50000000, fine_ff8081819cf9f396019db90c3e63687d 50000001) =
    (false, true, true, false) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文
第二十一条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，未经验收或者验收不合格的，不得交付使用。
燃气设施建设工程竣工验收时，应当通知承担供气服务的燃气经营企业参加。
建设单位应当自竣工验收合格之日起十五日内，将竣工验收情况报燃气管理部门备案，并在三个月内向所在地城建档案管理机构移交符合规定的燃气设施建设工程档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff808181989c86500198a78866ea785a := remaining .day 15
theorem rule_ff808181989c86500198a78866ea785a (used : Nat) :
    (∃ r : Int, left_ff808181989c86500198a78866ea785a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181989c86500198a78866ea785a .day 14, left_ff808181989c86500198a78866ea785a .day 15, left_ff808181989c86500198a78866ea785a .day 16, left_ff808181989c86500198a78866ea785a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第五十九条　业主、业主委员会应当与选聘的物业服务人签订书面物业服务合同。物业服务人应当自签订物业服务合同之日起三十日内，将物业服务合同抄报街道办事处（乡镇人民政府）和县（市、区）人民政府住房城乡建设主管部门。
期限余量 · 「自签订物业服务合同之日起三十日内」
-/
def left_ff8081817d5567ce017d752c64da1a18 := remaining .day 30
theorem rule_ff8081817d5567ce017d752c64da1a18 (used : Nat) :
    (∃ r : Int, left_ff8081817d5567ce017d752c64da1a18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817d5567ce017d752c64da1a18 .day 29, left_ff8081817d5567ce017d752c64da1a18 .day 30, left_ff8081817d5567ce017d752c64da1a18 .day 31, left_ff8081817d5567ce017d752c64da1a18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文
第四十二条　新建、改建、扩建建设项目的防治污染设施，应当与主体工程同时设计、同时施工、同时投入使用。
排污单位应当保持防治污染设施的正常使用。禁止擅自拆除、闲置、停运防治污染设施。排污单位需要拆除、闲置、停运防治污染设施的，应当提前十五日向环境保护主管部门书面报告，环境保护主管部门应当自接到报告之日起七日内予以答复；因故障等紧急情况停运防治污染设施，应当在停运后立即报告环境保护主管部门，环境保护主管部门应当立即派人赶赴现场核实处理。
停运防治污染设施应当同时停运相应的生产设施。确因工艺特殊或者公共利益需要不能同时停运的，应当采取措施保证污染物达标排放。
期限余量 · 「自接到报告之日起七日内」
-/
def left_4028abcc612777930161288d3ebe43a4 := remaining .day 7
theorem rule_4028abcc612777930161288d3ebe43a4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d3ebe43a4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161288d3ebe43a4 .day 6, left_4028abcc612777930161288d3ebe43a4 .day 7, left_4028abcc612777930161288d3ebe43a4 .day 8, left_4028abcc612777930161288d3ebe43a4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文
第二十六条　审批部门应当自收到生态环境影响报告书之日起六十日内，收到生态环境影响报告表之日起三十日内分别作出审批决定并书面通知建设单位。生态环境影响登记表实行备案管理。
负责审批建设项目生态环境影响评价文件的生态环境主管部门，应当在十个工作日内将审批结果报上一级生态环境主管部门备案，并抄送有关部门和建设项目所在地生态环境主管部门。
期限余量 · 「自收到生态环境影响报告书之日起六十日内」
-/
def left_ff8081819ff54a6401a03d76ed0773f7 := remaining .day 60
theorem rule_ff8081819ff54a6401a03d76ed0773f7 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a03d76ed0773f7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54a6401a03d76ed0773f7 .day 59, left_ff8081819ff54a6401a03d76ed0773f7 .day 60, left_ff8081819ff54a6401a03d76ed0773f7 .day 61, left_ff8081819ff54a6401a03d76ed0773f7 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文
第二十五条　电信设施建设需要修剪、砍伐植物的，电信业务经营者应当依法办理采伐（集）许可手续并按照相关标准与植物所有权人或者管理人协商并签订补偿协议给予一次性补偿，并明确电信设施保护范围和电信设施保护的具体要求。
电信设施安全保护范围内植物的所有权人或者管理人应当适时对植物进行修剪，保证植物与架空电信线路等电信设施之间的距离符合安全规定。
电信业务经营者发现植物与已建架空电信线路等电信设施之间的距离不符合安全规定的，应当及时通知植物所有权人或者管理人进行安全修剪。植物所有权人自收到通知之日起十五日内应当依法予以修剪；逾期不修剪的，电信业务经营者可以修剪影响安全距离的部分。修剪重点保护野生植物、古树名木应当依法办理有关手续。
植物与电信设施的安全距离，根据国家通信工程建设强制性标准有关规定确定。
期限余量 · 「自收到通知之日起十五日内」
-/
def left_2c90e5ba6200715a01631ee046d24101 := remaining .day 15
theorem rule_2c90e5ba6200715a01631ee046d24101 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a01631ee046d24101 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6200715a01631ee046d24101 .day 14, left_2c90e5ba6200715a01631ee046d24101 .day 15, left_2c90e5ba6200715a01631ee046d24101 .day 16, left_2c90e5ba6200715a01631ee046d24101 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第十九条　电力设施保护区内林木的产权人应当适时对林木进行修剪，保证林木与架空电力线路等电力设施之间的距离符合安全规定。
电力设施产权人发现林木与架空电力线路之间的距离不符合安全规定、危及公共安全的，应当及时通知林木产权人进行安全修剪。林木产权人自收到通知之日起三日内应当依法予以修剪；逾期不修剪的，电力设施产权人可以修剪影响安全距离的部分，并不给予补偿，修剪重点保护野生植物、古树名木应当依法办理有关手续。
期限余量 · 「自收到通知之日起三日内」
-/
def left_4028abcc6127779301612822e6a064e8 := remaining .day 3
theorem rule_4028abcc6127779301612822e6a064e8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612822e6a064e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612822e6a064e8 .day 2, left_4028abcc6127779301612822e6a064e8 .day 3, left_4028abcc6127779301612822e6a064e8 .day 4, left_4028abcc6127779301612822e6a064e8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第三十九条　电梯检验机构应当自受理检验申请之日起十五个工作日内完成现场检验，并在形成检验结论后五个工作日内出具检验报告。
电梯管理单位应当按照国家规定及时向电梯检验机构提出定期检验要求；检验机构不能在十五个工作日内完成现场检验的，经本机构负责人批准，可以延长现场检验期限，延长期限不得超过检验有效期。
期限余量 · 「自受理检验申请之日起十五个工作日内」
-/
def left_ff8081819aedd759019b2b44044150d6 := remaining .workday 15
theorem rule_ff8081819aedd759019b2b44044150d6 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b2b44044150d6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819aedd759019b2b44044150d6 .workday 14, left_ff8081819aedd759019b2b44044150d6 .workday 15, left_ff8081819aedd759019b2b44044150d6 .workday 16, left_ff8081819aedd759019b2b44044150d6 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文
第二十一条　登记管理机关应当自收到采矿权申请之日起40日内作出准予登记或不予登记的决定，并书面通知申请人。申请人应当自收到准予登记通知之日起30日内，到登
记管理机关按规定缴纳采矿权使用费和国家出资勘查形成的采矿权价款，办理登记手续，领取采矿许可证。逾期不办理的，视为放弃申请。
期限余量 · 「自收到准予登记通知之日起30日内」
-/
def left_4028abcc6127779301612821e0a163b7 := remaining .day 30
theorem rule_4028abcc6127779301612821e0a163b7 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612821e0a163b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612821e0a163b7 .day 29, left_4028abcc6127779301612821e0a163b7 .day 30, left_4028abcc6127779301612821e0a163b7 .day 31, left_4028abcc6127779301612821e0a163b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文
第五十一条　信用主体的公共信用信息归集后，认定信用主体信用状态的判决书、裁定书、行政处罚决定书等生效法律文书被依法撤销、变更或者确认无效的，原信用信息提供单位应当自知道或者应当知道撤销、变更或者确认无效的法律文书生效之日起五个工作日内告知社会信用信息工作机构，社会信用信息工作机构应当在三个工作日内撤销或者变更该信用信息。
期限余量 · 「自知道或者应当知道撤销、变更或者确认无效的法律文书生效之日起五个工作日内」
-/
def left_ff8081818a22132f018a266c55e6113c := remaining .workday 5
theorem rule_ff8081818a22132f018a266c55e6113c (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a266c55e6113c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818a22132f018a266c55e6113c .workday 4, left_ff8081818a22132f018a266c55e6113c .workday 5, left_ff8081818a22132f018a266c55e6113c .workday 6, left_ff8081818a22132f018a266c55e6113c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第三十三条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人向戒毒药物维持治疗机构提出申请并经登记后，可以参加戒毒药物维持治疗。
戒毒药物维持治疗机构应当将登记参加药物维持治疗人员的个人信息，自登记之日起七日内向所在地县（市、区）公安机关报告。
期限余量 · 「自登记之日起七日内」
-/
def left_2c90e5bb65c68cfd0167ed70d10c48bf := remaining .day 7
theorem rule_2c90e5bb65c68cfd0167ed70d10c48bf (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167ed70d10c48bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5bb65c68cfd0167ed70d10c48bf .day 6, left_2c90e5bb65c68cfd0167ed70d10c48bf .day 7, left_2c90e5bb65c68cfd0167ed70d10c48bf .day 8, left_2c90e5bb65c68cfd0167ed70d10c48bf .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文
第四十九条　违反本条例规定，有下列行为之一的，由有关主管部门按照各自职责责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款：
（一）擅自改建、扩建、迁移、拆除不可移动红色资源的；
（二）擅自修缮、修复红色物质资源，明显改变原状的；
（三）擅自在保护范围内进行工程建设或者爆破、钻探、挖掘等作业的；
（四）在保护范围内进行采矿、采石、开荒、挖砂、砍伐、取土等破坏地形地貌活动的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817a7ad2e7017a8a208c8a20f0 := inBand 5000000 50000000
theorem rule_ff8081817a7ad2e7017a8a208c8a20f0 (fen : Nat) :
    fine_ff8081817a7ad2e7017a8a208c8a20f0 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817a7ad2e7017a8a208c8a20f0 4999999, fine_ff8081817a7ad2e7017a8a208c8a20f0 5000000, fine_ff8081817a7ad2e7017a8a208c8a20f0 50000000, fine_ff8081817a7ad2e7017a8a208c8a20f0 50000001) =
    (false, true, true, false) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第十五条　工商、编制、民政等部门应当定期向同级人民政府统计机构提供基本单位行政登记资料，建立统一的基本单位名录库。基本单位名录库的具体管理办法，由四川省人民政府另行制定。
各级人民政府统计机构在获取基本单位名录库资料后，应当及时书面告知统计调查对象到人民政府统计机构领取统计报表。统计调查对象应当自告知之日起三十日内到当地人民政府统计机构领取统计报表。
期限余量 · 「自告知之日起三十日内」
-/
def left_2c90e5ba65c68cf70166c90d38070dbc := remaining .day 30
theorem rule_2c90e5ba65c68cf70166c90d38070dbc (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166c90d38070dbc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba65c68cf70166c90d38070dbc .day 29, left_2c90e5ba65c68cf70166c90d38070dbc .day 30, left_2c90e5ba65c68cf70166c90d38070dbc .day 31, left_2c90e5ba65c68cf70166c90d38070dbc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文
第六十四条　养老机构有下列行为之一的，由民政部门责令改正，情节严重的，处三千元以上三万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）提供养老服务未按照规定签订服务协议的；
（二）提供养老服务不符合国家有关标准和规定的；
（三）配备人员的资格不符合规定的；
（四）向负责监督检查职责的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（五）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关的活动的；
（六）歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益行为的；
（七）在协议有效期内擅自暂停或者终止服务的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_2c90e5ba64fa820601656b05ccb80843 := inBand 300000 3000000
theorem rule_2c90e5ba64fa820601656b05ccb80843 (fen : Nat) :
    fine_2c90e5ba64fa820601656b05ccb80843 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_2c90e5ba64fa820601656b05ccb80843 299999, fine_2c90e5ba64fa820601656b05ccb80843 300000, fine_2c90e5ba64fa820601656b05ccb80843 3000000, fine_2c90e5ba64fa820601656b05ccb80843 3000001) =
    (false, true, true, false) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文
第四十六条　违反本条例第十五条第三款规定的，由县级以上地方人民政府水行政主管部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a03d7621b273c6 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a03d7621b273c6 (fen : Nat) :
    fine_ff8081819ff54a6401a03d7621b273c6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d7621b273c6 49999, fine_ff8081819ff54a6401a03d7621b273c6 50000, fine_ff8081819ff54a6401a03d7621b273c6 200000, fine_ff8081819ff54a6401a03d7621b273c6 200001) =
    (false, true, true, false) := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上环境保护行政主管部门责令限期改正或采取补救措施，并处以一万元以上五万元以下的罚款：
（一）造成自然保护区污染事故的；
（二）引起自然保护区环境质量下降的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0166beee68860a39 := inBand 1000000 5000000
theorem rule_2c90e5bb65c68cfd0166beee68860a39 (fen : Nat) :
    fine_2c90e5bb65c68cfd0166beee68860a39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166beee68860a39 999999, fine_2c90e5bb65c68cfd0166beee68860a39 1000000, fine_2c90e5bb65c68cfd0166beee68860a39 5000000, fine_2c90e5bb65c68cfd0166beee68860a39 5000001) =
    (false, true, true, false) := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文
第三十九条　违反本条例第三十二条规定的，由县级以上地方人民政府交通运输主管部门责令改正，对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819e48b3aa019ed9c126155153 := inBand 20000 200000
theorem rule_ff8081819e48b3aa019ed9c126155153 (fen : Nat) :
    fine_ff8081819e48b3aa019ed9c126155153 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819e48b3aa019ed9c126155153 19999, fine_ff8081819e48b3aa019ed9c126155153 20000, fine_ff8081819e48b3aa019ed9c126155153 200000, fine_ff8081819e48b3aa019ed9c126155153 200001) =
    (false, true, true, false) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文
第三十条　违反本条例第十五条的规定，未经批准新建、扩建、改建蚕种场和蚕种冷库的，责令立即停止建设施工；继续施工的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0166c29d49280b1f := inBand 5000000 10000000
theorem rule_2c90e5bb65c68cfd0166c29d49280b1f (fen : Nat) :
    fine_2c90e5bb65c68cfd0166c29d49280b1f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166c29d49280b1f 4999999, fine_2c90e5bb65c68cfd0166c29d49280b1f 5000000, fine_2c90e5bb65c68cfd0166c29d49280b1f 10000000, fine_2c90e5bb65c68cfd0166c29d49280b1f 10000001) =
    (false, true, true, false) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第三十二条　行政执法监督机关应当自立案之日起五日内书面通知被监督机关。被监督机关应当在接到通知之日起十日内提交书面说明及作出该行政行为的证据、依据和其他有关材料。
期限余量 · 「自立案之日起五日内」
-/
def left_ff8081817a6bd661017a74b3843906ee := remaining .day 5
theorem rule_ff8081817a6bd661017a74b3843906ee (used : Nat) :
    (∃ r : Int, left_ff8081817a6bd661017a74b3843906ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817a6bd661017a74b3843906ee .day 4, left_ff8081817a6bd661017a74b3843906ee .day 5, left_ff8081817a6bd661017a74b3843906ee .day 6, left_ff8081817a6bd661017a74b3843906ee .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文
第十四条　计量检定机构接到受检计量器具时，应当在二十日内完成检定、校准工作，如因特殊情况需要延长检定、校准时间的，由计量检定机构与送检单位协商确定。
期限余量 · 「二十日内」
-/
def left_2c90e5b96c128b4c016e01d33c145376 := remaining .day 20
theorem rule_2c90e5b96c128b4c016e01d33c145376 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016e01d33c145376 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96c128b4c016e01d33c145376 .day 19, left_2c90e5b96c128b4c016e01d33c145376 .day 20, left_2c90e5b96c128b4c016e01d33c145376 .day 21, left_2c90e5b96c128b4c016e01d33c145376 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文
第三十二条　被审计单位对审计机关作出的有关财政收支的审计决定不服的，可以提请审计机关的本级人民政府裁决，本级人民政府的裁决为最终决定。
被审计单位应当自审计决定送达之日起六十日内，提请人民政府裁决。审计机关应当在审计决定中告知被审计单位提请裁决的途径和期限。
裁决期间，审计决定不停止执行。但是，有下列情形之一的，可以停止执行：
（一）审计机关认为需要停止执行的；
（二）受理裁决的人民政府认为需要停止执行的；
（三）被审计单位申请停止执行，受理裁决的人民政府认为其要求合理，决定停止执行的。
期限余量 · 「自审计决定送达之日起六十日内」
-/
def left_4028abcc6127779301612873f14c31e3 := remaining .day 60
theorem rule_4028abcc6127779301612873f14c31e3 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612873f14c31e3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612873f14c31e3 .day 59, left_4028abcc6127779301612873f14c31e3 .day 60, left_4028abcc6127779301612873f14c31e3 .day 61, left_4028abcc6127779301612873f14c31e3 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文
第六十五条　违反本条例第十六条第一款规定，在赤水河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动的，由赤水河流域县级以上地方人民政府水行政主管部门责令停止违法行为，限期拆除相关设施，恢复原状，处十万元以上一百万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由建设单位承担。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a03d4510374670 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a03d4510374670 (fen : Nat) :
    fine_ff8081819ff541ea01a03d4510374670 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d4510374670 9999999, fine_ff8081819ff541ea01a03d4510374670 10000000, fine_ff8081819ff541ea01a03d4510374670 100000000, fine_ff8081819ff541ea01a03d4510374670 100000001) =
    (false, true, true, false) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文
第五十二条　违反本条例第二十五条规定，不按照规定报告监测结果的，由地方人民政府生态环境主管部门责令限期改正，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a03d76cf4c4820 := inBand 500000 2000000
theorem rule_ff8081819ff541ea01a03d76cf4c4820 (fen : Nat) :
    fine_ff8081819ff541ea01a03d76cf4c4820 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d76cf4c4820 499999, fine_ff8081819ff541ea01a03d76cf4c4820 500000, fine_ff8081819ff541ea01a03d76cf4c4820 2000000, fine_ff8081819ff541ea01a03d76cf4c4820 2000001) =
    (false, true, true, false) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文
第六十条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，并处以二百元以上一千元以下的罚款：
（一）机动车维修经营者未按规定建立维修档案、做好维修记录的；
（二）道路运输经营者未对其使用车辆建立车辆技术档案的。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_4028abcc6127779301612820dfe7628a := inBand 20000 100000
theorem rule_4028abcc6127779301612820dfe7628a (fen : Nat) :
    fine_4028abcc6127779301612820dfe7628a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc6127779301612820dfe7628a 19999, fine_4028abcc6127779301612820dfe7628a 20000, fine_4028abcc6127779301612820dfe7628a 100000, fine_4028abcc6127779301612820dfe7628a 100001) =
    (false, true, true, false) := by decide

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文
第二十条　邮政企业应当公布监督电话，受理用户举报或者投诉，接受用户对邮政服务质量的监督。
邮政企业应当自接到用户举报或者投诉之日起三十个工作日内予以答复。
期限余量 · 「自接到用户举报或者投诉之日起三十个工作日内」
-/
def left_ff808181927f12760194070036d6353a := remaining .workday 30
theorem rule_ff808181927f12760194070036d6353a (used : Nat) :
    (∃ r : Int, left_ff808181927f12760194070036d6353a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808181927f12760194070036d6353a .workday 29, left_ff808181927f12760194070036d6353a .workday 30, left_ff808181927f12760194070036d6353a .workday 31, left_ff808181927f12760194070036d6353a .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文
第四十四条　违反本条例第三十三条规定，未经批准新增生活用水、农业用水、工业用水、自来水厂用水和生态环境用水等用水户的，或者未经批准擅自改变取水地点、取水方式或者取水量的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8080816fbc57c1016fcc5c30591ff8 := inBand 2000000 10000000
theorem rule_ff8080816fbc57c1016fcc5c30591ff8 (fen : Nat) :
    fine_ff8080816fbc57c1016fcc5c30591ff8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcc5c30591ff8 1999999, fine_ff8080816fbc57c1016fcc5c30591ff8 2000000, fine_ff8080816fbc57c1016fcc5c30591ff8 10000000, fine_ff8080816fbc57c1016fcc5c30591ff8 10000001) =
    (false, true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第四十二条　违反本条例第十九条第六项规定的，销售未取得食品生产许可证生产的预包装酒类食品的，由县级以上地方人民政府食品安全监督管理部门责令改正，并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_4028abcc6127779301612822fae564ff := inBand 100000 3000000
theorem rule_4028abcc6127779301612822fae564ff (fen : Nat) :
    fine_4028abcc6127779301612822fae564ff fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612822fae564ff 99999, fine_4028abcc6127779301612822fae564ff 100000, fine_4028abcc6127779301612822fae564ff 3000000, fine_4028abcc6127779301612822fae564ff 3000001) =
    (false, true, true, false) := by decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文
第二十三条　违反本条例第九条第二款规定，破坏野生植物生长环境的，由县级以上地方人民政府野生植物保护主管部门责令其停止破坏行为、恢复原状，可并处二千元以上二万元以下的罚款，情节严重的可并处二万元以上五万元以下罚款；擅自移动或者破坏野生植物保护设施、保护标志的，由县级以上地方人民政府野生植物保护主管部门责令其改正、依法赔偿损失，可并处五百元以上二千元以下的罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a03d7bf7c47474 := inBand 2000000 5000000
theorem rule_ff8081819ff54a6401a03d7bf7c47474 (fen : Nat) :
    fine_ff8081819ff54a6401a03d7bf7c47474 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d7bf7c47474 1999999, fine_ff8081819ff54a6401a03d7bf7c47474 2000000, fine_ff8081819ff54a6401a03d7bf7c47474 5000000, fine_ff8081819ff54a6401a03d7bf7c47474 5000001) =
    (false, true, true, false) := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文
第五十二条　违反本条例第三十六条规定，实施危害铁路运营安全和站车秩序行为的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818181a938250181c840ae5658fb := inBand 1000000 5000000
theorem rule_ff80818181a938250181c840ae5658fb (fen : Nat) :
    fine_ff80818181a938250181c840ae5658fb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818181a938250181c840ae5658fb 999999, fine_ff80818181a938250181c840ae5658fb 1000000, fine_ff80818181a938250181c840ae5658fb 5000000, fine_ff80818181a938250181c840ae5658fb 5000001) =
    (false, true, true, false) := by decide

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文
第四十条　违反本条例第三十条第五项规定的，由阆中市有关部门责令改正；拒不改正的，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016b792dfea023e3 := inBand 10000 100000
theorem rule_2c90e5ba6a291d8f016b792dfea023e3 (fen : Nat) :
    fine_2c90e5ba6a291d8f016b792dfea023e3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016b792dfea023e3 9999, fine_2c90e5ba6a291d8f016b792dfea023e3 10000, fine_2c90e5ba6a291d8f016b792dfea023e3 100000, fine_2c90e5ba6a291d8f016b792dfea023e3 100001) =
    (false, true, true, false) := by decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文
第六十七条　违反本条例第三十六条第二款规定的，由县级以上地方人民政府防震减灾工作主管部门或者机构责令停止违法行为，处2万元以上10万元以下的罚款；情节严重的，处10万元以上20万元以下的罚款。造成破坏的，恢复原状；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def fine_4028abcc6127779301612885f0ed3da3 := inBand 10000000 20000000
theorem rule_4028abcc6127779301612885f0ed3da3 (fen : Nat) :
    fine_4028abcc6127779301612885f0ed3da3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_4028abcc6127779301612885f0ed3da3 9999999, fine_4028abcc6127779301612885f0ed3da3 10000000, fine_4028abcc6127779301612885f0ed3da3 20000000, fine_4028abcc6127779301612885f0ed3da3 20000001) =
    (false, true, true, false) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第二十四条　签订集体合同的双方应当自集体合同生效之日起七日内公布集体合同文本。
期限余量 · 「自集体合同生效之日起七日内」
-/
def left_4028abcc6127779301612823b5c565d9 := remaining .day 7
theorem rule_4028abcc6127779301612823b5c565d9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612823b5c565d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612823b5c565d9 .day 6, left_4028abcc6127779301612823b5c565d9 .day 7, left_4028abcc6127779301612823b5c565d9 .day 8, left_4028abcc6127779301612823b5c565d9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第十二条　境外组织或者个人在四川省进行非物质文化遗产调查，应当向省人民政府文化主管部门提出申请，载明调查的内容、对象、时间、地点、调查组织或者人员等情况；省人民政府文化主管部门应当自受理申请之日起二十日内作出是否批准的书面决定。
境外组织在四川省进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
境外组织或者个人应当自调查结束之日起三十日内，向省人民政府文化主管部门提交调查报告和调查中取得的实物图片、资料复制件。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc61277793016128286d506b39 := remaining .day 20
theorem rule_4028abcc61277793016128286d506b39 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128286d506b39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128286d506b39 .day 19, left_4028abcc61277793016128286d506b39 .day 20, left_4028abcc61277793016128286d506b39 .day 21, left_4028abcc61277793016128286d506b39 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文
第五十八条　县级以上地方人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后二十日内，应当将批准的预算、预算调整方案、决算、预算执行情况的决议、决定以及本级人民代表大会及其常务委员会有关预算审查机构提出的相关审查结果报告，通过有关媒体向社会公开。
期限余量 · 「二十日内」
-/
def left_ff808081736bb19d0173f08a8d794026 := remaining .day 20
theorem rule_ff808081736bb19d0173f08a8d794026 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173f08a8d794026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081736bb19d0173f08a8d794026 .day 19, left_ff808081736bb19d0173f08a8d794026 .day 20, left_ff808081736bb19d0173f08a8d794026 .day 21, left_ff808081736bb19d0173f08a8d794026 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文
第十八条　违反本条例的，按照以下规定处理：
（一）在疫点饲养犬只，或在疫区、狂犬病防护带未经批准饲养犬只，或未按规定拴养或圈养犬只，或非法带犬进入公共场所，在城市（城镇）、工矿区、港口、码头、车站和机场由县级以上公安机关组织捕杀，并对责任人处以每只犬100元以上1000元以下罚款；在其他地方由当地乡（镇）人民政府组织捕杀犬只，并由县级以上畜牧兽医行政部门对责任人处以每只犬40元以上500元以下罚款。
（二）饲养的犬只不按规定登记、免疫和定期检测，责令责任人限期登记、免疫、检测，在规定限期内拒不履行的，处以每只犬20元到100元罚款，并限期办理登记、免疫、检测手续。在城市（城镇）、工矿区、港口、码头、车站和机场由县级以上公安机关处罚；在其他地方由县级以上畜牧兽医行政部门处罚。
（三）携带、运输犬只出疫区，非法设置犬只交易市场，或买卖、转让无免疫检疫证明的犬只、犬皮、犬肉的，由当地畜牧、工商行政、公安部门按有关规定予以处理。
（四）非法生产、经销人用狂犬病疫苗的，由县级以上卫生行政部门没收人用狂犬病疫苗和违法所得，可以处相当于出售金额3倍以下的罚款，其中危害严重的，出售金额不满5000元，以5000元计算；对主管人员和直接责任人员由所在单位或上级机关根据情节给予行政处分。非法生产、经销兽用狂犬病疫苗的，由县级以上畜牧兽医行政部门没收兽用狂犬病疫苗和违法所得，可以处相当于出售金额2倍至3倍罚款，并对直接责任人处以2000元以下罚款。
（五）国家工作人员在预防控制狂犬病工作中徇私舞弊、玩忽职守的，由主管部门给予行政处分。
（六）对检举、揭发不遵守本条例行为的人打击报复的，由责任人所在的乡（镇）人民政府、街道办事处，视其情节轻重，分别给予批评教育、行政处分，或由公安机关按《中华人民共和国治安管理处罚条例》处理。
（七）拒绝、阻碍国家工作人员在预防控制狂犬病工作中依法执行职务，未使用暴力威胁方法的，由当地公安机关按《中华人民共和国治安管理处罚条例》的有关规定处罚。
（八）以上各项的罚没收入按规定上缴国库。
（九）违反本条例的行为造成他人经济损失或致他人伤亡的，责任人应当负责赔偿、承担医药费或丧葬费和抚恤金。
（十）以上各项中，触犯刑律的，由司法机关依法追究刑事责任。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_4028abcc612777930161283f41e17ebc := inBand 10000 100000
theorem rule_4028abcc612777930161283f41e17ebc (fen : Nat) :
    fine_4028abcc612777930161283f41e17ebc fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc612777930161283f41e17ebc 9999, fine_4028abcc612777930161283f41e17ebc 10000, fine_4028abcc612777930161283f41e17ebc 100000, fine_4028abcc612777930161283f41e17ebc 100001) =
    (false, true, true, false) := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文
第四十八条　违反本条例第二十六条第五项规定的，由风景名胜区管理机构责令改正，给予批评教育，可以处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff541ea01a03d7c4af3487a := inBand 10000 100000
theorem rule_ff8081819ff541ea01a03d7c4af3487a (fen : Nat) :
    fine_ff8081819ff541ea01a03d7c4af3487a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d7c4af3487a 9999, fine_ff8081819ff541ea01a03d7c4af3487a 10000, fine_ff8081819ff541ea01a03d7c4af3487a 100000, fine_ff8081819ff541ea01a03d7c4af3487a 100001) =
    (false, true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第五十五条　对经形式审查获得许可证的食品小作坊以及获得备案证的小经营店，县级人民政府市场监督管理部门应当自颁证之日起三十日内，进行现场监督检查。监督检查结果不合格的，应当限期整改。
期限余量 · 「自颁证之日起三十日内」
-/
def left_ff80818188c8adb801890b84da9a5fe6 := remaining .day 30
theorem rule_ff80818188c8adb801890b84da9a5fe6 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb801890b84da9a5fe6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818188c8adb801890b84da9a5fe6 .day 29, left_ff80818188c8adb801890b84da9a5fe6 .day 30, left_ff80818188c8adb801890b84da9a5fe6 .day 31, left_ff80818188c8adb801890b84da9a5fe6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文
第三十七条　违反本条例第十三条第三款规定，擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施的，由地方人民政府生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a03d7604393e40 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a03d7604393e40 (fen : Nat) :
    fine_ff8081819ff54ab801a03d7604393e40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a03d7604393e40 199999, fine_ff8081819ff54ab801a03d7604393e40 200000, fine_ff8081819ff54ab801a03d7604393e40 2000000, fine_ff8081819ff54ab801a03d7604393e40 2000001) =
    (false, true, true, false) := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文
第五十七条　违反本条例第三十三条规定，清障救援单位违法指定车辆维修场所的，由高速公路管理机构没收违法所得，并处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818345fb9201835a04370141bf := inBand 200000 500000
theorem rule_ff8081818345fb9201835a04370141bf (fen : Nat) :
    fine_ff8081818345fb9201835a04370141bf fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818345fb9201835a04370141bf 199999, fine_ff8081818345fb9201835a04370141bf 200000, fine_ff8081818345fb9201835a04370141bf 500000, fine_ff8081818345fb9201835a04370141bf 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
