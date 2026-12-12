import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文
第九条　中小学校、幼儿园布局规划报送审批前，应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并依法予以公告，公告时间不得少于三十日。
中小学校、幼儿园布局规划自批准后三十日内应当向社会公布，公布内容应当包括规划批准文件、规划文本的主要内容和图纸等。
期限余量 · 「三十日内」
-/
def left_ff8081818a22132f018a91f9c6f33290 := remaining .day 30
theorem rule_ff8081818a22132f018a91f9c6f33290 (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a91f9c6f33290 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a22132f018a91f9c6f33290 .day 29, left_ff8081818a22132f018a91f9c6f33290 .day 30, left_ff8081818a22132f018a91f9c6f33290 .day 31, left_ff8081818a22132f018a91f9c6f33290 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第二十一条　经营性停车设施应当依法办理市场主体登记等相关手续，自取得营业执照之日起十五日内向公安机关备案。
办理备案应当提供营业执照、不动产权属证明、符合标准和设计规范的设施清单等材料。公共停车场备案需由自然资源和规划部门出具规划核实意见。经营者应当对所提交材料的真实性和合法性负责。
本条例施行前已经投入使用的经营性停车设施，经营者应当自本条例施行之日起三十日内向公安机关备案。
备案内容发生变更的，经营者应当自变更之日起三十日内向原备案机关变更备案。经营性停车设施终止营业的，应当告知备案机关，并及时向社会公布。
期限余量 · 「自取得营业执照之日起十五日内」
-/
def left_ff808181927f0e7b0196cc76b5dd5b4b := remaining .day 15
theorem rule_ff808181927f0e7b0196cc76b5dd5b4b (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196cc76b5dd5b4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0196cc76b5dd5b4b .day 14, left_ff808181927f0e7b0196cc76b5dd5b4b .day 15, left_ff808181927f0e7b0196cc76b5dd5b4b .day 16, left_ff808181927f0e7b0196cc76b5dd5b4b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文
第二十二条　公共资源交易活动有下列情形之一的，应当终止交易：
（一）司法机关、仲裁机构或者有关行政执法机关依法确认项目单位无公共资源交易项目处分权的；
（二）交易标的物灭失的；
（三）因公共资源交易项目单位原因，自公共资源交易项目受理登记之日起九十日内不进行交易，经催告后七日内无正当理由仍不进行交易的；
（四）其他依法应当终止交易的情形。
期限余量 · 「自公共资源交易项目受理登记之日起九十日内」
-/
def left_ff8081817bf35874017bf6d591f903d0 := remaining .day 90
theorem rule_ff8081817bf35874017bf6d591f903d0 (used : Nat) :
    (∃ r : Int, left_ff8081817bf35874017bf6d591f903d0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817bf35874017bf6d591f903d0 .day 89, left_ff8081817bf35874017bf6d591f903d0 .day 90, left_ff8081817bf35874017bf6d591f903d0 .day 91, left_ff8081817bf35874017bf6d591f903d0 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第二十七条　违反本条例第二十条规定，将已分类收集的农村生活垃圾混合运输的，由县（区）人民政府农村生活垃圾治理主管部门责令限期改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a08e35e2da65b2 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a08e35e2da65b2 (fen : Nat) :
    fine_ff8081819ff54ab801a08e35e2da65b2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e35e2da65b2 99999, fine_ff8081819ff54ab801a08e35e2da65b2 100000, fine_ff8081819ff54ab801a08e35e2da65b2 500000, fine_ff8081819ff54ab801a08e35e2da65b2 500001) =
    (false, true, true, false) := by decide

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文
第四十条　违反本条例第二十九条规定，有下列行为之一的，由海河水利委员会及其所属管理机构或者流域人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，处一万元以上十万元以下的罚款：
（一）在河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的；
（二）违法利用、占用卫河流域河道水域和岸线的；
（三）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积，未建设等效替代工程或者未采取其他功能补救措施的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e34b0b9658b := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a08e34b0b9658b (fen : Nat) :
    fine_ff8081819ff54ab801a08e34b0b9658b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e34b0b9658b 999999, fine_ff8081819ff54ab801a08e34b0b9658b 1000000, fine_ff8081819ff54ab801a08e34b0b9658b 10000000, fine_ff8081819ff54ab801a08e34b0b9658b 10000001) =
    (false, true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第二十三条　违反本规定，危险化学品运输企业或者单位未到具有污染物处理能力的机构对罐式车辆罐体、可移动罐柜、罐式集装箱进行清洗（置换）作业的，由交通运输主管部门处二千元以上五千元以下的罚款；造成环境污染的，由生态环境主管部门依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff80818198a7eafa0198efa7180959b4 := inBand 200000 500000
theorem rule_ff80818198a7eafa0198efa7180959b4 (fen : Nat) :
    fine_ff80818198a7eafa0198efa7180959b4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff80818198a7eafa0198efa7180959b4 199999, fine_ff80818198a7eafa0198efa7180959b4 200000, fine_ff80818198a7eafa0198efa7180959b4 500000, fine_ff80818198a7eafa0198efa7180959b4 500001) =
    (false, true, true, false) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文
第三十三条　违反本条例第九条第二款规定的，由市、县、区城乡供水主管部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e3576e2714d := inBand 1000000 3000000
theorem rule_ff8081819ff541ea01a08e3576e2714d (fen : Nat) :
    fine_ff8081819ff541ea01a08e3576e2714d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e3576e2714d 999999, fine_ff8081819ff541ea01a08e3576e2714d 1000000, fine_ff8081819ff541ea01a08e3576e2714d 3000000, fine_ff8081819ff541ea01a08e3576e2714d 3000001) =
    (false, true, true, false) := by decide

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文
第四十五条　违反本条例第二十三条第二款、第二十四条、第二十六条规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a08e32a10b6541 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a08e32a10b6541 (fen : Nat) :
    fine_ff8081819ff54ab801a08e32a10b6541 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e32a10b6541 1999999, fine_ff8081819ff54ab801a08e32a10b6541 2000000, fine_ff8081819ff54ab801a08e32a10b6541 20000000, fine_ff8081819ff54ab801a08e32a10b6541 20000001) =
    (false, true, true, false) := by decide

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文
第十三条　新建城镇居住区配套建设的居家社区养老服务设施，土地出让合同明确该设施权属归政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起九十日内将设施以及有关建设资料无偿移交所在地县级人民政府民政部门，用于开展非营利性养老服务。民政部门应当依法办理不动产权属转移登记并履行监管职责，确保养老服务用途。
期限余量 · 「自竣工验收合格之日起九十日内」
-/
def left_ff80818199e72d6e019a7ad89fb72da4 := remaining .day 90
theorem rule_ff80818199e72d6e019a7ad89fb72da4 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a7ad89fb72da4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818199e72d6e019a7ad89fb72da4 .day 89, left_ff80818199e72d6e019a7ad89fb72da4 .day 90, left_ff80818199e72d6e019a7ad89fb72da4 .day 91, left_ff80818199e72d6e019a7ad89fb72da4 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文
第十四条　违反本条例第十条规定，擅自在戚城遗址保护范围内进行建设工程或者爆破、钻探、挖掘等作业，尚不构成犯罪的，由市文物行政部门责令改正，造成文物破坏或者其他严重后果的，处十万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_4028abcc612777930161282a74c46d5f := inBand 10000000 50000000
theorem rule_4028abcc612777930161282a74c46d5f (fen : Nat) :
    fine_4028abcc612777930161282a74c46d5f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc612777930161282a74c46d5f 9999999, fine_4028abcc612777930161282a74c46d5f 10000000, fine_4028abcc612777930161282a74c46d5f 50000000, fine_4028abcc612777930161282a74c46d5f 50000001) =
    (false, true, true, false) := by decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文
