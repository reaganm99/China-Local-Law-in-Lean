import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第十五条　限养区实行养犬登记制度。养犬人应当自首次取得犬只狂犬病免疫证明之日起十日内办理犬只初始登记。对符合登记条件的，养犬登记部门应当当场核发准养证和犬牌；对不符合登记条件的，不予登记，说明理由。
养犬登记有效期根据犬只狂犬病免疫有效期确定，并由登记部门书面告知养犬人。有效期满前，养犬人应当凭犬只狂犬病免疫证明办理延续登记。
逐步实现养犬免疫和养犬登记在同一地点办理。已经实现同一地点办理的，应当同日办理完毕。
期限余量 · 「自首次取得犬只狂犬病免疫证明之日起十日内」
-/
def left_ff80808171b9f1300171c506a40e0773 := remaining .day 10
theorem rule_ff80808171b9f1300171c506a40e0773 (used : Nat) :
    (∃ r : Int, left_ff80808171b9f1300171c506a40e0773 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808171b9f1300171c506a40e0773 .day 9, left_ff80808171b9f1300171c506a40e0773 .day 10, left_ff80808171b9f1300171c506a40e0773 .day 11, left_ff80808171b9f1300171c506a40e0773 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文
第四十六条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_4028abcc6127779301612810919050f2 := remaining .day 15
theorem rule_4028abcc6127779301612810919050f2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612810919050f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612810919050f2 .day 14, left_4028abcc6127779301612810919050f2 .day 15, left_4028abcc6127779301612810919050f2 .day 16, left_4028abcc6127779301612810919050f2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文
第五条　住宅使用安全责任人不得破坏住宅承重结构。
住宅使用安全责任人应当按照有关规定委托房屋安全鉴定机构进行住宅安全鉴定。在接到限期委托鉴定通知书后，应当在规定期限内委托鉴定。
住宅使用安全责任人对鉴定报告有异议的，可以自收到鉴定报告之日起五日内重新委托鉴定。重新鉴定期间，不停止采取安全防护措施。
期限余量 · 「自收到鉴定报告之日起五日内」
-/
def left_2c90e5ba6165831c016168b3cc33008d := remaining .day 5
theorem rule_2c90e5ba6165831c016168b3cc33008d (used : Nat) :
    (∃ r : Int, left_2c90e5ba6165831c016168b3cc33008d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5ba6165831c016168b3cc33008d .day 4, left_2c90e5ba6165831c016168b3cc33008d .day 5, left_2c90e5ba6165831c016168b3cc33008d .day 6, left_2c90e5ba6165831c016168b3cc33008d .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第二十六条　违反本条例第十一条第一项、第二项规定，家政服务机构指派或者介绍未持有有效身份证明的家政服务人员从事家政服务的，或者为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员的，由人力资源和社会保障部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80808177e75f880178fc94143d4966 := inBand 20000 100000
theorem rule_ff80808177e75f880178fc94143d4966 (fen : Nat) :
    fine_ff80808177e75f880178fc94143d4966 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808177e75f880178fc94143d4966 19999, fine_ff80808177e75f880178fc94143d4966 20000, fine_ff80808177e75f880178fc94143d4966 100000, fine_ff80808177e75f880178fc94143d4966 100001) =
    (false, true, true, false) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第四十三条　居家养老服务机构及其从业人员违反本条例第二十六条第三款，侵害老年人合法权益的，由民政部门责令改正，予以警告；情节严重的，对机构处以三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80818181951ad50181b8b9ced068c1 := inBand 300000 3000000
theorem rule_ff80818181951ad50181b8b9ced068c1 (fen : Nat) :
    fine_ff80818181951ad50181b8b9ced068c1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818181951ad50181b8b9ced068c1 299999, fine_ff80818181951ad50181b8b9ced068c1 300000, fine_ff80818181951ad50181b8b9ced068c1 3000000, fine_ff80818181951ad50181b8b9ced068c1 3000001) =
    (false, true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第五十一条　违反本条例第四十条规定，造成化粪池外溢的，责令立即清理，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a06a80a33c3da3 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a06a80a33c3da3 (fen : Nat) :
    fine_ff8081819ff541ea01a06a80a33c3da3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a06a80a33c3da3 99999, fine_ff8081819ff541ea01a06a80a33c3da3 100000, fine_ff8081819ff541ea01a06a80a33c3da3 500000, fine_ff8081819ff541ea01a06a80a33c3da3 500001) =
    (false, true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第三十九条　违反本条例第二十四条第一款规定，未对有缺损的及时补缺或者修复的，由城市管理部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80818182ee363f0182f3213b821307 := inBand 200000 2000000
theorem rule_ff80818182ee363f0182f3213b821307 (fen : Nat) :
    fine_ff80818182ee363f0182f3213b821307 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818182ee363f0182f3213b821307 199999, fine_ff80818182ee363f0182f3213b821307 200000, fine_ff80818182ee363f0182f3213b821307 2000000, fine_ff80818182ee363f0182f3213b821307 2000001) =
    (false, true, true, false) := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第十八条　配套教育设施的建设单位应当在签订国有建设用地使用权出让合同或者取得国有建设用地划拨决定书之日起三十日内，与教育主管部门明确教育设施的建设标准、装修要求、移交时间、验收要求、法律责任以及需要移交的建设档案资料等内容。建设单位应当通知教育主管部门参与竣工验收。
