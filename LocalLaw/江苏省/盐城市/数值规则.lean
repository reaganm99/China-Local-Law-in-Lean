import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文
第九条　市、县（市、区）人民政府及其有关部门应当深化商事制度改革，简化企业登记办理流程，压缩办理时间。优化企业开办专区设置，深入推进“企业开办一件事”改革。除依法需要实质审查、前置许可或者涉及金融的许可外，企业开办手续应当在三个工作日内办结。
简化企业市内跨区域迁移程序，深入推进“企业信息变更一件事”改革，不得对企业市内跨区域迁移和变更经营地设置不合理条件。除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。
探索开展“一照多址”登记改革，推行经营场所在线核验。
期限余量 · 「三个工作日内」
-/
def left_ff8081819b697220019b7370494e0c9e := remaining .workday 3
theorem rule_ff8081819b697220019b7370494e0c9e (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b7370494e0c9e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819b697220019b7370494e0c9e .workday 2, left_ff8081819b697220019b7370494e0c9e .workday 3, left_ff8081819b697220019b7370494e0c9e .workday 4, left_ff8081819b697220019b7370494e0c9e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文
第四十二条　违反本条例第二十三条第一款规定，经营性停车场的经营管理者，未按照要求配备信息化管理设施，未接入停车信息综合管理服务系统或者未实时、准确上传和更新停车数据的，由公安机关交通管理部门责令限期改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818b6b8423018b6f06c7550b81 := inBand 200000 1000000
theorem rule_ff8081818b6b8423018b6f06c7550b81 (fen : Nat) :
    fine_ff8081818b6b8423018b6f06c7550b81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818b6b8423018b6f06c7550b81 199999, fine_ff8081818b6b8423018b6f06c7550b81 200000, fine_ff8081818b6b8423018b6f06c7550b81 1000000, fine_ff8081818b6b8423018b6f06c7550b81 1000001) =
    (false, true, true, false) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文
第十六条　公安机关应当自收到养犬登记申请之日起七个工作日内完成审核。对符合条件的，予以登记并及时发放养犬登记证和犬牌；对不符合条件的，不予登记，说明理由，并告知养犬人十日内将犬只自行妥善处置或者送交犬只留检机构。
养犬登记证、犬牌损毁或者遗失的，养犬人应当在三十日内申请补办。
期限余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def left_ff808181842c27da01843628dec319de := remaining .workday 7
theorem rule_ff808181842c27da01843628dec319de (used : Nat) :
    (∃ r : Int, left_ff808181842c27da01843628dec319de .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181842c27da01843628dec319de .workday 6, left_ff808181842c27da01843628dec319de .workday 7, left_ff808181842c27da01843628dec319de .workday 8, left_ff808181842c27da01843628dec319de .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文
第七十四条　养老机构违反本条例第三十一条规定，配备专业技术人员不符合规定，或者歧视、侮辱、虐待、遗弃老年人的，由民政部门责令改正，给予警告；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817e008eb5017e0aa70b34290e := inBand 1000000 3000000
theorem rule_ff8081817e008eb5017e0aa70b34290e (fen : Nat) :
    fine_ff8081817e008eb5017e0aa70b34290e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817e008eb5017e0aa70b34290e 999999, fine_ff8081817e008eb5017e0aa70b34290e 1000000, fine_ff8081817e008eb5017e0aa70b34290e 3000000, fine_ff8081817e008eb5017e0aa70b34290e 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文
第三十条　违反本条例第十七条规定，在禁止焚烧的区域和时段露天焚烧秸秆的，由生态环境部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a084d84da52721 := inBand 50000 200000
theorem rule_ff8081819ff54ab801a084d84da52721 (fen : Nat) :
    fine_ff8081819ff54ab801a084d84da52721 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a084d84da52721 49999, fine_ff8081819ff54ab801a084d84da52721 50000, fine_ff8081819ff54ab801a084d84da52721 200000, fine_ff8081819ff54ab801a084d84da52721 200001) =
    (false, true, true, false) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文
