import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第四十一条　违反本条例第二十条第二款、第二十一条第一款规定，船闸运营单位、水电站等水工程建设单位或者运营单位未按照规定报请海事管理机构、航道管理机构发布检修通告、水情信息的，由海事管理机构按照管辖权限责令改正，处一万元以上五万元以下罚款；造成他人人身、财产损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612828b67c6b83 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612828b67c6b83 (fen : Nat) :
    fine_4028abcc6127779301612828b67c6b83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612828b67c6b83 999999, fine_4028abcc6127779301612828b67c6b83 1000000, fine_4028abcc6127779301612828b67c6b83 5000000, fine_4028abcc6127779301612828b67c6b83 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文
第八条　中小学校、幼儿园布局专项规划在报送批准前，教育部门应当依法将规划编制的依据、规划文本的主要内容和主要图纸等予以公示，公示时间不得少于三十日。
组织编制中小学校、幼儿园布局专项规划应当采取座谈会、论证会或者听证会等方式听取公众意见，对公众提出的合理意见，应当予以采纳，并在报送批准的材料中附具意见采纳情况及理由。
中小学校、幼儿园布局专项规划自批准后二十日内应当向社会公布，公布的内容应当包括规划批准文件、规划文本的主要内容和主要图纸。
期限余量 · 「二十日内」
-/
def left_ff8081817f3b9178017f909e0d906182 := remaining .day 20
theorem rule_ff8081817f3b9178017f909e0d906182 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f909e0d906182 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817f3b9178017f909e0d906182 .day 19, left_ff8081817f3b9178017f909e0d906182 .day 20, left_ff8081817f3b9178017f909e0d906182 .day 21, left_ff8081817f3b9178017f909e0d906182 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第十五条　用人单位录用求职者的，应当与被录用人员签订劳动合同，并自用工之日起三十日内按照有关规定办理社会保险登记。
期限余量 · 「自用工之日起三十日内」
-/
def left_ff808181927f12760196a4bfed8a17f1 := remaining .day 30
theorem rule_ff808181927f12760196a4bfed8a17f1 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196a4bfed8a17f1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196a4bfed8a17f1 .day 29, left_ff808181927f12760196a4bfed8a17f1 .day 30, left_ff808181927f12760196a4bfed8a17f1 .day 31, left_ff808181927f12760196a4bfed8a17f1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文
第九条　代表和有关单位对建议、批评和意见办理单位有异议的，应当自交办之日起十五个工作日内，向省人民代表大会常务委员会代表工作机构提出；对需要调整办理单位的，由省人民代表大会常务委员会代表工作机构依据相关程序具体处理。
期限余量 · 「自交办之日起十五个工作日内」
-/
def left_ff80818188d322d50189068fe8a7447b := remaining .workday 15
theorem rule_ff80818188d322d50189068fe8a7447b (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50189068fe8a7447b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818188d322d50189068fe8a7447b .workday 14, left_ff80818188d322d50189068fe8a7447b .workday 15, left_ff80818188d322d50189068fe8a7447b .workday 16, left_ff80818188d322d50189068fe8a7447b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文
第八条　每年年初省人民代表大会会议召开前，省人大常委会办公厅会同各专门委员会、常委会各工作机构研究提出年度讨论、决定重大事项的意见，并加强与有关方面的沟通协商，在省人民代表大会会议闭会之日起三十日内提出讨论、决定重大事项的建议议题，制定年度讨论、决定重大事项计划，并由省人大常委会主任会议决定列入省人大常委会年度工作要点。
期限余量 · 「三十日内」
-/
def left_ff808181971b83ab0197e4229e5a35ac := remaining .day 30
theorem rule_ff808181971b83ab0197e4229e5a35ac (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197e4229e5a35ac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b83ab0197e4229e5a35ac .day 29, left_ff808181971b83ab0197e4229e5a35ac .day 30, left_ff808181971b83ab0197e4229e5a35ac .day 31, left_ff808181971b83ab0197e4229e5a35ac .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文
第三十条　常务委员会会议结束后，由常务委员会办事机构编辑《湖南省人民代表大会常务委员会公报》。
常务委员会会议通过的地方性法规和决议、决定，自通过之日起七日内在《湖南日报》、湖南人大网等本省主要媒体上公布。
期限余量 · 「自通过之日起七日内」
-/
def left_ff808181927f0e7b0193f26410ef4a97 := remaining .day 7
theorem rule_ff808181927f0e7b0193f26410ef4a97 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193f26410ef4a97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f0e7b0193f26410ef4a97 .day 6, left_ff808181927f0e7b0193f26410ef4a97 .day 7, left_ff808181927f0e7b0193f26410ef4a97 .day 8, left_ff808181927f0e7b0193f26410ef4a97 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文
第六条　行业主管部门、消费者或者经营者，可以向有定价权的行政部门提出制定或者调整属于政府指导价、政府定价范围内的商品价格和服务价格的书面建议。有定价权的行政部门应当自收到书面建议之日起三十日内进行研究，并作出答复。
期限余量 · 「自收到书面建议之日起三十日内」
-/
def left_ff80818198a7eafa0198cbe3797c45c8 := remaining .day 30
theorem rule_ff80818198a7eafa0198cbe3797c45c8 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198cbe3797c45c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa0198cbe3797c45c8 .day 29, left_ff80818198a7eafa0198cbe3797c45c8 .day 30, left_ff80818198a7eafa0198cbe3797c45c8 .day 31, left_ff80818198a7eafa0198cbe3797c45c8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文
第十六条　全民健身设施投入使用前，应当明确管理单位和管理人员，负责设施的日常运行和维护管理。
公共体育设施管理单位应当自公共体育设施竣工验收合格之日起三十日内，将该设施的名称、地址、服务项目等内容报当地县级以上人民政府体育主管部门备案。
期限余量 · 「自公共体育设施竣工验收合格之日起三十日内」
-/
def left_4028abcc6127779301612819219859f0 := remaining .day 30
theorem rule_4028abcc6127779301612819219859f0 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612819219859f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612819219859f0 .day 29, left_4028abcc6127779301612819219859f0 .day 30, left_4028abcc6127779301612819219859f0 .day 31, left_4028abcc6127779301612819219859f0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文
第二十四条　实行登记管理的农业机械的范围由省人民政府确定。农业机械购买者应当自购买之日起三十日内到县级农业机械安全监理机构或者基层农业机械化技术推广机构免费办理登记手续。
期限余量 · 「自购买之日起三十日内」
-/
def left_ff808181927f09310193f26411343ad9 := remaining .day 30
theorem rule_ff808181927f09310193f26411343ad9 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193f26411343ad9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193f26411343ad9 .day 29, left_ff808181927f09310193f26411343ad9 .day 30, left_ff808181927f09310193f26411343ad9 .day 31, left_ff808181927f09310193f26411343ad9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第二十四条　人力资源和社会保障部门办理劳动保障监察案件应当自立案之日起六十个工作日内结案；情况复杂确实需要延长办案期限的，经本级人力资源和社会保障部门负责人批准，可以延长三十个工作日。
期限余量 · 「自立案之日起六十个工作日内」
-/
def left_ff808181927f09310193f2640f913ace := remaining .workday 60
theorem rule_ff808181927f09310193f2640f913ace (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193f2640f913ace .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff808181927f09310193f2640f913ace .workday 59, left_ff808181927f09310193f2640f913ace .workday 60, left_ff808181927f09310193f2640f913ace .workday 61, left_ff808181927f09310193f2640f913ace .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文
第三十五条　违反本条例规定，擅自面向社会公众开展募捐活动的，由县级以上人民政府民政部门予以警告，责令停止募捐活动；责令退还违法募集的财产，无法退还的，由民政部门予以收缴，转给慈善组织用于慈善目的；情节严重的，对有关组织或者个人处二万元以上二十万元以下罚款。
假借募捐名义骗取财物的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff808181927f09310193f2640fa73acf := inBand 2000000 20000000
theorem rule_ff808181927f09310193f2640fa73acf (fen : Nat) :
    fine_ff808181927f09310193f2640fa73acf fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181927f09310193f2640fa73acf 1999999, fine_ff808181927f09310193f2640fa73acf 2000000, fine_ff808181927f09310193f2640fa73acf 20000000, fine_ff808181927f09310193f2640fa73acf 20000001) =
    (false, true, true, false) := by decide

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文
第三十二条　违反本条例规定，有下列违法行为之一的，由南岳区人民政府依照以下规定给予处罚：
（一）违反本条例第十四条第（一）项、第（三）项、第（四）项、第（七）项规定，未经批准在风景名胜区内进行影响生态和景观的活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；
（二）未经南岳区人民政府批准在风景名胜区内从事本条例第十四条第（五）项规定的建设活动的，责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款；
（三）违反本条例第十五条第（四）项、第十六条第一款第（二）项规定的，责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款；
（四）违反本条例第十四条第（六）项、第十五条第（五）项、第（七）项、第（八）项规定，破坏景观、植被、地形地貌的，责令停止违法行为，限期恢复原状或者采取其他补救措施。其中违反第十五条第（五）项、第（七）项、第（八）项规定，有违法所得的，没收违法所得，并处一千元以上一万元以下罚款；
（五）违反本条例第二十三条规定的，责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者未采取有效措施的，责令停止施工。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a05c04d1172318 := inBand 100000 1000000
theorem rule_ff8081819ff54a6401a05c04d1172318 (fen : Nat) :
    fine_ff8081819ff54a6401a05c04d1172318 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05c04d1172318 99999, fine_ff8081819ff54a6401a05c04d1172318 100000, fine_ff8081819ff54a6401a05c04d1172318 1000000, fine_ff8081819ff54a6401a05c04d1172318 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文
第四十七条　专题询问应当坚持问题导向，增强针对性、实效性，积极回应社会关切。
询问人所提问题应当简洁明了。应询人回答问题应当直接、如实回答，不得推脱或者回避。不能当场回答的，应当说明原因，并在征得主持人同意后，原则上在本次常务委员会会议期间作出书面答复；不能在会议期间书面答复的，应当在会议结束后五个工作日内作出书面答复。
询问前，有关专门委员会或者常务委员会办事机构、工作机构可以与应询单位加强沟通，但询问的具体问题不得事先告知应询单位。
专题询问可以通过直播、录播或者其他方式向社会公开。
期限余量 · 「五个工作日内」
-/
def left_ff8081819aedd63e019b0c5813d95798 := remaining .workday 5
theorem rule_ff8081819aedd63e019b0c5813d95798 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b0c5813d95798 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819aedd63e019b0c5813d95798 .workday 4, left_ff8081819aedd63e019b0c5813d95798 .workday 5, left_ff8081819aedd63e019b0c5813d95798 .workday 6, left_ff8081819aedd63e019b0c5813d95798 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文
第二十二条　公民对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会受理申诉后，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向当地基层人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081817bc2fb63017bc30fc8fa00a2 := remaining .day 3
theorem rule_ff8081817bc2fb63017bc30fc8fa00a2 (used : Nat) :
    (∃ r : Int, left_ff8081817bc2fb63017bc30fc8fa00a2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817bc2fb63017bc30fc8fa00a2 .day 2, left_ff8081817bc2fb63017bc30fc8fa00a2 .day 3, left_ff8081817bc2fb63017bc30fc8fa00a2 .day 4, left_ff8081817bc2fb63017bc30fc8fa00a2 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文
第九条　耐用消费品自购买之日起十五日内、其他消费品自购买之日起七日内，有本规定第五条所列情形之一的，消费者可以自主选择要求该商品的经营者退货、更换或者修理商品。
期限余量 · 「自购买之日起十五日内」
-/
def left_4028abcc612777930161286977502812 := remaining .day 15
theorem rule_4028abcc612777930161286977502812 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286977502812 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161286977502812 .day 14, left_4028abcc612777930161286977502812 .day 15, left_4028abcc612777930161286977502812 .day 16, left_4028abcc612777930161286977502812 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文
第二十五条　土地管理部门查处土地违法案件的期限，法律、行政法规有规定的，从其规定；没有规定的，一般应当自立案之日起三十日内作出处理决定。重大案件经立案机关的主管负责人批准，可以延长三十日。
土地管理部门查处重大土地违法案件和承办上级交办的案件，应当在作出处理决定后十五日内向同级人民政府和上级交办机关报告。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc6127779301612880f67a3a61 := remaining .day 30
theorem rule_4028abcc6127779301612880f67a3a61 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612880f67a3a61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612880f67a3a61 .day 29, left_4028abcc6127779301612880f67a3a61 .day 30, left_4028abcc6127779301612880f67a3a61 .day 31, left_4028abcc6127779301612880f67a3a61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文
第五十六条　常务委员会建立健全地方性法规贯彻实施机制，做好地方性法规的宣传、立法后评估、执法检查等工作。
新制定的地方性法规通过后，法规实施机关应当制定法规实施工作方案，保障法规全面、正确、有效实施。
新制定的地方性法规实施满二年的，法规实施机关应当自期满之日起六十日内向常务委员会报告法规实施情况。
期限余量 · 「自期满之日起六十日内」
-/
def left_ff8081818d1708e0018d68e7a80949f3 := remaining .day 60
theorem rule_ff8081818d1708e0018d68e7a80949f3 (used : Nat) :
    (∃ r : Int, left_ff8081818d1708e0018d68e7a80949f3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818d1708e0018d68e7a80949f3 .day 59, left_ff8081818d1708e0018d68e7a80949f3 .day 60, left_ff8081818d1708e0018d68e7a80949f3 .day 61, left_ff8081818d1708e0018d68e7a80949f3 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文
第三十三条　省人民政府地方金融监督管理部门确认重大金融风险隐患已经消除的，应当自确认之日起三个工作日内解除风险处置措施，并告知地方金融组织。
期限余量 · 「自确认之日起三个工作日内」
-/
def left_ff8081818225750b018280b114a41882 := remaining .workday 3
theorem rule_ff8081818225750b018280b114a41882 (used : Nat) :
    (∃ r : Int, left_ff8081818225750b018280b114a41882 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818225750b018280b114a41882 .workday 2, left_ff8081818225750b018280b114a41882 .workday 3, left_ff8081818225750b018280b114a41882 .workday 4, left_ff8081818225750b018280b114a41882 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文
第三十八条　违反本条例第十九条规定，在地质遗迹保护区内进行采石、取土、采矿、放牧、砍伐、采砂、爆破等活动对地质遗迹造成危害或者破坏的，责令停止违法行为，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5bb681ce128016836dcd7220982 := inBand 1000000 10000000
theorem rule_2c90e5bb681ce128016836dcd7220982 (fen : Nat) :
    fine_2c90e5bb681ce128016836dcd7220982 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5bb681ce128016836dcd7220982 999999, fine_2c90e5bb681ce128016836dcd7220982 1000000, fine_2c90e5bb681ce128016836dcd7220982 10000000, fine_2c90e5bb681ce128016836dcd7220982 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第五十七条　有下列情形之一的，由城市管理部门责令改正；拒不改正的，由城市管理部门采取措施恢复原状，费用由违法者承担，可以处二万元以下的罚款：
（一）违反本条例第二十二条规定擅自占用或者挖掘城市道路的；
（二）违反本条例第二十四条规定擅自占用城市桥梁下空间的。
违反本条例第二十三条规定擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施的，由城市管理部门责令限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818c24df58018c84eecb3930cd := inBand 1000000 3000000
theorem rule_ff8081818c24df58018c84eecb3930cd (fen : Nat) :
    fine_ff8081818c24df58018c84eecb3930cd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24df58018c84eecb3930cd 999999, fine_ff8081818c24df58018c84eecb3930cd 1000000, fine_ff8081818c24df58018c84eecb3930cd 3000000, fine_ff8081818c24df58018c84eecb3930cd 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文
第十二条　单位和个人违反本规定为电动车充电或者在疏散通道、安全出口、首层门厅、楼梯间等室内公共区域和可燃物附近停放电动车的，由消防救援机构予以警告，责令立即改正。拒不改正的，对经营性单位并处二千元以上一万元以下罚款，对非经营性单位并处五百元以上一千元以下罚款；对个人并处一百元以上五百元以下罚款。
物业服务企业对城镇居民住宅区内电动车违法停放和充电行为未及时劝阻、制止或者报告的，由消防救援机构予以警告，责令改正，可以处二千元以上一万元以下罚款。
物业服务企业未保持消防设施完好有效的，由消防救援机构责令改正，处五千元以上五万元以下罚款。物业服务企业未履行本规定其他管理职责的，由消防救援机构责令限期改正；逾期不改正的，可以处二千元以上一万元以下罚款。
对在防火间距、消防车通道、疏散通道、前室、屋顶疏散平台等部位搭建建（构）筑物的，由县级以上人民政府自然资源、住房和城乡建设（城市管理）部门按照职责分工责令限期拆除。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818e750883018ea2cb3c8a7a40 := inBand 10000 50000
theorem rule_ff8081818e750883018ea2cb3c8a7a40 (fen : Nat) :
    fine_ff8081818e750883018ea2cb3c8a7a40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818e750883018ea2cb3c8a7a40 9999, fine_ff8081818e750883018ea2cb3c8a7a40 10000, fine_ff8081818e750883018ea2cb3c8a7a40 50000, fine_ff8081818e750883018ea2cb3c8a7a40 50001) =
    (false, true, true, false) := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文
第三十三条　违反本条例规定，发布外来物种信息或者监测数据的，由县级以上人民政府农业农村主管部门责令停止违法行为；造成严重后果的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff80808175265dd4017693950f2817d4 := inBand 100000 1000000
theorem rule_ff80808175265dd4017693950f2817d4 (fen : Nat) :
    fine_ff80808175265dd4017693950f2817d4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808175265dd4017693950f2817d4 99999, fine_ff80808175265dd4017693950f2817d4 100000, fine_ff80808175265dd4017693950f2817d4 1000000, fine_ff80808175265dd4017693950f2817d4 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文
第四十八条　违反本条例规定，擅自在淹没线以下新建、扩建和改建项目的，由县级以上人民政府移民管理部门会同同级人民政府其他有关部门依据职责，责令停止违法行为，限期恢复原状；对个人可处五百元以上五千元以下的罚款，对单位可处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081817b9fa4e9017baaea56020eeb := inBand 500000 5000000
theorem rule_ff8081817b9fa4e9017baaea56020eeb (fen : Nat) :
    fine_ff8081817b9fa4e9017baaea56020eeb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817b9fa4e9017baaea56020eeb 499999, fine_ff8081817b9fa4e9017baaea56020eeb 500000, fine_ff8081817b9fa4e9017baaea56020eeb 5000000, fine_ff8081817b9fa4e9017baaea56020eeb 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文
第三十八条　违反本条例第十九条规定，机动船舶使用渣油、重油的，由县级以上人民政府海事管理机构、渔业主管部门按照职责处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05bf559e459cb := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a05bf559e459cb (fen : Nat) :
    fine_ff8081819ff54ab801a05bf559e459cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05bf559e459cb 999999, fine_ff8081819ff54ab801a05bf559e459cb 1000000, fine_ff8081819ff54ab801a05bf559e459cb 10000000, fine_ff8081819ff54ab801a05bf559e459cb 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第三十七条　学校和学生、学生父母或者其他监护人申请行政调解的，应当向主管该学校的有关行政部门申请。
行政调解应当有专人负责，并自受理申请之日起三十日内调解终结。双方当事人达成一致意见的，可以签订调解协议书；调解不成的，应当终止调解，并书面通知当事人。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_2c90e5ba64fa82060165adff50071160 := remaining .day 30
theorem rule_2c90e5ba64fa82060165adff50071160 (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa82060165adff50071160 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba64fa82060165adff50071160 .day 29, left_2c90e5ba64fa82060165adff50071160 .day 30, left_2c90e5ba64fa82060165adff50071160 .day 31, left_2c90e5ba64fa82060165adff50071160 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文
第三十七条　县级以上人民政府负有安全生产监督管理职责的部门应当配备与其监督管理工作相适应的执法人员和执法装备，提升安全生产监管执法技术能力；定期分析安全生产形势，并向本级人民政府报告；指导、督促生产经营单位建立健全全员安全生产责任制，落实安全防范措施，排查治理事故隐患；依法加强对生产经营单位安全生产工作的检查，及时报告生产安全事故，并组织、参与生产安全事故应急救援和调查处理。
县级以上人民政府负有安全生产监督管理职责的部门根据需要，可以设立安全生产专家库，组织专家为生产安全事故预防、应急救援等提供技术支持。
县级以上人民政府负有安全生产监督管理职责的部门在监督检查中，发现存在的安全问题应当由其他有关部门进行处理的，应当及时移送其他有关部门并形成记录备查。接受移送的部门应当及时进行处理，并在处理后七个工作日内将处理结果书面告知移送部门。
期限余量 · 「七个工作日内」
-/
def left_ff8081818225750b01827c8deb1b0bfd := remaining .workday 7
theorem rule_ff8081818225750b01827c8deb1b0bfd (used : Nat) :
    (∃ r : Int, left_ff8081818225750b01827c8deb1b0bfd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818225750b01827c8deb1b0bfd .workday 6, left_ff8081818225750b01827c8deb1b0bfd .workday 7, left_ff8081818225750b01827c8deb1b0bfd .workday 8, left_ff8081818225750b01827c8deb1b0bfd .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第二十八条　宗教活动场所内宗教教职人员发生变动的，应当自发生变动之日起三十日内报告所属宗教团体和县级人民政府宗教事务部门。
宗教教职人员担任或者离任宗教活动场所主要教职，经所属宗教团体同意后，由宗教活动场所报所在地县级人民政府宗教事务部门备案。
宗教教职人员一般只能担任一个宗教活动场所的主要教职。需要兼任另外一个宗教活动场所的主要教职的，应当由该宗教活动场所征得所属宗教团体同意后，报县级人民政府宗教事务部门，县级人民政府宗教事务部门逐级报省人民政府宗教事务部门备案。
宗教活动场所接收外省宗教教职人员的，应当经该场所所属宗教团体同意，并报所在地县级人民政府宗教事务部门备案；接收外省宗教教职人员担任主要教职的，还应当逐级报省人民政府宗教事务部门备案。
期限余量 · 「自发生变动之日起三十日内」
-/
def left_ff80808175265dd4017669f867927148 := remaining .day 30
theorem rule_ff80808175265dd4017669f867927148 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017669f867927148 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd4017669f867927148 .day 29, left_ff80808175265dd4017669f867927148 .day 30, left_ff80808175265dd4017669f867927148 .day 31, left_ff80808175265dd4017669f867927148 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文
第六条　会计机构、会计人员应当遵守法律、法规和会计工作准则，执行国家统一的会计制度，不做假账。
会计机构、会计人员对不真实、不合法的原始凭证有权不予接受；对记载不准确、不完整的原始凭证予以退回，并要求按照国家统一会计制度的规定更正、补充。对强行要求受理的，会计人员应当向单位负责人提出书面意见要求处理。单位负责人应当在接到书面意见之日起五个工作日内作出书面决定。
期限余量 · 「五个工作日内」
-/
def left_ff808181927f0e7b0193f26410d44a91 := remaining .workday 5
theorem rule_ff808181927f0e7b0193f26410d44a91 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193f26410d44a91 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f0e7b0193f26410d44a91 .workday 4, left_ff808181927f0e7b0193f26410d44a91 .workday 5, left_ff808181927f0e7b0193f26410d44a91 .workday 6, left_ff808181927f0e7b0193f26410d44a91 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文
第二十五条　县级以上人民政府及其审计、财政、文化部门和监察机关应当加强公共文化服务资金的监督管理，提高资金使用效益。资金使用情况和审计结果应当在审计文书生效后六十日内向社会公布。
公共文化设施管理单位应当加强资产管理，建立健全法人治理结构，按照国家有关规定办理资产登记及相关手续，建立公共文化设施资产管理情况报告制度，防止资产流失。
期限余量 · 「六十日内」
-/
def left_ff80808175265dd4017688d923850828 := remaining .day 60
theorem rule_ff80808175265dd4017688d923850828 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017688d923850828 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808175265dd4017688d923850828 .day 59, left_ff80808175265dd4017688d923850828 .day 60, left_ff80808175265dd4017688d923850828 .day 61, left_ff80808175265dd4017688d923850828 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第十七条　农村土地承包经营权采取转让方式流转的，应当经发包方同意，发包方应当在收到承包方的申请后十日内答复；逾期不答复的，视为同意。采取其他方式流转的，由承包方报发包方备案。
期限余量 · 「十日内」
-/
def left_ff8081817bc08d43017bc2f50bcc010f := remaining .day 10
theorem rule_ff8081817bc08d43017bc2f50bcc010f (used : Nat) :
    (∃ r : Int, left_ff8081817bc08d43017bc2f50bcc010f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817bc08d43017bc2f50bcc010f .day 9, left_ff8081817bc08d43017bc2f50bcc010f .day 10, left_ff8081817bc08d43017bc2f50bcc010f .day 11, left_ff8081817bc08d43017bc2f50bcc010f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文
第二十二条　违反本办法规定，将无害化处理产物作为食品销售或者用于食品生产，尚不构成犯罪的，由市场监督管理部门没收违法所得、违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证，并由公安机关对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def fine_ff8081818a1cb709018acf8d8f584584 := inBand 10000000 15000000
theorem rule_ff8081818a1cb709018acf8d8f584584 (fen : Nat) :
    fine_ff8081818a1cb709018acf8d8f584584 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (fine_ff8081818a1cb709018acf8d8f584584 9999999, fine_ff8081818a1cb709018acf8d8f584584 10000000, fine_ff8081818a1cb709018acf8d8f584584 15000000, fine_ff8081818a1cb709018acf8d8f584584 15000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文
第二十六条　违反本办法第十六条第三款规定，房屋出租人未如实登记承租人身份信息和通信方式，或者未在三个工作日内将登记信息报辖区公安派出所或者村（居）民委员会的，由公安机关责令改正；拒不改正的，处警告或者二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808081752b7d43017688ee0a441683 := inBand 20000 50000
theorem rule_ff808081752b7d43017688ee0a441683 (fen : Nat) :
    fine_ff808081752b7d43017688ee0a441683 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808081752b7d43017688ee0a441683 19999, fine_ff808081752b7d43017688ee0a441683 20000, fine_ff808081752b7d43017688ee0a441683 50000, fine_ff808081752b7d43017688ee0a441683 50001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文
第三十条　对台工作机构负责受理、协调本行政区域内台湾同胞投资企业或者投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属的投诉事项。
对台工作机构收到投诉后，按照下列方式处理:
（一）依法应当通过诉讼、仲裁、行政复议等途径解决的，告知投诉人依照有关法律、法规向有关机关（机构）提出；
（二）除前项外，属于有关机关处理的投诉事项，及时转送有关机关处理。有关机关应当在二十个工作日内将办理结果或者办理进展情况告知台湾事务办事机构和投诉人；
（三）投诉事项需要由几个行政机关共同处理的，报请同级人民政府协调处理。
期限余量 · 「二十个工作日内」
-/
def left_ff808081752b7d430176936c33702390 := remaining .workday 20
theorem rule_ff808081752b7d430176936c33702390 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176936c33702390 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808081752b7d430176936c33702390 .workday 19, left_ff808081752b7d430176936c33702390 .workday 20, left_ff808081752b7d430176936c33702390 .workday 21, left_ff808081752b7d430176936c33702390 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文
第十三条　产生工业固体废物的单位应当定期向生态环境主管部门申报登记其工业固体废物的种类、产生量、流向、贮存、处置及污染环境防治设施建设与运行等情况，并建立档案。申报情况发生重大改变的，应当自改变之日起十五日内申报变更登记。
期限余量 · 「自改变之日起十五日内」
-/
def left_ff808081752b7d430176891db9d61740 := remaining .day 15
theorem rule_ff808081752b7d430176891db9d61740 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176891db9d61740 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081752b7d430176891db9d61740 .day 14, left_ff808081752b7d430176891db9d61740 .day 15, left_ff808081752b7d430176891db9d61740 .day 16, left_ff808081752b7d430176891db9d61740 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第二十九条　设区的市（自治州）、县（市、区）人民政府应当自收到征地批准文件之日起十五个工作日内，在拟征收土地所在的乡（镇）政务公开栏和村务公开栏以及村民小组显著位置发布征收土地公告。公告应当载明批准征地机关、批准文号、征收土地的批准用途、权属、范围、面积以及征地补偿标准、征收时间等。
设区的市（自治州）、县（市、区）人民政府应当自发布征收土地公告后三个月内，对已经签订征地补偿安置协议的，将征地补偿费用足额支付到位；对未签订征地补偿安置协议的，应当作出征地补偿安置决定并依法送达后，将所涉及的征地补偿费用存入指定银行账户。
发布征收土地公告前，不得动工建设。
期限余量 · 「自治州）、县（市、区）人民政府应当自收到征地批准文件之日起十五个工作日内」
-/
def left_ff8081817f26b5f7017f29a5b8ea241e := remaining .workday 15
theorem rule_ff8081817f26b5f7017f29a5b8ea241e (used : Nat) :
    (∃ r : Int, left_ff8081817f26b5f7017f29a5b8ea241e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817f26b5f7017f29a5b8ea241e .workday 14, left_ff8081817f26b5f7017f29a5b8ea241e .workday 15, left_ff8081817f26b5f7017f29a5b8ea241e .workday 16, left_ff8081817f26b5f7017f29a5b8ea241e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第三十一条　临时建设应当办理规划审批手续，但建设项目用地范围内因施工需要的临时建设除外。临时用地应当经城市、县人民政府城乡规划主管部门审查同意。
临时建设规划批准文件应当载明临时建设的使用性质、使用期限及其他相关内容，并附经审定的建设工程设计方案。申请人自取得临时建设规划批准文件之日起三十日内未进行建设的，临时建设规划批准文件自行失效。
期限余量 · 「自取得临时建设规划批准文件之日起三十日内」
-/
def left_4028abcc6127779301612815a75f566a := remaining .day 30
theorem rule_4028abcc6127779301612815a75f566a (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815a75f566a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612815a75f566a .day 29, left_4028abcc6127779301612815a75f566a .day 30, left_4028abcc6127779301612815a75f566a .day 31, left_4028abcc6127779301612815a75f566a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文
第四十三条　违反本办法第三十四条规定，企业未足额提取、挪用职工教育经费的，由县级以上人民政府人力资源和社会保障行政部门责令改正；逾期不改正的，按照《劳动保障监察条例》的规定，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081817bc08c03017bc2e5e4f700c3 := inBand 200000 2000000
theorem rule_ff8081817bc08c03017bc2e5e4f700c3 (fen : Nat) :
    fine_ff8081817bc08c03017bc2e5e4f700c3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817bc08c03017bc2e5e4f700c3 199999, fine_ff8081817bc08c03017bc2e5e4f700c3 200000, fine_ff8081817bc08c03017bc2e5e4f700c3 2000000, fine_ff8081817bc08c03017bc2e5e4f700c3 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文
第十七条　归侨、侨眷因私申请出境的，公安机关应当自受理之日起十五日内作出批准或者不批准的决定。
归侨、侨眷因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境的，公安机关应当优先、及时办理审批手续。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff808081752b7d430176935a1c8a231f := remaining .day 15
theorem rule_ff808081752b7d430176935a1c8a231f (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176935a1c8a231f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081752b7d430176935a1c8a231f .day 14, left_ff808081752b7d430176935a1c8a231f .day 15, left_ff808081752b7d430176935a1c8a231f .day 16, left_ff808081752b7d430176935a1c8a231f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第三十六条　依法必须招标的项目，招标人应当自确定中标人之日起十五日内，向项目审批部门和有关行政监督部门提交招标投标情况的书面备案报告。
期限余量 · 「自确定中标人之日起十五日内」
-/
def left_4028abcc612777930161286e88522cc1 := remaining .day 15
theorem rule_4028abcc612777930161286e88522cc1 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286e88522cc1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161286e88522cc1 .day 14, left_4028abcc612777930161286e88522cc1 .day 15, left_4028abcc612777930161286e88522cc1 .day 16, left_4028abcc612777930161286e88522cc1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文
第三十四条　县级以上人民政府应当建立健全旅游投诉处理制度，指定旅游主管部门为统一的旅游投诉受理机构，公布旅游投诉电话、网站等，及时处理旅游投诉。
旅游主管部门收到投诉后，对不符合受理条件的，应当在五个工作日内告知投诉者，并说明理由；对符合受理条件且投诉事项属于旅游主管部门职责范围内的，应当在六十日内办结，并告知投诉者；对于投诉事项属于其他部门职责范围内的，旅游主管部门应当在五个工作日内移交，其他部门应当在六十日内办结，并自办结之日起五个工作日内将办理结果反馈给旅游主管部门，由旅游主管部门告知投诉者。投诉事项简单或者属于紧急情况的，应当及时处理。
期限余量 · 「自办结之日起五个工作日内」
-/
def left_ff808081752b7d430176b682ae4a4471 := remaining .workday 5
theorem rule_ff808081752b7d430176b682ae4a4471 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176b682ae4a4471 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081752b7d430176b682ae4a4471 .workday 4, left_ff808081752b7d430176b682ae4a4471 .workday 5, left_ff808081752b7d430176b682ae4a4471 .workday 6, left_ff808081752b7d430176b682ae4a4471 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文
第十七条　密切接触未成年人的单位录用工作人员或者招募志愿者、社会工作者等人员时，应当要求应聘者提交承诺书，并按照属地原则向所在区域内的基层公安机关或者其派出机构查询应聘者是否具有性侵害、虐待、拐卖、暴力伤害、吸毒等违法犯罪记录。发现其具有前述行为记录的，不得录用或者招募。对处于尚未作出违法犯罪生效处理决定的人员，暂缓录用或者招募。
密切接触未成年人的单位应当每年对工作人员是否具有前款规定的违法犯罪记录进行查询。通过查询或者其他方式发现其工作人员具有前款规定行为的，应当及时解聘。
密切接触未成年人的单位向公安机关、人民检察院申请查询、复核违法犯罪记录的，公安机关、人民检察院应当在收到申请之日起五个工作日内提供查询、复核结果。
期限余量 · 「五个工作日内」
-/
def left_ff8081818fe2c50201900b2f6192165d := remaining .workday 5
theorem rule_ff8081818fe2c50201900b2f6192165d (used : Nat) :
    (∃ r : Int, left_ff8081818fe2c50201900b2f6192165d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818fe2c50201900b2f6192165d .workday 4, left_ff8081818fe2c50201900b2f6192165d .workday 5, left_ff8081818fe2c50201900b2f6192165d .workday 6, left_ff8081818fe2c50201900b2f6192165d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文
第四十二条　违反本法规定，有下列情形之一的，由住房和城乡建设、民政、交通运输、城市管理等相关主管部门责令限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款：
（一）无障碍设施责任人不履行维护和管理职责，无法保障无障碍设施功能正常和使用安全；
（二）设置临时无障碍设施不符合相关规定；
（三）擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818c24e05b018c84e78f6d66b9 := inBand 1000000 3000000
theorem rule_ff8081818c24e05b018c84e78f6d66b9 (fen : Nat) :
    fine_ff8081818c24e05b018c84e78f6d66b9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018c84e78f6d66b9 999999, fine_ff8081818c24e05b018c84e78f6d66b9 1000000, fine_ff8081818c24e05b018c84e78f6d66b9 3000000, fine_ff8081818c24e05b018c84e78f6d66b9 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文
第三十五条　未取得本办法规定的有关证书，有下列行为之一的，由县级以上人民政府卫生健康行政部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款：
（一）从事婚前医学检查、遗传病诊断、产前诊断或者医学技术鉴定的；
（二）施行终止妊娠手术的；
（三）出具本办法规定的有关医学证明的。
未取得有关证书的医疗保健机构和人员出具的医学证明无效。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181927f127601961dbba8df62ba := inBand 500000 2000000
theorem rule_ff808181927f127601961dbba8df62ba (fen : Nat) :
    fine_ff808181927f127601961dbba8df62ba fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f127601961dbba8df62ba 499999, fine_ff808181927f127601961dbba8df62ba 500000, fine_ff808181927f127601961dbba8df62ba 2000000, fine_ff808181927f127601961dbba8df62ba 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文
第五条　上级国家机关的决议、决定、命令和指示，如有不适合民族自治地方实际情况的，民族自治地方的自治机关可以报请该上级国家机关批准，变通执行或者停止执行；该上级国家机关应当在收到报告之日起六十日内给予答复。
期限余量 · 「六十日内」
-/
def left_ff8081819ff541ea01a05bf7f78a6816 := remaining .day 60
theorem rule_ff8081819ff541ea01a05bf7f78a6816 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05bf7f78a6816 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff541ea01a05bf7f78a6816 .day 59, left_ff8081819ff541ea01a05bf7f78a6816 .day 60, left_ff8081819ff541ea01a05bf7f78a6816 .day 61, left_ff8081819ff541ea01a05bf7f78a6816 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文
第二十八条　违反本办法第十一条、第十四条规定，有下列行为之一的，由有关气象主管机构按照权限责令改正，消除影响，给予警告，可以并处一万元以上、五万元以下罚款：
（一）非法向社会发布公众气象预报、灾害性天气警报的；
（二）广播、电视、报刊、电信等媒体向社会传播公众气象预报、灾害性天气警报，不使用气象主管机构所属的气象台站直接提供的适时气象信息，或者传播篡改、伪造的公众气象预报、灾害性天气警报的。
罚款区间 · 「一万元以上、五万元以下罚款」
-/
def fine_ff8081817b63b895017b778b4d147f43 := inBand 1000000 5000000
theorem rule_ff8081817b63b895017b778b4d147f43 (fen : Nat) :
    fine_ff8081817b63b895017b778b4d147f43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817b63b895017b778b4d147f43 999999, fine_ff8081817b63b895017b778b4d147f43 1000000, fine_ff8081817b63b895017b778b4d147f43 5000000, fine_ff8081817b63b895017b778b4d147f43 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文
第二十九条　不同行政区域之间发生水事纠纷的，应当协商处理；协商不成的，应当报告共同的上一级人民政府，人民政府应当自收到报告之日起五日内受理，并及时作出裁决，有关各方必须执行。水事纠纷解决前，未经各方达成协议或者共同上一级人民政府批准，在县级以上行政区域交界线水事纠纷发生地方圆5公里、乡镇行政区域交界线水事纠纷发生地方圆3公里区域内，任何一方不得修建排水、阻水、取水和截(蓄)水工程，不得单方面改变水的现状。
期限余量 · 「自收到报告之日起五日内」
-/
def left_ff80818188c8adb8018906a2f75b4585 := remaining .day 5
theorem rule_ff80818188c8adb8018906a2f75b4585 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb8018906a2f75b4585 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818188c8adb8018906a2f75b4585 .day 4, left_ff80818188c8adb8018906a2f75b4585 .day 5, left_ff80818188c8adb8018906a2f75b4585 .day 6, left_ff80818188c8adb8018906a2f75b4585 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十五条　违反本办法第三十八条第二款规定，物业服务企业对占用、堵塞、封闭疏散通道、安全出口、消防车通道的行为未及时劝阻或者报告的，由消防救援机构责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181927f0e7b0193f2640fad4a86 := inBand 200000 1000000
theorem rule_ff808181927f0e7b0193f2640fad4a86 (fen : Nat) :
    fine_ff808181927f0e7b0193f2640fad4a86 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0193f2640fad4a86 199999, fine_ff808181927f0e7b0193f2640fad4a86 200000, fine_ff808181927f0e7b0193f2640fad4a86 1000000, fine_ff808181927f0e7b0193f2640fad4a86 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文
第二十九条　违反本办法第二十五条第一款、第二十六条第一款规定，不实施强制性清洁生产审核或者在清洁生产审核中弄虚作假的，或者实施强制性清洁生产审核的企业不报告或者不如实报告审核结果的，由县级以上人民政府生态环境行政主管部门责令限期改正;拒不改正的，处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808081752b7d430176b1a842ea3f28 := inBand 5000000 50000000
theorem rule_ff808081752b7d430176b1a842ea3f28 (fen : Nat) :
    fine_ff808081752b7d430176b1a842ea3f28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808081752b7d430176b1a842ea3f28 4999999, fine_ff808081752b7d430176b1a842ea3f28 5000000, fine_ff808081752b7d430176b1a842ea3f28 50000000, fine_ff808081752b7d430176b1a842ea3f28 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文
第十一条　港口所在地的港口管理机构，应当自收到申请人提交的使用港口非深水岸线的书面申请和相关材料之日起二十日内审查完毕，并报省港口管理机构。省港口管理机构应当自收到材料之日起二十日内作出准予许可或者不予许可的决定。准予许可的，颁发《港口岸线使用证》，并向社会公布；不予许可的，应当将不予许可的理由书面告知申请人。
港口所在地的港口管理机构收到申请人提交的使用深水岸线的书面申请和相关材料后，应当及时提出审查意见，报省人民政府交通行政主管部门。省人民政府交通行政主管部门应当自收到相关材料和审查意见之日起二十日内审查完毕，并按规定报国务院交通行政主管部门和有关部门审批。
期限余量 · 「自收到材料之日起二十日内」
-/
def left_ff808181927f09310193f264125d3ae4 := remaining .day 20
theorem rule_ff808181927f09310193f264125d3ae4 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193f264125d3ae4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f09310193f264125d3ae4 .day 19, left_ff808181927f09310193f264125d3ae4 .day 20, left_ff808181927f09310193f264125d3ae4 .day 21, left_ff808181927f09310193f264125d3ae4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文
第二十九条　医疗机构临时采集血液，应当同时符合下列条件：
（一）抢救病人生命紧急用血，且无其他医疗措施替代；
（二）当地血站、中心储血点、储血点无血液供应且卫生行政部门不能及时调剂；
（三）具备交叉配血和快速检验乙型肝炎病毒表面抗原、丙型肝炎病毒抗体、艾滋病病毒抗体、梅毒的条件。
医疗机构临时采集血液时，应当在采血前向用血者或者其家属如实告知临时采血、输血可能存在的风险，征求其意见，并在临时采集血液后10日内将情况报告县级以上人民政府卫生行政部门。
医疗机构临时采集血液应当遵守采血操作规程和制度。
期限余量 · 「10日内」
-/
def left_4028abcc6127779301612819cf545ab7 := remaining .day 10
theorem rule_4028abcc6127779301612819cf545ab7 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612819cf545ab7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612819cf545ab7 .day 9, left_4028abcc6127779301612819cf545ab7 .day 10, left_4028abcc6127779301612819cf545ab7 .day 11, left_4028abcc6127779301612819cf545ab7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文
第四十一条　违反本办法第二十二条第一款规定，旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所为进入本场所的人员提供毒品违法犯罪条件，或者发现毒品违法犯罪活动未及时报告公安机关的，由县级公安机关没收违法所得和非法财物，责令停业整顿三个月至六个月；情节严重的，由原发证机关吊销经营许可证，对直接负责的主管人员和其他直接责任人员处一万元以上两万元以下的罚款。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def fine_4028abcc612777930161281f9ae26114 := inBand 1000000 2000000
theorem rule_4028abcc612777930161281f9ae26114 (fen : Nat) :
    fine_4028abcc612777930161281f9ae26114 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc612777930161281f9ae26114 999999, fine_4028abcc612777930161281f9ae26114 1000000, fine_4028abcc612777930161281f9ae26114 2000000, fine_4028abcc612777930161281f9ae26114 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第六十一条　有下列行为之一的，处五百元以上二千元以下罚款：
（一）非法安装警报器、标志灯具的；
（二）造成交通事故后逃逸，尚不构成犯罪的；
（三）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（四）违反交通管制的规定强行通行，不听劝阻的；
（五）故意毁损、移动、涂改交通设施，造成危害后果，尚不构成犯罪的；
（六）非法拦截、扣留机动车辆，不听劝阻，造成严重交通阻塞或者较大财产损失的；
（七）驾驶拼装或者已达到报废标准的机动车上道路行驶的；
（八）在道路两侧以及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，拒不按照公安机关交通管理部门的要求排除妨碍的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80808175265dd40176b17278082f91 := inBand 50000 200000
theorem rule_ff80808175265dd40176b17278082f91 (fen : Nat) :
    fine_ff80808175265dd40176b17278082f91 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80808175265dd40176b17278082f91 49999, fine_ff80808175265dd40176b17278082f91 50000, fine_ff80808175265dd40176b17278082f91 200000, fine_ff80808175265dd40176b17278082f91 200001) =
    (false, true, true, false) := by decide

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文
第六条　境外组织在本省行政区域内进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行，并由境内合作机构提交下列资料向省人民政府文化主管部门申请：
（一）非物质文化遗产调查申请书；
（二）境外组织及境内合作机构资质证明文件、法定代表人身份证明；
（三）双方合作协议；
（四）调查方案，包括调查人员、时间、目的、内容、方式、对象及研究成果的最终用途。
境外个人在本省行政区域内进行非物质文化遗产调查，应当向省人民政府文化主管部门提交调查申请、个人身份证明、调查方案。
省人民政府文化主管部门应当自受理申请之日起二十个工作日内作出是否批准的书面决定；不予批准的，应当说明理由。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_4028abcc61277793016127e6d4e325fa := remaining .workday 20
theorem rule_4028abcc61277793016127e6d4e325fa (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e6d4e325fa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127e6d4e325fa .workday 19, left_4028abcc61277793016127e6d4e325fa .workday 20, left_4028abcc61277793016127e6d4e325fa .workday 21, left_4028abcc61277793016127e6d4e325fa .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文
第二十七条　违反本办法第十一条第二款规定，放映或者演出渲染暴力、色情、赌博、恐怖、邪教、封建迷信等危害未成年人身心健康的节目的，由政府有关主管部门没收违法播放的音像制品和违法所得，处四千元以上四万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款；情节严重的，责令停业整顿或者由市场监督管理行政部门依法吊销营业执照。
违反本办法第十一条第二款规定，出版含有诱发未成年人违法犯罪以及渲染暴力、色情、赌博、恐怖、邪教、封建迷信等危害未成年人身心健康的内容的出版物的，由出版行政部门没收出版物和违法所得，并处违法所得三倍以上十倍以下罚款；情节严重的，没收出版物和违法所得，并责令停业整顿或者吊销许可证。对直接负责的主管人员和其他直接责任人员处三千元以上五千元以下罚款。
违反本办法第十一条第三款规定，向未成年人出售、出租含有危害未成年人身心健康内容的读物、音像制品、电子出版物，或者利用通讯、计算机网络等方式提供含有危害未成年人身心健康内容的信息的，由政府有关主管部门没收读物、音像制品、电子出版物和违法所得，处违法所得三倍以上五倍以下罚款。对单位直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_ff8081817bc2fb63017bc301f412003e := inBand 300000 500000
theorem rule_ff8081817bc2fb63017bc301f412003e (fen : Nat) :
    fine_ff8081817bc2fb63017bc301f412003e fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081817bc2fb63017bc301f412003e 299999, fine_ff8081817bc2fb63017bc301f412003e 300000, fine_ff8081817bc2fb63017bc301f412003e 500000, fine_ff8081817bc2fb63017bc301f412003e 500001) =
    (false, true, true, false) := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文
第二十条　违反本条例第六条规定，未取得实验动物许可证或者许可证已过期，从事实验动物工作的，由县级以上人民政府科学技术主管部门责令停止违法行为，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；违法所得在一万元以上的，可以并处违法所得五倍以上十倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819150444501916d5d175e3e2b := inBand 1000000 5000000
theorem rule_ff8081819150444501916d5d175e3e2b (fen : Nat) :
    fine_ff8081819150444501916d5d175e3e2b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819150444501916d5d175e3e2b 999999, fine_ff8081819150444501916d5d175e3e2b 1000000, fine_ff8081819150444501916d5d175e3e2b 5000000, fine_ff8081819150444501916d5d175e3e2b 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文
第三十四条　被审计单位违反审计法律、法规的规定，拒绝、拖延提供有关资料或者拒绝、阻碍检查的，由审计机关责令改正，通报批评，给予警告；拒不改正的，对单位处三千元以上五万元以下的罚款；对负有直接责任的主管人员和其他直接责任人员处二千元以上二万元以下的罚款，并建议有关部门和单位依法给予行政处分。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_ff80818188d322d501890693bbc64491 := inBand 300000 5000000
theorem rule_ff80818188d322d501890693bbc64491 (fen : Nat) :
    fine_ff80818188d322d501890693bbc64491 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_ff80818188d322d501890693bbc64491 299999, fine_ff80818188d322d501890693bbc64491 300000, fine_ff80818188d322d501890693bbc64491 5000000, fine_ff80818188d322d501890693bbc64491 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文
第二十二条　有本条例第二十一条第二款规定行为之一、给他人造成不利影响的，由县级以上人民政府水行政主管部门责令停止违法行为、限期清除或者拆除；对相关责任人可以处一百元以上五百元以下罚款，情节严重的可以处五百元以上二千元以下罚款；造成损失的，相关责任人应当予以赔偿。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc612777930161288167403aa3 := inBand 10000 50000
theorem rule_4028abcc612777930161288167403aa3 (fen : Nat) :
    fine_4028abcc612777930161288167403aa3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161288167403aa3 9999, fine_4028abcc612777930161288167403aa3 10000, fine_4028abcc612777930161288167403aa3 50000, fine_4028abcc612777930161288167403aa3 50001) =
    (false, true, true, false) := by decide

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文
第九条　居民自建房经鉴定为C、D级危险房屋的，房屋安全鉴定机构应当将房屋安全鉴定报告及时送达委托人，并向房屋所在地乡镇人民政府、街道办事处和县级人民政府住房城乡建设主管部门报告。乡镇人民政府、街道办事处应当自收到房屋安全鉴定报告之日起三日内，向房屋使用安全责任人发出督促解危通知书，提出对危险房屋的处理意见和解危期限；房屋使用安全责任人应当按照督促解危通知书提出的处理意见和解危期限，采取维修加固、拆除等解危措施。
居民自建房经鉴定为C、D级危险房屋且有垮塌危险的，房屋安全鉴定机构应当立即告知委托人，并立即向房屋所在地乡镇人民政府、街道办事处和县级人民政府住房城乡建设主管部门报告，乡镇人民政府、街道办事处应当立即组织采取应急处置措施；房屋使用安全责任人应当立即停止使用并组织人员撤离。
期限余量 · 「自收到房屋安全鉴定报告之日起三日内」
-/
def left_ff808181844230ec01854d9cf0c54147 := remaining .day 3
theorem rule_ff808181844230ec01854d9cf0c54147 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01854d9cf0c54147 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181844230ec01854d9cf0c54147 .day 2, left_ff808181844230ec01854d9cf0c54147 .day 3, left_ff808181844230ec01854d9cf0c54147 .day 4, left_ff808181844230ec01854d9cf0c54147 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文
第三十一条　违反本条例第十一条规定，未经批准或者不在指定地点举行攀岩等活动的，由崀山风景名胜区管理机构责令改正，并处五万元以上、十万元以下罚款。
罚款区间 · 「五万元以上、十万元以下罚款」
-/
def fine_ff808081752b7d43017693742bcd23df := inBand 5000000 10000000
theorem rule_ff808081752b7d43017693742bcd23df (fen : Nat) :
    fine_ff808081752b7d43017693742bcd23df fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081752b7d43017693742bcd23df 4999999, fine_ff808081752b7d43017693742bcd23df 5000000, fine_ff808081752b7d43017693742bcd23df 10000000, fine_ff808081752b7d43017693742bcd23df 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文
第十五条　工会劳动法律监督委员会或者工会劳动法律监督员对用人单位违反劳动法律法规，侵害职工合法权益的问题线索，应当进行登记。对属于工会劳动法律监督范围的，应当自登记之日起三十日内完成调查。经调查，认为用人单位违反劳动法律法规、侵害职工合法权益行为成立的，可以给予口头提示或者报同级工会发出《工会劳动法律监督提示函》。必要时，组织职工和用人单位协商解决。
用人单位和职工不愿协商或者协商不成的，根据需要由同级工会或者由同级工会提请上一级工会向用人单位发出《工会劳动法律监督意见书》。
用人单位应当自收到《工会劳动法律监督意见书》之日起十五日内，向发出意见书的工会作出书面答复。未在规定期限内答复，或者无正当理由拒不改正的，由县级以上总工会向同级人民政府人力资源社会保障部门发出《工会劳动法律监督建议书》，并移交相关资料。
期限余量 · 「自收到《工会劳动法律监督意见书》之日起十五日内」
-/
def left_ff8081818364d90301838826085062b5 := remaining .day 15
theorem rule_ff8081818364d90301838826085062b5 (used : Nat) :
    (∃ r : Int, left_ff8081818364d90301838826085062b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818364d90301838826085062b5 .day 14, left_ff8081818364d90301838826085062b5 .day 15, left_ff8081818364d90301838826085062b5 .day 16, left_ff8081818364d90301838826085062b5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文
第十三条　住房和城乡建设行政管理部门进行资质审查或者资质验证，应当自受理申请之日起15日内按照国家规定的资质等级条件，办理完毕相应手续。
期限余量 · 「自受理申请之日起15日内」
-/
def left_ff80818188d322d50189069b23b644c8 := remaining .day 15
theorem rule_ff80818188d322d50189069b23b644c8 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50189069b23b644c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188d322d50189069b23b644c8 .day 14, left_ff80818188d322d50189069b23b644c8 .day 15, left_ff80818188d322d50189069b23b644c8 .day 16, left_ff80818188d322d50189069b23b644c8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文
第二十二条　监理单位应当与项目法人参照国家有关主管部门制定的标准示范文本，签订书面建设工程监理合同。
建设工程监理合同的主要条款应当包括：监理的范围和内容、双方的权利与义务、监理费的计取标准与支付方式、违约责任、双方约定的其他事项。
项目法人应当自建设工程监理合同签订之日起十五日内，将合同文本报住房和城乡建设行政管理部门备案。
期限余量 · 「自建设工程监理合同签订之日起十五日内」
-/
def left_ff80818188c8b06b0189069c100353b1 := remaining .day 15
theorem rule_ff80818188c8b06b0189069c100353b1 (used : Nat) :
    (∃ r : Int, left_ff80818188c8b06b0189069c100353b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188c8b06b0189069c100353b1 .day 14, left_ff80818188c8b06b0189069c100353b1 .day 15, left_ff80818188c8b06b0189069c100353b1 .day 16, left_ff80818188c8b06b0189069c100353b1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第四十三条　违反本条例第十九条第一款规定，检验检测单位出具虚假检验检测报告的，由县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门责令停业整顿，可并处五千元以上三万元以下罚款；情节严重的，吊销其资质证书。检验检测单位未将检验检测不合格的情况及时报告有关行政主管部门的，由县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门责令改正。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128307b3f7403 := inBand 500000 3000000
theorem rule_4028abcc61277793016128307b3f7403 (fen : Nat) :
    fine_4028abcc61277793016128307b3f7403 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128307b3f7403 499999, fine_4028abcc61277793016128307b3f7403 500000, fine_4028abcc61277793016128307b3f7403 3000000, fine_4028abcc61277793016128307b3f7403 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文
第三十七条　有服兵役义务的公民有下列行为之一的，由县
（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其履行兵役义务，并可处五百元以上三千元以下罚款：
（一）拒绝、逃避兵役登记和体格检查的；
（二）应征公民拒绝、逃避征集的。
有前款第（二）项行为，拒不改正的，在两年内不得被录用为国家公务员、国有企业职工，不得出国或者升学。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc612777930161287629c63413 := inBand 50000 300000
theorem rule_4028abcc612777930161287629c63413 (fen : Nat) :
    fine_4028abcc612777930161287629c63413 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc612777930161287629c63413 49999, fine_4028abcc612777930161287629c63413 50000, fine_4028abcc612777930161287629c63413 300000, fine_4028abcc612777930161287629c63413 300001) =
    (false, true, true, false) := by decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文
第十八条　被督导单位对督导结论有异议的，可以在收到督导结论之日起十五日内向作出督导结论的教育督导机构申请复查。
教育督导机构应当在收到复查申请之日起三十日内作出复查结论。
被督导单位对复查结论仍有异议的，可以在收到复查结论之日起十五日内向上一级教育督导机构提出申诉。上一级教育督导机构应当自收到申诉之日起三十日内作出处理。
期限余量 · 「自收到申诉之日起三十日内」
-/
def left_4028abcc6127779301612810a749510c := remaining .day 30
theorem rule_4028abcc6127779301612810a749510c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612810a749510c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612810a749510c .day 29, left_4028abcc6127779301612810a749510c .day 30, left_4028abcc6127779301612810a749510c .day 31, left_4028abcc6127779301612810a749510c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文
第十六条　有第十五条第二款所列情形，需要办理施工现场机器搅拌混凝土手续的，应当提交以下材料：
（一）申请报告；
（二）施工（生产）许可证复印件；
（三）企业营业执照、资质证书复印件。
建设行政主管部门收到前款规定的材料后，应当在五个工作日内作出决定。
期限余量 · 「五个工作日内」
-/
def left_ff808181927f12760193f26410044c6e := remaining .workday 5
theorem rule_ff808181927f12760193f26410044c6e (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193f26410044c6e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f12760193f26410044c6e .workday 4, left_ff808181927f12760193f26410044c6e .workday 5, left_ff808181927f12760193f26410044c6e .workday 6, left_ff808181927f12760193f26410044c6e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文
第三十八条　违反本条例第十四条第二款规定，未经批准擅自对文物保护单位进行修缮或者擅自变更已批准的文物保护单位修缮工程设计方案中的重要内容进行施工的，由文物行政部门责令改正；明显改变文物原状的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_4028abcc61277793016128055b2446f9 := inBand 5000000 50000000
theorem rule_4028abcc61277793016128055b2446f9 (fen : Nat) :
    fine_4028abcc61277793016128055b2446f9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016128055b2446f9 4999999, fine_4028abcc61277793016128055b2446f9 5000000, fine_4028abcc61277793016128055b2446f9 50000000, fine_4028abcc61277793016128055b2446f9 50000001) =
    (false, true, true, false) := by decide

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文
第二十一条　设区的市、自治州墙体材料改革管理机构应当自收到新型墙体材料产品认定申请书之日起十日内进行审核并签署意见后，报省墙体材料改革管理机构认定。
省墙体材料改革管理机构应当自收到申请资料之日起二十日内进行认定，对符合条件的，发给认定证书;对不符合条件的，应当书面通知申请人并说明理由。
对新型墙体材料的认定不得收取任何费用。
期限余量 · 「自收到申请资料之日起二十日内」
-/
def left_ff80808175265dd40176b1b41adc31ca := remaining .day 20
theorem rule_ff80808175265dd40176b1b41adc31ca (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b1b41adc31ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808175265dd40176b1b41adc31ca .day 19, left_ff80808175265dd40176b1b41adc31ca .day 20, left_ff80808175265dd40176b1b41adc31ca .day 21, left_ff80808175265dd40176b1b41adc31ca .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文
第八条　经营者或者行业主管部门对纳入地方定价目录的服务价格项目，应当按照价格管理权限向价格主管部门提出定价申请，价格主管部门应当自收到申请之日起六十日内作出答复。
期限余量 · 「自收到申请之日起六十日内」
-/
def left_4028abcc612777930161286e11322c56 := remaining .day 60
theorem rule_4028abcc612777930161286e11322c56 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286e11322c56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161286e11322c56 .day 59, left_4028abcc612777930161286e11322c56 .day 60, left_4028abcc612777930161286e11322c56 .day 61, left_4028abcc612777930161286e11322c56 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文
第二十八条　违反本条例第十二条第二款规定，拒不按照除治方案要求履行除治责任的，由林业主管部门或者其授权的单位代为除治，除治费用由森林、林木经营者或者管护单位承担；造成林业有害生物蔓延成灾的，可以由防治检疫机构并处一百元至二千元的罚款；造成经济损失的，依法赔偿损失。
违反本条例第十三条第二款规定，将松科类植物及其木质产品调入以松林为主的林业有害生物重点预防区，造成外来林业有害生物入侵的，由防治检疫机构予以封存、没收、销毁或者责令改变用途，处二百元以上二千元以下的罚款；造成经济损失的，依法赔偿损失。
违反本条例第二十条规定，未妥善保管、未及时回收松木材料或者未向当地防治检疫机构报告，导致疫情传入或扩散蔓延的，由防治检疫机构责令改正，处二千元以上二万元以下的罚款；造成经济损失的，依法赔偿损失。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05c07de3c5ac8 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a05c07de3c5ac8 (fen : Nat) :
    fine_ff8081819ff54ab801a05c07de3c5ac8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05c07de3c5ac8 199999, fine_ff8081819ff54ab801a05c07de3c5ac8 200000, fine_ff8081819ff54ab801a05c07de3c5ac8 2000000, fine_ff8081819ff54ab801a05c07de3c5ac8 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文
第十七条　林产品生产、加工企业和农民专业合作经济组织对林产品监督抽查检验结果有异议的，可以自收到检验结果之日起十五日内，向监督抽查部门或者其上一级部门申请一次复检。监督抽查部门或者其上一级部门应当委托具备规定资质的其他检测机构进行检验，并在十五日内将复检结论告知当事人。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_ff808081752b7d4301769377192e240f := remaining .day 15
theorem rule_ff808081752b7d4301769377192e240f (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301769377192e240f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081752b7d4301769377192e240f .day 14, left_ff808081752b7d4301769377192e240f .day 15, left_ff808081752b7d4301769377192e240f .day 16, left_ff808081752b7d4301769377192e240f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第十三条　省级森林公园总体规划，报省人民政府林业主管部门审批；县级森林公园总体规划，报县级人民政府林业主管部门审批，并报上一级林业主管部门备案。
森林公园总体规划编制完成后，应当自批准之日起十五日内向社会公开。
在森林公园总体规划批准前，不得在森林公园建设永久性设施。
期限余量 · 「自批准之日起十五日内」
-/
def left_ff80808175265dd40176937d14391691 := remaining .day 15
theorem rule_ff80808175265dd40176937d14391691 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176937d14391691 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176937d14391691 .day 14, left_ff80808175265dd40176937d14391691 .day 15, left_ff80808175265dd40176937d14391691 .day 16, left_ff80808175265dd40176937d14391691 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文
第十三条　森林防火期内，禁止在森林防火区野外用火。因防治病虫害、冻害、造林抚育、工程建设等特殊情况确需野外用火的，按照下列程序办理：
（一）向县级人民政府森林防火主管部门提交包括用火目的、地点、面积以及防火安全措施等内容的书面用火申请；
（二）县级人民政府森林防火主管部门应当实地核查用火单位或者个人的防火安全措施；
（三）县级人民政府森林防火主管部门自受理申请之日起十个工作日内提出是否予以批准的意见，并报本级人民政府决定。
经批准野外用火的，用火单位或者个人应当指定专人负责，事先开设防火隔离带，组织扑救人员，在森林火险等级三级以下和二级风以下天气条件下用火；用火结束后，应当检查清理火场，确保火种彻底熄灭。
经批准野外用火的，县级人民政府森林防火主管部门应当派员现场指导和监督。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_2c90e5bb681ce128016855db33810e02 := remaining .workday 10
theorem rule_2c90e5bb681ce128016855db33810e02 (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016855db33810e02 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb681ce128016855db33810e02 .workday 9, left_2c90e5bb681ce128016855db33810e02 .workday 10, left_2c90e5bb681ce128016855db33810e02 .workday 11, left_2c90e5bb681ce128016855db33810e02 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文
第三十条　违反本条例第十条规定，擅自发布农业有害生物预报、警报、农业生物灾害信息的，由县级以上人民政府农业农村主管部门责令停止违法行为，处五千元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80808175265dd40176939d11351844 := inBand 5000000 10000000
theorem rule_ff80808175265dd40176939d11351844 (fen : Nat) :
    fine_ff80808175265dd40176939d11351844 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80808175265dd40176939d11351844 4999999, fine_ff80808175265dd40176939d11351844 5000000, fine_ff80808175265dd40176939d11351844 10000000, fine_ff80808175265dd40176939d11351844 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文
第四十条　违反本条例第十九条第二款规定，损毁、窃取钟乳石料，破坏溶洞景观的，责令停止违法行为，没收钟乳石料和违法所得，依法赔偿损失，并处一千元以上、一万元以下的罚款。
罚款区间 · 「一千元以上、一万元以下的罚款」
-/
def fine_ff808081752b7d430176939a094e2582 := inBand 100000 1000000
theorem rule_ff808081752b7d430176939a094e2582 (fen : Nat) :
    fine_ff808081752b7d430176939a094e2582 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430176939a094e2582 99999, fine_ff808081752b7d430176939a094e2582 100000, fine_ff808081752b7d430176939a094e2582 1000000, fine_ff808081752b7d430176939a094e2582 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文
第二十八条　违反本条例第二十条第一款规定，机动车辆在未兼作道路的堤顶、坝顶以及水闸工作桥上通行的，由县级以上人民政府水行政主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817b53bcc1017b5880d97309af := inBand 10000 50000
theorem rule_ff8081817b53bcc1017b5880d97309af (fen : Nat) :
    fine_ff8081817b53bcc1017b5880d97309af fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817b53bcc1017b5880d97309af 9999, fine_ff8081817b53bcc1017b5880d97309af 10000, fine_ff8081817b53bcc1017b5880d97309af 50000, fine_ff8081817b53bcc1017b5880d97309af 50001) =
    (false, true, true, false) := by decide

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文
第十八条　违反本条例规定的，由县级以上人民政府水行政主管部门按照下列规定处理：
（一）未办理项目初步设计审批手续擅自施工建设的，责令停止违法建设，限期补办手续，可以处一万元以上十万元以下的罚款。
（二）水能资源开发利用项目未组织竣工验收或者验收不合格，擅自交付使用的，或者不合格的按照合格验收的，责令改正，处项目合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181927f12760193f26411174c84 := inBand 1000000 10000000
theorem rule_ff808181927f12760193f26411174c84 (fen : Nat) :
    fine_ff808181927f12760193f26411174c84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f12760193f26411174c84 999999, fine_ff808181927f12760193f26411174c84 1000000, fine_ff808181927f12760193f26411174c84 10000000, fine_ff808181927f12760193f26411174c84 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第四十三条　违反本条例第三十一条第一款规定，运砂船舶装运河道砂石，未持有县级人民政府水行政主管部门核发的采运管理单的,由县级以上人民政府水行政主管部门没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808177e75f8801785804836476f3 := inBand 1000000 5000000
theorem rule_ff80808177e75f8801785804836476f3 (fen : Nat) :
    fine_ff80808177e75f8801785804836476f3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e75f8801785804836476f3 999999, fine_ff80808177e75f8801785804836476f3 1000000, fine_ff80808177e75f8801785804836476f3 5000000, fine_ff80808177e75f8801785804836476f3 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第三十条　违反本条例第十三条规定的，由县级以上人民政府交通运输主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817b52b1b0017b58684d940fc0 := inBand 1000000 3000000
theorem rule_ff8081817b52b1b0017b58684d940fc0 (fen : Nat) :
    fine_ff8081817b52b1b0017b58684d940fc0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817b52b1b0017b58684d940fc0 999999, fine_ff8081817b52b1b0017b58684d940fc0 1000000, fine_ff8081817b52b1b0017b58684d940fc0 3000000, fine_ff8081817b52b1b0017b58684d940fc0 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文
第四十九条　违反本条例第二十七条第四款规定，在湖区天然水域投肥投饵养殖的，责令停止违法行为；拒不停止违法行为的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a0428308180ed9 := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a0428308180ed9 (fen : Nat) :
    fine_ff8081819ff54a6401a0428308180ed9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0428308180ed9 999999, fine_ff8081819ff54a6401a0428308180ed9 1000000, fine_ff8081819ff54a6401a0428308180ed9 5000000, fine_ff8081819ff54a6401a0428308180ed9 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文
第三十一条　违反本条例第十九条第一款第五项规定，在堤防保护范围内，从事危害堤防安全的爆破、打井、采石、取土等活动的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为，排除妨碍或者采取其他补救措施，可以处一万元以上三万元以下罚款；情节严重，造成堤防毁损的，可以处三万元以上五万元以下罚款。
违反本条例第二十二条第一款规定，擅自在防洪大堤、渍堤或者主要间堤上开口的，由省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门责令停止违法行为，限期恢复原状，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818188d322d50189069fe5fd44f1 := inBand 1000000 3000000
theorem rule_ff80818188d322d50189069fe5fd44f1 (fen : Nat) :
    fine_ff80818188d322d50189069fe5fd44f1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818188d322d50189069fe5fd44f1 999999, fine_ff80818188d322d50189069fe5fd44f1 1000000, fine_ff80818188d322d50189069fe5fd44f1 3000000, fine_ff80818188d322d50189069fe5fd44f1 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文
第十三条　从事测绘活动的单位应当依法取得测绘资质证书。从事测绘活动的专业技术人员应当具备相应的执业资格条件。
申请甲级导航电子地图制作测绘资质的单位，应当向省人民政府自然资源主管部门提出申请；省人民政府自然资源主管部门应当提出初审意见，报国务院自然资源主管部门审批。
申请其他测绘资质的单位，应当向省人民政府自然资源主管部门提出审查申请。审查合格的，核发测绘资质证书；审查不合格的，应当书面说明理由并退回全部申请资料。
测绘单位名称、注册地址、法定代表人发生变更的，应当向审批机关提交有关部门的核准材料，申请换发新的测绘资质证书；专业技术人员或者技术装备发生变化可能影响资质条件的，应当在三十日内通过全国测绘资质管理信息系统申请更新有关信息。
期限余量 · 「三十日内」
-/
def left_ff8081818d736e08018dcafead855f2c := remaining .day 30
theorem rule_ff8081818d736e08018dcafead855f2c (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018dcafead855f2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736e08018dcafead855f2c .day 29, left_ff8081818d736e08018dcafead855f2c .day 30, left_ff8081818d736e08018dcafead855f2c .day 31, left_ff8081818d736e08018dcafead855f2c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文
第六十条　消费者向有关行政管理部门投诉的，该部门应当自收到投诉之日起七个工作日内，予以处理并告知消费者。
期限余量 · 「自收到投诉之日起七个工作日内」
-/
def left_ff80808175265dd40176b1b17d0631ac := remaining .workday 7
theorem rule_ff80808175265dd40176b1b17d0631ac (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b1b17d0631ac .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808175265dd40176b1b17d0631ac .workday 6, left_ff80808175265dd40176b1b17d0631ac .workday 7, left_ff80808175265dd40176b1b17d0631ac .workday 8, left_ff80808175265dd40176b1b17d0631ac .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文
第十二条　提出机关对涉案物价格认定有异议的，可以自收到价格认定书之日起六十日内，向上一级价格认定机构提出复核。提出复核不得超过两次。国家另有规定的，从其规定。
价格认定机构应当自受理复核之日起十五日内或者约定期限内作出复核决定。
提出机关在收到价格认定书或者复核决定书后，应当及时告知当事人、利害关系人并告知其提出复核的期限。当事人、利害关系人对价格认定或者复核决定有异议，可以在规定的期限内向提出机关提出复核申请，提出机关应当提出复核。
期限余量 · 「自受理复核之日起十五日内」
-/
def left_ff808181927f0e7b01928f5cb9722628 := remaining .day 15
theorem rule_ff808181927f0e7b01928f5cb9722628 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01928f5cb9722628 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01928f5cb9722628 .day 14, left_ff808181927f0e7b01928f5cb9722628 .day 15, left_ff808181927f0e7b01928f5cb9722628 .day 16, left_ff808181927f0e7b01928f5cb9722628 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第二十二条　委托人认为鉴证有遗漏的，可以在收到价格鉴证结论书之日起十日内要求原价格鉴证机构补充鉴证。
案件当事人认为价格鉴证结论有遗漏或者对价格鉴证结论有异议，要求补充鉴证或者复核裁定的，应当自收到价格鉴证结论书副本之日起五日内向委托人提出。委托人应当根据案件当事人的请求在五日内要求原价格鉴证机构补充鉴证或者申请上级价格鉴证机构复核裁定。
期限余量 · 「自收到价格鉴证结论书副本之日起五日内」
-/
def left_4028abcc612777930161281dc9ff5f15 := remaining .day 5
theorem rule_4028abcc612777930161281dc9ff5f15 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281dc9ff5f15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161281dc9ff5f15 .day 4, left_4028abcc612777930161281dc9ff5f15 .day 5, left_4028abcc612777930161281dc9ff5f15 .day 6, left_4028abcc612777930161281dc9ff5f15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文
第七十三条　违反本条例第六十条规定，湘江高等级航道枢纽船闸业主单位因维护不力，造成船闸设备不能正常运转、影响通航的，由航道管理机构责令限期改正；逾期不改正的，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612812f8dc537f := inBand 1000000 5000000
theorem rule_4028abcc6127779301612812f8dc537f (fen : Nat) :
    fine_4028abcc6127779301612812f8dc537f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612812f8dc537f 999999, fine_4028abcc6127779301612812f8dc537f 1000000, fine_4028abcc6127779301612812f8dc537f 5000000, fine_4028abcc6127779301612812f8dc537f 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文
第二十一条　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
建设项目擅自占用省级重要湿地的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，可以按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款。违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ad93f33019adcc92921161f := inBand 50000 200000
theorem rule_ff8081819ad93f33019adcc92921161f (fen : Nat) :
    fine_ff8081819ad93f33019adcc92921161f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ad93f33019adcc92921161f 49999, fine_ff8081819ad93f33019adcc92921161f 50000, fine_ff8081819ad93f33019adcc92921161f 200000, fine_ff8081819ad93f33019adcc92921161f 200001) =
    (false, true, true, false) := by decide

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文
第五条　烟花爆竹生产企业存在下列情形之一的，由应急管理部门或者受其委托的乡镇人民政府（街道办事处）责令改正、消除安全隐患，处三万元以上五万元以下的罚款；拒不改正、未按照要求消除安全隐患，或者自作出行政处罚决定之日起一年内再次出现同一违法行为的，由应急管理部门责令停产停业整顿不少于三个月；情节严重或者经停产停业整顿仍不具备安全生产条件的，由发证机关依法吊销安全生产许可证；依法追究有关人员责任：
（一）工（库）房实际作业人员数量超过核定人数；
（二）工（库）房实际滞留、存储药量超过核定药量；
（三）生产的产品种类、危险等级超许可范围；
（四）明显超过设施设备设计生产能力生产；
（五）擅自改变设计用途使用工（库）房，增加安全隐患；
（六）擅自改变生产工艺流程，增加安全隐患。
下列情形属于前款规定的情节严重情形：
（一）藏匿黑火药、烟火药、引火线、退役火药的；
（二）超许可范围生产A级产品的；
（三）在无药工（库）房或者1.3级工（库）房从事1.1级作业，以及在无药工（库）房或者1.3级工（库）房存放应当放在1.1级工（库）房的危险品的；
（四）法律法规规定的其他情形。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff8081819f12cdb7019f3f3cda9a5539 := inBand 3000000 5000000
theorem rule_ff8081819f12cdb7019f3f3cda9a5539 (fen : Nat) :
    fine_ff8081819f12cdb7019f3f3cda9a5539 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081819f12cdb7019f3f3cda9a5539 2999999, fine_ff8081819f12cdb7019f3f3cda9a5539 3000000, fine_ff8081819f12cdb7019f3f3cda9a5539 5000000, fine_ff8081819f12cdb7019f3f3cda9a5539 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第二十四条　需要使用管道燃气或者扩大管道燃气使用范围、变更管道燃气使用地点以及改装、拆迁管道燃气设施的用户，应当向管道燃气供应企业提出申请；管道燃气供应企业应当自接到申请之日起十日内答复。
期限余量 · 「自接到申请之日起十日内」
-/
def left_ff8081817bbfc9f2017bc01de01c00b5 := remaining .day 10
theorem rule_ff8081817bbfc9f2017bc01de01c00b5 (used : Nat) :
    (∃ r : Int, left_ff8081817bbfc9f2017bc01de01c00b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817bbfc9f2017bc01de01c00b5 .day 9, left_ff8081817bbfc9f2017bc01de01c00b5 .day 10, left_ff8081817bbfc9f2017bc01de01c00b5 .day 11, left_ff8081817bbfc9f2017bc01de01c00b5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第十九条　业主委员会应当自选举产生之日起三十日内，将业主大会会议决定、管理规约、业主大会议事规则、业主委员会委员名单等材料报物业所在地的县（市、区）人民政府物业管理行政主管部门和街道办事处或乡镇人民政府备案，并书面告知相关居（村）民委员会。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff80818181d821ec0181f6c525be6071 := remaining .day 30
theorem rule_ff80818181d821ec0181f6c525be6071 (used : Nat) :
    (∃ r : Int, left_ff80818181d821ec0181f6c525be6071 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181d821ec0181f6c525be6071 .day 29, left_ff80818181d821ec0181f6c525be6071 .day 30, left_ff80818181d821ec0181f6c525be6071 .day 31, left_ff80818181d821ec0181f6c525be6071 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文
第四十二条　违反本条例第三十七条规定，重点排污单位不如实公开主要污染物排放情况或者防治污染设施运行情况的，由生态环境主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818198a7ecd40198cbe1dc275e38 := inBand 1000000 3000000
theorem rule_ff80818198a7ecd40198cbe1dc275e38 (fen : Nat) :
    fine_ff80818198a7ecd40198cbe1dc275e38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818198a7ecd40198cbe1dc275e38 999999, fine_ff80818198a7ecd40198cbe1dc275e38 1000000, fine_ff80818198a7ecd40198cbe1dc275e38 3000000, fine_ff80818198a7ecd40198cbe1dc275e38 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文
第十九条　生猪屠宰场所屠宰的种猪、晚阉猪肉品出场时，未在生猪胴体上加盖专用标识、未在肉品品质检验合格证上注明种猪或者晚阉猪的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，处五千元以上一万元以下的罚款。
销售种猪、晚阉猪产品，未在销售场所以明示方式告知消费者的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181907351a50191300be672609e := inBand 100000 500000
theorem rule_ff808181907351a50191300be672609e (fen : Nat) :
    fine_ff808181907351a50191300be672609e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181907351a50191300be672609e 99999, fine_ff808181907351a50191300be672609e 100000, fine_ff808181907351a50191300be672609e 500000, fine_ff808181907351a50191300be672609e 500001) =
    (false, true, true, false) := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第二十七条　供电企业应当在其营业场所公示用电办理程序、服务规范、收费项目和标准，优化售电与缴费的网点、方式及流程。
供电企业应当为用户提供用电量、电价、电费以及相关事项的查询服务。用户对查询结果有异议的，供电企业应当自提出异议之日起三个工作日内予以处理并答复。
期限余量 · 「自提出异议之日起三个工作日内」
-/
def left_4028abcc612777930161288df6304452 := remaining .workday 3
theorem rule_4028abcc612777930161288df6304452 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288df6304452 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161288df6304452 .workday 2, left_4028abcc612777930161288df6304452 .workday 3, left_4028abcc612777930161288df6304452 .workday 4, left_4028abcc612777930161288df6304452 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文
第二十八条　调解组织或者具有行政调解职责的单位发现矛盾纠纷后或者收到当事人申请后，应当依法及时进行调解；当事人明确拒绝调解或者调解不成的，应当及时告知当事人选择其他合法途径化解矛盾纠纷。
当事人申请调解的，可以采取口头或者书面方式提出。调解组织收到当事人调解申请后，应当予以登记，并征求其他当事人的意见，自收到调解申请之日起三个工作日内作出是否受理的决定。不予受理的，应当书面告知当事人并说明理由。
具有行政调解职责的单位对自然资源、生态环境、公共安全、食品药品安全、劳动人事等领域的纠纷，以及涉及人数较多、可能影响社会稳定的纠纷，应当依职权主动进行调解；处理具有民事权利义务内容的纠纷，经双方当事人同意，可以交由有关调解组织调解。
期限余量 · 「自收到调解申请之日起三个工作日内」
-/
def left_ff8081819998eb470199cd248eb052e3 := remaining .workday 3
theorem rule_ff8081819998eb470199cd248eb052e3 (used : Nat) :
    (∃ r : Int, left_ff8081819998eb470199cd248eb052e3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819998eb470199cd248eb052e3 .workday 2, left_ff8081819998eb470199cd248eb052e3 .workday 3, left_ff8081819998eb470199cd248eb052e3 .workday 4, left_ff8081819998eb470199cd248eb052e3 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文
第二十八条　采矿权人在采矿许可证有效期内或者有效期届满时，停办、关闭矿山的，应当自决定停办或者关闭矿山之日起三十日内到原发证机关办理采矿许可证注销手续。
采矿权人停办或者关闭矿山，必须按照有关法律、法规规定，完成土地复垦、水土保持、植被恢复等工作。停办矿山的，必须采取措施将资源保持在能够继续开采的状态。
期限余量 · 「自决定停办或者关闭矿山之日起三十日内」
-/
def left_ff80808175265dd40176b197d5ea308b := remaining .day 30
theorem rule_ff80808175265dd40176b197d5ea308b (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b197d5ea308b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd40176b197d5ea308b .day 29, left_ff80808175265dd40176b197d5ea308b .day 30, left_ff80808175265dd40176b197d5ea308b .day 31, left_ff80808175265dd40176b197d5ea308b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文
第二十六条　参保单位或者参保人涉嫌以欺诈、伪造证明材料或者其他手段骗取社会保险基金支出且不配合调查的，社会保险经办机构可以暂停支付或者结算社会保险费用、待遇，并告知当事人，当事人有权进行陈述、申辩。
除法律、法规另有规定外，社会保险经办机构应当在六十日内查证核实。经查证核实，不属于骗取社会保险基金支出的，应当及时恢复支付、补发或者结算；属于骗取社会保险基金支出的，按照《中华人民共和国社会保险法》以及国务院《社会保险经办条例》、《医疗保障基金使用监督管理条例》等规定处理。
期限余量 · 「六十日内」
-/
def left_ff8081818c24da9e018c391bf8685a7a := remaining .day 60
theorem rule_ff8081818c24da9e018c391bf8685a7a (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c391bf8685a7a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818c24da9e018c391bf8685a7a .day 59, left_ff8081818c24da9e018c391bf8685a7a .day 60, left_ff8081818c24da9e018c391bf8685a7a .day 61, left_ff8081818c24da9e018c391bf8685a7a .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文
第三十二条　信用主体认为其社会信用信息的内容存在错误、遗漏，或者信息征集、披露、使用过程中侵犯其合法权益的，可以向社会信用信息提供单位或者社会信用工作主管部门提出异议申请。
社会信用信息提供单位或者社会信用工作主管部门收到异议申请后，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内进行审核并处理；需要其他单位协助核查信息的，应当自收到异议申请之日起五个工作日内进行核查并处理。处理结果应当书面通知异议申请人。
异议申请处理期间，应当对异议信息进行标注。
期限余量 · 「自收到异议申请之日起三个工作日内」
-/
def left_ff8081818160c15201816524c9f322f1 := remaining .workday 3
theorem rule_ff8081818160c15201816524c9f322f1 (used : Nat) :
    (∃ r : Int, left_ff8081818160c15201816524c9f322f1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818160c15201816524c9f322f1 .workday 2, left_ff8081818160c15201816524c9f322f1 .workday 3, left_ff8081818160c15201816524c9f322f1 .workday 4, left_ff8081818160c15201816524c9f322f1 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文
第九条　违反本规定露天焚烧秸秆的，由乡镇人民政府、街道办事处责令改正；拒不改正的，可以处五百元罚款；情节严重的，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a0571e86607c76 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0571e86607c76 (fen : Nat) :
    fine_ff8081819ff54a6401a0571e86607c76 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0571e86607c76 49999, fine_ff8081819ff54a6401a0571e86607c76 50000, fine_ff8081819ff54a6401a0571e86607c76 200000, fine_ff8081819ff54a6401a0571e86607c76 200001) =
    (false, true, true, false) := by decide

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文
第二十六条　违反本条例规定，未经风景名胜区管理机构审核，在风景名胜区内从事摆摊设点、照相摄影、游艺娱乐、餐饮服务等经营活动的，由风景名胜区管理机构责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff80808175265dd4017693a34cf4187b := inBand 100000 1000000
theorem rule_ff80808175265dd4017693a34cf4187b (fen : Nat) :
    fine_ff80808175265dd4017693a34cf4187b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808175265dd4017693a34cf4187b 99999, fine_ff80808175265dd4017693a34cf4187b 100000, fine_ff80808175265dd4017693a34cf4187b 1000000, fine_ff80808175265dd4017693a34cf4187b 1000001) =
    (false, true, true, false) := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文
第四十一条　违反本条例第十九条第三款规定，擅自设置、移动、涂污、损毁红色资源保护标志的，由县级人民政府文化和旅游部门责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817b52b1b0017b58619e010f73 := inBand 20000 200000
theorem rule_ff8081817b52b1b0017b58619e010f73 (fen : Nat) :
    fine_ff8081817b52b1b0017b58619e010f73 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817b52b1b0017b58619e010f73 19999, fine_ff8081817b52b1b0017b58619e010f73 20000, fine_ff8081817b52b1b0017b58619e010f73 200000, fine_ff8081817b52b1b0017b58619e010f73 200001) =
    (false, true, true, false) := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文
第三十一条　伦理审查委员会应当自受理申请之日起三十日内对细胞和基因临床研究、临床试验项目进行伦理审查，并出具审查意见。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_ff8081819ff54a6401a05bffcde32295 := remaining .day 30
theorem rule_ff8081819ff54a6401a05bffcde32295 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a05bffcde32295 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a05bffcde32295 .day 29, left_ff8081819ff54a6401a05bffcde32295 .day 30, left_ff8081819ff54a6401a05bffcde32295 .day 31, left_ff8081819ff54a6401a05bffcde32295 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文
第十三条　县级以上人民政府有关部门按照职责分工，向符合统计调查条件但尚未建立统计调查关系的国家机关、企业事业单位和其他组织以及个体工商户发出书面告知书，告知其建立统计调查关系的义务、申报要求、申报时间以及异议处理程序等内容，并将相关信息推送本级人民政府统计机构。被告知对象应当自收到告知书之日起三十日内，按照国家有关规定向所属辖区县级人民政府统计机构申报。
建立统计调查关系的对象发生注销、吊销、长期停歇业或者年度经营规模未达规模标准等情形的，县级以上人民政府统计机构依法解除统计调查关系。
期限余量 · 「自收到告知书之日起三十日内」
-/
def left_ff8081819ad93ff5019adcd4fef018e9 := remaining .day 30
theorem rule_ff8081819ad93ff5019adcd4fef018e9 (used : Nat) :
    (∃ r : Int, left_ff8081819ad93ff5019adcd4fef018e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ad93ff5019adcd4fef018e9 .day 29, left_ff8081819ad93ff5019adcd4fef018e9 .day 30, left_ff8081819ad93ff5019adcd4fef018e9 .day 31, left_ff8081819ad93ff5019adcd4fef018e9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文
第四十条　违反本条例第十三条第一款规定，施工图设计文件审查的机构未按照绿色建筑标准要求进行审查或者对不符合绿色建筑标准要求的施工图设计文件出具施工图审查合格意见的，由县级以上人民政府住房和城乡建设主管部门责令改正，处一万元以上三万元以下的罚款；情节严重的，给予该审查机构一年以内不得从事施工图设计审查的处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817b149f83017b2db3b63c2954 := inBand 1000000 3000000
theorem rule_ff8081817b149f83017b2db3b63c2954 (fen : Nat) :
    fine_ff8081817b149f83017b2db3b63c2954 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817b149f83017b2db3b63c2954 999999, fine_ff8081817b149f83017b2db3b63c2954 1000000, fine_ff8081817b149f83017b2db3b63c2954 3000000, fine_ff8081817b149f83017b2db3b63c2954 3000001) =
    (false, true, true, false) := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文
第五十四条　网络运营者违反本条例第二十三条规定，对法律、行政法规禁止发布或者传输的信息未停止传输、采取消除等处置措施、防止信息扩散、保存有关记录的，由县级以上网信部门或者有关部门根据管理权限责令改正，给予警告，没收违法所得；拒不改正或者情节严重的，处十万元以上五十万元以下罚款，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817ddb1774017dea2a41241fc9 := inBand 1000000 10000000
theorem rule_ff8081817ddb1774017dea2a41241fc9 (fen : Nat) :
    fine_ff8081817ddb1774017dea2a41241fc9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817ddb1774017dea2a41241fc9 999999, fine_ff8081817ddb1774017dea2a41241fc9 1000000, fine_ff8081817ddb1774017dea2a41241fc9 10000000, fine_ff8081817ddb1774017dea2a41241fc9 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文
第三十一条　违反本条例第十九条、第二十三条第一款规定的，由县级以上人民政府农业行政主管部门责令限期改正；逾期不改正的，处以被占用耕地每平方米十元以上三十元以下的罚款。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def fine_4028abcc612777930161281d619e5ea7 := inBand 1000 3000
theorem rule_4028abcc612777930161281d619e5ea7 (fen : Nat) :
    fine_4028abcc612777930161281d619e5ea7 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_4028abcc612777930161281d619e5ea7 999, fine_4028abcc612777930161281d619e5ea7 1000, fine_4028abcc612777930161281d619e5ea7 3000, fine_4028abcc612777930161281d619e5ea7 3001) =
    (false, true, true, false) := by decide

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文
第十六条　用人单位有下列行为之一的，由县级以上人民政府卫生健康行政部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款：
（一）未按照规定建立并落实职业病防治责任制的；
（二）未按照规定制定并落实职业病危害隐患排查治理制度的；
（三）未按照规定建立职业病防治管理台账的。
用人单位主要负责人未履行职业病防治管理职责的，由县级以上人民政府卫生健康行政部门责令改正。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818364d9f60183b6d4cd700d7d := inBand 1000000 5000000
theorem rule_ff8081818364d9f60183b6d4cd700d7d (fen : Nat) :
    fine_ff8081818364d9f60183b6d4cd700d7d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818364d9f60183b6d4cd700d7d 999999, fine_ff8081818364d9f60183b6d4cd700d7d 1000000, fine_ff8081818364d9f60183b6d4cd700d7d 5000000, fine_ff8081818364d9f60183b6d4cd700d7d 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文
第二十九条　企业、事业单位工会委员会应当在职工代表大会闭会之日起七个工作日内，将会议的有关情况报告上一级工会委员会。
期限余量 · 「七个工作日内」
-/
def left_4028abcc6127779301612817192657b0 := remaining .workday 7
theorem rule_4028abcc6127779301612817192657b0 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817192657b0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc6127779301612817192657b0 .workday 6, left_4028abcc6127779301612817192657b0 .workday 7, left_4028abcc6127779301612817192657b0 .workday 8, left_4028abcc6127779301612817192657b0 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文
第十九条　行政执法机关对公民、法人和其他组织依法可以提出申请的事项，应当公开申请的条件、程序、期限。对受理的申请，行政执法机关应当及时审查，有规定期限的，从其规定；没有规定期限的，一般应当在30日内作出决定，不得拖延。
申请人对行政执法机关不受理申请、逾期不答复申请或者不批准申请不服而提出申诉，行政执法机关应当及时复审，并在15日内答复当事人。法律另有规定的，从其规定。
期限余量 · 「15日内」
-/
def left_4028abcc612777930161285235e311e9 := remaining .day 15
theorem rule_4028abcc612777930161285235e311e9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285235e311e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285235e311e9 .day 14, left_4028abcc612777930161285235e311e9 .day 15, left_4028abcc612777930161285235e311e9 .day 16, left_4028abcc612777930161285235e311e9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文
第七条　县级综治机构应当在受理见义勇为行为申报、举荐之日起三十个工作日内进行调查核实，提出意见，报本级人民政府确认。县级人民政府应当在二十个工作日内作出确认决定。
县级综治机构对见义勇为行为进行调查核实时，有关单位和个人应当予以配合。
涉及治安、刑事案件的见义勇为行为的确认，应当有公安机关出具的相关证明材料。
见义勇为行为的受益人应当如实向有关单位、人员提供见义勇为行为证据或者其他有关情况。
期限余量 · 「三十个工作日内」
-/
def left_4028abcc61277793016128187dd55934 := remaining .workday 30
theorem rule_4028abcc61277793016128187dd55934 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128187dd55934 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc61277793016128187dd55934 .workday 29, left_4028abcc61277793016128187dd55934 .workday 30, left_4028abcc61277793016128187dd55934 .workday 31, left_4028abcc61277793016128187dd55934 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文
第六条　规范性文件应当自公布之日起三十日内报送备案。
报送备案时，应当一并报送备案文件的电子版和纸质版。报送规范性文件备案，应当提交备案报告、公告或者政府令、规范性文件文本、说明、主要依据及其他参考资料等。
制定机关应当于每年1月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人大常委会。
县级以上人大常委会应当在每年第一季度向社会公布上一年度备案登记的规范性文件目录。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f12760193af8b6305538a := remaining .day 30
theorem rule_ff808181927f12760193af8b6305538a (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193af8b6305538a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760193af8b6305538a .day 29, left_ff808181927f12760193af8b6305538a .day 30, left_ff808181927f12760193af8b6305538a .day 31, left_ff808181927f12760193af8b6305538a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文
第二十九条　非法制造、贩卖警务辅助人员制式服装、标识的，由公安机关予以没收，处违法所得二倍以上五倍以下罚款；非法使用警务辅助人员制式服装、标识的，由公安机关予以没收，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081752b7d430176b69034ea44e6 := inBand 100000 500000
theorem rule_ff808081752b7d430176b69034ea44e6 (fen : Nat) :
    fine_ff808081752b7d430176b69034ea44e6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081752b7d430176b69034ea44e6 99999, fine_ff808081752b7d430176b69034ea44e6 100000, fine_ff808081752b7d430176b69034ea44e6 500000, fine_ff808081752b7d430176b69034ea44e6 500001) =
    (false, true, true, false) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文
第二十九条　通信用户认为通信业务经营者侵犯自己合法权益的，可以向通信业务经营者投诉，通信业务经营者应当在接到投诉之日起十五日内答复；对答复结果不满意或者通信业务经营者在十五日内未答复的，通信用户可以向省通信管理机构或者其设立的专门申诉机构申诉，收到申诉的机构应当自收到申诉之日起三十日内处理并向申诉者反馈处理结果。
通信用户认为通信业务经营者侵犯自己合法权益的，也可以向消费者委员会投诉或者向人民法院起诉。
期限余量 · 「自收到申诉之日起三十日内」
-/
def left_ff808081752b7d430176b1aad5d43f3a := remaining .day 30
theorem rule_ff808081752b7d430176b1aad5d43f3a (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176b1aad5d43f3a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430176b1aad5d43f3a .day 29, left_ff808081752b7d430176b1aad5d43f3a .day 30, left_ff808081752b7d430176b1aad5d43f3a .day 31, left_ff808081752b7d430176b1aad5d43f3a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文
第二十八条　违反本条例第九条第一款规定，出租汽车客运经营者以预设目的地等方式从事定线运输的，由县级以上人民政府交通运输主管部门责令改正，没收违法所得，违法所得五千元以上的，处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足五千元的，处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def fine_ff808181927f093101928dea7d131cf1 := inBand 300000 2000000
theorem rule_ff808181927f093101928dea7d131cf1 (fen : Nat) :
    fine_ff808181927f093101928dea7d131cf1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_ff808181927f093101928dea7d131cf1 299999, fine_ff808181927f093101928dea7d131cf1 300000, fine_ff808181927f093101928dea7d131cf1 2000000, fine_ff808181927f093101928dea7d131cf1 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文
第二十一条　邮政企业对具备通邮条件的新增用户，应当自用户申请办理邮件投递手续之日起七日内安排投递；对不具备通邮条件的，应当将邮件投递至与用户商定的邮件代收点。
期限余量 · 「自用户申请办理邮件投递手续之日起七日内」
-/
def left_4028abcc61277793016128898014405d := remaining .day 7
theorem rule_4028abcc61277793016128898014405d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128898014405d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128898014405d .day 6, left_4028abcc61277793016128898014405d .day 7, left_4028abcc61277793016128898014405d .day 8, left_4028abcc61277793016128898014405d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文
第三十六条　本条例规定应当征得铁路运输企业同意方可从事的活动，铁路运输企业应当自收到申请之日起二十日内答复；依法需要安全评估或者专家论证的，安全评估或者专家论证的时间不计算在铁路运输企业的答复时限内，铁路运输企业应当书面告知评估论证所需时间。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff8081819ff541ea01a05c1033336969 := remaining .day 20
theorem rule_ff8081819ff541ea01a05c1033336969 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05c1033336969 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff541ea01a05c1033336969 .day 19, left_ff8081819ff541ea01a05c1033336969 .day 20, left_ff8081819ff541ea01a05c1033336969 .day 21, left_ff8081819ff541ea01a05c1033336969 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文
第二十五条　违反本条例第十六条第一款规定的行为，法律法规规定了处罚的，从其规定；有罚款处罚的，在处罚幅度内从重处罚。
违反本条例第十六条第二款第一项规定的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款。
违反本条例第十六条第二款第二项规定的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
违反本条例第十六条第二款第三项规定的，由县级以上人民政府环境卫生主管部门责令改正，对个人处二百元以下罚款，对单位处十万元以上一百万元以下罚款；有违法所得的，没收违法所得。
违反本条例第十六条第二款第四项规定的，由县级以上人民政府农业农村主管部门责令改正，限期拆除。
违反本条例的行为，造成绿心生态环境损害的，有权机关和法定组织有权要求侵权人依法承担修复责任、赔偿损失和有关费用；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818fe2c6ba018ff1fdcd9f3065 := inBand 1000000 5000000
theorem rule_ff8081818fe2c6ba018ff1fdcd9f3065 (fen : Nat) :
    fine_ff8081818fe2c6ba018ff1fdcd9f3065 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818fe2c6ba018ff1fdcd9f3065 999999, fine_ff8081818fe2c6ba018ff1fdcd9f3065 1000000, fine_ff8081818fe2c6ba018ff1fdcd9f3065 5000000, fine_ff8081818fe2c6ba018ff1fdcd9f3065 5000001) =
    (false, true, true, false) := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文
第二十四条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）雷电防护装置设计未经审核或者审核不合格，擅自施工的；
（二）无资质或超越资质许可范围从事雷电防护装置检测的；
（三）雷电防护装置未经验收或者验收不合格，擅自投入使用的；
（四）在雷电防护装置设计、施工、检测中弄虚作假的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818c24df58018c84ec580e309c := inBand 5000000 10000000
theorem rule_ff8081818c24df58018c84ec580e309c (fen : Nat) :
    fine_ff8081818c24df58018c84ec580e309c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818c24df58018c84ec580e309c 4999999, fine_ff8081818c24df58018c84ec580e309c 5000000, fine_ff8081818c24df58018c84ec580e309c 10000000, fine_ff8081818c24df58018c84ec580e309c 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文
第三十九条　违反本条例规定，有下列行为之一的，由韶山市人民政府责令停止违法行为，没收违法所得，并处三千元以上二万元以下的罚款：
（一）纠缠、胁迫、诱骗游客购买商品、接受服务，索要或者骗取游客额外费用；
（二）非法生产、销售纪念物品、旅游商品；
（三）利用封建迷信骗取财物。
罚款区间 · 「三千元以上二万元以下的罚款」
-/
def fine_ff80808175265dd40176937fc41716c1 := inBand 300000 2000000
theorem rule_ff80808175265dd40176937fc41716c1 (fen : Nat) :
    fine_ff80808175265dd40176937fc41716c1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_ff80808175265dd40176937fc41716c1 299999, fine_ff80808175265dd40176937fc41716c1 300000, fine_ff80808175265dd40176937fc41716c1 2000000, fine_ff80808175265dd40176937fc41716c1 2000001) =
    (false, true, true, false) := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文
第四十二条　违反本条例规定，有下列行为之一的，由风景名胜区管理机构给予处罚：
（一）在风景名胜区内进行开山、采石、开矿、围湖造地等破坏景观、植被和地形地貌的活动的，责令停止违法行为、限期恢复原状，没收违法所得，并处五十万元以上七十万元以下的罚款；情节特别严重的，并处七十万元以上一百万元以下的罚款；
（二）个人在风景名胜区内进行开荒、毁损溶洞资源等破坏景观、植被和地形地貌的活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款；
（三）燃放孔明灯等带有明火的空中飘移物，在禁火区内吸烟、生火、烧香点烛、燃放烟花爆竹等破坏景观、植被的，责令改正，拒不改正的，可处一千元以上一万元以下的罚款。
违反本条例规定，在风景名胜区核心景区内新建、扩建居民住宅的，由风景名胜区管理机构责令停止建设，限期自行拆除。
罚款区间 · 「七十万元以上一百万元以下的罚款」
-/
def fine_ff80808175265dd40176936dfe001600 := inBand 70000000 100000000
theorem rule_ff80808175265dd40176936dfe001600 (fen : Nat) :
    fine_ff80808175265dd40176936dfe001600 fen = true ↔ 70000000 ≤ fen ∧ fen - 70000000 ≤ 30000000 :=
  offset_iff 70000000 100000000 fen (by decide)
example : (fine_ff80808175265dd40176936dfe001600 69999999, fine_ff80808175265dd40176936dfe001600 70000000, fine_ff80808175265dd40176936dfe001600 100000000, fine_ff80808175265dd40176936dfe001600 100000001) =
    (false, true, true, false) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文
第十八条　小餐饮许可程序、许可证有效期、延续、原许可证载明事项变更和注销等按照本条例第九条、第十条的规定执行。
小餐饮主要设备设施、经营布局、操作流程等发生较大变化可能影响食品安全的，应当自变化之日起十五日内向原发证机关报告。
期限余量 · 「自变化之日起十五日内」
-/
def left_ff808181927f0e7b01928f66d571265d := remaining .day 15
theorem rule_ff808181927f0e7b01928f66d571265d (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01928f66d571265d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01928f66d571265d .day 14, left_ff808181927f0e7b01928f66d571265d .day 15, left_ff808181927f0e7b01928f66d571265d .day 16, left_ff808181927f0e7b01928f66d571265d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文
第三十六条　违反本条例第二十条规定，在饮用水水源一级保护区从事水上餐饮的，由县级以上人民政府生态环境主管部门责令停业，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a05732d8527ee9 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a05732d8527ee9 (fen : Nat) :
    fine_ff8081819ff54a6401a05732d8527ee9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05732d8527ee9 1999999, fine_ff8081819ff54a6401a05732d8527ee9 2000000, fine_ff8081819ff54a6401a05732d8527ee9 10000000, fine_ff8081819ff54a6401a05732d8527ee9 10000001) =
    (false, true, true, false) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文
第六十条　违反本条例第三十六条规定，高速公路服务区经营者未按照国家和省有关高速公路服务区服务管理规范、标准开通运营或者擅自关闭服务区的，由省人民政府交通运输主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款，由省人民政府交通运输主管部门指定具备管理和运营服务能力的机构代为运营，相关工作费用由高速公路服务区经营者承担。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819e48b44c019f03550d967930 := inBand 5000000 10000000
theorem rule_ff8081819e48b44c019f03550d967930 (fen : Nat) :
    fine_ff8081819e48b44c019f03550d967930 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819e48b44c019f03550d967930 4999999, fine_ff8081819e48b44c019f03550d967930 5000000, fine_ff8081819e48b44c019f03550d967930 10000000, fine_ff8081819e48b44c019f03550d967930 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
