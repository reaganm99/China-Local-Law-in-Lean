import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文
第四十三条　市人民代表大会及其常务委员会制定、修改、废止的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当自批准之日起十日内在《海东市人大常委会公报》、海东人大网站以及在全市范围内发行的报纸上刊载。在《海东市人大常委会公报》上刊登的文本为标准文本。
期限余量 · 「自批准之日起十日内」
-/
def left_ff8081818f19d612018f2d2f96c63583 := remaining .day 10
theorem rule_ff8081818f19d612018f2d2f96c63583 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f2d2f96c63583 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818f19d612018f2d2f96c63583 .day 9, left_ff8081818f19d612018f2d2f96c63583 .day 10, left_ff8081818f19d612018f2d2f96c63583 .day 11, left_ff8081818f19d612018f2d2f96c63583 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文
第二十条　经地质灾害危险性评估认定为极高风险区，且无法通过工程治理消除风险的区域内的村（居）民应当按照人民政府的避险搬迁安置方案配合搬迁。
对拒不配合避险搬迁的村（居）民，有下列情形之一的，县（区）人民政府可以依法实施强制避险搬迁：
（一）避险搬迁安置方案已依法公示，无正当理由拖延或者拒绝搬迁，经采取劝导、责令限期搬迁等措施并经书面催告仍不搬迁的；
（二）因拖延或者拒绝搬迁导致公共安全或者他人生命财产面临紧迫危险的。
当事人对强制避险搬迁决定不服的，可以自收到决定书之日起六十日内向市人民政府申请行政复议，或者六个月内向人民法院提起行政诉讼。复议或者诉讼期间，不停止避险搬迁决定的执行，但依据法律规定需要停止的除外。
期限余量 · 「自收到决定书之日起六十日内」
-/
def left_ff80818198a7eafa0198efb686555ab4 := remaining .day 60
theorem rule_ff80818198a7eafa0198efb686555ab4 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198efb686555ab4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818198a7eafa0198efb686555ab4 .day 59, left_ff80818198a7eafa0198efb686555ab4 .day 60, left_ff80818198a7eafa0198efb686555ab4 .day 61, left_ff80818198a7eafa0198efb686555ab4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文
第十五条　管廊建设工程经验收合格后方可交付使用。未经验收或者验收不合格的不得投入运营。
管廊建设单位应当自工程验收合格之日起十五日内，向市住房和城乡建设行政主管部门备案。
期限余量 · 「自工程验收合格之日起十五日内」
-/
def left_ff808181864a5e4501864d83b4040738 := remaining .day 15
theorem rule_ff808181864a5e4501864d83b4040738 (used : Nat) :
    (∃ r : Int, left_ff808181864a5e4501864d83b4040738 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181864a5e4501864d83b4040738 .day 14, left_ff808181864a5e4501864d83b4040738 .day 15, left_ff808181864a5e4501864d83b4040738 .day 16, left_ff808181864a5e4501864d83b4040738 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文
第五十三条　任何人对妨害城市管理的行为，有权劝阻、举报。
城市管理主管部门和有关部门应当建立健全违法行为举报制度，并向社会公布举报电话及其他联系方式。对收到的举报，应当登记核实处理，并自收到举报之日起七日内反馈举报人。
期限余量 · 「自收到举报之日起七日内」
-/
def left_ff8081819aedd494019b2681d76309aa := remaining .day 7
theorem rule_ff8081819aedd494019b2681d76309aa (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b2681d76309aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819aedd494019b2681d76309aa .day 6, left_ff8081819aedd494019b2681d76309aa .day 7, left_ff8081819aedd494019b2681d76309aa .day 8, left_ff8081819aedd494019b2681d76309aa .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文
第二十六条　理事会是村（社区）自我管理、自我服务的群众组织，由本村（社区）群众中威信高、有能力、责任心强的人士担任。理事会设理事、理事长，一般由五至九人组成，村（社区）组织负责人可以在理事会交叉任职。理事会应当在村（居）委会的领导下做好下列工作：
（一）宣传有关移风易俗的具体规定；
（二）接受事主办理红白事之前的报告，提出具体要求，对办理情况进行监督，并于事后三日内向村（居）民公示办理情况；
（三）应事主的请求，协助解决红白事中的具体困难；
（四）参加村（社区）有关享受惠民政策、评选最美家庭、星级文明户等活动，对相关人员遵守移风易俗情况发表意见；
（五）负责将村（居）民遵守移风易俗的情况记录于诚信档案。
理事会应当定期向村（社区）两委报告工作，接受村（居）民监督。市、县（区）民政等相关部门、乡（镇）人民政府应当加强对理事会的业务指导与培训，支持理事会开展工作。理事会的具体运行机制以章程的形式确定，也可以在村规民约、居民公约中规定。
期限余量 · 「三日内」
-/
def left_ff808081736bb19d0173bc5f79d624c1 := remaining .day 3
theorem rule_ff808081736bb19d0173bc5f79d624c1 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173bc5f79d624c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081736bb19d0173bc5f79d624c1 .day 2, left_ff808081736bb19d0173bc5f79d624c1 .day 3, left_ff808081736bb19d0173bc5f79d624c1 .day 4, left_ff808081736bb19d0173bc5f79d624c1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文
第五十五条　违反本条例第四十五条规定的，由乡（镇）人民政府给予警告，责令限期改正；逾期未改正的，对单位处以五百元以上二千元以下罚款，对个人处以五十元以上二百元以下罚款；造成损失的，依法予以赔偿。
违法情节严重的，乡（镇）人民政府及时移交县（区）相关主管部门处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808175265dd40176881f017905f9 := inBand 5000 20000
theorem rule_ff80808175265dd40176881f017905f9 (fen : Nat) :
    fine_ff80808175265dd40176881f017905f9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808175265dd40176881f017905f9 4999, fine_ff80808175265dd40176881f017905f9 5000, fine_ff80808175265dd40176881f017905f9 20000, fine_ff80808175265dd40176881f017905f9 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