教育主管部门应当向社会公示项目名称、建设单位、建设标准、移交时间等配套教育设施监管内容以及监督方式。
期限余量 · 「三十日内」
-/
def left_ff808181927f1276019449ba50170709 := remaining .day 30
theorem rule_ff808181927f1276019449ba50170709 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019449ba50170709 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019449ba50170709 .day 29, left_ff808181927f1276019449ba50170709 .day 30, left_ff808181927f1276019449ba50170709 .day 31, left_ff808181927f1276019449ba50170709 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第三十条　违反本条例第十三条第五项规定，在市、县（市、区）人民政府划定的禁止吸烟区域吸烟的，由市、县（市、区）人民政府确定的行政主管部门责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb67fb08180168129dddc4014b := inBand 5000 20000
theorem rule_2c90e5bb67fb08180168129dddc4014b (fen : Nat) :
    fine_2c90e5bb67fb08180168129dddc4014b fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb67fb08180168129dddc4014b 4999, fine_2c90e5bb67fb08180168129dddc4014b 5000, fine_2c90e5bb67fb08180168129dddc4014b 20000, fine_2c90e5bb67fb08180168129dddc4014b 20001) =
    (false, true, true, false) := by decide

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文
第二十三条　违反本条例第十九条第一款规定的，按照下列规定予以处罚：
（一）违反第三项规定，使用地笼网进行捕捞的，由永嘉县渔业渔政主管部门没收渔获物、违法所得和渔具，并处二十万元以下罚款；情节严重的，并处二十万元以上二百万元以下罚款，吊销捕捞许可证，可以没收船舶；
（二）违反第四项规定，在水域驾驶游船、摩托艇、动力排筏等各类燃油机动工具或者在明令禁止的区域驾驶机动车的，由生态环境主管部门责令改正，没收违法所得，处二千元以上二万元以下罚款；
（三）违反第五项规定，使用含磷洗涤用品的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款；
（四）违反第六项规定，在除饮用水水源一级保护区外的其他明令禁止的区域组织进行旅游、运动娱乐、休闲露营等活动的，由生态环境主管部门责令停止违法行为，限期改正；逾期不改正的，处二万元以上十万元以下罚款；
（五）违反第七项规定，个人在明令禁止的区域游泳或者开展桨板、皮划艇等可能污染水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06a800b310a27 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a06a800b310a27 (fen : Nat) :
    fine_ff8081819ff54a6401a06a800b310a27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06a800b310a27 1999999, fine_ff8081819ff54a6401a06a800b310a27 2000000, fine_ff8081819ff54a6401a06a800b310a27 10000000, fine_ff8081819ff54a6401a06a800b310a27 10000001) =
    (false, true, true, false) := by decide

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文
第二十一条　违反本条例第十六条规定的，按照下列规定予以处罚：
（一）违反第一项规定，违法拆除列入泰顺廊桥保护名录的附属物的，由泰顺县文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，处一万元以上十万元以下罚款；
（二）违反第二项规定，在列入泰顺廊桥保护名录的附属物上刻划、涂污或者实施其他行为损坏附属物尚不严重的，由泰顺县公安机关给予警告，可以并处二百元以下罚款；
（三）违反第三项规定的，由泰顺县公安机关责令停止违法行为，处一百元以上五百元以下罚款；
（四）违反第四项规定的，由泰顺县文物主管部门责令限期改正，逾期不改正的，处五十元以上三百元以下罚款；
（五）违反第五项规定的，由泰顺县文物主管部门责令限期改正，处一千元以上一万元以下罚款；
（六）违反第六项规定的，由泰顺县公安机关给予警告，可以并处二百元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80808177e75f880178f7a622b94331 := inBand 1000000 10000000
theorem rule_ff80808177e75f880178f7a622b94331 (fen : Nat) :
    fine_ff80808177e75f880178f7a622b94331 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880178f7a622b94331 999999, fine_ff80808177e75f880178f7a622b94331 1000000, fine_ff80808177e75f880178f7a622b94331 10000000, fine_ff80808177e75f880178f7a622b94331 10000001) =
    (false, true, true, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第二十三条　业主委员会一般由五至十一人单数组成，每届任期三年至五年。业主委员会成员可以连选连任，具体人数、任期以及成员能否任职两个以上的物业管理区域，由业主大会议事规则规定。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选业主委员会主任和副主任。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff8081819dba131e019dcde6768f3a0f := remaining .day 7
theorem rule_ff8081819dba131e019dcde6768f3a0f (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dcde6768f3a0f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819dba131e019dcde6768f3a0f .day 6, left_ff8081819dba131e019dcde6768f3a0f .day 7, left_ff8081819dba131e019dcde6768f3a0f .day 8, left_ff8081819dba131e019dcde6768f3a0f .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第三十六条　违反本条例第九条第二款的规定，破坏或者擅自移动核心保护区、重点保护区保护标志的，由农业农村主管部门责令恢复原状，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819b697220019b914947d34a32 := inBand 10000 50000
theorem rule_ff8081819b697220019b914947d34a32 (fen : Nat) :
    fine_ff8081819b697220019b914947d34a32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819b697220019b914947d34a32 9999, fine_ff8081819b697220019b914947d34a32 10000, fine_ff8081819b697220019b914947d34a32 50000, fine_ff8081819b697220019b914947d34a32 50001) =
    (false, true, true, false) := by decide

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文
第十九条　生态环境服务机构未按照本条例第十五条规定传送服务信息的，由生态环境主管部门责令限期改正；逾期未改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a06a805ee93da0 := inBand 300000 3000000
theorem rule_ff8081819ff541ea01a06a805ee93da0 (fen : Nat) :
    fine_ff8081819ff541ea01a06a805ee93da0 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06a805ee93da0 299999, fine_ff8081819ff541ea01a06a805ee93da0 300000, fine_ff8081819ff541ea01a06a805ee93da0 3000000, fine_ff8081819ff541ea01a06a805ee93da0 3000001) =
    (false, true, true, false) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二十五条　违反本条例第十条第一款第一项规定，电梯生产单位或者承担其义务的机构故意拖延或者无理拒绝修理、更换零部件的，由特种设备安全监督管理部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处违法所得一倍以上十倍以下的罚款，没有违法所得的，处五十万元以下的罚款；情节严重的，责令停业整顿。
