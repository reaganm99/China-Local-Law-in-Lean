import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文
第七条　组织编制布局专项规划应当采取座谈会、论证会或者听证会等方式听取公众意见。对公众提出的合理意见，应当予以采纳，并在报送批准的材料中附具意见采纳情况及理由。
布局专项规划应当自本级人民政府批准后二十日内向社会公布。公布的内容应当包括规划批准文件、规划文本的主要内容和主要图纸。
布局专项规划不得擅自变更。因公共利益需要确需变更的，应当按照原编制程序报批和备案。
期限余量 · 「二十日内」
-/
def left_ff8081818bd27b26018bea6a615f5d0c := remaining .day 20
theorem rule_ff8081818bd27b26018bea6a615f5d0c (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bea6a615f5d0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818bd27b26018bea6a615f5d0c .day 19, left_ff8081818bd27b26018bea6a615f5d0c .day 20, left_ff8081818bd27b26018bea6a615f5d0c .day 21, left_ff8081818bd27b26018bea6a615f5d0c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文
第三十六条　市人民代表大会或者常务委员会通过的法规案，应当在通过后十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_ff808181927f093101940751a32b28d8 := remaining .day 15
theorem rule_ff808181927f093101940751a32b28d8 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101940751a32b28d8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f093101940751a32b28d8 .day 14, left_ff808181927f093101940751a32b28d8 .day 15, left_ff808181927f093101940751a32b28d8 .day 16, left_ff808181927f093101940751a32b28d8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第二十三条　停车设施的经营者应当遵守下列规定：
（一）依法办理市场主体登记；
（二）办理市场主体登记后十五日内，向所在地城市管理部门备案；
（三）制定并落实经营服务、车辆停放、安全保障、卫生保洁等管理制度和突发事件应急预案；
（四）按照规范设置交通标志、标线，配置照明、消防、排水、通风等设施，并定期维护保养，确保正常使用；
（五）在显著位置明示停车设施场所名称、开放时间、收费单位、收费依据、收费标准、泊位数量以及服务和投诉电话；
（六）按照公示标准收费，出具合法票据；
（七）确需停止经营的，应当提前五日向社会公告，并自停止经营之日起十五日内向城市管理部门备案；
（八）法律、法规的其他规定。
期限余量 · 「自停止经营之日起十五日内」
-/
def left_ff80818186024faf01860afb14fd391a := remaining .day 15
theorem rule_ff80818186024faf01860afb14fd391a (used : Nat) :
    (∃ r : Int, left_ff80818186024faf01860afb14fd391a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818186024faf01860afb14fd391a .day 14, left_ff80818186024faf01860afb14fd391a .day 15, left_ff80818186024faf01860afb14fd391a .day 16, left_ff80818186024faf01860afb14fd391a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第三十三条　违反本条例规定，擅自移动或者损毁古树名木
保护牌和保护设施的，由市、县（市、区）人民政府古树名木主
管部门责令停止违法行为，限期恢复原状；逾期不恢复原状的，
可以处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081817c636282017c73a7a25a70ce := inBand 50000 100000
theorem rule_ff8081817c636282017c73a7a25a70ce (fen : Nat) :
    fine_ff8081817c636282017c73a7a25a70ce fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081817c636282017c73a7a25a70ce 49999, fine_ff8081817c636282017c73a7a25a70ce 50000, fine_ff8081817c636282017c73a7a25a70ce 100000, fine_ff8081817c636282017c73a7a25a70ce 100001) =
    (false, true, true, false) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第十七条　城市绿化工程和建设项目附属绿化工程竣工验收时，行政审批主管部门应当通知城市绿化主管部门参加；验收合格后，建设单位应当自验收合格之日起十五日内，将绿化相关资料报送城市绿化主管部门备案。
竣工验收时，城市绿化工程和建设项目附属绿化工程不符合批准的绿化工程设计方案的，审批管理部门不予核发建设工程竣工规划认可证。
居住区住宅建设工程项目附属绿化工程竣工后，建设单位应当在居住区的显著位置永久公示绿地平面图。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff80818186024e9601860af34f0e2973 := remaining .day 15
theorem rule_ff80818186024e9601860af34f0e2973 (used : Nat) :
    (∃ r : Int, left_ff80818186024e9601860af34f0e2973 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818186024e9601860af34f0e2973 .day 14, left_ff80818186024e9601860af34f0e2973 .day 15, left_ff80818186024e9601860af34f0e2973 .day 16, left_ff80818186024e9601860af34f0e2973 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第十九条　违反本条例规定，工业企业拒不执行重污染天气应急减排措施的，由生态环境主管部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081817d55643e017d7559209217a0 := inBand 1000000 10000000
theorem rule_ff8081817d55643e017d7559209217a0 (fen : Nat) :
    fine_ff8081817d55643e017d7559209217a0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817d55643e017d7559209217a0 999999, fine_ff8081817d55643e017d7559209217a0 1000000, fine_ff8081817d55643e017d7559209217a0 10000000, fine_ff8081817d55643e017d7559209217a0 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文
第十九条　市、县（市、区）人民政府应当建立工业固体废物利用违法投诉举报制度，对通过微信公众号、政务网以及电话等方式进行投诉举报的问题及时调查处理，并在受理之日起十五日内将处理情况书面告知投诉人、举报人。经核实投诉举报属实的，应当按照规定予以奖励。
政府相关部门及其工作人员对在投诉举报处理过程中知悉的投诉人、举报人信息，负有严格保密义务。
期限余量 · 「十五日内」
-/
def left_ff80818198a7ecd401994c3ed9ec259d := remaining .day 15
theorem rule_ff80818198a7ecd401994c3ed9ec259d (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd401994c3ed9ec259d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818198a7ecd401994c3ed9ec259d .day 14, left_ff80818198a7ecd401994c3ed9ec259d .day 15, left_ff80818198a7ecd401994c3ed9ec259d .day 16, left_ff80818198a7ecd401994c3ed9ec259d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十四条　违反本条例第二十四条所列行为规定之一的，由市、县（市、区）住房和城乡建设主管部门责令改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc6127779301612830349e73bc := inBand 1000000 3000000
theorem rule_4028abcc6127779301612830349e73bc (fen : Nat) :
    fine_4028abcc6127779301612830349e73bc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612830349e73bc 999999, fine_4028abcc6127779301612830349e73bc 1000000, fine_4028abcc6127779301612830349e73bc 3000000, fine_4028abcc6127779301612830349e73bc 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第二十二条　实施强制拆除的部门或者乡（镇）人民政府应当书面通知当事人在强制拆除违法建设工程前自行搬出财物。当事人拒不搬出财物的，应当对其财物进行登记、制作物品清单。
物品清单应当经当事人签名或者盖章，当场交付当事人。当事人不到场或者拒绝签名的，可以由无利害关系的见证人见证或者由公证机构现场公证后，依法办理提存。
当事人应当在强制拆除之日起十日内到指定地点领取物品，逾期不领取的，提存机关应当发布招领公告，当事人应当自发布招领公告之日起三十日内领取，提存费用和因逾期不领取造成的损失，由当事人承担。
期限余量 · 「自发布招领公告之日起三十日内」
-/
def left_ff80818187c29b5001882ce922143eb5 := remaining .day 30
theorem rule_ff80818187c29b5001882ce922143eb5 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b5001882ce922143eb5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818187c29b5001882ce922143eb5 .day 29, left_ff80818187c29b5001882ce922143eb5 .day 30, left_ff80818187c29b5001882ce922143eb5 .day 31, left_ff80818187c29b5001882ce922143eb5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第四十八条　违反本条例规定，在公共场所随地便溺或者乱扔果皮、纸屑、烟蒂、包装袋等废弃物的，由政府确定的主管部门责令改正、采取补救措施，可以并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817d55643e017d7a30269a271e := inBand 5000 20000
theorem rule_ff8081817d55643e017d7a30269a271e (fen : Nat) :
    fine_ff8081817d55643e017d7a30269a271e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817d55643e017d7a30269a271e 4999, fine_ff8081817d55643e017d7a30269a271e 5000, fine_ff8081817d55643e017d7a30269a271e 20000, fine_ff8081817d55643e017d7a30269a271e 20001) =
    (false, true, true, false) := by decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第二十八条　违反本条例规定，机动车排放检验机构伪造排放检验结果，出具虚假排放检验报告的，由县级以上人民政府环境保护主管部门没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，由负责资质认定的部门取消其检验资格。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_2c90e5b9692e82530169faba1fb56f5a := inBand 10000000 50000000
theorem rule_2c90e5b9692e82530169faba1fb56f5a (fen : Nat) :
    fine_2c90e5b9692e82530169faba1fb56f5a fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_2c90e5b9692e82530169faba1fb56f5a 9999999, fine_2c90e5b9692e82530169faba1fb56f5a 10000000, fine_2c90e5b9692e82530169faba1fb56f5a 50000000, fine_2c90e5b9692e82530169faba1fb56f5a 50000001) =
    (false, true, true, false) := by decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文
第八条　市场主体登记部门应当将村民自建房用作经营场所的基本信息推送或者函告经营场所所在地乡(镇)人民政府、街道办事处，由乡(镇)人民政府、街道办事处对经营场所的合法性和质量安全进行核查。
经核查不符合相关要求的，报告市场主体登记部门和行业主管部门。市场主体登记部门和行业主管部门收到乡(镇)人民政府、街道办事处的报告后，应当在三个工作日内通知市场主体，责令其限期变更经营场所。逾期未变更的，依法依规处理。
期限余量 · 「三个工作日内」
-/
def left_ff8081817fc0f3b7017fd39cf3f35870 := remaining .workday 3
theorem rule_ff8081817fc0f3b7017fd39cf3f35870 (used : Nat) :
    (∃ r : Int, left_ff8081817fc0f3b7017fd39cf3f35870 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817fc0f3b7017fd39cf3f35870 .workday 2, left_ff8081817fc0f3b7017fd39cf3f35870 .workday 3, left_ff8081817fc0f3b7017fd39cf3f35870 .workday 4, left_ff8081817fc0f3b7017fd39cf3f35870 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第三十条　违反本条例第十九条第二款规定的，由水行政主管部门责令停止违法行为，限期采取补救措施，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612828e03f6baf := inBand 1000000 5000000
theorem rule_4028abcc6127779301612828e03f6baf (fen : Nat) :
    fine_4028abcc6127779301612828e03f6baf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612828e03f6baf 999999, fine_4028abcc6127779301612828e03f6baf 1000000, fine_4028abcc6127779301612828e03f6baf 5000000, fine_4028abcc6127779301612828e03f6baf 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第三十条　饮用水供水单位供水水质不符合国家规定标准的，由市、县人民政府供水主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff80808172b5f24f0172e013b5281666 := inBand 2000000 20000000
theorem rule_ff80808172b5f24f0172e013b5281666 (fen : Nat) :
    fine_ff80808172b5f24f0172e013b5281666 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808172b5f24f0172e013b5281666 1999999, fine_ff80808172b5f24f0172e013b5281666 2000000, fine_ff80808172b5f24f0172e013b5281666 20000000, fine_ff80808172b5f24f0172e013b5281666 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二十六条　企业事业单位和其他生产经营者违法排放水污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续违法排放水污染物或者拒绝、阻挠复查的，依照《中华人民共和国环境保护法》的规定按日连续处罚。
对处以按日连续处罚的企业事业单位和其他生产经营者，自决定按日连续处罚之日起七日内，由生态环境主管部门或者作出行政处罚决定的行政主管部门约谈其主要负责人，并向社会公开约谈情况、整改措施及结果。
期限余量 · 「自决定按日连续处罚之日起七日内」
-/
def left_ff80808172b5f24f0172e03cdda116d7 := remaining .day 7
theorem rule_ff80808172b5f24f0172e03cdda116d7 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f0172e03cdda116d7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80808172b5f24f0172e03cdda116d7 .day 6, left_ff80808172b5f24f0172e03cdda116d7 .day 7, left_ff80808172b5f24f0172e03cdda116d7 .day 8, left_ff80808172b5f24f0172e03cdda116d7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第十八条　电动自行车所有权发生转移的，双方当事人应当自车辆交付之日起十五日内，向原登记地公安机关交通管理部门申请转移登记。
不符合国家标准的电动自行车不得转移登记。
期限余量 · 「自车辆交付之日起十五日内」
-/
def left_ff80808177e757ac0177fb3d1ae0129d := remaining .day 15
theorem rule_ff80808177e757ac0177fb3d1ae0129d (used : Nat) :
    (∃ r : Int, left_ff80808177e757ac0177fb3d1ae0129d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808177e757ac0177fb3d1ae0129d .day 14, left_ff80808177e757ac0177fb3d1ae0129d .day 15, left_ff80808177e757ac0177fb3d1ae0129d .day 16, left_ff80808177e757ac0177fb3d1ae0129d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第二十四条　电梯的维护保养单位未按照本条例规定以及安全技术规范的要求，进行电梯维护保养的，由电梯监督管理部门责令改正，并处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_2c90e5bb692e81550169faaa22156fcd := inBand 1000000 10000000
theorem rule_2c90e5bb692e81550169faaa22156fcd (fen : Nat) :
    fine_2c90e5bb692e81550169faaa22156fcd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5bb692e81550169faaa22156fcd 999999, fine_2c90e5bb692e81550169faaa22156fcd 1000000, fine_2c90e5bb692e81550169faaa22156fcd 10000000, fine_2c90e5bb692e81550169faaa22156fcd 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第二十八条　违反本条例规定，有下列行为之一的，由县人民政府确定的主管部门责令限期改正，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）围挡、侵占、损毁园林绿地；
（二）损毁、盗窃、占用古镇环境卫生设施，或者擅自关闭、拆除、迁移或者改变其使用性质和内部结构。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808172b5f24f0172e0338a5016bc := inBand 200000 1000000
theorem rule_ff80808172b5f24f0172e0338a5016bc (fen : Nat) :
    fine_ff80808172b5f24f0172e0338a5016bc fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808172b5f24f0172e0338a5016bc 199999, fine_ff80808172b5f24f0172e0338a5016bc 200000, fine_ff80808172b5f24f0172e0338a5016bc 1000000, fine_ff80808172b5f24f0172e0338a5016bc 1000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第二十四条　热源单位、供热单位不得擅自停业或者歇业。确需停业或者歇业的，应当在当年供热期开始六个月前向特许经营授权的人民政府提出申请。
市、县（市、区）人民政府应当自接到申请之日起三十日内作出是否批准的决定。不准予停业或者歇业的，应当书面说明理由。
期限余量 · 「自接到申请之日起三十日内」
-/
def left_ff8081818bd27b26018bea74b0df5dbb := remaining .day 30
theorem rule_ff8081818bd27b26018bea74b0df5dbb (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bea74b0df5dbb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818bd27b26018bea74b0df5dbb .day 29, left_ff8081818bd27b26018bea74b0df5dbb .day 30, left_ff8081818bd27b26018bea74b0df5dbb .day 31, left_ff8081818bd27b26018bea74b0df5dbb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