第五十六条　经省人民代表大会常务委员会批准的地方性法规，由市人民代表大会常务委员会发布公告予以公布。常务委员会公告应当载明该地方性法规的制定机关、通过日期和批准机关、批准日期。
常务委员会公告和地方性法规文本以及草案的说明、审议结果报告等，应当及时在《盐城市人民代表大会常务委员会公报》上刊登，并自批准之日起十五日内在盐城人大网、《盐阜大众报》上刊载。在《盐城市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
期限余量 · 「自批准之日起十五日内」
-/
def left_ff8081818f19d70e018f61e41b975a77 := remaining .day 15
theorem rule_ff8081818f19d70e018f61e41b975a77 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f61e41b975a77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d70e018f61e41b975a77 .day 14, left_ff8081818f19d70e018f61e41b975a77 .day 15, left_ff8081818f19d70e018f61e41b975a77 .day 16, left_ff8081818f19d70e018f61e41b975a77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文
第三十七条　城乡规划主管部门应当自受理建设用地规划许可证、建设工程规划许可证申请之日起三十个工作日内，作出准予核发或者不予核发的决定。决定不予核发的，应当书面说明理由。在三十个工作日内不能作出决定的，经城乡规划主管部门负责人批准，可以延长十个工作日，并应当将延长期限的理由告知申请人。
城乡规划主管部门应当自受理申请办理乡村建设规划许可证之日起二十个工作日内，作出准予核发或者不予核发的决定。决定不予核发的，应当书面说明理由。
期限余量 · 「自受理建设用地规划许可证、建设工程规划许可证申请之日起三十个工作日内」
-/
def left_ff8081817a33336d017a37daee0306eb := remaining .workday 30
theorem rule_ff8081817a33336d017a37daee0306eb (used : Nat) :
    (∃ r : Int, left_ff8081817a33336d017a37daee0306eb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817a33336d017a37daee0306eb .workday 29, left_ff8081817a33336d017a37daee0306eb .workday 30, left_ff8081817a33336d017a37daee0306eb .workday 31, left_ff8081817a33336d017a37daee0306eb .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文
第六十三条　生产经营单位分管安全生产的负责人违反本条例第十二条第一款规定，未履行安全生产职责的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081752b7d430175886ab12755d7 := inBand 1000000 3000000
theorem rule_ff808081752b7d430175886ab12755d7 (fen : Nat) :
    fine_ff808081752b7d430175886ab12755d7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081752b7d430175886ab12755d7 999999, fine_ff808081752b7d430175886ab12755d7 1000000, fine_ff808081752b7d430175886ab12755d7 3000000, fine_ff808081752b7d430175886ab12755d7 3000001) =
    (false, true, true, false) := by decide

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文
第三十八条　违反本条例规定，在发生重污染天气时，拒不执行扬尘管理和控制应急措施的，由生态环境等部门根据各自职责责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a084d8bb260cf4 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a084d8bb260cf4 (fen : Nat) :
    fine_ff8081819ff54a6401a084d8bb260cf4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a084d8bb260cf4 999999, fine_ff8081819ff54a6401a084d8bb260cf4 1000000, fine_ff8081819ff54a6401a084d8bb260cf4 10000000, fine_ff8081819ff54a6401a084d8bb260cf4 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文
第十八条　排水设施建设工程竣工后，建设单位应当依法组织竣工验收。竣工验收合格的，方可交付使用，建设单位自竣工验收合格之日起十五日内，应当将竣工验收报告等相关竣工档案报排水主管部门备案，并在竣工验收后六个月内向自然资源和规划部门报送有关竣工验收资料。竣工档案应当符合国家有关规定要求，包括工程竣工验收报告、工程质量监督报告以及排水设施地理信息、排水管道内部视频检测等排水隐蔽工程技术资料。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819ff541ea01a084d992a933cc := remaining .day 15
theorem rule_ff8081819ff541ea01a084d992a933cc (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a084d992a933cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff541ea01a084d992a933cc .day 14, left_ff8081819ff541ea01a084d992a933cc .day 15, left_ff8081819ff541ea01a084d992a933cc .day 16, left_ff8081819ff541ea01a084d992a933cc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文
第四十八条　违反本条例规定，随意张贴、喷涂广告或者散发传单的，由城市管理行政执法部门责令改正，处以一百元以上五百元以下罚款；扰乱公共秩序构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5b96a292396016bb74272632c4d := inBand 10000 50000
theorem rule_2c90e5b96a292396016bb74272632c4d (fen : Nat) :
    fine_2c90e5b96a292396016bb74272632c4d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5b96a292396016bb74272632c4d 9999, fine_2c90e5b96a292396016bb74272632c4d 10000, fine_2c90e5b96a292396016bb74272632c4d 50000, fine_2c90e5b96a292396016bb74272632c4d 50001) =
    (false, true, true, false) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文
第五十条　违反本条例第四十五条第一项规定，旅行社有虚假宣传，欺骗、误导旅游者行为的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款。
违反本条例第四十五条第二项规定，旅游经营者有给予或者收受回扣行为的，由市场监督管理部门依照有关法律、法规的规定处罚；情节严重的，并由旅游主管部门吊销旅行社业务经营许可证。
违反本条例第四十五条第三项规定，旅行社有诱骗、强迫或者变相强迫旅游者购买商品或者接受服务行为的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处五万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处五千元以上二万元以下罚款，并暂扣或者吊销导游证。
违反本条例第四十五条第四项规定，旅游经营者有非法使用、披露旅游者个人信息行为的，由工业和信息化部门责令改正，没收违法所得，并处十万元以上五十万元以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def fine_2c90e5b9688824190168ac463d7c0a7b := inBand 5000000 30000000
theorem rule_2c90e5b9688824190168ac463d7c0a7b (fen : Nat) :
    fine_2c90e5b9688824190168ac463d7c0a7b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (fine_2c90e5b9688824190168ac463d7c0a7b 4999999, fine_2c90e5b9688824190168ac463d7c0a7b 5000000, fine_2c90e5b9688824190168ac463d7c0a7b 30000000, fine_2c90e5b9688824190168ac463d7c0a7b 30000001) =
    (false, true, true, false) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文