第二十三条　违反本条例第十一条、第十五条规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e33a7f4710d := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a08e33a7f4710d (fen : Nat) :
    fine_ff8081819ff541ea01a08e33a7f4710d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e33a7f4710d 1999999, fine_ff8081819ff541ea01a08e33a7f4710d 2000000, fine_ff8081819ff541ea01a08e33a7f4710d 20000000, fine_ff8081819ff541ea01a08e33a7f4710d 20000001) =
    (false, true, true, false) := by decide

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文
第十三条　运输煤炭及其制品的车辆违反本条例第十条规定进入禁煤区的，由公安交通管理部门处以警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08e33369a4e41 := inBand 2000 20000
theorem rule_ff8081819ff54a6401a08e33369a4e41 (fen : Nat) :
    fine_ff8081819ff54a6401a08e33369a4e41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e33369a4e41 1999, fine_ff8081819ff54a6401a08e33369a4e41 2000, fine_ff8081819ff54a6401a08e33369a4e41 20000, fine_ff8081819ff54a6401a08e33369a4e41 20001) =
    (false, true, true, false) := by decide

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文
第二十七条　违反本条例第九条第八项规定，在禁止吸烟的场所吸烟的，由卫生健康部门处五十元以上二百元以下罚款。
违反本条例第九条第十一项规定，在市人民政府确定的主要街道临街建筑物的阳台和窗外堆放、吊挂有碍市容物品的，由城市管理行政执法部门责令其纠正违法行为，处五十元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08e36c3ba4eca := inBand 5000 20000
theorem rule_ff8081819ff54a6401a08e36c3ba4eca (fen : Nat) :
    fine_ff8081819ff54a6401a08e36c3ba4eca fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e36c3ba4eca 4999, fine_ff8081819ff54a6401a08e36c3ba4eca 5000, fine_ff8081819ff54a6401a08e36c3ba4eca 20000, fine_ff8081819ff54a6401a08e36c3ba4eca 20001) =
    (false, true, true, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第四十五条　违反本条例第二十三条第一款规定，重点排污单位未依法公开生态环境信息的，由生态环境主管部门、机构依法责令公开，处二万元以上二十万元以下的罚款；拒不改正的，责令限制生产、停产整治，并公告上述生态环境信息。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e344ac06575 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a08e344ac06575 (fen : Nat) :
    fine_ff8081819ff54ab801a08e344ac06575 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e344ac06575 1999999, fine_ff8081819ff54ab801a08e344ac06575 2000000, fine_ff8081819ff54ab801a08e344ac06575 20000000, fine_ff8081819ff54ab801a08e344ac06575 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
