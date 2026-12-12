import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文
第二十一条　违反本条例规定，有下列行为之一的，由市人民政府林草部门责令其改正，并可以根据不同情节处以一百元以上五千元以下的罚款：
（一）擅自移动或者破坏碑石、界标的；
（二）擅自在七彩丹霞保护范围内从事科研、教学及旅游活动的；
（三）经批准在七彩丹霞保护范围内从事科研活动，但未向管理单位提交研究成果副本的。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a041023f5c5714 := inBand 10000 500000
theorem rule_ff8081819ff541ea01a041023f5c5714 (fen : Nat) :
    fine_ff8081819ff541ea01a041023f5c5714 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a041023f5c5714 9999, fine_ff8081819ff541ea01a041023f5c5714 10000, fine_ff8081819ff541ea01a041023f5c5714 500000, fine_ff8081819ff541ea01a041023f5c5714 500001) =
    (false, true, true, false) := by decide

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文
第三十条　违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成林木毁坏的，由市、县（区）林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值五倍以下的罚款；造成林地毁坏的，由市、县（区）林业和草原主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
违反本条例规定，向林地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，并将案件移送公安机关，由公安机关对直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
违反本条例规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的，由市、县（区）林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木。
罚款区间 · 「五十万元以上二百万元以下的罚款」
-/
def fine_ff8081819ff541ea01a04104f53f5740 := inBand 50000000 200000000
theorem rule_ff8081819ff541ea01a04104f53f5740 (fen : Nat) :
    fine_ff8081819ff541ea01a04104f53f5740 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff8081819ff541ea01a04104f53f5740 49999999, fine_ff8081819ff541ea01a04104f53f5740 50000000, fine_ff8081819ff541ea01a04104f53f5740 200000000, fine_ff8081819ff541ea01a04104f53f5740 200000001) =
    (false, true, true, false) := by decide

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文
第五十一条　违反本条例规定，随意在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff8081819ff54a6401a04106e04003db := inBand 5000 50000
theorem rule_ff8081819ff54a6401a04106e04003db (fen : Nat) :
    fine_ff8081819ff54a6401a04106e04003db fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a04106e04003db 4999, fine_ff8081819ff54a6401a04106e04003db 5000, fine_ff8081819ff54a6401a04106e04003db 50000, fine_ff8081819ff54a6401a04106e04003db 50001) =
    (false, true, true, false) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文
第三十二条　违反本条例第二十二条规定，擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期退还、恢复原状，可以按照占用面积处以每平方米五百元以上二千元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819aedd759019b501107af5478 := inBand 50000 200000
theorem rule_ff8081819aedd759019b501107af5478 (fen : Nat) :
    fine_ff8081819aedd759019b501107af5478 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819aedd759019b501107af5478 49999, fine_ff8081819aedd759019b501107af5478 50000, fine_ff8081819aedd759019b501107af5478 200000, fine_ff8081819aedd759019b501107af5478 200001) =
    (false, true, true, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第六十二条　违反本条例第三十六条规定，未采取措施防止排放恶臭气体的，由市生态环境主管部门或者其派出机构责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a040fe9f2d0362 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a040fe9f2d0362 (fen : Nat) :
    fine_ff8081819ff54a6401a040fe9f2d0362 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040fe9f2d0362 999999, fine_ff8081819ff54a6401a040fe9f2d0362 1000000, fine_ff8081819ff54a6401a040fe9f2d0362 10000000, fine_ff8081819ff54a6401a040fe9f2d0362 10000001) =
    (false, true, true, false) := by decide

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文
第二十五条　违反本条例第六条第四项规定，在禁止的时段和区域内露天烧烤的，由市、县（区）城市管理综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0410387b903a5 := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a0410387b903a5 (fen : Nat) :
    fine_ff8081819ff54a6401a0410387b903a5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0410387b903a5 499999, fine_ff8081819ff54a6401a0410387b903a5 500000, fine_ff8081819ff54a6401a0410387b903a5 2000000, fine_ff8081819ff54a6401a0410387b903a5 2000001) =
    (false, true, true, false) := by decide

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文
第四十六条　信用主体认为社会信用信息在采集、归集、披露、使用等过程中存在错漏等情形的、侵犯信用主体商业秘密的或者侵犯个人隐私和其他合法权益的，可以视情形向公共信用信息管理部门或者公共信用信息提供单位提出异议申请。
接受异议单位应当在收到异议申请之日起的一个工作日内作出异议标注，在收到异议申请之日起七个工作日内做出是否更正的决定，并将异议处理结果告知异议申请人；做出不予更正决定的，应当书面说明理由。
期限余量 · 「一个工作日内」
-/
def left_ff8081819ff54a6401a04106003b03ca := remaining .workday 1
theorem rule_ff8081819ff54a6401a04106003b03ca (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a04106003b03ca .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081819ff54a6401a04106003b03ca .workday 0, left_ff8081819ff54a6401a04106003b03ca .workday 1, left_ff8081819ff54a6401a04106003b03ca .workday 2, left_ff8081819ff54a6401a04106003b03ca .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第五十二条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过后，常务委员会应当发布公告予以公布，公布后的三十日内报省人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff808181907350630190919604607725 := remaining .day 30
theorem rule_ff808181907350630190919604607725 (used : Nat) :
    (∃ r : Int, left_ff808181907350630190919604607725 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181907350630190919604607725 .day 29, left_ff808181907350630190919604607725 .day 30, left_ff808181907350630190919604607725 .day 31, left_ff808181907350630190919604607725 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