第十八条　首次业主大会筹备组人数应当为五至十一人的单数，其中业主成员不少于筹备组人数的百分之六十，由业主推荐产生，其他成员由街道办事处（镇人民政府）、居（村）民委员会、辖区公安派出所、建设单位派员组成。筹备组组长由街道办事处（镇人民政府）指定人员担任。
首次业主大会筹备组应当自设立之日起九十日内组织召开首次业主大会会议。
期限余量 · 「自设立之日起九十日内」
-/
def left_ff808181857bbb7601858522e8e212c2 := remaining .day 90
theorem rule_ff808181857bbb7601858522e8e212c2 (used : Nat) :
    (∃ r : Int, left_ff808181857bbb7601858522e8e212c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181857bbb7601858522e8e212c2 .day 89, left_ff808181857bbb7601858522e8e212c2 .day 90, left_ff808181857bbb7601858522e8e212c2 .day 91, left_ff808181857bbb7601858522e8e212c2 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文
第二十条　电梯使用单位应当在电梯投入使用前或者投入使用之日起三十日内向特种设备安全监督管理部门申请办理电梯使用登记；电梯使用单位变更的，自变更之日起三十日内申请办理变更登记。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081818c24da9e018ca4c22bc166c4 := remaining .day 30
theorem rule_ff8081818c24da9e018ca4c22bc166c4 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018ca4c22bc166c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24da9e018ca4c22bc166c4 .day 29, left_ff8081818c24da9e018ca4c22bc166c4 .day 30, left_ff8081818c24da9e018ca4c22bc166c4 .day 31, left_ff8081818c24da9e018ca4c22bc166c4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文
第三十二条　违反本条例规定，在禁养区内建设畜禽养殖场（小区）的，由生态环境部门责令停止建设；拒不停止的，处三万元以上十万元以下的罚款，并报市或者县（市、区）人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a084d934f50cf5 := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a084d934f50cf5 (fen : Nat) :
    fine_ff8081819ff54a6401a084d934f50cf5 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a084d934f50cf5 2999999, fine_ff8081819ff54a6401a084d934f50cf5 3000000, fine_ff8081819ff54a6401a084d934f50cf5 10000000, fine_ff8081819ff54a6401a084d934f50cf5 10000001) =
    (false, true, true, false) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文
第三十五条　违反本条例第十二条规定，擅自设置、移动或者涂改、损毁保护标志的，由公安机关给予警告，可以并处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_2c90e5ba65c68cf70166a3ca8d5f06bd := inBand 5000 20000
theorem rule_2c90e5ba65c68cf70166a3ca8d5f06bd (fen : Nat) :
    fine_2c90e5ba65c68cf70166a3ca8d5f06bd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166a3ca8d5f06bd 4999, fine_2c90e5ba65c68cf70166a3ca8d5f06bd 5000, fine_2c90e5ba65c68cf70166a3ca8d5f06bd 20000, fine_2c90e5ba65c68cf70166a3ca8d5f06bd 20001) =
    (false, true, true, false) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文
第四十五条　违反本条例规定，二次供水设施管理者未按照规定对供水设施进行清洗、消毒的，由供水主管部门责令改正，并可以处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808176d5cbce0176d6a8813702ee := inBand 500000 2000000
theorem rule_ff80808176d5cbce0176d6a8813702ee (fen : Nat) :
    fine_ff80808176d5cbce0176d6a8813702ee fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808176d5cbce0176d6a8813702ee 499999, fine_ff80808176d5cbce0176d6a8813702ee 500000, fine_ff80808176d5cbce0176d6a8813702ee 2000000, fine_ff80808176d5cbce0176d6a8813702ee 2000001) =
    (false, true, true, false) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文
第三十八条　违反本条例第十六条第二款规定，擅自移动黄海湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处五百元以上二千元以下罚款；破坏黄海湿地保护标志的，由林业等主管部门按照职责分工责令限期改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a084d7e3ed271c := inBand 200000 500000
theorem rule_ff8081819ff54ab801a084d7e3ed271c (fen : Nat) :
    fine_ff8081819ff54ab801a084d7e3ed271c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a084d7e3ed271c 199999, fine_ff8081819ff54ab801a084d7e3ed271c 200000, fine_ff8081819ff54ab801a084d7e3ed271c 500000, fine_ff8081819ff54ab801a084d7e3ed271c 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