违反本条例第十条第二款规定，电梯生产单位在电梯中设置或者变相设置技术障碍的，由特种设备安全监督管理部门处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_2c90e5b96214c5010163fc4d721e5a28 := inBand 3000000 30000000
theorem rule_2c90e5b96214c5010163fc4d721e5a28 (fen : Nat) :
    fine_2c90e5b96214c5010163fc4d721e5a28 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_2c90e5b96214c5010163fc4d721e5a28 2999999, fine_2c90e5b96214c5010163fc4d721e5a28 3000000, fine_2c90e5b96214c5010163fc4d721e5a28 30000000, fine_2c90e5b96214c5010163fc4d721e5a28 30000001) =
    (false, true, true, false) := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第十条　违反本规定第六条第一款、第二款规定的，由公安机关没收储存的烟花爆竹制品，并处一百元以上五百元以下罚款。
违反本规定第六条第三款规定的，由应急管理部门责令限期改正，处一千元以上五千元以下罚款；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817cbadfae017cc0acba751ca9 := inBand 100000 500000
theorem rule_ff8081817cbadfae017cc0acba751ca9 (fen : Nat) :
    fine_ff8081817cbadfae017cc0acba751ca9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817cbadfae017cc0acba751ca9 99999, fine_ff8081817cbadfae017cc0acba751ca9 100000, fine_ff8081817cbadfae017cc0acba751ca9 500000, fine_ff8081817cbadfae017cc0acba751ca9 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
