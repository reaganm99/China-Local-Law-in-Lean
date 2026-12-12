import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文
第二十八条　常务委员会会议在听取和审议议案、报告后，必要时，可以做出决议或者决定。
常务委员会有关工作机构根据常委委员会会议审议的意见，起草决议草案、决定草案或者审议意见草案，提请常务委员会会议讨论，并向常务委员会作必要说明。
常务委员会办公室应当于常务委员会会议结束后十日内，将决议、决定、审议意见以文件形式，印发报告机关及有关部门研究处理。
报告机关及有关部门收到决议、决定、审议意见后，应认真研究，制定工作方案，采取有效措施，切实加以落实。常务委员会有关工作机构负责跟踪督办。
审议意见办理机关在二个月内向常务委员会会议报告审议意见的处理情况。
期限余量 · 「十日内」
-/
def left_ff80808177e75f8801790744a8d75ecc := remaining .day 10
theorem rule_ff80808177e75f8801790744a8d75ecc (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801790744a8d75ecc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808177e75f8801790744a8d75ecc .day 9, left_ff80808177e75f8801790744a8d75ecc .day 10, left_ff80808177e75f8801790744a8d75ecc .day 11, left_ff80808177e75f8801790744a8d75ecc .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文
第十七条　重点管理区内的养犬人应当自取得犬类免疫证明之日起二十日内，向公安机关申请办理养犬登记，取得养犬登记证。
期限余量 · 「自取得犬类免疫证明之日起二十日内」
-/
def left_ff8081817cdb024e017cdeacde241570 := remaining .day 20
theorem rule_ff8081817cdb024e017cdeacde241570 (used : Nat) :
    (∃ r : Int, left_ff8081817cdb024e017cdeacde241570 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817cdb024e017cdeacde241570 .day 19, left_ff8081817cdb024e017cdeacde241570 .day 20, left_ff8081817cdb024e017cdeacde241570 .day 21, left_ff8081817cdb024e017cdeacde241570 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第六十条　公布地方性法规应当标明制定机关、批准机关、通过和施行日期。
市人民代表大会及其常务委员会制定的地方性法规公布后，应当自地方性法规批准之日起三十日内在《拉萨市人民代表大会常务委员会公报》和《拉萨日报》刊载。
在市人民代表大会常务委员会公报上刊载的地方性法规文本为标准文本。
期限余量 · 「自地方性法规批准之日起三十日内」
-/
def left_ff808181971b86bf0197a0f4bb2d61c7 := remaining .day 30
theorem rule_ff808181971b86bf0197a0f4bb2d61c7 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197a0f4bb2d61c7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b86bf0197a0f4bb2d61c7 .day 29, left_ff808181971b86bf0197a0f4bb2d61c7 .day 30, left_ff808181971b86bf0197a0f4bb2d61c7 .day 31, left_ff808181971b86bf0197a0f4bb2d61c7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文
第十八条　违反本条例规定，损毁绿化设施的，由林业和草原主管部门责令停止侵害，可以并处五百元以上一千元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff80818181669d2401816a967b3d1717 := inBand 50000 100000
theorem rule_ff80818181669d2401816a967b3d1717 (fen : Nat) :
    fine_ff80818181669d2401816a967b3d1717 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818181669d2401816a967b3d1717 49999, fine_ff80818181669d2401816a967b3d1717 50000, fine_ff80818181669d2401816a967b3d1717 100000, fine_ff80818181669d2401816a967b3d1717 100001) =
    (false, true, true, false) := by decide

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文
第十四条　古村落保护规划经市人民政府批准后，由县（区）人民政府自批准之日起三十日内向社会公布。
古村落保护规划确需修改的，县（区）人民政府应当按照法定程序报市人民政府批准。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff80808171e9e1810172019c85522d1a := remaining .day 30
theorem rule_ff80808171e9e1810172019c85522d1a (used : Nat) :
    (∃ r : Int, left_ff80808171e9e1810172019c85522d1a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808171e9e1810172019c85522d1a .day 29, left_ff80808171e9e1810172019c85522d1a .day 30, left_ff80808171e9e1810172019c85522d1a .day 31, left_ff80808171e9e1810172019c85522d1a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第四十五条　建设单位应当按照审批的修建性详细规划或总平面规划图的要求组织放线。
建设工程基础轴线放线时，建设单位应当书面通知自然资源行政主管部门。自然资源行政主管部门应当自接到书面申请之日起三日内组织现场放（验）线。
期限余量 · 「自然资源行政主管部门应当自接到书面申请之日起三日内」
-/
def left_ff808181971b83ab01977c1d706a67b1 := remaining .day 3
theorem rule_ff808181971b83ab01977c1d706a67b1 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01977c1d706a67b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181971b83ab01977c1d706a67b1 .day 2, left_ff808181971b83ab01977c1d706a67b1 .day 3, left_ff808181971b83ab01977c1d706a67b1 .day 4, left_ff808181971b83ab01977c1d706a67b1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文
第十三条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。人民政府的决定为终局决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_ff80808171e9e181017201bee76d2e7e := remaining .day 3
theorem rule_ff80808171e9e181017201bee76d2e7e (used : Nat) :
    (∃ r : Int, left_ff80808171e9e181017201bee76d2e7e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808171e9e181017201bee76d2e7e .day 2, left_ff80808171e9e181017201bee76d2e7e .day 3, left_ff80808171e9e181017201bee76d2e7e .day 4, left_ff80808171e9e181017201bee76d2e7e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第七十一条　违反本条例第四十八条规定的，责令改正，并处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def fine_ff808181927f0e7b019657bdba8a5808 := inBand 500000 1000000
theorem rule_ff808181927f0e7b019657bdba8a5808 (fen : Nat) :
    fine_ff808181927f0e7b019657bdba8a5808 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b019657bdba8a5808 499999, fine_ff808181927f0e7b019657bdba8a5808 500000, fine_ff808181927f0e7b019657bdba8a5808 1000000, fine_ff808181927f0e7b019657bdba8a5808 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第十五条　从事建筑垃圾运输的单位，应当符合法律、行政法规规定的条件，并向所在地的县（区）建筑垃圾主管部门申请核准文件。
县（区）建筑垃圾主管部门应当自收到申请之日起二十日内出具审核意见。符合条件的，予以核准；不予核准的，应当说明理由。
核准文件的内容发生变化的，建筑垃圾运输单位应当及时办理变更手续。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808181927f09310192b7766fef31ad := remaining .day 20
theorem rule_ff808181927f09310192b7766fef31ad (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192b7766fef31ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f09310192b7766fef31ad .day 19, left_ff808181927f09310192b7766fef31ad .day 20, left_ff808181927f09310192b7766fef31ad .day 21, left_ff808181927f09310192b7766fef31ad .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文
第十五条　违反本条例规定，由自然保护区管理机构予以处罚；构成犯罪的，依法追究刑事责任：
（一）在自然保护区进行砍伐、放牧、狩猎、捕捞、采药、开垦（围垦、填埋）、烧荒、开矿、挖草皮、取土、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以处以300元以上1万元以下的罚款；
（二）在自然保护区擅自建设建(构)筑物的，会同县级以上林业和草原行政主管部门责令停止违法行为，限期恢复原状；拒不恢复的，由县级以上林业和草原行政主管部门组织恢复，所需费用，由相关责任人承担。
罚款区间 · 「300元以上1万元以下的罚款」
-/
def fine_ff80808171e9e1810171f78a1f1a23a2 := inBand 30000 1000000
theorem rule_ff80808171e9e1810171f78a1f1a23a2 (fen : Nat) :
    fine_ff80808171e9e1810171f78a1f1a23a2 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (fine_ff80808171e9e1810171f78a1f1a23a2 29999, fine_ff80808171e9e1810171f78a1f1a23a2 30000, fine_ff80808171e9e1810171f78a1f1a23a2 1000000, fine_ff80808171e9e1810171f78a1f1a23a2 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文
第十七条　违反本条例有下列行为之一的，市环境保护主管部门责令其停止违法行为，限期恢复原状，并予以处罚：
（一）在保护区及其水源区设立排污口的，处以3000元以上10000元以下罚款；
（二）向保护区及其水源区倾倒工业废渣/生活垃圾、建筑垃圾及其他废弃物的，处以1000元以上5000元以下罚款；情节严重的处以5000元以上10000以下罚款；
（三）在保护区、保护区外围保护地带从事旅游、餐饮、娱乐等经营服务的单位和个人在经营中产生的污水和垃圾未按规定进行处理以致损害保护区环境的，处以3000元以上10000元以下罚款；
（四）在保护区、保护区外围地带以及水源区进行开垦、挖沙、挖草皮、取土、扒口等活动的，没收非法所得，并处以每平方米2000元以上5000以下罚款；
（五）在保护区、保护区外围保护地带以及水源区砍伐林木、采挖苗木和药材的，没收非法所得，并处以1000元以上5000元以下罚款；
（六）在保护区、保护区外围保护地带以及水源区采石的，没收非法所得，并处以1000元以上5000元以下罚款；情节严重的，处以5000元以上10000元以下罚款；
（七）在保护区、保护区外围保护地带新建建（构）筑物的，责令限期拆除，并处以1000元以上10000元以下罚款。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def fine_4028abcc6127779301612813fede5498 := inBand 100000 1000000
theorem rule_4028abcc6127779301612813fede5498 (fen : Nat) :
    fine_4028abcc6127779301612813fede5498 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612813fede5498 99999, fine_4028abcc6127779301612813fede5498 100000, fine_4028abcc6127779301612813fede5498 1000000, fine_4028abcc6127779301612813fede5498 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文
第二十条　乡（镇）人民政府应当自接到申请材料齐全之日起10日内报送县（区）人民政府自然资源行政主管部门。
县（区）人民政府自然资源行政主管部门应当自受理乡村建设规划许可申请之日起10日内进行审查并作出决定。对符合法定条件的，应当依法作出准予许可的书面决定，并向申请人核发乡村建设规划许可证。不符合法定条件的，应当依法作出不予许可的书面决定，并说明理由。
期限余量 · 「自接到申请材料齐全之日起10日内」
-/
def left_ff80808171e9e181017201a887112dc3 := remaining .day 10
theorem rule_ff80808171e9e181017201a887112dc3 (used : Nat) :
    (∃ r : Int, left_ff80808171e9e181017201a887112dc3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808171e9e181017201a887112dc3 .day 9, left_ff80808171e9e181017201a887112dc3 .day 10, left_ff80808171e9e181017201a887112dc3 .day 11, left_ff80808171e9e181017201a887112dc3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文
第三十一条　违反本条例第二十条规定，擅自改变工程设施、建筑物的用途及设施位置、工程结构的，可处以警告，有违法所得的，除没收违法所得外，处以5000元以上10000元以下的罚款。
罚款区间 · 「5000元以上10000元以下的罚款」
-/
def fine_ff808181971b897301977c118dc35cb5 := inBand 500000 1000000
theorem rule_ff808181971b897301977c118dc35cb5 (fen : Nat) :
    fine_ff808181971b897301977c118dc35cb5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181971b897301977c118dc35cb5 499999, fine_ff808181971b897301977c118dc35cb5 500000, fine_ff808181971b897301977c118dc35cb5 1000000, fine_ff808181971b897301977c118dc35cb5 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第二十六条　未获得取水许可开发利用水资源的，由县级以上人民政府水主管部门责令其停止违法行为、限期改正，并处以3万元以上8万元以下的罚款。
罚款区间 · 「3万元以上8万元以下的罚款」
-/
def fine_ff808181927f1276019657baeac76cf0 := inBand 3000000 8000000
theorem rule_ff808181927f1276019657baeac76cf0 (fen : Nat) :
    fine_ff808181927f1276019657baeac76cf0 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 5000000 :=
  offset_iff 3000000 8000000 fen (by decide)
example : (fine_ff808181927f1276019657baeac76cf0 2999999, fine_ff808181927f1276019657baeac76cf0 3000000, fine_ff808181927f1276019657baeac76cf0 8000000, fine_ff808181927f1276019657baeac76cf0 8000001) =
    (false, true, true, false) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第三十五条　业主委员会应当于会议召开七日前在物业服务区域内公告会议内容和议程，听取业主的意见和建议。
业主委员会会议应当有过半数的委员出席，做出的决定应当经全体委员半数以上同意。业主委员会委员不得委托他人参加会议。
业主委员会会议作出的决定，应当经参会委员签字确认，并自决定作出之日起三日内以书面形式在物业服务区域内予以公告。
街道办事处、乡镇人民政府应当对业主委员会会议决定、业主大会会议决议形成的过程和结果进行监督。
期限余量 · 「自决定作出之日起三日内」
-/
def left_ff80818188d322d5018942d0b48d4a21 := remaining .day 3
theorem rule_ff80818188d322d5018942d0b48d4a21 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d5018942d0b48d4a21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818188d322d5018942d0b48d4a21 .day 2, left_ff80818188d322d5018942d0b48d4a21 .day 3, left_ff80818188d322d5018942d0b48d4a21 .day 4, left_ff80818188d322d5018942d0b48d4a21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第四十一条　违反本条例规定，损坏城市绿化设施的，由城市绿化主管部门责令停止违法行为，可以并处五百元以上一千元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081818a1cb546018a203b2a2405e7 := inBand 50000 100000
theorem rule_ff8081818a1cb546018a203b2a2405e7 (fen : Nat) :
    fine_ff8081818a1cb546018a203b2a2405e7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818a1cb546018a203b2a2405e7 49999, fine_ff8081818a1cb546018a203b2a2405e7 50000, fine_ff8081818a1cb546018a203b2a2405e7 100000, fine_ff8081818a1cb546018a203b2a2405e7 100001) =
    (false, true, true, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十一条　违反本条例第十二条规定的，由老城区保护机构责令恢复原状，并处以5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def fine_ff808181927f0e7b01963206b9a7600d := inBand 500000 2000000
theorem rule_ff808181927f0e7b01963206b9a7600d (fen : Nat) :
    fine_ff808181927f0e7b01963206b9a7600d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f0e7b01963206b9a7600d 499999, fine_ff808181927f0e7b01963206b9a7600d 500000, fine_ff808181927f0e7b01963206b9a7600d 2000000, fine_ff808181927f0e7b01963206b9a7600d 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
